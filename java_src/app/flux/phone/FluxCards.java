package app.flux.phone;

import android.app.Activity;
import android.content.Context;
import android.content.SharedPreferences;
import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import android.graphics.Color;
import android.graphics.ImageDecoder;
import android.graphics.Typeface;
import android.graphics.drawable.GradientDrawable;
import android.net.Uri;
import android.os.Build;
import android.os.Handler;
import android.os.Looper;
import android.text.TextUtils;
import android.util.LruCache;
import android.util.TypedValue;
import android.view.Gravity;
import android.view.View;
import android.view.ViewGroup;
import android.view.animation.OvershootInterpolator;
import android.widget.FrameLayout;
import android.widget.HorizontalScrollView;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.TextView;
import java.io.InputStream;
import java.util.List;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.Executors;

/**
 * Pure Android-SDK UI builder for Flux Phone's MD3E upgrade:
 *  1. Favorite people hero carousel (Flux Notes / Flux Gallery / Flux Play card style):
 *     - Top-left bold name
 *     - Top-right frosted options button (...)
 *     - Full-bleed cover photo with subtle gradient scrim (or tonal fallback)
 *     - Bottom-right call button dynamically tinted from the person's cover photo
 *     - Animated dot/pill indicator underneath
 *  2. Connected MD3E segmented tabs for the stats strip (Calls | Missed | Talk time).
 */
public final class FluxCards {
  private static final ExecutorService IO = Executors.newFixedThreadPool(2);
  private static final Handler MAIN = new Handler(Looper.getMainLooper());
  private static final LruCache<String, Bitmap> PHOTO_CACHE =
      new LruCache<String, Bitmap>(8 * 1024) {
        @Override
        protected int sizeOf(String key, Bitmap value) {
          return value.getByteCount() / 1024;
        }
      };
  private static final LruCache<String, Integer> TINT_CACHE = new LruCache<>(64);
  private static int selectedStatsTab = 0;

  private FluxCards() {}

  private static int dp(Context ctx, float v) {
    return Math.round(v * ctx.getResources().getDisplayMetrics().density);
  }

  /**
   * Builds the Flux Notes-style hero carousel of favorite contacts.
   *
   * @param names       display names
   * @param photoUris   contact photo URI strings (nullable / empty)
   * @param callActions Runnable per favorite to place the call
   * @param optActions  Runnable per favorite to open contact details/options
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
    int horizPad = dp(activity, 14);
    int gap = dp(activity, 10);
    int peek = count > 1 ? dp(activity, 52) : 0;
    int cardW = Math.max(dp(activity, 200), screenW - horizPad * 2 - peek - (count > 1 ? gap : 0));
    int cardH = dp(activity, 168);

    HorizontalScrollView scroller = new HorizontalScrollView(activity);
    scroller.setHorizontalScrollBarEnabled(false);
    scroller.setOverScrollMode(View.OVER_SCROLL_NEVER);
    scroller.setClipToPadding(false);
    scroller.setPadding(horizPad, 0, horizPad, 0);

    LinearLayout row = new LinearLayout(activity);
    row.setOrientation(LinearLayout.HORIZONTAL);
    row.setGravity(Gravity.CENTER_VERTICAL);
    scroller.addView(
        row,
        new ViewGroup.LayoutParams(
            ViewGroup.LayoutParams.WRAP_CONTENT, ViewGroup.LayoutParams.WRAP_CONTENT));

    final int[] paletteFallback = {
      0xFF2B4C3B, 0xFF3E355C, 0xFF4A3429, 0xFF264054, 0xFF4A2B3D, 0xFF2F4547
    };

    for (int i = 0; i < count; i++) {
      final String name = names.get(i) == null ? "" : names.get(i);
      final String photoUri = photoUris.get(i);
      final Runnable onCall = callActions.get(i);
      final Runnable onOpt = optActions.get(i);

      int fallbackBase = paletteFallback[Math.abs(name.hashCode()) % paletteFallback.length];
      int fallbackTint = deriveVibrantTint(fallbackBase);

      FrameLayout card = new FrameLayout(activity);
      LinearLayout.LayoutParams cp = new LinearLayout.LayoutParams(cardW, cardH);
      if (i < count - 1) {
        cp.rightMargin = gap;
      }
      card.setLayoutParams(cp);

      GradientDrawable cardBg = new GradientDrawable();
      cardBg.setCornerRadius(dp(activity, 28));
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
              new int[] {0xB3080A0C, 0x22080A0C, 0x00080A0C}));
      card.addView(
          topScrim,
          new FrameLayout.LayoutParams(
              FrameLayout.LayoutParams.MATCH_PARENT, dp(activity, 74), Gravity.TOP));

      View botScrim = new View(activity);
      botScrim.setBackground(
          new GradientDrawable(
              GradientDrawable.Orientation.BOTTOM_TOP,
              new int[] {0x99080A0C, 0x00080A0C}));
      card.addView(
          botScrim,
          new FrameLayout.LayoutParams(
              FrameLayout.LayoutParams.MATCH_PARENT, dp(activity, 68), Gravity.BOTTOM));

      // 3. Name at top-left
      TextView title = new TextView(activity);
      title.setText(name);
      title.setTextColor(Color.WHITE);
      title.setTextSize(TypedValue.COMPLEX_UNIT_SP, 21);
      title.setTypeface(boldFont != null ? boldFont : Typeface.DEFAULT_BOLD);
      title.setSingleLine(true);
      title.setEllipsize(TextUtils.TruncateAt.END);
      FrameLayout.LayoutParams tp =
          new FrameLayout.LayoutParams(
              FrameLayout.LayoutParams.MATCH_PARENT,
              FrameLayout.LayoutParams.WRAP_CONTENT,
              Gravity.TOP | Gravity.START);
      tp.leftMargin = dp(activity, 18);
      tp.topMargin = dp(activity, 16);
      tp.rightMargin = dp(activity, 64);
      card.addView(title, tp);

      // 4. Options button at top-right (frosted dark circle)
      TextView optBtn = new TextView(activity);
      optBtn.setText("\u22EF"); // ⋯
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
          new FrameLayout.LayoutParams(dp(activity, 38), dp(activity, 38), Gravity.TOP | Gravity.END);
      op.topMargin = dp(activity, 12);
      op.rightMargin = dp(activity, 12);
      card.addView(optBtn, op);

      // 5. Call button at bottom-right (dynamically tinted from cover photo!)
      TextView callBtn = new TextView(activity);
      if (iconFont != null) {
        callBtn.setTypeface(iconFont);
        callBtn.setText(String.valueOf((char) 0xe0b0)); // phone icon
      } else {
        callBtn.setText("\u260E");
      }
      callBtn.setTextSize(TypedValue.COMPLEX_UNIT_SP, 21);
      callBtn.setGravity(Gravity.CENTER);
      callBtn.setContentDescription("Call " + name);

      GradientDrawable callBg = new GradientDrawable();
      callBg.setCornerRadius(dp(activity, 15));
      callBg.setColor(fallbackTint);
      callBtn.setBackground(callBg);
      callBtn.setTextColor(isLight(fallbackTint) ? 0xFF121518 : Color.WHITE);
      callBtn.setOnClickListener(
          v -> {
            v.performHapticFeedback(3);
            bounce(v);
            if (onCall != null) onCall.run();
          });
      FrameLayout.LayoutParams bp =
          new FrameLayout.LayoutParams(
              dp(activity, 48), dp(activity, 48), Gravity.BOTTOM | Gravity.END);
      bp.bottomMargin = dp(activity, 14);
      bp.rightMargin = dp(activity, 14);
      card.addView(callBtn, bp);

      // Tapping anywhere on the card places the call.
      card.setOnClickListener(
          v -> {
            v.performHapticFeedback(3);
            if (onCall != null) onCall.run();
          });

      // Subtle big initial watermark when there is no photo.
      TextView monogram = new TextView(activity);
      monogram.setText(name.isEmpty() ? "?" : name.substring(0, 1).toUpperCase());
      monogram.setTextColor(0x33FFFFFF);
      monogram.setTextSize(TypedValue.COMPLEX_UNIT_SP, 68);
      monogram.setTypeface(boldFont != null ? boldFont : Typeface.DEFAULT_BOLD);
      FrameLayout.LayoutParams mp =
          new FrameLayout.LayoutParams(
              FrameLayout.LayoutParams.WRAP_CONTENT,
              FrameLayout.LayoutParams.WRAP_CONTENT,
              Gravity.BOTTOM | Gravity.START);
      mp.leftMargin = dp(activity, 18);
      mp.bottomMargin = dp(activity, 2);
      card.addView(monogram, mp);

      // Load photo + extract tint asynchronously.
      if (photoUri != null && !photoUri.isEmpty()) {
        loadCoverAsync(activity, photoUri, cover, monogram, callBg, callBtn);
      }

      row.addView(card);
    }

    wrap.addView(
        scroller,
        new LinearLayout.LayoutParams(
            LinearLayout.LayoutParams.MATCH_PARENT, LinearLayout.LayoutParams.WRAP_CONTENT));

    // 6. Animated dot/pill indicator underneath (like Flux Notes / Flux Gallery)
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
      final int activeW = dp(activity, 22);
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

      final int step = cardW + gap;
      scroller.setOnScrollChangeListener(
          (v, scrollX, scrollY, oldScrollX, oldScrollY) -> {
            int idx = Math.max(0, Math.min(dotsCount - 1, Math.round((float) scrollX / step)));
            for (int i = 0; i < dotsCount; i++) {
              boolean active = i == idx;
              ViewGroup.LayoutParams lp = dots[i].getLayoutParams();
              int wantW = active ? activeW : idleW;
              if (lp.width != wantW) {
                lp.width = wantW;
                dots[i].setLayoutParams(lp);
              }
              ((GradientDrawable) dots[i].getBackground())
                  .setColor(active ? accentColor : 0x55FFFFFF);
            }
          });
    }

    return wrap;
  }

  /**
   * Builds connected MD3E segmented tabs for the stats strip (Calls | Missed | Talk time),
   * matching Flux Notes' top filter tabs (All | Notes | Lists | Starred) and Flux Gallery.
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
            if (selectedStatsTab == idx) {
              if (onOpenFullStats != null) onOpenFullStats.run();
            } else {
              selectedStatsTab = idx;
              paintStatsTabs(segs, valViews, lblViews, softColor, fgColor, dimColor, accentColor, onAccentColor);
              bounce(v);
            }
          });
      seg.setOnLongClickListener(
          v -> {
            if (onOpenFullStats != null) onOpenFullStats.run();
            return true;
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
  public static void styleSearchLeftIcon(Context ctx, TextView iconBtn, int accentColor, int onAccentColor) {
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
  public static void styleSearchVoiceButton(Context ctx, TextView voiceBtn, int fgColor, int ignored) {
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

  private static void bounce(View v) {
    v.animate().cancel();
    v.setScaleX(0.92f);
    v.setScaleY(0.92f);
    v.animate()
        .scaleX(1f)
        .scaleY(1f)
        .setDuration(220)
        .setInterpolator(new OvershootInterpolator(1.6f))
        .start();
  }

  private static void loadCoverAsync(
      Context ctx,
      String uriStr,
      ImageView cover,
      TextView monogram,
      GradientDrawable callBg,
      TextView callBtn) {
    Bitmap cached = PHOTO_CACHE.get(uriStr);
    Integer cachedTint = TINT_CACHE.get(uriStr);
    if (cached != null) {
      cover.setImageBitmap(cached);
      monogram.setVisibility(View.GONE);
      if (cachedTint != null) {
        callBg.setColor(cachedTint);
        callBtn.setTextColor(isLight(cachedTint) ? 0xFF121518 : Color.WHITE);
      }
      return;
    }
    cover.setTag(uriStr);
    IO.execute(
        () -> {
          Bitmap bmp = decodeBitmap(ctx, uriStr, 540);
          if (bmp == null) return;
          int tint = extractAccentTint(bmp);
          PHOTO_CACHE.put(uriStr, bmp);
          TINT_CACHE.put(uriStr, tint);
          MAIN.post(
              () -> {
                if (uriStr.equals(cover.getTag())) {
                  cover.setImageBitmap(bmp);
                  monogram.setVisibility(View.GONE);
                  callBg.setColor(tint);
                  callBtn.setTextColor(isLight(tint) ? 0xFF121518 : Color.WHITE);
                }
              });
        });
  }

  private static Bitmap decodeBitmap(Context ctx, String uriStr, int maxSize) {
    try {
      Uri uri = Uri.parse(uriStr);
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

  /**
   * Samples the cover photo on a coarse grid and returns a vibrant MD3E-friendly tint
   * color (used for the card's call button).
   */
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
        // Prefer vivid, mid-bright tones for an expressive tint.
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
