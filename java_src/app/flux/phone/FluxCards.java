package app.flux.phone;

import android.animation.ValueAnimator;
import android.app.Activity;
import android.content.ContentUris;
import android.content.Context;
import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import android.graphics.Canvas;
import android.graphics.Color;
import android.graphics.ImageDecoder;
import android.graphics.Matrix;
import android.graphics.Paint;
import android.graphics.Path;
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
 *  1. Favorite people hero carousel (matching Flux Gallery / Flux Notes):
 *     - Tall hero cards (196 dp) with 30 dp corner radius
 *     - Next card peeks as a clean vertical rounded pill on the right
 *     - Smooth, non-bouncing width-morph sliding (zero overshoot, zero zoom)
 *     - High-resolution cover photos (tries display_photo first, up to 1080 px)
 *     - Expressive MD3E scalloped call button tinted from the cover photo with crisp vector phone icon
 *  2. Connected MD3E segmented tabs for the stats strip (Calls | Missed | Talk time):
 *     - Tapping any segment opens the full Statistics view immediately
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
  private static final PathInterpolator SMOOTH_DECEL = new PathInterpolator(0.2f, 0f, 0f, 1f);
  private static int selectedStatsTab = 0;

  private FluxCards() {}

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
   * Builds the Flux Gallery / Flux Notes-style hero carousel of favorite contacts.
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

    int horizPad = dp(activity, 14);
    int cardH = dp(activity, 196);
    int gapPx = count > 1 ? dp(activity, 10) : 0;
    int peekPx = count > 1 ? dp(activity, 58) : 0;

    final int[] paletteFallback = {
      0xFF2B4C3B, 0xFF3E355C, 0xFF4A3429, 0xFF264054, 0xFF4A2B3D, 0xFF2F4547
    };

    final CardEntry[] entries = new CardEntry[count];
    final PeekCarousel carousel = new PeekCarousel(activity, entries, gapPx, peekPx, cardH, horizPad);

    for (int i = 0; i < count; i++) {
      final int idx = i;
      final String name = names.get(i) == null ? "" : names.get(i);
      final String photoUri = photoUris.get(i);
      final Runnable onCall = callActions.get(i);
      final Runnable onOpt = optActions.get(i);

      int fallbackBase = paletteFallback[Math.abs(name.hashCode()) % paletteFallback.length];
      int fallbackTint = deriveVibrantTint(fallbackBase);

      FrameLayout card = new FrameLayout(activity);
      GradientDrawable cardBg = new GradientDrawable();
      cardBg.setCornerRadius(dpf(activity, 30));
      cardBg.setColor(fallbackBase);
      card.setBackground(cardBg);
      card.setClipToOutline(true);

      // 1. Cover photo layer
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
              new int[] {0xB8080A0C, 0x28080A0C, 0x00080A0C}));
      card.addView(
          topScrim,
          new FrameLayout.LayoutParams(
              FrameLayout.LayoutParams.MATCH_PARENT, dp(activity, 82), Gravity.TOP));

      View botScrim = new View(activity);
      botScrim.setBackground(
          new GradientDrawable(
              GradientDrawable.Orientation.BOTTOM_TOP,
              new int[] {0x9E080A0C, 0x00080A0C}));
      card.addView(
          botScrim,
          new FrameLayout.LayoutParams(
              FrameLayout.LayoutParams.MATCH_PARENT, dp(activity, 74), Gravity.BOTTOM));

      // 3. Content overlay container so all overlays fade cleanly when card is peeking
      FrameLayout overlay = new FrameLayout(activity);
      card.addView(
          overlay,
          new FrameLayout.LayoutParams(
              FrameLayout.LayoutParams.MATCH_PARENT, FrameLayout.LayoutParams.MATCH_PARENT));

      // Subtle big initial watermark when there is no photo.
      TextView monogram = new TextView(activity);
      monogram.setText(name.isEmpty() ? "?" : name.substring(0, 1).toUpperCase());
      monogram.setTextColor(0x33FFFFFF);
      monogram.setTextSize(TypedValue.COMPLEX_UNIT_SP, 76);
      monogram.setTypeface(boldFont != null ? boldFont : Typeface.DEFAULT_BOLD);
      FrameLayout.LayoutParams mp =
          new FrameLayout.LayoutParams(
              FrameLayout.LayoutParams.WRAP_CONTENT,
              FrameLayout.LayoutParams.WRAP_CONTENT,
              Gravity.BOTTOM | Gravity.START);
      mp.leftMargin = dp(activity, 20);
      mp.bottomMargin = dp(activity, 4);
      overlay.addView(monogram, mp);

      // Name at top-left
      TextView title = new TextView(activity);
      title.setText(name);
      title.setTextColor(Color.WHITE);
      title.setTextSize(TypedValue.COMPLEX_UNIT_SP, 22);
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
      tp.rightMargin = dp(activity, 68);
      overlay.addView(title, tp);

      // Options button at top-right (frosted dark circle)
      TextView optBtn = new TextView(activity);
      optBtn.setText("\u22EF");
      optBtn.setTextColor(Color.WHITE);
      optBtn.setTextSize(TypedValue.COMPLEX_UNIT_SP, 20);
      optBtn.setGravity(Gravity.CENTER);
      optBtn.setTypeface(Typeface.DEFAULT_BOLD);
      optBtn.setContentDescription("Options for " + name);
      GradientDrawable optBg = new GradientDrawable();
      optBg.setShape(GradientDrawable.OVAL);
      optBg.setColor(0x99121518);
      optBg.setStroke(dp(activity, 1), 0x33FFFFFF);
      optBtn.setBackground(optBg);
      optBtn.setOnClickListener(
          v -> {
            v.performHapticFeedback(3);
            if (onOpt != null) onOpt.run();
          });
      FrameLayout.LayoutParams op =
          new FrameLayout.LayoutParams(dp(activity, 40), dp(activity, 40), Gravity.TOP | Gravity.END);
      op.topMargin = dp(activity, 14);
      op.rightMargin = dp(activity, 14);
      overlay.addView(optBtn, op);

      // Expressive MD3E call button at bottom-right with crisp vector phone handset
      final Md3eCallButton callBtn = new Md3eCallButton(activity, fallbackTint);
      callBtn.setContentDescription("Call " + name);
      callBtn.setOnClickListener(
          v -> {
            v.performHapticFeedback(3);
            pressPulse(v);
            if (onCall != null) onCall.run();
          });
      FrameLayout.LayoutParams bp =
          new FrameLayout.LayoutParams(
              dp(activity, 56), dp(activity, 56), Gravity.BOTTOM | Gravity.END);
      bp.bottomMargin = dp(activity, 14);
      bp.rightMargin = dp(activity, 14);
      overlay.addView(callBtn, bp);

      // Tapping active card places call; tapping peeking card smoothly slides it into view
      card.setOnClickListener(
          v -> {
            if (carousel.getCurrentIndex() == idx) {
              v.performHapticFeedback(3);
              if (onCall != null) onCall.run();
            } else {
              carousel.smoothSelect(idx);
            }
          });

      // Load high-res photo + extract vibrant tint asynchronously
      if (photoUri != null && !photoUri.isEmpty()) {
        loadCoverAsync(activity, photoUri, cover, monogram, callBtn);
      }

      carousel.addView(card);
      entries[i] = new CardEntry(card, cardBg, overlay, topScrim, botScrim, optBtn, callBtn);
    }

    wrap.addView(
        carousel,
        new LinearLayout.LayoutParams(LinearLayout.LayoutParams.MATCH_PARENT, cardH));

    // Animated smooth pill/dot indicator underneath (matches Flux Notes / Flux Gallery)
    if (count > 1) {
      int dotsCount = Math.min(count, 10);
      LinearLayout dotsRow = new LinearLayout(activity);
      dotsRow.setOrientation(LinearLayout.HORIZONTAL);
      dotsRow.setGravity(Gravity.CENTER);
      LinearLayout.LayoutParams dpWrap =
          new LinearLayout.LayoutParams(
              LinearLayout.LayoutParams.MATCH_PARENT, LinearLayout.LayoutParams.WRAP_CONTENT);
      dpWrap.topMargin = dp(activity, 10);
      dpWrap.bottomMargin = dp(activity, 2);
      wrap.addView(dotsRow, dpWrap);

      final View[] dots = new View[dotsCount];
      final int activeW = dp(activity, 24);
      final int idleW = dp(activity, 6);
      final int dotH = dp(activity, 6);

      for (int i = 0; i < dotsCount; i++) {
        View dot = new View(activity);
        GradientDrawable dbg = new GradientDrawable();
        dbg.setCornerRadius(dotH / 2f);
        dbg.setColor(i == 0 ? accentColor : 0x55FFFFFF);
        dot.setBackground(dbg);
        LinearLayout.LayoutParams dlp =
            new LinearLayout.LayoutParams(i == 0 ? activeW : idleW, dotH);
        dlp.leftMargin = dp(activity, 3);
        dlp.rightMargin = dp(activity, 3);
        dotsRow.addView(dot, dlp);
        dots[i] = dot;
      }

      carousel.setPositionListener(
          pos -> {
            float mappedPos = Math.min(pos, dotsCount - 1);
            for (int i = 0; i < dotsCount; i++) {
              float prox = clamp01(1f - Math.abs(i - mappedPos));
              int wantW = Math.round(idleW + (activeW - idleW) * prox);
              ViewGroup.LayoutParams lp = dots[i].getLayoutParams();
              if (lp.width != wantW) {
                lp.width = wantW;
                dots[i].setLayoutParams(lp);
              }
              ((GradientDrawable) dots[i].getBackground())
                  .setColor(blendColor(0x55FFFFFF, accentColor, prox));
            }
          });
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

  private static final class CardEntry {
    final FrameLayout card;
    final GradientDrawable bg;
    final View overlay;
    final View topScrim;
    final View botScrim;
    final View optBtn;
    final View callBtn;

    CardEntry(
        FrameLayout card,
        GradientDrawable bg,
        View overlay,
        View topScrim,
        View botScrim,
        View optBtn,
        View callBtn) {
      this.card = card;
      this.bg = bg;
      this.overlay = overlay;
      this.topScrim = topScrim;
      this.botScrim = botScrim;
      this.optBtn = optBtn;
      this.callBtn = callBtn;
    }
  }

  /**
   * Custom touch-driven hero carousel implementing Flux Gallery / Flux Notes / Flux Files'
   * smooth non-bouncing vertical-pill sneak-peek morph.
   */
  private static final class PeekCarousel extends FrameLayout {
    private final CardEntry[] entries;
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
        Context ctx, CardEntry[] entries, int gapPx, int peekPx, int cardH, int horizPad) {
      super(ctx);
      this.entries = entries;
      this.gapPx = gapPx;
      this.peekPx = peekPx;
      this.cardH = cardH;
      this.horizPad = horizPad;
      this.touchSlop = ViewConfiguration.get(ctx).getScaledTouchSlop();
      this.cornerActive = dpf(ctx, 30);
      this.cornerPeek = dpf(ctx, 28);
      setClipChildren(true);
      setClipToPadding(true);
    }

    int getCurrentIndex() {
      return currentIndex;
    }

    void setPositionListener(PositionListener l) {
      this.listener = l;
    }

    private int usableWidth() {
      return Math.max(1, getWidth() - horizPad * 2);
    }

    private float activeWidth() {
      if (entries.length <= 1) return usableWidth();
      return Math.max(1f, usableWidth() - peekPx - gapPx);
    }

    @Override
    protected void onMeasure(int widthMeasureSpec, int heightMeasureSpec) {
      int w = MeasureSpec.getSize(widthMeasureSpec);
      setMeasuredDimension(w, cardH);
      int avail = Math.max(1, w - horizPad * 2);
      float activeW = entries.length <= 1 ? avail : Math.max(1f, avail - peekPx - gapPx);
      for (int i = 0; i < entries.length; i++) {
        float cw = cardWidthFor(i, activeW, avail);
        int cwInt = Math.max(0, Math.round(cw));
        entries[i].card.measure(
            MeasureSpec.makeMeasureSpec(cwInt, MeasureSpec.EXACTLY),
            MeasureSpec.makeMeasureSpec(cardH, MeasureSpec.EXACTLY));
      }
    }

    @Override
    protected void onLayout(boolean changed, int left, int top, int right, int bottom) {
      applyPositions();
    }

    private float cardWidthFor(int i, float activeW, float totalW) {
      if (entries.length == 1) return totalW;
      float dist = i - position;
      if (dist <= 0f) {
        return activeW * clamp01(1f + dist);
      } else if (dist <= 1f) {
        return activeW * (1f - dist) + peekPx * dist;
      } else if (dist <= 2f) {
        return peekPx * (2f - dist);
      }
      return 0f;
    }

    private void applyPositions() {
      int w = getWidth();
      if (w <= 0) return;
      float totalW = Math.max(1f, w - horizPad * 2);
      float activeW = entries.length <= 1 ? totalW : Math.max(1f, totalW - peekPx - gapPx);
      float x = horizPad;

      for (int i = 0; i < entries.length; i++) {
        CardEntry e = entries[i];
        float dist = i - position;
        float cw = cardWidthFor(i, activeW, totalW);
        int cwInt = Math.round(cw);
        if (cwInt <= 2) {
          e.card.setVisibility(View.INVISIBLE);
          continue;
        }
        e.card.setVisibility(View.VISIBLE);

        // Re-measure only if card width changed so text/images crop cleanly without stretching or zoom
        if (e.card.getMeasuredWidth() != cwInt || e.card.getMeasuredHeight() != cardH) {
          e.card.measure(
              MeasureSpec.makeMeasureSpec(cwInt, MeasureSpec.EXACTLY),
              MeasureSpec.makeMeasureSpec(cardH, MeasureSpec.EXACTLY));
        }
        int xInt = Math.round(x);
        e.card.layout(xInt, 0, xInt + cwInt, cardH);

        // Smooth corner transition between active card (30 dp) and vertical peek pill (28 dp)
        float peekFrac = clamp01(Math.abs(dist));
        e.bg.setCornerRadius(cornerActive + (cornerPeek - cornerActive) * peekFrac);

        // Smoothly fade overlays & scrims as the card narrows into a vertical peek pill
        float alpha = clamp01(1f - Math.abs(dist) * 1.45f);
        e.overlay.setAlpha(alpha);
        e.topScrim.setAlpha(alpha);
        e.botScrim.setAlpha(alpha);
        boolean interactive = alpha > 0.35f;
        e.optBtn.setEnabled(interactive);
        e.callBtn.setEnabled(interactive);

        float weightFrac =
            entries.length == 1
                ? 1f
                : (dist >= -1f && dist <= 0f
                    ? clamp01(1f + dist)
                    : (dist > 0f && dist <= 1f ? 1f : (dist > 1f && dist <= 2f ? clamp01(2f - dist) : 0f)));
        float gapAfter = 0f;
        if (i < entries.length - 1 && weightFrac > 0.05f) {
          gapAfter =
              gapPx * ((dist >= -1f && dist <= 1f) ? 1f : clamp01(2f - dist));
        }
        x += cw + gapAfter;
      }

      if (listener != null) {
        listener.onPosition(position);
      }
    }

    void smoothSelect(int target) {
      int clamped = Math.max(0, Math.min(entries.length - 1, target));
      currentIndex = clamped;
      if (animator != null) {
        animator.cancel();
      }
      float start = position;
      float delta = Math.abs(clamped - start);
      long dur = Math.max(200L, Math.min(340L, Math.round(240f + delta * 100f)));
      animator = ValueAnimator.ofFloat(start, clamped);
      animator.setDuration(dur);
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
        if (Math.abs(dx) > touchSlop && Math.abs(dx) > Math.abs(dy) * 1.15f) {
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
        // Subtle clamp at edges — no rubber-band bounce
        if (raw < 0f) {
          position = Math.max(-0.06f, raw * 0.15f);
        } else if (raw > maxIdx) {
          position = Math.min(maxIdx + 0.06f, maxIdx + (raw - maxIdx) * 0.15f);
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
        if (vx < -450f || moved > 0.18f) {
          target = Math.min(entries.length - 1, currentIndex + 1);
        } else if (vx > 450f || moved < -0.18f) {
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
   * Expressive MD3E scalloped cookie/squircle button tinted from the contact photo,
   * with a crisp vector-drawn Material 3 phone handset centered inside.
   */
  private static final class Md3eCallButton extends View {
    private final Paint bgPaint = new Paint(Paint.ANTI_ALIAS_FLAG);
    private final Paint iconPaint = new Paint(Paint.ANTI_ALIAS_FLAG);
    private final Path shapePath = new Path();
    private final Path phonePath = new Path();
    private int tintColor;

    Md3eCallButton(Context ctx, int initialTint) {
      super(ctx);
      this.tintColor = initialTint;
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
      bgPaint.setColor(tintColor);
      iconPaint.setColor(isLight(tintColor) ? 0xFF131619 : Color.WHITE);
    }

    @Override
    protected void onSizeChanged(int w, int h, int oldw, int oldh) {
      super.onSizeChanged(w, h, oldw, oldh);
      buildScallopedSquircle(w, h);
      buildPhonePath(w, h);
    }

    private void buildScallopedSquircle(int w, int h) {
      shapePath.reset();
      float cx = w * 0.5f;
      float cy = h * 0.5f;
      float baseR = Math.min(w, h) * 0.455f;
      int steps = 96;
      int lobes = 8; // 8-lobe MD3E expressive cookie silhouette
      float amp = 0.055f;
      for (int i = 0; i <= steps; i++) {
        double angle = (i * 2.0 * Math.PI) / steps;
        double r = baseR * (1.0 + amp * Math.cos(lobes * angle));
        float px = cx + (float) (r * Math.cos(angle));
        float py = cy + (float) (r * Math.sin(angle));
        if (i == 0) {
          shapePath.moveTo(px, py);
        } else {
          shapePath.lineTo(px, py);
        }
      }
      shapePath.close();
    }

    private void buildPhonePath(int w, int h) {
      phonePath.reset();
      // Standard Material 3 filled rounded phone handset (24x24 viewBox)
      phonePath.moveTo(19.23f, 15.26f);
      phonePath.lineTo(16.69f, 14.97f);
      phonePath.cubicTo(16.08f, 14.90f, 15.48f, 15.11f, 15.05f, 15.54f);
      phonePath.lineTo(13.21f, 17.38f);
      phonePath.cubicTo(10.38f, 15.94f, 8.06f, 13.63f, 6.62f, 10.79f);
      phonePath.lineTo(8.47f, 8.94f);
      phonePath.cubicTo(8.90f, 8.51f, 9.11f, 7.91f, 9.04f, 7.30f);
      phonePath.lineTo(8.75f, 4.78f);
      phonePath.cubicTo(8.63f, 3.77f, 7.78f, 3.01f, 6.76f, 3.01f);
      phonePath.lineTo(5.03f, 3.01f);
      phonePath.cubicTo(3.90f, 3.01f, 2.96f, 3.95f, 3.03f, 5.08f);
      phonePath.cubicTo(3.56f, 13.62f, 10.39f, 20.44f, 18.92f, 20.97f);
      phonePath.cubicTo(20.05f, 21.04f, 20.99f, 20.10f, 20.99f, 18.97f);
      phonePath.lineTo(20.99f, 17.24f);
      phonePath.cubicTo(21.00f, 16.23f, 20.24f, 15.38f, 19.23f, 15.26f);
      phonePath.close();

      float targetSize = Math.min(w, h) * 0.43f;
      float scale = targetSize / 24f;
      Matrix m = new Matrix();
      m.postScale(scale, scale);
      m.postTranslate((w - targetSize) * 0.5f, (h - targetSize) * 0.5f);
      phonePath.transform(m);
    }

    @Override
    protected void onDraw(Canvas canvas) {
      canvas.drawPath(shapePath, bgPaint);
      canvas.drawPath(phonePath, iconPaint);
    }
  }

  /**
   * Builds connected MD3E segmented tabs for the stats strip (Calls | Missed | Talk time).
   * Tapping any segment opens the dedicated Statistics view immediately.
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

    final LinearLayout[] segs = new LinearLayout[3];
    final TextView[] valViews = new TextView[3];
    final TextView[] lblViews = new TextView[3];

    float outerR = dp(activity, 24);
    float innerR = dp(activity, 8);

    for (int i = 0; i < 3; i++) {
      final int idx = i;
      LinearLayout seg = new LinearLayout(activity);
      seg.setOrientation(LinearLayout.VERTICAL);
      seg.setGravity(Gravity.CENTER);
      LinearLayout.LayoutParams sp =
          new LinearLayout.LayoutParams(0, dp(activity, 52), idx == selectedStatsTab ? 1.18f : 1f);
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
      seg.setBackground(sbg);

      TextView tvVal = new TextView(activity);
      tvVal.setText(values[i]);
      tvVal.setTextSize(TypedValue.COMPLEX_UNIT_SP, 15);
      tvVal.setTypeface(boldFont != null ? boldFont : Typeface.DEFAULT_BOLD);
      tvVal.setSingleLine(true);
      tvVal.setGravity(Gravity.CENTER);
      seg.addView(tvVal);

      TextView tvLbl = new TextView(activity);
      tvLbl.setText(labels[i]);
      tvLbl.setTextSize(TypedValue.COMPLEX_UNIT_SP, 11);
      tvLbl.setTypeface(regularFont != null ? regularFont : Typeface.DEFAULT);
      tvLbl.setSingleLine(true);
      tvLbl.setGravity(Gravity.CENTER);
      seg.addView(tvLbl);

      seg.setOnClickListener(
          v -> {
            v.performHapticFeedback(3);
            selectedStatsTab = idx;
            paintStatsTabs(
                segs, valViews, lblViews, softColor, fgColor, dimColor, accentColor, onAccentColor);
            if (onOpenFullStats != null) onOpenFullStats.run();
          });

      segs[i] = seg;
      valViews[i] = tvVal;
      lblViews[i] = tvLbl;
      outer.addView(seg);
    }

    paintStatsTabs(segs, valViews, lblViews, softColor, fgColor, dimColor, accentColor, onAccentColor);
    return outer;
  }

  private static void paintStatsTabs(
      LinearLayout[] segs,
      TextView[] vals,
      TextView[] lbls,
      int softColor,
      int fgColor,
      int dimColor,
      int accentColor,
      int onAccentColor) {
    for (int i = 0; i < segs.length; i++) {
      boolean active = i == selectedStatsTab;
      ((GradientDrawable) segs[i].getBackground()).setColor(active ? accentColor : softColor);
      vals[i].setTextColor(active ? onAccentColor : fgColor);
      lbls[i].setTextColor(active ? (onAccentColor & 0x00FFFFFF) | 0xCC000000 : dimColor);
      LinearLayout.LayoutParams lp = (LinearLayout.LayoutParams) segs[i].getLayoutParams();
      lp.weight = active ? 1.18f : 1f;
      segs[i].setLayoutParams(lp);
    }
  }

  /**
   * Styles the search bar's left search icon with the Flux Notes pill background
   * (22 dp outer corners, 12 dp inner corners, dynamic accent fill).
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

  private static void pressPulse(View v) {
    v.animate().cancel();
    v.setScaleX(0.93f);
    v.setScaleY(0.93f);
    v.animate()
        .scaleX(1f)
        .scaleY(1f)
        .setDuration(180)
        .setInterpolator(new DecelerateInterpolator())
        .start();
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
    // Prefer full-res display_photo when URI references a ContactsContract contact photo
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
