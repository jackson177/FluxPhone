package app.flux.phone;

public final class IncomingCheck {
  public static void main(String[] args) {
    for (int last : new int[] {-1, 0, 1, 2, 3, 4, 5, 7}) {
      int[] count = new int[8];
      for (int draw = 0; draw < 42; draw++) {
        int shape = Ring.nextShape(last, draw);
        assert shape != last && shape != 6;
        count[shape]++;
      }
      for (int i = 0; i < 8; i++) if (i != 6 && i != last) assert count[i] == (last < 0 ? 6 : 7);
    }
    System.out.println("Mix avoids repeated shapes across 336 combinations");
    for (int width = 240; width <= 1440; width++) {
      int cell = Travel.favoriteWidth(width, 76);
      int count = Math.min(4, width / 76);
      assert cell >= 76 && cell * count <= width && width - cell * count < count;
    }
    for (int mode = 0; mode <= 3; mode++) {
      for (int length = 40; length < 400; length++) {
        assert Ring.result(mode, length * .70f, 0, length) == 0;
        assert Ring.result(mode, length, length * 2, length) == 0;
        assert Ring.result(mode, length, 0, length) == (mode == 0 ? 0 : 1);
        assert Ring.result(mode, -length, 0, length) == (mode == 2 ? -1 : 0);
        assert Ring.result(mode, length, 0, 0) == 0;
      }
    }
    System.out.println("Favorite widths and incoming gesture boundaries passed");
  }
}
