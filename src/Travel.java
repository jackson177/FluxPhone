package app.flux.phone;

final class Travel {
  static int favoriteWidth(int width, int minimum) {
    return width / Math.max(1, Math.min(4, width / minimum));
  }

  static float spring(float x) {
    if (x <= 0) return 0;
    if (x >= 1) return 1;
    double t = x * 6.4;
    return (float) (1 - Math.exp(-t) * (Math.cos(t) + Math.sin(t)));
  }

  static int keyHeight(int screenDp) {
    return Math.max(48, Math.min(62, (screenDp - 440) / 4));
  }

  static float sheetOffset(float fraction) {
    return 1 - fraction;
  }

  static float portraitScale(int available, int covered, int size) {
    return Math.min(1f, Math.max(0, available - covered) / (float) Math.max(1, size));
  }
}
