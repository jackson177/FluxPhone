package app.flux.phone;

final class Ring {
  static final String[] names = {"Tap buttons", "Slide right", "Two-way slide", "Swipe up"};
  static final String[] hints = {
    "Tap to decline or answer",
    "Slide right to answer",
    "Left to decline • Right to answer",
    "Swipe up to answer"
  };

  static int nextShape(int previous, int draw) {
    int[] shapes = {0, 1, 2, 3, 4, 5, 7};
    int excluded = previous == 7 ? 6 : previous;
    if (excluded >= 0 && excluded < 7 && previous != 6) {
      int index = draw % 6;
      return shapes[index >= excluded ? index + 1 : index];
    }
    return shapes[draw % 7];
  }

  static int result(int mode, float distance, float cross, float limit) {
    if (mode < 1
        || mode > 3
        || limit <= 0
        || Math.abs(distance) < limit * .72f
        || Math.abs(cross) > Math.abs(distance)) return 0;
    return distance > 0 ? 1 : mode == 2 ? -1 : 0;
  }
}
