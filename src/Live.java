package app.flux.phone;

import static app.flux.phone.Line.*;

import android.app.*;
import android.content.*;
import android.database.*;
import android.graphics.*;
import android.net.*;
import android.os.*;
import android.provider.*;
import android.telecom.*;
import android.view.*;
import android.widget.*;
import java.util.*;

public class Live extends Base {
  boolean more, pad, choosing;
  Call current;
  Insets safe = Insets.NONE;
  FrameLayout background;
  boolean floatingPanel;

  @Override
  int topSurface() {
    return 0;
  }

  @Override
  int bottomSurface() {
    return prev == Call.STATE_RINGING || floatingPanel ? 0 : BAR;
  }

  ScrollView ringingControls;

  @Override
  void applyBars(Insets a) {
    safe = a;
    if (ringingControls == null) {
      super.applyBars(a);
      return;
    }
    root.setPadding(0, 0, 0, 0);
    ringingControls.setPadding(a.left, a.top, a.right, a.bottom);
  }

  String photo, digits = "";
  int prev;
  PowerManager.WakeLock proximity;

  protected void onCreate(Bundle b) {
    super.onCreate(b);
    FrameLayout shell = new FrameLayout(this);
    ((ViewGroup) root.getParent()).removeView(root);
    setContentView(shell);
    shell.setBackgroundColor(BG);
    root.setBackgroundColor(0);
    background = new FrameLayout(this);
    shell.addView(background);
    shell.addView(root);
    WindowManager.LayoutParams params = getWindow().getAttributes();
    params.layoutInDisplayCutoutMode =
        WindowManager.LayoutParams.LAYOUT_IN_DISPLAY_CUTOUT_MODE_ALWAYS;
    getWindow().setAttributes(params);
    accept(getIntent());
    PowerManager pm = getSystemService(PowerManager.class);
    if (pm.isWakeLockLevelSupported(32)) proximity = pm.newWakeLock(32, "FluxPhone:proximity");
  }

  void accept(Intent intent) {
    Call c = main();
    if ("answer".equals(intent.getAction())
        && c != null
        && state(c) == Call.STATE_RINGING
        && Integer.valueOf(intent.getIntExtra("id", -1)).equals(ids.get(c))) {
      intent.setAction(null);
      c.answer(0);
    }
  }

  protected void onNewIntent(Intent i) {
    super.onNewIntent(i);
    accept(i);
  }

  protected void onStart() {
    super.onStart();
    confirmed = null;
    pending = 0;
    tones.removeCallbacks(expire);
    Line.ui = this;
    render();
  }

  protected void onStop() {
    if (service != null && Line.ui == this) service.recorder.stop(this);
    if (privateNote != null) privateNote.dismiss();
    if (Line.ui == this) Line.ui = null;
    lastLayout = "";
    pending = 0;
    tones.removeCallbacks(expire);
    near(false);
    super.onStop();
  }

  void near(boolean on) {
    if (proximity != null && proximity.isHeld() != on) {
      if (on) proximity.acquire();
      else proximity.release();
    }
  }

  public void onBackPressed() {
    if (more || pad) {
      more = pad = false;
      render();
    } else moveTaskToBack(true);
  }

  void lookup(Call c) {
    photo = null;
    if (number(c).isEmpty() || !ok(android.Manifest.permission.READ_CONTACTS)) return;
    pool.execute(
        () -> {
          try (Cursor q =
              getContentResolver()
                  .query(
                      Uri.withAppendedPath(
                          ContactsContract.PhoneLookup.CONTENT_FILTER_URI, Uri.encode(number(c))),
                      new String[] {"photo_uri", "photo_thumb_uri"},
                      null,
                      null,
                      null)) {
            if (q != null && q.moveToFirst()) {
              String s = q.isNull(0) ? q.getString(1) : q.getString(0);
              if (s != null)
                runOnUiThread(
                    () -> {
                      if (c == current) {
                        photo = s;
                        if (Line.ui == this) render();
                      }
                    });
            }
          } catch (Exception ignored) {
          }
        });
  }

  String lastLayout = "";

  @Override
  protected void onResume() {
    super.onResume();
    if (Line.ui == this) render();
  }

  CallAudioState confirmed;

  CallAudioState audioState() {
    return confirmed != null ? confirmed : service == null ? null : service.getCallAudioState();
  }

  void audioChanged(CallAudioState state) {
    confirmed = state;
    if (state != null && (state.getRoute() & pending) != 0) {
      pending = 0;
      tones.removeCallbacks(expire);
    }
    if (current == null
        || service == null
        || state == null
        || current != main()
        || prev == Call.STATE_RINGING
        || drawer == null) return;
    syncControls(current, state, true);
    near(pending != 8 && state.getRoute() == 1 && prev != Call.STATE_HOLDING);
  }

  void render() {
    Call c = main();
    if (c == null || service == null) {
      near(false);
      finishAndRemoveTask();
      return;
    }
    int st = state(c);
    boolean ring = st == Call.STATE_RINGING;
    boolean newCall = current != c;
    boolean answered = !newCall && prev == Call.STATE_RINGING && !ring;
    if (newCall) {
      confirmed = null;
      pending = 0;
      tones.removeCallbacks(expire);

      current = c;
      previousRoute = 1;
      digits = "";
      more = pad = false;
      lookup(c);
    }
    if (st != prev) {
      prev = st;
      more = pad = false;
    }
    CallAudioState audio = audioState();
    int route = audio == null ? 1 : audio.getRoute();
    near(pending != 8 && !ring && route == 1 && st != Call.STATE_HOLDING);
    String next =
        service.recorder.active()
            + ":"
            + ids.get(c)
            + ":"
            + st
            + ":"
            + name(c)
            + ":"
            + number(c)
            + ":"
            + photo
            + ":"
            + c.getDetails().getCallCapabilities()
            + ":"
            + c.getDetails().getConnectTimeMillis()
            + ":"
            + lines.size()
            + ":"
            + c.getConferenceableCalls().size();
    if (next.equals(lastLayout) && st != Call.STATE_SELECT_PHONE_ACCOUNT) {
      if (!ring && drawer != null) syncControls(c, audio, true);
      return;
    }
    lastLayout = next;
    if (expand != null) expand.cancel();
    root.invalidate();
    root.removeAllViews();
    FrameLayout stage = put(root, new FrameLayout(this), -1, 0);
    ImageView art = new ImageView(this);
    art.setScaleType(ImageView.ScaleType.CENTER_CROP);
    background.removeAllViews();
    background.setBackgroundColor(BG);
    bars(getWindow(), FG == 0xff191c21 ? 24 : 0, 24);
    floatingPanel = prefs.getBoolean("floatCall", false);
    String numberKey = phoneKey(number(c));
    int mode = prefs.getInt("layout." + numberKey, ringMode());
    boolean outgoing = c.getDetails().getCallDirection() == Call.Details.DIRECTION_OUTGOING;
    int override = prefs.getInt("during." + numberKey, 0);
    int look = override == 0 ? prefs.getInt(outgoing ? "outLook" : "inLook", 0) : override;
    int faceMode = prefs.getInt("faceMode." + numberKey, 0);
    background.addView(art, new FrameLayout.LayoutParams(-1, -1));
    View shade = new View(this);
    shade.setBackground(
        new android.graphics.drawable.GradientDrawable(
            android.graphics.drawable.GradientDrawable.Orientation.TOP_BOTTOM,
            new int[] {0xce000000, 0x28000000, 0xcb000000}));
    shade.setVisibility(View.GONE);
    background.addView(shade, new FrameLayout.LayoutParams(-1, -1));
    if (ring && prefs.getBoolean("edge", false)) background.addView(new Motion.Edge(this));
    ScrollView sv = new ScrollView(this);
    stage.addView(sv, new FrameLayout.LayoutParams(-1, -1));
    ringingControls = ring ? sv : null;
    applyBars(safe);
    sv.setFillViewport(true);
    LinearLayout page = col();
    sv.addView(page);
    if (newCall) enter(page, 14, 0);
    if (answered) {
      page.setAlpha(.68f);
      page.setTranslationY(d(10));
      page.animate().translationY(0).alpha(1).setDuration(ms(280)).setInterpolator(ease).start();
    }

    int h = getResources().getConfiguration().screenHeightDp;
    gap(page, h < 680 ? 10 : 26);
    LinearLayout info = put(page, row(), -2, 44);
    if (ring) {
      put(info, logo(), 42, 42);
      gap(info, 12);
      put(info, txt("Incoming call", 21, FG), -2, -1);
    } else {
      bg(info, CARD, 28);
      pad(info, 18, 0);
      if (st == Call.STATE_ACTIVE && prefs.getBoolean("wave", true))
        put(info, new Motion.Signal(this, false), 27, 24);
      else put(info, icon(0xe1b8, 24, accent), 28, -1);
      gap(info, 9);
      long time = c.getDetails().getConnectTimeMillis();
      if (st == Call.STATE_ACTIVE && time > 0) {
        Chronometer clock = put(info, new Chronometer(this), -2, -2);
        clock.setTypeface(bold);
        clock.setTextColor(FG);
        clock.setTextSize(19);
        clock.setBase(
            SystemClock.elapsedRealtime() - Math.max(0, System.currentTimeMillis() - time));
        clock.start();
      } else
        put(
            info,
            txt(
                st == Call.STATE_HOLDING
                    ? "On hold"
                    : st == Call.STATE_ACTIVE
                        ? "Connected"
                        : st == Call.STATE_DISCONNECTING
                            ? "Ending call"
                            : st == Call.STATE_SELECT_PHONE_ACCOUNT ? "Choose SIM" : "Calling…",
                17,
                FG),
            -2,
            -1);
    }
    if (service.recorder.owns(c)) {
      gap(page, 8);
      put(page, pill("Recording · Stop", 0xe047, RED, () -> record(c)), 204, 48);
    }
    gap(page, prefs.getInt("nameOffset", 12));
    int nameSize = prefs.getInt("nameSize", 36);
    TextView nameView = put(page, txt(name(c), nameSize, FG), -1, nameSize + 14);
    pad(nameView, 15, 0);
    nameView.setAutoSizeTextTypeUniformWithConfiguration(18, nameSize, 1, 2);
    if (!number(c).equals(name(c)) && !number(c).isEmpty())
      put(page, txt(number(c), 18, DIM), -1, 28);
    if (st == Call.STATE_SELECT_PHONE_ACCOUNT) {
      Bundle extras = c.getDetails().getIntentExtras();
      ArrayList<PhoneAccountHandle> sims =
          extras == null ? null : extras.getParcelableArrayList(Call.AVAILABLE_PHONE_ACCOUNTS);
      if (sims == null || sims.isEmpty())
        try {
          sims =
              new ArrayList<>(getSystemService(TelecomManager.class).getCallCapablePhoneAccounts());
        } catch (SecurityException ignored) {
        }
      if (sims != null)
        for (PhoneAccountHandle handle : sims) {
          PhoneAccount a = null;
          try {
            a = getSystemService(TelecomManager.class).getPhoneAccount(handle);
          } catch (SecurityException ignored) {
          }
          gap(page, 5);
          put(
              page,
              pill(
                  a == null ? "SIM" : a.getLabel().toString(),
                  0xe0b0,
                  SOFT,
                  () -> c.phoneAccountSelected(handle, false)),
              260,
              48);
        }
    }
    {
      int size = Math.min(getResources().getConfiguration().screenWidthDp / 2, h < 675 ? 144 : 210);
      FrameLayout avatar = new FrameLayout(this);
      FrameLayout center =
          put(
              page,
              new FrameLayout(this) {
                @Override
                protected void onMeasure(int width, int height) {
                  if (MeasureSpec.getMode(height) == MeasureSpec.UNSPECIFIED)
                    height = MeasureSpec.makeMeasureSpec(0, MeasureSpec.EXACTLY);
                  super.onMeasure(width, height);
                }
              },
              -1,
              0);
      boolean cover =
          ring ? (faceMode == 0 ? prefs.getBoolean("cover", false) : faceMode == 1) : look == 1;
      boolean plain = !ring && look == 2;
      boolean blur = !plain && !cover && ((!ring && look == 3) || prefs.getBoolean("blur", false));
      if (cover) {
        center.setVisibility(View.INVISIBLE);
        shade.setBackground(
            new android.graphics.drawable.GradientDrawable(
                android.graphics.drawable.GradientDrawable.Orientation.TOP_BOTTOM,
                new int[] {
                  0xb5000000, 0x92000000, 0x09000000, 0x00000000, 0x09000000, 0x92000000
                }));
      }
      String custom =
          number(c).isEmpty() ? null : prefs.getString("poster." + phoneKey(number(c)), null);
      String poster = plain ? null : custom != null ? custom : (blur || cover) ? photo : null;
      if (poster != null) {
        final String alternatePhoto = photo;
        String cacheKey = "poster20:" + blur + poster;
        Runnable show =
            () -> {
              Bitmap b = cache.get(cacheKey);
              if (b != null
                  && current == c
                  && art.getParent() == background
                  && stage.getParent() == root
                  && !isDestroyed()) {
                setCover(art, b, blur);
                background.setBackgroundColor(0xff000000);
                art.setAlpha(prefs.getInt("brightness", 100) / 100f);
                bars(getWindow(), 0, 8);
                if (FG == 0xff191c21) {
                  nameView.setTextColor(0xffffffff);
                  for (int i = 0; i < page.getChildCount(); i++)
                    if (page.getChildAt(i) instanceof TextView)
                      ((TextView) page.getChildAt(i)).setTextColor(0xffffffff);
                  if (ring) bg(info, BAR, 26);
                }

                shade.setVisibility(View.VISIBLE);
                if (!blur
                    && (!ring || cover || (faceMode == 0 && !prefs.contains("incomingShape"))))
                  center.setVisibility(View.INVISIBLE);
                else if (blur) {
                  int red = 0, green = 0, blue = 0;
                  for (int x = 0; x < 8; x++)
                    for (int y = 0; y < 8; y++) {
                      int color =
                          b.getPixel(
                              b.getWidth() * (2 * x + 1) / 16, b.getHeight() * (2 * y + 1) / 16);
                      red += Color.red(color);
                      green += Color.green(color);
                      blue += Color.blue(color);
                    }
                  int tint = tone(0xff191a1b, Color.rgb(red / 64, green / 64, blue / 64), .44f);
                  shade.setBackgroundColor((tint & 0xffffff) | 0xbc000000);
                }
              }
            };
        if (cache.get(cacheKey) != null) show.run();
        else
          pool.execute(
              () -> {
                try {
                  Bitmap b;
                  try {
                    b = readCover(poster, blur);
                  } catch (Exception badPoster) {
                    if (alternatePhoto == null || alternatePhoto.equals(poster) || current != c)
                      return;
                    b = readCover(alternatePhoto, blur);
                  }
                  cache.put(cacheKey, b);
                  runOnUiThread(show);
                } catch (Exception ignored) {
                }
              });
      }
      center.addView(avatar, new FrameLayout.LayoutParams(d(size + 36), d(size + 36), 17));
      center.addOnLayoutChangeListener(
          (v, l, t, r, b, ol, ot, or, ob) -> {
            float k = Math.min(1f, (b - t) / (float) d(size + 36));
            avatar.setScaleX(k);
            avatar.setScaleY(k);
            avatar.setAlpha(Math.min(1, k * 4));
          });
      portrait = avatar;
      Monogram person =
          ring && !cover
              ? avatar(name(c), photo, size, shapeFor(c, prefs))
              : avatar(name(c), cover ? null : photo, size);
      if (ring && !cover)
        avatar.addView(new Motion.Signal(this, person), new FrameLayout.LayoutParams(-1, -1));
      avatar.addView(person, new FrameLayout.LayoutParams(d(size), d(size), 17));
    }
    if (ring) {
      incoming(page, c, mode);
      return;
    }
    LinearLayout bottom = put(root, col(), -1, -2);
    if (floatingPanel) {
      LinearLayout.LayoutParams fp = (LinearLayout.LayoutParams) bottom.getLayoutParams();
      fp.setMargins(d(10), 0, d(10), d(10));
      bg(bottom, BAR, 32);
    } else sheetSurface(bottom);
    pad(bottom, 12, getResources().getConfiguration().screenHeightDp >= 700 ? 20 : 14);
    if (newCall || answered) {
      bottom.setTranslationY(d(answered ? 68 : 24));
      bottom.setAlpha(.36f);
      bottom.animate().translationY(0).alpha(1).setDuration(ms(310)).setInterpolator(ease).start();
    }
    fixed = bottom;
    drawer =
        new ScrollView(this) {
          public boolean shouldDelayChildPressedState() {
            return false;
          }
        };
    drawer.setVerticalScrollBarEnabled(false);
    stage.addView(drawer, new FrameLayout.LayoutParams(-1, -2, Gravity.BOTTOM));
    drawer.setVisibility(View.GONE);
    if (floatingPanel) {
      bg(drawer, BAR, 28);
      FrameLayout.LayoutParams lp = (FrameLayout.LayoutParams) drawer.getLayoutParams();
      lp.setMargins(d(10), 0, d(10), d(6));
    } else sheetSurface(drawer);
    drawer.setPadding(d(16), d(16), d(16), 0);
    drawer.setClipToOutline(true);
    tray = col();
    drawer.addView(tray);
    cachedPad = col();
    makePad(c, cachedPad);
    openHeight = 0;
    panel = "";
    LinearLayout r = put(bottom, row(), -1, prefs.getInt("tileSize", 78) + 28);

    order = Controls.valid(prefs.getString("controls", "0123"));
    Arrays.fill(tiles, null);
    for (char ch : order.toCharArray()) {
      final int id = ch - '0';
      tiles[id] = new Tile(r, title(id, c, route), Controls.icons[id], () -> perform(id, c));
    }
    gap(bottom, getResources().getConfiguration().screenHeightDp >= 700 ? 20 : 14);
    LinearLayout endRow = put(bottom, row(), -1, 66);
    if (tiles[3] == null) {
      put(endRow, new Space(this), 48, 48);
    }
    LinearLayout slot = put(endRow, col(), 0, 66);
    TextView end = btn(0xe0b1, "End call", BG, c::disconnect);
    end.setTextSize(32);
    callButton(slot, end, RED, false);
    if (tiles[3] == null) put(endRow, btn(0xe5d4, "More", FG, () -> perform(3, c)), 48, 48);
    syncControls(c, audio, false);
    stage.addOnLayoutChangeListener(
        (v, l, t, right, b, ol, ot, orr, ob) -> {
          if (v == drawer.getParent() && b - t != ob - ot && openHeight > 0)
            position(openHeight, drawer.getLayoutParams().height);
        });
  }

  LinearLayout cachedPad, fixed;
  View portrait;
  int openHeight;
  int previousRoute = 1;
  String order;
  Tile[] tiles = new Tile[7];
  int pending;
  Runnable expire =
      () -> {
        pending = 0;
        if (current != null
            && current == main()
            && this.drawer != null
            && prev != Call.STATE_RINGING) audioChanged(audioState());
      };

  String title(int id, Call c, int route) {
    if (id == 4 && state(c) == Call.STATE_HOLDING) return "Resume";
    if (id == 6 && route == 2) return "Phone";
    return Controls.names[id];
  }

  boolean available(int id, Call c, CallAudioState a) {
    if (id == 4)
      return c.getDetails().can(Call.Details.CAPABILITY_HOLD) || state(c) == Call.STATE_HOLDING;
    if (id == 6) return a != null && (a.getSupportedRouteMask() & 2) != 0;
    return true;
  }

  void perform(int id, Call c) {
    if (service == null || c != main()) return;
    CallAudioState a = audioState();
    int route = a == null ? 1 : a.getRoute();
    switch (id) {
      case 0:
        if (a != null) service.setMuted(!a.isMuted());
        break;
      case 1:
        pad = !pad;
        more = false;
        break;
      case 2:
        if (pending != 0) return;
        if (route != 8) previousRoute = route;
        pending =
            route != 8 ? 8 : ((a.getSupportedRouteMask() & previousRoute) != 0 ? previousRoute : 5);
        if (pending == 8) near(false);
        tones.postDelayed(expire, 1800);
        service.route(pending);
        break;
      case 3:
        more = !more;
        pad = false;
        break;
      case 4:
        if (state(c) == Call.STATE_HOLDING) c.unhold();
        else c.hold();
        break;
      case 5:
        open(
            new Intent(this, Main.class)
                .setAction(Intent.ACTION_DIAL)
                .addFlags(Intent.FLAG_ACTIVITY_NEW_TASK));
        break;
      case 6:
        devices(c);
        break;
    }
    syncControls(c, audioState(), true);
  }

  ScrollView drawer;
  LinearLayout tray;
  String panel = "";
  android.animation.ValueAnimator expand;

  class Tile {
    TextView glyph, caption;
    LinearLayout container;
    float fraction;
    boolean selected;
    int size;
    android.animation.ValueAnimator running;
    android.graphics.drawable.GradientDrawable surface;

    Tile(LinearLayout row, String label, int code, Runnable action) {
      container = put(row, col(), 0, -1);
      container.setGravity(17);
      size =
          Math.max(
              48,
              Math.min(
                  prefs.getInt("tileSize", 78),
                  (getResources().getConfiguration().screenWidthDp - (floatingPanel ? 68 : 48))
                      / 4));
      glyph = put(container, icon(code, Math.max(25, size * 43 / 100), FG), size, size);
      surface = shape(SOFT, size);
      glyph.setBackground(surface);
      gap(container, 7);
      caption = put(container, txt(label, 14, FG), -1, 20);
      caption.setAutoSizeTextTypeUniformWithConfiguration(10, 14, 1, 2);
      container.setOnClickListener(
          v -> {
            if (service != null && current == main()) {
              action.run();
              buzz(v, "callBuzz");
            }
          });
      container.setOnTouchListener(
          (v, e) -> {
            int a = e.getActionMasked();
            if (a == MotionEvent.ACTION_DOWN) {
              glyph.animate().cancel();
              glyph
                  .animate()
                  .scaleX(.94f)
                  .scaleY(.94f)
                  .setDuration(ms(78))
                  .setInterpolator(ease)
                  .start();
              surface.setColor(tone(selected ? accent : SOFT, selected ? BG : accent, .22f));
            } else if (a == MotionEvent.ACTION_UP || a == MotionEvent.ACTION_CANCEL) {
              draw(fraction);
              glyph
                  .animate()
                  .scaleX(1)
                  .scaleY(1)
                  .setDuration(ms(165))
                  .setInterpolator(ease)
                  .start();
            }
            return false;
          });
      container.setContentDescription(label);
    }

    void draw(float t) {
      fraction = t;
      surface.setCornerRadius(d(size * (.5f - .22f * t)));
      surface.setColor(tone(SOFT, accent, t));
      glyph.setTextColor(tone(FG, BG, Math.min(1f, Math.max(0f, (t - .28f) * 3f))));
    }

    void set(boolean on, boolean motion) {
      if (on == selected && motion) return;
      selected = on;
      container.setSelected(on);
      container.setStateDescription(on ? "On" : "Off");
      if (running != null) running.cancel();
      float target = on ? 1 : 0;
      if (!motion) {
        draw(target);
        return;
      }
      running = android.animation.ValueAnimator.ofFloat(fraction, target);
      running.setDuration(ms(165));
      running.setInterpolator(ease);
      running.addUpdateListener(a -> draw((Float) a.getAnimatedValue()));
      running.start();
    }
  }

  void syncControls(Call c, CallAudioState audio, boolean motion) {
    int route = audio == null ? 1 : audio.getRoute();

    for (int id = 0; id < tiles.length; id++) {
      Tile t = tiles[id];
      if (t == null) continue;
      boolean enabled = available(id, c, audio);
      t.container.setEnabled(enabled);
      t.container.setAlpha(enabled ? 1f : .42f);
      String label = id == 2 && pending != 0 ? "Switching…" : title(id, c, route);
      if (!label.contentEquals(t.caption.getText())) {
        t.caption.setText(label);
        t.container.setContentDescription(label);
      }
      t.set(
          id == 0
              ? audio != null && audio.isMuted()
              : id == 1
                  ? pad
                  : id == 2
                      ? route == 8
                      : id == 3
                          ? more
                          : id == 4 ? state(c) == Call.STATE_HOLDING : id == 6 && route == 2,
          motion);
    }
    String target =
        pad
            ? "pad"
            : more
                ? "more:" + route + ":" + (audio == null ? 0 : audio.getSupportedRouteMask())
                : "";
    if (target.equals(panel)) return;
    panel = target;
    if (expand != null) expand.cancel();
    int start = openHeight;
    int end = 0;
    if (!target.isEmpty()) {
      if (!pad || cachedPad.getParent() != tray) {
        tray.removeAllViews();
        if (pad) tray.addView(cachedPad, new LinearLayout.LayoutParams(-1, -2));
        else fillTray(c, audio, route);
      }
      int width =
          Math.max(
              1,
              (root.getWidth() > 0
                      ? root.getWidth()
                      : getResources().getDisplayMetrics().widthPixels)
                  - d(floatingPanel ? 52 : 32));
      tray.measure(
          View.MeasureSpec.makeMeasureSpec(width, View.MeasureSpec.EXACTLY),
          View.MeasureSpec.makeMeasureSpec(0, View.MeasureSpec.UNSPECIFIED));
      int stage = ((View) drawer.getParent()).getHeight();
      if (stage <= 0)
        stage = Math.max(d(150), d(getResources().getConfiguration().screenHeightDp - 252));
      end = Math.min(tray.getMeasuredHeight() + d(18), Math.max(d(72), stage - d(pad ? 78 : 106)));
      drawer.getLayoutParams().height = motion ? Math.max(start, end) : end;
      drawer.requestLayout();
      drawer.scrollTo(0, 0);
      drawer.setVisibility(View.VISIBLE);
      if (!floatingPanel) bg(fixed, BAR, 0);
    }
    final int height = drawer.getLayoutParams().height;
    if (!motion || start == end) {
      position(end, height);
      if (end == 0) closed();
      return;
    }
    int goal = end;
    expand = android.animation.ValueAnimator.ofInt(start, end);
    expand.setDuration(ms(end == 0 ? 205 : 265));
    expand.setInterpolator(new android.view.animation.PathInterpolator(.22f, .02f, .14f, 1f));
    expand.addUpdateListener(a -> position((int) a.getAnimatedValue(), height));
    expand.addListener(
        new android.animation.AnimatorListenerAdapter() {
          boolean stopped;

          public void onAnimationCancel(android.animation.Animator a) {
            stopped = true;
          }

          public void onAnimationEnd(android.animation.Animator a) {
            if (stopped) return;
            if (goal == 0) closed();
            else if (height != goal) {
              drawer.getLayoutParams().height = goal;
              drawer.requestLayout();
              position(goal, goal);
            }
          }
        });
    expand.start();
  }

  void closed() {
    drawer.setVisibility(View.INVISIBLE);
    if (floatingPanel) bg(fixed, BAR, 32);
    else sheetSurface(fixed);
  }

  void position(int exposed, int height) {
    openHeight = exposed;
    drawer.setTranslationY(Math.max(0, height - exposed));

    drawer.setAlpha(1f);
    if (portrait != null && portrait.getParent() != null) {
      int room = ((View) portrait.getParent()).getHeight();
      float scale = Travel.portraitScale(room, exposed, portrait.getHeight());
      portrait.setScaleX(scale);
      portrait.setScaleY(scale);
      portrait.setTranslationY(-exposed * .5f);
      portrait.setAlpha(Math.min(1, scale * 2));
    }
  }

  void action(LinearLayout parent, String title, int ic, Runnable command) {
    LinearLayout item = put(parent, row(), -1, 54);
    bg(item, SOFT, 24);
    pad(item, 20, 0);
    put(item, icon(ic, 23, accent), 28, -1);
    gap(item, 16);
    put(item, left(title, 16, FG), 0, -1);
    item.setOnClickListener(
        v -> {
          if (service != null && more) command.run();
        });
    item.setForeground(
        new android.graphics.drawable.RippleDrawable(
            android.content.res.ColorStateList.valueOf(0x30ffffff), null, shape(-1, 24)));
    gap(parent, 8);
  }

  Runnable stopTone;
  final Handler tones = new Handler(Looper.getMainLooper());

  void makePad(Call c, LinearLayout bottom) {
    LinearLayout header = put(bottom, row(), -1, 48);
    TextView display = put(header, left(digits, 24, FG), 0, -1);
    display.setTextDirection(View.TEXT_DIRECTION_LTR);
    display.setEllipsize(android.text.TextUtils.TruncateAt.START);
    display.setHint("Keypad");
    display.setHintTextColor(DIM);
    display.setLetterSpacing(.045f);
    pad(display, 10, 0);
    TextView close =
        put(
            header,
            btn(
                0xe5cf,
                "Hide keypad",
                FG,
                () -> {
                  if (service != null && current == c) {
                    pad = false;
                    syncControls(c, audioState(), true);
                  }
                }),
            48,
            48);
    bg(close, SOFT, 25);
    gap(bottom, 8);
    showPad(
        bottom,
        k -> {
          char key = k.charAt(0);
          if (!pad || current != c || main() != c) return;
          digits += key;
          display.setText(digits);
          if (stopTone != null) {
            tones.removeCallbacks(stopTone);
            stopTone.run();
          }
          c.playDtmfTone(key);
          digitPulse(display);
          stopTone =
              () -> {
                c.stopDtmfTone();
                stopTone = null;
              };
          tones.postDelayed(stopTone, 115);
        });
  }

  void fillTray(Call c, CallAudioState audio, int route) {
    LinearLayout bottom = tray;
    if (more) {
      if (state(c) == Call.STATE_ACTIVE)
        action(
            bottom,
            service.recorder.owns(c) ? "Stop recording" : "Record call",
            0xe061,
            () -> record(c));
      action(bottom, "Audio devices", 0xe1a7, () -> devices(c));
      if (!number(c).isEmpty()) action(bottom, "Call notes", 0xe3c9, () -> note(number(c)));
      for (int i = 0; i < 7; i++) {
        final int id = i;
        if (id != 3 && tiles[id] == null && available(id, c, audio))
          action(bottom, title(id, c, route), Controls.icons[id], () -> perform(id, c));
      }
      for (Call other : lines)
        if (other != c && state(other) == Call.STATE_HOLDING)
          action(bottom, "Swap · " + name(other), 0xe0d7, other::unhold);
      if (!c.getConferenceableCalls().isEmpty())
        action(
            bottom,
            "Merge calls",
            0xe252,
            () -> {
              if (!c.getConferenceableCalls().isEmpty())
                c.conference(c.getConferenceableCalls().get(0));
            });
      if (bottom.getChildCount() == 0)
        put(bottom, txt("No other actions available", 16, DIM), -1, 56);
    }
  }

  void incoming(LinearLayout page, Call c, int mode) {
    if (!number(c).isEmpty())
      put(
          page,
          pill(
              "Message",
              0xe0c9,
              CARD,
              () -> {
                quickReply(c);
              }),
          158,
          46);

    gap(page, 18);
    LinearLayout actions = put(page, col(), -1, -2);
    pad(actions, 12, 0);
    ringActions(
        actions,
        mode,
        () -> {
          if (current == c && state(c) == Call.STATE_RINGING) c.reject(false, null);
        },
        () -> {
          if (current == c && state(c) == Call.STATE_RINGING) c.answer(0);
        });
    gap(page, 24);
  }

  float swipeX, swipeY;
  boolean minimizing;

  @Override
  public boolean dispatchTouchEvent(MotionEvent e) {
    if (e.getActionMasked() == 0) {
      swipeX = e.getRawX();
      swipeY = e.getRawY();
      minimizing =
          current != null
              && prev == Call.STATE_ACTIVE
              && !pad
              && !more
              && swipeY > safe.top + d(30)
              && swipeY < root.getHeight() * .53f
              && prefs.getBoolean("minimize", true);
    }
    if (e.getActionMasked() == MotionEvent.ACTION_POINTER_DOWN) minimizing = false;
    if (minimizing
        && e.getActionMasked() == 1
        && e.getRawY() - swipeY > d(100)
        && Math.abs(e.getRawX() - swipeX) < d(65)
        && current == main()
        && prev == Call.STATE_ACTIVE) {
      minimizing = false;
      if (getSystemService(KeyguardManager.class).isKeyguardLocked()) {
        toast("Unlock to minimize");
        return true;
      }
      open(
          new Intent(this, Main.class)
              .addFlags(
                  Intent.FLAG_ACTIVITY_NEW_TASK
                      | Intent.FLAG_ACTIVITY_CLEAR_TOP
                      | Intent.FLAG_ACTIVITY_SINGLE_TOP));
      return true;
    }
    return super.dispatchTouchEvent(e);
  }

  void quickReply(Call c) {
    String[] choices = {reply(0), reply(1), reply(2), "Write a message"};
    new AlertDialog.Builder(this)
        .setTitle("Decline and draft a message")
        .setItems(
            choices,
            (d, i) -> {
              if (c != main() || state(c) != Call.STATE_RINGING) return;
              String n = number(c);
              Intent draft = new Intent(Intent.ACTION_SENDTO, Uri.fromParts("smsto", n, null));
              if (i < 3) draft.putExtra("sms_body", choices[i]);
              try {
                startActivity(draft);
                c.reject(false, null);
              } catch (RuntimeException fail) {
                toast("Messaging unavailable");
              }
            })
        .setNegativeButton("Cancel", null)
        .show();
  }

  void devices(Call c) {
    if (service == null) return;
    ArrayList<String> names = new ArrayList<>();
    ArrayList<Runnable> actions = new ArrayList<>();
    service.options(names, actions);
    if (names.isEmpty()) {
      toast("No audio devices available");
      return;
    }
    new AlertDialog.Builder(this)
        .setTitle("Call audio")
        .setItems(
            names.toArray(new String[0]),
            (d, i) -> {
              if (service == null || c != main()) return;
              try {
                actions.get(i).run();
              } catch (RuntimeException e) {
                toast("Audio device disconnected");
              }
            })
        .show();
  }

  Call pendingRecording;

  void recordChanged() {
    lastLayout = "";
    if (Line.ui == this && main() != null) render();
  }

  void record(Call call) {
    if (service == null || call != main()) return;
    if (service.recorder.active()) {
      service.recorder.stop(this);
      recordChanged();
      return;
    }
    if (state(call) != Call.STATE_ACTIVE || lines.size() != 1) {
      toast("Recording needs one connected call");
      return;
    }
    if (getSystemService(KeyguardManager.class).isKeyguardLocked()) {
      toast("Unlock before recording");
      return;
    }
    if (!ok(Recorder.CAPTURE)) {
      new AlertDialog.Builder(this)
          .setTitle("Call audio unavailable")
          .setMessage(
              "This installation lacks privileged call audio access. Check Menu → Call recordings."
                  + " Flux won’t substitute a microphone recording.")
          .setPositiveButton("OK", null)
          .show();
      return;
    }
    if (!ok(android.Manifest.permission.RECORD_AUDIO)) {
      pendingRecording = call;
      requestPermissions(new String[] {android.Manifest.permission.RECORD_AUDIO}, 202);
      return;
    }
    new AlertDialog.Builder(this)
        .setTitle("Record both sides?")
        .setMessage(
            "Get everyone’s permission first. Recording stays on this device and stops if you leave"
                + " this screen or put the call on hold.")
        .setNegativeButton("Cancel", null)
        .setPositiveButton(
            "Start recording",
            (dialog, which) -> {
              if (service == null
                  || Line.ui != this
                  || main() != call
                  || state(call) != Call.STATE_ACTIVE
                  || getSystemService(KeyguardManager.class).isKeyguardLocked()) return;
              if (service.recorder.start(this, call)) {
                more = false;
                recordChanged();
              } else toast("The device couldn’t start call audio capture");
            })
        .show();
  }

  @Override
  public void onRequestPermissionsResult(int code, String[] permissions, int[] results) {
    super.onRequestPermissionsResult(code, permissions, results);
    if (code == 202) {
      Call c = pendingRecording;
      pendingRecording = null;
      if (c != null && c == main() && ok(android.Manifest.permission.RECORD_AUDIO)) record(c);
      else toast("Recording didn’t start");
    }
  }
}
