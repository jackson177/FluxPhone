package app.flux.phone;

public class Check {
  public static void main(String[] args) {
    assert Digits.t9("Ali").equals("254");
    assert Digits.t9("Omar Hassan").equals("6627427726");
    assert Digits.t9("علي").equals("679");
    assert Digits.t9("أحمد").equals("2384");
    assert Digits.t9("مُحَمَّد").equals("8384");
    assert Digits.only("+964 ٧٧٠-١۲۳").equals("964770123");
    assert Digits.score("23", "234", "456", true) > Digits.score("23", "234", "456", false);
    assert Digits.score("23", "234", "456", true) < Digits.score("23", "456", "23", false);
    assert Digits.score("99", "234", "456", true) < 0;
    assert Digits.score("", "234", "456", false) < 0;
    assert Digits.swipe(125, 300) == 0;
    assert Digits.swipe(127, 300) == 1;
    assert Digits.swipe(-127, 300) == -1;
    assert Digits.swipe(-90, 300) == 0;
    System.out.println("14 assertions passed");
  }
}
