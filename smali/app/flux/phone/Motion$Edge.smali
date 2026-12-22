.class Lapp/flux/phone/Motion$Edge;
.super Landroid/view/View;
.source "Motion.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lapp/flux/phone/Motion;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "Edge"
.end annotation


# instance fields
.field anim:Landroid/animation/ValueAnimator;

.field paint:Landroid/graphics/Paint;

.field width:F


# direct methods
.method constructor <init>(Lapp/flux/phone/Base;)V
    .locals 3

    .line 179
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 174
    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lapp/flux/phone/Motion$Edge;->paint:Landroid/graphics/Paint;

    .line 180
    const/high16 v0, 0x40800000    # 4.0f

    invoke-virtual {p1, v0}, Lapp/flux/phone/Base;->d(F)I

    move-result v0

    int-to-float v0, v0

    iput v0, p0, Lapp/flux/phone/Motion$Edge;->width:F

    .line 181
    iget-object v0, p0, Lapp/flux/phone/Motion$Edge;->paint:Landroid/graphics/Paint;

    iget v1, p1, Lapp/flux/phone/Base;->accent:I

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 182
    iget-object v0, p0, Lapp/flux/phone/Motion$Edge;->paint:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 183
    iget-object v0, p0, Lapp/flux/phone/Motion$Edge;->paint:Landroid/graphics/Paint;

    iget v1, p0, Lapp/flux/phone/Motion$Edge;->width:F

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 184
    const/4 v0, 0x3

    new-array v0, v0, [F

    fill-array-data v0, :array_0

    invoke-static {v0}, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;

    move-result-object v0

    iput-object v0, p0, Lapp/flux/phone/Motion$Edge;->anim:Landroid/animation/ValueAnimator;

    .line 185
    iget-object v0, p0, Lapp/flux/phone/Motion$Edge;->anim:Landroid/animation/ValueAnimator;

    const/16 v1, 0x960

    invoke-virtual {p1, v1}, Lapp/flux/phone/Base;->ms(I)I

    move-result p1

    int-to-long v1, p1

    invoke-virtual {v0, v1, v2}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    .line 186
    iget-object p1, p0, Lapp/flux/phone/Motion$Edge;->anim:Landroid/animation/ValueAnimator;

    const/4 v0, -0x1

    invoke-virtual {p1, v0}, Landroid/animation/ValueAnimator;->setRepeatCount(I)V

    .line 187
    iget-object p1, p0, Lapp/flux/phone/Motion$Edge;->anim:Landroid/animation/ValueAnimator;

    .line 188
    new-instance v0, Lapp/flux/phone/Motion$Edge$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0}, Lapp/flux/phone/Motion$Edge$$ExternalSyntheticLambda0;-><init>(Lapp/flux/phone/Motion$Edge;)V

    .line 187
    invoke-virtual {p1, v0}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    .line 191
    return-void

    :array_0
    .array-data 4
        0x3e800000    # 0.25f
        0x3f800000    # 1.0f
        0x3e800000    # 0.25f
    .end array-data
.end method


# virtual methods
.method synthetic lambda$0$app-flux-phone-Motion$Edge(Landroid/animation/ValueAnimator;)V
    .locals 0

    .line 189
    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->getAnimatedValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Float;

    invoke-virtual {p1}, Ljava/lang/Float;->floatValue()F

    move-result p1

    invoke-virtual {p0, p1}, Lapp/flux/phone/Motion$Edge;->setAlpha(F)V

    .line 190
    return-void
.end method

.method protected onAttachedToWindow()V
    .locals 1

    .line 194
    invoke-super {p0}, Landroid/view/View;->onAttachedToWindow()V

    .line 195
    invoke-static {}, Landroid/animation/ValueAnimator;->areAnimatorsEnabled()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lapp/flux/phone/Motion$Edge;->anim:Landroid/animation/ValueAnimator;

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->start()V

    .line 196
    :cond_0
    return-void
.end method

.method protected onDetachedFromWindow()V
    .locals 1

    .line 199
    iget-object v0, p0, Lapp/flux/phone/Motion$Edge;->anim:Landroid/animation/ValueAnimator;

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->cancel()V

    .line 200
    invoke-super {p0}, Landroid/view/View;->onDetachedFromWindow()V

    .line 201
    return-void
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 10

    .line 204
    iget v0, p0, Lapp/flux/phone/Motion$Edge;->width:F

    const/high16 v1, 0x40e00000    # 7.0f

    mul-float v8, v0, v1

    .line 205
    nop

    .line 206
    iget v0, p0, Lapp/flux/phone/Motion$Edge;->width:F

    const/high16 v1, 0x40000000    # 2.0f

    div-float v3, v0, v1

    iget v0, p0, Lapp/flux/phone/Motion$Edge;->width:F

    div-float v4, v0, v1

    invoke-virtual {p0}, Lapp/flux/phone/Motion$Edge;->getWidth()I

    move-result v0

    int-to-float v0, v0

    iget v2, p0, Lapp/flux/phone/Motion$Edge;->width:F

    div-float/2addr v2, v1

    sub-float v5, v0, v2

    invoke-virtual {p0}, Lapp/flux/phone/Motion$Edge;->getHeight()I

    move-result v0

    int-to-float v0, v0

    iget v2, p0, Lapp/flux/phone/Motion$Edge;->width:F

    div-float/2addr v2, v1

    sub-float v6, v0, v2

    iget-object v9, p0, Lapp/flux/phone/Motion$Edge;->paint:Landroid/graphics/Paint;

    .line 205
    move-object v2, p1

    move v7, v8

    invoke-virtual/range {v2 .. v9}, Landroid/graphics/Canvas;->drawRoundRect(FFFFFFLandroid/graphics/Paint;)V

    .line 207
    return-void
.end method
