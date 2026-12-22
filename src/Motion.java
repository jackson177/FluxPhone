package app.flux.phone;

import android.animation.*;
import android.graphics.*;
import android.view.*;
import android.view.animation.Interpolator;
import android.widget.*;

final class Motion {
  static final Interpolator spring = Travel::spring;
  static final Interpolator fast =
      new android.view.animation.PathInterpolator(.16f, .78f, .24f, 1f);

  static class Signal extends View {
    Paint ink = new Paint(Paint.ANTI_ALIAS_FLAG);
    boolean waves;
    int count;
    Monogram target;

    Signal(Base owner, Monogram target) {
      this(owner, true);
      this.target = target;
    }

    float phase;
    ValueAnimator pulse;

    Signal(Base b, boolean rings) {
      super(b);
      waves = rings;
      count = b.prefs.getInt("rings", 3);
      ink.setColor(b.accent);
      ink.setStrokeCap(Paint.Cap.ROUND);
      ink.setStyle(Paint.Style.STROKE);
      ink.setStrokeWidth(b.d(rings ? b.prefs.getInt("stroke", 16) / 10f : 2.4f));
      pulse = ValueAnimator.ofFloat(0, 1);
      pulse.setInterpolator(new android.view.animation.LinearInterpolator());
      pulse.setDuration(b.ms(rings ? b.prefs.getInt("period", 2100) : 1250));
      pulse.setRepeatCount(-1);
      pulse.addUpdateListener(
          a -> {
            phase = (float) a.getAnimatedValue();
            invalidate();
          });
    }

    public void onVisibilityAggregated(boolean visible) {
      super.onVisibilityAggregated(visible);
      if (pulse == null) return;
      if (visible && ValueAnimator.areAnimatorsEnabled()) {
        if (!pulse.isStarted()) pulse.start();
      } else pulse.cancel();
    }

    protected void onDetachedFromWindow() {
      pulse.cancel();
      super.onDetachedFromWindow();
    }

    protected void onDraw(Canvas c) {
      float x = getWidth() * .5f, y = getHeight() * .5f;
      if (waves) {
        for (int i = 0; i < count; i++) {
          float t = (phase + i / (float) count) % 1;
          ink.setAlpha((int) (130 * (1 - t)));
          if (target == null || target.getWidth() == 0) continue;
          float radius = target.getWidth() * .5f;
          float scale = 1 + (.12f + .84f * t) * (Math.min(x, y) - radius) / radius;
          c.save();
          c.translate(x, y);
          c.scale(scale, scale);
          c.translate(-radius, -target.getHeight() * .5f);
          c.drawPath(target.mask, ink);
          c.restore();
        }
      } else
        for (int i = 0; i < 5; i++) {
          float dx = (i + 1) * x / 3;
          float length =
              y * (.17f + .58f * (float) Math.abs(Math.sin(phase * Math.PI * 2 + i * .92)));
          c.drawLine(dx, y - length, dx, y + length, ink);
        }
    }
  }

  static class Key extends LinearLayout {
    final Base app;
    float pressedAmount;
    ValueAnimator motion;
    final android.graphics.drawable.GradientDrawable color;

    Key(Base app) {
      super(app);
      this.app = app;
      setOrientation(VERTICAL);
      setGravity(Gravity.CENTER);
      color = app.shape(app.SOFT, 48);
      setBackground(color);
    }

    protected void dispatchSetPressed(boolean pressed) {
      super.dispatchSetPressed(pressed);
      if (color == null) return;
      if (motion != null) motion.cancel();
      motion = ValueAnimator.ofFloat(pressedAmount, pressed ? 1 : 0);
      motion.setDuration(pressed ? 65 : 145);
      motion.setInterpolator(pressed ? fast : spring);
      motion.addUpdateListener(
          a -> {
            pressedAmount = (float) a.getAnimatedValue();
            color.setCornerRadius(getHeight() * (.5f - .24f * pressedAmount));
            color.setColor(Base.tone(app.SOFT, app.accent, .34f * Math.max(0, pressedAmount)));
          });
      motion.start();
    }
  }

  static class Edge extends View {
    Paint paint = new Paint(Paint.ANTI_ALIAS_FLAG);
    ValueAnimator anim;
    float width;

    Edge(Base b) {
      super(b);
      width = b.d(4);
      paint.setColor(b.accent);
      paint.setStyle(Paint.Style.STROKE);
      paint.setStrokeWidth(width);
      anim = ValueAnimator.ofFloat(.25f, 1, .25f);
      anim.setDuration(b.ms(2400));
      anim.setRepeatCount(-1);
      anim.addUpdateListener(
          a -> {
            setAlpha((float) a.getAnimatedValue());
          });
    }

    protected void onAttachedToWindow() {
      super.onAttachedToWindow();
      if (ValueAnimator.areAnimatorsEnabled()) anim.start();
    }

    protected void onDetachedFromWindow() {
      anim.cancel();
      super.onDetachedFromWindow();
    }

    protected void onDraw(Canvas c) {
      float r = width * 7;
      c.drawRoundRect(
          width / 2, width / 2, getWidth() - width / 2, getHeight() - width / 2, r, r, paint);
    }
  }
}
