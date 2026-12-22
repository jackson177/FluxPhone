package app.flux.phone;

public final class MotionCheck {
  public static void main(String[] args) {
    assert Travel.sheetOffset(0) == 1 && Travel.sheetOffset(1) == 0;
    float last = 1;
    for (int frame = 0; frame <= 120; frame++) {
      float progress = frame / 120f;
      float move = Travel.sheetOffset(progress);
      assert move >= 0 && move <= last;
      last = move;
      float spring = Travel.spring(progress);
      assert spring >= 0 && spring <= 1.05;
    }
    for (int dp : new int[] {320, 480, 600, 640, 680, 720, 800, 900, 960}) {
      int height = Travel.keyHeight(dp);
      assert height >= 48 && height <= 62;
      if (dp >= 640) assert 4 * height + 56 + 20 + 18 <= dp - 252 - 78;
    }
    assert Travel.spring(0) == 0 && Travel.spring(1) == 1;
    assert Travel.portraitScale(350, 0, 220) == 1;
    assert Travel.portraitScale(350, 240, 220) == .5f;
    assert Travel.portraitScale(150, 200, 220) == 0;
    assert Controls.valid(null).equals("0123");
    assert Controls.valid("0012").equals("0123");
    assert Controls.valid("0197").equals("0123");
    assert Controls.pick("0123", 0, 2).equals("2103");
    assert Controls.pick("0123", 3, 5).equals("0125");
    int count = 0;
    for (int n = 0; n < 10000; n++) {
      String order = ("000" + n);
      order = order.substring(order.length() - 4);
      if (!Controls.valid(order).equals(order)) continue;
      for (int slot = 0; slot < 4; slot++)
        for (int id = 0; id < 7; id++) {
          String updated = Controls.pick(order, slot, id);
          assert updated.charAt(slot) == '0' + id;
          assert Controls.valid(updated).equals(updated);
          count++;
        }
    }
    assert count == 23520;
    System.out.println(count + " control combinations checked");
    System.out.println("Key height, sheet travel and portrait checks passed");
  }
}
