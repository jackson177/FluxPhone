.class Lapp/flux/phone/Base$3;
.super Ljava/lang/Object;
.source "Base.java"

# interfaces
.implements Landroid/view/View$OnTouchListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lapp/flux/phone/Base;->showPad(Landroid/widget/LinearLayout;Ljava/util/function/Consumer;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field amount:F

.field animator:Landroid/animation/ValueAnimator;

.field release:Ljava/lang/Runnable;

.field final synthetic this$0:Lapp/flux/phone/Base;

.field private final synthetic val$cell:Landroid/widget/LinearLayout;

.field private final synthetic val$corners:[F

.field private final synthetic val$design:I

.field private final synthetic val$normal:Landroid/graphics/drawable/GradientDrawable;

.field private final synthetic val$numeral:Landroid/widget/TextView;

.field private final synthetic val$rest:[F

.field private final synthetic val$row:Landroid/widget/LinearLayout;


# direct methods
.method constructor <init>(Lapp/flux/phone/Base;ILandroid/widget/LinearLayout;[F[FLandroid/graphics/drawable/GradientDrawable;Landroid/widget/LinearLayout;Landroid/widget/TextView;)V
    .locals 0

    .line 607
    iput-object p1, p0, Lapp/flux/phone/Base$3;->this$0:Lapp/flux/phone/Base;

    iput p2, p0, Lapp/flux/phone/Base$3;->val$design:I

    iput-object p3, p0, Lapp/flux/phone/Base$3;->val$cell:Landroid/widget/LinearLayout;

    iput-object p4, p0, Lapp/flux/phone/Base$3;->val$corners:[F

    iput-object p5, p0, Lapp/flux/phone/Base$3;->val$rest:[F

    iput-object p6, p0, Lapp/flux/phone/Base$3;->val$normal:Landroid/graphics/drawable/GradientDrawable;

    iput-object p7, p0, Lapp/flux/phone/Base$3;->val$row:Landroid/widget/LinearLayout;

    iput-object p8, p0, Lapp/flux/phone/Base$3;->val$numeral:Landroid/widget/TextView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 642
    new-instance p1, Lapp/flux/phone/Base$3$$ExternalSyntheticLambda1;

    invoke-direct {p1, p0}, Lapp/flux/phone/Base$3$$ExternalSyntheticLambda1;-><init>(Lapp/flux/phone/Base$3;)V

    iput-object p1, p0, Lapp/flux/phone/Base$3;->release:Ljava/lang/Runnable;

    .line 607
    return-void
.end method


# virtual methods
.method change(FI)V
    .locals 12

    .line 612
    iget-object v0, p0, Lapp/flux/phone/Base$3;->animator:Landroid/animation/ValueAnimator;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lapp/flux/phone/Base$3;->animator:Landroid/animation/ValueAnimator;

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->cancel()V

    .line 613
    :cond_0
    iget v0, p0, Lapp/flux/phone/Base$3;->val$design:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_1

    iget-object v0, p0, Lapp/flux/phone/Base$3;->this$0:Lapp/flux/phone/Base;

    const/high16 v2, 0x41700000    # 15.0f

    invoke-virtual {v0, v2}, Lapp/flux/phone/Base;->d(F)I

    move-result v0

    int-to-float v0, v0

    goto :goto_0

    :cond_1
    iget-object v0, p0, Lapp/flux/phone/Base$3;->val$cell:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getHeight()I

    move-result v0

    int-to-float v0, v0

    const/high16 v2, 0x3f000000    # 0.5f

    mul-float/2addr v0, v2

    :goto_0
    move v6, v0

    .line 614
    iget v0, p0, Lapp/flux/phone/Base$3;->amount:F

    const/4 v2, 0x2

    new-array v2, v2, [F

    const/4 v3, 0x0

    aput v0, v2, v3

    aput p1, v2, v1

    invoke-static {v2}, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;

    move-result-object p1

    iput-object p1, p0, Lapp/flux/phone/Base$3;->animator:Landroid/animation/ValueAnimator;

    .line 615
    iget-object p1, p0, Lapp/flux/phone/Base$3;->animator:Landroid/animation/ValueAnimator;

    iget-object v0, p0, Lapp/flux/phone/Base$3;->this$0:Lapp/flux/phone/Base;

    invoke-virtual {v0, p2}, Lapp/flux/phone/Base;->ms(I)I

    move-result p2

    int-to-long v0, p2

    invoke-virtual {p1, v0, v1}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    .line 616
    iget-object p1, p0, Lapp/flux/phone/Base$3;->animator:Landroid/animation/ValueAnimator;

    sget-object p2, Lapp/flux/phone/Base;->ease:Landroid/view/animation/Interpolator;

    invoke-virtual {p1, p2}, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    .line 617
    iget-object p1, p0, Lapp/flux/phone/Base$3;->animator:Landroid/animation/ValueAnimator;

    .line 618
    iget-object v4, p0, Lapp/flux/phone/Base$3;->val$corners:[F

    iget-object v5, p0, Lapp/flux/phone/Base$3;->val$rest:[F

    iget-object v7, p0, Lapp/flux/phone/Base$3;->val$normal:Landroid/graphics/drawable/GradientDrawable;

    iget v8, p0, Lapp/flux/phone/Base$3;->val$design:I

    iget-object v9, p0, Lapp/flux/phone/Base$3;->val$cell:Landroid/widget/LinearLayout;

    iget-object v10, p0, Lapp/flux/phone/Base$3;->val$row:Landroid/widget/LinearLayout;

    iget-object v11, p0, Lapp/flux/phone/Base$3;->val$numeral:Landroid/widget/TextView;

    new-instance p2, Lapp/flux/phone/Base$3$$ExternalSyntheticLambda0;

    move-object v2, p2

    move-object v3, p0

    invoke-direct/range {v2 .. v11}, Lapp/flux/phone/Base$3$$ExternalSyntheticLambda0;-><init>(Lapp/flux/phone/Base$3;[F[FFLandroid/graphics/drawable/GradientDrawable;ILandroid/widget/LinearLayout;Landroid/widget/LinearLayout;Landroid/widget/TextView;)V

    .line 617
    invoke-virtual {p1, p2}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    .line 639
    iget-object p1, p0, Lapp/flux/phone/Base$3;->animator:Landroid/animation/ValueAnimator;

    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->start()V

    .line 640
    return-void
.end method

.method synthetic lambda$0$app-flux-phone-Base$3()V
    .locals 2

    .line 642
    const/4 v0, 0x0

    const/16 v1, 0xf5

    invoke-virtual {p0, v0, v1}, Lapp/flux/phone/Base$3;->change(FI)V

    return-void
.end method

.method synthetic lambda$1$app-flux-phone-Base$3([F[FFLandroid/graphics/drawable/GradientDrawable;ILandroid/widget/LinearLayout;Landroid/widget/LinearLayout;Landroid/widget/TextView;Landroid/animation/ValueAnimator;)V
    .locals 4

    .line 619
    invoke-virtual {p9}, Landroid/animation/ValueAnimator;->getAnimatedValue()Ljava/lang/Object;

    move-result-object p9

    check-cast p9, Ljava/lang/Float;

    invoke-virtual {p9}, Ljava/lang/Float;->floatValue()F

    move-result p9

    iput p9, p0, Lapp/flux/phone/Base$3;->amount:F

    .line 620
    const/4 p9, 0x0

    move v0, p9

    :goto_0
    const/16 v1, 0x8

    if-lt v0, v1, :cond_5

    .line 622
    invoke-virtual {p4, p1}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadii([F)V

    .line 623
    const/high16 p1, 0x3f800000    # 1.0f

    if-nez p5, :cond_4

    iget-object p2, p0, Lapp/flux/phone/Base$3;->this$0:Lapp/flux/phone/Base;

    iget-object p2, p2, Lapp/flux/phone/Base;->prefs:Landroid/content/SharedPreferences;

    const-string p3, "motionStyle"

    invoke-interface {p2, p3, p9}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result p2

    if-nez p2, :cond_4

    .line 624
    iget p2, p0, Lapp/flux/phone/Base$3;->amount:F

    invoke-static {p2}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p2

    invoke-virtual {p6, p2}, Landroid/widget/LinearLayout;->setTag(Ljava/lang/Object;)V

    .line 625
    move p2, p9

    :goto_1
    invoke-virtual {p7}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result p3

    if-lt p2, p3, :cond_0

    goto :goto_4

    .line 626
    :cond_0
    invoke-virtual {p7, p2}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object p3

    .line 628
    invoke-virtual {p3}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object p5

    instance-of p5, p5, Ljava/lang/Float;

    if-eqz p5, :cond_1

    invoke-virtual {p3}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object p5

    check-cast p5, Ljava/lang/Float;

    invoke-virtual {p5}, Ljava/lang/Float;->floatValue()F

    move-result p5

    goto :goto_2

    :cond_1
    const/4 p5, 0x0

    .line 627
    :goto_2
    nop

    .line 629
    move p6, p9

    :goto_3
    invoke-virtual {p7}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v0

    if-lt p6, v0, :cond_2

    .line 632
    const p6, 0x3d3851ec    # 0.045f

    mul-float/2addr p5, p6

    add-float/2addr p5, p1

    invoke-virtual {p3, p5}, Landroid/view/View;->setScaleX(F)V

    .line 625
    add-int/lit8 p2, p2, 0x2

    goto :goto_1

    .line 630
    :cond_2
    if-eq p2, p6, :cond_3

    invoke-virtual {p7, p6}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v0

    instance-of v0, v0, Ljava/lang/Float;

    if-eqz v0, :cond_3

    .line 631
    invoke-virtual {p7, p6}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Float;

    invoke-virtual {v0}, Ljava/lang/Float;->floatValue()F

    move-result v0

    const v1, 0x3f19999a    # 0.6f

    mul-float/2addr v0, v1

    sub-float/2addr p5, v0

    .line 629
    :cond_3
    add-int/lit8 p6, p6, 0x2

    goto :goto_3

    .line 635
    :cond_4
    :goto_4
    iget-object p2, p0, Lapp/flux/phone/Base$3;->this$0:Lapp/flux/phone/Base;

    iget p2, p2, Lapp/flux/phone/Base;->SOFT:I

    iget-object p3, p0, Lapp/flux/phone/Base$3;->this$0:Lapp/flux/phone/Base;

    iget p3, p3, Lapp/flux/phone/Base;->accent:I

    const p5, 0x3eae147b    # 0.34f

    iget p6, p0, Lapp/flux/phone/Base$3;->amount:F

    mul-float/2addr p6, p5

    invoke-static {p2, p3, p6}, Lapp/flux/phone/Base;->tone(IIF)I

    move-result p2

    invoke-virtual {p4, p2}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 636
    iget p2, p0, Lapp/flux/phone/Base$3;->amount:F

    const p3, 0x3e051eb8    # 0.13f

    mul-float/2addr p2, p3

    sub-float p2, p1, p2

    invoke-virtual {p8, p2}, Landroid/widget/TextView;->setScaleX(F)V

    .line 637
    iget p2, p0, Lapp/flux/phone/Base$3;->amount:F

    mul-float/2addr p2, p3

    sub-float/2addr p1, p2

    invoke-virtual {p8, p1}, Landroid/widget/TextView;->setScaleY(F)V

    .line 638
    return-void

    .line 621
    :cond_5
    aget v1, p2, v0

    aget v2, p2, v0

    sub-float v2, p3, v2

    iget v3, p0, Lapp/flux/phone/Base$3;->amount:F

    mul-float/2addr v2, v3

    add-float/2addr v1, v2

    aput v1, p1, v0

    .line 620
    add-int/lit8 v0, v0, 0x1

    goto/16 :goto_0
.end method

.method public onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .locals 11

    .line 645
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    .line 646
    if-nez v0, :cond_0

    .line 647
    iget-object v1, p0, Lapp/flux/phone/Base$3;->release:Ljava/lang/Runnable;

    invoke-virtual {p1, v1}, Landroid/view/View;->removeCallbacks(Ljava/lang/Runnable;)Z

    .line 648
    const/high16 v1, 0x3f800000    # 1.0f

    const/16 v2, 0x78

    invoke-virtual {p0, v1, v2}, Lapp/flux/phone/Base$3;->change(FI)V

    .line 650
    :cond_0
    const/4 v1, 0x1

    const/4 v2, 0x3

    if-eq v0, v1, :cond_1

    if-ne v0, v2, :cond_3

    .line 651
    :cond_1
    iget-object v1, p0, Lapp/flux/phone/Base$3;->release:Ljava/lang/Runnable;

    invoke-virtual {p1, v1}, Landroid/view/View;->removeCallbacks(Ljava/lang/Runnable;)Z

    .line 652
    nop

    .line 653
    iget-object v1, p0, Lapp/flux/phone/Base$3;->release:Ljava/lang/Runnable;

    .line 654
    const-wide/16 v3, 0x0

    if-ne v0, v2, :cond_2

    goto :goto_0

    :cond_2
    iget-object v0, p0, Lapp/flux/phone/Base$3;->this$0:Lapp/flux/phone/Base;

    const/16 v2, 0x58

    invoke-virtual {v0, v2}, Lapp/flux/phone/Base;->ms(I)I

    move-result v0

    int-to-long v5, v0

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getEventTime()J

    move-result-wide v7

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getDownTime()J

    move-result-wide v9

    sub-long/2addr v7, v9

    sub-long/2addr v5, v7

    invoke-static {v3, v4, v5, v6}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v3

    .line 652
    :goto_0
    invoke-virtual {p1, v1, v3, v4}, Landroid/view/View;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 656
    :cond_3
    const/4 p1, 0x0

    return p1
.end method
