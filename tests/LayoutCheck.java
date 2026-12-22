package app.flux.phone;

public class LayoutCheck {
  public static void main(String[] args) {
    int checked = 0;
    for (int n = 0; n < 1000; n++) {
      String order = String.format(java.util.Locale.ROOT, "%03d", n);
      if (!Layouts.nav(order).equals(order)) continue;
      for (int pos = 0; pos < 3; pos++)
        for (int dest = 0; dest < 8; dest++)
          if (dest != 3) {
            String out = Layouts.move(order, pos, dest);
            if (!out.contains("0")) continue;
            assert out.equals(Layouts.nav(out));
            assert out.charAt(pos) - 48 == dest;
            checked++;
          }
    }
    assert checked == 1530 : checked;
    System.out.println(checked + " navigation changes verified");
  }
}
