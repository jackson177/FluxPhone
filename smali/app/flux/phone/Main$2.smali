.class Lapp/flux/phone/Main$2;
.super Landroid/widget/ListView;
.source "Main.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lapp/flux/phone/Main;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field baseY:F

.field downX:F

.field final synthetic this$0:Lapp/flux/phone/Main;


# direct methods
.method constructor <init>(Lapp/flux/phone/Main;Landroid/content/Context;)V
    .locals 0

    .line 518
    iput-object p1, p0, Lapp/flux/phone/Main$2;->this$0:Lapp/flux/phone/Main;

    invoke-direct {p0, p2}, Landroid/widget/ListView;-><init>(Landroid/content/Context;)V

    return-void
.end method


# virtual methods
.method public dispatchTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 6

    .line 524
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    .line 525
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawY()F

    move-result v1

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawX()F

    move-result v2

    .line 526
    if-nez v0, :cond_0

    .line 527
    iget-object v3, p0, Lapp/flux/phone/Main$2;->this$0:Lapp/flux/phone/Main;

    iput v1, v3, Lapp/flux/phone/Main;->downY:F

    .line 528
    iput v2, p0, Lapp/flux/phone/Main$2;->downX:F

    .line 529
    invoke-virtual {p0}, Lapp/flux/phone/Main$2;->getTranslationY()F

    move-result v3

    iput v3, p0, Lapp/flux/phone/Main$2;->baseY:F

    .line 531
    :cond_0
    const/4 v3, 0x2

    if-ne v0, v3, :cond_3

    .line 532
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getPointerCount()I

    move-result v0

    const/4 v3, 0x1

    if-ne v0, v3, :cond_3

    .line 533
    iget-object v0, p0, Lapp/flux/phone/Main$2;->this$0:Lapp/flux/phone/Main;

    iget v0, v0, Lapp/flux/phone/Main;->downY:F

    sub-float v0, v1, v0

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    iget-object v4, p0, Lapp/flux/phone/Main$2;->this$0:Lapp/flux/phone/Main;

    const/high16 v5, 0x41400000    # 12.0f

    invoke-virtual {v4, v5}, Lapp/flux/phone/Main;->d(F)I

    move-result v4

    int-to-float v4, v4

    cmpl-float v0, v0, v4

    if-lez v0, :cond_3

    .line 534
    iget-object v0, p0, Lapp/flux/phone/Main$2;->this$0:Lapp/flux/phone/Main;

    iget v0, v0, Lapp/flux/phone/Main;->downY:F

    sub-float v0, v1, v0

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    iget v4, p0, Lapp/flux/phone/Main$2;->downX:F

    sub-float v4, v2, v4

    invoke-static {v4}, Ljava/lang/Math;->abs(F)F

    move-result v4

    cmpl-float v0, v0, v4

    if-lez v0, :cond_3

    .line 535
    iget-object v0, p0, Lapp/flux/phone/Main$2;->this$0:Lapp/flux/phone/Main;

    iget v0, v0, Lapp/flux/phone/Main;->downY:F

    cmpl-float v0, v1, v0

    if-lez v0, :cond_1

    iget-object v0, p0, Lapp/flux/phone/Main$2;->this$0:Lapp/flux/phone/Main;

    const/4 v3, 0x0

    invoke-virtual {v0, v3}, Lapp/flux/phone/Main;->direction(Z)V

    goto :goto_0

    .line 536
    :cond_1
    invoke-virtual {p0, v3}, Lapp/flux/phone/Main$2;->canScrollVertically(I)Z

    move-result v0

    if-eqz v0, :cond_2

    iget-object v0, p0, Lapp/flux/phone/Main$2;->this$0:Lapp/flux/phone/Main;

    invoke-virtual {v0, v3}, Lapp/flux/phone/Main;->direction(Z)V

    .line 537
    :cond_2
    :goto_0
    iget-object v0, p0, Lapp/flux/phone/Main$2;->this$0:Lapp/flux/phone/Main;

    iput v1, v0, Lapp/flux/phone/Main;->downY:F

    .line 538
    iput v2, p0, Lapp/flux/phone/Main$2;->downX:F

    .line 540
    :cond_3
    invoke-virtual {p0}, Lapp/flux/phone/Main$2;->getTranslationY()F

    move-result v0

    iget v1, p0, Lapp/flux/phone/Main$2;->baseY:F

    sub-float/2addr v0, v1

    .line 541
    const/4 v1, 0x0

    invoke-virtual {p1, v1, v0}, Landroid/view/MotionEvent;->offsetLocation(FF)V

    .line 543
    :try_start_0
    invoke-super {p0, p1}, Landroid/widget/ListView;->dispatchTouchEvent(Landroid/view/MotionEvent;)Z

    move-result v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 545
    neg-float v0, v0

    invoke-virtual {p1, v1, v0}, Landroid/view/MotionEvent;->offsetLocation(FF)V

    .line 543
    return v2

    .line 544
    :catchall_0
    move-exception v2

    .line 545
    neg-float v0, v0

    invoke-virtual {p1, v1, v0}, Landroid/view/MotionEvent;->offsetLocation(FF)V

    .line 546
    throw v2
.end method
