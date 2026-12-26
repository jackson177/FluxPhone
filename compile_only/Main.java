package app.flux.phone;
import android.widget.*;
import android.graphics.Typeface;
import android.content.SharedPreferences;

// Javac signatures only. Main and Base are shipped by Apktool in classes.dex.
class Main extends android.app.Activity {
    int tab, DIM, navInk, navFill;
    boolean floating;
    LinearLayout nav, head, search, banner;
    FrameLayout contentFrame;
    ListView list;
    Typeface navSymbols, selectedSymbols;
    SharedPreferences prefs;
    PhoneUi phoneUi;
    int d(float n){throw new AssertionError();}
    int ms(int n){throw new AssertionError();}
    void menu(){throw new AssertionError();}
}
