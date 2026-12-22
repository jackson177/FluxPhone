package app.flux.phone;

import java.text.Normalizer;
import java.util.*;

final class Digits {
  static final String[] arabic = {
    "", "", "ابت", "ثجحخ", "دذرز", "سشصض", "طظعغ", "فقكل", "منه", "وي"
  };
  static final String[] keys = {
    "",
    "",
    "ABCابأتآإةء",
    "DEFثجحخ",
    "GHIدذرز",
    "JKLسشصض",
    "MNOطظعغ",
    "PQRSفقكل",
    "TUVمنه",
    "WXYZويىؤئ"
  };

  static String t9(String s) {
    StringBuilder out = new StringBuilder();
    for (char c :
        Normalizer.normalize(s.toUpperCase(Locale.ROOT), Normalizer.Form.NFD).toCharArray()) {
      int d = Character.digit(c, 10);
      if (d >= 0) {
        out.append(d);
        continue;
      }
      for (int k = 2; k < 10; k++)
        if (keys[k].indexOf(c) >= 0) {
          out.append(k);
          break;
        }
    }
    return out.toString();
  }

  static String only(String s) {
    StringBuilder out = new StringBuilder();
    for (char c : s.toCharArray()) {
      int n = Character.digit(c, 10);
      if (n >= 0) out.append(n);
    }
    return out.toString();
  }

  static int score(String q, String name, String num, boolean star) {
    if (q.isEmpty()) return -1;
    int rank =
        num.equals(q)
            ? 10
            : name.startsWith(q)
                ? 8
                : num.startsWith(q) ? 6 : name.contains(q) ? 4 : num.contains(q) ? 2 : -1;
    return rank < 0 ? -1 : rank + (star ? 1 : 0);
  }

  static int swipe(float x, float width) {
    return Math.abs(x) >= width * .42f ? (x > 0 ? 1 : -1) : 0;
  }
}
