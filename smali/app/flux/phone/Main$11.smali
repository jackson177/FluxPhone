.class Lapp/flux/phone/Main$11;
.super Ljava/lang/Object;
.source "Main.java"

# interfaces
.implements Landroid/view/View$OnTouchListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lapp/flux/phone/Main;->details(Lapp/flux/phone/Main$P;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lapp/flux/phone/Main;

.field private final synthetic val$moreActions:Landroid/widget/TextView;

.field private final synthetic val$toggle:Ljava/lang/Runnable;

.field y:F


# direct methods
.method constructor <init>(Lapp/flux/phone/Main;Landroid/widget/TextView;Ljava/lang/Runnable;)V
    .locals 0

    .line 2961
    iput-object p1, p0, Lapp/flux/phone/Main$11;->this$0:Lapp/flux/phone/Main;

    iput-object p2, p0, Lapp/flux/phone/Main$11;->val$moreActions:Landroid/widget/TextView;

    iput-object p3, p0, Lapp/flux/phone/Main$11;->val$toggle:Ljava/lang/Runnable;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .locals 3

    .line 2965
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result p1

    if-nez p1, :cond_0

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawY()F

    move-result p1

    iput p1, p0, Lapp/flux/phone/Main$11;->y:F

    .line 2966
    :cond_0
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result p1

    const/4 v0, 0x1

    if-ne p1, v0, :cond_3

    .line 2967
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawY()F

    move-result p1

    iget p2, p0, Lapp/flux/phone/Main$11;->y:F

    sub-float/2addr p1, p2

    .line 2968
    invoke-static {p1}, Ljava/lang/Math;->abs(F)F

    move-result p2

    iget-object v1, p0, Lapp/flux/phone/Main$11;->this$0:Lapp/flux/phone/Main;

    const/high16 v2, 0x41100000    # 9.0f

    invoke-virtual {v1, v2}, Lapp/flux/phone/Main;->d(F)I

    move-result v1

    int-to-float v1, v1

    cmpg-float p2, p2, v1

    if-ltz p2, :cond_2

    .line 2969
    iget-object p2, p0, Lapp/flux/phone/Main$11;->this$0:Lapp/flux/phone/Main;

    const/high16 v1, 0x41c00000    # 24.0f

    invoke-virtual {p2, v1}, Lapp/flux/phone/Main;->d(F)I

    move-result p2

    neg-int p2, p2

    int-to-float p2, p2

    cmpg-float p2, p1, p2

    if-gez p2, :cond_1

    iget-object p2, p0, Lapp/flux/phone/Main$11;->val$moreActions:Landroid/widget/TextView;

    invoke-virtual {p2}, Landroid/widget/TextView;->isSelected()Z

    move-result p2

    if-eqz p2, :cond_2

    .line 2970
    :cond_1
    iget-object p2, p0, Lapp/flux/phone/Main$11;->this$0:Lapp/flux/phone/Main;

    invoke-virtual {p2, v1}, Lapp/flux/phone/Main;->d(F)I

    move-result p2

    int-to-float p2, p2

    cmpl-float p1, p1, p2

    if-lez p1, :cond_3

    iget-object p1, p0, Lapp/flux/phone/Main$11;->val$moreActions:Landroid/widget/TextView;

    invoke-virtual {p1}, Landroid/widget/TextView;->isSelected()Z

    move-result p1

    if-eqz p1, :cond_3

    :cond_2
    iget-object p1, p0, Lapp/flux/phone/Main$11;->val$toggle:Ljava/lang/Runnable;

    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    .line 2972
    :cond_3
    return v0
.end method
