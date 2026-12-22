package app.flux.phone;

import static android.Manifest.permission.*;

import android.app.*;
import android.app.role.*;
import android.content.*;
import android.database.*;
import android.net.*;
import android.os.*;
import android.provider.*;
import android.provider.ContactsContract.*;
import android.provider.ContactsContract.CommonDataKinds.Phone;
import android.provider.ContactsContract.Contacts;
import android.provider.ContactsContract.Intents;
import android.provider.Settings;
import android.speech.*;
import android.telephony.*;
import android.text.*;
import android.view.*;
import android.view.inputmethod.*;
import android.widget.*;
import java.text.SimpleDateFormat;
import java.util.*;

public class Main extends Base {
  static class P {
    String name, num, photo, group, info;
    long id, date, duration;
    String t9, digits, matchKey = "";
    int type;
    boolean star, first, last;

    P(String n, String x, String p) {
      name = n == null || n.trim().isEmpty() ? x : n.trim();
      num = x;
      photo = p;
    }
  }

  List<P> contacts = new ArrayList<>(), history = new ArrayList<>(), shown = new ArrayList<>();
  ListView list;
  EditText query;
  LinearLayout nav, fab, head, filters, top, banner;
  TextView fabLabel;
  boolean missed, compact;
  int tab, generation;
  String pending;
  BaseAdapter adapter;
  RoleManager roles;

  FrameLayout me, preview;
  Sheet profileSheet;
  android.graphics.Bitmap savedFace, draftFace;
  boolean changedPhoto;
  EditText[] fields;
  final String[] keys = {"name", "phone", "email", "home", "work", "notes"};
  final String[] labels = {"Name", "Mobile", "Email", "Home address", "Work", "About me"};

  java.io.File myPhoto() {
    return new java.io.File(getFilesDir(), "profile.jpg");
  }

  void paintMe(FrameLayout frame, int size, String n, android.graphics.Bitmap photo) {
    frame.removeAllViews();
    Monogram v = new Monogram(this, n, size, 0);
    if (photo != null) v.show(photo);
    frame.addView(v, new FrameLayout.LayoutParams(d(size), d(size), 17));
    if (frame == me) frame.setContentDescription(n.isEmpty() ? "My profile" : "My profile, " + n);
  }

  void updateMe() {
    paintMe(me, 38, prefs.getString("me.name", ""), savedFace);
  }

  void readMe() {
    updateMe();
    pool.execute(
        () -> {
          try {
            android.graphics.Bitmap b;
            if (myPhoto().exists())
              b = squarePhoto(android.graphics.ImageDecoder.createSource(myPhoto()), 512);
            else if (!prefs.contains("me.photo") && ok(READ_CONTACTS))
              b =
                  squarePhoto(
                      android.graphics.ImageDecoder.createSource(
                          getContentResolver(),
                          Uri.withAppendedPath(Profile.CONTENT_URI, "display_photo")),
                      512);
            else return;
            runOnUiThread(
                () -> {
                  if (!isDestroyed() && !changedPhoto) {
                    savedFace = b;
                    updateMe();
                    if (profileSheet != null && profileSheet.isShowing()) {
                      draftFace = b;
                      paintMe(preview, 84, "", b);
                    }
                  }
                });
          } catch (Exception ignored) {
          }
        });
  }

  void profile() {
    Sheet s = profileSheet = new Sheet("My profile", "Saved on this device in Flux Phone");
    draftFace = savedFace;
    changedPhoto = false;
    preview = put(s.body, new FrameLayout(this), 90, 90);
    bg(preview, SOFT, 60);
    paintMe(preview, 84, prefs.getString("me.name", ""), draftFace);
    Runnable pick =
        () -> {
          try {
            startActivityForResult(
                new Intent(Intent.ACTION_OPEN_DOCUMENT)
                    .addCategory(Intent.CATEGORY_OPENABLE)
                    .setType("image/*"),
                70);
          } catch (Exception e) {
            toast("Image picker unavailable");
          }
        };
    preview.setContentDescription("Choose profile photo");
    click(preview, pick);
    gap(s.body, 10);
    LinearLayout buttons = put(s.body, row(), -1, 44);
    put(buttons, pill("Change photo", 0xe412, SOFT, pick), 0, -1);
    gap(buttons, 8);
    put(
        buttons,
        pill(
            "Remove",
            0,
            SOFT,
            () -> {
              draftFace = null;
              changedPhoto = true;
              paintMe(preview, 84, fields[0].getText().toString(), null);
            }),
        96,
        -1);
    fields = new EditText[keys.length];
    for (int i = 0; i < keys.length; i++) {
      gap(s.body, 10);
      TextView label = put(s.body, left(labels[i], 13, DIM), -1, 22);
      pad(label, 8, 0);
      EditText f = fields[i] = put(s.body, new EditText(this), -1, i == 5 ? 76 : 50);
      bg(f, SOFT, 16);
      pad(f, 15, 6);
      f.setTextColor(FG);
      f.setTypeface(regular);
      f.setTextSize(16);
      f.setSingleLine(i != 5);
      f.setInputType(
          i == 1
              ? InputType.TYPE_CLASS_PHONE
              : i == 2
                  ? InputType.TYPE_CLASS_TEXT | InputType.TYPE_TEXT_VARIATION_EMAIL_ADDRESS
                  : i == 5
                      ? InputType.TYPE_CLASS_TEXT | InputType.TYPE_TEXT_FLAG_MULTI_LINE
                      : InputType.TYPE_CLASS_TEXT | InputType.TYPE_TEXT_FLAG_CAP_WORDS);
      f.setHint(labels[i]);
      f.setHintTextColor(0xffa5a9af);
      f.setText(prefs.getString("me." + keys[i], ""));
      f.setImeOptions(i == 5 ? EditorInfo.IME_ACTION_DONE : EditorInfo.IME_ACTION_NEXT);
    }
    fields[0].addTextChangedListener(
        new TextWatcher() {
          public void beforeTextChanged(CharSequence s, int a, int b, int c) {}

          public void onTextChanged(CharSequence s, int a, int b, int c) {}

          public void afterTextChanged(Editable e) {
            if (draftFace == null) paintMe(preview, 84, e.toString(), null);
          }
        });
    gap(s.body, 16);
    LinearLayout controls = put(s.body, row(), -1, 52);
    put(controls, pill("Cancel", 0, SOFT, s::dismiss), 0, -1);
    gap(controls, 10);
    put(
        controls,
        pill(
            "Save",
            0xe5ca,
            accent,
            () -> {
              SharedPreferences.Editor ed = prefs.edit();
              for (int i = 0; i < keys.length; i++)
                ed.putString("me." + keys[i], fields[i].getText().toString().trim());
              if (changedPhoto) {
                savedFace = draftFace;
                ed.putBoolean("me.photo", true);
                android.graphics.Bitmap snapshot = savedFace;
                saveExecutor.execute(
                    () -> {
                      android.util.AtomicFile file = new android.util.AtomicFile(myPhoto());
                      java.io.FileOutputStream out = null;
                      try {
                        if (snapshot == null) {
                          file.delete();
                          return;
                        }
                        out = file.startWrite();
                        if (!snapshot.compress(
                            android.graphics.Bitmap.CompressFormat.JPEG, 92, out))
                          throw new java.io.IOException();
                        file.finishWrite(out);
                      } catch (Exception e) {
                        file.failWrite(out);
                        runOnUiThread(() -> toast("Could not save the photo"));
                      }
                    });
              }
              ed.apply();
              updateMe();
              s.dismiss();
            }),
        0,
        -1);
    s.getWindow()
        .setSoftInputMode(
            WindowManager.LayoutParams.SOFT_INPUT_ADJUST_RESIZE
                | WindowManager.LayoutParams.SOFT_INPUT_STATE_ALWAYS_HIDDEN);
    s.show();
    s.setOnDismissListener(
        dialog -> {
          if (profileSheet == s) {
            profileSheet = null;
            draftFace = null;
            fields = null;
            preview = null;
          }
        });
  }

  static final java.util.concurrent.ExecutorService saveExecutor =
      java.util.concurrent.Executors.newSingleThreadExecutor();

  void picked(Uri uri) {
    Sheet target = profileSheet;
    if (target == null) return;
    pool.execute(
        () -> {
          try {
            android.graphics.Bitmap b =
                squarePhoto(
                    android.graphics.ImageDecoder.createSource(getContentResolver(), uri), 512);
            runOnUiThread(
                () -> {
                  if (target == profileSheet && target.isShowing()) {
                    draftFace = b;
                    changedPhoto = true;
                    paintMe(preview, 84, "", b);
                  }
                });
          } catch (Exception e) {
            runOnUiThread(() -> toast("Could not open image"));
          }
        });
  }

  void shapes() {
    Sheet s = new Sheet("Contact shapes", "Applies to contact photos and initials");
    int current = prefs.getInt("shape", 0);
    for (int i = 0; i < Monogram.styles.length; i++) {
      final int choice = i;
      LinearLayout r = put(s.body, row(), -1, 62);
      bg(r, SOFT, 18);
      pad(r, 14, 0);
      put(r, new Monogram(this, i == 6 ? "M" : "A", 44, i), 44, 44);
      gap(r, 16);
      put(r, left(Monogram.styles[i], 17, FG), 0, -1);
      if (i == current) put(r, icon(0xe5ca, 24, accent), 34, -1);
      click(
          r,
          () -> {
            prefs.edit().putInt("shape", choice).apply();
            s.dismiss();
            refresh();
            fadeList();
          });
      gap(s.body, 5);
    }
    s.show();
  }

  boolean searching;
  LinearLayout search, floatRow;
  TextView searchGlyph;

  @Override
  int topSurface() {
    return searching ? BAR : BG;
  }

  boolean floating, collapsed;
  P expanded;
  float downY;

  @Override
  int bottomSurface() {
    return floating || searching ? BG : BAR;
  }

  FrameLayout contentFrame;
  int systemBottom;
  float fold, cut;
  android.animation.ValueAnimator folding;

  @Override
  int insetBottom(int height) {
    if (!floating || contentFrame == null) return height;
    if (systemBottom != height) {
      systemBottom = height;
      ((FrameLayout.LayoutParams) nav.getLayoutParams()).bottomMargin = height + d(10);
      ((FrameLayout.LayoutParams) floatRow.getLayoutParams()).bottomMargin = height + d(84);
      updatePadding();
      contentFrame.requestLayout();
    }
    return 0;
  }

  void updatePadding() {
    int extra = floating ? systemBottom : 0;
    list.setPadding(
        d(14),
        0,
        d(letters == null ? 14 : 32),
        extra + d(searching ? 12 : 68 + (floating ? 168 : 98)));
  }

  void offsetHeader(float fraction) {
    fold = fraction;
    float dy = -d(68) * fraction;
    head.setTranslationY(dy);
    head.setAlpha(1 - fraction);
    search.setTranslationY(searching ? 0 : d(68) + dy);
    banner.setTranslationY(searching ? 0 : d(68) + dy);
    list.setTranslationY(searching ? 0 : d(68) + dy);
  }

  void collapseHeader(boolean hide) {
    if (searching || collapsed == hide || hide && !prefs.getBoolean("collapse", true)) return;
    collapsed = hide;
    if (folding != null) folding.cancel();
    folding = android.animation.ValueAnimator.ofFloat(fold, hide ? 1 : 0);
    folding.setDuration(ms(220));
    folding.setInterpolator(ease);
    folding.addUpdateListener(a -> offsetHeader((float) a.getAnimatedValue()));
    folding.start();
  }

  void direction(boolean down) {
    if (searching) return;
    shrink(down);
    collapseHeader(down);
  }

  void searchMode(boolean active) {
    if (searching == active) return;
    searching = active;
    if (folding != null) folding.cancel();
    offsetHeader(0);
    shrink(false);

    collapsed = false;
    expanded = null;
    root.invalidate();
    if (!active) {
      hide();
      query.setText("");
    }
    android.transition.ChangeBounds bounds = new android.transition.ChangeBounds();
    bounds.addTarget(search);
    bounds.addTarget((View) list.getParent());
    bounds.setDuration(ms(195));
    bounds.setInterpolator(ease);
    android.transition.TransitionManager.beginDelayedTransition(root, bounds);
    head.setVisibility(active ? 8 : 0);
    nav.setVisibility(active ? 8 : 0);
    floatRow.setVisibility(active ? 8 : 0);
    LinearLayout.LayoutParams p = (LinearLayout.LayoutParams) search.getLayoutParams();
    int edge = active ? 0 : d(14);
    p.setMargins(edge, active ? 0 : d(12), edge, active ? d(6) : d(18));
    p.height = d(active ? 68 : 58);
    search.setLayoutParams(p);
    bg(search, active ? BAR : SOFT, active ? 0 : 44);
    pad(search, active ? 14 : 7, 0);
    searchGlyph.setText(active ? "\ue5c4" : "\ue8b6");
    searchGlyph.setContentDescription(active ? "Back" : "Search");
    weight(query, active);
    updatePadding();
    refresh();
    list.setSelection(0);
    fadeList();
  }

  @Override
  public void onBackPressed() {
    if (searching) searchMode(false);
    else super.onBackPressed();
  }

  boolean role() {
    return roles.isRoleHeld(RoleManager.ROLE_DIALER);
  }

  protected void onCreate(Bundle b) {
    super.onCreate(b);
    if (b != null) {
      posterKey = b.getString("posterKey");
      String audio = b.getString("audioExport");
      if (audio != null && audio.matches("[0-9 -]+[.]m4a"))
        exportFile = new java.io.File(Recorder.library(this), audio);
    }
    roles = getSystemService(RoleManager.class);
    if (b != null) {
      tab = b.getInt("tab");
      missed = b.getBoolean("missed");
    }
    floating = prefs.getBoolean("floating", false);
    head = put(root, row(), -1, 68);
    ((LinearLayout.LayoutParams) head.getLayoutParams()).bottomMargin = -d(68);
    pad(head, 17, 0);
    put(head, logo(), 46, 46);
    gap(head, 12);
    put(head, left("flux phone", 27, FG), 0, -1);
    me = put(head, new FrameLayout(this), 44, 44);
    bg(me, SOFT, 44);
    readMe();
    click(me, this::myCard);
    search = put(root, row(), -1, 58);
    LinearLayout.LayoutParams sl = (LinearLayout.LayoutParams) search.getLayoutParams();
    sl.setMargins(d(14), d(12), d(14), d(18));
    bg(search, SOFT, 44);
    pad(search, 7, 0);
    searchGlyph = put(search, icon(0xe8b6, 25, FG), 42, -1);
    searchGlyph.setContentDescription("Search");
    searchGlyph.setOnClickListener(
        v -> {
          if (searching) searchMode(false);
          else {
            query.requestFocus();
            getSystemService(InputMethodManager.class).showSoftInput(query, 0);
          }
        });
    query = put(search, new EditText(this), 0, -1);
    query.setBackground(null);
    query.setHint("Search contacts");
    query.setHintTextColor(FG);
    query.setTypeface(bold);
    query.setTextSize(17);
    query.setSingleLine();
    query.setImeOptions(EditorInfo.IME_ACTION_SEARCH);
    query.setTextColor(FG);
    pad(query, 6, 0);
    TextView voice =
        put(
            search,
            btn(
                0xe029,
                "Voice search",
                BG,
                () -> {
                  if (query.length() > 0) {
                    query.setText("");
                    return;
                  }
                  try {
                    startActivityForResult(
                        new Intent(RecognizerIntent.ACTION_RECOGNIZE_SPEECH)
                            .putExtra(
                                RecognizerIntent.EXTRA_LANGUAGE_MODEL,
                                RecognizerIntent.LANGUAGE_MODEL_FREE_FORM),
                        3);
                  } catch (Exception e) {
                    toast("Voice search is unavailable");
                  }
                }),
            44,
            44);
    bg(voice, accent, 32);
    banner = put(root, col(), -1, -2);
    pad(banner, 14, 0);
    FrameLayout frame = contentFrame = put(root, new FrameLayout(this), -1, 0);

    list =
        new ListView(this) {

          float baseY, downX;

          @Override
          public boolean dispatchTouchEvent(MotionEvent e) {
            int action = e.getActionMasked();
            float y = e.getRawY(), x = e.getRawX();
            if (action == 0) {
              downY = y;
              downX = x;
              baseY = getTranslationY();
            }
            if (action == 2
                && e.getPointerCount() == 1
                && Math.abs(y - downY) > d(12)
                && Math.abs(y - downY) > Math.abs(x - downX)) {
              if (y > downY) direction(false);
              else if (canScrollVertically(1)) direction(true);
              downY = y;
              downX = x;
            }
            float delta = getTranslationY() - baseY;
            e.offsetLocation(0, delta);
            try {
              return super.dispatchTouchEvent(e);
            } finally {
              e.offsetLocation(0, -delta);
            }
          }
        };
    list.setDivider(null);
    list.setSelector(android.R.color.transparent);
    list.setVerticalScrollBarEnabled(false);
    list.setClipToPadding(false);
    updatePadding();
    offsetHeader(0);
    frame.addView(list);
    top = col();
    list.addHeaderView(top, null, false);
    adapter =
        new BaseAdapter() {
          public int getCount() {
            return shown.size();
          }

          public P getItem(int i) {
            return shown.get(i);
          }

          public long getItemId(int i) {
            return i;
          }

          public View getView(int i, View v, ViewGroup p) {
            return card(getItem(i), v);
          }
        };
    list.setAdapter(adapter);
    floatRow = row();
    FrameLayout.LayoutParams fp =
        new FrameLayout.LayoutParams(-2, d(62), Gravity.BOTTOM | Gravity.RIGHT);
    fp.setMargins(0, 0, d(15), d(floating ? 84 : 16));
    frame.addView(floatRow, fp);
    TextView add = put(floatRow, btn(0xe7fe, "New contact", BG, () -> create("")), 52, 52);
    bg(add, accent, 30);
    add.setTag("add");
    gap(floatRow, 10);
    fab =
        put(
            floatRow,
            new LinearLayout(this) {
              @Override
              public boolean dispatchTouchEvent(MotionEvent event) {
                if (event.getActionMasked() == 0 && event.getX() < cut) return false;
                return super.dispatchTouchEvent(event);
              }
            },
            156,
            60);
    fab.setGravity(17);
    fab.setLayoutDirection(View.LAYOUT_DIRECTION_LTR);
    fab.setOutlineProvider(
        new ViewOutlineProvider() {
          public void getOutline(View v, android.graphics.Outline outline) {
            outline.setRoundRect(Math.round(cut), 0, v.getWidth(), v.getHeight(), d(18));
          }
        });
    fab.setClipToOutline(true);
    fab.setBackgroundColor(accent);
    fab.setElevation(d(4));
    fab.setContentDescription("Keypad");
    put(fab, icon(0xe0bc, 27, onAccent), 60, -1);
    fabLabel = put(fab, txt("Keypad", 18, onAccent), 0, -1);
    fabLabel.setPadding(0, 0, d(17), 0);
    click(fab, () -> keypad(""));
    if (floating) {
      nav = row();
      FrameLayout.LayoutParams np = new FrameLayout.LayoutParams(-1, d(60), Gravity.BOTTOM);
      np.setMargins(d(12), 0, d(12), d(10));
      frame.addView(nav, np);
      bg(nav, BAR, 34);
      nav.setElevation(d(5));
    } else {
      nav = put(root, row(), -1, 74);
      bg(nav, BAR, 0);
    }
    navbar(-1);
    query.addTextChangedListener(
        new TextWatcher() {
          public void beforeTextChanged(CharSequence s, int a, int b, int c) {}

          public void onTextChanged(CharSequence s, int a, int b, int c) {}

          public void afterTextChanged(Editable s) {
            voice.setText(s.length() == 0 ? "\ue029" : "\ue5cd");
            voice.setContentDescription(s.length() == 0 ? "Voice search" : "Clear");
            refresh();
            list.setSelection(0);
          }
        });
    list.setOnScrollListener(
        new AbsListView.OnScrollListener() {
          public void onScrollStateChanged(AbsListView v, int state) {
            if (state == SCROLL_STATE_IDLE && !v.canScrollVertically(-1)) direction(false);
          }

          public void onScroll(AbsListView v, int i, int c, int n) {}
        });
    root.setFocusableInTouchMode(true);
    root.requestFocus();

    enter(floatRow, 18, 75);
    query.setOnEditorActionListener(
        (v, action, event) -> {
          hide();
          return true;
        });
    query.setOnFocusChangeListener(
        (v, focus) -> {
          if (focus) searchMode(true);
        });
    query.setOnClickListener(v -> searchMode(true));
    search.setOnClickListener(
        x -> {
          query.requestFocus();
          getSystemService(InputMethodManager.class).showSoftInput(query, 0);
        });
    handle(getIntent());
    if (b != null && b.getStringArray("draft") != null) {
      String[] draft = b.getStringArray("draft");
      profile();
      for (int j = 0; j < fields.length; j++) fields[j].setText(draft[j]);
    }
    if (pending == null && !role() && !prefs.getBoolean("asked", false)) {
      prefs.edit().putBoolean("asked", true).apply();
      requestRole();
    }
  }

  android.animation.ValueAnimator anim;

  void fadeList() {
    list.animate().cancel();
    list.setAlpha(.72f);
    list.animate().alpha(1).setDuration(ms(160)).setInterpolator(ease).start();
  }

  void shrink(boolean small) {
    if (fab == null || compact == small) return;
    compact = small;
    if (anim != null) anim.cancel();
    float distance = d(156) - d(60);
    anim = android.animation.ValueAnimator.ofFloat(cut, small ? distance : 0);
    anim.setDuration(ms(240));
    anim.setInterpolator(ease);
    anim.addUpdateListener(
        a -> {
          cut = (float) a.getAnimatedValue();
          fab.getChildAt(0).setTranslationX(cut);
          fabLabel.setTranslationX(cut);
          fabLabel.setAlpha(Math.max(0, 1 - 1.8f * cut / distance));
          floatRow.getChildAt(0).setTranslationX(cut);
          fab.invalidateOutline();
        });
    anim.start();
  }

  void navbar(int selected) {
    nav.removeAllViews();
    String[] title = destinations;
    String positions = navOrder() + "3";
    int[] code = {0xe924, 0xe838, 0xe7fb, 0xe5d4, 0xe0bc, 0xe889, 0xe855, 0xe8b6};
    int[] outline = {0xe8b5, 0xe83a, 0xe7fc, 0xe5d4, 0xe0bc, 0xe889, 0xe855, 0xe8b6};
    for (int i = 0; i < 4; i++) {
      final int k = positions.charAt(i) - 48;
      LinearLayout n = put(nav, col(), 0, -1);
      n.setGravity(17);
      FrameLayout stack = put(n, new FrameLayout(this), 56, 38);
      if (tab == k) {
        View indicator = new View(this);
        bg(indicator, navFill, 26);
        stack.addView(indicator, new FrameLayout.LayoutParams(-1, d(32), 17));
        if (k == selected) reveal(indicator);
      }
      TextView glyph = icon(tab == k ? code[k] : outline[k], 27, tab == k ? navInk : DIM);
      stack.addView(glyph, new FrameLayout.LayoutParams(-1, -1));
      if (!floating) put(n, txt(title[k], 13, FG), -1, 20);
      else {
        n.setContentDescription(title[k]);
        n.setSelected(tab == k);
        n.setTooltipText(title[k]);
      }
      n.setOnClickListener(
          v -> {
            if (k == 4) {
              keypad("");
              return;
            }
            if (k == 5) {
              stats();
              return;
            }
            if (k == 6) {
              reminders();
              return;
            }
            if (k == 7) {
              searchMode(true);
              query.requestFocus();
              getSystemService(InputMethodManager.class).showSoftInput(query, 0);
              return;
            }
            if (k == 3) {
              menu();
              return;
            }
            boolean changed = tab != k;
            tab = k;
            expanded = null;
            collapseHeader(false);
            hide();
            if (query.length() > 0) query.setText("");
            navbar(k);
            refresh();
            if (changed) fadeList();
            list.setSelection(0);
            shrink(false);
          });
    }
  }

  void hide() {
    query.clearFocus();
    getSystemService(InputMethodManager.class).hideSoftInputFromWindow(query.getWindowToken(), 0);
  }

  void handle(Intent i) {
    if (Intent.ACTION_DIAL.equals(i.getAction()) || Intent.ACTION_VIEW.equals(i.getAction())) {
      pending = i.getData() == null ? "" : i.getData().getSchemeSpecificPart();
      setIntent(new Intent());
    }
  }

  protected void onNewIntent(Intent i) {
    super.onNewIntent(i);
    handle(i);
  }

  protected void onSaveInstanceState(Bundle b) {
    super.onSaveInstanceState(b);
    b.putString("posterKey", posterKey);
    if (exportFile != null) b.putString("audioExport", exportFile.getName());
    if (profileSheet != null && profileSheet.isShowing() && fields != null) {
      String[] draft = new String[fields.length];
      for (int i = 0; i < draft.length; i++) draft[i] = fields[i].getText().toString();
      b.putStringArray("draft", draft);
    }
    b.putInt("tab", tab);
    b.putBoolean("missed", missed);
  }

  static Main foreground;

  Sheet audioPlayback;

  protected void onPause() {
    if (audioPlayback != null) audioPlayback.dismiss();
    if (foreground == this) foreground = null;
    super.onPause();
  }

  protected void onResume() {
    foreground = this;
    super.onResume();
    load();
    if (pending != null && searching) searchMode(false);
    if (pending != null) {
      keypad(pending);
      pending = null;
    }
  }

  void requestRole() {
    if (!role() && roles.isRoleAvailable(RoleManager.ROLE_DIALER))
      startActivityForResult(roles.createRequestRoleIntent(RoleManager.ROLE_DIALER), 1);
    else permissions();
  }

  void permissions() {
    ArrayList<String> p = new ArrayList<>();
    for (String s :
        new String[] {
          READ_CONTACTS, READ_CALL_LOG, CALL_PHONE, READ_PHONE_STATE, POST_NOTIFICATIONS
        }) if (!ok(s) && (!s.equals(POST_NOTIFICATIONS) || Build.VERSION.SDK_INT >= 33)) p.add(s);
    if (!p.isEmpty()) requestPermissions(p.toArray(new String[0]), 2);
    else if (!getSystemService(NotificationManager.class).areNotificationsEnabled())
      open(
          new Intent(Settings.ACTION_APP_NOTIFICATION_SETTINGS)
              .putExtra(Settings.EXTRA_APP_PACKAGE, getPackageName()));
    else load();
  }

  protected void onActivityResult(int a, int b, Intent i) {
    super.onActivityResult(a, b, i);
    if (a == 203) {
      if (b == RESULT_OK && i != null && i.getData() != null && exportFile != null)
        exportAudio(exportFile, i.getData());
      exportFile = null;
      return;
    }
    if ((a == 92 || a == 93) && b == RESULT_OK && i != null && i.getData() != null) {
      transfer(i.getData(), a == 92);
      return;
    }
    if (a == 81 && b == RESULT_OK && i != null && i.getData() != null) {
      posterResult(i.getData());
      return;
    }
    if (a == 70 && b == RESULT_OK && i != null && i.getData() != null) {
      if (profileSheet == null) profile();
      picked(i.getData());
      return;
    }
    if (b == RESULT_OK && a == 1) permissions();
    if (a == 3 && i != null) {
      ArrayList<String> r = i.getStringArrayListExtra(RecognizerIntent.EXTRA_RESULTS);
      if (r != null && !r.isEmpty()) query.setText(r.get(0));
    }
  }

  public void onRequestPermissionsResult(int a, String[] p, int[] r) {
    super.onRequestPermissionsResult(a, p, r);
    load();
    if (a == 5 && ok(WRITE_CONTACTS) && favor != null) star(favor);
  }

  String posterKey;

  void choosePoster(P p) {
    posterKey = "poster." + phoneKey(p.num);
    try {
      startActivityForResult(
          new Intent(Intent.ACTION_OPEN_DOCUMENT)
              .addCategory(Intent.CATEGORY_OPENABLE)
              .setType("image/*")
              .addFlags(
                  Intent.FLAG_GRANT_READ_URI_PERMISSION
                      | Intent.FLAG_GRANT_PERSISTABLE_URI_PERMISSION),
          81);
    } catch (Exception e) {
      toast("No image picker available");
    }
  }

  void posterResult(Uri u) {
    if (posterKey == null) return;
    try {
      getContentResolver().takePersistableUriPermission(u, Intent.FLAG_GRANT_READ_URI_PERMISSION);
    } catch (Exception e) {
      toast("Choose a photo from device storage");
      return;
    }
    String key = posterKey;
    pool.execute(
        () -> {
          try {
            android.graphics.ImageDecoder.decodeBitmap(
                android.graphics.ImageDecoder.createSource(getContentResolver(), u),
                (decoder, info, src) -> decoder.setTargetSize(32, 32));
            runOnUiThread(
                () -> {
                  storePoster(key, u.toString());
                  toast("Call poster saved");
                });
          } catch (Exception e) {
            runOnUiThread(
                () -> {
                  release(u.toString());
                  toast("Could not open this photo");
                });
          }
        });
  }

  void release(String old) {
    if (old == null || prefs.getAll().containsValue(old)) return;
    try {
      getContentResolver()
          .releasePersistableUriPermission(Uri.parse(old), Intent.FLAG_GRANT_READ_URI_PERMISSION);
    } catch (Exception ignored) {
    }
  }

  void storePoster(String key, String uri) {
    String previous = prefs.getString(key, null);
    prefs.edit().putString(key, uri).apply();
    if (previous != null) {
      cache.remove(previous);
      release(previous);
    }
  }

  void timeline(P p) {
    Sheet s = new Sheet("Call history", p.name);
    List<P> records = new ArrayList<>();
    for (P rec : history)
      if (!p.matchKey.isEmpty() && p.matchKey.equals(rec.matchKey)) records.add(rec);
    statsCard(s.body, records);
    LinearLayout rows = put(s.body, col(), -1, -2);

    String prev = "";
    int total = 0;
    for (P record : history) {
      if (!record.matchKey.equals(p.matchKey)) continue;
      if (record.num.isEmpty()) continue;
      if (!prev.equals(record.group)) {
        put(rows, left(record.group, 16, accent), -1, 42);
        prev = record.group;
      }
      total++;
      LinearLayout item = put(rows, col(), -1, -2);
      bg(item, SOFT, 16);
      pad(item, 16, 12);
      gap(rows, 4);
      LinearLayout title = put(item, row(), -1, 28);
      put(
          title,
          icon(
              record.type == 2 ? 0xe0b2 : record.type == 3 ? 0xe0b4 : 0xe0b5,
              20,
              record.type == 3 ? RED : accent),
          26,
          -1);
      gap(title, 8);
      put(title, left(record.info, 16, FG), 0, -1);
      TextView arrow = put(title, icon(0xe5cf, 22, DIM), 26, -1);
      TextView extra =
          put(
              item,
              left(
                  record.num
                      + "   ·   "
                      + android.text.format.DateUtils.formatElapsedTime(record.duration),
                  15,
                  DIM),
              -1,
              32);
      extra.setVisibility(8);
      item.setOnClickListener(
          v -> {
            boolean unfold = extra.getVisibility() == 8;
            extra.setVisibility(unfold ? 0 : 8);
            arrow.animate().rotation(unfold ? 180 : 0).setDuration(ms(160)).start();
            if (unfold) enter(extra, 4, 0);
          });
    }
    if (total == 0) put(rows, txt("No recent calls", 16, DIM), -1, 62);
    s.show();
  }

  void remind(P p) {
    Sheet s = new Sheet("Remind me to call", p.name);
    for (int m : new int[] {15, 60, 180, 1440})
      s.item(
          0xe855,
          m == 15
              ? "In 15 minutes"
              : m == 60 ? "In an hour" : m == 180 ? "In 3 hours" : "In 24 hours",
          () -> setReminder(p, System.currentTimeMillis() + 60000L * m));
    s.item(
        0xe192,
        "Pick date and time",
        () -> {
          Calendar date = Calendar.getInstance();
          DatePickerDialog dlg =
              new DatePickerDialog(
                  this,
                  (v, y, m, d) -> {
                    date.set(y, m, d);
                    new TimePickerDialog(
                            this,
                            (t, h, min) -> {
                              date.set(Calendar.HOUR_OF_DAY, h);
                              date.set(Calendar.MINUTE, min);
                              date.set(Calendar.SECOND, 0);
                              setReminder(p, date.getTimeInMillis());
                            },
                            date.get(Calendar.HOUR_OF_DAY),
                            date.get(Calendar.MINUTE),
                            android.text.format.DateFormat.is24HourFormat(this))
                        .show();
                  },
                  date.get(Calendar.YEAR),
                  date.get(Calendar.MONTH),
                  date.get(Calendar.DAY_OF_MONTH));
          dlg.getDatePicker().setMinDate(System.currentTimeMillis() - 1000);
          dlg.show();
        });
    s.show();
  }

  void setReminder(P p, long at) {
    if (at <= System.currentTimeMillis()) {
      toast("Choose a future time");
      return;
    }
    NotificationManager nm = getSystemService(NotificationManager.class);
    NotificationChannel ch = nm.getNotificationChannel("callback");
    if (!nm.areNotificationsEnabled() || ch != null && ch.getImportance() == 0) {
      toast("Enable reminder notifications first");
      open(
          new Intent(Settings.ACTION_APP_NOTIFICATION_SETTINGS)
              .putExtra(Settings.EXTRA_APP_PACKAGE, getPackageName()));
      return;
    }
    CallbackAlarm.add(this, p.name, p.num, at);
    toast("Reminder set · " + java.text.DateFormat.getDateTimeInstance(3, 3).format(new Date(at)));
  }

  void reminders() {
    Sheet s = new Sheet("Call reminders", "Tap a reminder to manage it");
    SharedPreferences db = CallbackAlarm.data(this);
    List<Integer> ids = CallbackAlarm.ids(this);
    if (ids.isEmpty()) put(s.body, txt("Tap a contact to set a reminder", 15, DIM), -1, 62);
    for (int id : ids) {
      String name = db.getString("p" + id, ""), number = db.getString("n" + id, "");
      String when =
          java.text.DateFormat.getDateTimeInstance(3, 3).format(new Date(db.getLong("t" + id, 0)));
      s.item(
          0xe855,
          name + "  ·  " + when,
          () -> {
            Sheet options = new Sheet(name, when);
            options.item(0xe0bc, "Open keypad", () -> keypad(number));
            options.item(
                0xe872,
                "Cancel reminder",
                () -> {
                  CallbackAlarm.remove(this, id);
                  reminders();
                });
            options.show();
          });
    }
    s.show();
  }

  void speed(String key) {
    String n = prefs.getString("speed" + key, "");
    if (n.isEmpty()) {
      assign(key);
      return;
    }
    if (padDialog != null) padDialog.dismiss();
    dial(n);
  }

  void speedSettings(P target) {
    Sheet s =
        new Sheet(
            "Speed dial",
            target == null ? "Hold a key from 2 to 9 to call" : "Choose a key for " + target.name);
    for (int i = 2; i <= 9; i++) {
      String key = "" + i, old = prefs.getString("label" + key, "");
      s.item(
          0xe0bc,
          key + "     " + (old.isEmpty() ? "Unassigned" : old),
          () -> {
            if (target != null) {
              Runnable save =
                  () -> {
                    prefs
                        .edit()
                        .putString("speed" + key, target.num)
                        .putString("label" + key, target.name)
                        .apply();
                    toast("Hold " + key + " to call " + target.name);
                  };
              if (old.isEmpty()) save.run();
              else {
                Sheet confirm = new Sheet("Replace " + old + "?", target.name);
                confirm.item(0xe5ca, "Assign key " + key, save);
                confirm.show();
              }
            } else assign(key);
          });
    }
    s.show();
  }

  void assign(String key) {
    Sheet s = new Sheet("Speed dial " + key, "Enter a number or choose a contact");
    if (prefs.contains("speed" + key))
      s.item(
          0xe872,
          "Clear assignment",
          () -> {
            prefs.edit().remove("speed" + key).remove("label" + key).apply();
            speedSettings(null);
          });
    EditText q = put(s.body, new EditText(this), -1, 55);
    bg(q, SOFT, 20);
    pad(q, 16, 0);
    q.setHint("Name or number");
    q.setSingleLine();
    q.setTextColor(FG);
    gap(s.body, 10);
    LinearLayout options = put(s.body, col(), -1, -2);
    Runnable fill =
        () -> {
          options.removeAllViews();
          String term = q.getText().toString().trim().toLowerCase();
          List<P> all = new ArrayList<>();
          if (term.matches("[+0-9 ()-]+") && !Digits.only(term).isEmpty())
            all.add(new P(term, term, null));
          for (P c : contacts) {
            if (matches(c, term)) all.add(c);
            if (all.size() >= 10) break;
          }
          for (P c : all) {
            LinearLayout button =
                put(
                    options,
                    pill(
                        c.name.equals(c.num) ? c.num : c.name + " · " + c.num,
                        0,
                        SOFT,
                        () -> {
                          prefs
                              .edit()
                              .putString("speed" + key, c.num)
                              .putString("label" + key, c.name)
                              .apply();
                          s.dismiss();
                          toast("Key " + key + " assigned");
                        }),
                    -1,
                    48);
            pad(button, 12, 0);
            gap(options, 5);
          }
        };
    watch(q, fill);
    fill.run();
    s.show();
  }

  void watch(EditText f, Runnable change) {
    f.addTextChangedListener(
        new TextWatcher() {
          public void beforeTextChanged(CharSequence s, int a, int b, int c) {}

          public void onTextChanged(CharSequence s, int a, int b, int c) {}

          public void afterTextChanged(Editable s) {
            change.run();
          }
        });
  }

  LinearLayout suggestions;
  EditText keypadNumber;

  void suggest() {
    if (suggestions == null || keypadNumber == null) return;
    LinearLayout results = suggestions;
    results.removeAllViews();
    String raw = keypadNumber.getText().toString();
    if (!prefs.getBoolean("t9", true)) return;
    if (raw.isEmpty() || raw.contains("*") || raw.contains("#")) {
      put(results, txt("Hold 2–9 for speed dial", 14, DIM), -1, 62);
      return;
    }
    String q = Digits.only(raw);
    if (q.isEmpty()) return;
    TreeMap<Integer, List<P>> ranked = new TreeMap<>(Collections.reverseOrder());
    for (P p : contacts) {
      int score = Digits.score(q, p.t9, p.digits, p.star);
      if (score >= 0) ranked.computeIfAbsent(score, k -> new ArrayList<>()).add(p);
    }
    if (ranked.isEmpty()) {
      put(results, txt("No matching contacts", 14, DIM), -1, 62);
      return;
    }
    HorizontalScrollView scroll = put(results, new HorizontalScrollView(this), -1, 62);
    scroll.setHorizontalScrollBarEnabled(false);
    LinearLayout line = row();
    scroll.addView(line);
    for (List<P> group : ranked.values())
      for (P p : group) {
        LinearLayout chip = put(line, row(), 206, 54);
        pad(chip, 9, 0);
        bg(chip, SOFT, 18);
        put(chip, avatar(p.name, p.photo, 36), 36, 36);
        gap(chip, 10);
        LinearLayout words = put(chip, col(), 0, -2);
        put(words, left(p.name, 15, FG), -1, 21);
        put(words, left(p.num, 13, DIM), -1, 19);
        click(
            chip,
            () -> {
              keypadNumber.setText(p.num);
              keypadNumber.setSelection(keypadNumber.length());
            });
        gap(line, 6);
        if (line.getChildCount() >= 20) return;
      }
  }

  void controls() {
    Sheet s = new Sheet("In-call controls", "Choose a position to change or swap");
    String order = Controls.valid(prefs.getString("controls", "0123"));
    for (int i = 0; i < 4; i++) {
      final int slot = i;
      int id = order.charAt(i) - '0';
      s.item(
          Controls.icons[id],
          (i + 1) + "    " + Controls.names[id],
          () -> {
            Sheet edit = new Sheet("Position " + (slot + 1), "Other actions stay in More");
            for (int j = 0; j < 7; j++) {
              final int action = j;
              edit.item(
                  Controls.icons[j],
                  Controls.names[j] + (j == id ? "  ✓" : ""),
                  () -> {
                    prefs.edit().putString("controls", Controls.pick(order, slot, action)).apply();
                    controls();
                  });
            }
            edit.show();
          });
    }
    s.item(
        0xe5d5,
        "Restore defaults",
        () -> {
          prefs.edit().remove("controls").apply();
          controls();
        });
    s.show();
  }

  int dim(String key, int standard, int compact) {
    return prefs.getInt(key, prefs.getBoolean("denseList", false) ? compact : standard);
  }

  void spacing() {
    Sheet s = new Sheet("List spacing", "Adjust Recents and Contacts");
    boolean compact = prefs.getBoolean("denseList", false);
    int[] values = {dim("height", 76, 64), dim("avatar", 54, 42), dim("space", 2, 1)};
    LinearLayout preset = put(s.body, row(), -1, 48);
    String[] keys = {"height", "avatar", "space"}, titles = {"Row height", "Avatar", "Gap"};
    int[] min = {62, 36, 0}, max = {98, 60, 12};
    TextView[] labels = new TextView[3];
    LinearLayout example = put(s.body, row(), -1, values[0]);
    bg(example, CARD, 22);
    TextView letter = put(example, txt("A", 18, FG), values[1], values[1]);
    bg(letter, SOFT, 32);
    gap(example, 12);
    put(example, left("Ali Hassan", 18, FG), 0, -1);
    put(example, icon(0xe0b0, 22, accent), 44, -1);
    pad(example, 12, 0);
    View space = put(s.body, new Space(this), 1, values[2]);
    View next = put(s.body, new View(this), -1, 20);
    bg(next, CARD, 8);
    Runnable update =
        () -> {
          values[1] = Math.min(values[1], values[0] - 6);
          for (int j = 0; j < 3; j++) labels[j].setText(values[j] + " dp");
          example.getLayoutParams().height = d(values[0]);
          letter.getLayoutParams().width = letter.getLayoutParams().height = d(values[1]);
          space.getLayoutParams().height = d(values[2]);
          s.body.requestLayout();
        };
    for (int i = 0; i < 3; i++) {
      int index = i;
      LinearLayout r = put(s.body, row(), -1, 56);
      put(r, left(titles[i], 15, FG), 0, -1);
      put(
          r,
          btn(
              0xe15b,
              "Reduce " + titles[i],
              accent,
              () -> {
                values[index] = Math.max(min[index], values[index] - (index == 2 ? 1 : 2));
                update.run();
              }),
          48,
          48);
      labels[i] = put(r, txt("", 14, DIM), 58, -1);
      put(
          r,
          btn(
              0xe145,
              "Increase " + titles[i],
              accent,
              () -> {
                values[index] = Math.min(max[index], values[index] + (index == 2 ? 1 : 2));
                update.run();
              }),
          48,
          48);
    }
    boolean[] small = {compact};
    for (int i = 0; i < 2; i++) {
      boolean mode = i == 1;
      put(
          preset,
          pill(
              mode ? "Compact" : "Standard",
              0,
              SOFT,
              () -> {
                small[0] = mode;
                values[0] = mode ? 64 : 76;
                values[1] = mode ? 42 : 54;
                values[2] = mode ? 1 : 2;
                update.run();
              }),
          0,
          44);
      if (i == 0) gap(preset, 6);
    }
    update.run();
    s.item(
        0xe5ca,
        "Apply spacing",
        () -> {
          SharedPreferences.Editor e = prefs.edit().putBoolean("denseList", small[0]);
          for (int i = 0; i < 3; i++) e.putInt(keys[i], values[i]);
          e.apply();
          recreate();
        });
    s.show();
  }

  void appearance() {
    Sheet s = new Sheet("Appearance", "Preview before applying");
    int[] palette = {0, 0xffc1c9d1, 0xffa1caff, 0xff95dfbe, 0xffcbb8fa, 0xffffbd92, 0xffffa8be};
    String[] names = {"Wallpaper", "Silver", "Sky", "Mint", "Lilac", "Apricot", "Rose"};
    int[] pick = {0};
    if (!prefs.getBoolean("dynamic", true))
      for (int i = 1; i < palette.length; i++) if (accent == palette[i]) pick[0] = i;
    boolean[] black = {prefs.getBoolean("black", false)};
    LinearLayout preview = put(s.body, col(), -1, -2);
    pad(preview, 12, 12);
    LinearLayout sample = put(preview, row(), -1, 62);
    pad(sample, 10, 0);
    TextView mon = put(sample, txt("A", 17, FG), 40, 40);
    gap(sample, 12);
    put(sample, left("Ali Hassan", 17, FG), 0, -1);
    TextView phone = put(sample, icon(0xe0b0, 23, accent), 38, 38);
    gap(preview, 8);
    LinearLayout bar = put(preview, row(), -1, 50);
    TextView home = put(bar, icon(0xe924, 22, FG), 56, 32);
    gap(bar, 22);
    put(bar, icon(0xe83a, 22, DIM), 42, 40);
    gap(bar, 22);
    put(bar, icon(0xe7fc, 22, DIM), 42, 40);
    TextView label = put(s.body, txt("", 15, FG), -1, 36);
    LinearLayout colors = put(s.body, row(), -1, 48);
    View[] dots = new View[7];
    Runnable update =
        () -> {
          boolean dynamic = pick[0] == 0;
          int ink = dynamic ? getColor(android.R.color.system_accent1_200) : palette[pick[0]];
          int surface =
              black[0]
                  ? 0xff000000
                  : dynamic
                      ? getColor(android.R.color.system_neutral1_900)
                      : tone(0xff191a1b, ink, .034f);
          int card =
              black[0]
                  ? 0xff17181a
                  : dynamic
                      ? getColor(android.R.color.system_neutral2_800)
                      : tone(0xff2c2e30, ink, .058f);
          bg(preview, surface, 26);
          bg(sample, card, 20);
          bg(mon, tone(card, ink, .18f), 22);
          mon.setTextColor(ink);
          phone.setTextColor(ink);
          bg(
              bar,
              black[0]
                  ? 0xff101113
                  : dynamic
                      ? tone(
                          tone(surface, card, .5f),
                          getColor(android.R.color.system_accent2_700),
                          .1f)
                      : tone(0xff242627, ink, .052f),
              18);
          bg(
              home,
              dynamic
                  ? getColor(
                      Build.VERSION.SDK_INT >= 34
                          ? android.R.color.system_secondary_container_dark
                          : android.R.color.system_accent2_700)
                  : tone(0xff24272a, ink, .14f),
              20);
          home.setTextColor(
              dynamic
                  ? getColor(
                      Build.VERSION.SDK_INT >= 34
                          ? android.R.color.system_on_secondary_container_dark
                          : android.R.color.system_accent2_100)
                  : ink);
          label.setText(names[pick[0]] + (black[0] ? "  ·  AMOLED" : "  ·  Dark"));
          for (int i = 0; i < 7; i++) {
            dots[i].setAlpha(i == pick[0] ? 1 : .58f);
            dots[i].setSelected(i == pick[0]);
          }
        };
    for (int i = 0; i < 7; i++) {
      int index = i;
      FrameLayout cell = put(colors, new FrameLayout(this), 0, -1);
      View dot = dots[i] = new View(this);
      cell.addView(dot, new FrameLayout.LayoutParams(d(28), d(28), 17));
      bg(dot, i == 0 ? getColor(android.R.color.system_accent1_200) : palette[i], 20);
      cell.setContentDescription(names[i]);
      click(
          cell,
          () -> {
            pick[0] = index;
            update.run();
          });
    }
    update.run();
    TextView toggle = put(s.body, txt("Toggle AMOLED preview", 16, FG), -1, 50);
    bg(toggle, SOFT, 22);
    gap(s.body, 5);
    click(
        toggle,
        () -> {
          black[0] = !black[0];
          update.run();
        });
    s.item(
        0xe5ca,
        "Apply theme",
        () -> {
          prefs
              .edit()
              .putBoolean("dynamic", pick[0] == 0)
              .putInt("accent", pick[0] == 0 ? accent : palette[pick[0]])
              .putBoolean("black", black[0])
              .putInt("theme", black[0] ? 0 : prefs.getInt("theme", 0))
              .apply();
          recreate();
        });
    s.toggle("firstOnly", "First names only", 0xe7fb);
    s.toggle("slowPill", "Slower navigation pill", 0xe8b5);
    s.toggle("collapse", "Collapse header on scroll", 0xe5ce);
    s.toggle("favBox", "Favorites container", 0xe838);
    s.toggle("expandRows", "Expand recent calls", 0xe5cf);
    s.toggle("floating", "Floating navigation", 0xe924);
    s.toggle("blur", "Blur and tint call photos", 0xe40a);
    s.show();
  }

  void buttonShape() {
    Sheet s = new Sheet("Call button", "Dial and end call");
    String[] titles = {"Pill", "Rounded rectangle", "Squircle"};
    for (int i = 0; i < 3; i++) {
      int id = i;
      LinearLayout item = put(s.body, row(), -1, 72);
      put(item, left(titles[i], 16, FG), 0, -1);
      TextView phone = put(item, icon(0xe0b0, 24, BG), i == 2 ? 52 : 92, 52);
      bg(phone, GREEN, i == 0 ? 26 : i == 1 ? 14 : 18);
      put(item, icon(0xe5ca, 20, prefs.getInt("callShape", 0) == i ? accent : 0), 34, 44);
      click(
          item,
          () -> {
            prefs.edit().putInt("callShape", id).apply();
            s.dismiss();
          });
    }
    s.show();
  }

  void interactions() {
    Sheet s = new Sheet("Gestures and feedback", "Swipe right to call, left to message");
    s.toggle("swipe", "Swipe contact rows", 0xe155);
    s.item(0xe61d, "Incoming call layout", this::incomingSettings);
    s.toggle("t9", "T9 suggestions", 0xe0bc);

    gap(s.body, 10);
    put(s.body, left("Touch feedback", 18, FG), -1, 40);
    String[] choices = {"Off", "Light", "Firm"};
    for (int i = 0; i < 3; i++) {
      int n = i;
      s.item(
          prefs.getInt("buzz", 1) == i ? 0xe5ca : 0xe62d,
          choices[i],
          () -> {
            prefs.edit().putInt("buzz", n).apply();
            buzz(nav);
          });
    }
    s.show();
  }

  class Swipe extends FrameLayout {
    View face;
    TextView hint;
    RowHolder holder;
    float startX, startY;
    boolean dragging, skip, armed;

    Swipe(RowHolder holder) {
      super(Main.this);
      this.holder = holder;
      hint = txt("", 15, BG);
      pad(hint, 18, 0);
      addView(hint, new LayoutParams(-1, -1));
      hint.setVisibility(INVISIBLE);
    }

    void reset() {
      if (face != null) {
        face.animate().cancel();
        face.setTranslationX(0);
      }
      hint.setVisibility(INVISIBLE);
      dragging = false;
      armed = false;
    }

    public boolean onInterceptTouchEvent(MotionEvent e) {
      int action = e.getActionMasked();
      if (action == 0) {
        reset();
        startX = e.getX();
        startY = e.getY();
        skip =
            !prefs.getBoolean("swipe", true)
                || holder.item == null
                || holder.item.num.isEmpty()
                || startX >= getWidth() - d(60);
      } else if (action == 2 && !skip) {
        float dx = Math.abs(e.getX() - startX), dy = Math.abs(e.getY() - startY);
        if (dy > ViewConfiguration.get(Main.this).getScaledTouchSlop() && dy > dx) {
          skip = true;
          return false;
        }
        if (dx > ViewConfiguration.get(Main.this).getScaledTouchSlop() && dx > dy * 1.6f) {
          getParent().requestDisallowInterceptTouchEvent(true);
          dragging = true;
          return true;
        }
      }
      return false;
    }

    public boolean onTouchEvent(MotionEvent e) {
      if (!dragging) return false;
      float dx = e.getX() - startX;
      if (e.getActionMasked() == 2 && e.getPointerCount() == 1) {
        face.setTranslationX(Math.max(-getWidth() * .68f, Math.min(getWidth() * .68f, dx)));
        hint.setVisibility(VISIBLE);
        hint.setGravity(dx > 0 ? 19 : 21);
        hint.setText(dx > 0 ? "Call" : "Message");
        bg(hint, dx > 0 ? GREEN : accent, 22);
        boolean ready = Digits.swipe(dx, getWidth()) != 0;
        if (!armed && ready) buzz(this);
        armed = ready;
      } else {
        int direction = e.getActionMasked() == 1 && armed ? Digits.swipe(dx, getWidth()) : 0;
        dragging = false;
        face.animate()
            .translationX(0)
            .setInterpolator(ease)
            .setDuration(ms(210))
            .withEndAction(() -> hint.setVisibility(INVISIBLE))
            .start();
        if (direction > 0) dial(holder.item.num);
        else if (direction < 0) sms(holder.item.num);
      }
      return true;
    }
  }

  LinearLayout floatingCall;

  void updateBanner() {
    if (floatingCall != null) {
      contentFrame.removeView(floatingCall);
      floatingCall = null;
    }
    banner.removeAllViews();
    android.telecom.Call c = Line.main();
    if (c != null && audioPlayback != null) audioPlayback.dismiss();
    if (c == null) return;
    boolean ring = Line.state(c) == android.telecom.Call.STATE_RINGING;
    LinearLayout bar;
    if (!ring && contentFrame != null) {
      bar = floatingCall = row();
      FrameLayout.LayoutParams pillPos = new FrameLayout.LayoutParams(-1, d(60), Gravity.TOP);
      pillPos.setMargins(d(18), d(75), d(18), 0);
      contentFrame.addView(bar, pillPos);
      bar.setElevation(d(8));
      bar.setOnTouchListener(
          new View.OnTouchListener() {
            float y;
            boolean drag;

            public boolean onTouch(View v, MotionEvent e) {
              if (e.getActionMasked() == 0) {
                y = e.getRawY() - v.getTranslationY();
                drag = false;
              }
              if (e.getActionMasked() == 2
                  && (drag || Math.abs(e.getRawY() - y - v.getTranslationY()) > d(10))) {
                drag = true;
                v.setTranslationY(
                    Math.max(
                        -d(70),
                        Math.min(
                            contentFrame.getHeight() - d(220) - systemBottom, e.getRawY() - y)));
                v.setPressed(false);
                return true;
              }
              return drag;
            }
          });
    } else bar = put(banner, row(), -1, 60);
    pad(bar, 9, 4);
    bg(bar, SOFT, 26);
    put(bar, icon(0xe0b0, 21, GREEN), 32, -1);
    gap(bar, 6);
    LinearLayout labels = put(bar, col(), 0, -2);
    put(labels, left(Line.name(c), 16, FG), -1, 22);
    long time = c.getDetails().getConnectTimeMillis();
    if (Line.state(c) == android.telecom.Call.STATE_ACTIVE && time > 0) {
      Chronometer clock = put(labels, new Chronometer(this), -1, 20);
      clock.setTextColor(GREEN);
      clock.setBase(SystemClock.elapsedRealtime() - Math.max(0, System.currentTimeMillis() - time));
      clock.start();
    } else
      put(
          labels,
          left(
              ring
                  ? "Incoming call"
                  : Line.state(c) == android.telecom.Call.STATE_HOLDING
                      ? "On hold"
                      : "Return to call",
              13,
              DIM),
          -1,
          19);
    click(bar, () -> open(new Intent(this, Live.class).addFlags(Intent.FLAG_ACTIVITY_NEW_TASK)));
    TextView end =
        put(
            bar,
            btn(
                0xe0b1,
                ring ? "Decline" : "End call",
                BG,
                () -> {
                  if (Line.main() != c) return;
                  if (ring && Line.state(c) == android.telecom.Call.STATE_RINGING)
                    c.reject(false, null);
                  else if (!ring) c.disconnect();
                }),
            46,
            46);
    bg(end, RED, 28);
    if (ring) {
      gap(bar, 8);
      TextView answer =
          put(
              bar,
              btn(
                  0xe0b0,
                  "Answer",
                  BG,
                  () -> {
                    if (Line.main() == c && Line.state(c) == android.telecom.Call.STATE_RINGING) {
                      c.answer(0);
                      open(new Intent(this, Live.class));
                    }
                  }),
              46,
              46);
      bg(answer, GREEN, 28);
    }
    if (ring) gap(banner, 10);
  }

  void load() {
    int ticket = ++generation;
    updateBanner();
    if (!role())
      put(banner, pill("Set as default phone", 0xe0cd, accent, this::requestRole), -1, 46);
    else if (!ok(READ_CONTACTS)
        || !ok(READ_CALL_LOG)
        || !ok(CALL_PHONE)
        || !getSystemService(NotificationManager.class).areNotificationsEnabled())
      put(banner, pill("Enable phone permissions", 0xe88e, accent, this::permissions), -1, 46);
    else if (Build.VERSION.SDK_INT >= 34
        && !getSystemService(NotificationManager.class).canUseFullScreenIntent())
      put(
          banner,
          pill(
              "Allow full-screen calls",
              0xe0b0,
              accent,
              () ->
                  open(
                      new Intent(
                          Settings.ACTION_MANAGE_APP_USE_FULL_SCREEN_INTENT,
                          Uri.parse("package:" + getPackageName())))),
          -1,
          46);
    pool.execute(
        () -> {
          ArrayList<P> people = new ArrayList<>(), calls = new ArrayList<>();
          HashMap<String, P> names = new HashMap<>();
          HashSet<String> seen = new HashSet<>();
          if (ok(READ_CONTACTS))
            try (Cursor c =
                getContentResolver()
                    .query(
                        Phone.CONTENT_URI,
                        new String[] {
                          Phone.DISPLAY_NAME,
                          Phone.NUMBER,
                          Phone.PHOTO_URI,
                          Phone.CONTACT_ID,
                          Phone.STARRED,
                          Phone.PHOTO_THUMBNAIL_URI
                        },
                        null,
                        null,
                        Phone.SORT_KEY_PRIMARY + " ASC")) {
              while (c != null && c.moveToNext()) {
                String num = c.getString(1);
                if (TextUtils.isEmpty(num)
                    || !seen.add(c.getLong(3) + ":" + PhoneNumberUtils.normalizeNumber(num)))
                  continue;
                P p =
                    new P(
                        c.getString(0),
                        num,
                        c.getString(2) != null ? c.getString(2) : c.getString(5));
                p.id = c.getLong(3);
                p.star = c.getInt(4) > 0;
                p.info = num;
                p.group = p.name.substring(0, p.name.offsetByCodePoints(0, 1)).toUpperCase();
                p.t9 = Digits.t9(p.name);
                p.digits = Digits.only(num);
                p.matchKey = phoneKey(num);
                people.add(p);
                names.put(p.matchKey, p);
              }
            } catch (Exception ignored) {
            }
          SimpleDateFormat day = new SimpleDateFormat("MMM d, yyyy", Locale.getDefault());
          java.text.DateFormat time = android.text.format.DateFormat.getTimeFormat(this);
          Calendar cal = Calendar.getInstance();
          String now = day.format(cal.getTime());
          cal.add(Calendar.DAY_OF_MONTH, -1);
          String prev = day.format(cal.getTime());
          if (ok(READ_CALL_LOG))
            try (Cursor c =
                getContentResolver()
                    .query(
                        CallLog.Calls.CONTENT_URI
                            .buildUpon()
                            .appendQueryParameter("limit", "500")
                            .build(),
                        new String[] {
                          "number", "name", "date", "type", "photo_uri", "presentation", "duration"
                        },
                        null,
                        null,
                        "date DESC")) {
              while (c != null && c.moveToNext()) {
                String num = c.getString(0);
                if (c.getInt(5) != 1 || num == null) num = "";
                String canonical = phoneKey(num);
                P match = names.get(canonical);
                P p =
                    new P(
                        num.isEmpty()
                            ? "Private number"
                            : match == null ? c.getString(1) : match.name,
                        num,
                        match == null || match.photo == null ? c.getString(4) : match.photo);
                if (match != null) {
                  p.id = match.id;
                  p.star = match.star;
                }
                p.date = c.getLong(2);
                p.duration = c.getLong(6);
                p.matchKey = canonical;
                p.type = c.getInt(3);
                Date dt = new Date(p.date);
                String date = day.format(dt);
                p.group = date.equals(now) ? "Today" : date.equals(prev) ? "Yesterday" : date;
                p.info =
                    (p.type == 2
                            ? "Outgoing"
                            : p.type == 3
                                ? "Missed"
                                : p.type == 5 ? "Declined" : p.type == 6 ? "Blocked" : "Incoming")
                        + "  •  "
                        + time.format(dt);
                calls.add(p);
              }
            } catch (Exception ignored) {
            }
          runOnUiThread(
              () -> {
                if (!isDestroyed() && generation == ticket) {
                  contacts = people;
                  suggest();
                  history = calls;
                  refresh();
                }
              });
        });
  }

  boolean matches(P p, String s) {
    return s.isEmpty()
        || p.name.toLowerCase().contains(s)
        || p.num.contains(s)
        || (s.matches("[+0-9 ()-]+")
            && !PhoneNumberUtils.normalizeNumber(s).isEmpty()
            && PhoneNumberUtils.normalizeNumber(p.num)
                .contains(PhoneNumberUtils.normalizeNumber(s)));
  }

  boolean animateFilter;

  void refresh() {
    if (expanded != null && !history.contains(expanded)) expanded = null;
    String s = query.getText().toString().trim().toLowerCase();
    shown = new ArrayList<>();
    top.removeAllViews();
    ((View) root.findViewWithTag("add")).setVisibility(tab == 2 ? 0 : 8);
    if (searching && s.isEmpty()) {
      put(top, left("Contacts", 20, FG), -1, 46);
      shown.addAll(contacts);
    } else if (tab == 0 && s.isEmpty()) {

      boolean twice = prefs.getBoolean("twoRows", false);
      LinearLayout r = row();
      HorizontalScrollView sc =
          put(
              top,
              new HorizontalScrollView(this) {
                @Override
                protected void onMeasure(int w, int h) {
                  int width = MeasureSpec.getSize(w) - getPaddingLeft() - getPaddingRight();
                  if (width > 0) {
                    int cell = Travel.favoriteWidth(width, d(76));
                    for (int i = 0; i < r.getChildCount(); i++)
                      r.getChildAt(i).getLayoutParams().width = cell;
                  }
                  super.onMeasure(w, h);
                }
              },
              -1,
              -2);
      sc.setHorizontalScrollBarEnabled(false);
      sc.setFillViewport(true);
      sc.addView(r);
      HashSet<Long> ids = new HashSet<>();
      LinearLayout column = null;
      for (P p : favorites())
        if (ids.add(p.id)) {
          if (!twice || ids.size() % 2 == 1) column = put(r, col(), 84, -2);
          else gap(column, 10);
          LinearLayout item = put(column, col(), -1, -2);
          item.setGravity(17);
          View portrait =
              put(
                  item,
                  avatar(
                      p.name, p.photo, 62, prefs.getInt("favoriteShape", prefs.getInt("shape", 0))),
                  62,
                  62);
          item.setOnTouchListener(
              (v, e) -> {
                int a = e.getActionMasked();
                if (a == 0 || a == 1 || a == 3) {
                  boolean down = a == 0;
                  portrait
                      .animate()
                      .scaleX(down ? 1.08f : 1)
                      .scaleY(down ? .89f : 1)
                      .setDuration(ms(down ? 75 : 190))
                      .setInterpolator(down ? Motion.fast : Motion.spring)
                      .start();
                }
                return false;
              });
          gap(item, 4);
          TextView pinned =
              put(
                  item,
                  txt(
                      prefs.getBoolean("firstOnly", false)
                          ? p.name.trim().split(" ", 2)[0]
                          : p.name,
                      14,
                      FG),
                  -1,
                  39);
          pinned.getLayoutParams().height = -2;
          pinned.setSingleLine(false);
          pinned.setMaxLines(2);
          pinned.setGravity(17);
          pad(pinned, 3, 0);
          item.setContentDescription(p.name);
          click(item, () -> dial(p.num));
          dragFavorite(item, p, sc);
          if (ids.size() == 20) break;
        }
      if (ids.size() > 0 && prefs.getBoolean("favBox", false)) {
        bg(sc, CARD, 28);
        pad(sc, 6, 14);
        sc.setClipToOutline(true);
      }
      if (ids.isEmpty()) sc.setVisibility(8);
      else gap(top, 12);
      if (prefs.getBoolean("stats", false)) {
        statsCard(top, history);
        click(top.getChildAt(top.getChildCount() - 2), this::stats);
      }
      filters = put(top, row(), -1, 52);
      bg(filters, CARD, 30);
      pad(filters, 4, 4);
      for (int i = 0; i < 2; i++) {
        boolean m = i == 1, active = m == missed;
        FrameLayout holder = put(filters, new FrameLayout(this), 0, -1);
        if (active) {
          View selected = new View(this);
          bg(selected, accent, 25);
          holder.addView(selected, new FrameLayout.LayoutParams(-1, -1));
          if (animateFilter) reveal(selected);
        }
        LinearLayout content = row();
        holder.addView(content, new FrameLayout.LayoutParams(-1, -1));
        put(content, icon(m ? 0xe0b4 : 0xe889, 20, active ? onAccent : DIM), 24, -1);
        gap(content, 6);
        put(content, txt(m ? "Missed" : "All calls", 15, active ? onAccent : DIM), -2, -1);
        holder.setSelected(active);
        holder.setOnClickListener(
            v -> {
              if (m == missed) return;
              missed = m;
              animateFilter = true;
              refresh();
              list.setSelection(0);
            });
      }
      animateFilter = false;
      for (P p : history) if (!missed || p.type == 3) shown.add(p);
    } else {
      for (P p : contacts) if ((searching || tab != 1 || p.star) && matches(p, s)) shown.add(p);
      if (searching || tab == 0) for (P p : history) if (matches(p, s)) shown.add(p);
    }
    for (int i = 0; i < shown.size(); i++) {
      P p = shown.get(i);
      p.first = i == 0 || !p.group.equals(shown.get(i - 1).group);
      p.last = i + 1 == shown.size() || !p.group.equals(shown.get(i + 1).group);
    }
    if (shown.isEmpty()) {
      put(
          top,
          txt(
              !s.isEmpty()
                  ? "No matches"
                  : tab == 0
                      ? "No calls yet"
                      : tab == 1 ? "Star a contact to add it here" : "No contacts",
              17,
              DIM),
          -1,
          94);
    }
    adapter.notifyDataSetChanged();
    alphabet();
  }

  class RowHolder {
    LinearLayout wrap = col(), body;
    TextView header, name, info, direction, call;
    FrameLayout photo;
    Swipe swipe;
    P item;
    String lastName, lastPhoto;
    int lastShape = -1;

    LinearLayout quick;
    int avatarDp = dim("avatar", 54, 42);

    android.animation.ValueAnimator motion;
    FrameLayout reveal;
    float fraction;
    boolean opening;
    android.graphics.drawable.GradientDrawable rowSurface = shape(CARD, 0),
        stripSurface = shape(CARD, 0);
    final float[] corners = new float[8], stripCorners = new float[8];

    void setExpanded(boolean show, boolean animate) {
      if (animate && show == opening) return;
      if (motion != null) motion.cancel();
      opening = show;
      float goal = show ? 1 : 0;
      if (!animate || Math.abs(fraction - goal) < .01f) {
        drawActions(goal);
        return;
      }
      motion = android.animation.ValueAnimator.ofFloat(fraction, goal);
      motion.setDuration(
          ms(Math.round((show ? 285 : 225) * (.45f + .55f * Math.abs(goal - fraction)))));
      motion.setInterpolator(new android.view.animation.PathInterpolator(.22f, 0, .14f, 1));
      motion.addUpdateListener(a -> drawActions((float) a.getAnimatedValue()));
      motion.start();
    }

    void drawActions(float f) {
      fraction = f;
      int height = Math.round(d(58) * f);
      reveal.setVisibility(height == 0 ? 8 : 0);
      if (reveal.getLayoutParams().height != height) {
        reveal.getLayoutParams().height = height;
        reveal.requestLayout();
      }
      quick.setTranslationY((height - d(58)) * .45f);
      float t = Artwork.reveal(f);
      quick.setAlpha(t);
      for (int i = 0; i < 4; i++) {
        View button = quick.getChildAt(i);
        float k = .91f + .09f * t;
        button.setScaleX(k);
        button.setScaleY(k);
        button.setEnabled(f > .95f && opening);
      }
      float a = d(corner(item.first ? 27 : 4)), b = d(corner(item.last ? 27 : 4));
      Arrays.fill(corners, 0, 4, a);
      Arrays.fill(corners, 4, 8, b * (1 - f));
      rowSurface.setCornerRadii(corners);
      Arrays.fill(stripCorners, 4, 8, b * f);
      stripSurface.setCornerRadii(stripCorners);
    }

    RowHolder() {
      wrap.setTag(this);
      header = put(wrap, left("", 21, FG), -1, 48);
      pad(header, 8, 0);
      swipe = put(wrap, new Swipe(this), -1, dim("height", 76, 64));
      body = row();
      swipe.face = body;
      swipe.addView(body, new FrameLayout.LayoutParams(-1, -1));
      pad(body, 13, 0);
      body.setBackground(rowSurface);
      reveal = put(wrap, new FrameLayout(Main.this), -1, 1);
      reveal.setBackground(stripSurface);
      quick = row();
      pad(quick, 6, 0);
      reveal.addView(quick, new FrameLayout.LayoutParams(-1, d(58)));

      put(quick, btn(0xe0b0, "Call", accent, () -> dial(item.num)), 0, 50);
      put(quick, btn(0xe0c9, "Message", accent, () -> sms(item.num)), 0, 50);
      put(quick, btn(0xe889, "Call history", accent, () -> timeline(item)), 0, 50);
      put(quick, btn(0xe5d4, "Details", accent, () -> details(item)), 0, 50);
      gap(wrap, dim("space", 2, 1));
      photo = put(body, new FrameLayout(Main.this), avatarDp, avatarDp);
      gap(body, 14);
      LinearLayout labels = put(body, col(), 0, -2);
      name = put(labels, left("", 19, FG), -1, 27);
      LinearLayout sub = put(labels, row(), -1, 24);
      direction = put(sub, icon(0xe0b5, 17, DIM), 22, -1);
      info = put(sub, left("", 15, DIM), 0, -1);
      info.setTypeface(regular);
      call = put(body, btn(0xe0b0, "Call", accent, () -> dial(item.num)), 46, 50);
      body.setOnClickListener(
          v -> {
            if (item.type == 0 || item.num.isEmpty() || !prefs.getBoolean("expandRows", true)) {
              details(item);
              return;
            }
            expanded = expanded == item ? null : item;
            for (int i = 0; i < list.getChildCount(); i++) {
              Object visible = list.getChildAt(i).getTag();
              if (visible instanceof RowHolder) {
                RowHolder holder = (RowHolder) visible;
                holder.setExpanded(holder.item == expanded, true);
              }
            }
            if (expanded != null) {
              int overflow = wrap.getBottom() + d(58) - list.getHeight() + list.getPaddingBottom();
              if (overflow > 0) list.smoothScrollBy(Math.min(overflow, d(146)), ms(280));
            }
          });
      body.setOnLongClickListener(
          v -> {
            details(item);
            return true;
          });
    }

    void bind(P p) {
      swipe.reset();
      boolean same = item == p;
      item = p;
      if (!same || opening != (expanded == p) || motion == null || !motion.isRunning())
        setExpanded(p == expanded, false);
      header.setVisibility(p.first ? 0 : 8);
      header.setText(p.group);
      int mask = prefs.getInt("shape", 0);
      if (mask != lastShape
          || !java.util.Objects.equals(p.name, lastName)
          || !java.util.Objects.equals(p.photo, lastPhoto)) {
        lastName = p.name;
        lastPhoto = p.photo;
        lastShape = mask;
        photo.removeAllViews();
        photo.addView(avatar(p.name, p.photo, avatarDp), new FrameLayout.LayoutParams(-1, -1));
      }
      name.setText(p.name);
      info.setText(p.info);
      int ink = p.type == 3 ? RED : DIM;
      info.setTextColor(ink);
      direction.setTextColor(ink);
      direction.setVisibility(p.type == 0 ? 8 : 0);
      direction.setText(p.type == 2 ? "\ue0b2" : p.type == 3 ? "\ue0b4" : "\ue0b5");
      call.setContentDescription("Call " + p.name);
      call.setVisibility(p.num.isEmpty() ? 8 : 0);
    }
  }

  View card(P p, View recycled) {
    RowHolder holder =
        recycled == null || !(recycled.getTag() instanceof RowHolder)
            ? new RowHolder()
            : (RowHolder) recycled.getTag();
    holder.bind(p);
    return holder.wrap;
  }

  P favor;

  void star(P p) {
    favor = p;
    if (!ok(WRITE_CONTACTS)) {
      requestPermissions(new String[] {WRITE_CONTACTS}, 5);
      return;
    }
    pool.execute(
        () -> {
          try {
            ContentValues v = new ContentValues();
            v.put(Contacts.STARRED, p.star ? 0 : 1);
            getContentResolver()
                .update(ContentUris.withAppendedId(Contacts.CONTENT_URI, p.id), v, null, null);
            runOnUiThread(this::load);
          } catch (Exception e) {
            runOnUiThread(() -> toast("Unable to change favorite"));
          }
        });
  }

  void create(String n) {
    open(new Intent(Intent.ACTION_INSERT, Contacts.CONTENT_URI).putExtra(Intents.Insert.PHONE, n));
  }

  final Set<Sheet> visibleSheets = new HashSet<>();

  @Override
  protected void onDestroy() {
    for (Sheet open : new ArrayList<>(visibleSheets)) open.dismiss();
    if (padDialog instanceof PadWindow) ((PadWindow) padDialog).finishClose();
    super.onDestroy();
  }

  class Sheet extends Dialog {
    @Override
    public void dismiss() {
      visibleSheets.remove(this);
      super.dismiss();
    }

    LinearLayout body;

    boolean full;
    int groupStart = -1;

    Sheet(String title, String subtitle) {
      this(title, subtitle, false);
    }

    Sheet(String title, String subtitle, boolean page) {
      super(Main.this, R.style.OverlayWindow);
      full = page;
      if (full) {
        LinearLayout shell = col();
        shell.setBackgroundColor(BG);
        LinearLayout bar = put(shell, row(), -1, 64);
        pad(bar, 12, 0);
        put(bar, btn(0xe5c4, "Back", FG, this::dismiss), 48, 48);
        gap(bar, 8);
        put(bar, left(title, 24, FG), 0, -1);
        put(bar, logo(), 38, 38);
        ScrollView scroll = put(shell, new ScrollView(Main.this), -1, 0);
        body = col();
        pad(body, 16, 8);
        scroll.addView(body);
        setContentView(shell);
        Window w = getWindow();
        w.setDecorFitsSystemWindows(false);
        w.setNavigationBarColor(0);
        w.setStatusBarColor(0);
        w.setNavigationBarContrastEnforced(false);
        shell.setOnApplyWindowInsetsListener(
            (v, insets) -> {
              android.graphics.Insets a =
                  insets.getInsets(
                      WindowInsets.Type.systemBars() | WindowInsets.Type.displayCutout());
              shell.setPadding(a.left, a.top, a.right, a.bottom);
              return WindowInsets.CONSUMED;
            });
        return;
      }
      body = col();
      sheetSurface(body);
      pad(body, 16, 14);
      View grip = put(body, new View(Main.this), 38, 4);
      bg(grip, DIM, 6);
      gap(body, 13);
      put(body, txt(title, 23, FG), -1, 33);
      if (!subtitle.isEmpty()) put(body, txt(subtitle, 15, DIM), -1, 26);
      gap(body, 16);
      FrameLayout scene = new FrameLayout(Main.this);
      scene.setBackgroundColor(0x57000000);
      scene.setOnClickListener(v -> dismiss());
      ScrollView scroll = new ScrollView(Main.this);
      scroll.setClickable(true);
      scroll.setVerticalScrollBarEnabled(false);
      sheetSurface(scroll);
      scroll.setClipToOutline(true);
      scroll.addView(body);
      scene.addView(scroll, new FrameLayout.LayoutParams(-1, -2, Gravity.BOTTOM));
      scene.setOnApplyWindowInsetsListener(
          (v, insets) -> {
            android.graphics.Insets a =
                insets.getInsets(
                    WindowInsets.Type.systemBars()
                        | WindowInsets.Type.ime()
                        | WindowInsets.Type.displayCutout());
            scene.setPadding(0, a.top, 0, 0);
            scroll.setPadding(a.left, 0, a.right, a.bottom);
            return WindowInsets.CONSUMED;
          });
      setContentView(scene);
      sheetWindow(getWindow());
      enter(scroll, 26, 0);
    }

    void section(String title) {
      endGroup();
      TextView header = put(body, left(title, 15, accent), -1, 44);
      pad(header, 10, 0);
      groupStart = body.getChildCount();
    }

    void endGroup() {
      if (groupStart < 0) return;
      for (int i = groupStart; i < body.getChildCount(); i += 2) {
        View v = body.getChildAt(i);
        float a = d(i == groupStart ? 25 : 5), b = d(i + 2 >= body.getChildCount() ? 25 : 5);
        android.graphics.drawable.GradientDrawable surface = shape(CARD, 0);
        surface.setCornerRadii(new float[] {a, a, a, a, b, b, b, b});
        v.setBackground(surface);
      }
      groupStart = -1;
    }

    void item(int ic, String title, Runnable go) {
      LinearLayout r = put(body, row(), -1, 54);
      bg(r, SOFT, 17);
      pad(r, 12, 0);
      put(r, icon(ic, 22, accent), 36, -1);
      gap(r, 10);
      put(r, left(title, 16, FG), 0, -1);
      put(r, icon(0xe5cc, 21, DIM), 28, -1);
      click(
          r,
          () -> {
            if (!full) dismiss();
            go.run();
          });
      gap(body, 4);
    }

    void toggle(String key, String title, int ic) {
      boolean enabled =
          prefs.getBoolean(
              key,
              !(key.equals("black")
                  || key.equals("firstOnly")
                  || key.equals("slowPill")
                  || key.equals("floating")
                  || key.equals("blur")
                  || key.equals("favBox")
                  || key.equals("twoRows")
                  || key.equals("stats")
                  || key.equals("edge")
                  || key.equals("cropCover")
                  || key.equals("floatCall")));
      LinearLayout r = put(body, row(), -1, 58);
      bg(r, SOFT, 17);
      pad(r, 12, 0);
      put(r, icon(ic, 22, accent), 36, -1);
      gap(r, 10);
      put(r, left(title, 16, FG), 0, -1);
      FrameLayout track = put(r, new FrameLayout(Main.this), 50, 30);
      bg(track, enabled ? accent : BG, 30);
      View thumb = new View(Main.this);
      bg(thumb, enabled ? BG : DIM, 20);
      FrameLayout.LayoutParams lp =
          new FrameLayout.LayoutParams(d(22), d(22), Gravity.LEFT | Gravity.CENTER_VERTICAL);
      lp.leftMargin = d(4);
      track.addView(thumb, lp);
      thumb.setTranslationX(enabled ? d(20) : 0);
      r.setSelected(enabled);
      r.setStateDescription(enabled ? "On" : "Off");
      click(
          r,
          () -> {
            boolean active = !r.isSelected();
            r.setSelected(active);
            r.setStateDescription(active ? "On" : "Off");
            prefs.edit().putBoolean(key, active).apply();
            bg(track, active ? accent : BG, 30);
            bg(thumb, active ? BG : DIM, 20);
            thumb
                .animate()
                .translationX(active ? d(20) : 0)
                .setInterpolator(ease)
                .setDuration(ms(190))
                .start();
            if (key.equals("twoRows")
                || key.equals("stats")
                || key.equals("index")
                || key.equals("firstOnly")
                || key.equals("favBox")
                || key.equals("expandRows")) {
              expanded = null;
              refresh();
            }
            if (key.equals("collapse")) collapseHeader(false);
            if (key.equals("black") || key.equals("floating")) {
              r.setEnabled(false);
              root.postDelayed(
                  () -> {
                    dismiss();
                    if (!isFinishing() && !isDestroyed()) recreate();
                  },
                  205);
            }
          });
      gap(body, 4);
    }

    public void show() {
      super.show();
      visibleSheets.add(this);
      getWindow().setLayout(-1, -1);
      if (FG == 0xff191c21) bars(getWindow(), full ? 24 : 16, 24);
      if (full) enter(body, 10, 0);
    }
  }

  void details(P p) {
    if (p.num.isEmpty()) {
      toast("No caller number");
      return;
    }
    Sheet s = new Sheet(p.name, p.name.equals(p.num) ? "" : p.num);
    View picture = avatar(p.name, p.photo, 108);
    s.body.addView(picture, 2, new LinearLayout.LayoutParams(d(108), d(108)));
    View space = new Space(this);
    s.body.addView(space, 3, new LinearLayout.LayoutParams(1, d(14)));
    LinearLayout primary = put(s.body, row(), -1, 54);
    put(
        primary,
        pill(
            "Call",
            0xe0b0,
            accent,
            () -> {
              s.dismiss();
              dial(p.num);
            }),
        0,
        -1);
    gap(primary, 8);
    put(
        primary,
        pill(
            "Message",
            0xe0c9,
            SOFT,
            () -> {
              s.dismiss();
              sms(p.num);
            }),
        0,
        -1);
    gap(s.body, 10);
    TextView moreActions = put(s.body, txt("More actions", 16, accent), -1, 48);
    int firstAction = s.body.getChildCount();
    s.item(0xe889, "Call history", () -> timeline(p));
    s.item(0xe61d, "Caller layout and preview", () -> individual(p));
    s.item(0xe3c9, "Call notes", () -> note(p.num));
    s.item(0xe193, "Remind me to call", () -> remind(p));
    s.item(0xe9e4, "Assign speed dial", () -> speedSettings(p));
    String poster = "poster." + phoneKey(p.num);
    s.item(
        0xe75f,
        prefs.contains(poster) ? "Change call poster" : "Set call poster",
        () -> choosePoster(p));
    if (prefs.contains(poster))
      s.item(
          0xe872,
          "Remove call poster",
          () -> {
            storePoster(poster, null);
            toast("Poster removed");
          });
    if (p.id == 0) s.item(0xe7fe, "Create contact", () -> create(p.num));
    else {
      s.item(
          p.star ? 0xe838 : 0xe83a,
          p.star ? "Remove from favorites" : "Add to favorites",
          () -> star(p));
      s.item(
          0xe3c9,
          "Edit contact",
          () ->
              open(
                  new Intent(
                      Intent.ACTION_EDIT, ContentUris.withAppendedId(Contacts.CONTENT_URI, p.id))));
    }
    s.item(
        0xf08a,
        "Copy number",
        () -> {
          getSystemService(android.content.ClipboardManager.class)
              .setPrimaryClip(ClipData.newPlainText("Phone", p.num));
          if (Build.VERSION.SDK_INT < 33) toast("Number copied");
        });
    for (int i = firstAction; i < s.body.getChildCount(); i++)
      s.body.getChildAt(i).setVisibility(8);
    Runnable toggle =
        () -> {
          android.transition.ChangeBounds stretch = new android.transition.ChangeBounds();
          stretch.setDuration(ms(250));
          stretch.setInterpolator(ease);
          android.transition.TransitionManager.beginDelayedTransition(
              (ViewGroup) s.body.getParent().getParent(), stretch);
          boolean opening = !moreActions.isSelected();
          moreActions.setSelected(opening);
          moreActions.setText(opening ? "Fewer actions" : "More actions");
          for (int i = firstAction; i < s.body.getChildCount(); i++) {
            View child = s.body.getChildAt(i);
            child.setVisibility(opening ? 0 : 8);
            if (opening && !(child instanceof Space)) enter(child, 6, 0);
          }
          if (!opening) ((ScrollView) s.body.getParent()).scrollTo(0, 0);
        };
    click(moreActions, toggle);

    picture.setOnTouchListener(
        new View.OnTouchListener() {
          float y;

          public boolean onTouch(View v, MotionEvent e) {
            if (e.getActionMasked() == 0) y = e.getRawY();
            if (e.getActionMasked() == 1) {
              float dy = e.getRawY() - y;
              if (Math.abs(dy) < d(9)
                  || dy < -d(24) && !moreActions.isSelected()
                  || dy > d(24) && moreActions.isSelected()) toggle.run();
            }
            return true;
          }
        });
    picture.setContentDescription("Show or hide contact actions");
    picture.setOnClickListener(v -> toggle.run());
    s.show();
    picture.setScaleX(.83f);
    picture.setScaleY(.83f);
    picture
        .animate()
        .scaleX(1)
        .scaleY(1)
        .setDuration(ms(230))
        .setInterpolator(Motion.spring)
        .start();
  }

  void menu() {
    Sheet s = new Sheet("Settings", "", true);
    s.section("You and your phone");
    s.item(0xe40a, "Personalization", this::studio);
    s.item(0xe5d2, "Home and navigation", this::homeOptions);
    s.item(0xe7fd, "Edit my profile", this::profile);
    s.item(0xe574, "Contact shapes", this::shapes);
    s.item(0xe40a, "Appearance", this::appearance);
    s.item(0xe5d2, "List spacing", this::spacing);
    s.section("Calling");
    s.item(0xe61d, "Call screen", this::callStudio);
    s.item(0xe037, "Simulate incoming call", () -> simulate(null));
    s.item(0xe0c9, "Quick replies", this::replies);
    s.item(0xe061, "Call recordings", this::recordings);
    s.item(0xe889, "Call statistics", this::stats);
    s.item(0xe7fb, "Duplicate contacts", this::duplicates);
    s.item(0xe2c6, "Settings backup", this::backup);
    s.item(0xe855, "Do Not Disturb schedules", this::schedule);
    s.item(0xe61d, "Incoming calls", this::incomingSettings);
    s.item(0xe0b0, "Call button shape", this::buttonShape);
    s.item(0xe5d4, "In-call controls", this::controls);
    s.item(0xe155, "Gestures and feedback", this::interactions);
    s.item(0xe9e4, "Speed dial", () -> speedSettings(null));
    s.item(0xe855, "Call reminders", this::reminders);
    s.section("Android");
    s.item(
        0xe0cd,
        "Default phone app",
        () -> open(new Intent(Settings.ACTION_MANAGE_DEFAULT_APPS_SETTINGS)));
    s.item(
        0xe88e,
        "App permissions",
        () ->
            open(
                new Intent(
                    Settings.ACTION_APPLICATION_DETAILS_SETTINGS,
                    Uri.parse("package:" + getPackageName()))));
    s.item(
        0xe8b8,
        "Call settings",
        () -> open(new Intent(android.telecom.TelecomManager.ACTION_SHOW_CALL_SETTINGS)));
    s.item(
        0xe14b,
        "Blocked numbers",
        () -> {
          try {
            open(
                getSystemService(android.telecom.TelecomManager.class)
                    .createManageBlockedNumbersIntent());
          } catch (Exception e) {
            toast("Set Flux Phone as your default phone first");
          }
        });
    s.endGroup();
    put(s.body, txt("Flux Phone   ·   2.0", 14, DIM), -1, 62);
    s.show();
  }

  class PadWindow extends Dialog {
    FrameLayout scene, panel;
    View scrim;
    float fraction;
    boolean closing;

    android.animation.ValueAnimator morph;

    PadWindow() {
      super(Main.this, R.style.OverlayWindow);
    }

    void present(LinearLayout content) {
      scene = new FrameLayout(Main.this);
      scrim = new View(Main.this);
      scrim.setBackgroundColor(0x77000000);
      scrim.setAlpha(0);
      scene.addView(scrim, new FrameLayout.LayoutParams(-1, -1));
      scrim.setOnClickListener(v -> dismiss());
      panel = new FrameLayout(Main.this);
      panel.setClickable(true);
      sheetSurface(panel);
      panel.setClipToOutline(true);
      panel.setAlpha(0);
      scene.addView(panel, new FrameLayout.LayoutParams(-1, -2, Gravity.BOTTOM));
      ScrollView scroll =
          new ScrollView(Main.this) {
            @Override
            public boolean shouldDelayChildPressedState() {
              return false;
            }
          };
      scroll.setVerticalScrollBarEnabled(false);
      scroll.addView(content);
      panel.addView(scroll, new FrameLayout.LayoutParams(-1, -2));
      scene.setOnApplyWindowInsetsListener(
          (v, insets) -> {
            android.graphics.Insets a =
                insets.getInsets(
                    WindowInsets.Type.systemBars() | WindowInsets.Type.displayCutout());
            scene.setPadding(0, a.top, 0, 0);
            panel.setPadding(a.left, 0, a.right, a.bottom);
            return WindowInsets.CONSUMED;
          });
      setContentView(scene);
      Window w = getWindow();
      w.setDecorFitsSystemWindows(false);
      w.setBackgroundDrawableResource(android.R.color.transparent);
      w.setNavigationBarColor(0);
      w.setStatusBarColor(0);
      w.setNavigationBarContrastEnforced(false);
      w.setNavigationBarDividerColor(0);
      if (FG == 0xff191c21) bars(w, 16, 16);
      w.setWindowAnimations(0);
      w.clearFlags(WindowManager.LayoutParams.FLAG_DIM_BEHIND);
      w.setSoftInputMode(WindowManager.LayoutParams.SOFT_INPUT_STATE_ALWAYS_HIDDEN);
      show();
      w.setLayout(-1, -1);
      scene
          .getViewTreeObserver()
          .addOnPreDrawListener(
              new ViewTreeObserver.OnPreDrawListener() {
                public boolean onPreDraw() {
                  scene.getViewTreeObserver().removeOnPreDrawListener(this);
                  if (isShowing() && !closing) {

                    play(true);
                  }
                  return true;
                }
              });
    }

    void apply(float f) {
      fraction = f;
      panel.setTranslationY(Travel.sheetOffset(f) * Math.min(panel.getHeight() * .22f, d(96)));
      panel.setAlpha(Math.min(1f, f * 2.7f));
      scrim.setAlpha(f);
    }

    void play(boolean opening) {
      if (morph != null) morph.cancel();
      morph = android.animation.ValueAnimator.ofFloat(fraction, opening ? 1 : 0);
      morph.setDuration(ms(opening ? 265 : 205));
      morph.setInterpolator(new android.view.animation.PathInterpolator(.22f, .02f, .14f, 1f));
      morph.addUpdateListener(step -> apply((float) step.getAnimatedValue()));
      if (!opening)
        morph.addListener(
            new android.animation.AnimatorListenerAdapter() {
              public void onAnimationEnd(android.animation.Animator a) {
                finishClose();
              }
            });
      morph.start();
    }

    void finishClose() {
      closing = true;
      if (morph != null) {
        morph.removeAllListeners();
        morph.removeAllUpdateListeners();
        morph.cancel();
      }

      super.dismiss();
    }

    @Override
    public void cancel() {
      dismiss();
    }

    @Override
    public void dismiss() {
      if (closing) return;
      closing = true;
      if (!isShowing() || fraction == 0 || isFinishing() || isDestroyed()) {
        finishClose();
        return;
      }
      play(false);
    }

    @Override
    public boolean dispatchTouchEvent(MotionEvent e) {
      return closing || super.dispatchTouchEvent(e);
    }
  }

  Dialog padDialog;

  void keypad(String value) {
    if (padDialog instanceof PadWindow && padDialog.isShowing())
      ((PadWindow) padDialog).finishClose();
    hide();
    PadWindow dialog = new PadWindow();
    padDialog = dialog;
    dialog.setOnDismissListener(
        dlg -> {
          if (padDialog == dialog) {
            padDialog = null;
            keypadNumber = null;
            suggestions = null;
          }
        });
    LinearLayout box = col();
    sheetSurface(box);
    pad(box, 16, 14);
    View grip = put(box, new View(this), 38, 4);
    bg(grip, DIM, 8);
    gap(box, 6);
    suggestions = put(box, col(), -1, -2);
    LinearLayout bar = put(box, row(), -1, 62);
    EditText number = put(bar, new EditText(this), 0, -1);
    number.setInputType(InputType.TYPE_CLASS_PHONE);
    number.setTextDirection(View.TEXT_DIRECTION_LTR);
    number.setShowSoftInputOnFocus(false);
    number.setGravity(17);
    number.setTextSize(27);
    number.setSingleLine();
    number.setBackground(null);
    keypadNumber = number;
    watch(number, this::suggest);
    number.setText(value);
    number.setSelection(number.length());
    TextView del =
        put(
            bar,
            btn(
                0xe14a,
                "Delete",
                FG,
                () -> number.dispatchKeyEvent(new KeyEvent(0, KeyEvent.KEYCODE_DEL))),
            50,
            52);
    del.setOnLongClickListener(
        v -> {
          number.setText("");
          return true;
        });
    showPad(
        box,
        k -> {
          int a = Math.max(0, number.getSelectionStart()),
              b = Math.max(0, number.getSelectionEnd());
          number.getText().replace(Math.min(a, b), Math.max(a, b), k);
          number.setSelection(Math.min(number.length(), Math.min(a, b) + 1));
          digitPulse(number);
        });
    LinearLayout actions = put(box, row(), -1, 62);
    put(
        actions,
        btn(0xe7fe, "Save contact", FG, () -> create(number.getText().toString())),
        60,
        -1);
    callButton(
        actions,
        pill(
            "Call",
            0xe0b0,
            GREEN,
            () -> {
              String n = number.getText().toString();
              if (n.isEmpty()) {
                for (P recent : history)
                  if (recent.type == 2 && !recent.num.isEmpty()) {
                    number.setText(recent.num);
                    break;
                  }
                number.setSelection(number.length());
                return;
              }
              dialog.dismiss();
              dial(n);
            }),
        GREEN,
        true);
    put(actions, btn(0xe5cf, "Hide keypad", FG, dialog::dismiss), 60, -1);
    dialog.present(box);
  }

  void incomingSettings() {
    Sheet s = new Sheet("Incoming calls", "", true);
    int[] chosen = {ringMode()};
    LinearLayout preview = put(s.body, col(), -1, -2);
    bg(preview, CARD, 32);
    pad(preview, 8, 12);
    FrameLayout sample = put(preview, new FrameLayout(this), -1, 120);
    int[] selectedShape = {prefs.getInt("incomingShape", prefs.getInt("shape", 0))};
    int[] mixed = {-1};
    boolean[] cover = {prefs.getBoolean("cover", false)};
    LinearLayout[] chips = new LinearLayout[8];
    TextView[] backgrounds = new TextView[2];
    Runnable renderSample =
        () -> {
          sample.removeAllViews();
          for (int i = 0; i < 2; i++) {
            boolean active = cover[0] == (i == 1);
            backgrounds[i].setSelected(active);
            backgrounds[i].setTextColor(active ? onAccent : FG);
            bg(backgrounds[i], active ? accent : CARD, active ? 28 : 16);
          }
          for (int i = 0; i < 8; i++) {
            boolean on = selectedShape[0] == i && !cover[0];
            bg(chips[i], on ? navFill : CARD, on ? 28 : 18);
            chips[i].setSelected(on);
            ((TextView) chips[i].getChildAt(1)).setTextColor(on ? navInk : FG);
          }
          if (cover[0]) {
            android.graphics.drawable.GradientDrawable gradient =
                new android.graphics.drawable.GradientDrawable(
                    android.graphics.drawable.GradientDrawable.Orientation.TL_BR,
                    new int[] {tone(BG, accent, .38f), BG});
            gradient.setCornerRadius(d(22));
            sample.setBackground(gradient);
            TextView label = txt("Full photo · No center icon", 15, FG);
            sample.addView(label, new FrameLayout.LayoutParams(-1, -1));
            return;
          }
          sample.setBackground(null);
          if (selectedShape[0] == 6)
            mixed[0] =
                Ring.nextShape(
                    mixed[0], java.util.concurrent.ThreadLocalRandom.current().nextInt(42));
          Monogram face =
              new Monogram(
                  this, "Ali Hassan", 84, selectedShape[0] == 6 ? mixed[0] : selectedShape[0]);
          sample.addView(
              new Motion.Signal(this, face), new FrameLayout.LayoutParams(d(118), d(118), 17));
          sample.addView(face, new FrameLayout.LayoutParams(d(84), d(84), 17));
        };

    gap(preview, 6);
    put(preview, txt("Ali Hassan", 22, FG), -1, 32);
    TextView status = put(preview, txt("Try the controls below", 14, DIM), -1, 26);
    status.setAccessibilityLiveRegion(View.ACCESSIBILITY_LIVE_REGION_POLITE);
    gap(preview, 10);
    LinearLayout stage = put(preview, col(), -1, -2);
    gap(s.body, 14);
    put(s.body, left("Caller photo", 18, FG), -1, 40);
    LinearLayout modes = put(s.body, row(), -1, 52);
    for (int i = 0; i < 2; i++) {
      final int index = i;
      backgrounds[i] = put(modes, txt(i == 0 ? "Shaped photo" : "Full cover", 15, FG), 0, 50);
      click(
          backgrounds[i],
          () -> {
            cover[0] = index == 1;
            renderSample.run();
          });
      if (i == 0) gap(modes, 8);
    }
    gap(s.body, 10);
    int[] positions = {0, 7, 1, 2, 3, 4, 5, 6};
    for (int j = 0; j < 8; j += 4) {
      LinearLayout strip = put(s.body, row(), -1, 86);
      for (int k = j; k < j + 4; k++) {
        final int id = positions[k];
        LinearLayout tile = chips[id] = put(strip, col(), 0, 80);
        tile.setGravity(17);
        put(tile, new Monogram(this, id == 6 ? "M" : "A", 40, id), 40, 40);
        TextView caption =
            put(tile, txt(id == 1 ? "Rounded" : Monogram.styles[id], 12, FG), -1, 24);
        caption.setAutoSizeTextTypeUniformWithConfiguration(9, 12, 1, 2);
        click(
            tile,
            () -> {
              selectedShape[0] = id;
              cover[0] = false;
              renderSample.run();
            });
        if (k < j + 3) gap(strip, 5);
      }
    }
    renderSample.run();
    TextView tip =
        put(
            s.body,
            left(
                "Mix changes shape on each call. Full cover shows the call poster or contact photo"
                    + " without blur, including on the lock screen.",
                14,
                DIM),
            -1,
            -2);
    tip.setSingleLine(false);
    pad(tip, 6, 8);
    put(s.body, left("Answer gesture", 18, FG), -1, 40);
    TextView[] choices = new TextView[4];
    Runnable redraw =
        () -> {
          for (int j = 0; j < 4; j++) {
            boolean selected = chosen[0] == j;
            TextView chip = choices[j];
            bg(chip, selected ? accent : CARD, selected ? 26 : 16);
            chip.setTextColor(selected ? onAccent : FG);
            chip.setSelected(selected);
          }
          stage.removeAllViews();
          status.setText("Try the controls below");
          ringActions(
              stage,
              chosen[0],
              () -> status.setText("Preview · Declined"),
              () -> status.setText("Preview · Answered"));
          enter(stage, 8, 0);
        };
    for (int i = 0; i < 4; i += 2) {
      LinearLayout row = put(s.body, row(), -1, 58);
      for (int j = i; j < i + 2; j++) {
        final int id = j;
        choices[j] = put(row, txt(Ring.names[j], 15, FG), 0, 52);
        click(
            choices[j],
            () -> {
              chosen[0] = id;
              redraw.run();
            });
        if (j == i) gap(row, 8);
      }
    }
    redraw.run();
    gap(s.body, 14);
    put(
        s.body,
        pill(
            "Apply layout",
            0xe5ca,
            accent,
            () -> {
              prefs
                  .edit()
                  .putInt("ringMode", chosen[0])
                  .putInt("incomingShape", selectedShape[0])
                  .putBoolean("cover", cover[0])
                  .apply();
              s.dismiss();
              toast(Ring.names[chosen[0]] + " selected");
            }),
        -1,
        54);
    gap(s.body, 18);
    s.toggle("compact", "Compact incoming calls", 0xe7f4);
    TextView note =
        put(
            s.body,
            left(
                "The selected layout appears on the full call screen. Compact notifications use"
                    + " Android’s call controls.",
                14,
                DIM),
            -1,
            -2);
    note.setSingleLine(false);
    pad(note, 10, 10);
    s.show();
  }

  void homeOptions() {
    Sheet s = new Sheet("Home and navigation", "", true);
    s.toggle("twoRows", "Two rows of favorites", 0xe838);
    s.toggle("stats", "Call statistics card", 0xe889);
    s.toggle("index", "Contact alphabet index", 0xe7fb);
    s.item(
        0xe574,
        "Favorite shapes",
        () -> {
          Sheet mask = new Sheet("Favorite shapes", "Home shortcuts");
          mask.item(
              0xe5d5,
              "Follow contact shapes",
              () -> {
                prefs.edit().remove("favoriteShape").apply();
                refresh();
              });
          for (int i = 0; i < Monogram.styles.length; i++) {
            int n = i;
            mask.item(
                0xe7fd,
                Monogram.styles[i],
                () -> {
                  prefs.edit().putInt("favoriteShape", n).apply();
                  refresh();
                });
          }
          mask.show();
        });
    s.item(0xe5d2, "Navigation destinations", this::destinations);
    s.item(
        0xe5d5,
        "Reset favorite order",
        () -> {
          prefs.edit().remove("favoriteOrder").apply();
          refresh();
        });
    TextView help =
        put(
            s.body,
            left(
                "Hold and drag a favorite on Recents to move it. Tap a favorite to call.", 14, DIM),
            -1,
            -2);
    help.setSingleLine(false);
    s.show();
  }

  static final String[] destinations = {
    "Recents", "Favorites", "Contacts", "Menu", "Keypad", "Statistics", "Reminders", "Search"
  };

  String navOrder() {
    return Layouts.nav(prefs.getString("navOrder", "012"));
  }

  void destinations() {
    Sheet s = new Sheet("Navigation destinations", "Menu stays in the last position");
    String order = navOrder();
    for (int slot = 0; slot < 3; slot++) {
      int pos = slot;
      s.item(
          0xe5d2,
          (slot + 1) + "    " + destinations[order.charAt(slot) - 48],
          () -> {
            Sheet options = new Sheet("Position " + (pos + 1), "Select a destination");
            for (int id = 0; id < 8; id++)
              if (id != 3) {
                int dest = id;
                options.item(
                    0xe5cc,
                    destinations[id],
                    () -> {
                      String changed = Layouts.move(order, pos, dest);
                      if (changed.indexOf('0') < 0) {
                        toast("Keep Recents in one position");
                        destinations();
                        return;
                      }
                      prefs.edit().putString("navOrder", changed).apply();
                      navbar(-1);
                      destinations();
                    });
              }
            options.show();
          });
    }
    s.item(
        0xe5d5,
        "Reset",
        () -> {
          prefs.edit().remove("navOrder").apply();
          navbar(-1);
        });
    s.show();
  }

  List<P> favorites() {
    List<P> result = new ArrayList<>();
    Set<Long> seen = new HashSet<>();
    for (P p : contacts) if (p.star && seen.add(p.id)) result.add(p);
    List<String> order = Arrays.asList(prefs.getString("favoriteOrder", "").split(","));
    result.sort(
        Comparator.comparingInt(
            p -> {
              int i = order.indexOf(String.valueOf(p.id));
              return i < 0 ? Integer.MAX_VALUE : i;
            }));
    return result;
  }

  void dragFavorite(View tile, P person, HorizontalScrollView strip) {
    tile.setOnLongClickListener(
        v ->
            v.startDragAndDrop(
                ClipData.newPlainText("Favorite", ""), new View.DragShadowBuilder(v), person, 0));
    tile.setOnDragListener(
        (v, e) -> {
          if (!(e.getLocalState() instanceof P)) return false;
          P source = (P) e.getLocalState();
          switch (e.getAction()) {
            case DragEvent.ACTION_DRAG_ENTERED:
              v.animate().scaleX(.92f).scaleY(.92f).setDuration(ms(125)).start();
              break;
            case DragEvent.ACTION_DRAG_LOCATION:
              int x =
                  v.getLeft()
                      + ((View) v.getParent()).getLeft()
                      + (int) e.getX()
                      - strip.getScrollX();
              if (x < d(24)) strip.scrollBy(-d(8), 0);
              else if (x > strip.getWidth() - d(24)) strip.scrollBy(d(8), 0);
              break;
            case DragEvent.ACTION_DROP:
              List<String> order = new ArrayList<>();
              for (P p : favorites()) order.add(String.valueOf(p.id));
              String from = String.valueOf(source.id);
              int at = order.indexOf(String.valueOf(person.id));
              if (at >= 0 && order.remove(from)) {
                order.add(at, from);
                prefs.edit().putString("favoriteOrder", String.join(",", order)).apply();
                int offset = strip.getScrollX();
                list.post(
                    () -> {
                      refresh();
                      if (top.getChildAt(0) instanceof HorizontalScrollView) {
                        View fresh = top.getChildAt(0);
                        fresh.post(() -> fresh.scrollTo(offset, 0));
                      }
                    });
              }
              break;
            case DragEvent.ACTION_DRAG_EXITED:
            case DragEvent.ACTION_DRAG_ENDED:
              v.animate().scaleX(1).scaleY(1).setDuration(ms(180)).start();
              break;
          }
          return true;
        });
  }

  TextView letters;

  void alphabet() {
    if (letters != null) contentFrame.removeView(letters);
    letters = null;
    boolean useIndex =
        tab == 2 && !searching && prefs.getBoolean("index", true) && !shown.isEmpty();
    int end = d(useIndex ? 32 : 14);
    if (list.getPaddingRight() != end) list.setPadding(d(14), 0, end, list.getPaddingBottom());
    if (!useIndex) return;
    LinkedHashMap<String, Integer> offsets = new LinkedHashMap<>();
    for (int i = 0; i < shown.size(); i++) offsets.putIfAbsent(shown.get(i).group, i + 1);
    ArrayList<String> keys = new ArrayList<>(offsets.keySet());
    TextView rail = letters = txt("", 11, accent);
    rail.setSingleLine(false);
    rail.setMaxLines(30);
    bg(rail, CARD, 16);
    rail.setContentDescription("Slide to jump by letter");
    int slots =
        Math.max(3, Math.min(24, (getResources().getConfiguration().screenHeightDp - 455) / 17));
    List<String> chunks = new ArrayList<>();
    int shownCount = Math.min(slots, keys.size());
    for (int i = 0; i < shownCount; i++)
      chunks.add(keys.get(Math.round(i * (keys.size() - 1f) / Math.max(1, shownCount - 1))));
    rail.setText(String.join("\n", chunks));
    rail.setAutoSizeTextTypeUniformWithConfiguration(8, 12, 1, 2);
    FrameLayout.LayoutParams lp =
        new FrameLayout.LayoutParams(
            d(26), d(shownCount * 17 + 16), Gravity.RIGHT | Gravity.CENTER_VERTICAL);
    contentFrame.addView(rail, lp);
    rail.setElevation(d(4));
    rail.setOnTouchListener(
        (v, e) -> {
          if (e.getActionMasked() == 0 || e.getActionMasked() == 2) {
            int i =
                Math.max(
                    0,
                    Math.min(
                        keys.size() - 1,
                        (int)
                            ((e.getY() - d(8))
                                * keys.size()
                                / Math.max(1, v.getHeight() - d(16)))));
            list.setSelection(offsets.get(keys.get(i)));
            v.setContentDescription(keys.get(i));
          }
          return true;
        });
  }

  String elapsed(long seconds) {
    return android.text.format.DateUtils.formatElapsedTime(seconds);
  }

  void statsCard(LinearLayout parent, List<P> calls) {
    long duration = 0;
    int missed = 0;
    for (P p : calls) {
      duration += p.duration;
      if (p.type == 3) missed++;
    }
    LinearLayout bar = put(parent, row(), -1, 74);
    bg(bar, CARD, 24);
    pad(bar, 6, 6);
    long seconds = duration;
    int misses = missed;
    for (int i = 0; i < 3; i++) {
      int index = i;
      LinearLayout part = put(bar, col(), 0, -1);
      part.setGravity(17);
      TextView value = put(part, txt("", 18, accent), -1, 28);
      value.setAutoSizeTextTypeUniformWithConfiguration(11, 18, 1, 2);
      put(part, txt(new String[] {"Calls", "Missed", "Talk time"}[i], 12, DIM), -1, 20);
      android.animation.ValueAnimator counter = android.animation.ValueAnimator.ofFloat(0, 1);
      counter.setDuration(ms(420));
      counter.setInterpolator(ease);
      counter.addUpdateListener(
          a -> {
            float f = (float) a.getAnimatedValue();
            value.setText(
                index == 2
                    ? elapsed(Math.round(seconds * f))
                    : String.valueOf(Math.round(f * (index == 0 ? calls.size() : misses))));
          });
      counter.start();
    }
    gap(parent, 10);
  }

  void stats() {
    Sheet s = new Sheet("Call statistics", "", true);
    statsCard(s.body, history);
    put(s.body, left("Talk time by number · Last " + history.size() + " calls", 15, DIM), -1, 42);
    Map<String, Long> totals = new HashMap<>();
    Map<String, P> sample = new HashMap<>();
    for (P p : history)
      if (!p.matchKey.isEmpty()) {
        totals.put(p.matchKey, totals.getOrDefault(p.matchKey, 0L) + p.duration);
        sample.put(p.matchKey, p);
      }
    List<String> keys = new ArrayList<>(totals.keySet());
    keys.sort((a, b) -> Long.compare(totals.get(b), totals.get(a)));
    for (String k : keys) {
      P p = sample.get(k);
      s.item(0xe889, elapsed(totals.get(k)) + "   " + p.name, () -> timeline(p));
    }
    s.show();
  }

  void duplicates() {
    Sheet s = new Sheet("Duplicate contacts", "", true);
    Map<String, Map<Long, P>> rows = new LinkedHashMap<>();
    for (P p : contacts)
      if (!p.matchKey.isEmpty())
        rows.computeIfAbsent(p.matchKey, k -> new LinkedHashMap<>()).put(p.id, p);
    int groups = 0;
    for (Map<Long, P> group : rows.values())
      if (group.size() > 1) {
        groups++;
        put(s.body, left(group.values().iterator().next().num, 16, accent), -1, 48);
        for (P p : group.values())
          s.item(
              0xe7fd,
              p.name,
              () ->
                  open(
                      new Intent(
                          Intent.ACTION_VIEW,
                          ContentUris.withAppendedId(Contacts.CONTENT_URI, p.id))));
      }
    if (groups == 0)
      put(
          s.body,
          txt(
              ok(READ_CONTACTS) ? "No shared numbers found" : "Allow contacts access first",
              16,
              DIM),
          -1,
          72);
    s.show();
  }

  void choice(Sheet s, String label, String key, int fallback, String... names) {
    LinearLayout r = put(s.body, row(), -1, 68);
    bg(r, CARD, 18);
    pad(r, 16, 0);
    LinearLayout l = put(r, col(), 0, -2);
    put(l, left(label, 16, FG), -1, 24);
    int index = prefs.getInt(key, fallback);
    TextView val =
        put(l, left(names[Math.max(0, Math.min(index, names.length - 1))], 14, accent), -1, 22);
    put(r, icon(0xe5cf, 24, accent), 32, -1);
    click(
        r,
        () ->
            new AlertDialog.Builder(this)
                .setTitle(label)
                .setSingleChoiceItems(
                    names,
                    prefs.getInt(key, fallback),
                    (d, i) -> {
                      prefs.edit().putInt(key, i).apply();
                      val.setText(names[i]);
                      d.dismiss();
                      if (key.endsWith("Buzz")) buzz(val, key);
                    })
                .show());
    gap(s.body, 5);
  }

  void slider(
      Sheet s,
      String label,
      String key,
      int fallback,
      int low,
      int high,
      int step,
      String unit,
      Runnable change) {
    LinearLayout block = put(s.body, col(), -1, 86);
    bg(block, CARD, 18);
    pad(block, 12, 4);
    LinearLayout r = put(block, row(), -1, 36);
    put(r, left(label, 15, FG), 0, -1);
    int initial = prefs.getInt(key, fallback);
    TextView value =
        put(
            r,
            txt(key.equals("stroke") ? initial / 10f + " dp" : initial + unit, 14, accent),
            84,
            -1);
    SeekBar bar = put(block, new SeekBar(this), -1, 40);
    bar.setContentDescription(label);
    bar.setMax((high - low) / step);
    bar.setProgress((initial - low) / step);
    bar.setProgressTintList(android.content.res.ColorStateList.valueOf(accent));
    bar.setThumbTintList(android.content.res.ColorStateList.valueOf(accent));
    bar.setOnSeekBarChangeListener(
        new SeekBar.OnSeekBarChangeListener() {
          public void onProgressChanged(SeekBar v, int n, boolean user) {
            if (!user) return;
            int x = low + n * step;
            value.setText(key.equals("stroke") ? x / 10f + " dp" : x + unit);
            prefs.edit().putInt(key, x).apply();
            if (change != null) change.run();
          }

          public void onStartTrackingTouch(SeekBar b) {}

          public void onStopTrackingTouch(SeekBar b) {}
        });
    gap(s.body, 5);
  }

  void studio() {
    Sheet s = new Sheet("Personalization", "", true);
    LinearLayout demo = put(s.body, row(), -1, 88);
    pad(demo, 12, 0);
    put(demo, avatar("Ali", null, 48), 48, 48);
    gap(demo, 12);
    TextView title = put(demo, left("Ali Hassan", 19, FG), 0, -1);
    TextView glyph = put(demo, icon(0xe0b0, 26, accent), 48, 48);
    Runnable preview =
        () -> {
          bg(demo, SOFT, 22);
          title.setTypeface(
              android.graphics.Typeface.create(bold, prefs.getInt("weight", 720), false));
          bounce(glyph);
        };
    preview.run();
    gap(s.body, 12);
    LinearLayout chips = put(s.body, row(), -1, 54);
    String[] labels = {"Dark", "Light", "Auto", "AMOLED"};
    TextView[] tabs = new TextView[4];
    Runnable refreshTheme =
        () -> {
          int active = prefs.getBoolean("black", false) ? 3 : prefs.getInt("theme", 0);
          boolean light =
              active == 1 || active == 2 && (getResources().getConfiguration().uiMode & 48) == 16;
          for (int n = 0; n < 4; n++) {
            bg(tabs[n], n == active ? accent : CARD, 22);
            tabs[n].setTextColor(n == active ? onAccent : FG);
          }
          bg(demo, light ? 0xffe7eaf0 : active == 3 ? 0xff000000 : 0xff303236, 22);
          title.setTextColor(light ? 0xff20242b : 0xfff5f6fc);
          glyph.setTextColor(light ? 0xff3d5367 : 0xffc1c9d1);
        };
    for (int i = 0; i < 4; i++) {
      final int n = i;
      tabs[i] = put(chips, txt(labels[i], 13, FG), 0, 46);
      if (i < 3) gap(chips, 4);
      click(
          tabs[i],
          () -> {
            prefs.edit().putInt("theme", n == 3 ? 0 : n).putBoolean("black", n == 3).apply();
            refreshTheme.run();
          });
    }
    refreshTheme.run();
    gap(s.body, 8);
    Runnable repaint =
        () -> {
          preview.run();
          refreshTheme.run();
        };
    slider(s, "Corner roundness", "round", 100, 40, 140, 5, "%", repaint);
    slider(s, "Font weight", "weight", 720, 500, 900, 20, "", repaint);
    slider(s, "Animation duration", "motion", 100, 50, 160, 5, "%", repaint);
    put(
        s.body,
        pill(
            "Apply and refresh",
            0xe5ca,
            accent,
            () -> {
              s.dismiss();
              recreate();
            }),
        -1,
        52);
    gap(s.body, 15);
    put(s.body, left("Haptic feedback", 19, FG), -1, 48);
    String[] levels = {"Off", "Light", "Firm"};
    choice(s, "Keypad", "keyBuzz", prefs.getInt("buzz", 1), levels);
    choice(s, "Call controls", "callBuzz", prefs.getInt("buzz", 1), levels);
    choice(s, "Swipe gestures", "gestureBuzz", prefs.getInt("buzz", 1), levels);
    s.show();
  }

  void callStudio() {
    Sheet s = new Sheet("Call screen", "", true);
    String[] modes = {"Follow appearance", "Full cover", "Plain with avatar", "Blur with avatar"};
    choice(s, "Answered incoming calls", "inLook", 0, modes);
    choice(s, "Outgoing calls", "outLook", 0, modes);
    s.toggle("floatCall", "Floating controls", 0xe5d4);
    s.toggle("wave", "Animated call waveform", 0xe01d);
    s.toggle("minimize", "Swipe down to minimize", 0xe5cf);
    LinearLayout row = put(s.body, row(), -1, 102);
    bg(row, BAR, 26);
    String order = Controls.valid(prefs.getString("controls", "0123"));
    for (int i = 0; i < 4; i++) {
      LinearLayout slot = put(row, col(), 0, -1);
      slot.setGravity(17);
      int id = order.charAt(i) - 48;
      TextView btn = put(slot, icon(Controls.icons[id], 28, i == 0 ? onAccent : FG), 56, 56);
      btn.setContentDescription(Controls.names[id]);
      bg(btn, i == 0 ? accent : SOFT, i == 0 ? 18 : 60);
      click(btn, () -> bounce(btn));
    }
    Runnable sizePreview =
        () -> {
          int side =
              Math.min(
                  prefs.getInt("tileSize", 78),
                  (getResources().getConfiguration().screenWidthDp - 56) / 4);
          for (int i = 0; i < 4; i++) {
            TextView glyph = (TextView) ((ViewGroup) row.getChildAt(i)).getChildAt(0);
            glyph.getLayoutParams().width = glyph.getLayoutParams().height = d(side);
            glyph.setTextSize(side * .42f);
            glyph.requestLayout();
          }
        };
    sizePreview.run();
    slider(s, "Control size", "tileSize", 78, 56, 84, 2, " dp", sizePreview);

    put(s.body, left("Caller and background", 18, FG), -1, 50);
    slider(s, "Name size", "nameSize", 36, 24, 48, 2, " sp", null);
    slider(s, "Name spacing", "nameOffset", 12, 0, 80, 4, " dp", null);
    s.toggle("cropCover", "Crop photo to fill screen", 0xe3be);
    slider(s, "Blur radius", "blurRadius", 26, 2, 48, 2, " dp", null);
    slider(s, "Photo brightness", "brightness", 100, 20, 100, 5, "%", null);
    put(s.body, left("Incoming calls", 18, FG), -1, 48);
    s.toggle("edge", "Pulse screen edges", 0xe40a);
    slider(s, "Ring count", "rings", 3, 1, 5, 1, "", null);
    slider(s, "Ring thickness", "stroke", 16, 6, 36, 2, " ×0.1 dp", null);
    slider(s, "Pulse duration", "period", 2100, 900, 4000, 100, " ms", null);
    s.item(0xe61d, "Simulate incoming call", () -> simulate(null));
    s.show();
  }

  void simulate(P sample) {
    String name = sample == null ? "Ali Hassan" : sample.name;
    String number = sample == null ? "" : sample.num;
    String photo = sample == null ? null : sample.photo;
    String poster = prefs.getString("poster." + phoneKey(number), photo);
    Dialog dialog = new Dialog(this, R.style.OverlayWindow);
    FrameLayout shell = new FrameLayout(this);
    shell.setBackgroundColor(BG);
    int faceMode = prefs.getInt("faceMode." + phoneKey(number), 0);
    boolean cover = faceMode == 0 ? prefs.getBoolean("cover", false) : faceMode == 1;

    boolean blur = !cover && prefs.getBoolean("blur", false);
    boolean artVisible =
        sample == null || poster != null && (cover || blur || !Objects.equals(poster, photo));
    ImageView image = new ImageView(this);
    View tint = new View(this);
    if (artVisible) {
      shell.addView(image);
      shell.addView(tint);
      tint.setBackgroundColor(cover ? 0x45000000 : 0x88000000);
    }
    if (prefs.getBoolean("edge", false)) shell.addView(new Motion.Edge(this));
    ScrollView scroll = new ScrollView(this);
    scroll.setFillViewport(true);
    shell.addView(scroll);
    LinearLayout page = col();
    scroll.addView(page);
    scroll.setOnApplyWindowInsetsListener(
        (v, in) -> {
          android.graphics.Insets p =
              in.getInsets(WindowInsets.Type.systemBars() | WindowInsets.Type.displayCutout());
          v.setPadding(p.left + d(12), p.top + d(14), p.right + d(12), p.bottom + d(20));
          return WindowInsets.CONSUMED;
        });
    put(page, pill("Exit simulation", 0xe5cd, CARD, dialog::dismiss), 190, 48);
    gap(page, prefs.getInt("nameOffset", 12));
    int size = prefs.getInt("nameSize", 36);
    TextView n = put(page, txt(name, size, artVisible ? 0xffffffff : FG), -1, size + 20);
    n.setAutoSizeTextTypeUniformWithConfiguration(16, size, 1, 2);
    put(page, txt("Incoming call preview", 15, n.getCurrentTextColor()), -1, 32);
    FrameLayout box = put(page, new FrameLayout(this), -1, 0);
    Monogram[] simulated = new Monogram[1];
    if (!cover) {
      int style = prefs.getInt("incomingShape", prefs.getInt("shape", 0));
      Monogram m =
          avatar(
              name, photo, 176, style == 6 ? Ring.nextShape(-1, new Random().nextInt(7)) : style);
      simulated[0] = m;
      box.addView(new Motion.Signal(this, m), new FrameLayout.LayoutParams(d(210), d(210), 17));
      box.addView(m, new FrameLayout.LayoutParams(d(176), d(176), 17));
    }
    put(page, pill("Message", 0xe0c9, CARD, () -> toast("Preview only")), 158, 46);
    gap(page, 18);
    ringActions(
        page,
        prefs.getInt("layout." + phoneKey(number), ringMode()),
        () -> {
          dialog.dismiss();
          toast("Preview declined");
        },
        () -> {
          dialog.dismiss();
          toast("Preview answered");
        });
    if (artVisible)
      pool.execute(
          () -> {
            try {
              android.graphics.Bitmap bitmap =
                  sample == null ? Sample.scene() : readCover(poster, blur);
              runOnUiThread(
                  () -> {
                    if (!dialog.isShowing()) return;
                    setCover(image, bitmap, blur);
                    if (sample == null && simulated[0] != null) simulated[0].show(bitmap);
                  });
            } catch (Exception ignored) {
              runOnUiThread(
                  () -> {
                    tint.setBackgroundColor(0);
                    n.setTextColor(FG);
                  });
            }
          });
    dialog.setContentView(shell);
    sheetWindow(dialog.getWindow());
    dialog.show();
    dialog.getWindow().setLayout(-1, -1);
  }

  void replies() {
    Sheet s = new Sheet("Quick replies", "Review each draft in your messaging app");
    EditText[] edits = new EditText[3];
    for (int i = 0; i < 3; i++) {
      EditText e = edits[i] = put(s.body, new EditText(this), -1, 64);
      e.setTextColor(FG);
      e.setText(reply(i));
      e.setMaxLines(2);
    }
    s.item(
        0xe5ca,
        "Save replies",
        () -> {
          SharedPreferences.Editor ed = prefs.edit();
          for (int i = 0; i < 3; i++) {
            String x = edits[i].getText().toString().trim();
            if (!x.isEmpty()) ed.putString("reply" + i, x);
          }
          ed.apply();
        });
    s.show();
  }

  void individual(P p) {
    Sheet s = new Sheet("Caller layout", p.name);
    String key = "layout." + phoneKey(p.num);
    choice(
        s,
        "Incoming picture",
        "faceMode." + phoneKey(p.num),
        0,
        "Follow global layout",
        "Full cover",
        "Shaped photo");
    choice(
        s,
        "During calls",
        "during." + phoneKey(p.num),
        0,
        "Follow call screen",
        "Full cover",
        "Plain with avatar",
        "Blur with avatar");
    put(s.body, left("Answer gesture", 16, FG), -1, 44);
    s.item(0xe5d5, "Use global gesture", () -> prefs.edit().remove(key).apply());
    for (int i = 0; i < 4; i++) {
      int index = i;
      s.item(
          prefs.getInt(key, -1) == i ? 0xe5ca : 0xe61d,
          Ring.names[i],
          () -> {
            prefs.edit().putInt(key, index).apply();
            simulate(p);
          });
    }
    s.item(0xe037, "Simulate this caller", () -> simulate(p));
    s.show();
  }

  void schedule() {
    for (String action :
        new String[] {
          "android.settings.ZEN_MODE_AUTOMATION_SETTINGS",
          "android.settings.ZEN_MODE_SETTINGS",
          Settings.ACTION_SOUND_SETTINGS
        }) {
      try {
        startActivity(new Intent(action));
        return;
      } catch (RuntimeException ignored) {
      }
    }
    toast("Open Do Not Disturb in Android Settings");
  }

  void backup() {
    Sheet s = new Sheet("Settings backup", "Appearance, layout and gesture preferences");
    s.item(
        0xe2c6,
        "Export settings",
        () ->
            startActivityForResult(
                new Intent(Intent.ACTION_CREATE_DOCUMENT)
                    .setType("application/json")
                    .addCategory(Intent.CATEGORY_OPENABLE)
                    .putExtra(Intent.EXTRA_TITLE, "FluxPhone-settings.json"),
                92));
    s.item(
        0xe2c4,
        "Restore settings",
        () ->
            startActivityForResult(
                new Intent(Intent.ACTION_OPEN_DOCUMENT)
                    .setType("application/json")
                    .addCategory(Intent.CATEGORY_OPENABLE),
                93));
    TextView info =
        put(
            s.body,
            left(
                "Excludes personal data, contact overrides, favorite order, messages, notes,"
                    + " reminders and call history.",
                14,
                DIM),
            -1,
            -2);
    info.setSingleLine(false);
    s.show();
  }

  static final String boolPrefs =
      "dynamic black firstOnly slowPill collapse favBox expandRows floating blur cover swipe slide"
          + " t9 compact denseList edge cropCover floatCall minimize wave index twoRows stats";
  static final String intPrefs =
      "theme:0:2 weight:500:900 round:40:140 motion:50:160 shape:0:7 favoriteShape:0:7"
          + " incomingShape:0:7 height:62:98 avatar:36:60 space:0:12 callShape:0:2 ringMode:0:3"
          + " buzz:0:2 callBuzz:0:2 keyBuzz:0:2 gestureBuzz:0:2 outLook:0:3 inLook:0:3"
          + " tileSize:56:84 nameSize:24:48 nameOffset:0:80 blurRadius:2:48 brightness:20:100"
          + " rings:1:5 stroke:6:36 period:900:4000";

  void transfer(Uri uri, boolean save) {
    pool.execute(
        () -> {
          try {
            List<String> keys =
                new ArrayList<>(
                    Arrays.asList((boolPrefs + " accent navOrder controls").split(" ")));
            for (String def : intPrefs.split(" ")) keys.add(def.split(":")[0]);
            if (save) {
              org.json.JSONObject settings = new org.json.JSONObject();
              settings.put("format", "FluxPhone1");
              Map<String, ?> values = prefs.getAll();
              for (String k : keys) if (values.containsKey(k)) settings.put(k, values.get(k));
              try (java.io.OutputStream out = getContentResolver().openOutputStream(uri, "wt")) {
                out.write(settings.toString(2).getBytes("UTF-8"));
              }
              runOnUiThread(() -> toast("Settings exported"));
              return;
            }
            java.io.ByteArrayOutputStream bytes = new java.io.ByteArrayOutputStream();
            try (java.io.InputStream input = getContentResolver().openInputStream(uri)) {
              byte[] b = new byte[2048];
              int n;
              while ((n = input.read(b)) != -1) {
                if (bytes.size() + n > 32768) throw new java.io.IOException();
                bytes.write(b, 0, n);
              }
            }
            org.json.JSONObject obj = new org.json.JSONObject(bytes.toString("UTF-8"));
            if (!"FluxPhone1".equals(obj.getString("format"))) throw new IllegalArgumentException();
            SharedPreferences.Editor ed = prefs.edit();
            for (String k : keys) ed.remove(k);
            for (String k : boolPrefs.split(" "))
              if (obj.has(k)) ed.putBoolean(k, obj.getBoolean(k));
            for (String def : intPrefs.split(" ")) {
              String[] split = def.split(":");
              String k = split[0];
              if (!obj.has(k)) continue;
              int v = obj.getInt(k);
              if (v < Integer.parseInt(split[1]) || v > Integer.parseInt(split[2]))
                throw new IllegalArgumentException();
              ed.putInt(k, v);
            }
            if (obj.has("accent")) ed.putInt("accent", obj.getInt("accent") | 0xff000000);
            if (obj.has("navOrder"))
              ed.putString("navOrder", Layouts.nav(obj.getString("navOrder")));
            if (obj.has("controls"))
              ed.putString("controls", Controls.valid(obj.getString("controls")));
            runOnUiThread(
                () -> {
                  if (!isFinishing() && !isDestroyed())
                    new AlertDialog.Builder(this)
                        .setTitle("Replace current preferences?")
                        .setMessage(
                            "This will restore your layout, colors, gestures and call controls."
                                + " Personal data stays on this device.")
                        .setPositiveButton(
                            "Restore",
                            (d, i) -> {
                              ed.apply();
                              recreate();
                            })
                        .setNegativeButton("Cancel", null)
                        .show();
                });
          } catch (Exception e) {
            runOnUiThread(
                () ->
                    toast(
                        save ? "Could not export settings" : "Cannot read this Flux Phone backup"));
          }
        });
  }

  void myCard() {
    String name = prefs.getString("me.name", "").trim();
    Sheet s = new Sheet(name.isEmpty() ? "My profile" : name, "");
    FrameLayout face = put(s.body, new FrameLayout(this), 104, 104);
    paintMe(face, 102, name, savedFace);
    gap(s.body, 18);
    int[] glyphs = {0, 0xe0b0, 0xe0be, 0xe88a, 0xe8f9, 0xe88e};
    boolean filled = false;
    for (int i = 1; i < keys.length; i++) {
      String value = prefs.getString("me." + keys[i], "").trim();
      if (value.isEmpty()) continue;
      filled = true;
      LinearLayout card = put(s.body, row(), -1, -2);
      pad(card, 16, 13);
      bg(card, SOFT, 21);
      put(card, icon(glyphs[i], 24, accent), 30, 40);
      gap(card, 14);
      LinearLayout text = put(card, col(), 0, -2);
      put(text, left(labels[i], 13, DIM), -1, 20);
      TextView val = put(text, left(value, 17, FG), -1, -2);
      val.setSingleLine(false);
      val.setTextIsSelectable(true);
      gap(s.body, 6);
    }
    if (!filled) put(s.body, txt("No profile details saved", 15, DIM), -1, 50);
    s.show();
  }

  java.io.File exportFile;

  void recordings() {
    Sheet s = new Sheet("Call recordings", "", true);
    boolean allowed = ok(Recorder.CAPTURE);
    TextView message =
        put(
            s.body,
            left(
                allowed
                    ? "Call audio permission granted. Device support still depends on your ROM."
                    : "Call audio permission unavailable. A privileged installation is required to"
                        + " record both sides.",
                16,
                FG),
            -1,
            -2);
    message.setSingleLine(false);
    pad(message, 16, 18);
    bg(message, CARD, 22);
    TextView help =
        put(
            s.body,
            left(
                "During a connected call, open More and tap Record call. Get consent first. Leaving"
                    + " the call screen stops recording.",
                14,
                DIM),
            -1,
            -2);
    help.setSingleLine(false);
    pad(help, 8, 16);
    java.io.File[] files = Recorder.library(this).listFiles((dir, name) -> name.endsWith(".m4a"));
    if (files == null || files.length == 0) put(s.body, txt("No recordings yet", 16, DIM), -1, 72);
    else {
      Arrays.sort(files, Collections.reverseOrder());
      for (java.io.File file : files) {
        s.item(0xe037, file.getName().replace(".m4a", ""), () -> playRecording(file, s));
      }
    }
    s.show();
  }

  void playRecording(java.io.File file, Sheet parent) {
    if (Line.main() != null) {
      toast("Finish the call before playback");
      return;
    }
    Sheet s = audioPlayback = new Sheet("Recording", file.getName());
    android.media.MediaPlayer player = new android.media.MediaPlayer();
    TextView play = put(s.body, txt("Play", 17, BG), -1, 54);
    bg(play, accent, 28);
    boolean[] ready = {false};
    click(
        play,
        () -> {
          if (Line.main() != null) {
            s.dismiss();
            return;
          }
          try {
            if (ready[0] && player.isPlaying()) {
              player.pause();
              play.setText("Play");
            } else {
              if (!ready[0]) {
                player.setDataSource(file.getAbsolutePath());
                player.prepare();
                ready[0] = true;
              }
              player.start();
              play.setText("Pause");
            }
          } catch (Exception failure) {
            toast("Cannot play this file");
            s.dismiss();
          }
        });
    player.setOnCompletionListener(
        p -> {
          p.seekTo(0);
          play.setText("Play");
        });
    s.setOnDismissListener(
        d -> {
          player.release();
          if (audioPlayback == s) audioPlayback = null;
        });
    gap(s.body, 10);
    s.item(
        0xe2c4,
        "Export audio",
        () -> {
          exportFile = file;
          startActivityForResult(
              new Intent(Intent.ACTION_CREATE_DOCUMENT)
                  .setType("audio/mp4")
                  .addCategory(Intent.CATEGORY_OPENABLE)
                  .putExtra(Intent.EXTRA_TITLE, file.getName()),
              203);
        });
    s.item(
        0xe872,
        "Delete recording",
        () ->
            new AlertDialog.Builder(this)
                .setTitle("Delete this recording?")
                .setNegativeButton("Cancel", null)
                .setPositiveButton(
                    "Delete",
                    (d, i) -> {
                      if (!file.delete()) toast("Could not delete file");
                      parent.dismiss();
                      recordings();
                    })
                .show());
    s.show();
  }

  void exportAudio(java.io.File file, Uri uri) {
    pool.execute(
        () -> {
          try (java.io.InputStream in = new java.io.FileInputStream(file);
              java.io.OutputStream out = getContentResolver().openOutputStream(uri, "wt")) {
            byte[] bytes = new byte[32768];
            int n;
            while ((n = in.read(bytes)) != -1) out.write(bytes, 0, n);
            out.flush();
          } catch (Exception e) {
            runOnUiThread(() -> toast("Export failed"));
            return;
          }
          runOnUiThread(() -> toast("Recording exported"));
        });
  }
}
