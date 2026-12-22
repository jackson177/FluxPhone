.class Lapp/flux/phone/Main$Swipe;
.super Landroid/widget/FrameLayout;
.source "Main.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lapp/flux/phone/Main;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "Swipe"
.end annotation


# instance fields
.field armed:Z

.field dragging:Z

.field face:Landroid/view/View;

.field hint:Landroid/widget/TextView;

.field holder:Lapp/flux/phone/Main$RowHolder;

.field skip:Z

.field startX:F

.field startY:F

.field final synthetic this$0:Lapp/flux/phone/Main;


# direct methods
.method constructor <init>(Lapp/flux/phone/Main;Lapp/flux/phone/Main$RowHolder;)V
    .locals 2

    .line 1624
    iput-object p1, p0, Lapp/flux/phone/Main$Swipe;->this$0:Lapp/flux/phone/Main;

    .line 1625
    invoke-direct {p0, p1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 1626
    iput-object p2, p0, Lapp/flux/phone/Main$Swipe;->holder:Lapp/flux/phone/Main$RowHolder;

    .line 1627
    const/16 p2, 0xf

    iget v0, p1, Lapp/flux/phone/Main;->BG:I

    const-string v1, ""

    invoke-virtual {p1, v1, p2, v0}, Lapp/flux/phone/Main;->txt(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object p2

    iput-object p2, p0, Lapp/flux/phone/Main$Swipe;->hint:Landroid/widget/TextView;

    .line 1628
    iget-object p2, p0, Lapp/flux/phone/Main$Swipe;->hint:Landroid/widget/TextView;

    const/16 v0, 0x12

    const/4 v1, 0x0

    invoke-virtual {p1, p2, v0, v1}, Lapp/flux/phone/Main;->pad(Landroid/view/View;II)V

    .line 1629
    iget-object p1, p0, Lapp/flux/phone/Main$Swipe;->hint:Landroid/widget/TextView;

    new-instance p2, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v0, -0x1

    invoke-direct {p2, v0, v0}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p0, p1, p2}, Lapp/flux/phone/Main$Swipe;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1630
    iget-object p1, p0, Lapp/flux/phone/Main$Swipe;->hint:Landroid/widget/TextView;

    const/4 p2, 0x4

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setVisibility(I)V

    .line 1631
    return-void
.end method


# virtual methods
.method synthetic lambda$0$app-flux-phone-Main$Swipe()V
    .locals 2

    .line 1692
    iget-object v0, p0, Lapp/flux/phone/Main$Swipe;->hint:Landroid/widget/TextView;

    const/4 v1, 0x4

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    return-void
.end method

.method public onInterceptTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 5

    .line 1644
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    .line 1645
    const/4 v1, 0x0

    const/4 v2, 0x1

    if-nez v0, :cond_1

    .line 1646
    invoke-virtual {p0}, Lapp/flux/phone/Main$Swipe;->reset()V

    .line 1647
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    iput v0, p0, Lapp/flux/phone/Main$Swipe;->startX:F

    .line 1648
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    iput p1, p0, Lapp/flux/phone/Main$Swipe;->startY:F

    .line 1649
    nop

    .line 1650
    iget-object p1, p0, Lapp/flux/phone/Main$Swipe;->this$0:Lapp/flux/phone/Main;

    iget-object p1, p1, Lapp/flux/phone/Main;->prefs:Landroid/content/SharedPreferences;

    const-string v0, "swipe"

    invoke-interface {p1, v0, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 1651
    iget-object p1, p0, Lapp/flux/phone/Main$Swipe;->holder:Lapp/flux/phone/Main$RowHolder;

    iget-object p1, p1, Lapp/flux/phone/Main$RowHolder;->item:Lapp/flux/phone/Main$P;

    if-eqz p1, :cond_0

    .line 1652
    iget-object p1, p0, Lapp/flux/phone/Main$Swipe;->holder:Lapp/flux/phone/Main$RowHolder;

    iget-object p1, p1, Lapp/flux/phone/Main$RowHolder;->item:Lapp/flux/phone/Main$P;

    iget-object p1, p1, Lapp/flux/phone/Main$P;->app:Ljava/lang/String;

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_0

    .line 1653
    iget-object p1, p0, Lapp/flux/phone/Main$Swipe;->holder:Lapp/flux/phone/Main$RowHolder;

    iget-object p1, p1, Lapp/flux/phone/Main$RowHolder;->item:Lapp/flux/phone/Main$P;

    iget-object p1, p1, Lapp/flux/phone/Main$P;->num:Ljava/lang/String;

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_0

    .line 1654
    iget p1, p0, Lapp/flux/phone/Main$Swipe;->startX:F

    invoke-virtual {p0}, Lapp/flux/phone/Main$Swipe;->getWidth()I

    move-result v0

    iget-object v3, p0, Lapp/flux/phone/Main$Swipe;->this$0:Lapp/flux/phone/Main;

    const/high16 v4, 0x42700000    # 60.0f

    invoke-virtual {v3, v4}, Lapp/flux/phone/Main;->d(F)I

    move-result v3

    sub-int/2addr v0, v3

    int-to-float v0, v0

    cmpl-float p1, p1, v0

    if-gez p1, :cond_0

    move v2, v1

    goto :goto_0

    :cond_0
    nop

    .line 1649
    :goto_0
    iput-boolean v2, p0, Lapp/flux/phone/Main$Swipe;->skip:Z

    goto :goto_1

    .line 1655
    :cond_1
    const/4 v3, 0x2

    if-ne v0, v3, :cond_3

    iget-boolean v0, p0, Lapp/flux/phone/Main$Swipe;->skip:Z

    if-nez v0, :cond_3

    .line 1656
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    iget v3, p0, Lapp/flux/phone/Main$Swipe;->startX:F

    sub-float/2addr v0, v3

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    iget v3, p0, Lapp/flux/phone/Main$Swipe;->startY:F

    sub-float/2addr p1, v3

    invoke-static {p1}, Ljava/lang/Math;->abs(F)F

    move-result p1

    .line 1657
    iget-object v3, p0, Lapp/flux/phone/Main$Swipe;->this$0:Lapp/flux/phone/Main;

    invoke-static {v3}, Landroid/view/ViewConfiguration;->get(Landroid/content/Context;)Landroid/view/ViewConfiguration;

    move-result-object v3

    invoke-virtual {v3}, Landroid/view/ViewConfiguration;->getScaledTouchSlop()I

    move-result v3

    int-to-float v3, v3

    cmpl-float v3, p1, v3

    if-lez v3, :cond_2

    cmpl-float v3, p1, v0

    if-lez v3, :cond_2

    .line 1658
    iput-boolean v2, p0, Lapp/flux/phone/Main$Swipe;->skip:Z

    .line 1659
    return v1

    .line 1661
    :cond_2
    iget-object v3, p0, Lapp/flux/phone/Main$Swipe;->this$0:Lapp/flux/phone/Main;

    invoke-static {v3}, Landroid/view/ViewConfiguration;->get(Landroid/content/Context;)Landroid/view/ViewConfiguration;

    move-result-object v3

    invoke-virtual {v3}, Landroid/view/ViewConfiguration;->getScaledTouchSlop()I

    move-result v3

    int-to-float v3, v3

    cmpl-float v3, v0, v3

    if-lez v3, :cond_4

    const v3, 0x3fcccccd    # 1.6f

    mul-float/2addr p1, v3

    cmpl-float p1, v0, p1

    if-lez p1, :cond_4

    .line 1662
    invoke-virtual {p0}, Lapp/flux/phone/Main$Swipe;->getParent()Landroid/view/ViewParent;

    move-result-object p1

    invoke-interface {p1, v2}, Landroid/view/ViewParent;->requestDisallowInterceptTouchEvent(Z)V

    .line 1663
    iput-boolean v2, p0, Lapp/flux/phone/Main$Swipe;->dragging:Z

    .line 1664
    return v2

    .line 1655
    :cond_3
    :goto_1
    nop

    .line 1667
    :cond_4
    return v1
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 7

    .line 1671
    iget-boolean v0, p0, Lapp/flux/phone/Main$Swipe;->dragging:Z

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    .line 1672
    :cond_0
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    iget v2, p0, Lapp/flux/phone/Main$Swipe;->startX:F

    sub-float/2addr v0, v2

    .line 1673
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v2

    const/4 v3, 0x2

    const/4 v4, 0x0

    const/4 v5, 0x1

    if-ne v2, v3, :cond_6

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getPointerCount()I

    move-result v2

    if-ne v2, v5, :cond_6

    .line 1674
    iget-object p1, p0, Lapp/flux/phone/Main$Swipe;->face:Landroid/view/View;

    invoke-virtual {p0}, Lapp/flux/phone/Main$Swipe;->getWidth()I

    move-result v2

    neg-int v2, v2

    int-to-float v2, v2

    const v3, 0x3f2e147b    # 0.68f

    mul-float/2addr v2, v3

    invoke-virtual {p0}, Lapp/flux/phone/Main$Swipe;->getWidth()I

    move-result v6

    int-to-float v6, v6

    mul-float/2addr v6, v3

    invoke-static {v6, v0}, Ljava/lang/Math;->min(FF)F

    move-result v3

    invoke-static {v2, v3}, Ljava/lang/Math;->max(FF)F

    move-result v2

    invoke-virtual {p1, v2}, Landroid/view/View;->setTranslationX(F)V

    .line 1675
    iget-object p1, p0, Lapp/flux/phone/Main$Swipe;->hint:Landroid/widget/TextView;

    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 1676
    iget-object p1, p0, Lapp/flux/phone/Main$Swipe;->hint:Landroid/widget/TextView;

    cmpl-float v2, v0, v4

    if-lez v2, :cond_1

    const/16 v3, 0x13

    goto :goto_0

    :cond_1
    const/16 v3, 0x15

    :goto_0
    invoke-virtual {p1, v3}, Landroid/widget/TextView;->setGravity(I)V

    .line 1677
    iget-object p1, p0, Lapp/flux/phone/Main$Swipe;->hint:Landroid/widget/TextView;

    if-lez v2, :cond_2

    const-string v3, "Call"

    goto :goto_1

    :cond_2
    const-string v3, "Message"

    :goto_1
    invoke-virtual {p1, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1678
    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result p1

    invoke-virtual {p0}, Lapp/flux/phone/Main$Swipe;->getWidth()I

    move-result v3

    int-to-float v3, v3

    const v4, 0x3ea3d70a    # 0.32f

    mul-float/2addr v3, v4

    const/high16 v4, 0x3f800000    # 1.0f

    invoke-static {v4, v3}, Ljava/lang/Math;->max(FF)F

    move-result v3

    div-float/2addr p1, v3

    invoke-static {v4, p1}, Ljava/lang/Math;->min(FF)F

    move-result p1

    .line 1679
    iget-object v3, p0, Lapp/flux/phone/Main$Swipe;->hint:Landroid/widget/TextView;

    const v4, 0x3ee66666    # 0.45f

    mul-float/2addr v4, p1

    const v6, 0x3f0ccccd    # 0.55f

    add-float/2addr v4, v6

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setAlpha(F)V

    .line 1680
    iget-object v3, p0, Lapp/flux/phone/Main$Swipe;->hint:Landroid/widget/TextView;

    const/high16 v4, 0x40400000    # 3.0f

    mul-float/2addr v4, p1

    const/high16 v6, 0x41600000    # 14.0f

    add-float/2addr v4, v6

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setTextSize(F)V

    .line 1681
    iget-object v3, p0, Lapp/flux/phone/Main$Swipe;->this$0:Lapp/flux/phone/Main;

    iget-object v4, p0, Lapp/flux/phone/Main$Swipe;->hint:Landroid/widget/TextView;

    if-lez v2, :cond_3

    iget-object v2, p0, Lapp/flux/phone/Main$Swipe;->this$0:Lapp/flux/phone/Main;

    iget v2, v2, Lapp/flux/phone/Main;->GREEN:I

    goto :goto_2

    :cond_3
    iget-object v2, p0, Lapp/flux/phone/Main$Swipe;->this$0:Lapp/flux/phone/Main;

    iget v2, v2, Lapp/flux/phone/Main;->accent:I

    :goto_2
    mul-float/2addr p1, v6

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    add-int/lit8 p1, p1, 0xc

    invoke-virtual {v3, v4, v2, p1}, Lapp/flux/phone/Main;->bg(Landroid/view/View;II)V

    .line 1682
    invoke-virtual {p0}, Lapp/flux/phone/Main$Swipe;->getWidth()I

    move-result p1

    int-to-float p1, p1

    invoke-static {v0, p1}, Lapp/flux/phone/Digits;->swipe(FF)I

    move-result p1

    if-eqz p1, :cond_4

    move v1, v5

    .line 1683
    :cond_4
    iget-boolean p1, p0, Lapp/flux/phone/Main$Swipe;->armed:Z

    if-nez p1, :cond_5

    if-eqz v1, :cond_5

    iget-object p1, p0, Lapp/flux/phone/Main$Swipe;->this$0:Lapp/flux/phone/Main;

    invoke-virtual {p1, p0}, Lapp/flux/phone/Main;->buzz(Landroid/view/View;)V

    .line 1684
    :cond_5
    iput-boolean v1, p0, Lapp/flux/phone/Main$Swipe;->armed:Z

    .line 1685
    goto :goto_4

    .line 1686
    :cond_6
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result p1

    if-ne p1, v5, :cond_7

    iget-boolean p1, p0, Lapp/flux/phone/Main$Swipe;->armed:Z

    if-eqz p1, :cond_7

    invoke-virtual {p0}, Lapp/flux/phone/Main$Swipe;->getWidth()I

    move-result p1

    int-to-float p1, p1

    invoke-static {v0, p1}, Lapp/flux/phone/Digits;->swipe(FF)I

    move-result p1

    goto :goto_3

    :cond_7
    move p1, v1

    .line 1687
    :goto_3
    iput-boolean v1, p0, Lapp/flux/phone/Main$Swipe;->dragging:Z

    .line 1688
    iget-object v0, p0, Lapp/flux/phone/Main$Swipe;->face:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    .line 1689
    invoke-virtual {v0, v4}, Landroid/view/ViewPropertyAnimator;->translationX(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    .line 1690
    sget-object v1, Lapp/flux/phone/Main;->ease:Landroid/view/animation/Interpolator;

    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    .line 1691
    iget-object v1, p0, Lapp/flux/phone/Main$Swipe;->this$0:Lapp/flux/phone/Main;

    const/16 v2, 0xd2

    invoke-virtual {v1, v2}, Lapp/flux/phone/Main;->ms(I)I

    move-result v1

    int-to-long v1, v1

    invoke-virtual {v0, v1, v2}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    .line 1692
    new-instance v1, Lapp/flux/phone/Main$Swipe$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0}, Lapp/flux/phone/Main$Swipe$$ExternalSyntheticLambda0;-><init>(Lapp/flux/phone/Main$Swipe;)V

    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->withEndAction(Ljava/lang/Runnable;)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    .line 1693
    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->start()V

    .line 1694
    if-lez p1, :cond_8

    iget-object p1, p0, Lapp/flux/phone/Main$Swipe;->this$0:Lapp/flux/phone/Main;

    iget-object v0, p0, Lapp/flux/phone/Main$Swipe;->holder:Lapp/flux/phone/Main$RowHolder;

    iget-object v0, v0, Lapp/flux/phone/Main$RowHolder;->item:Lapp/flux/phone/Main$P;

    iget-object v0, v0, Lapp/flux/phone/Main$P;->num:Ljava/lang/String;

    invoke-virtual {p1, v0}, Lapp/flux/phone/Main;->dial(Ljava/lang/String;)V

    goto :goto_4

    .line 1695
    :cond_8
    if-gez p1, :cond_9

    iget-object p1, p0, Lapp/flux/phone/Main$Swipe;->this$0:Lapp/flux/phone/Main;

    iget-object v0, p0, Lapp/flux/phone/Main$Swipe;->holder:Lapp/flux/phone/Main$RowHolder;

    iget-object v0, v0, Lapp/flux/phone/Main$RowHolder;->item:Lapp/flux/phone/Main$P;

    iget-object v0, v0, Lapp/flux/phone/Main$P;->num:Ljava/lang/String;

    invoke-virtual {p1, v0}, Lapp/flux/phone/Main;->sms(Ljava/lang/String;)V

    .line 1697
    :cond_9
    :goto_4
    return v5
.end method

.method reset()V
    .locals 2

    .line 1634
    iget-object v0, p0, Lapp/flux/phone/Main$Swipe;->face:Landroid/view/View;

    if-eqz v0, :cond_0

    .line 1635
    iget-object v0, p0, Lapp/flux/phone/Main$Swipe;->face:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->cancel()V

    .line 1636
    iget-object v0, p0, Lapp/flux/phone/Main$Swipe;->face:Landroid/view/View;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/View;->setTranslationX(F)V

    .line 1638
    :cond_0
    iget-object v0, p0, Lapp/flux/phone/Main$Swipe;->hint:Landroid/widget/TextView;

    const/4 v1, 0x4

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 1639
    const/4 v0, 0x0

    iput-boolean v0, p0, Lapp/flux/phone/Main$Swipe;->dragging:Z

    .line 1640
    iput-boolean v0, p0, Lapp/flux/phone/Main$Swipe;->armed:Z

    .line 1641
    return-void
.end method
