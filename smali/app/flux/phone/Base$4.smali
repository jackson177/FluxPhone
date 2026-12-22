.class Lapp/flux/phone/Base$4;
.super Ljava/lang/Object;
.source "Base.java"

# interfaces
.implements Landroid/view/View$OnTouchListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lapp/flux/phone/Base;->ringActions(Landroid/widget/LinearLayout;ILjava/lang/Runnable;Ljava/lang/Runnable;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field armed:Z

.field limit:F

.field moving:Z

.field final synthetic this$0:Lapp/flux/phone/Base;

.field private final synthetic val$answer:Ljava/lang/Runnable;

.field private final synthetic val$decline:Ljava/lang/Runnable;

.field private final synthetic val$dual:Z

.field private final synthetic val$hint:Landroid/widget/TextView;

.field private final synthetic val$mode:I

.field private final synthetic val$thumb:Landroid/widget/TextView;

.field private final synthetic val$vertical:Z

.field x:F

.field y:F


# direct methods
.method constructor <init>(Lapp/flux/phone/Base;Landroid/widget/TextView;ZZLandroid/widget/TextView;ILjava/lang/Runnable;Ljava/lang/Runnable;)V
    .locals 0

    .line 773
    iput-object p1, p0, Lapp/flux/phone/Base$4;->this$0:Lapp/flux/phone/Base;

    iput-object p2, p0, Lapp/flux/phone/Base$4;->val$thumb:Landroid/widget/TextView;

    iput-boolean p3, p0, Lapp/flux/phone/Base$4;->val$vertical:Z

    iput-boolean p4, p0, Lapp/flux/phone/Base$4;->val$dual:Z

    iput-object p5, p0, Lapp/flux/phone/Base$4;->val$hint:Landroid/widget/TextView;

    iput p6, p0, Lapp/flux/phone/Base$4;->val$mode:I

    iput-object p7, p0, Lapp/flux/phone/Base$4;->val$answer:Ljava/lang/Runnable;

    iput-object p8, p0, Lapp/flux/phone/Base$4;->val$decline:Ljava/lang/Runnable;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .locals 9

    .line 778
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    .line 779
    const/high16 v1, 0x3f800000    # 1.0f

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x1

    if-nez v0, :cond_5

    .line 780
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    iput v0, p0, Lapp/flux/phone/Base$4;->x:F

    .line 781
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getY()F

    move-result p2

    iput p2, p0, Lapp/flux/phone/Base$4;->y:F

    .line 782
    iget p2, p0, Lapp/flux/phone/Base$4;->x:F

    iget-object v0, p0, Lapp/flux/phone/Base$4;->val$thumb:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->getX()F

    move-result v0

    sub-float/2addr p2, v0

    iget-object v0, p0, Lapp/flux/phone/Base$4;->val$thumb:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->getWidth()I

    move-result v0

    int-to-float v0, v0

    const/high16 v5, 0x40000000    # 2.0f

    div-float/2addr v0, v5

    sub-float/2addr p2, v0

    invoke-static {p2}, Ljava/lang/Math;->abs(F)F

    move-result p2

    iget-object v0, p0, Lapp/flux/phone/Base$4;->this$0:Lapp/flux/phone/Base;

    const/high16 v6, 0x42180000    # 38.0f

    invoke-virtual {v0, v6}, Lapp/flux/phone/Base;->d(F)I

    move-result v0

    int-to-float v0, v0

    cmpl-float p2, p2, v0

    if-gtz p2, :cond_4

    .line 783
    iget p2, p0, Lapp/flux/phone/Base$4;->y:F

    iget-object v0, p0, Lapp/flux/phone/Base$4;->val$thumb:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->getY()F

    move-result v0

    sub-float/2addr p2, v0

    iget-object v0, p0, Lapp/flux/phone/Base$4;->val$thumb:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->getHeight()I

    move-result v0

    int-to-float v0, v0

    div-float/2addr v0, v5

    sub-float/2addr p2, v0

    invoke-static {p2}, Ljava/lang/Math;->abs(F)F

    move-result p2

    iget-object v0, p0, Lapp/flux/phone/Base$4;->this$0:Lapp/flux/phone/Base;

    invoke-virtual {v0, v6}, Lapp/flux/phone/Base;->d(F)I

    move-result v0

    int-to-float v0, v0

    cmpl-float p2, p2, v0

    if-lez p2, :cond_0

    goto :goto_1

    .line 784
    :cond_0
    iget-boolean p2, p0, Lapp/flux/phone/Base$4;->val$vertical:Z

    const/high16 v0, 0x42940000    # 74.0f

    if-eqz p2, :cond_1

    invoke-virtual {p1}, Landroid/view/View;->getHeight()I

    move-result p2

    iget-object v1, p0, Lapp/flux/phone/Base$4;->this$0:Lapp/flux/phone/Base;

    invoke-virtual {v1, v0}, Lapp/flux/phone/Base;->d(F)I

    move-result v0

    sub-int/2addr p2, v0

    int-to-float p2, p2

    goto :goto_0

    :cond_1
    invoke-virtual {p1}, Landroid/view/View;->getWidth()I

    move-result p2

    iget-object v6, p0, Lapp/flux/phone/Base$4;->this$0:Lapp/flux/phone/Base;

    invoke-virtual {v6, v0}, Lapp/flux/phone/Base;->d(F)I

    move-result v0

    sub-int/2addr p2, v0

    int-to-float p2, p2

    iget-boolean v0, p0, Lapp/flux/phone/Base$4;->val$dual:Z

    if-eqz v0, :cond_2

    move v1, v5

    :cond_2
    div-float/2addr p2, v1

    :goto_0
    iput p2, p0, Lapp/flux/phone/Base$4;->limit:F

    .line 785
    iget p2, p0, Lapp/flux/phone/Base$4;->limit:F

    cmpg-float p2, p2, v2

    if-gtz p2, :cond_3

    return v3

    .line 786
    :cond_3
    iget-object p2, p0, Lapp/flux/phone/Base$4;->val$thumb:Landroid/widget/TextView;

    invoke-virtual {p2}, Landroid/widget/TextView;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object p2

    invoke-virtual {p2}, Landroid/view/ViewPropertyAnimator;->cancel()V

    .line 787
    iget-object p2, p0, Lapp/flux/phone/Base$4;->val$hint:Landroid/widget/TextView;

    invoke-virtual {p2}, Landroid/widget/TextView;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object p2

    invoke-virtual {p2}, Landroid/view/ViewPropertyAnimator;->cancel()V

    .line 788
    iget p2, p0, Lapp/flux/phone/Base$4;->x:F

    iget-object v0, p0, Lapp/flux/phone/Base$4;->val$thumb:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->getTranslationX()F

    move-result v0

    sub-float/2addr p2, v0

    iput p2, p0, Lapp/flux/phone/Base$4;->x:F

    .line 789
    iget p2, p0, Lapp/flux/phone/Base$4;->y:F

    iget-object v0, p0, Lapp/flux/phone/Base$4;->val$thumb:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->getTranslationY()F

    move-result v0

    sub-float/2addr p2, v0

    iput p2, p0, Lapp/flux/phone/Base$4;->y:F

    .line 790
    iput-boolean v4, p0, Lapp/flux/phone/Base$4;->moving:Z

    .line 791
    iput-boolean v3, p0, Lapp/flux/phone/Base$4;->armed:Z

    .line 792
    invoke-virtual {p1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object p1

    invoke-interface {p1, v4}, Landroid/view/ViewParent;->requestDisallowInterceptTouchEvent(Z)V

    .line 793
    return v4

    .line 783
    :cond_4
    :goto_1
    return v3

    .line 795
    :cond_5
    iget-boolean v5, p0, Lapp/flux/phone/Base$4;->moving:Z

    if-nez v5, :cond_6

    return v3

    .line 796
    :cond_6
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getX()F

    move-result v5

    iget v6, p0, Lapp/flux/phone/Base$4;->x:F

    sub-float/2addr v5, v6

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getY()F

    move-result p2

    iget v6, p0, Lapp/flux/phone/Base$4;->y:F

    sub-float/2addr p2, v6

    iget-boolean v6, p0, Lapp/flux/phone/Base$4;->val$vertical:Z

    if-eqz v6, :cond_7

    neg-float v6, p2

    goto :goto_2

    :cond_7
    move v6, v5

    .line 797
    :goto_2
    iget v7, p0, Lapp/flux/phone/Base$4;->val$mode:I

    iget-boolean v8, p0, Lapp/flux/phone/Base$4;->val$vertical:Z

    if-eqz v8, :cond_8

    goto :goto_3

    :cond_8
    move v5, p2

    :goto_3
    iget p2, p0, Lapp/flux/phone/Base$4;->limit:F

    invoke-static {v7, v6, v5, p2}, Lapp/flux/phone/Ring;->result(IFFF)I

    move-result p2

    .line 798
    const/4 v5, 0x2

    const/16 v7, 0x20

    if-ne v0, v5, :cond_13

    .line 799
    iget p1, p0, Lapp/flux/phone/Base$4;->limit:F

    iget-boolean v0, p0, Lapp/flux/phone/Base$4;->val$dual:Z

    if-eqz v0, :cond_9

    iget v0, p0, Lapp/flux/phone/Base$4;->limit:F

    neg-float v2, v0

    :cond_9
    invoke-static {v2, v6}, Ljava/lang/Math;->max(FF)F

    move-result v0

    invoke-static {p1, v0}, Ljava/lang/Math;->min(FF)F

    move-result p1

    .line 800
    iget-boolean v0, p0, Lapp/flux/phone/Base$4;->val$vertical:Z

    if-eqz v0, :cond_a

    iget-object v0, p0, Lapp/flux/phone/Base$4;->val$thumb:Landroid/widget/TextView;

    neg-float v2, p1

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setTranslationY(F)V

    goto :goto_4

    .line 801
    :cond_a
    iget-object v0, p0, Lapp/flux/phone/Base$4;->val$thumb:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTranslationX(F)V

    .line 802
    :goto_4
    iget-boolean v0, p0, Lapp/flux/phone/Base$4;->val$dual:Z

    if-nez v0, :cond_b

    iget-object v0, p0, Lapp/flux/phone/Base$4;->val$hint:Landroid/widget/TextView;

    iget v2, p0, Lapp/flux/phone/Base$4;->limit:F

    div-float/2addr p1, v2

    invoke-static {p1}, Ljava/lang/Math;->abs(F)F

    move-result p1

    sub-float/2addr v1, p1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setAlpha(F)V

    .line 803
    :cond_b
    if-eqz p2, :cond_c

    move p1, v4

    goto :goto_5

    :cond_c
    move p1, v3

    :goto_5
    iget-boolean v0, p0, Lapp/flux/phone/Base$4;->armed:Z

    if-eq p1, v0, :cond_e

    .line 804
    if-eqz p2, :cond_d

    move v3, v4

    :cond_d
    iput-boolean v3, p0, Lapp/flux/phone/Base$4;->armed:Z

    .line 805
    iget-boolean p1, p0, Lapp/flux/phone/Base$4;->armed:Z

    if-eqz p1, :cond_e

    iget-object p1, p0, Lapp/flux/phone/Base$4;->this$0:Lapp/flux/phone/Base;

    iget-object v0, p0, Lapp/flux/phone/Base$4;->val$thumb:Landroid/widget/TextView;

    invoke-virtual {p1, v0}, Lapp/flux/phone/Base;->buzz(Landroid/view/View;)V

    .line 807
    :cond_e
    iget-boolean p1, p0, Lapp/flux/phone/Base$4;->val$dual:Z

    if-eqz p1, :cond_12

    .line 808
    if-nez p2, :cond_f

    iget-object p1, p0, Lapp/flux/phone/Base$4;->this$0:Lapp/flux/phone/Base;

    iget p1, p1, Lapp/flux/phone/Base;->accent:I

    goto :goto_6

    :cond_f
    iget-object p1, p0, Lapp/flux/phone/Base$4;->this$0:Lapp/flux/phone/Base;

    if-lez p2, :cond_10

    iget p1, p1, Lapp/flux/phone/Base;->GREEN:I

    goto :goto_6

    :cond_10
    iget p1, p1, Lapp/flux/phone/Base;->RED:I

    .line 809
    :goto_6
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    iget-object v0, p0, Lapp/flux/phone/Base$4;->val$thumb:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->getTag()Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/lang/Integer;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_12

    .line 810
    iget-object p2, p0, Lapp/flux/phone/Base$4;->val$thumb:Landroid/widget/TextView;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {p2, v0}, Landroid/widget/TextView;->setTag(Ljava/lang/Object;)V

    .line 811
    iget-object p2, p0, Lapp/flux/phone/Base$4;->this$0:Lapp/flux/phone/Base;

    iget-object v0, p0, Lapp/flux/phone/Base$4;->val$thumb:Landroid/widget/TextView;

    iget-boolean v1, p0, Lapp/flux/phone/Base$4;->armed:Z

    if-eqz v1, :cond_11

    const/16 v7, 0x16

    :cond_11
    invoke-virtual {p2, v0, p1, v7}, Lapp/flux/phone/Base;->bg(Landroid/view/View;II)V

    .line 814
    :cond_12
    return v4

    .line 816
    :cond_13
    if-eq v0, v4, :cond_14

    .line 817
    const/4 v5, 0x3

    if-eq v0, v5, :cond_14

    .line 818
    const/4 v5, 0x5

    if-ne v0, v5, :cond_17

    .line 819
    :cond_14
    iput-boolean v3, p0, Lapp/flux/phone/Base$4;->moving:Z

    .line 820
    invoke-virtual {p1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object p1

    invoke-interface {p1, v3}, Landroid/view/ViewParent;->requestDisallowInterceptTouchEvent(Z)V

    .line 821
    iget-boolean p1, p0, Lapp/flux/phone/Base$4;->val$dual:Z

    if-eqz p1, :cond_15

    .line 822
    iget-object p1, p0, Lapp/flux/phone/Base$4;->val$thumb:Landroid/widget/TextView;

    iget-object v3, p0, Lapp/flux/phone/Base$4;->this$0:Lapp/flux/phone/Base;

    iget v3, v3, Lapp/flux/phone/Base;->accent:I

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {p1, v3}, Landroid/widget/TextView;->setTag(Ljava/lang/Object;)V

    .line 823
    iget-object p1, p0, Lapp/flux/phone/Base$4;->this$0:Lapp/flux/phone/Base;

    iget-object v3, p0, Lapp/flux/phone/Base$4;->val$thumb:Landroid/widget/TextView;

    iget-object v5, p0, Lapp/flux/phone/Base$4;->this$0:Lapp/flux/phone/Base;

    iget v5, v5, Lapp/flux/phone/Base;->accent:I

    invoke-virtual {p1, v3, v5, v7}, Lapp/flux/phone/Base;->bg(Landroid/view/View;II)V

    .line 825
    :cond_15
    iget-object p1, p0, Lapp/flux/phone/Base$4;->val$thumb:Landroid/widget/TextView;

    .line 826
    invoke-virtual {p1}, Landroid/widget/TextView;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    .line 827
    invoke-virtual {p1, v2}, Landroid/view/ViewPropertyAnimator;->translationX(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    .line 828
    invoke-virtual {p1, v2}, Landroid/view/ViewPropertyAnimator;->translationY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    .line 829
    iget-object v2, p0, Lapp/flux/phone/Base$4;->this$0:Lapp/flux/phone/Base;

    const/16 v3, 0xe6

    invoke-virtual {v2, v3}, Lapp/flux/phone/Base;->ms(I)I

    move-result v2

    int-to-long v2, v2

    invoke-virtual {p1, v2, v3}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    .line 830
    sget-object v2, Lapp/flux/phone/Base;->ease:Landroid/view/animation/Interpolator;

    invoke-virtual {p1, v2}, Landroid/view/ViewPropertyAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    .line 831
    invoke-virtual {p1}, Landroid/view/ViewPropertyAnimator;->start()V

    .line 832
    iget-object p1, p0, Lapp/flux/phone/Base$4;->val$hint:Landroid/widget/TextView;

    invoke-virtual {p1}, Landroid/widget/TextView;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    invoke-virtual {p1, v1}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    iget-object v1, p0, Lapp/flux/phone/Base$4;->this$0:Lapp/flux/phone/Base;

    const/16 v2, 0xbe

    invoke-virtual {v1, v2}, Lapp/flux/phone/Base;->ms(I)I

    move-result v1

    int-to-long v1, v1

    invoke-virtual {p1, v1, v2}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    sget-object v1, Lapp/flux/phone/Base;->ease:Landroid/view/animation/Interpolator;

    invoke-virtual {p1, v1}, Landroid/view/ViewPropertyAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/ViewPropertyAnimator;->start()V

    .line 833
    if-ne v0, v4, :cond_17

    if-eqz p2, :cond_17

    if-lez p2, :cond_16

    iget-object p1, p0, Lapp/flux/phone/Base$4;->val$answer:Ljava/lang/Runnable;

    goto :goto_7

    :cond_16
    iget-object p1, p0, Lapp/flux/phone/Base$4;->val$decline:Ljava/lang/Runnable;

    :goto_7
    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    .line 835
    :cond_17
    return v4
.end method
