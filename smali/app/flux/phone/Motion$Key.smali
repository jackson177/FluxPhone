.class Lapp/flux/phone/Motion$Key;
.super Landroid/widget/LinearLayout;
.source "Motion.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lapp/flux/phone/Motion;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "Key"
.end annotation


# instance fields
.field final app:Lapp/flux/phone/Base;

.field final color:Landroid/graphics/drawable/GradientDrawable;

.field motion:Landroid/animation/ValueAnimator;

.field pressedAmount:F


# direct methods
.method constructor <init>(Lapp/flux/phone/Base;)V
    .locals 2

    .line 148
    invoke-direct {p0, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 149
    iput-object p1, p0, Lapp/flux/phone/Motion$Key;->app:Lapp/flux/phone/Base;

    .line 150
    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lapp/flux/phone/Motion$Key;->setOrientation(I)V

    .line 151
    const/16 v0, 0x11

    invoke-virtual {p0, v0}, Lapp/flux/phone/Motion$Key;->setGravity(I)V

    .line 152
    iget v0, p1, Lapp/flux/phone/Base;->SOFT:I

    const/high16 v1, 0x42400000    # 48.0f

    invoke-virtual {p1, v0, v1}, Lapp/flux/phone/Base;->shape(IF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object p1

    iput-object p1, p0, Lapp/flux/phone/Motion$Key;->color:Landroid/graphics/drawable/GradientDrawable;

    .line 153
    iget-object p1, p0, Lapp/flux/phone/Motion$Key;->color:Landroid/graphics/drawable/GradientDrawable;

    invoke-virtual {p0, p1}, Lapp/flux/phone/Motion$Key;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 154
    return-void
.end method


# virtual methods
.method protected dispatchSetPressed(Z)V
    .locals 4

    .line 157
    invoke-super {p0, p1}, Landroid/widget/LinearLayout;->dispatchSetPressed(Z)V

    .line 158
    iget-object v0, p0, Lapp/flux/phone/Motion$Key;->color:Landroid/graphics/drawable/GradientDrawable;

    if-nez v0, :cond_0

    return-void

    .line 159
    :cond_0
    iget-object v0, p0, Lapp/flux/phone/Motion$Key;->motion:Landroid/animation/ValueAnimator;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lapp/flux/phone/Motion$Key;->motion:Landroid/animation/ValueAnimator;

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->cancel()V

    .line 160
    :cond_1
    iget v0, p0, Lapp/flux/phone/Motion$Key;->pressedAmount:F

    int-to-float v1, p1

    const/4 v2, 0x2

    new-array v2, v2, [F

    const/4 v3, 0x0

    aput v0, v2, v3

    const/4 v0, 0x1

    aput v1, v2, v0

    invoke-static {v2}, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;

    move-result-object v0

    iput-object v0, p0, Lapp/flux/phone/Motion$Key;->motion:Landroid/animation/ValueAnimator;

    .line 161
    iget-object v0, p0, Lapp/flux/phone/Motion$Key;->motion:Landroid/animation/ValueAnimator;

    if-eqz p1, :cond_2

    const/16 v1, 0x41

    goto :goto_0

    :cond_2
    const/16 v1, 0x91

    :goto_0
    int-to-long v1, v1

    invoke-virtual {v0, v1, v2}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    .line 162
    iget-object v0, p0, Lapp/flux/phone/Motion$Key;->motion:Landroid/animation/ValueAnimator;

    if-eqz p1, :cond_3

    sget-object p1, Lapp/flux/phone/Motion;->fast:Landroid/view/animation/Interpolator;

    goto :goto_1

    :cond_3
    sget-object p1, Lapp/flux/phone/Motion;->spring:Landroid/view/animation/Interpolator;

    :goto_1
    invoke-virtual {v0, p1}, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    .line 163
    iget-object p1, p0, Lapp/flux/phone/Motion$Key;->motion:Landroid/animation/ValueAnimator;

    .line 164
    new-instance v0, Lapp/flux/phone/Motion$Key$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0}, Lapp/flux/phone/Motion$Key$$ExternalSyntheticLambda0;-><init>(Lapp/flux/phone/Motion$Key;)V

    .line 163
    invoke-virtual {p1, v0}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    .line 169
    iget-object p1, p0, Lapp/flux/phone/Motion$Key;->motion:Landroid/animation/ValueAnimator;

    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->start()V

    .line 170
    return-void
.end method

.method synthetic lambda$0$app-flux-phone-Motion$Key(Landroid/animation/ValueAnimator;)V
    .locals 4

    .line 165
    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->getAnimatedValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Float;

    invoke-virtual {p1}, Ljava/lang/Float;->floatValue()F

    move-result p1

    iput p1, p0, Lapp/flux/phone/Motion$Key;->pressedAmount:F

    .line 166
    iget-object p1, p0, Lapp/flux/phone/Motion$Key;->color:Landroid/graphics/drawable/GradientDrawable;

    invoke-virtual {p0}, Lapp/flux/phone/Motion$Key;->getHeight()I

    move-result v0

    int-to-float v0, v0

    const v1, 0x3e75c28f    # 0.24f

    iget v2, p0, Lapp/flux/phone/Motion$Key;->pressedAmount:F

    mul-float/2addr v2, v1

    const/high16 v1, 0x3f000000    # 0.5f

    sub-float/2addr v1, v2

    mul-float/2addr v0, v1

    invoke-virtual {p1, v0}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 167
    iget-object p1, p0, Lapp/flux/phone/Motion$Key;->color:Landroid/graphics/drawable/GradientDrawable;

    iget-object v0, p0, Lapp/flux/phone/Motion$Key;->app:Lapp/flux/phone/Base;

    iget v0, v0, Lapp/flux/phone/Base;->SOFT:I

    iget-object v1, p0, Lapp/flux/phone/Motion$Key;->app:Lapp/flux/phone/Base;

    iget v1, v1, Lapp/flux/phone/Base;->accent:I

    const/4 v2, 0x0

    iget v3, p0, Lapp/flux/phone/Motion$Key;->pressedAmount:F

    invoke-static {v2, v3}, Ljava/lang/Math;->max(FF)F

    move-result v2

    const v3, 0x3eae147b    # 0.34f

    mul-float/2addr v2, v3

    invoke-static {v0, v1, v2}, Lapp/flux/phone/Base;->tone(IIF)I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 168
    return-void
.end method
