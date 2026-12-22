.class Lapp/flux/phone/Main$PadWindow$4;
.super Landroid/animation/AnimatorListenerAdapter;
.source "Main.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lapp/flux/phone/Main$PadWindow;->dispatchTouchEvent(Landroid/view/MotionEvent;)Z
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lapp/flux/phone/Main$PadWindow;


# direct methods
.method constructor <init>(Lapp/flux/phone/Main$PadWindow;)V
    .locals 0

    .line 3595
    iput-object p1, p0, Lapp/flux/phone/Main$PadWindow$4;->this$1:Lapp/flux/phone/Main$PadWindow;

    invoke-direct {p0}, Landroid/animation/AnimatorListenerAdapter;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationEnd(Landroid/animation/Animator;)V
    .locals 0

    .line 3597
    iget-object p1, p0, Lapp/flux/phone/Main$PadWindow$4;->this$1:Lapp/flux/phone/Main$PadWindow;

    invoke-virtual {p1}, Lapp/flux/phone/Main$PadWindow;->finishClose()V

    .line 3598
    return-void
.end method
