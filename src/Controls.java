package app.flux.phone;

final class Controls {
  static final String[] names = {
    "Mute", "Keypad", "Speaker", "More", "Hold", "Add call", "Bluetooth"
  };
  static final int[] icons = {0xe02b, 0xe0bc, 0xe050, 0xe5d4, 0xe034, 0xe97c, 0xe1a7};

  static String valid(String order) {
    if (order == null || order.length() != 4) return "0123";
    for (int i = 0; i < 4; i++) {
      char c = order.charAt(i);
      if (c < '0' || c > '6' || order.indexOf(c) != i) return "0123";
    }
    return order;
  }

  static String pick(String order, int slot, int id) {
    char[] a = valid(order).toCharArray();
    char choice = (char) ('0' + id);
    for (int i = 0; i < 4; i++) if (a[i] == choice) a[i] = a[slot];
    a[slot] = choice;
    return valid(new String(a));
  }
}
