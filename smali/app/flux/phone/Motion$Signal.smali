.class Lapp/flux/phone/Motion$Signal;
.super Landroid/view/View;
.source "Motion.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lapp/flux/phone/Motion;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "Signal"
.end annotation


# instance fields
.field breathe:Z

.field count:I

.field ink:Landroid/graphics/Paint;

.field phase:F

.field pulse:Landroid/animation/ValueAnimator;

.field target:Lapp/flux/phone/Monogram;

.field waves:Z


# direct methods
.method constructor <init>(Lapp/flux/phone/Base;Lapp/flux/phone/Monogram;)V
    .locals 2

    .line 70
    const/4 v0, 0x1

    invoke-direct {p0, p1, v0}, Lapp/flux/phone/Motion$Signal;-><init>(Lapp/flux/phone/Base;Z)V

    .line 71
    iput-object p2, p0, Lapp/flux/phone/Motion$Signal;->target:Lapp/flux/phone/Monogram;

    .line 72
    iget-object p1, p1, Lapp/flux/phone/Base;->prefs:Landroid/content/SharedPreferences;

    const-string p2, "motionStyle"

    const/4 v1, 0x0

    invoke-interface {p1, p2, v1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result p1

    if-nez p1, :cond_0

    goto :goto_0

    :cond_0
    move v0, v1

    :goto_0
    iput-boolean v0, p0, Lapp/flux/phone/Motion$Signal;->breathe:Z

    .line 73
    return-void
.end method

.method constructor <init>(Lapp/flux/phone/Base;Z)V
    .locals 4

    .line 79
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 64
    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lapp/flux/phone/Motion$Signal;->ink:Landroid/graphics/Paint;

    .line 80
    iput-boolean p2, p0, Lapp/flux/phone/Motion$Signal;->waves:Z

    .line 81
    iget-object v0, p1, Lapp/flux/phone/Base;->prefs:Landroid/content/SharedPreferences;

    const-string v1, "rings"

    const/4 v2, 0x3

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Lapp/flux/phone/Motion$Signal;->count:I

    .line 82
    iget-object v0, p0, Lapp/flux/phone/Motion$Signal;->ink:Landroid/graphics/Paint;

    iget v1, p1, Lapp/flux/phone/Base;->accent:I

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 83
    iget-object v0, p0, Lapp/flux/phone/Motion$Signal;->ink:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    .line 84
    iget-object v0, p0, Lapp/flux/phone/Motion$Signal;->ink:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 85
    iget-object v0, p0, Lapp/flux/phone/Motion$Signal;->ink:Landroid/graphics/Paint;

    if-eqz p2, :cond_0

    iget-object v1, p1, Lapp/flux/phone/Base;->prefs:Landroid/content/SharedPreferences;

    const-string v2, "stroke"

    const/16 v3, 0x10

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v1

    int-to-float v1, v1

    const/high16 v2, 0x41200000    # 10.0f

    div-float/2addr v1, v2

    goto :goto_0

    :cond_0
    const v1, 0x4019999a    # 2.4f

    :goto_0
    invoke-virtual {p1, v1}, Lapp/flux/phone/Base;->d(F)I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 86
    const/4 v0, 0x2

    new-array v0, v0, [F

    fill-array-data v0, :array_0

    invoke-static {v0}, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;

    move-result-object v0

    iput-object v0, p0, Lapp/flux/phone/Motion$Signal;->pulse:Landroid/animation/ValueAnimator;

    .line 87
    iget-object v0, p0, Lapp/flux/phone/Motion$Signal;->pulse:Landroid/animation/ValueAnimator;

    new-instance v1, Landroid/view/animation/LinearInterpolator;

    invoke-direct {v1}, Landroid/view/animation/LinearInterpolator;-><init>()V

    invoke-virtual {v0, v1}, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    .line 88
    iget-object v0, p0, Lapp/flux/phone/Motion$Signal;->pulse:Landroid/animation/ValueAnimator;

    if-eqz p2, :cond_1

    iget-object p2, p1, Lapp/flux/phone/Base;->prefs:Landroid/content/SharedPreferences;

    const-string v1, "period"

    const/16 v2, 0x834

    invoke-interface {p2, v1, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result p2

    goto :goto_1

    :cond_1
    const/16 p2, 0x4e2

    :goto_1
    invoke-virtual {p1, p2}, Lapp/flux/phone/Base;->ms(I)I

    move-result p1

    int-to-long p1, p1

    invoke-virtual {v0, p1, p2}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    .line 89
    iget-object p1, p0, Lapp/flux/phone/Motion$Signal;->pulse:Landroid/animation/ValueAnimator;

    const/4 p2, -0x1

    invoke-virtual {p1, p2}, Landroid/animation/ValueAnimator;->setRepeatCount(I)V

    .line 90
    iget-object p1, p0, Lapp/flux/phone/Motion$Signal;->pulse:Landroid/animation/ValueAnimator;

    .line 91
    new-instance p2, Lapp/flux/phone/Motion$Signal$$ExternalSyntheticLambda0;

    invoke-direct {p2, p0}, Lapp/flux/phone/Motion$Signal$$ExternalSyntheticLambda0;-><init>(Lapp/flux/phone/Motion$Signal;)V

    .line 90
    invoke-virtual {p1, p2}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    .line 100
    return-void

    nop

    :array_0
    .array-data 4
        0x0
        0x3f800000    # 1.0f
    .end array-data
.end method


# virtual methods
.method synthetic lambda$0$app-flux-phone-Motion$Signal(Landroid/animation/ValueAnimator;)V
    .locals 4

    .line 92
    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->getAnimatedValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Float;

    invoke-virtual {p1}, Ljava/lang/Float;->floatValue()F

    move-result p1

    iput p1, p0, Lapp/flux/phone/Motion$Signal;->phase:F

    .line 93
    iget-object p1, p0, Lapp/flux/phone/Motion$Signal;->target:Lapp/flux/phone/Monogram;

    if-eqz p1, :cond_0

    iget-boolean p1, p0, Lapp/flux/phone/Motion$Signal;->breathe:Z

    if-eqz p1, :cond_0

    .line 94
    iget p1, p0, Lapp/flux/phone/Motion$Signal;->phase:F

    float-to-double v0, p1

    const-wide v2, 0x400921fb54442d18L    # Math.PI

    mul-double/2addr v0, v2

    const-wide/high16 v2, 0x4000000000000000L    # 2.0

    mul-double/2addr v0, v2

    invoke-static {v0, v1}, Ljava/lang/Math;->sin(D)D

    move-result-wide v0

    double-to-float p1, v0

    const v0, 0x3cac0831    # 0.021f

    mul-float/2addr p1, v0

    const/high16 v0, 0x3f800000    # 1.0f

    add-float/2addr p1, v0

    .line 95
    iget-object v0, p0, Lapp/flux/phone/Motion$Signal;->target:Lapp/flux/phone/Monogram;

    invoke-virtual {v0, p1}, Lapp/flux/phone/Monogram;->setScaleX(F)V

    .line 96
    iget-object v0, p0, Lapp/flux/phone/Motion$Signal;->target:Lapp/flux/phone/Monogram;

    invoke-virtual {v0, p1}, Lapp/flux/phone/Monogram;->setScaleY(F)V

    .line 98
    :cond_0
    invoke-virtual {p0}, Lapp/flux/phone/Motion$Signal;->invalidate()V

    .line 99
    return-void
.end method

.method protected onDetachedFromWindow()V
    .locals 1

    .line 111
    iget-object v0, p0, Lapp/flux/phone/Motion$Signal;->pulse:Landroid/animation/ValueAnimator;

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->cancel()V

    .line 112
    invoke-super {p0}, Landroid/view/View;->onDetachedFromWindow()V

    .line 113
    return-void
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 12

    .line 116
    invoke-virtual {p0}, Lapp/flux/phone/Motion$Signal;->getWidth()I

    move-result v0

    int-to-float v0, v0

    const/high16 v1, 0x3f000000    # 0.5f

    mul-float/2addr v0, v1

    invoke-virtual {p0}, Lapp/flux/phone/Motion$Signal;->getHeight()I

    move-result v2

    int-to-float v2, v2

    mul-float/2addr v2, v1

    .line 117
    iget-boolean v3, p0, Lapp/flux/phone/Motion$Signal;->waves:Z

    const/4 v4, 0x0

    if-eqz v3, :cond_3

    .line 118
    nop

    :goto_0
    iget v3, p0, Lapp/flux/phone/Motion$Signal;->count:I

    if-lt v4, v3, :cond_0

    .line 131
    goto :goto_3

    .line 119
    :cond_0
    iget v3, p0, Lapp/flux/phone/Motion$Signal;->phase:F

    int-to-float v5, v4

    iget v6, p0, Lapp/flux/phone/Motion$Signal;->count:I

    int-to-float v6, v6

    div-float/2addr v5, v6

    add-float/2addr v3, v5

    const/high16 v5, 0x3f800000    # 1.0f

    rem-float/2addr v3, v5

    .line 120
    iget-object v6, p0, Lapp/flux/phone/Motion$Signal;->ink:Landroid/graphics/Paint;

    const/high16 v7, 0x43020000    # 130.0f

    sub-float/2addr v5, v3

    mul-float/2addr v5, v7

    float-to-int v5, v5

    invoke-virtual {v6, v5}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 121
    iget-object v5, p0, Lapp/flux/phone/Motion$Signal;->target:Lapp/flux/phone/Monogram;

    if-eqz v5, :cond_2

    iget-object v5, p0, Lapp/flux/phone/Motion$Signal;->target:Lapp/flux/phone/Monogram;

    invoke-virtual {v5}, Lapp/flux/phone/Monogram;->getWidth()I

    move-result v5

    if-nez v5, :cond_1

    goto :goto_1

    .line 122
    :cond_1
    iget-object v5, p0, Lapp/flux/phone/Motion$Signal;->target:Lapp/flux/phone/Monogram;

    invoke-virtual {v5}, Lapp/flux/phone/Monogram;->getWidth()I

    move-result v5

    int-to-float v5, v5

    mul-float/2addr v5, v1

    .line 123
    iget-object v6, p0, Lapp/flux/phone/Motion$Signal;->target:Lapp/flux/phone/Monogram;

    invoke-virtual {v6}, Lapp/flux/phone/Monogram;->getScaleX()F

    move-result v6

    const v7, 0x3f570a3d    # 0.84f

    mul-float/2addr v3, v7

    const v7, 0x3df5c28f    # 0.12f

    add-float/2addr v3, v7

    invoke-static {v0, v2}, Ljava/lang/Math;->min(FF)F

    move-result v7

    sub-float/2addr v7, v5

    mul-float/2addr v3, v7

    div-float/2addr v3, v5

    add-float/2addr v6, v3

    .line 124
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    .line 125
    invoke-virtual {p1, v0, v2}, Landroid/graphics/Canvas;->translate(FF)V

    .line 126
    invoke-virtual {p1, v6, v6}, Landroid/graphics/Canvas;->scale(FF)V

    .line 127
    neg-float v3, v5

    iget-object v5, p0, Lapp/flux/phone/Motion$Signal;->target:Lapp/flux/phone/Monogram;

    invoke-virtual {v5}, Lapp/flux/phone/Monogram;->getHeight()I

    move-result v5

    neg-int v5, v5

    int-to-float v5, v5

    mul-float/2addr v5, v1

    invoke-virtual {p1, v3, v5}, Landroid/graphics/Canvas;->translate(FF)V

    .line 128
    iget-object v3, p0, Lapp/flux/phone/Motion$Signal;->target:Lapp/flux/phone/Monogram;

    iget-object v3, v3, Lapp/flux/phone/Monogram;->mask:Landroid/graphics/Path;

    iget-object v5, p0, Lapp/flux/phone/Motion$Signal;->ink:Landroid/graphics/Paint;

    invoke-virtual {p1, v3, v5}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 129
    invoke-virtual {p1}, Landroid/graphics/Canvas;->restore()V

    .line 118
    :cond_2
    :goto_1
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 132
    :cond_3
    nop

    :goto_2
    const/4 v1, 0x5

    if-lt v4, v1, :cond_4

    .line 138
    :goto_3
    return-void

    .line 133
    :cond_4
    add-int/lit8 v1, v4, 0x1

    int-to-float v3, v1

    mul-float/2addr v3, v0

    const/high16 v5, 0x40400000    # 3.0f

    div-float v9, v3, v5

    .line 135
    iget v3, p0, Lapp/flux/phone/Motion$Signal;->phase:F

    float-to-double v5, v3

    const-wide v7, 0x400921fb54442d18L    # Math.PI

    mul-double/2addr v5, v7

    const-wide/high16 v7, 0x4000000000000000L    # 2.0

    mul-double/2addr v5, v7

    int-to-double v3, v4

    const-wide v7, 0x3fed70a3d70a3d71L    # 0.92

    mul-double/2addr v3, v7

    add-double/2addr v5, v3

    invoke-static {v5, v6}, Ljava/lang/Math;->sin(D)D

    move-result-wide v3

    invoke-static {v3, v4}, Ljava/lang/Math;->abs(D)D

    move-result-wide v3

    double-to-float v3, v3

    const v4, 0x3f147ae1    # 0.58f

    mul-float/2addr v3, v4

    const v4, 0x3e2e147b    # 0.17f

    add-float/2addr v3, v4

    mul-float/2addr v3, v2

    .line 134
    nop

    .line 136
    sub-float v8, v2, v3

    add-float v10, v2, v3

    iget-object v11, p0, Lapp/flux/phone/Motion$Signal;->ink:Landroid/graphics/Paint;

    move-object v6, p1

    move v7, v9

    invoke-virtual/range {v6 .. v11}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 132
    move v4, v1

    goto :goto_2
.end method

.method public onVisibilityAggregated(Z)V
    .locals 1

    .line 103
    invoke-super {p0, p1}, Landroid/view/View;->onVisibilityAggregated(Z)V

    .line 104
    iget-object v0, p0, Lapp/flux/phone/Motion$Signal;->pulse:Landroid/animation/ValueAnimator;

    if-nez v0, :cond_0

    return-void

    .line 105
    :cond_0
    if-eqz p1, :cond_1

    invoke-static {}, Landroid/animation/ValueAnimator;->areAnimatorsEnabled()Z

    move-result p1

    if-eqz p1, :cond_1

    .line 106
    iget-object p1, p0, Lapp/flux/phone/Motion$Signal;->pulse:Landroid/animation/ValueAnimator;

    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->isStarted()Z

    move-result p1

    if-nez p1, :cond_2

    iget-object p1, p0, Lapp/flux/phone/Motion$Signal;->pulse:Landroid/animation/ValueAnimator;

    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->start()V

    .line 107
    goto :goto_0

    :cond_1
    iget-object p1, p0, Lapp/flux/phone/Motion$Signal;->pulse:Landroid/animation/ValueAnimator;

    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->cancel()V

    .line 108
    :cond_2
    :goto_0
    return-void
.end method
