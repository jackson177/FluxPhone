package app.flux.phone;

final class Artwork {
  static double ratio(int w, int h, int limit) {
    return Math.min(
        1, Math.min(limit / (double) Math.max(w, h), Math.sqrt(5200000d / ((double) w * h))));
  }

  static int avatarPixels(int pixels) {
    return pixels <= 144 ? 192 : pixels <= 270 ? 320 : pixels <= 470 ? 512 : 960;
  }

  static float reveal(float value) {
    return Math.max(0f, Math.min(1f, (value - .08f) / .92f));
  }
}
