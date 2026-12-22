package app.flux.phone;

import android.graphics.*;
import android.widget.TextView;
import java.util.Locale;

final class Monogram extends TextView {
  static final String[] styles = {
    "Circle", "Rounded square", "Flower", "Cookie", "Diamond", "Oval", "Mix", "Squircle"
  };
  static final int[] colors = {
    0xffbdd3e9, 0xffb5dbca, 0xffd1c2ea, 0xffefc3bc, 0xffe7d3a9, 0xffbcdadf
  };
  final Path mask = new Path();
  final Paint wash = new Paint(Paint.ANTI_ALIAS_FLAG);
  final int style;
  Bitmap face;
  final Paint filter = new Paint(Paint.FILTER_BITMAP_FLAG | Paint.ANTI_ALIAS_FLAG);

  Monogram(Base owner, String name, int size, int selection) {
    super(owner);
    String s = name == null ? "" : name.trim();
    int seed = s.toLowerCase(Locale.ROOT).hashCode() & 0x7fffffff;
    style = selection == 6 ? seed % 6 : selection;
    int ink = colors[seed % colors.length];
    wash.setColor(ink);
    wash.setAlpha(43);
    boolean letter = !s.isEmpty() && Character.isLetterOrDigit(s.codePointAt(0));
    setText(
        letter ? new String(Character.toChars(Character.toUpperCase(s.codePointAt(0)))) : "\ue7fd");
    setTextColor(ink);
    setGravity(17);
    setIncludeFontPadding(false);
    setTypeface(letter ? owner.bold : owner.icons);
    setTextSize(android.util.TypedValue.COMPLEX_UNIT_DIP, size * .43f);
  }

  void show(Bitmap b) {
    face = b;
    invalidate();
  }

  protected void onSizeChanged(int w, int h, int ow, int oh) {
    super.onSizeChanged(w, h, ow, oh);
    float x = w / 2f, y = h / 2f, r = Math.min(x, y);
    mask.reset();
    if (style == 0) mask.addCircle(x, y, r, Path.Direction.CW);
    else if (style == 1) mask.addRoundRect(0, 0, w, h, r * .58f, r * .58f, Path.Direction.CW);
    else if (style == 4) {
      float a = r * .805f;
      mask.addRoundRect(x - a, y - a, x + a, y + a, r * .5f, r * .5f, Path.Direction.CW);
      Matrix m = new Matrix();
      m.setRotate(45, x, y);
      mask.transform(m);
    } else if (style == 5) {
      mask.addOval(0, y - r * .79f, w, y + r * .79f, Path.Direction.CW);
      Matrix m = new Matrix();
      m.setRotate(-35, x, y);
      mask.transform(m);
    } else if (style == 7) {
      for (int j = 0; j < 240; j++) {
        double a = j * Math.PI / 120;
        double px = Math.cos(a), py = Math.sin(a);
        float k = (float) (r / Math.pow(px * px * px * px + py * py * py * py, .25));
        float u = x + k * (float) px, v = y + k * (float) py;
        if (j == 0) mask.moveTo(u, v);
        else mask.lineTo(u, v);
      }
      mask.close();
    } else {
      for (int j = 0; j < 240; j++) {
        double angle = j * Math.PI / 120;
        double distance =
            r * (style == 2 ? .89 + .11 * Math.cos(6 * angle) : .945 + .055 * Math.cos(10 * angle));
        float px = x + (float) (distance * Math.cos(angle)),
            py = y + (float) (distance * Math.sin(angle));
        if (j == 0) mask.moveTo(px, py);
        else mask.lineTo(px, py);
      }
      mask.close();
    }
  }

  protected void onDraw(Canvas c) {
    if (face == null) {
      c.drawPath(mask, wash);
      super.onDraw(c);
      return;
    }
    c.save();
    c.clipPath(mask);
    float k =
        Math.max(getWidth() / (float) face.getWidth(), getHeight() / (float) face.getHeight());
    float a = face.getWidth() * k, b = face.getHeight() * k;
    c.translate((getWidth() - a) / 2, (getHeight() - b) / 2);
    c.scale(k, k);
    c.drawBitmap(face, 0, 0, filter);
    c.restore();
  }
}
