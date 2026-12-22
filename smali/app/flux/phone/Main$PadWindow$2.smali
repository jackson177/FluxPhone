.class Lapp/flux/phone/Main$PadWindow$2;
.super Ljava/lang/Object;
.source "Main.java"

# interfaces
.implements Landroid/view/ViewTreeObserver$OnPreDrawListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lapp/flux/phone/Main$PadWindow;->present(Landroid/widget/LinearLayout;)V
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

    .line 3481
    iput-object p1, p0, Lapp/flux/phone/Main$PadWindow$2;->this$1:Lapp/flux/phone/Main$PadWindow;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onPreDraw()Z
    .locals 2

    .line 3483
    iget-object v0, p0, Lapp/flux/phone/Main$PadWindow$2;->this$1:Lapp/flux/phone/Main$PadWindow;

    iget-object v0, v0, Lapp/flux/phone/Main$PadWindow;->scene:Landroid/widget/FrameLayout;

    invoke-virtual {v0}, Landroid/widget/FrameLayout;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object v0

    invoke-virtual {v0, p0}, Landroid/view/ViewTreeObserver;->removeOnPreDrawListener(Landroid/view/ViewTreeObserver$OnPreDrawListener;)V

    .line 3484
    iget-object v0, p0, Lapp/flux/phone/Main$PadWindow$2;->this$1:Lapp/flux/phone/Main$PadWindow;

    invoke-virtual {v0}, Lapp/flux/phone/Main$PadWindow;->isShowing()Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    iget-object v0, p0, Lapp/flux/phone/Main$PadWindow$2;->this$1:Lapp/flux/phone/Main$PadWindow;

    iget-boolean v0, v0, Lapp/flux/phone/Main$PadWindow;->closing:Z

    if-nez v0, :cond_0

    .line 3486
    iget-object v0, p0, Lapp/flux/phone/Main$PadWindow$2;->this$1:Lapp/flux/phone/Main$PadWindow;

    invoke-virtual {v0, v1}, Lapp/flux/phone/Main$PadWindow;->play(Z)V

    .line 3488
    :cond_0
    return v1
.end method
