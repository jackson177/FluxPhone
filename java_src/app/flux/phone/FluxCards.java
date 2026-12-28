package app.flux.phone;

import android.animation.ValueAnimator;
import android.app.Activity;
import android.content.ComponentName;
import android.content.ContentUris;
import android.content.Context;
import android.content.Intent;
import android.content.SharedPreferences;
import android.media.AudioAttributes;
import android.media.AudioFocusRequest;
import android.media.AudioManager;
import android.media.session.MediaController;
import android.media.session.MediaSessionManager;
import android.media.session.PlaybackState;
import android.os.SystemClock;
import android.view.KeyEvent;
import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import android.graphics.Canvas;
import android.graphics.Color;
import android.graphics.ImageDecoder;
import android.graphics.Matrix;
import android.graphics.Paint;
import android.graphics.Path;
import android.graphics.RectF;
import android.graphics.Typeface;
import android.graphics.drawable.GradientDrawable;
import android.net.Uri;
import android.os.Build;
import android.os.Handler;
import android.os.Looper;
import android.provider.ContactsContract;
import android.text.TextUtils;
import android.util.LruCache;
import android.util.TypedValue;
import android.view.Gravity;
import android.view.HapticFeedbackConstants;
import android.view.MotionEvent;
import android.view.VelocityTracker;
import android.view.View;
import android.view.ViewConfiguration;
import android.view.ViewGroup;
import android.view.animation.DecelerateInterpolator;
import android.view.animation.PathInterpolator;
import android.widget.FrameLayout;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.TextView;
import java.io.InputStream;
import java.util.List;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.Executors;

/**
 * Pure Android-SDK UI builder for Flux Phone's MD3E upgrade:
 *  1. Favorite people hero carousel (matching Flux Gallery exactly):
 *     - Hero card proportions match Flux Gallery (~0.84x active width, 250–290 dp)
 *     - Zero-jank vertical pill sneak-peek using GPU translationX + Canvas.clipPath
 *       (zero measure/layout/requestLayout calls during swipe or settle)
 *     - Smooth emphasized-decelerate settling (no bounce, no overshoot, no zoom)
 *     - No top-right options button: tap-and-hold anywhere on a card opens the contact menu
 *     - Each person's call button has a DIFFERENT expressive MD3E shape tinted from their photo
 *     - High-resolution cover photos (tries display_photo first, up to 1080 px)
 *  2. Connected MD3E segmented tabs for the stats strip (Calls | Missed | Talk time):
 *     - Opens full Statistics directly with zero layout flicker
 *  3. Flux Notes-style search bar helpers.
 */
public final class FluxCards {
  private static final ExecutorService IO = Executors.newFixedThreadPool(2);
  private static final Handler MAIN = new Handler(Looper.getMainLooper());
  private static final LruCache<String, Bitmap> PHOTO_CACHE =
      new LruCache<String, Bitmap>(24 * 1024) {
        @Override
        protected int sizeOf(String key, Bitmap value) {
          return value.getByteCount() / 1024;
        }
      };
  private static final LruCache<String, Integer> TINT_CACHE = new LruCache<>(64);
  private static final LruCache<String, String> NORM_CACHE = new LruCache<>(2048);
  private static final PathInterpolator SMOOTH_DECEL = new PathInterpolator(0.2f, 0f, 0f, 1f);
  private static int selectedStatsTab = 0;

  // Cached per-query metadata so Main.matches() does zero regex compilation per row
  private static String lastQueryRef = null;
  private static boolean lastQueryArabic = false;
  private static boolean lastQueryPhone = false;
  private static String lastQueryDigits = "";
  private static String[] lastQueryArabicTerms = new String[0];
  private static Runnable pendingSearch = null;

  // Call audio focus & Bluetooth music-pause guard
  private static AudioFocusRequest callFocusReq = null;
  private static int callFocusGen = 0;
  private static boolean callActive = false;
  private static boolean didMuteMusic = false;
  private static boolean pausedMusic = false;
  private static String pausedMediaPkg = null;
  private static Runnable pendingPause1 = null;
  private static Runnable pendingPause2 = null;
  private static Runnable pendingPause3 = null;
  private static Runnable pendingResume = null;

  private FluxCards() {}

  /**
   * Acquires exclusive transient voice-communication audio focus and pauses any active
   * music playback (via MediaSessionManager, media key, broadcast, and temporary
   * STREAM_MUSIC mute fallback if a rogue player keeps playing over a cellular call).
   * Never invoked for 3rd-party VoIP calls (WhatsApp / Telegram / Instagram).
   */
  public static synchronized void holdCallAudio(Context ctx, boolean forcePause) {
    if (ctx == null) return;
    final Context app = ctx.getApplicationContext();
    callActive = true;
    final int gen = ++callFocusGen;
    cancelPendingPauses();
    cancelPendingResume();

    try {
      AudioManager am = (AudioManager) app.getSystemService(Context.AUDIO_SERVICE);
      if (am == null) return;

      if (callFocusReq == null) {
        AudioAttributes attrs =
            new AudioAttributes.Builder()
                .setUsage(AudioAttributes.USAGE_VOICE_COMMUNICATION)
                .setContentType(AudioAttributes.CONTENT_TYPE_SPEECH)
                .build();
        callFocusReq =
            new AudioFocusRequest.Builder(AudioManager.AUDIOFOCUS_GAIN_TRANSIENT_EXCLUSIVE)
                .setAudioAttributes(attrs)
                .setWillPauseWhenDucked(true)
                .setAcceptsDelayedFocusGain(false)
                .setOnAudioFocusChangeListener(focusChange -> {})
                .build();
      }
      am.requestAudioFocus(callFocusReq);

      pauseActiveMediaSessions(app);
      if (forcePause || am.isMusicActive()) {
        sendMediaPause(app, am);
      }

      // Guard against car BT head units / media players resuming A2DP right after routing changes.
      pendingPause1 = () -> recheckMusicPause(app, gen, false, false);
      pendingPause2 = () -> recheckMusicPause(app, gen, true, true);
      pendingPause3 = () -> recheckMusicPause(app, gen, true, false);
      MAIN.postDelayed(pendingPause1, 250L);
      MAIN.postDelayed(pendingPause2, 700L);
      MAIN.postDelayed(pendingPause3, 1500L);
    } catch (Throwable ignored) {
    }
  }

  private static void pauseActiveMediaSessions(Context app, boolean sendMediaBtn) {
    try {
      MediaSessionManager msm =
          (MediaSessionManager) app.getSystemService(Context.MEDIA_SESSION_SERVICE);
      if (msm == null) return;
      ComponentName listener = new ComponentName(app, "app.flux.phone.AppAlerts");
      List<MediaController> controllers = msm.getActiveSessions(listener);
      if (controllers == null) return;
      for (int i = 0; i < controllers.size(); i++) {
        MediaController mc = controllers.get(i);
        if (mc == null) continue;
        PlaybackState ps = mc.getPlaybackState();
        if (ps == null
            || ps.getState() == PlaybackState.STATE_PLAYING
            || ps.getState() == PlaybackState.STATE_BUFFERING
            || ps.getState() == PlaybackState.STATE_CONNECTING) {
          if (ps != null && ps.getState() == PlaybackState.STATE_PLAYING) {
            pausedMusic = true;
            String pkg = mc.getPackageName();
            if (pkg != null && !pkg.isEmpty()) {
              pausedMediaPkg = pkg;
            }
          }
          try {
            mc.getTransportControls().pause();
          } catch (Throwable ignored) {
          }
          if (sendMediaBtn) {
            try {
              long now = SystemClock.uptimeMillis();
              mc.dispatchMediaButtonEvent(
                  new KeyEvent(now, now, KeyEvent.ACTION_DOWN, KeyEvent.KEYCODE_MEDIA_PAUSE, 0));
              mc.dispatchMediaButtonEvent(
                  new KeyEvent(now, now, KeyEvent.ACTION_UP, KeyEvent.KEYCODE_MEDIA_PAUSE, 0));
            } catch (Throwable ignored) {
            }
          }
        }
      }
    } catch (Throwable ignored) {
      // SecurityException if NotificationListenerService access isn't granted.
    }
  }

  private static void pauseActiveMediaSessions(Context app) {
    pauseActiveMediaSessions(app, false);
  }

  private static synchronized void recheckMusicPause(
      Context app, int gen, boolean allowMute, boolean sendToggleFallback) {
    if (!callActive || gen != callFocusGen) return;
    try {
      AudioManager am = (AudioManager) app.getSystemService(Context.AUDIO_SERVICE);
      if (am == null) return;
      pauseActiveMediaSessions(app, true);
      if (am.isMusicActive()) {
        if (callFocusReq != null) {
          am.requestAudioFocus(callFocusReq);
        }
        sendMediaPause(app, am);
        if (sendToggleFallback) {
          try {
            long now = SystemClock.uptimeMillis();
            am.dispatchMediaKeyEvent(
                new KeyEvent(now, now, KeyEvent.ACTION_DOWN, KeyEvent.KEYCODE_MEDIA_PLAY_PAUSE, 0));
            am.dispatchMediaKeyEvent(
                new KeyEvent(now, now, KeyEvent.ACTION_UP, KeyEvent.KEYCODE_MEDIA_PLAY_PAUSE, 0));
          } catch (Throwable ignored) {
          }
        }
        if (allowMute && !didMuteMusic) {
          if (Build.VERSION.SDK_INT >= 23 && !am.isStreamMute(AudioManager.STREAM_MUSIC)) {
            am.adjustStreamVolume(AudioManager.STREAM_MUSIC, AudioManager.ADJUST_MUTE, 0);
            didMuteMusic = true;
          }
        }
      }
    } catch (Throwable ignored) {
    }
  }

  private static void sendMediaPause(Context app, AudioManager am) {
    try {
      if (am.isMusicActive()) {
        pausedMusic = true;
      }
    } catch (Throwable ignored) {
    }
    try {
      long now = SystemClock.uptimeMillis();
      am.dispatchMediaKeyEvent(new KeyEvent(now, now, KeyEvent.ACTION_DOWN, KeyEvent.KEYCODE_MEDIA_PAUSE, 0));
      am.dispatchMediaKeyEvent(new KeyEvent(now, now, KeyEvent.ACTION_UP, KeyEvent.KEYCODE_MEDIA_PAUSE, 0));
    } catch (Throwable ignored) {
    }
    try {
      Intent pause = new Intent("com.android.music.musicservicecommand");
      pause.putExtra("command", "pause");
      app.sendBroadcast(pause);
    } catch (Throwable ignored) {
    }
  }

  private static void cancelPendingPauses() {
    if (pendingPause1 != null) {
      MAIN.removeCallbacks(pendingPause1);
      pendingPause1 = null;
    }
    if (pendingPause2 != null) {
      MAIN.removeCallbacks(pendingPause2);
      pendingPause2 = null;
    }
    if (pendingPause3 != null) {
      MAIN.removeCallbacks(pendingPause3);
      pendingPause3 = null;
    }
  }

  private static void cancelPendingResume() {
    if (pendingResume != null) {
      MAIN.removeCallbacks(pendingResume);
      pendingResume = null;
    }
  }

  private static synchronized void resumePausedMedia(Context app, String targetPkg) {
    pendingResume = null;
    if (callActive) return;
    try {
      AudioManager am = (AudioManager) app.getSystemService(Context.AUDIO_SERVICE);
      if (am == null || am.isMusicActive()) return;

      boolean resumedBySession = false;
      try {
        MediaSessionManager msm =
            (MediaSessionManager) app.getSystemService(Context.MEDIA_SESSION_SERVICE);
        if (msm != null) {
          ComponentName listener = new ComponentName(app, "app.flux.phone.AppAlerts");
          List<MediaController> controllers = msm.getActiveSessions(listener);
          if (controllers != null) {
            MediaController fallback = null;
            for (int i = 0; i < controllers.size(); i++) {
              MediaController mc = controllers.get(i);
              if (mc == null) continue;
              if (targetPkg != null && targetPkg.equals(mc.getPackageName())) {
                mc.getTransportControls().play();
                resumedBySession = true;
                break;
              }
              if (fallback == null) {
                fallback = mc;
              }
            }
            if (!resumedBySession && fallback != null) {
              fallback.getTransportControls().play();
              resumedBySession = true;
            }
          }
        }
      } catch (Throwable ignored) {
        // SecurityException if NotificationListenerService access isn't granted.
      }

      if (!resumedBySession) {
        long now = SystemClock.uptimeMillis();
        am.dispatchMediaKeyEvent(
            new KeyEvent(now, now, KeyEvent.ACTION_DOWN, KeyEvent.KEYCODE_MEDIA_PLAY, 0));
        am.dispatchMediaKeyEvent(
            new KeyEvent(now, now, KeyEvent.ACTION_UP, KeyEvent.KEYCODE_MEDIA_PLAY, 0));
        Intent play = new Intent("com.android.music.musicservicecommand");
        play.putExtra("command", "play");
        app.sendBroadcast(play);
      }
    } catch (Throwable ignored) {
    }
  }

  public static synchronized void releaseCallAudio(Context ctx) {
    callActive = false;
    callFocusGen++;
    cancelPendingPauses();
    cancelPendingResume();
    final boolean shouldResume = pausedMusic;
    final String targetPkg = pausedMediaPkg;
    pausedMusic = false;
    pausedMediaPkg = null;

    if (ctx != null) {
      final Context app = ctx.getApplicationContext();
      try {
        AudioManager am = (AudioManager) app.getSystemService(Context.AUDIO_SERVICE);
        if (am != null) {
          if (didMuteMusic) {
            am.adjustStreamVolume(AudioManager.STREAM_MUSIC, AudioManager.ADJUST_UNMUTE, 0);
            didMuteMusic = false;
          }
          if (callFocusReq != null) {
            am.abandonAudioFocusRequest(callFocusReq);
          }
        }
      } catch (Throwable ignored) {
      }
      if (shouldResume) {
        pendingResume = () -> resumePausedMedia(app, targetPkg);
        MAIN.postDelayed(pendingResume, 600L);
      }
    }
    didMuteMusic = false;
    callFocusReq = null;
  }

  /**
   * Checks whether the Flux Phone callscreen UI overlay is enabled for a 3rd-party app label.
   * Covers WhatsApp/Business, Telegram/X/Exteragram, and Instagram/Lite.
   */
  public static boolean overlayAllowed(Context ctx, String appLabel) {
    if (ctx == null || appLabel == null) return true;
    String key = null;
    if (appLabel.startsWith("WhatsApp")) {
      key = "overlay.WhatsApp";
    } else if (appLabel.equals("Telegram") || appLabel.equals("Exteragram")) {
      key = "overlay.Telegram";
    } else if (appLabel.equals("Instagram")) {
      key = "overlay.Instagram";
    }
    if (key == null) return true;
    SharedPreferences sp = ctx.getSharedPreferences("phone", Context.MODE_PRIVATE);
    return sp.getBoolean(key, true);
  }

  public static boolean useFullScreenForCall(Context ctx) {
    if (ctx == null) return true;
    boolean compact =
        ctx.getSharedPreferences("phone", Context.MODE_PRIVATE).getBoolean("compact", true);
    if (!compact) return true;
    try {
      android.app.KeyguardManager km =
          (android.app.KeyguardManager) ctx.getSystemService(Context.KEYGUARD_SERVICE);
      android.os.PowerManager pm =
          (android.os.PowerManager) ctx.getSystemService(Context.POWER_SERVICE);
      boolean locked = km != null && km.isKeyguardLocked();
      boolean interactive = pm == null || pm.isInteractive();
      return locked || !interactive;
    } catch (Throwable ignored) {
      return true;
    }
  }

  /**
   * Places a callback into the originating 3rd-party app (WhatsApp / Telegram / Instagram)
   * when Telecom's API 36 callback isn't available.
   */
  public static void openThirdPartyCallback(Context ctx, String pkg, String number) {
    if (ctx == null || pkg == null || pkg.isEmpty()) return;
    try {
      if (pkg.contains("whatsapp") || pkg.equals("com.wupp.app")) {
        String digits = number == null ? "" : extractDigits(number).replace("+", "");
        if (!digits.isEmpty()) {
          Intent i = new Intent(Intent.ACTION_VIEW, Uri.parse("https://wa.me/" + digits));
          i.setPackage(pkg);
          i.addFlags(Intent.FLAG_ACTIVITY_NEW_TASK);
          try {
            ctx.startActivity(i);
            return;
          } catch (Throwable ignored) {
          }
        }
      }
      Intent launch = ctx.getPackageManager().getLaunchIntentForPackage(pkg);
      if (launch != null) {
        launch.addFlags(Intent.FLAG_ACTIVITY_NEW_TASK);
        ctx.startActivity(launch);
      }
    } catch (Throwable ignored) {
    }
  }

  /**
   * Opens the "3rd party calls" bottom-sheet dialog allowing the user to enable or disable
   * the Flux Phone callscreen UI overlay individually for WhatsApp, Telegram, and Instagram.
   */
  public static void openThirdPartyCallsSheet(
      Activity activity,
      int bgColor,
      int cardColor,
      int fgColor,
      int dimColor,
      int accentColor,
      int onAccentColor,
      Typeface boldFont,
      Typeface regularFont) {
    final SharedPreferences sp = activity.getSharedPreferences("phone", Context.MODE_PRIVATE);
    final android.app.Dialog dialog = new android.app.Dialog(activity);
    dialog.requestWindowFeature(android.view.Window.FEATURE_NO_TITLE);

    LinearLayout sheet = new LinearLayout(activity);
    sheet.setOrientation(LinearLayout.VERTICAL);
    int padH = dp(activity, 20);
    int padV = dp(activity, 20);
    sheet.setPadding(padH, padV, padH, padV);
    GradientDrawable bg = new GradientDrawable();
    bg.setColor(bgColor);
    bg.setCornerRadius(dpf(activity, 28));
    sheet.setBackground(bg);

    TextView title = new TextView(activity);
    title.setText("3rd party calls");
    title.setTextColor(fgColor);
    title.setTextSize(TypedValue.COMPLEX_UNIT_SP, 22);
    title.setTypeface(boldFont != null ? boldFont : Typeface.DEFAULT_BOLD);
    sheet.addView(title);

    TextView sub = new TextView(activity);
    sub.setText("Choose which apps use the Flux Phone call screen overlay.");
    sub.setTextColor(dimColor);
    sub.setTextSize(TypedValue.COMPLEX_UNIT_SP, 13);
    sub.setTypeface(regularFont != null ? regularFont : Typeface.DEFAULT);
    LinearLayout.LayoutParams subLp = new LinearLayout.LayoutParams(-1, -2);
    subLp.topMargin = dp(activity, 4);
    subLp.bottomMargin = dp(activity, 14);
    sheet.addView(sub, subLp);

    String[][] apps = {
      {"WhatsApp", "overlay.WhatsApp", "WhatsApp & WhatsApp Business"},
      {"Telegram", "overlay.Telegram", "Telegram & Telegram X"},
      {"Instagram", "overlay.Instagram", "Instagram & Instagram Lite"}
    };

    for (int i = 0; i < apps.length; i++) {
      final String name = apps[i][0];
      final String prefKey = apps[i][1];
      final String desc = apps[i][2];

      LinearLayout row = new LinearLayout(activity);
      row.setOrientation(LinearLayout.HORIZONTAL);
      row.setGravity(Gravity.CENTER_VERTICAL);
      GradientDrawable rowBg = new GradientDrawable();
      rowBg.setColor(cardColor);
      rowBg.setCornerRadius(dpf(activity, 20));
      row.setBackground(rowBg);
      row.setPadding(dp(activity, 16), dp(activity, 14), dp(activity, 14), dp(activity, 14));

      LinearLayout textCol = new LinearLayout(activity);
      textCol.setOrientation(LinearLayout.VERTICAL);

      TextView label = new TextView(activity);
      label.setText(name);
      label.setTextColor(fgColor);
      label.setTextSize(TypedValue.COMPLEX_UNIT_SP, 16);
      label.setTypeface(boldFont != null ? boldFont : Typeface.DEFAULT_BOLD);
      textCol.addView(label);

      TextView detail = new TextView(activity);
      detail.setText(desc);
      detail.setTextColor(dimColor);
      detail.setTextSize(TypedValue.COMPLEX_UNIT_SP, 12);
      detail.setTypeface(regularFont != null ? regularFont : Typeface.DEFAULT);
      textCol.addView(detail);

      row.addView(textCol, new LinearLayout.LayoutParams(0, -2, 1f));

      final Md3eSwitch sw =
          new Md3eSwitch(
              activity,
              sp.getBoolean(prefKey, true),
              accentColor,
              onAccentColor,
              dimColor,
              cardColor);
      sw.setOnToggle(isChecked -> sp.edit().putBoolean(prefKey, isChecked).apply());
      row.addView(sw, new LinearLayout.LayoutParams(dp(activity, 56), dp(activity, 34)));
      row.setOnClickListener(
          v -> {
            v.performHapticFeedback(3);
            sw.toggle();
          });

      LinearLayout.LayoutParams rowLp = new LinearLayout.LayoutParams(-1, -2);
      rowLp.bottomMargin = dp(activity, 10);
      sheet.addView(row, rowLp);
    }

    TextView done = new TextView(activity);
    done.setText("Done");
    done.setTextColor(onAccentColor);
    done.setTextSize(TypedValue.COMPLEX_UNIT_SP, 15);
    done.setTypeface(boldFont != null ? boldFont : Typeface.DEFAULT_BOLD);
    done.setGravity(Gravity.CENTER);
    GradientDrawable doneBg = new GradientDrawable();
    doneBg.setColor(accentColor);
    doneBg.setCornerRadius(dpf(activity, 24));
    done.setBackground(doneBg);
    done.setOnClickListener(v -> dialog.dismiss());
    LinearLayout.LayoutParams doneLp = new LinearLayout.LayoutParams(-1, dp(activity, 48));
    doneLp.topMargin = dp(activity, 6);
    sheet.addView(done, doneLp);

    dialog.setContentView(sheet);
    if (dialog.getWindow() != null) {
      dialog.getWindow().setBackgroundDrawableResource(android.R.color.transparent);
      dialog.getWindow().setLayout(
          Math.round(activity.getResources().getDisplayMetrics().widthPixels * 0.90f),
          ViewGroup.LayoutParams.WRAP_CONTENT);
    }
    dialog.show();
  }

  /**
   * Custom Material 3 Expressive toggle switch matching the rest of Flux Suite:
   *  - Pill track with smooth color transition and outline when off
   *  - Morphing circular thumb (wider during transition, larger with check icon when on)
   *  - Smooth emphasized-decelerate animation with zero overshoot jitter
   */
  private static final class Md3eSwitch extends View {
    interface OnToggle {
      void onChange(boolean checked);
    }

    private final Paint trackPaint = new Paint(Paint.ANTI_ALIAS_FLAG);
    private final Paint strokePaint = new Paint(Paint.ANTI_ALIAS_FLAG);
    private final Paint thumbPaint = new Paint(Paint.ANTI_ALIAS_FLAG);
    private final Paint iconPaint = new Paint(Paint.ANTI_ALIAS_FLAG);
    private final RectF trackRect = new RectF();
    private final RectF thumbRect = new RectF();
    private final Path checkPath = new Path();
    private final int onTrack;
    private final int onThumb;
    private final int offThumb;
    private final int offTrack;
    private boolean checked;
    private float progress;
    private ValueAnimator anim;
    private OnToggle listener;

    Md3eSwitch(
        Context ctx,
        boolean initial,
        int accentColor,
        int onAccentColor,
        int dimColor,
        int cardColor) {
      super(ctx);
      this.checked = initial;
      this.progress = initial ? 1f : 0f;
      this.onTrack = accentColor;
      this.onThumb = onAccentColor;
      this.offThumb = dimColor;
      this.offTrack = blendColor(cardColor, 0xFF000000, 0.14f);

      trackPaint.setStyle(Paint.Style.FILL);
      strokePaint.setStyle(Paint.Style.STROKE);
      strokePaint.setStrokeWidth(dpf(ctx, 1.8f));
      thumbPaint.setStyle(Paint.Style.FILL);
      iconPaint.setStyle(Paint.Style.STROKE);
      iconPaint.setStrokeWidth(dpf(ctx, 2.1f));
      iconPaint.setStrokeCap(Paint.Cap.ROUND);
      iconPaint.setStrokeJoin(Paint.Join.ROUND);

      setClickable(true);
      setFocusable(true);
      setOnClickListener(
          v -> {
            v.performHapticFeedback(3);
            toggle();
          });
    }

    void setOnToggle(OnToggle l) {
      this.listener = l;
    }

    void toggle() {
      checked = !checked;
      if (listener != null) listener.onChange(checked);
      if (anim != null) anim.cancel();
      anim = ValueAnimator.ofFloat(progress, checked ? 1f : 0f);
      anim.setDuration(220L);
      anim.setInterpolator(SMOOTH_DECEL);
      anim.addUpdateListener(
          a -> {
            progress = (Float) a.getAnimatedValue();
            invalidate();
          });
      anim.start();
    }

    @Override
    protected void onDraw(Canvas canvas) {
      float w = getWidth();
      float h = getHeight();
      if (w <= 0f || h <= 0f) return;

      float halfStroke = strokePaint.getStrokeWidth() * 0.5f;
      float trackH = Math.min(h, dpf(getContext(), 32f));
      float top = (h - trackH) * 0.5f;
      trackRect.set(halfStroke, top + halfStroke, w - halfStroke, top + trackH - halfStroke);
      float tr = trackH * 0.5f;

      trackPaint.setColor(blendColor(offTrack, onTrack, progress));
      canvas.drawRoundRect(trackRect, tr, tr, trackPaint);

      int strokeColor = blendColor(offThumb, Color.TRANSPARENT, progress);
      if (Color.alpha(strokeColor) > 2) {
        strokePaint.setColor(strokeColor);
        canvas.drawRoundRect(trackRect, tr, tr, strokePaint);
      }

      // MD3E thumb morph: 18 dp off -> 24 dp on, gently elongated mid-transition
      float midStretch = (float) Math.sin(progress * Math.PI) * dpf(getContext(), 4f);
      float thumbD = dpf(getContext(), 16f + 8f * progress);
      float thumbW = thumbD + midStretch;
      float leftPad = dpf(getContext(), 8f) - dpf(getContext(), 4f) * progress;
      float minCx = leftPad + dpf(getContext(), 8f);
      float maxCx = w - dpf(getContext(), 4f) - dpf(getContext(), 12f);
      float cx = minCx + (maxCx - minCx) * progress;
      float cy = h * 0.5f;

      thumbRect.set(cx - thumbW * 0.5f, cy - thumbD * 0.5f, cx + thumbW * 0.5f, cy + thumbD * 0.5f);
      thumbPaint.setColor(blendColor(offThumb, onThumb, progress));
      canvas.drawRoundRect(thumbRect, thumbD * 0.5f, thumbD * 0.5f, thumbPaint);

      if (progress > 0.45f) {
        float alpha = Math.min(1f, (progress - 0.45f) / 0.55f);
        int ic = onTrack;
        iconPaint.setColor(Color.argb(Math.round(alpha * 255f), Color.red(ic), Color.green(ic), Color.blue(ic)));
        float s = dpf(getContext(), 5.5f) * (0.75f + 0.25f * alpha);
        checkPath.reset();
        checkPath.moveTo(cx - s * 0.9f, cy + s * 0.05f);
        checkPath.lineTo(cx - s * 0.2f, cy + s * 0.72f);
        checkPath.lineTo(cx + s * 0.95f, cy - s * 0.62f);
        canvas.drawPath(checkPath, iconPaint);
      }
    }
  }

  /**
   * Coalesces rapid typing / deleting into a single refresh off the IME text-commit frame
   * so letters appear and disappear instantaneously at 120 FPS.
   */
  public static void scheduleSearch(final Runnable action, boolean immediate) {
    if (pendingSearch != null) {
      MAIN.removeCallbacks(pendingSearch);
      pendingSearch = null;
    }
    if (immediate) {
      action.run();
      return;
    }
    pendingSearch =
        () -> {
          pendingSearch = null;
          action.run();
        };
    MAIN.postDelayed(pendingSearch, 140L);
  }

  /**
   * Zero-regex fast matcher called by Main.matches() for every contact & call-log entry.
   * Eliminates ~2x Pattern.compile() + normalizeNumber() allocations per row per keystroke.
   */
  public static boolean fastMatches(String name, String num, String query) {
    if (query == null || query.isEmpty()) return true;

    // 1. Fast zero-allocation case-insensitive name match
    if (name != null && containsIgnoreCase(name, query)) return true;

    // 2. Refresh per-query flags only when the query string actually changes
    if (query != lastQueryRef && !query.equals(lastQueryRef)) {
      lastQueryRef = query;
      boolean arabic = false;
      boolean phone = true;
      int len = query.length();
      for (int i = 0; i < len; i++) {
        char ch = query.charAt(i);
        if (ch >= 0x0621 && ch <= 0x064A) arabic = true;
        if (phone
            && !((ch >= '0' && ch <= '9')
                || ch == '+'
                || ch == ' '
                || ch == '('
                || ch == ')'
                || ch == '-')) {
          phone = false;
        }
      }
      lastQueryArabic = arabic;
      lastQueryPhone = phone;
      lastQueryDigits = phone ? extractDigits(query) : "";
      if (arabic) {
        String nq = fastNorm(query);
        lastQueryArabicTerms = nq.isEmpty() ? new String[0] : nq.split(" ");
      } else {
        lastQueryArabicTerms = new String[0];
      }
    }

    // 3. Zero-regex cached Arabic normalized multi-term match
    if (lastQueryArabic && name != null && lastQueryArabicTerms.length > 0) {
      String nn = NORM_CACHE.get(name);
      if (nn == null) {
        nn = fastNorm(name);
        NORM_CACHE.put(name, nn);
      }
      boolean all = true;
      for (int i = 0; i < lastQueryArabicTerms.length; i++) {
        String term = lastQueryArabicTerms[i];
        if (!term.isEmpty() && !nn.contains(term)) {
          all = false;
          break;
        }
      }
      if (all) return true;
    }

    // 4. Direct number substring match
    if (num != null && !num.isEmpty()) {
      if (num.contains(query)) return true;
      // 5. Normalized phone digits match (only when query looks like a phone number)
      if (lastQueryPhone && !lastQueryDigits.isEmpty()) {
        if (extractDigits(num).contains(lastQueryDigits)) return true;
      }
    }

    return false;
  }

  /**
   * Zero-regex replacement for Insights.norm(): lowercases, strips Arabic diacritics/tatweel,
   * normalizes Alef variants (أ إ آ -> ا), and collapses non-letter/digit runs to single spaces.
   */
  public static String fastNorm(String s) {
    if (s == null || s.isEmpty()) return "";
    int len = s.length();
    StringBuilder sb = new StringBuilder(len);
    boolean prevSpace = true;
    for (int i = 0; i < len; i++) {
      char c = s.charAt(i);
      if ((c >= 0x064B && c <= 0x0652) || c == 0x0640) continue;
      if (c == 0x0623 || c == 0x0625 || c == 0x0622) {
        c = 0x0627;
      } else if (c == 0x0649) {
        c = 0x064A;
      } else if (c < 128) {
        if (c >= 'A' && c <= 'Z') c = (char) (c + 32);
      } else {
        c = Character.toLowerCase(c);
      }
      if (Character.isLetterOrDigit(c)) {
        sb.append(c);
        prevSpace = false;
      } else if (!prevSpace) {
        sb.append(' ');
        prevSpace = true;
      }
    }
    int outLen = sb.length();
    if (outLen > 0 && sb.charAt(outLen - 1) == ' ') {
      sb.setLength(outLen - 1);
    }
    return sb.toString();
  }

  public static boolean lastQueryHasArabic() {
    return false;
  }

  private static boolean containsIgnoreCase(String haystack, String needle) {
    int nLen = needle.length();
    int hLen = haystack.length();
    if (nLen == 0) return true;
    if (nLen > hLen) return false;
    char firstLo = Character.toLowerCase(needle.charAt(0));
    char firstUp = Character.toUpperCase(needle.charAt(0));
    int max = hLen - nLen;
    for (int i = 0; i <= max; i++) {
      char c = haystack.charAt(i);
      if (c != firstLo && c != firstUp) continue;
      boolean ok = true;
      for (int j = 1; j < nLen; j++) {
        char hc = haystack.charAt(i + j);
        char nc = needle.charAt(j);
        if (hc != nc && Character.toLowerCase(hc) != Character.toLowerCase(nc)) {
          ok = false;
          break;
        }
      }
      if (ok) return true;
    }
    return false;
  }

  private static String extractDigits(String s) {
    int len = s.length();
    StringBuilder sb = null;
    for (int i = 0; i < len; i++) {
      char c = s.charAt(i);
      if ((c >= '0' && c <= '9') || c == '+') {
        if (sb != null) sb.append(c);
      } else if (sb == null) {
        sb = new StringBuilder(len);
        sb.append(s, 0, i);
      }
    }
    return sb != null ? sb.toString() : s;
  }

  private static int dp(Context ctx, float v) {
    return Math.round(v * ctx.getResources().getDisplayMetrics().density);
  }

  private static float dpf(Context ctx, float v) {
    return v * ctx.getResources().getDisplayMetrics().density;
  }

  private static float clamp01(float v) {
    return v < 0f ? 0f : (v > 1f ? 1f : v);
  }

  /**
   * Builds the Flux Gallery-matched hero carousel of favorite contacts.
   */
  public static View buildFavoritesCarousel(
      Activity activity,
      List<String> names,
      List<String> photoUris,
      List<Runnable> callActions,
      List<Runnable> optActions,
      Typeface boldFont,
      Typeface iconFont,
      int bgColor,
      int cardColor,
      int fgColor,
      int accentColor,
      int onAccentColor) {
    LinearLayout wrap = new LinearLayout(activity);
    wrap.setOrientation(LinearLayout.VERTICAL);

    int count = names.size();
    if (count == 0) {
      wrap.setVisibility(View.GONE);
      return wrap;
    }

    int screenW = activity.getResources().getDisplayMetrics().widthPixels;
    // Parent LinearLayout (Main.top) already has horizontal padding matching the search bar.
    int horizPad = 0;
    int approxContainerW = Math.max(dp(activity, 240), screenW - dp(activity, 28));
    int gapPx = count > 1 ? dp(activity, 10) : 0;
    int peekPx = count > 1 ? dp(activity, 58) : 0;
    int activeW = count > 1 ? Math.max(dp(activity, 200), approxContainerW - gapPx - peekPx) : approxContainerW;
    // ~20% shorter than 0.84x: balanced wide hero card ratio matching the search bar width
    int cardH = Math.max(dp(activity, 200), Math.min(dp(activity, 230), Math.round(activeW * 0.67f)));

    final int[] paletteFallback = {
      0xFF2B4C3B, 0xFF3E355C, 0xFF4A3429, 0xFF264054, 0xFF4A2B3D, 0xFF2F4547
    };

    final CardEntry[] entries = new CardEntry[count];
    final PeekCarousel carousel =
        new PeekCarousel(activity, entries, activeW, gapPx, peekPx, cardH, horizPad);

    for (int i = 0; i < count; i++) {
      final int idx = i;
      final String name = names.get(i) == null ? "" : names.get(i);
      final String photoUri = photoUris.get(i);
      final Runnable onCall = callActions.get(i);
      final Runnable onOpt = optActions.get(i);

      int fallbackBase = paletteFallback[Math.abs(name.hashCode()) % paletteFallback.length];
      int fallbackTint = deriveVibrantTint(fallbackBase);

      RoundedClipCard card = new RoundedClipCard(activity, fallbackBase, dpf(activity, 32));

      // 1. Cover photo layer (fixed size, horizontally shifted via translationX for smooth peek)
      ImageView cover = new ImageView(activity);
      cover.setScaleType(ImageView.ScaleType.CENTER_CROP);
      card.addView(
          cover,
          new FrameLayout.LayoutParams(
              FrameLayout.LayoutParams.MATCH_PARENT, FrameLayout.LayoutParams.MATCH_PARENT));

      // 2. Subtle top + bottom scrim for crisp readability
      View topScrim = new View(activity);
      topScrim.setBackground(
          new GradientDrawable(
              GradientDrawable.Orientation.TOP_BOTTOM,
              new int[] {0xB8080A0C, 0x26080A0C, 0x00080A0C}));
      card.addView(
          topScrim,
          new FrameLayout.LayoutParams(
              FrameLayout.LayoutParams.MATCH_PARENT, dp(activity, 88), Gravity.TOP));

      View botScrim = new View(activity);
      botScrim.setBackground(
          new GradientDrawable(
              GradientDrawable.Orientation.BOTTOM_TOP,
              new int[] {0xA6080A0C, 0x00080A0C}));
      card.addView(
          botScrim,
          new FrameLayout.LayoutParams(
              FrameLayout.LayoutParams.MATCH_PARENT, dp(activity, 82), Gravity.BOTTOM));

      // 3. Content overlay container so overlays fade cleanly when card is peeking
      FrameLayout overlay = new FrameLayout(activity);
      card.addView(
          overlay,
          new FrameLayout.LayoutParams(
              FrameLayout.LayoutParams.MATCH_PARENT, FrameLayout.LayoutParams.MATCH_PARENT));

      // Subtle big initial watermark when there is no photo
      TextView monogram = new TextView(activity);
      monogram.setText(name.isEmpty() ? "?" : name.substring(0, 1).toUpperCase());
      monogram.setTextColor(0x33FFFFFF);
      monogram.setTextSize(TypedValue.COMPLEX_UNIT_SP, 92);
      monogram.setTypeface(boldFont != null ? boldFont : Typeface.DEFAULT_BOLD);
      FrameLayout.LayoutParams mp =
          new FrameLayout.LayoutParams(
              FrameLayout.LayoutParams.WRAP_CONTENT,
              FrameLayout.LayoutParams.WRAP_CONTENT,
              Gravity.BOTTOM | Gravity.START);
      mp.leftMargin = dp(activity, 22);
      mp.bottomMargin = dp(activity, 8);
      overlay.addView(monogram, mp);

      // Name at top-left (clean full width since top-right options button is removed)
      TextView title = new TextView(activity);
      title.setText(name);
      title.setTextColor(Color.WHITE);
      title.setTextSize(TypedValue.COMPLEX_UNIT_SP, 24);
      title.setTypeface(boldFont != null ? boldFont : Typeface.DEFAULT_BOLD);
      title.setSingleLine(true);
      title.setEllipsize(TextUtils.TruncateAt.END);
      FrameLayout.LayoutParams tp =
          new FrameLayout.LayoutParams(
              FrameLayout.LayoutParams.MATCH_PARENT,
              FrameLayout.LayoutParams.WRAP_CONTENT,
              Gravity.TOP | Gravity.START);
      tp.leftMargin = dp(activity, 20);
      tp.topMargin = dp(activity, 18);
      tp.rightMargin = dp(activity, 20);
      overlay.addView(title, tp);

      // Unique expressive MD3E call button per person at bottom-right
      int shapeKind = Math.abs(i) % Md3eCallButton.SHAPE_COUNT;
      final Md3eCallButton callBtn = new Md3eCallButton(activity, fallbackTint, shapeKind);
      callBtn.setContentDescription("Call " + name);
      callBtn.setOnClickListener(
          v -> {
            v.performHapticFeedback(3);
            if (onCall != null) onCall.run();
          });
      FrameLayout.LayoutParams bp =
          new FrameLayout.LayoutParams(
              dp(activity, 60), dp(activity, 60), Gravity.BOTTOM | Gravity.END);
      bp.bottomMargin = dp(activity, 16);
      bp.rightMargin = dp(activity, 16);
      overlay.addView(callBtn, bp);

      // Tap active card to call; tap peeking card to slide it into focus
      card.setOnClickListener(
          v -> {
            if (carousel.getCurrentIndex() == idx) {
              v.performHapticFeedback(3);
              if (onCall != null) onCall.run();
            } else {
              carousel.smoothSelect(idx);
            }
          });

      // Long-press anywhere on the card opens the contact menu (replaces top-right button)
      card.setOnLongClickListener(
          v -> {
            v.performHapticFeedback(HapticFeedbackConstants.LONG_PRESS);
            if (onOpt != null) onOpt.run();
            return true;
          });

      // Load high-res photo + extract vibrant tint asynchronously
      if (photoUri != null && !photoUri.isEmpty()) {
        loadCoverAsync(activity, photoUri, cover, monogram, callBtn);
      }

      carousel.addView(card);
      entries[i] = new CardEntry(card, cover, overlay, topScrim, botScrim, callBtn);
    }

    wrap.addView(
        carousel,
        new LinearLayout.LayoutParams(LinearLayout.LayoutParams.MATCH_PARENT, cardH));

    // Single custom Canvas-drawn dot indicator (ZERO requestLayout calls during swipe!)
    if (count > 1) {
      int dotsCount = Math.min(count, 10);
      DotsIndicator dots = new DotsIndicator(activity, dotsCount, accentColor, 0x55FFFFFF);
      LinearLayout.LayoutParams dpWrap =
          new LinearLayout.LayoutParams(LinearLayout.LayoutParams.MATCH_PARENT, dp(activity, 12));
      dpWrap.topMargin = dp(activity, 10);
      dpWrap.bottomMargin = dp(activity, 2);
      wrap.addView(dots, dpWrap);
      carousel.setPositionListener(pos -> dots.setPosition(Math.min(pos, dotsCount - 1)));
    }

    return wrap;
  }

  private static int blendColor(int c1, int c2, float t) {
    float inv = 1f - t;
    int a = Math.round(Color.alpha(c1) * inv + Color.alpha(c2) * t);
    int r = Math.round(Color.red(c1) * inv + Color.red(c2) * t);
    int g = Math.round(Color.green(c1) * inv + Color.green(c2) * t);
    int b = Math.round(Color.blue(c1) * inv + Color.blue(c2) * t);
    return Color.argb(a, r, g, b);
  }

  private interface PositionListener {
    void onPosition(float pos);
  }

  /**
   * Single lightweight custom View for smooth animated pill/dot indicators.
   * Redraws via invalidate() only — never calls requestLayout() during swipe.
   */
  private static final class DotsIndicator extends View {
    private final int count;
    private final int activeColor;
    private final int idleColor;
    private final float activeW;
    private final float idleW;
    private final float dotH;
    private final float gap;
    private final Paint paint = new Paint(Paint.ANTI_ALIAS_FLAG);
    private final RectF rect = new RectF();
    private float position = 0f;

    DotsIndicator(Context ctx, int count, int activeColor, int idleColor) {
      super(ctx);
      this.count = count;
      this.activeColor = activeColor;
      this.idleColor = idleColor;
      this.activeW = dpf(ctx, 24);
      this.idleW = dpf(ctx, 6);
      this.dotH = dpf(ctx, 6);
      this.gap = dpf(ctx, 6);
    }

    void setPosition(float pos) {
      this.position = pos;
      invalidate();
    }

    @Override
    protected void onDraw(Canvas canvas) {
      float totalW = 0f;
      for (int i = 0; i < count; i++) {
        float prox = clamp01(1f - Math.abs(i - position));
        totalW += idleW + (activeW - idleW) * prox;
        if (i < count - 1) totalW += gap;
      }
      float x = (getWidth() - totalW) * 0.5f;
      float top = (getHeight() - dotH) * 0.5f;
      float r = dotH * 0.5f;
      for (int i = 0; i < count; i++) {
        float prox = clamp01(1f - Math.abs(i - position));
        float w = idleW + (activeW - idleW) * prox;
        paint.setColor(blendColor(idleColor, activeColor, prox));
        rect.set(x, top, x + w, top + dotH);
        canvas.drawRoundRect(rect, r, r, paint);
        x += w + gap;
      }
    }
  }

  /**
   * FrameLayout with fixed measured bounds that clips its visible region to a rounded rect
   * on every draw pass — zero measure/layout/outline rebuild during swipe animations.
   */
  private static final class RoundedClipCard extends FrameLayout {
    private final Path clipPath = new Path();
    private final RectF clipRect = new RectF();
    private final Paint bgPaint = new Paint(Paint.ANTI_ALIAS_FLAG);
    private float clipW = -1f;
    private float clipRadius;

    RoundedClipCard(Context ctx, int fallbackColor, float initialRadius) {
      super(ctx);
      this.clipRadius = initialRadius;
      bgPaint.setColor(fallbackColor);
      setWillNotDraw(false);
    }

    void setClip(float width, float radius) {
      if (Math.abs(this.clipW - width) > 0.25f || Math.abs(this.clipRadius - radius) > 0.25f) {
        this.clipW = width;
        this.clipRadius = radius;
        invalidate();
      }
    }

    @Override
    protected void dispatchDraw(Canvas canvas) {
      float w = clipW >= 0f ? clipW : getWidth();
      float h = getHeight();
      if (w <= 1f || h <= 1f) return;
      float maxR = Math.min(w * 0.5f, h * 0.5f);
      float r = Math.min(clipRadius, maxR);
      clipPath.reset();
      clipRect.set(0f, 0f, w, h);
      clipPath.addRoundRect(clipRect, r, r, Path.Direction.CW);
      int save = canvas.save();
      canvas.clipPath(clipPath);
      canvas.drawRect(clipRect, bgPaint);
      super.dispatchDraw(canvas);
      canvas.restoreToCount(save);
    }
  }

  private static final class CardEntry {
    final RoundedClipCard card;
    final ImageView cover;
    final View overlay;
    final View topScrim;
    final View botScrim;
    final View callBtn;

    CardEntry(
        RoundedClipCard card,
        ImageView cover,
        View overlay,
        View topScrim,
        View botScrim,
        View callBtn) {
      this.card = card;
      this.cover = cover;
      this.overlay = overlay;
      this.topScrim = topScrim;
      this.botScrim = botScrim;
      this.callBtn = callBtn;
    }
  }

  /**
   * Zero-jank touch-driven hero carousel matching Flux Gallery's vertical-pill sneak-peek morph.
   * Cards are measured & laid out once at fixed activeW x cardH.
   */
  private static final class PeekCarousel extends FrameLayout {
    private final CardEntry[] entries;
    private final int fixedActiveW;
    private final int gapPx;
    private final int peekPx;
    private final int cardH;
    private final int horizPad;
    private final int touchSlop;
    private final float cornerActive;
    private final float cornerPeek;

    private float position = 0f;
    private int currentIndex = 0;
    private boolean dragging = false;
    private float downX = 0f;
    private float downY = 0f;
    private float dragStartPos = 0f;
    private VelocityTracker velocityTracker;
    private ValueAnimator animator;
    private PositionListener listener;

    PeekCarousel(
        Context ctx,
        CardEntry[] entries,
        int fixedActiveW,
        int gapPx,
        int peekPx,
        int cardH,
        int horizPad) {
      super(ctx);
      this.entries = entries;
      this.fixedActiveW = fixedActiveW;
      this.gapPx = gapPx;
      this.peekPx = peekPx;
      this.cardH = cardH;
      this.horizPad = horizPad;
      this.touchSlop = ViewConfiguration.get(ctx).getScaledTouchSlop();
      this.cornerActive = dpf(ctx, 32);
      this.cornerPeek = dpf(ctx, 30);
      setClipChildren(true);
      setClipToPadding(true);
    }

    int getCurrentIndex() {
      return currentIndex;
    }

    void setPositionListener(PositionListener l) {
      this.listener = l;
    }

    private float activeWidth() {
      int w = getWidth();
      if (w <= 0) return fixedActiveW;
      int avail = Math.max(1, w - horizPad * 2);
      return entries.length <= 1 ? avail : Math.max(1f, avail - peekPx - gapPx);
    }

    @Override
    protected void onMeasure(int widthMeasureSpec, int heightMeasureSpec) {
      int w = MeasureSpec.getSize(widthMeasureSpec);
      setMeasuredDimension(w, cardH);
      int avail = Math.max(1, w - horizPad * 2);
      int cardW = entries.length <= 1 ? avail : Math.max(1, avail - peekPx - gapPx);
      int cwSpec = MeasureSpec.makeMeasureSpec(cardW, MeasureSpec.EXACTLY);
      int chSpec = MeasureSpec.makeMeasureSpec(cardH, MeasureSpec.EXACTLY);
      for (int i = 0; i < entries.length; i++) {
        entries[i].card.measure(cwSpec, chSpec);
      }
    }

    @Override
    protected void onLayout(boolean changed, int left, int top, int right, int bottom) {
      for (int i = 0; i < entries.length; i++) {
        int mw = entries[i].card.getMeasuredWidth();
        entries[i].card.layout(0, 0, mw, cardH);
      }
      applyPositions();
    }

    private float cardWidthFor(int i, float activeW, float totalW) {
      if (entries.length == 1) return totalW;
      float dist = i - position;
      if (dist <= -1f) {
        return 0f;
      } else if (dist <= 0f) {
        return activeW * (1f + dist);
      } else if (dist <= 1f) {
        return activeW * (1f - dist) + peekPx * dist;
      } else if (dist <= 2f) {
        // Keep incoming 3rd pill at full peekPx so it glides in smoothly without squishing or jumping
        return peekPx;
      }
      return 0f;
    }

    private void applyPositions() {
      int w = getWidth();
      if (w <= 0) return;
      float totalW = Math.max(1f, w - horizPad * 2);
      float activeW = entries.length <= 1 ? totalW : Math.max(1f, totalW - peekPx - gapPx);
      float rightEdge = horizPad + totalW;
      float x = horizPad;

      for (int i = 0; i < entries.length; i++) {
        CardEntry e = entries[i];
        float dist = i - position;
        float cw = cardWidthFor(i, activeW, totalW);

        // Hide cards completely outside visible bounds (left or right of rightEdge)
        if (cw <= 1f || x >= rightEdge) {
          if (e.card.getVisibility() != View.INVISIBLE) {
            e.card.setVisibility(View.INVISIBLE);
          }
          if (dist >= -1f && dist < 0f) {
            x += cw + gapPx * (1f + dist);
          } else if (dist >= 0f && dist <= 1f) {
            x += cw + gapPx;
          }
          continue;
        }
        if (e.card.getVisibility() != View.VISIBLE) {
          e.card.setVisibility(View.VISIBLE);
        }

        // Pure GPU translation + Canvas rounded clip — zero layout thrash
        e.card.setTranslationX(x);
        float peekFrac = clamp01(Math.abs(dist));
        float r = cornerActive + (cornerPeek - cornerActive) * peekFrac;
        e.card.setClip(cw, r);

        // Keep the photo smoothly centered inside the visible vertical pill
        e.cover.setTranslationX(-(activeW - cw) * 0.5f);

        // Smooth overlay fade when peeking
        float alpha = clamp01(1f - Math.abs(dist) * 1.45f);
        e.overlay.setAlpha(alpha);
        e.topScrim.setAlpha(alpha);
        e.botScrim.setAlpha(alpha);
        e.callBtn.setEnabled(i == currentIndex && alpha > 0.85f);

        // Smooth continuous gap with NO threshold cliff (fixes the 3rd-card jump!)
        float gapAfter = 0f;
        if (i < entries.length - 1) {
          if (dist >= -1f && dist < 0f) {
            gapAfter = gapPx * (1f + dist);
          } else if (dist >= 0f && dist <= 1f) {
            gapAfter = gapPx;
          }
        }
        x += cw + gapAfter;
      }

      if (listener != null) {
        listener.onPosition(position);
      }
    }

    void smoothSelect(int target) {
      int clamped = Math.max(0, Math.min(entries.length - 1, target));
      if (clamped != currentIndex) {
        View button = entries[clamped].callBtn;
        button.setScaleX(.76f);
        button.setScaleY(.76f);
        button.setRotation(-21f);
        spring(button, false);
      }
      currentIndex = clamped;
      if (animator != null) {
        animator.cancel();
      }
      float start = position;
      float delta = Math.abs(clamped - start);
      long dur = Math.max(200L, Math.min(340L, Math.round(230f + delta * 100f)));
      animator = ValueAnimator.ofFloat(start, clamped);
      animator.setDuration(duration(this, (int) dur));
      animator.setInterpolator(SMOOTH_DECEL);
      animator.addUpdateListener(
          a -> {
            position = (Float) a.getAnimatedValue();
            applyPositions();
          });
      animator.start();
    }

    @Override
    public boolean onInterceptTouchEvent(MotionEvent ev) {
      if (entries.length <= 1) return false;
      int action = ev.getActionMasked();
      if (action == MotionEvent.ACTION_DOWN) {
        downX = ev.getX();
        downY = ev.getY();
        dragStartPos = position;
        dragging = false;
        if (animator != null) {
          animator.cancel();
        }
        if (velocityTracker != null) {
          velocityTracker.recycle();
        }
        velocityTracker = VelocityTracker.obtain();
        velocityTracker.addMovement(ev);
      } else if (action == MotionEvent.ACTION_MOVE) {
        float dx = ev.getX() - downX;
        float dy = ev.getY() - downY;
        if (Math.abs(dx) > touchSlop && Math.abs(dx) > Math.abs(dy)) {
          dragging = true;
          dragStartPos = position;
          downX = ev.getX();
          if (getParent() != null) {
            getParent().requestDisallowInterceptTouchEvent(true);
          }
          return true;
        }
      } else if (action == MotionEvent.ACTION_UP || action == MotionEvent.ACTION_CANCEL) {
        dragging = false;
        if (velocityTracker != null) {
          velocityTracker.recycle();
          velocityTracker = null;
        }
      }
      return dragging;
    }

    @Override
    public boolean onTouchEvent(MotionEvent ev) {
      if (entries.length <= 1) return super.onTouchEvent(ev);
      if (velocityTracker == null) {
        velocityTracker = VelocityTracker.obtain();
      }
      velocityTracker.addMovement(ev);

      int action = ev.getActionMasked();
      float activeW = activeWidth();

      if (action == MotionEvent.ACTION_DOWN) {
        downX = ev.getX();
        dragStartPos = position;
        return true;
      } else if (action == MotionEvent.ACTION_MOVE) {
        float dx = ev.getX() - downX;
        float raw = dragStartPos - dx / activeW;
        float maxIdx = entries.length - 1;
        if (raw < 0f) {
          position = Math.max(-0.05f, raw * 0.14f);
        } else if (raw > maxIdx) {
          position = Math.min(maxIdx + 0.05f, maxIdx + (raw - maxIdx) * 0.14f);
        } else {
          position = raw;
        }
        applyPositions();
        return true;
      } else if (action == MotionEvent.ACTION_UP || action == MotionEvent.ACTION_CANCEL) {
        velocityTracker.computeCurrentVelocity(1000);
        float vx = velocityTracker.getXVelocity();
        velocityTracker.recycle();
        velocityTracker = null;

        float moved = position - dragStartPos;
        int target = currentIndex;
        float threshold = dpf(getContext(), 350);
        if (action == MotionEvent.ACTION_CANCEL) {
          target = currentIndex;
        } else if (vx < -threshold || (Math.abs(vx) < threshold && moved > 0.20f)) {
          target = Math.min(entries.length - 1, currentIndex + 1);
        } else if (vx > threshold || moved < -0.20f) {
          target = Math.max(0, currentIndex - 1);
        } else {
          target = Math.max(0, Math.min(entries.length - 1, Math.round(position)));
        }
        dragging = false;
        if (getParent() != null) {
          getParent().requestDisallowInterceptTouchEvent(false);
        }
        smoothSelect(target);
        return true;
      }
      return super.onTouchEvent(ev);
    }
  }

  /**
   * Expressive MD3E call button with a DIFFERENT silhouette per person,
   * tinted from the contact photo, with an outgoing call glyph.
   */
  private static final class Md3eCallButton extends View {
    static final int SHAPE_COUNT = 7;

    private final Paint bgPaint = new Paint(Paint.ANTI_ALIAS_FLAG);
    private final Paint iconPaint = new Paint(Paint.ANTI_ALIAS_FLAG);
    private final Path shapePath = new Path();
    private final Path phonePath = new Path();
    private final Path arrow = new Path();
    private final Paint arrowPaint = new Paint(Paint.ANTI_ALIAS_FLAG);
    private final int shapeKind;
    private int tintColor;

    Md3eCallButton(Context ctx, int initialTint, int shapeKind) {
      super(ctx);
      setOnTouchListener((v,event) -> {
        int action = event.getActionMasked();
        if (action == MotionEvent.ACTION_DOWN) spring(v,true);
        else if (action == MotionEvent.ACTION_CANCEL || action == MotionEvent.ACTION_UP) spring(v,false);
        return false;
      });
      this.tintColor = initialTint;
      this.shapeKind = shapeKind % SHAPE_COUNT;
      bgPaint.setStyle(Paint.Style.FILL);
      iconPaint.setStyle(Paint.Style.FILL);
      applyColor();
      setClickable(true);
      setFocusable(true);
    }

    void setTintColor(int color) {
      this.tintColor = color;
      applyColor();
      invalidate();
    }

    private void applyColor() {
      // A light surface and deep ink preserve contrast across cover hues.
      bgPaint.setColor(blendColor(tintColor, Color.WHITE, .64f));
      int ink = blendColor(0xff101318, tintColor, .18f);
      iconPaint.setColor(ink);
      arrowPaint.setColor(ink);
      arrowPaint.setStyle(Paint.Style.STROKE);
      arrowPaint.setStrokeCap(Paint.Cap.ROUND);
      arrowPaint.setStrokeJoin(Paint.Join.ROUND);
    }

    @Override
    protected void onSizeChanged(int w, int h, int oldw, int oldh) {
      super.onSizeChanged(w, h, oldw, oldh);
      buildShape(w, h);
      buildPhonePath(w, h);
    }

    private void buildShape(int w, int h) {
      shapePath.reset();
      float cx = w * 0.5f;
      float cy = h * 0.5f;
      float r = Math.min(w, h) * 0.45f;

      switch (shapeKind) {
        case 4: // Pair of opposing rounded petals
          float wide = r * 1.06f, tight = r * .36f;
          shapePath.addRoundRect(new RectF(cx-wide,cy-wide,cx+wide,cy+wide),
              new float[]{wide,wide,tight,tight,wide,wide,tight,tight},Path.Direction.CW);
          break;
        case 1: // 4-leaf clover / Cookie 4
          buildScallop(cx, cy, r * 0.99f, 4, 0.115);
          break;
        case 2: // Soft Squircle (superellipse)
          buildSuperellipse(cx, cy, r * 0.98f, 3.6, 0.0);
          break;
        case 3: // 6-lobe scallop / Cookie 6
          buildScallop(cx, cy, r, 6, 0.085);
          break;
        case 0: // Eight soft petals
          buildScallop(cx, cy, r * 1.01f, 8, 0.079);
          break;
        case 5: // Rotated Gem / soft diamond
          buildSuperellipse(cx, cy, r * 0.91f, 3.2, Math.PI / 4.0);
          break;
        case 6: // 5-lobe blossom
        default:
          buildScallop(cx, cy, r, 5, 0.095);
          break;
      }
    }

    private void buildScallop(float cx, float cy, float baseR, int lobes, double amp) {
      int steps = 96;
      for (int i = 0; i <= steps; i++) {
        double angle = (i * 2.0 * Math.PI) / steps;
        double rad = baseR * (1.0 + amp * Math.cos(lobes * angle));
        float px = cx + (float) (rad * Math.cos(angle));
        float py = cy + (float) (rad * Math.sin(angle));
        if (i == 0) {
          shapePath.moveTo(px, py);
        } else {
          shapePath.lineTo(px, py);
        }
      }
      shapePath.close();
    }

    private void buildSuperellipse(float cx, float cy, float baseR, double n, double rot) {
      int steps = 96;
      double inv = 2.0 / n;
      double cosR = Math.cos(rot);
      double sinR = Math.sin(rot);
      for (int i = 0; i <= steps; i++) {
        double t = (i * 2.0 * Math.PI) / steps;
        double ct = Math.cos(t);
        double st = Math.sin(t);
        double x = Math.signum(ct) * Math.pow(Math.abs(ct), inv) * baseR;
        double y = Math.signum(st) * Math.pow(Math.abs(st), inv) * baseR;
        float px = cx + (float) (x * cosR - y * sinR);
        float py = cy + (float) (x * sinR + y * cosR);
        if (i == 0) {
          shapePath.moveTo(px, py);
        } else {
          shapePath.lineTo(px, py);
        }
      }
      shapePath.close();
    }

    private void buildPhonePath(int w, int h) {
      // A single outward gesture: a broad receiver and a short northeast arrow.
      // Cache both at their final resolution so scrolling only draws paths.
      phonePath.rewind();
      phonePath.moveTo(2.1f, 5.7f);
      phonePath.cubicTo(2.2f, 3.9f, 4.2f, 2.1f, 6.1f, 2.1f);
      phonePath.quadTo(7.2f, 2.1f, 7.8f, 3.4f);
      phonePath.lineTo(9.6f, 7.2f);
      phonePath.quadTo(10.1f, 8.3f, 9.1f, 9.3f);
      phonePath.lineTo(7.8f, 10.6f);
      phonePath.quadTo(9.5f, 14.2f, 13.4f, 16.2f);
      phonePath.lineTo(14.7f, 14.9f);
      phonePath.quadTo(15.7f, 13.9f, 16.8f, 14.4f);
      phonePath.lineTo(20.6f, 16.2f);
      phonePath.quadTo(21.9f, 16.8f, 21.9f, 17.9f);
      phonePath.cubicTo(21.9f, 19.8f, 20.1f, 21.8f, 18.3f, 21.9f);
      phonePath.cubicTo(11.7f, 22.1f, 1.9f, 12.3f, 2.1f, 5.7f);
      phonePath.close();

      arrow.rewind();
      arrow.moveTo(13.5f, 10.5f);
      arrow.lineTo(20.2f, 3.8f);
      arrow.moveTo(14.6f, 3.8f);
      arrow.lineTo(20.2f, 3.8f);
      arrow.lineTo(20.2f, 9.4f);

      float size = Math.min(w,h) * .54f;
      Matrix m = new Matrix();
      m.setScale(size/24f, size/24f);
      m.postTranslate((w-size)/2f, (h-size)/2f);
      phonePath.transform(m);
      arrow.transform(m);
      arrowPaint.setStrokeWidth(size * .105f);
    }

    @Override
    protected void onDraw(Canvas canvas) {
      canvas.drawPath(shapePath, bgPaint);
      canvas.drawPath(phonePath, iconPaint);
      canvas.drawPath(arrow, arrowPaint);
    }
  }

  /**
   * Builds connected MD3E segmented tabs for the stats strip (Calls | Missed | Talk time).
   * Opens full Statistics immediately with ZERO layout flicker.
   */
  public static View buildStatsTabs(
      Activity activity,
      int totalCalls,
      int missedCalls,
      long talkSeconds,
      Typeface boldFont,
      Typeface regularFont,
      int cardColor,
      int softColor,
      int fgColor,
      int dimColor,
      int accentColor,
      int onAccentColor,
      Runnable onOpenFullStats) {
    LinearLayout outer = new LinearLayout(activity);
    outer.setOrientation(LinearLayout.HORIZONTAL);
    outer.setGravity(Gravity.CENTER_VERTICAL);
    GradientDrawable outerBg = new GradientDrawable();
    outerBg.setCornerRadius(dp(activity, 28));
    outerBg.setColor(cardColor);
    outer.setBackground(outerBg);
    int pad = dp(activity, 4);
    outer.setPadding(pad, pad, pad, pad);

    String[] values = {
      String.valueOf(totalCalls),
      String.valueOf(missedCalls),
      formatTalk(talkSeconds)
    };
    String[] labels = {"Calls", "Missed", "Talk time"};

    float outerR = dp(activity, 24);
    float innerR = dp(activity, 8);

    for (int i = 0; i < 3; i++) {
      boolean active = i == selectedStatsTab;
      LinearLayout seg = new LinearLayout(activity);
      seg.setOrientation(LinearLayout.VERTICAL);
      seg.setGravity(Gravity.CENTER);
      LinearLayout.LayoutParams sp = new LinearLayout.LayoutParams(0, dp(activity, 52), 1f);
      if (i > 0) sp.leftMargin = dp(activity, 3);
      seg.setLayoutParams(sp);

      GradientDrawable sbg = new GradientDrawable();
      sbg.setCornerRadii(
          new float[] {
            i == 0 ? outerR : innerR, i == 0 ? outerR : innerR,
            i == 2 ? outerR : innerR, i == 2 ? outerR : innerR,
            i == 2 ? outerR : innerR, i == 2 ? outerR : innerR,
            i == 0 ? outerR : innerR, i == 0 ? outerR : innerR
          });
      sbg.setColor(active ? accentColor : softColor);
      seg.setBackground(sbg);

      TextView tvVal = new TextView(activity);
      tvVal.setText(values[i]);
      tvVal.setTextSize(TypedValue.COMPLEX_UNIT_SP, 15);
      tvVal.setTypeface(boldFont != null ? boldFont : Typeface.DEFAULT_BOLD);
      tvVal.setTextColor(active ? onAccentColor : fgColor);
      tvVal.setSingleLine(true);
      tvVal.setGravity(Gravity.CENTER);
      seg.addView(tvVal);

      TextView tvLbl = new TextView(activity);
      tvLbl.setText(labels[i]);
      tvLbl.setTextSize(TypedValue.COMPLEX_UNIT_SP, 11);
      tvLbl.setTypeface(regularFont != null ? regularFont : Typeface.DEFAULT);
      tvLbl.setTextColor(active ? (onAccentColor & 0x00FFFFFF) | 0xCC000000 : dimColor);
      tvLbl.setSingleLine(true);
      tvLbl.setGravity(Gravity.CENTER);
      seg.addView(tvLbl);

      // No weight mutation / re-paint on click -> ZERO flicker when opening Statistics
      seg.setOnTouchListener((v,event) -> {
        int action = event.getActionMasked();
        if (action == MotionEvent.ACTION_DOWN || action == MotionEvent.ACTION_CANCEL || action == MotionEvent.ACTION_UP)
          spring(v,action == MotionEvent.ACTION_DOWN);
        return false;
      });
      seg.setOnClickListener(
          v -> {
            v.performHapticFeedback(3);
            if (onOpenFullStats != null) onOpenFullStats.run();
          });

      outer.addView(seg);
    }

    return outer;
  }

  /**
   * Styles the search bar's left search icon with the Flux Notes pill background.
   */
  public static void styleSearchLeftIcon(
      Context ctx, TextView iconBtn, int accentColor, int onAccentColor) {
    if (iconBtn == null) return;
    float outer = dp(ctx, 22);
    float inner = dp(ctx, 12);
    GradientDrawable bg = new GradientDrawable();
    bg.setCornerRadii(new float[] {outer, outer, inner, inner, inner, inner, outer, outer});
    bg.setColor(accentColor);
    iconBtn.setBackground(bg);
    iconBtn.setTextColor(onAccentColor);
    ViewGroup.LayoutParams lp = iconBtn.getLayoutParams();
    if (lp != null) {
      lp.width = dp(ctx, 52);
      lp.height = dp(ctx, 44);
      iconBtn.setLayoutParams(lp);
    }
  }

  /**
   * Clears the background from the search bar's right voice button (Flux Notes style).
   */
  public static void styleSearchVoiceButton(
      Context ctx, TextView voiceBtn, int fgColor, int ignored) {
    if (voiceBtn == null) return;
    voiceBtn.setBackground(null);
    voiceBtn.setTextColor(fgColor);
    ViewGroup.LayoutParams lp = voiceBtn.getLayoutParams();
    if (lp != null) {
      lp.width = dp(ctx, 44);
      lp.height = dp(ctx, 44);
      voiceBtn.setLayoutParams(lp);
    }
  }

  private static String formatTalk(long seconds) {
    if (seconds <= 0) return "0m";
    long h = seconds / 3600;
    long m = (seconds % 3600) / 60;
    if (h > 0) return h + "h " + m + "m";
    if (m > 0) return m + "m";
    return seconds + "s";
  }

  private static int duration(View v, int ms) {
    if (!ValueAnimator.areAnimatorsEnabled()) return 0;
    Context ctx = v.getContext();
    return ctx instanceof Main ? ((Main) ctx).ms(ms) : ms;
  }

  private static void spring(View v, boolean pressed) {
    v.animate().cancel();
    boolean dial = v instanceof Md3eCallButton;
    float scale = pressed ? (dial ? .91f : .95f) : 1f;
    float tilt = pressed && dial ? -5f : 0;
    int ms = duration(v, pressed ? 90 : 395);
    if (ms <= 1) {
      v.setScaleX(1); v.setScaleY(1); v.setRotation(0); return;
    }
    v.animate().scaleX(scale).scaleY(scale).rotation(tilt)
        .setInterpolator(pressed ? SMOOTH_DECEL : new android.view.animation.OvershootInterpolator(2.15f))
        .setDuration(ms).start();
  }

  private static void loadCoverAsync(
      Context ctx,
      String uriStr,
      ImageView cover,
      TextView monogram,
      Md3eCallButton callBtn) {
    Bitmap cached = PHOTO_CACHE.get(uriStr);
    Integer cachedTint = TINT_CACHE.get(uriStr);
    if (cached != null) {
      cover.setImageBitmap(cached);
      monogram.setVisibility(View.GONE);
      if (cachedTint != null) {
        callBtn.setTintColor(cachedTint);
      }
      return;
    }
    cover.setTag(uriStr);
    IO.execute(
        () -> {
          Bitmap bmp = decodeHighRes(ctx, uriStr, 1080);
          if (bmp == null) return;
          int tint = extractAccentTint(bmp);
          PHOTO_CACHE.put(uriStr, bmp);
          TINT_CACHE.put(uriStr, tint);
          MAIN.post(
              () -> {
                if (uriStr.equals(cover.getTag())) {
                  cover.setImageBitmap(bmp);
                  monogram.setVisibility(View.GONE);
                  callBtn.setTintColor(tint);
                }
              });
        });
  }

  private static Bitmap decodeHighRes(Context ctx, String uriStr, int maxSize) {
    Bitmap best = null;
    try {
      Uri parsed = Uri.parse(uriStr);
      String s = parsed.toString();
      if (s.contains("com.android.contacts/contacts/")) {
        long contactId = ContentUris.parseId(parsed);
        if (contactId > 0) {
          Uri displayUri =
              Uri.withAppendedPath(
                  ContentUris.withAppendedId(ContactsContract.Contacts.CONTENT_URI, contactId),
                  ContactsContract.Contacts.Photo.DISPLAY_PHOTO);
          best = decodeBitmap(ctx, displayUri, maxSize);
        }
      }
    } catch (Exception ignored) {
    }
    if (best != null) return best;
    return decodeBitmap(ctx, Uri.parse(uriStr), maxSize);
  }

  private static Bitmap decodeBitmap(Context ctx, Uri uri, int maxSize) {
    try {
      if (Build.VERSION.SDK_INT >= 28) {
        ImageDecoder.Source src = ImageDecoder.createSource(ctx.getContentResolver(), uri);
        return ImageDecoder.decodeBitmap(
            src,
            (decoder, info, s) -> {
              int w = info.getSize().getWidth();
              int h = info.getSize().getHeight();
              int max = Math.max(w, h);
              if (max > maxSize && max > 0) {
                float scale = (float) maxSize / max;
                decoder.setTargetSize(
                    Math.max(1, Math.round(w * scale)), Math.max(1, Math.round(h * scale)));
              }
              decoder.setAllocator(ImageDecoder.ALLOCATOR_SOFTWARE);
            });
      }
      try (InputStream is = ctx.getContentResolver().openInputStream(uri)) {
        return BitmapFactory.decodeStream(is);
      }
    } catch (Exception ignored) {
      return null;
    }
  }

  private static int extractAccentTint(Bitmap bmp) {
    int w = bmp.getWidth();
    int h = bmp.getHeight();
    int stepX = Math.max(1, w / 16);
    int stepY = Math.max(1, h / 16);
    float[] hsv = new float[3];
    float bestScore = -1f;
    int bestColor = 0xFFC1C9D1;
    long rSum = 0, gSum = 0, bSum = 0, cnt = 0;

    for (int y = 0; y < h; y += stepY) {
      for (int x = 0; x < w; x += stepX) {
        int px = bmp.getPixel(x, y);
        if (Color.alpha(px) < 128) continue;
        rSum += Color.red(px);
        gSum += Color.green(px);
        bSum += Color.blue(px);
        cnt++;
        Color.colorToHSV(px, hsv);
        float sat = hsv[1];
        float val = hsv[2];
        float score = sat * (1f - Math.abs(val - 0.65f));
        if (sat > 0.20f && val > 0.22f && score > bestScore) {
          bestScore = score;
          bestColor = px;
        }
      }
    }
    if (bestScore < 0f && cnt > 0) {
      bestColor = Color.rgb((int) (rSum / cnt), (int) (gSum / cnt), (int) (bSum / cnt));
    }
    return deriveVibrantTint(bestColor);
  }

  private static int deriveVibrantTint(int color) {
    float[] hsv = new float[3];
    Color.colorToHSV(color, hsv);
    hsv[1] = Math.max(0.28f, Math.min(0.62f, hsv[1] * 0.9f + 0.15f));
    hsv[2] = Math.max(0.78f, Math.min(0.92f, hsv[2] + 0.35f));
    return Color.HSVToColor(hsv);
  }

  private static boolean isLight(int color) {
    double lum =
        0.299 * Color.red(color) + 0.587 * Color.green(color) + 0.114 * Color.blue(color);
    return lum > 150.0;
  }
}
