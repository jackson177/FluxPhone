package app.flux.phone;

final class Layouts {
  static String nav(String value) {
    if (value == null || !value.matches("[0124567]{3}") || value.indexOf('0') < 0) return "012";
    for (int i = 0; i < 3; i++) if (value.indexOf(value.charAt(i)) != i) return "012";
    return value;
  }

  static String move(String value, int slot, int dest) {
    char[] a = value.toCharArray();
    char ch = (char) (48 + dest);
    int old = value.indexOf(ch);
    if (old >= 0) a[old] = a[slot];
    a[slot] = ch;
    return new String(a);
  }
}
