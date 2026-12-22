package app.flux.phone;

import static android.view.ViewGroup.LayoutParams.*;

import android.app.*;
import android.content.*;
import android.graphics.*;
import android.graphics.drawable.*;
import android.net.*;
import android.os.*;
import android.provider.*;
import android.telecom.*;
import android.text.*;
import android.view.*;
import android.widget.*;
import java.io.*;
import java.util.concurrent.*;

class Base extends Activity {
  int BG = 0xff191a1b,
      CARD = 0xff2c2e30,
      DIM = 0xffc0c5ca,
      FG = 0xfff6f7fa,
      BAR = 0xff242627,
      SOFT = 0xff3a3d40,
      RED = 0xffff716b,
      GREEN = 0xff9bf5bb;

  static int tone(int from, int to, float f) {
    return Color.rgb(
        Math.round(Color.red(from) * (1 - f) + Color.red(to) * f),
        Math.round(Color.green(from) * (1 - f) + Color.green(to) * f),
        Math.round(Color.blue(from) * (1 - f) + Color.blue(to) * f));
  }

  Typeface[] weights = new Typeface[9];

  void weight(TextView label, boolean heavy) {
    android.animation.ValueAnimator a =
        android.animation.ValueAnimator.ofInt(heavy ? 0 : 8, heavy ? 8 : 0);
    a.setInterpolator(Motion.fast);
    a.setDuration(ms(155));
    a.addUpdateListener(
        v -> {
          int i = (int) v.getAnimatedValue();
          if (weights[i] == null) weights[i] = Typeface.create(regular, 500 + i * 30, false);
          label.setTypeface(weights[i]);
        });
    a.start();
  }

  int navFill, navInk, onAccent;
  int accent = 0xffc1c9d1;
  Typeface bold, regular, icons;
  SharedPreferences prefs;
  static final ExecutorService pool = Executors.newFixedThreadPool(3);
  static final android.util.LruCache<String, Bitmap> cache =
      new android.util.LruCache<String, Bitmap>(32768) {
        protected int sizeOf(String key, Bitmap b) {
          return Math.max(1, b.getAllocationByteCount() / 1024);
        }
      };
  LinearLayout root;

  protected void onCreate(Bundle b) {
    super.onCreate(b);
    getWindow().setDecorFitsSystemWindows(false);
    getWindow().setStatusBarColor(0);
    getWindow().setStatusBarContrastEnforced(false);
    getWindow().setNavigationBarColor(0);
    getWindow().setNavigationBarContrastEnforced(false);
    getWindow().setNavigationBarDividerColor(0);
    prefs = getSharedPreferences("phone", 0);
    if (prefs.getBoolean("dynamic", true)) accent = getColor(android.R.color.system_accent1_200);
    else accent = prefs.getInt("accent", accent);
    if (prefs.getBoolean("black", false)) {
      BG = 0xff000000;
      CARD = 0xff17181a;
      BAR = 0xff101113;
      SOFT = 0xff27292d;
    }
    if (!prefs.getBoolean("black", false)) {
      BG = tone(BG, accent, .034f);
      CARD = tone(CARD, accent, .058f);
      BAR = tone(BAR, accent, .052f);
      SOFT = tone(SOFT, accent, .083f);
    }
    DIM = 0xffc1c7ce;
    FG = 0xfff2f3f6;
    navFill = tone(0xff24272a, accent, .14f);
    navInk = accent;
    onAccent = 0xff20242b;
    if (prefs.getBoolean("dynamic", true)) {
      navFill =
          getColor(
              Build.VERSION.SDK_INT >= 34
                  ? android.R.color.system_secondary_container_dark
                  : android.R.color.system_accent2_700);
      navInk =
          getColor(
              Build.VERSION.SDK_INT >= 34
                  ? android.R.color.system_on_secondary_container_dark
                  : android.R.color.system_accent2_100);
      onAccent = getColor(android.R.color.system_accent1_800);
      if (!prefs.getBoolean("black", false)) {
        BG = getColor(android.R.color.system_neutral1_900);
        CARD = getColor(android.R.color.system_neutral2_800);
        int mid =
            Color.rgb(
                (Color.red(BG) + Color.red(CARD)) / 2,
                (Color.green(BG) + Color.green(CARD)) / 2,
                (Color.blue(BG) + Color.blue(CARD)) / 2);
        BAR = tone(mid, getColor(android.R.color.system_accent2_700), .1f);
        SOFT = tone(CARD, FG, .085f);
      }
    }
    int theme = prefs.getInt("theme", 0);
    boolean light =
        theme == 1 || theme == 2 && (getResources().getConfiguration().uiMode & 48) == 16;
    if (light) {
      BG = tone(0xfffafaff, accent, .08f);
      CARD = tone(0xffeceef4, accent, .12f);
      BAR = tone(0xfff2f3f8, accent, .12f);
      SOFT = tone(0xffdfe2ea, accent, .16f);
      FG = 0xff191c21;
      DIM = 0xff474c55;
      navFill = tone(0xffe0e4ef, accent, .4f);
      accent = tone(0xff101826, accent, .32f);
      navInk = accent;
      onAccent = 0xffffffff;
      GREEN = 0xff126b41;
      RED = 0xffb42332;
      getWindow().getDecorView().post(() -> bars(getWindow(), 24, 24));
    }
    Typeface f = Typeface.createFromAsset(getAssets(), "body.ttf");
    bold = Typeface.create(f, prefs.getInt("weight", 720), false);
    regular = Typeface.create(f, Math.max(400, prefs.getInt("weight", 720) - 220), false);
    icons = Typeface.createFromAsset(getAssets(), "icons.otf");
    root =
        new LinearLayout(this) {
          final Paint fill = new Paint();

          @Override
          protected void onDraw(Canvas canvas) {
            super.onDraw(canvas);
            fill.setColor(topSurface());
            canvas.drawRect(0, 0, getWidth(), getPaddingTop(), fill);
            if (getPaddingBottom() > 0 && getChildCount() > 0) {
              fill.setColor(bottomSurface());
              canvas.drawRect(0, getHeight() - getPaddingBottom(), getWidth(), getHeight(), fill);
            }
          }
        };
    root.setOrientation(1);
    root.setGravity(1);
    root.setWillNotDraw(false);
    root.setBackgroundColor(BG);
    setContentView(root);
    root.setOnApplyWindowInsetsListener(
        (v, i) -> {
          Insets a =
              i.getInsets(
                  WindowInsets.Type.systemBars()
                      | WindowInsets.Type.displayCutout()
                      | WindowInsets.Type.ime());
          applyBars(a);
          return WindowInsets.CONSUMED;
        });
  }

  void applyBars(Insets a) {
    root.setPadding(a.left, a.top, a.right, insetBottom(a.bottom));
  }

  int insetBottom(int height) {
    return height;
  }

  int topSurface() {
    return BG;
  }

  int bottomSurface() {
    return BAR;
  }

  int d(float n) {
    return Math.round(n * getResources().getDisplayMetrics().density);
  }

  int px(int n) {
    return n < 0 ? n : d(n);
  }

  LinearLayout col() {
    LinearLayout l = new LinearLayout(this);
    l.setOrientation(1);
    l.setGravity(1);
    return l;
  }

  LinearLayout row() {
    LinearLayout l = new LinearLayout(this);
    l.setGravity(17);
    return l;
  }

  <T extends View> T put(LinearLayout p, T v, int w, int h) {
    p.addView(v, new LinearLayout.LayoutParams(px(w), px(h), w == 0 || h == 0 ? 1 : 0));
    return v;
  }

  void gap(LinearLayout l, int h) {
    put(l, new Space(this), l.getOrientation() == 1 ? 1 : h, l.getOrientation() == 1 ? h : 1);
  }

  void pad(View v, int x, int y) {
    v.setPadding(d(x), d(y), d(x), d(y));
  }

  int ms(int normal) {
    return Math.max(1, normal * prefs.getInt("motion", 100) / 100);
  }

  float corner(float r) {
    return r >= 40 ? r : r * prefs.getInt("round", 100) / 100f;
  }

  void digitPulse(TextView v) {
    v.animate().cancel();
    v.setTranslationY(d(3));
    v.setScaleX(.985f);
    v.setScaleY(.94f);
    v.animate()
        .scaleX(1)
        .scaleY(1)
        .translationY(0)
        .setInterpolator(Motion.spring)
        .setDuration(ms(300))
        .start();
  }

  void bounce(View v) {
    v.animate().cancel();
    v.setScaleX(1.13f);
    v.setScaleY(.9f);
    v.animate().scaleX(1).scaleY(1).setInterpolator(Motion.spring).setDuration(ms(310)).start();
  }

  GradientDrawable shape(int c, float r) {
    GradientDrawable g = new GradientDrawable();
    g.setColor(c);
    g.setCornerRadius(d(corner(r)));
    return g;
  }

  void bg(View v, int c, int r) {
    v.setBackground(shape(c, r));
  }

  static final android.view.animation.Interpolator ease =
      new android.view.animation.PathInterpolator(.2f, 0, 0, 1);

  void enter(View v, int rise, int delay) {
    v.animate().cancel();
    v.setAlpha(.13f);
    v.setTranslationY(d(rise));
    v.animate()
        .alpha(1)
        .translationY(0)
        .setInterpolator(ease)
        .setStartDelay(delay)
        .setDuration(ms(230))
        .start();
  }

  void spring(View v) {
    android.animation.StateListAnimator states = new android.animation.StateListAnimator();
    for (boolean down : new boolean[] {true, false}) {
      float scale = down ? .967f : 1;
      android.animation.ObjectAnimator a =
          android.animation.ObjectAnimator.ofPropertyValuesHolder(
              v,
              android.animation.PropertyValuesHolder.ofFloat(View.SCALE_X, scale),
              android.animation.PropertyValuesHolder.ofFloat(View.SCALE_Y, scale));
      a.setInterpolator(down ? Motion.fast : Motion.spring);
      a.setDuration(ms(down ? 60 : 170));
      states.addState(down ? new int[] {android.R.attr.state_pressed} : new int[0], a);
    }
    v.setStateListAnimator(states);
  }

  void reveal(View container) {
    container.setScaleX(.4f);
    container
        .animate()
        .scaleX(1f)
        .setInterpolator(ease)
        .setDuration(ms(prefs.getBoolean("slowPill", false) ? 243 : 180))
        .start();
  }

  void click(View v, Runnable a) {
    spring(v);
    v.setOnClickListener(x -> a.run());
    if (v.getForeground() == null)
      v.setForeground(
          new RippleDrawable(
              android.content.res.ColorStateList.valueOf(0x447f858c), null, shape(-1, 18)));
  }

  TextView txt(String s, int z, int c) {
    TextView t = new TextView(this);
    t.setText(s);
    t.setTypeface(bold);
    t.setTextColor(c);
    t.setTextSize(z);
    t.setGravity(17);
    t.setSingleLine();
    t.setEllipsize(TextUtils.TruncateAt.END);
    t.setIncludeFontPadding(false);
    return t;
  }

  TextView left(String s, int z, int c) {
    TextView t = txt(s, z, c);
    t.setGravity(19);
    return t;
  }

  TextView icon(int code, int size, int c) {
    TextView t = txt("" + (char) code, size, c);
    t.setTypeface(icons);
    return t;
  }

  TextView btn(int code, String desc, int c, Runnable a) {
    TextView t = icon(code, 24, c);
    t.setContentDescription(desc);
    click(t, a);
    return t;
  }

  ImageView logo() {
    ImageView i = new ImageView(this);
    i.setImageResource(R.drawable.mono);
    i.setColorFilter(BG);
    bg(i, accent, 100);
    i.setScaleType(ImageView.ScaleType.CENTER_CROP);
    i.setImageMatrix(new Matrix());
    i.setScaleType(ImageView.ScaleType.MATRIX);
    i.addOnLayoutChangeListener(
        (v, l, t, r, b, x, y, z, w) -> {
          float s = i.getWidth() * 1.49f / i.getDrawable().getIntrinsicWidth();
          Matrix m = new Matrix();
          m.setScale(s, s);
          m.postTranslate(-i.getWidth() * .245f, -i.getHeight() * .245f);
          i.setImageMatrix(m);
        });
    return i;
  }

  void bars(Window window, int style, int mask) {
    WindowInsetsController controller = window.getInsetsController();
    if (controller != null) controller.setSystemBarsAppearance(style, mask);
  }

  void toast(String m) {
    Toast.makeText(this, m, Toast.LENGTH_SHORT).show();
  }

  void open(Intent i) {
    try {
      startActivity(i);
    } catch (Exception e) {
      toast("No compatible app available");
    }
  }

  boolean ok(String s) {
    return checkSelfPermission(s) == 0;
  }

  void sms(String num) {
    open(new Intent(Intent.ACTION_SENDTO, Uri.fromParts("smsto", num, null)));
  }

  void dial(String n) {
    if (TextUtils.isEmpty(n)) {
      toast("No number available");
      return;
    }
    Uri u = Uri.fromParts("tel", n, null);
    if (!ok(android.Manifest.permission.CALL_PHONE)) {
      requestPermissions(new String[] {android.Manifest.permission.CALL_PHONE}, 40);
      return;
    }
    try {
      getSystemService(TelecomManager.class).placeCall(u, new Bundle());
    } catch (Exception e) {
      toast("Cannot place call. Check SIM and phone permissions.");
    }
  }

  static Bitmap squarePhoto(ImageDecoder.Source src, int limit) throws IOException {
    return ImageDecoder.decodeBitmap(
        src,
        (dec, info, source) -> {
          int w = info.getSize().getWidth(), h = info.getSize().getHeight();
          float scale =
              Math.min(1f, Math.min(limit / (float) Math.min(w, h), 4096f / Math.max(w, h)));
          int sw = Math.max(1, Math.round(w * scale)),
              sh = Math.max(1, Math.round(h * scale)),
              side = Math.min(sw, sh);
          int x = (sw - side) / 2, y = (sh - side) / 2;
          dec.setTargetSize(sw, sh);
          dec.setCrop(new Rect(x, y, x + side, y + side));
        });
  }

  private final java.util.Map<String, java.util.List<java.lang.ref.WeakReference<Monogram>>>
      pendingPhotos = new java.util.HashMap<>();

  Monogram avatar(String name, String uri, int size) {
    return avatar(name, uri, size, prefs.getInt("shape", 0));
  }

  Monogram avatar(String name, String uri, int size, int style) {
    Monogram v = new Monogram(this, name, size, style);
    if (uri == null || !"content".equals(Uri.parse(uri).getScheme())) return v;
    int limit = Artwork.avatarPixels(d(size));
    String key = "face" + limit + ":" + uri;
    Bitmap hit = cache.get(key);
    if (hit != null) {
      v.show(hit);
      return v;
    }
    java.util.List<java.lang.ref.WeakReference<Monogram>> waiting =
        pendingPhotos.computeIfAbsent(key, k -> new java.util.ArrayList<>());
    waiting.add(new java.lang.ref.WeakReference<>(v));
    if (waiting.size() == 1)
      pool.execute(
          () -> {
            Bitmap image = null;
            try {
              image =
                  squarePhoto(
                      ImageDecoder.createSource(getContentResolver(), Uri.parse(uri)), limit);
              cache.put(key, image);
            } catch (Exception ignored) {
            }
            Bitmap ready = image;
            runOnUiThread(
                () -> {
                  pendingPhotos.remove(key);
                  if (ready == null || isDestroyed()) return;
                  for (java.lang.ref.WeakReference<Monogram> ref : waiting) {
                    Monogram picture = ref.get();
                    if (picture != null) picture.show(ready);
                  }
                });
          });
    return v;
  }

  void sheetWindow(Window w) {
    w.setBackgroundDrawableResource(android.R.color.transparent);
    w.setDecorFitsSystemWindows(false);
    w.setStatusBarColor(0);
    w.setStatusBarContrastEnforced(false);
    w.setNavigationBarColor(0);
    w.clearFlags(WindowManager.LayoutParams.FLAG_DIM_BEHIND);
    w.setNavigationBarContrastEnforced(false);
    w.setNavigationBarDividerColor(0);
    w.setGravity(Gravity.BOTTOM);
    w.setWindowAnimations(0);
  }

  void sheetSurface(View body) {
    GradientDrawable bg = shape(BAR, 0);
    float r = d(corner(30));
    bg.setCornerRadii(new float[] {r, r, r, r, 0, 0, 0, 0});
    body.setBackground(bg);
  }

  LinearLayout pill(String title, int ico, int color, Runnable action) {
    LinearLayout p = row();
    bg(p, color, 40);
    int ink = color == accent || color == RED || color == GREEN ? BG : FG;
    if (ico > 0) {
      put(p, icon(ico, 22, ink), 26, -1);
      gap(p, 8);
    }
    put(p, txt(title, 16, ink), -2, -1);
    click(p, action);
    return p;
  }

  void buzz(View v) {
    buzz(v, "gestureBuzz");
  }

  void buzz(View v, String key) {
    int level = prefs.getInt(key, prefs.getInt("buzz", 1));
    if (level != 0)
      v.performHapticFeedback(
          level == 1 ? HapticFeedbackConstants.CLOCK_TICK : HapticFeedbackConstants.CONTEXT_CLICK);
  }

  volatile String region;

  String phoneKey(String n) {
    if (n == null || n.isEmpty()) return "";
    if (region == null) {
      String iso = "IQ";
      try {
        String country =
            getSystemService(android.telephony.TelephonyManager.class).getNetworkCountryIso();
        if (country != null && !country.isEmpty()) iso = country.toUpperCase(java.util.Locale.ROOT);
      } catch (Exception ignored) {
      }
      region = iso;
    }
    String formatted = android.telephony.PhoneNumberUtils.formatNumberToE164(n, region);
    return formatted == null ? android.telephony.PhoneNumberUtils.normalizeNumber(n) : formatted;
  }

  void callButton(LinearLayout parent, View button, int color, boolean main) {
    int style = prefs.getInt("callShape", 0);
    FrameLayout frame = put(parent, new FrameLayout(this), main ? 0 : -1, main ? 60 : 66);
    if (style == 2 && main) {
      View old = button;
      button = btn(0xe0b0, "Call", BG, old::performClick);
    }
    bg(button, color, style == 0 ? 30 : style == 1 ? 15 : 20);
    frame.addView(
        button,
        new FrameLayout.LayoutParams(
            style == 2
                ? d(main ? 60 : 66)
                : main
                    ? -1
                    : d(
                        Math.min(
                            210,
                            getResources().getConfiguration().screenWidthDp
                                - ((parent.getParent() instanceof LinearLayout
                                        && ((LinearLayout) parent.getParent()).getChildCount() > 1)
                                    ? 144
                                    : 52))),
            d(main ? (style == 2 ? 60 : 56) : 66),
            17));
  }

  void showPad(LinearLayout bottom, java.util.function.Consumer<String> press) {
    int h = Travel.keyHeight(getResources().getConfiguration().screenHeightDp);
    String[] letters = {"", "ABC", "DEF", "GHI", "JKL", "MNO", "PQRS", "TUV", "WXYZ", "", "", ""};
    for (int i = 0; i < 12; i += 3) {
      LinearLayout row = put(bottom, row(), -1, h);
      for (int j = i; j < i + 3; j++) {
        final char key = "123456789*0#".charAt(j);
        LinearLayout cell = put(row, row(), 0, -1);
        float inner = d(corner(10)), outer = d(corner(24));
        float a = j == 0 ? outer : inner,
            b = j == 2 ? outer : inner,
            f = j == 9 ? outer : inner,
            g = j == 11 ? outer : inner;
        android.graphics.drawable.GradientDrawable normal = shape(SOFT, 0);
        normal.setCornerRadii(new float[] {a, a, b, b, g, g, f, f});
        android.graphics.drawable.GradientDrawable down = shape(tone(SOFT, accent, .32f), 0);
        down.setCornerRadii(new float[] {a, a, b, b, g, g, f, f});
        android.graphics.drawable.StateListDrawable states =
            new android.graphics.drawable.StateListDrawable();
        states.addState(new int[] {android.R.attr.state_pressed}, down);
        states.addState(new int[0], normal);
        cell.setBackground(states);
        TextView numeral = put(cell, txt(String.valueOf(key), 26, FG), -2, -1);
        cell.setOnTouchListener(
            (v, e) -> {
              if (e.getActionMasked() == 0) {
                numeral.animate().cancel();
                numeral.animate().scaleX(.83f).scaleY(.83f).setDuration(ms(70)).start();
              }
              if (e.getActionMasked() == 3)
                numeral.animate().scaleX(1).scaleY(1).setDuration(ms(155)).start();
              if (e.getActionMasked() == 1) {
                numeral.animate().cancel();
                numeral
                    .animate()
                    .scaleX(1.08f)
                    .scaleY(1.08f)
                    .setDuration(ms(85))
                    .setInterpolator(ease)
                    .withEndAction(
                        () ->
                            numeral
                                .animate()
                                .scaleX(1)
                                .scaleY(1)
                                .setInterpolator(Motion.spring)
                                .setDuration(ms(210))
                                .start())
                    .start();
              }
              return false;
            });
        if (this instanceof Main && j == 10) letters[j] = "+";
        if (!letters[j].isEmpty()) {
          gap(cell, 6);
          put(
              cell,
              txt(
                  letters[j]
                      + (this instanceof Main && j >= 1 && j <= 8
                          ? " " + Digits.arabic[j + 1]
                          : ""),
                  10,
                  DIM),
              -2,
              -1);
        }
        cell.setContentDescription(String.valueOf(key));

        cell.setOnClickListener(
            v -> {
              buzz(v, "keyBuzz");
              press.accept(String.valueOf(key));
            });
        if (this instanceof Main && j >= 1 && j <= 8)
          cell.setOnLongClickListener(
              v -> {
                ((Main) this).speed(String.valueOf(key));
                return true;
              });
        if (this instanceof Main && j == 10)
          cell.setOnLongClickListener(
              v -> {
                press.accept("+");
                return true;
              });
        if (j < i + 2) gap(row, 5);
      }
      gap(bottom, 5);
    }
  }

  int ringMode() {
    int mode = prefs.getInt("ringMode", prefs.getBoolean("slide", true) ? 1 : 0);
    return mode >= 0 && mode < 4 ? mode : 1;
  }

  void ringActions(LinearLayout parent, int mode, Runnable decline, Runnable answer) {
    LinearLayout box = put(parent, col(), -1, -2);
    bg(box, BAR, 32);
    pad(box, 12, 12);
    box.setLayoutDirection(View.LAYOUT_DIRECTION_LTR);
    boolean dual = mode == 2, vertical = mode == 3;
    boolean accessible =
        getSystemService(android.view.accessibility.AccessibilityManager.class)
            .isTouchExplorationEnabled();
    if (mode == 0 || accessible) {
      LinearLayout buttons = put(box, row(), -1, 68);
      LinearLayout reject = put(buttons, pill("Decline", 0xe0b1, RED, decline), 0, 64);
      bg(reject, RED, 22);
      gap(buttons, 10);
      put(buttons, pill("Answer", 0xe0b0, GREEN, answer), 0, 64);
      return;
    }
    if (dual || vertical) put(box, txt(Ring.hints[mode], 14, FG), -1, 32);
    LinearLayout line = put(box, row(), -1, vertical ? 138 : 74);
    if (!dual) {
      TextView no = put(line, btn(0xe0b1, "Decline", RED, decline), 64, 64);
      no.setTextSize(30);
      bg(no, tone(BAR, RED, .18f), 22);
      gap(line, vertical ? 28 : 10);
    }
    FrameLayout track = put(line, new FrameLayout(this), vertical ? 76 : 0, -1);
    bg(track, dual ? SOFT : tone(BAR, GREEN, .12f), 40);
    if (vertical) put(line, new Space(this), 92, 1);
    TextView hint =
        dual
            ? icon(0xe0b1, 28, RED)
            : vertical ? icon(0xe5d8, 29, GREEN) : txt("Slide to answer  ›", 15, GREEN);
    if (mode == 1) {
      hint.setPadding(d(66), 0, d(8), 0);
      hint.setAutoSizeTextTypeUniformWithConfiguration(11, 15, 1, 2);
    }
    track.addView(
        hint,
        new FrameLayout.LayoutParams(
            dual ? d(70) : -1, vertical ? d(62) : -1, dual ? Gravity.LEFT : Gravity.TOP));
    if (dual) {
      track.addView(
          icon(0xe0b0, 28, GREEN), new FrameLayout.LayoutParams(d(70), -1, Gravity.RIGHT));
    }
    TextView thumb = icon(dual ? 0xe61d : 0xe0b0, 30, BG);
    bg(thumb, dual ? accent : GREEN, 32);
    FrameLayout.LayoutParams lp =
        new FrameLayout.LayoutParams(
            d(62),
            d(62),
            dual
                ? 17
                : vertical
                    ? Gravity.BOTTOM | Gravity.CENTER_HORIZONTAL
                    : Gravity.LEFT | Gravity.CENTER_VERTICAL);
    if (vertical) lp.bottomMargin = d(6);
    else if (!dual) lp.leftMargin = d(6);
    track.addView(thumb, lp);
    track.setContentDescription(Ring.hints[mode]);
    track.setOnTouchListener(
        new View.OnTouchListener() {
          float x, y, limit;
          boolean moving, armed;

          public boolean onTouch(View v, MotionEvent e) {
            int a = e.getActionMasked();
            if (a == 0) {
              x = e.getX();
              y = e.getY();
              if (Math.abs(x - thumb.getX() - thumb.getWidth() / 2f) > d(38)
                  || Math.abs(y - thumb.getY() - thumb.getHeight() / 2f) > d(38)) return false;
              limit = vertical ? v.getHeight() - d(74) : (v.getWidth() - d(74)) / (dual ? 2f : 1f);
              if (limit <= 0) return false;
              thumb.animate().cancel();
              hint.animate().cancel();
              x -= thumb.getTranslationX();
              y -= thumb.getTranslationY();
              moving = true;
              armed = false;
              v.getParent().requestDisallowInterceptTouchEvent(true);
              return true;
            }
            if (!moving) return false;
            float dx = e.getX() - x, dy = e.getY() - y, travel = vertical ? -dy : dx;
            int result = Ring.result(mode, travel, vertical ? dx : dy, limit);
            if (a == MotionEvent.ACTION_MOVE) {
              float shift = Math.min(limit, Math.max(dual ? -limit : 0, travel));
              if (vertical) thumb.setTranslationY(-shift);
              else thumb.setTranslationX(shift);
              if (!dual) hint.setAlpha(1 - Math.abs(shift / limit));
              if ((result != 0) != armed) {
                armed = result != 0;
                if (armed) buzz(thumb);
              }
              if (dual) {
                int fill = result == 0 ? accent : result > 0 ? GREEN : RED;
                if (!Integer.valueOf(fill).equals(thumb.getTag())) {
                  thumb.setTag(fill);
                  bg(thumb, fill, armed ? 22 : 32);
                }
              }
              return true;
            }
            if (a == MotionEvent.ACTION_UP
                || a == MotionEvent.ACTION_CANCEL
                || a == MotionEvent.ACTION_POINTER_DOWN) {
              moving = false;
              v.getParent().requestDisallowInterceptTouchEvent(false);
              if (dual) {
                thumb.setTag(accent);
                bg(thumb, accent, 32);
              }
              thumb
                  .animate()
                  .translationX(0)
                  .translationY(0)
                  .setDuration(ms(230))
                  .setInterpolator(ease)
                  .start();
              hint.animate().alpha(1).setDuration(ms(190)).setInterpolator(ease).start();
              if (a == MotionEvent.ACTION_UP && result != 0) (result > 0 ? answer : decline).run();
            }
            return true;
          }
        });
  }

  String reply(int index) {
    return prefs.getString(
        "reply" + index,
        new String[] {"I’ll call you back soon.", "I’m in a meeting.", "Can you text me?"}[index]);
  }

  AlertDialog privateNote;

  void note(String number) {
    if (number.isEmpty()) return;
    if (getSystemService(KeyguardManager.class).isKeyguardLocked()) {
      toast("Unlock to view notes");
      return;
    }
    String key = "note." + phoneKey(number);
    EditText edit = new EditText(this);
    edit.setMinLines(3);
    edit.setMaxLines(8);
    edit.setHint("Private note for this number");
    edit.setText(prefs.getString(key, ""));
    AlertDialog dialogNote =
        privateNote =
            new AlertDialog.Builder(this)
                .setTitle("Call notes")
                .setView(edit)
                .setPositiveButton(
                    "Save",
                    (dialog, i) -> {
                      String value = edit.getText().toString().trim();
                      if (value.isEmpty()) prefs.edit().remove(key).apply();
                      else prefs.edit().putString(key, value).apply();
                    })
                .setNegativeButton("Cancel", null)
                .create();
    dialogNote.getWindow().addFlags(WindowManager.LayoutParams.FLAG_SECURE);
    dialogNote.show();
  }

  Bitmap readCover(String uri, boolean blur) throws IOException {
    int limit =
        blur
            ? 1200
            : Math.min(3200, Math.max(2048, getResources().getDisplayMetrics().heightPixels));
    return ImageDecoder.decodeBitmap(
        ImageDecoder.createSource(getContentResolver(), Uri.parse(uri)),
        (decoder, meta, src) -> {
          decoder.setAllocator(ImageDecoder.ALLOCATOR_SOFTWARE);
          decoder.setTargetColorSpace(ColorSpace.get(ColorSpace.Named.SRGB));
          int w = meta.getSize().getWidth(), h = meta.getSize().getHeight();
          double k = Artwork.ratio(w, h, limit);
          decoder.setTargetSize(
              Math.max(1, (int) Math.round(w * k)), Math.max(1, (int) Math.round(h * k)));
        });
  }

  void setCover(ImageView art, Bitmap photo, boolean blur) {
    boolean crop = blur || prefs.getBoolean("cropCover", false);
    art.setScaleType(crop ? ImageView.ScaleType.CENTER_CROP : ImageView.ScaleType.FIT_CENTER);
    if (!crop) {
      int color = photo.getPixel(photo.getWidth() / 2, photo.getHeight() / 5);
      art.setBackgroundColor(tone(0xff101217, color, .32f));
    }
    art.setImageBitmap(photo);
    if (blur) {
      float radius = d(prefs.getInt("blurRadius", 26));
      art.setRenderEffect(RenderEffect.createBlurEffect(radius, radius, Shader.TileMode.CLAMP));
    }
    art.setAlpha(prefs.getInt("brightness", 100) / 100f);
  }
}
