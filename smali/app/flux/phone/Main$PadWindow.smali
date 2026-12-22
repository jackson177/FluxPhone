.class Lapp/flux/phone/Main$PadWindow;
.super Landroid/app/Dialog;
.source "Main.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lapp/flux/phone/Main;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "PadWindow"
.end annotation


# instance fields
.field closing:Z

.field dragging:Z

.field fraction:F

.field morph:Landroid/animation/ValueAnimator;

.field originX:F

.field originY:F

.field panel:Landroid/widget/FrameLayout;

.field scene:Landroid/widget/FrameLayout;

.field scrim:Landroid/view/View;

.field scroll:Landroid/widget/ScrollView;

.field final synthetic this$0:Lapp/flux/phone/Main;

.field tracking:Z


# direct methods
.method constructor <init>(Lapp/flux/phone/Main;)V
    .locals 1

    .line 3419
    iput-object p1, p0, Lapp/flux/phone/Main$PadWindow;->this$0:Lapp/flux/phone/Main;

    .line 3420
    const v0, 0x7f040001

    invoke-direct {p0, p1, v0}, Landroid/app/Dialog;-><init>(Landroid/content/Context;I)V

    .line 3421
    return-void
.end method


# virtual methods
.method apply(F)V
    .locals 5

    .line 3494
    iput p1, p0, Lapp/flux/phone/Main$PadWindow;->fraction:F

    .line 3495
    iget-object v0, p0, Lapp/flux/phone/Main$PadWindow;->panel:Landroid/widget/FrameLayout;

    invoke-static {p1}, Lapp/flux/phone/Travel;->sheetOffset(F)F

    move-result v1

    iget-object v2, p0, Lapp/flux/phone/Main$PadWindow;->panel:Landroid/widget/FrameLayout;

    invoke-virtual {v2}, Landroid/widget/FrameLayout;->getHeight()I

    move-result v2

    int-to-float v2, v2

    const v3, 0x3e6147ae    # 0.22f

    mul-float/2addr v2, v3

    iget-object v3, p0, Lapp/flux/phone/Main$PadWindow;->this$0:Lapp/flux/phone/Main;

    const/high16 v4, 0x42c00000    # 96.0f

    invoke-virtual {v3, v4}, Lapp/flux/phone/Main;->d(F)I

    move-result v3

    int-to-float v3, v3

    invoke-static {v2, v3}, Ljava/lang/Math;->min(FF)F

    move-result v2

    mul-float/2addr v1, v2

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->setTranslationY(F)V

    .line 3496
    iget-object v0, p0, Lapp/flux/phone/Main$PadWindow;->panel:Landroid/widget/FrameLayout;

    iget-object v1, p0, Lapp/flux/phone/Main$PadWindow;->panel:Landroid/widget/FrameLayout;

    invoke-virtual {v1}, Landroid/widget/FrameLayout;->getWidth()I

    move-result v1

    int-to-float v1, v1

    const v2, 0x3f5c28f6    # 0.86f

    mul-float/2addr v1, v2

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->setPivotX(F)V

    .line 3497
    iget-object v0, p0, Lapp/flux/phone/Main$PadWindow;->panel:Landroid/widget/FrameLayout;

    iget-object v1, p0, Lapp/flux/phone/Main$PadWindow;->panel:Landroid/widget/FrameLayout;

    invoke-virtual {v1}, Landroid/widget/FrameLayout;->getHeight()I

    move-result v1

    int-to-float v1, v1

    const v2, 0x3f666666    # 0.9f

    mul-float/2addr v1, v2

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->setPivotY(F)V

    .line 3498
    iget-object v0, p0, Lapp/flux/phone/Main$PadWindow;->panel:Landroid/widget/FrameLayout;

    const v1, 0x3ea3d70a    # 0.32f

    mul-float/2addr v1, p1

    const v2, 0x3f2e147b    # 0.68f

    add-float/2addr v1, v2

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->setScaleX(F)V

    .line 3499
    iget-object v0, p0, Lapp/flux/phone/Main$PadWindow;->panel:Landroid/widget/FrameLayout;

    const v1, 0x3edc28f6    # 0.43f

    mul-float/2addr v1, p1

    const v2, 0x3f11eb85    # 0.57f

    add-float/2addr v1, v2

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->setScaleY(F)V

    .line 3500
    iget-object v0, p0, Lapp/flux/phone/Main$PadWindow;->panel:Landroid/widget/FrameLayout;

    const v1, 0x402ccccd    # 2.7f

    mul-float/2addr v1, p1

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-static {v2, v1}, Ljava/lang/Math;->min(FF)F

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->setAlpha(F)V

    .line 3501
    iget-object v0, p0, Lapp/flux/phone/Main$PadWindow;->scrim:Landroid/view/View;

    invoke-virtual {v0, p1}, Landroid/view/View;->setAlpha(F)V

    .line 3502
    return-void
.end method

.method public cancel()V
    .locals 0

    .line 3533
    invoke-virtual {p0}, Lapp/flux/phone/Main$PadWindow;->dismiss()V

    .line 3534
    return-void
.end method

.method public dismiss()V
    .locals 2

    .line 3538
    iget-boolean v0, p0, Lapp/flux/phone/Main$PadWindow;->closing:Z

    if-eqz v0, :cond_0

    return-void

    .line 3539
    :cond_0
    const/4 v0, 0x1

    iput-boolean v0, p0, Lapp/flux/phone/Main$PadWindow;->closing:Z

    .line 3540
    invoke-virtual {p0}, Lapp/flux/phone/Main$PadWindow;->isShowing()Z

    move-result v0

    if-eqz v0, :cond_2

    iget v0, p0, Lapp/flux/phone/Main$PadWindow;->fraction:F

    const/4 v1, 0x0

    cmpl-float v0, v0, v1

    if-eqz v0, :cond_2

    iget-object v0, p0, Lapp/flux/phone/Main$PadWindow;->this$0:Lapp/flux/phone/Main;

    invoke-virtual {v0}, Lapp/flux/phone/Main;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_2

    iget-object v0, p0, Lapp/flux/phone/Main$PadWindow;->this$0:Lapp/flux/phone/Main;

    invoke-virtual {v0}, Lapp/flux/phone/Main;->isDestroyed()Z

    move-result v0

    if-eqz v0, :cond_1

    goto :goto_0

    .line 3544
    :cond_1
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lapp/flux/phone/Main$PadWindow;->play(Z)V

    .line 3545
    return-void

    .line 3541
    :cond_2
    :goto_0
    invoke-virtual {p0}, Lapp/flux/phone/Main$PadWindow;->finishClose()V

    .line 3542
    return-void
.end method

.method public dispatchTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 12

    .line 3549
    iget-boolean v0, p0, Lapp/flux/phone/Main$PadWindow;->closing:Z

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    return v1

    .line 3550
    :cond_0
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    .line 3551
    const/4 v2, 0x2

    const/4 v3, 0x0

    if-nez v0, :cond_2

    .line 3552
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawX()F

    move-result v4

    iput v4, p0, Lapp/flux/phone/Main$PadWindow;->originX:F

    .line 3553
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawY()F

    move-result v4

    iput v4, p0, Lapp/flux/phone/Main$PadWindow;->originY:F

    .line 3554
    iput-boolean v3, p0, Lapp/flux/phone/Main$PadWindow;->dragging:Z

    .line 3555
    new-array v4, v2, [I

    .line 3556
    iget-object v5, p0, Lapp/flux/phone/Main$PadWindow;->panel:Landroid/widget/FrameLayout;

    invoke-virtual {v5, v4}, Landroid/widget/FrameLayout;->getLocationOnScreen([I)V

    .line 3557
    iget v5, p0, Lapp/flux/phone/Main$PadWindow;->originY:F

    aget v4, v4, v1

    int-to-float v4, v4

    cmpl-float v4, v5, v4

    if-ltz v4, :cond_1

    iget-object v4, p0, Lapp/flux/phone/Main$PadWindow;->scroll:Landroid/widget/ScrollView;

    const/4 v5, -0x1

    invoke-virtual {v4, v5}, Landroid/widget/ScrollView;->canScrollVertically(I)Z

    move-result v4

    if-nez v4, :cond_1

    move v4, v1

    goto :goto_0

    :cond_1
    move v4, v3

    :goto_0
    iput-boolean v4, p0, Lapp/flux/phone/Main$PadWindow;->tracking:Z

    .line 3559
    :cond_2
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawY()F

    move-result v4

    iget v5, p0, Lapp/flux/phone/Main$PadWindow;->originY:F

    sub-float/2addr v4, v5

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawX()F

    move-result v5

    iget v6, p0, Lapp/flux/phone/Main$PadWindow;->originX:F

    sub-float/2addr v5, v6

    invoke-static {v5}, Ljava/lang/Math;->abs(F)F

    move-result v5

    .line 3560
    const/4 v6, 0x5

    if-ne v0, v6, :cond_3

    iget-boolean v6, p0, Lapp/flux/phone/Main$PadWindow;->dragging:Z

    if-nez v6, :cond_3

    iput-boolean v3, p0, Lapp/flux/phone/Main$PadWindow;->tracking:Z

    .line 3561
    :cond_3
    iget-boolean v6, p0, Lapp/flux/phone/Main$PadWindow;->tracking:Z

    const/4 v7, 0x3

    const/high16 v8, 0x3f800000    # 1.0f

    if-eqz v6, :cond_7

    if-ne v0, v2, :cond_7

    iget-boolean v6, p0, Lapp/flux/phone/Main$PadWindow;->dragging:Z

    if-nez v6, :cond_7

    .line 3562
    iget-object v6, p0, Lapp/flux/phone/Main$PadWindow;->this$0:Lapp/flux/phone/Main;

    invoke-static {v6}, Landroid/view/ViewConfiguration;->get(Landroid/content/Context;)Landroid/view/ViewConfiguration;

    move-result-object v6

    invoke-virtual {v6}, Landroid/view/ViewConfiguration;->getScaledTouchSlop()I

    move-result v6

    .line 3563
    neg-int v9, v6

    int-to-float v9, v9

    cmpg-float v9, v4, v9

    if-ltz v9, :cond_6

    int-to-float v6, v6

    cmpl-float v9, v5, v6

    if-lez v9, :cond_4

    cmpl-float v9, v5, v4

    if-lez v9, :cond_4

    goto :goto_1

    .line 3564
    :cond_4
    cmpl-float v6, v4, v6

    if-lez v6, :cond_7

    const v6, 0x3faccccd    # 1.35f

    mul-float/2addr v5, v6

    cmpl-float v5, v4, v5

    if-lez v5, :cond_7

    .line 3565
    invoke-static {p1}, Landroid/view/MotionEvent;->obtain(Landroid/view/MotionEvent;)Landroid/view/MotionEvent;

    move-result-object v5

    .line 3566
    invoke-virtual {v5, v7}, Landroid/view/MotionEvent;->setAction(I)V

    .line 3567
    invoke-super {p0, v5}, Landroid/app/Dialog;->dispatchTouchEvent(Landroid/view/MotionEvent;)Z

    .line 3568
    invoke-virtual {v5}, Landroid/view/MotionEvent;->recycle()V

    .line 3569
    iput-boolean v1, p0, Lapp/flux/phone/Main$PadWindow;->dragging:Z

    .line 3570
    iget-object v5, p0, Lapp/flux/phone/Main$PadWindow;->morph:Landroid/animation/ValueAnimator;

    if-eqz v5, :cond_5

    iget-object v5, p0, Lapp/flux/phone/Main$PadWindow;->morph:Landroid/animation/ValueAnimator;

    invoke-virtual {v5}, Landroid/animation/ValueAnimator;->cancel()V

    .line 3571
    :cond_5
    invoke-virtual {p0, v8}, Lapp/flux/phone/Main$PadWindow;->apply(F)V

    goto :goto_2

    .line 3563
    :cond_6
    :goto_1
    iput-boolean v3, p0, Lapp/flux/phone/Main$PadWindow;->tracking:Z

    .line 3574
    :cond_7
    :goto_2
    iget-boolean v5, p0, Lapp/flux/phone/Main$PadWindow;->dragging:Z

    if-eqz v5, :cond_f

    .line 3575
    iget-object v5, p0, Lapp/flux/phone/Main$PadWindow;->panel:Landroid/widget/FrameLayout;

    invoke-virtual {v5}, Landroid/widget/FrameLayout;->getHeight()I

    move-result v5

    invoke-static {v1, v5}, Ljava/lang/Math;->max(II)I

    move-result v5

    int-to-float v5, v5

    .line 3576
    const/4 v6, 0x0

    invoke-static {v6, v4}, Ljava/lang/Math;->max(FF)F

    move-result v9

    invoke-static {v5, v9}, Ljava/lang/Math;->min(FF)F

    move-result v9

    .line 3577
    iget-object v10, p0, Lapp/flux/phone/Main$PadWindow;->panel:Landroid/widget/FrameLayout;

    invoke-virtual {v10, v9}, Landroid/widget/FrameLayout;->setTranslationY(F)V

    .line 3578
    iget-object v10, p0, Lapp/flux/phone/Main$PadWindow;->scrim:Landroid/view/View;

    div-float v11, v9, v5

    sub-float/2addr v8, v11

    invoke-virtual {v10, v8}, Landroid/view/View;->setAlpha(F)V

    .line 3579
    if-eq v0, v1, :cond_8

    if-ne v0, v7, :cond_e

    .line 3580
    :cond_8
    iput-boolean v3, p0, Lapp/flux/phone/Main$PadWindow;->tracking:Z

    iput-boolean v3, p0, Lapp/flux/phone/Main$PadWindow;->dragging:Z

    .line 3582
    if-ne v0, v1, :cond_a

    iget-object v0, p0, Lapp/flux/phone/Main$PadWindow;->this$0:Lapp/flux/phone/Main;

    const/high16 v7, 0x429c0000    # 78.0f

    invoke-virtual {v0, v7}, Lapp/flux/phone/Main;->d(F)I

    move-result v0

    int-to-float v0, v0

    cmpl-float v0, v4, v0

    if-gtz v0, :cond_9

    iget-object v0, p0, Lapp/flux/phone/Main$PadWindow;->this$0:Lapp/flux/phone/Main;

    const/high16 v7, 0x42100000    # 36.0f

    invoke-virtual {v0, v7}, Lapp/flux/phone/Main;->d(F)I

    move-result v0

    int-to-float v0, v0

    cmpl-float v0, v4, v0

    if-lez v0, :cond_a

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getEventTime()J

    move-result-wide v7

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getDownTime()J

    move-result-wide v10

    sub-long/2addr v7, v10

    .line 3581
    const-wide/16 v10, 0xe6

    cmp-long p1, v7, v10

    if-gez p1, :cond_a

    :cond_9
    move p1, v1

    goto :goto_3

    :cond_a
    move p1, v3

    .line 3583
    :goto_3
    iput-boolean p1, p0, Lapp/flux/phone/Main$PadWindow;->closing:Z

    .line 3584
    if-eqz p1, :cond_b

    move v6, v5

    :cond_b
    new-array v0, v2, [F

    aput v9, v0, v3

    aput v6, v0, v1

    invoke-static {v0}, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;

    move-result-object v0

    iput-object v0, p0, Lapp/flux/phone/Main$PadWindow;->morph:Landroid/animation/ValueAnimator;

    .line 3585
    iget-object v0, p0, Lapp/flux/phone/Main$PadWindow;->morph:Landroid/animation/ValueAnimator;

    iget-object v2, p0, Lapp/flux/phone/Main$PadWindow;->this$0:Lapp/flux/phone/Main;

    if-eqz p1, :cond_c

    const/16 v3, 0xe6

    goto :goto_4

    :cond_c
    const/16 v3, 0xb9

    :goto_4
    invoke-virtual {v2, v3}, Lapp/flux/phone/Main;->ms(I)I

    move-result v2

    int-to-long v2, v2

    invoke-virtual {v0, v2, v3}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    .line 3586
    iget-object v0, p0, Lapp/flux/phone/Main$PadWindow;->morph:Landroid/animation/ValueAnimator;

    sget-object v2, Lapp/flux/phone/Main;->ease:Landroid/view/animation/Interpolator;

    invoke-virtual {v0, v2}, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    .line 3587
    iget-object v0, p0, Lapp/flux/phone/Main$PadWindow;->morph:Landroid/animation/ValueAnimator;

    .line 3588
    new-instance v2, Lapp/flux/phone/Main$PadWindow$$ExternalSyntheticLambda0;

    invoke-direct {v2, p0, v5}, Lapp/flux/phone/Main$PadWindow$$ExternalSyntheticLambda0;-><init>(Lapp/flux/phone/Main$PadWindow;F)V

    .line 3587
    invoke-virtual {v0, v2}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    .line 3593
    if-eqz p1, :cond_d

    .line 3594
    iget-object p1, p0, Lapp/flux/phone/Main$PadWindow;->morph:Landroid/animation/ValueAnimator;

    .line 3595
    new-instance v0, Lapp/flux/phone/Main$PadWindow$4;

    invoke-direct {v0, p0}, Lapp/flux/phone/Main$PadWindow$4;-><init>(Lapp/flux/phone/Main$PadWindow;)V

    .line 3594
    invoke-virtual {p1, v0}, Landroid/animation/ValueAnimator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    .line 3600
    :cond_d
    iget-object p1, p0, Lapp/flux/phone/Main$PadWindow;->morph:Landroid/animation/ValueAnimator;

    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->start()V

    .line 3602
    :cond_e
    return v1

    .line 3604
    :cond_f
    invoke-super {p0, p1}, Landroid/app/Dialog;->dispatchTouchEvent(Landroid/view/MotionEvent;)Z

    move-result p1

    return p1
.end method

.method finishClose()V
    .locals 1

    .line 3521
    const/4 v0, 0x1

    iput-boolean v0, p0, Lapp/flux/phone/Main$PadWindow;->closing:Z

    .line 3522
    iget-object v0, p0, Lapp/flux/phone/Main$PadWindow;->morph:Landroid/animation/ValueAnimator;

    if-eqz v0, :cond_0

    .line 3523
    iget-object v0, p0, Lapp/flux/phone/Main$PadWindow;->morph:Landroid/animation/ValueAnimator;

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->removeAllListeners()V

    .line 3524
    iget-object v0, p0, Lapp/flux/phone/Main$PadWindow;->morph:Landroid/animation/ValueAnimator;

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->removeAllUpdateListeners()V

    .line 3525
    iget-object v0, p0, Lapp/flux/phone/Main$PadWindow;->morph:Landroid/animation/ValueAnimator;

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->cancel()V

    .line 3528
    :cond_0
    invoke-super {p0}, Landroid/app/Dialog;->dismiss()V

    .line 3529
    return-void
.end method

.method synthetic lambda$0$app-flux-phone-Main$PadWindow(Landroid/view/View;)V
    .locals 0

    .line 3429
    invoke-virtual {p0}, Lapp/flux/phone/Main$PadWindow;->dismiss()V

    return-void
.end method

.method synthetic lambda$1$app-flux-phone-Main$PadWindow(Landroid/view/View;Landroid/view/WindowInsets;)Landroid/view/WindowInsets;
    .locals 3

    .line 3449
    nop

    .line 3450
    invoke-static {}, Landroid/view/WindowInsets$Type;->systemBars()I

    move-result p1

    invoke-static {}, Landroid/view/WindowInsets$Type;->displayCutout()I

    move-result v0

    or-int/2addr p1, v0

    .line 3449
    invoke-virtual {p2, p1}, Landroid/view/WindowInsets;->getInsets(I)Landroid/graphics/Insets;

    move-result-object p1

    .line 3448
    nop

    .line 3451
    iget-object p2, p0, Lapp/flux/phone/Main$PadWindow;->panel:Landroid/widget/FrameLayout;

    invoke-virtual {p2}, Landroid/widget/FrameLayout;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p2

    check-cast p2, Landroid/widget/FrameLayout$LayoutParams;

    .line 3452
    iget v0, p2, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    iget v1, p1, Landroid/graphics/Insets;->top:I

    if-eq v0, v1, :cond_0

    .line 3453
    iget v0, p1, Landroid/graphics/Insets;->top:I

    iput v0, p2, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    .line 3454
    iget-object v0, p0, Lapp/flux/phone/Main$PadWindow;->panel:Landroid/widget/FrameLayout;

    invoke-virtual {v0, p2}, Landroid/widget/FrameLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 3456
    :cond_0
    iget-object p2, p0, Lapp/flux/phone/Main$PadWindow;->panel:Landroid/widget/FrameLayout;

    iget v0, p1, Landroid/graphics/Insets;->left:I

    iget v1, p1, Landroid/graphics/Insets;->right:I

    iget p1, p1, Landroid/graphics/Insets;->bottom:I

    const/4 v2, 0x0

    invoke-virtual {p2, v0, v2, v1, p1}, Landroid/widget/FrameLayout;->setPadding(IIII)V

    .line 3457
    sget-object p1, Landroid/view/WindowInsets;->CONSUMED:Landroid/view/WindowInsets;

    return-object p1
.end method

.method synthetic lambda$2$app-flux-phone-Main$PadWindow(Landroid/animation/ValueAnimator;)V
    .locals 0

    .line 3509
    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->getAnimatedValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Float;

    invoke-virtual {p1}, Ljava/lang/Float;->floatValue()F

    move-result p1

    invoke-virtual {p0, p1}, Lapp/flux/phone/Main$PadWindow;->apply(F)V

    return-void
.end method

.method synthetic lambda$3$app-flux-phone-Main$PadWindow(FLandroid/animation/ValueAnimator;)V
    .locals 2

    .line 3589
    invoke-virtual {p2}, Landroid/animation/ValueAnimator;->getAnimatedValue()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/lang/Float;

    invoke-virtual {p2}, Ljava/lang/Float;->floatValue()F

    move-result p2

    .line 3590
    iget-object v0, p0, Lapp/flux/phone/Main$PadWindow;->panel:Landroid/widget/FrameLayout;

    invoke-virtual {v0, p2}, Landroid/widget/FrameLayout;->setTranslationY(F)V

    .line 3591
    iget-object v0, p0, Lapp/flux/phone/Main$PadWindow;->scrim:Landroid/view/View;

    const/high16 v1, 0x3f800000    # 1.0f

    div-float/2addr p2, p1

    sub-float/2addr v1, p2

    invoke-virtual {v0, v1}, Landroid/view/View;->setAlpha(F)V

    .line 3592
    return-void
.end method

.method play(Z)V
    .locals 6

    .line 3505
    iget-object v0, p0, Lapp/flux/phone/Main$PadWindow;->morph:Landroid/animation/ValueAnimator;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lapp/flux/phone/Main$PadWindow;->morph:Landroid/animation/ValueAnimator;

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->cancel()V

    .line 3506
    :cond_0
    iget v0, p0, Lapp/flux/phone/Main$PadWindow;->fraction:F

    int-to-float v1, p1

    const/4 v2, 0x2

    new-array v2, v2, [F

    const/4 v3, 0x0

    aput v0, v2, v3

    const/4 v0, 0x1

    aput v1, v2, v0

    invoke-static {v2}, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;

    move-result-object v0

    iput-object v0, p0, Lapp/flux/phone/Main$PadWindow;->morph:Landroid/animation/ValueAnimator;

    .line 3507
    iget-object v0, p0, Lapp/flux/phone/Main$PadWindow;->morph:Landroid/animation/ValueAnimator;

    iget-object v1, p0, Lapp/flux/phone/Main$PadWindow;->this$0:Lapp/flux/phone/Main;

    if-eqz p1, :cond_1

    const/16 v2, 0x15e

    goto :goto_0

    :cond_1
    const/16 v2, 0xfa

    :goto_0
    invoke-virtual {v1, v2}, Lapp/flux/phone/Main;->ms(I)I

    move-result v1

    int-to-long v1, v1

    invoke-virtual {v0, v1, v2}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    .line 3508
    iget-object v0, p0, Lapp/flux/phone/Main$PadWindow;->morph:Landroid/animation/ValueAnimator;

    new-instance v1, Landroid/view/animation/PathInterpolator;

    const v2, 0x3e0f5c29    # 0.14f

    const/high16 v3, 0x3f800000    # 1.0f

    const v4, 0x3e6147ae    # 0.22f

    const v5, 0x3ca3d70a    # 0.02f

    invoke-direct {v1, v4, v5, v2, v3}, Landroid/view/animation/PathInterpolator;-><init>(FFFF)V

    invoke-virtual {v0, v1}, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    .line 3509
    iget-object v0, p0, Lapp/flux/phone/Main$PadWindow;->morph:Landroid/animation/ValueAnimator;

    new-instance v1, Lapp/flux/phone/Main$PadWindow$$ExternalSyntheticLambda3;

    invoke-direct {v1, p0}, Lapp/flux/phone/Main$PadWindow$$ExternalSyntheticLambda3;-><init>(Lapp/flux/phone/Main$PadWindow;)V

    invoke-virtual {v0, v1}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    .line 3510
    if-nez p1, :cond_2

    .line 3511
    iget-object p1, p0, Lapp/flux/phone/Main$PadWindow;->morph:Landroid/animation/ValueAnimator;

    .line 3512
    new-instance v0, Lapp/flux/phone/Main$PadWindow$3;

    invoke-direct {v0, p0}, Lapp/flux/phone/Main$PadWindow$3;-><init>(Lapp/flux/phone/Main$PadWindow;)V

    .line 3511
    invoke-virtual {p1, v0}, Landroid/animation/ValueAnimator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    .line 3517
    :cond_2
    iget-object p1, p0, Lapp/flux/phone/Main$PadWindow;->morph:Landroid/animation/ValueAnimator;

    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->start()V

    .line 3518
    return-void
.end method

.method present(Landroid/widget/LinearLayout;)V
    .locals 6

    .line 3424
    new-instance v0, Landroid/widget/FrameLayout;

    iget-object v1, p0, Lapp/flux/phone/Main$PadWindow;->this$0:Lapp/flux/phone/Main;

    invoke-direct {v0, v1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lapp/flux/phone/Main$PadWindow;->scene:Landroid/widget/FrameLayout;

    .line 3425
    new-instance v0, Landroid/view/View;

    iget-object v1, p0, Lapp/flux/phone/Main$PadWindow;->this$0:Lapp/flux/phone/Main;

    invoke-direct {v0, v1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lapp/flux/phone/Main$PadWindow;->scrim:Landroid/view/View;

    .line 3426
    iget-object v0, p0, Lapp/flux/phone/Main$PadWindow;->scrim:Landroid/view/View;

    const/high16 v1, 0x77000000

    invoke-virtual {v0, v1}, Landroid/view/View;->setBackgroundColor(I)V

    .line 3427
    iget-object v0, p0, Lapp/flux/phone/Main$PadWindow;->scrim:Landroid/view/View;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/View;->setAlpha(F)V

    .line 3428
    iget-object v0, p0, Lapp/flux/phone/Main$PadWindow;->scene:Landroid/widget/FrameLayout;

    iget-object v2, p0, Lapp/flux/phone/Main$PadWindow;->scrim:Landroid/view/View;

    new-instance v3, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v4, -0x1

    invoke-direct {v3, v4, v4}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v2, v3}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 3429
    iget-object v0, p0, Lapp/flux/phone/Main$PadWindow;->scrim:Landroid/view/View;

    new-instance v2, Lapp/flux/phone/Main$PadWindow$$ExternalSyntheticLambda1;

    invoke-direct {v2, p0}, Lapp/flux/phone/Main$PadWindow$$ExternalSyntheticLambda1;-><init>(Lapp/flux/phone/Main$PadWindow;)V

    invoke-virtual {v0, v2}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 3430
    new-instance v0, Landroid/widget/FrameLayout;

    iget-object v2, p0, Lapp/flux/phone/Main$PadWindow;->this$0:Lapp/flux/phone/Main;

    invoke-direct {v0, v2}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lapp/flux/phone/Main$PadWindow;->panel:Landroid/widget/FrameLayout;

    .line 3431
    iget-object v0, p0, Lapp/flux/phone/Main$PadWindow;->panel:Landroid/widget/FrameLayout;

    const/4 v2, 0x1

    invoke-virtual {v0, v2}, Landroid/widget/FrameLayout;->setClickable(Z)V

    .line 3432
    iget-object v0, p0, Lapp/flux/phone/Main$PadWindow;->this$0:Lapp/flux/phone/Main;

    iget-object v3, p0, Lapp/flux/phone/Main$PadWindow;->panel:Landroid/widget/FrameLayout;

    invoke-virtual {v0, v3}, Lapp/flux/phone/Main;->sheetSurface(Landroid/view/View;)V

    .line 3433
    iget-object v0, p0, Lapp/flux/phone/Main$PadWindow;->panel:Landroid/widget/FrameLayout;

    invoke-virtual {v0, v2}, Landroid/widget/FrameLayout;->setClipToOutline(Z)V

    .line 3434
    iget-object v0, p0, Lapp/flux/phone/Main$PadWindow;->panel:Landroid/widget/FrameLayout;

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->setAlpha(F)V

    .line 3435
    iget-object v0, p0, Lapp/flux/phone/Main$PadWindow;->scene:Landroid/widget/FrameLayout;

    iget-object v1, p0, Lapp/flux/phone/Main$PadWindow;->panel:Landroid/widget/FrameLayout;

    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;

    const/16 v3, 0x50

    const/4 v5, -0x2

    invoke-direct {v2, v4, v5, v3}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    invoke-virtual {v0, v1, v2}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 3436
    nop

    .line 3437
    new-instance v0, Lapp/flux/phone/Main$PadWindow$1;

    iget-object v1, p0, Lapp/flux/phone/Main$PadWindow;->this$0:Lapp/flux/phone/Main;

    invoke-direct {v0, p0, v1}, Lapp/flux/phone/Main$PadWindow$1;-><init>(Lapp/flux/phone/Main$PadWindow;Landroid/content/Context;)V

    .line 3436
    iput-object v0, p0, Lapp/flux/phone/Main$PadWindow;->scroll:Landroid/widget/ScrollView;

    .line 3443
    iget-object v0, p0, Lapp/flux/phone/Main$PadWindow;->scroll:Landroid/widget/ScrollView;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/ScrollView;->setVerticalScrollBarEnabled(Z)V

    .line 3444
    iget-object v0, p0, Lapp/flux/phone/Main$PadWindow;->scroll:Landroid/widget/ScrollView;

    invoke-virtual {v0, p1}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    .line 3445
    iget-object p1, p0, Lapp/flux/phone/Main$PadWindow;->panel:Landroid/widget/FrameLayout;

    iget-object v0, p0, Lapp/flux/phone/Main$PadWindow;->scroll:Landroid/widget/ScrollView;

    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v2, v4, v5}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p1, v0, v2}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 3446
    iget-object p1, p0, Lapp/flux/phone/Main$PadWindow;->scene:Landroid/widget/FrameLayout;

    .line 3447
    new-instance v0, Lapp/flux/phone/Main$PadWindow$$ExternalSyntheticLambda2;

    invoke-direct {v0, p0}, Lapp/flux/phone/Main$PadWindow$$ExternalSyntheticLambda2;-><init>(Lapp/flux/phone/Main$PadWindow;)V

    .line 3446
    invoke-virtual {p1, v0}, Landroid/widget/FrameLayout;->setOnApplyWindowInsetsListener(Landroid/view/View$OnApplyWindowInsetsListener;)V

    .line 3459
    iget-object p1, p0, Lapp/flux/phone/Main$PadWindow;->scene:Landroid/widget/FrameLayout;

    invoke-virtual {p0, p1}, Lapp/flux/phone/Main$PadWindow;->setContentView(Landroid/view/View;)V

    .line 3460
    invoke-virtual {p0}, Lapp/flux/phone/Main$PadWindow;->getWindow()Landroid/view/Window;

    move-result-object p1

    .line 3461
    invoke-virtual {p1, v1}, Landroid/view/Window;->setDecorFitsSystemWindows(Z)V

    .line 3462
    const v0, 0x106000d

    invoke-virtual {p1, v0}, Landroid/view/Window;->setBackgroundDrawableResource(I)V

    .line 3463
    invoke-virtual {p1, v1}, Landroid/view/Window;->setNavigationBarColor(I)V

    .line 3464
    invoke-virtual {p1, v1}, Landroid/view/Window;->setStatusBarColor(I)V

    .line 3465
    invoke-virtual {p1, v1}, Landroid/view/Window;->setStatusBarContrastEnforced(Z)V

    .line 3466
    const/high16 v0, -0x80000000

    invoke-virtual {p1, v0}, Landroid/view/Window;->addFlags(I)V

    .line 3467
    nop

    .line 3468
    nop

    .line 3467
    const/high16 v0, 0xc000000

    invoke-virtual {p1, v0}, Landroid/view/Window;->clearFlags(I)V

    .line 3470
    invoke-virtual {p1, v1}, Landroid/view/Window;->setNavigationBarContrastEnforced(Z)V

    .line 3471
    invoke-virtual {p1, v1}, Landroid/view/Window;->setNavigationBarDividerColor(I)V

    .line 3472
    iget-object v0, p0, Lapp/flux/phone/Main$PadWindow;->this$0:Lapp/flux/phone/Main;

    iget v0, v0, Lapp/flux/phone/Main;->FG:I

    const v2, -0xe6e3df

    if-ne v0, v2, :cond_0

    iget-object v0, p0, Lapp/flux/phone/Main$PadWindow;->this$0:Lapp/flux/phone/Main;

    const/16 v2, 0x10

    invoke-virtual {v0, p1, v2, v2}, Lapp/flux/phone/Main;->bars(Landroid/view/Window;II)V

    .line 3473
    :cond_0
    invoke-virtual {p1, v1}, Landroid/view/Window;->setWindowAnimations(I)V

    .line 3474
    const/4 v0, 0x2

    invoke-virtual {p1, v0}, Landroid/view/Window;->clearFlags(I)V

    .line 3475
    const/4 v0, 0x3

    invoke-virtual {p1, v0}, Landroid/view/Window;->setSoftInputMode(I)V

    .line 3476
    invoke-virtual {p0}, Lapp/flux/phone/Main$PadWindow;->show()V

    .line 3477
    invoke-virtual {p1, v4, v4}, Landroid/view/Window;->setLayout(II)V

    .line 3478
    iget-object p1, p0, Lapp/flux/phone/Main$PadWindow;->scene:Landroid/widget/FrameLayout;

    .line 3479
    invoke-virtual {p1}, Landroid/widget/FrameLayout;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object p1

    .line 3481
    new-instance v0, Lapp/flux/phone/Main$PadWindow$2;

    invoke-direct {v0, p0}, Lapp/flux/phone/Main$PadWindow$2;-><init>(Lapp/flux/phone/Main$PadWindow;)V

    .line 3480
    invoke-virtual {p1, v0}, Landroid/view/ViewTreeObserver;->addOnPreDrawListener(Landroid/view/ViewTreeObserver$OnPreDrawListener;)V

    .line 3491
    return-void
.end method
