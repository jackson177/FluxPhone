.class Lapp/flux/phone/Main$9;
.super Ljava/lang/Object;
.source "Main.java"

# interfaces
.implements Landroid/view/View$OnTouchListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lapp/flux/phone/Main;->updateBanner()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field drag:Z

.field final synthetic this$0:Lapp/flux/phone/Main;

.field y:F


# direct methods
.method constructor <init>(Lapp/flux/phone/Main;)V
    .locals 0

    .line 1734
    iput-object p1, p0, Lapp/flux/phone/Main$9;->this$0:Lapp/flux/phone/Main;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .locals 6

    .line 1739
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    .line 1740
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawY()F

    move-result v0

    invoke-virtual {p1}, Landroid/view/View;->getTranslationY()F

    move-result v2

    sub-float/2addr v0, v2

    iput v0, p0, Lapp/flux/phone/Main$9;->y:F

    .line 1741
    iput-boolean v1, p0, Lapp/flux/phone/Main$9;->drag:Z

    .line 1743
    :cond_0
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    const/4 v2, 0x2

    if-ne v0, v2, :cond_2

    .line 1744
    iget-boolean v0, p0, Lapp/flux/phone/Main$9;->drag:Z

    if-nez v0, :cond_1

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawY()F

    move-result v0

    iget v2, p0, Lapp/flux/phone/Main$9;->y:F

    sub-float/2addr v0, v2

    invoke-virtual {p1}, Landroid/view/View;->getTranslationY()F

    move-result v2

    sub-float/2addr v0, v2

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    iget-object v2, p0, Lapp/flux/phone/Main$9;->this$0:Lapp/flux/phone/Main;

    const/high16 v3, 0x41200000    # 10.0f

    invoke-virtual {v2, v3}, Lapp/flux/phone/Main;->d(F)I

    move-result v2

    int-to-float v2, v2

    cmpl-float v0, v0, v2

    if-lez v0, :cond_2

    .line 1745
    :cond_1
    const/4 v0, 0x1

    iput-boolean v0, p0, Lapp/flux/phone/Main$9;->drag:Z

    .line 1746
    nop

    .line 1748
    iget-object v2, p0, Lapp/flux/phone/Main$9;->this$0:Lapp/flux/phone/Main;

    const/high16 v3, 0x428c0000    # 70.0f

    invoke-virtual {v2, v3}, Lapp/flux/phone/Main;->d(F)I

    move-result v2

    neg-int v2, v2

    int-to-float v2, v2

    .line 1750
    iget-object v3, p0, Lapp/flux/phone/Main$9;->this$0:Lapp/flux/phone/Main;

    iget-object v3, v3, Lapp/flux/phone/Main;->contentFrame:Landroid/widget/FrameLayout;

    invoke-virtual {v3}, Landroid/widget/FrameLayout;->getHeight()I

    move-result v3

    iget-object v4, p0, Lapp/flux/phone/Main$9;->this$0:Lapp/flux/phone/Main;

    const/high16 v5, 0x435c0000    # 220.0f

    invoke-virtual {v4, v5}, Lapp/flux/phone/Main;->d(F)I

    move-result v4

    sub-int/2addr v3, v4

    iget-object v4, p0, Lapp/flux/phone/Main$9;->this$0:Lapp/flux/phone/Main;

    iget v4, v4, Lapp/flux/phone/Main;->systemBottom:I

    sub-int/2addr v3, v4

    int-to-float v3, v3

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawY()F

    move-result p2

    iget v4, p0, Lapp/flux/phone/Main$9;->y:F

    sub-float/2addr p2, v4

    .line 1749
    invoke-static {v3, p2}, Ljava/lang/Math;->min(FF)F

    move-result p2

    .line 1747
    invoke-static {v2, p2}, Ljava/lang/Math;->max(FF)F

    move-result p2

    .line 1746
    invoke-virtual {p1, p2}, Landroid/view/View;->setTranslationY(F)V

    .line 1751
    invoke-virtual {p1, v1}, Landroid/view/View;->setPressed(Z)V

    .line 1752
    return v0

    .line 1754
    :cond_2
    iget-boolean p1, p0, Lapp/flux/phone/Main$9;->drag:Z

    return p1
.end method
