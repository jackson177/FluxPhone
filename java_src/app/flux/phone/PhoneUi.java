package app.flux.phone;

import android.animation.ValueAnimator;
import android.graphics.*;
import android.graphics.drawable.*;
import android.view.*;
import android.view.animation.PathInterpolator;
import android.widget.*;
import java.util.IdentityHashMap;
import java.util.Map;

/** Owns the Menu destination and the moving indicator for one activity. */
final class PhoneUi {
    private static final int MENU=3;
    private final Main host;
    private final Map<View,Integer> hidden=new IdentityHashMap<>();
    private ScrollView page;
    private int menuY;
    private final Pill pill=new Pill();
    private ValueAnimator slide;
    private float position=-1;
    private int lit=-1;
    private String order;
    private int[] filled,outline;
    private final PathInterpolator ease=new PathInterpolator(.2f,.85f,.2f,1);

    private PhoneUi(Main h){host=h;}
    static PhoneUi of(Main h){
        if(h.phoneUi==null)h.phoneUi=new PhoneUi(h);
        return h.phoneUi;
    }
    private void hide(View v){
        if(v!=null){hidden.put(v,v.getVisibility());v.setVisibility(View.GONE);}
    }
    private void title(String name){
        for(int i=0;i<host.head.getChildCount();i++){
            View v=host.head.getChildAt(i);
            if(v instanceof TextView){
                TextView label=(TextView)v;
                label.setText(name);
                label.setTypeface(Typeface.create(label.getTypeface(),800,false));
                label.setLetterSpacing(-.025f);
                break;
            }
        }
    }
    static void mount(Main h,LinearLayout body){of(h).attach(body);}
    private void attach(LinearLayout body){
        if(body.getParent()!=null)((ViewGroup)body.getParent()).removeView(body);
        FrameLayout frame=host.contentFrame;
        hide(host.search);hide(host.banner);
        for(int i=0;i<frame.getChildCount();i++){
            View child=frame.getChildAt(i);
            if(child!=host.nav)hide(child);
        }
        title("flux menu");
        ScrollView menu=new ScrollView(host);
        page=menu;
        menu.setAccessibilityPaneTitle("Menu");
        menu.setVerticalScrollBarEnabled(false);
        menu.setClipToPadding(false);
        menu.setPadding(0,0,0,host.d(host.floating?112:24));
        menu.addView(body,new ScrollView.LayoutParams(-1,-2));
        // The collapsing header has a negative bottom margin. The list compensates
        // with its own inset, so the independent Menu scroll view needs one too.
        FrameLayout.LayoutParams layout=new FrameLayout.LayoutParams(-1,-1);
        layout.topMargin=Math.max(0,-((ViewGroup.MarginLayoutParams)host.head.getLayoutParams()).bottomMargin);
        frame.addView(menu,0,layout);
        menu.post(()->{if(menu==page)menu.scrollTo(0,menuY);});
        enter(menu,1);
    }
    private void leave(){
        if(page==null)return;
        menuY=page.getScrollY();
        host.contentFrame.removeView(page);
        page=null;
        for(Map.Entry<View,Integer> entry:hidden.entrySet())entry.getKey().setVisibility(entry.getValue());
        hidden.clear();
        title("flux phone");
    }
    static boolean menuActive(Main h){
        PhoneUi ui=of(h);
        if(h.tab!=MENU){ui.leave();return false;}
        if(ui.page==null)h.menu();
        return true;
    }
    private void enter(View view,int direction){
        view.animate().cancel();
        if(!ValueAnimator.areAnimatorsEnabled()||host.ms(250)<=1){
            view.setTranslationX(0);view.setAlpha(1);return;
        }
        view.setTranslationX(direction*host.d(18));view.setAlpha(.42f);
        view.animate().translationX(0).alpha(1).setDuration(host.ms(260)).setInterpolator(ease).start();
    }
    static void bind(Main h,String order,int[] filled,int[] outline){
        of(h).bind(order,filled,outline);
    }
    private FrameLayout tile(int index){
        return (FrameLayout)((LinearLayout)host.nav.getChildAt(index)).getChildAt(0);
    }
    private void bind(String ids,int[] active,int[] normal){
        if(slide!=null)slide.cancel();
        if(host.tab!=MENU)leave();
        int target=ids.indexOf((char)('0'+host.tab));
        if(!ids.equals(order)||position<0)position=target;
        order=ids;filled=active;outline=normal;
        LinearLayout bar=host.nav;
        if(pill.getCallback()==null){
            title(host.tab==MENU?"flux menu":"flux phone");
            Drawable old=bar.getBackground();
            bar.setBackground(old==null?pill:new LayerDrawable(new Drawable[]{old,pill}));
        }
        pill.paint.setColor(host.navFill);
        for(int i=0;i<ids.length();i++){
            FrameLayout box=tile(i);
            if(box.getChildCount()>1)box.removeViewAt(0);
            if(ids.charAt(i)=='3'){
                box.removeAllViews();
                ImageView menu=new ImageView(host);
                menu.setImageDrawable(new MenuIcon());
                menu.setImportantForAccessibility(View.IMPORTANT_FOR_ACCESSIBILITY_NO);
                box.addView(menu,new FrameLayout.LayoutParams(host.d(25),host.d(25),Gravity.CENTER));
            }
            icon(i,false);
        }
        lit=-1;
        if(target<0||position<0||position==target||!ValueAnimator.areAnimatorsEnabled()){
            move(target);return;
        }
        if(host.tab!=MENU)enter(host.list,target>position?1:-1);
        move(position);
        slide=ValueAnimator.ofFloat(position,target);
        slide.setDuration(host.ms(host.prefs.getBoolean("slowPill",false)?445:305));
        slide.setInterpolator(ease);
        slide.addUpdateListener(a->move((Float)a.getAnimatedValue()));
        slide.start();
    }
    private void icon(int index,boolean active){
        int id=order.charAt(index)-'0';
        View v=tile(index).getChildAt(0);
        int color=active?host.navInk:host.DIM;
        if(id==MENU){
            MenuIcon d=(MenuIcon)((ImageView)v).getDrawable();
            d.active=active;d.paint.setColor(color);d.invalidateSelf();
        }else if(id==8){
            ImageView image=(ImageView)v;
            image.setImageResource(active?0x7f020007:0x7f020006);image.setColorFilter(color);
        }else{
            TextView text=(TextView)v;
            text.setTypeface(active?host.selectedSymbols:host.navSymbols);
            text.setText(String.valueOf((char)(active?filled[id]:outline[id])));
            text.setTextColor(color);
        }
    }
    private void move(float p){
        position=p;
        int next=Math.round(p);
        if(Math.abs(p-next)>.28f)next=-1;
        if(next!=lit){
            if(lit>=0)icon(lit,false);
            if(next>=0)icon(next,true);
            lit=next;
        }
        pill.invalidateSelf();
    }
    private abstract static class Mark extends Drawable {
        final Paint paint=new Paint(Paint.ANTI_ALIAS_FLAG);
        public int getOpacity(){return PixelFormat.TRANSLUCENT;}
        public void setAlpha(int alpha){paint.setAlpha(alpha);invalidateSelf();}
        public void setColorFilter(ColorFilter filter){paint.setColorFilter(filter);invalidateSelf();}
    }
    private final class Pill extends Mark {
        private float x(int i){
            FrameLayout box=tile(i);
            return host.nav.getChildAt(i).getLeft()+box.getLeft()+box.getWidth()/2f;
        }
        public void draw(Canvas canvas){
            if(position<0||host.nav.getChildCount()!=order.length()||order.isEmpty())return;
            int i=(int)position;
            float cx=x(i)+(x(Math.min(order.length()-1,i+1))-x(i))*(position-i);
            FrameLayout box=tile(i);
            float cy=host.nav.getChildAt(i).getTop()+box.getTop()+box.getHeight()/2f;
            float w=Math.min(host.d(28),host.nav.getChildAt(i).getWidth()*.47f);
            float h=host.d(16);
            canvas.drawRoundRect(cx-w,cy-h,cx+w,cy+h,h,h,paint);
        }
    }
    private static final class MenuIcon extends Mark {
        boolean active;
        final Path shape=new Path();
        MenuIcon(){
            shape.setFillType(Path.FillType.EVEN_ODD);
            shape.addRoundRect(2,2,22,22,3,3,Path.Direction.CW);
            for(int y=7;y<=17;y+=5)shape.addRect(6,y-1,18,y+1,Path.Direction.CW);
            paint.setStrokeCap(Paint.Cap.ROUND);paint.setStrokeWidth(2);
        }
        public void draw(Canvas c){
            Rect b=getBounds();c.save();c.translate(b.left,b.top);c.scale(b.width()/24f,b.height()/24f);
            if(active)c.drawPath(shape,paint);
            else for(int y=4;y<=20;y+=8)c.drawLine(5,y,19,y,paint);
            c.restore();
        }
    }
}
