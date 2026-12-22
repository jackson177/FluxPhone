package app.flux.phone;

import android.graphics.*;

final class Sample {
  static Bitmap scene() {
    Bitmap picture = Bitmap.createBitmap(1080, 2340, Bitmap.Config.ARGB_8888);
    Canvas c = new Canvas(picture);
    Paint p = new Paint(Paint.ANTI_ALIAS_FLAG);
    p.setShader(
        new LinearGradient(
            0,
            0,
            0,
            2260,
            new int[] {0xff172445, 0xff695e92, 0xffffa579, 0xff413f74, 0xff102643},
            new float[] {0, .32f, .51f, .63f, 1},
            Shader.TileMode.CLAMP));
    c.drawPaint(p);
    p.setShader(null);
    java.util.Random rand = new java.util.Random(78);
    for (int i = 0; i < 74; i++) {
      p.setColor(0x99fff5e3);
      c.drawCircle(rand.nextInt(1080), rand.nextInt(800), rand.nextFloat() * 2.2f + .7f, p);
    }
    p.setColor(0xffffe3ae);
    c.drawCircle(700, 1060, 163, p);
    int[] colors = {0xffbd7180, 0xff844e75, 0xff493e68, 0xff282e53};
    for (int level = 0; level < 4; level++) {
      Path hill = new Path();
      hill.moveTo(0, 1500);
      for (int x = 0; x <= 1080; x += 6) {
        float u = x / 1080f;
        float height =
            (float)
                (1000
                    + level * 87
                    + Math.sin(u * 6 + level * .7) * 95
                    + Math.cos(u * 14.2 - level) * 38
                    + Math.sin(u * 34 + level) * 9
                    + rand.nextFloat() * 3);
        hill.lineTo(x, height);
      }
      hill.lineTo(1080, 1500);
      hill.close();
      p.setColor(colors[level]);
      c.drawPath(hill, p);
    }
    p.setShader(
        new LinearGradient(0, 1340, 0, 2140, 0xffb6859b, 0xff102847, Shader.TileMode.CLAMP));
    c.drawRect(0, 1340, 1080, 2340, p);
    p.setShader(null);
    p.setStrokeCap(Paint.Cap.ROUND);
    for (int i = 0; i < 175; i++) {
      float t = rand.nextFloat(),
          x = 700 + (rand.nextFloat() - .5f) * (90 + 320 * t),
          y = 1345 + t * 600;
      p.setColor(0x70ffcca5);
      p.setStrokeWidth(1 + rand.nextFloat() * 5);
      c.drawLine(x, y, x + rand.nextFloat() * 58, y, p);
    }
    Path shore = new Path();
    shore.moveTo(0, 1150);
    shore.cubicTo(330, 1440, 230, 1490, 720, 1690);
    shore.lineTo(0, 1690);
    shore.close();
    p.setColor(0xff202f4e);
    c.drawPath(shore, p);
    shore.reset();
    shore.moveTo(1080, 1470);
    shore.cubicTo(835, 1830, 300, 1680, 0, 2100);
    shore.lineTo(0, 2340);
    shore.lineTo(1080, 2340);
    shore.close();
    p.setColor(0xff111e36);
    c.drawPath(shore, p);
    return picture;
  }
}
