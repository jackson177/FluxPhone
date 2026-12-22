.class final Lapp/flux/phone/AnimatedIcon;
.super Landroid/widget/TextView;
.source "AnimatedIcon.java"


# instance fields
.field final bounds:Landroid/graphics/Rect;

.field brush:Landroid/graphics/Paint;

.field code:I

.field f:F

.field output:I

.field final symbol:Landroid/graphics/Paint;


# direct methods
.method constructor <init>(Lapp/flux/phone/Base;IF)V
    .locals 2

    .line 32
    invoke-direct {p0, p1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 9
    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lapp/flux/phone/AnimatedIcon;->brush:Landroid/graphics/Paint;

    .line 10
    new-instance v0, Landroid/graphics/Paint;

    const/16 v1, 0x81

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lapp/flux/phone/AnimatedIcon;->symbol:Landroid/graphics/Paint;

    .line 11
    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    iput-object v0, p0, Lapp/flux/phone/AnimatedIcon;->bounds:Landroid/graphics/Rect;

    .line 33
    iput p2, p0, Lapp/flux/phone/AnimatedIcon;->code:I

    .line 34
    invoke-virtual {p0, p3}, Lapp/flux/phone/AnimatedIcon;->setTextSize(F)V

    .line 35
    const/16 p2, 0x11

    invoke-virtual {p0, p2}, Lapp/flux/phone/AnimatedIcon;->setGravity(I)V

    .line 36
    iget-object p2, p1, Lapp/flux/phone/Base;->icons:Landroid/graphics/Typeface;

    invoke-virtual {p0, p2}, Lapp/flux/phone/AnimatedIcon;->setTypeface(Landroid/graphics/Typeface;)V

    .line 37
    iget-object p2, p0, Lapp/flux/phone/AnimatedIcon;->symbol:Landroid/graphics/Paint;

    iget-object p1, p1, Lapp/flux/phone/Base;->controlSymbols:Landroid/graphics/Typeface;

    invoke-virtual {p2, p1}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 38
    iget-object p1, p0, Lapp/flux/phone/AnimatedIcon;->brush:Landroid/graphics/Paint;

    sget-object p2, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    .line 39
    iget-object p1, p0, Lapp/flux/phone/AnimatedIcon;->brush:Landroid/graphics/Paint;

    sget-object p2, Landroid/graphics/Paint$Join;->ROUND:Landroid/graphics/Paint$Join;

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setStrokeJoin(Landroid/graphics/Paint$Join;)V

    .line 40
    return-void
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 11

    .line 43
    iget v1, p0, Lapp/flux/phone/AnimatedIcon;->code:I

    const v2, 0xe0bc

    const v3, 0xe02b

    if-eq v1, v3, :cond_0

    iget v1, p0, Lapp/flux/phone/AnimatedIcon;->code:I

    if-eq v1, v2, :cond_0

    iget v1, p0, Lapp/flux/phone/AnimatedIcon;->code:I

    const v4, 0xe050

    if-eq v1, v4, :cond_0

    .line 44
    invoke-super {p0, p1}, Landroid/widget/TextView;->onDraw(Landroid/graphics/Canvas;)V

    .line 45
    return-void

    .line 47
    :cond_0
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    .line 48
    invoke-virtual {p0}, Lapp/flux/phone/AnimatedIcon;->getHeight()I

    move-result v1

    int-to-float v1, v1

    const v4, 0x3f0a3d71    # 0.54f

    mul-float/2addr v1, v4

    invoke-virtual {p0}, Lapp/flux/phone/AnimatedIcon;->getTextSize()F

    move-result v4

    invoke-static {v1, v4}, Ljava/lang/Math;->min(FF)F

    move-result v1

    const/high16 v4, 0x41c00000    # 24.0f

    div-float/2addr v1, v4

    .line 49
    invoke-virtual {p0}, Lapp/flux/phone/AnimatedIcon;->getWidth()I

    move-result v4

    int-to-float v4, v4

    const/high16 v5, 0x40000000    # 2.0f

    div-float/2addr v4, v5

    invoke-virtual {p0}, Lapp/flux/phone/AnimatedIcon;->getHeight()I

    move-result v6

    int-to-float v6, v6

    div-float/2addr v6, v5

    invoke-virtual {p1, v4, v6}, Landroid/graphics/Canvas;->translate(FF)V

    .line 50
    invoke-virtual {p1, v1, v1}, Landroid/graphics/Canvas;->scale(FF)V

    .line 51
    iget-object v1, p0, Lapp/flux/phone/AnimatedIcon;->brush:Landroid/graphics/Paint;

    invoke-virtual {p0}, Lapp/flux/phone/AnimatedIcon;->getCurrentTextColor()I

    move-result v4

    invoke-virtual {v1, v4}, Landroid/graphics/Paint;->setColor(I)V

    .line 52
    iget-object v1, p0, Lapp/flux/phone/AnimatedIcon;->brush:Landroid/graphics/Paint;

    const v4, 0x400ccccd    # 2.2f

    invoke-virtual {v1, v4}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 53
    iget-object v1, p0, Lapp/flux/phone/AnimatedIcon;->brush:Landroid/graphics/Paint;

    sget-object v4, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v1, v4}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 54
    iget v1, p0, Lapp/flux/phone/AnimatedIcon;->code:I

    const/4 v10, 0x0

    if-ne v1, v3, :cond_1

    .line 55
    iget-object v1, p0, Lapp/flux/phone/AnimatedIcon;->brush:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 56
    const/high16 v7, 0x40400000    # 3.0f

    iget-object v8, p0, Lapp/flux/phone/AnimatedIcon;->brush:Landroid/graphics/Paint;

    const/high16 v2, -0x3fc00000    # -3.0f

    const/high16 v3, -0x3ee00000    # -10.0f

    const/high16 v4, 0x40400000    # 3.0f

    const/high16 v5, 0x40000000    # 2.0f

    const/high16 v6, 0x40400000    # 3.0f

    move-object v1, p1

    invoke-virtual/range {v1 .. v8}, Landroid/graphics/Canvas;->drawRoundRect(FFFFFFLandroid/graphics/Paint;)V

    .line 57
    iget-object v1, p0, Lapp/flux/phone/AnimatedIcon;->brush:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 58
    const/4 v8, 0x0

    iget-object v9, p0, Lapp/flux/phone/AnimatedIcon;->brush:Landroid/graphics/Paint;

    const/high16 v2, -0x3f300000    # -6.5f

    const/high16 v3, -0x3f200000    # -7.0f

    const/high16 v4, 0x40d00000    # 6.5f

    const/high16 v5, 0x40c00000    # 6.0f

    const/4 v6, 0x0

    const/high16 v7, 0x43340000    # 180.0f

    move-object v1, p1

    invoke-virtual/range {v1 .. v9}, Landroid/graphics/Canvas;->drawArc(FFFFFFZLandroid/graphics/Paint;)V

    .line 59
    const/high16 v5, 0x41200000    # 10.0f

    iget-object v6, p0, Lapp/flux/phone/AnimatedIcon;->brush:Landroid/graphics/Paint;

    const/4 v2, 0x0

    const/high16 v3, 0x40c00000    # 6.0f

    const/4 v4, 0x0

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 60
    iget v1, p0, Lapp/flux/phone/AnimatedIcon;->f:F

    cmpl-float v1, v1, v10

    if-lez v1, :cond_4

    iget v1, p0, Lapp/flux/phone/AnimatedIcon;->f:F

    const/high16 v2, 0x41900000    # 18.0f

    mul-float/2addr v1, v2

    const/high16 v3, -0x3ef00000    # -9.0f

    add-float v4, v1, v3

    iget v1, p0, Lapp/flux/phone/AnimatedIcon;->f:F

    mul-float/2addr v1, v2

    add-float v5, v1, v3

    iget-object v6, p0, Lapp/flux/phone/AnimatedIcon;->brush:Landroid/graphics/Paint;

    const/high16 v1, -0x3ef00000    # -9.0f

    const/high16 v2, -0x3ef00000    # -9.0f

    move-object v0, p1

    move v3, v4

    move v4, v5

    move-object v5, v6

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 61
    goto/16 :goto_0

    :cond_1
    iget v1, p0, Lapp/flux/phone/AnimatedIcon;->code:I

    const/high16 v3, 0x3f800000    # 1.0f

    if-ne v1, v2, :cond_2

    .line 62
    iget v1, p0, Lapp/flux/phone/AnimatedIcon;->f:F

    sub-float v1, v3, v1

    const v4, 0x3e6147ae    # 0.22f

    iget v5, p0, Lapp/flux/phone/AnimatedIcon;->f:F

    mul-float/2addr v5, v4

    sub-float/2addr v3, v5

    invoke-virtual {p0, p1, v2, v1, v3}, Lapp/flux/phone/AnimatedIcon;->symbol(Landroid/graphics/Canvas;IFF)V

    .line 63
    iget v1, p0, Lapp/flux/phone/AnimatedIcon;->f:F

    const v2, 0x3e4ccccd    # 0.2f

    iget v3, p0, Lapp/flux/phone/AnimatedIcon;->f:F

    mul-float/2addr v3, v2

    const v2, 0x3f4ccccd    # 0.8f

    add-float/2addr v3, v2

    const v2, 0xe5cd

    invoke-virtual {p0, p1, v2, v1, v3}, Lapp/flux/phone/AnimatedIcon;->symbol(Landroid/graphics/Canvas;IFF)V

    .line 64
    goto/16 :goto_0

    :cond_2
    iget v1, p0, Lapp/flux/phone/AnimatedIcon;->output:I

    if-eqz v1, :cond_3

    .line 65
    const v1, -0x40333333    # -1.6f

    invoke-virtual {p1, v1, v10}, Landroid/graphics/Canvas;->translate(FF)V

    .line 66
    iget v1, p0, Lapp/flux/phone/AnimatedIcon;->output:I

    const v2, 0x3f59999a    # 0.85f

    invoke-virtual {p0, p1, v1, v3, v2}, Lapp/flux/phone/AnimatedIcon;->symbol(Landroid/graphics/Canvas;IFF)V

    .line 67
    iget-object v1, p0, Lapp/flux/phone/AnimatedIcon;->brush:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 68
    iget-object v1, p0, Lapp/flux/phone/AnimatedIcon;->brush:Landroid/graphics/Paint;

    const/high16 v2, 0x3fc00000    # 1.5f

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 69
    const/high16 v5, 0x3f800000    # 1.0f

    iget-object v6, p0, Lapp/flux/phone/AnimatedIcon;->brush:Landroid/graphics/Paint;

    const/high16 v2, 0x41100000    # 9.0f

    const/high16 v3, -0x40800000    # -1.0f

    const/high16 v4, 0x41300000    # 11.0f

    move-object v1, p1

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 70
    const/high16 v4, -0x40800000    # -1.0f

    iget-object v5, p0, Lapp/flux/phone/AnimatedIcon;->brush:Landroid/graphics/Paint;

    const/high16 v1, 0x41300000    # 11.0f

    const/high16 v2, 0x3f800000    # 1.0f

    const/high16 v3, 0x41500000    # 13.0f

    move-object v0, p1

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 71
    goto/16 :goto_0

    .line 72
    :cond_3
    new-instance v1, Landroid/graphics/Path;

    invoke-direct {v1}, Landroid/graphics/Path;-><init>()V

    .line 73
    const/high16 v2, -0x3ee00000    # -10.0f

    const/high16 v3, -0x3fc00000    # -3.0f

    invoke-virtual {v1, v2, v3}, Landroid/graphics/Path;->moveTo(FF)V

    .line 74
    const/high16 v4, -0x3f400000    # -6.0f

    invoke-virtual {v1, v4, v3}, Landroid/graphics/Path;->lineTo(FF)V

    .line 75
    const/high16 v3, -0x3f000000    # -8.0f

    const/high16 v5, -0x40800000    # -1.0f

    invoke-virtual {v1, v5, v3}, Landroid/graphics/Path;->lineTo(FF)V

    .line 76
    const/high16 v3, 0x41000000    # 8.0f

    invoke-virtual {v1, v5, v3}, Landroid/graphics/Path;->lineTo(FF)V

    .line 77
    const/high16 v3, 0x40400000    # 3.0f

    invoke-virtual {v1, v4, v3}, Landroid/graphics/Path;->lineTo(FF)V

    .line 78
    invoke-virtual {v1, v2, v3}, Landroid/graphics/Path;->lineTo(FF)V

    .line 79
    invoke-virtual {v1}, Landroid/graphics/Path;->close()V

    .line 80
    iget-object v2, p0, Lapp/flux/phone/AnimatedIcon;->brush:Landroid/graphics/Paint;

    sget-object v3, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 81
    iget-object v2, p0, Lapp/flux/phone/AnimatedIcon;->brush:Landroid/graphics/Paint;

    invoke-virtual {p1, v1, v2}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 82
    iget-object v1, p0, Lapp/flux/phone/AnimatedIcon;->brush:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 83
    const/4 v8, 0x0

    iget-object v9, p0, Lapp/flux/phone/AnimatedIcon;->brush:Landroid/graphics/Paint;

    const/high16 v2, -0x3f800000    # -4.0f

    const/high16 v3, -0x3f600000    # -5.0f

    const/high16 v4, 0x40a00000    # 5.0f

    const/high16 v5, 0x40a00000    # 5.0f

    const/high16 v6, -0x3dd40000    # -43.0f

    const/high16 v7, 0x42ac0000    # 86.0f

    move-object v1, p1

    invoke-virtual/range {v1 .. v9}, Landroid/graphics/Canvas;->drawArc(FFFFFFZLandroid/graphics/Paint;)V

    .line 84
    iget v1, p0, Lapp/flux/phone/AnimatedIcon;->f:F

    cmpl-float v1, v1, v10

    if-lez v1, :cond_4

    .line 85
    iget-object v1, p0, Lapp/flux/phone/AnimatedIcon;->brush:Landroid/graphics/Paint;

    const/high16 v2, 0x437f0000    # 255.0f

    iget v3, p0, Lapp/flux/phone/AnimatedIcon;->f:F

    mul-float/2addr v3, v2

    float-to-int v2, v3

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 86
    const/high16 v1, -0x3dac0000    # -53.0f

    iget v2, p0, Lapp/flux/phone/AnimatedIcon;->f:F

    mul-float v5, v2, v1

    const/high16 v1, 0x42d40000    # 106.0f

    iget v2, p0, Lapp/flux/phone/AnimatedIcon;->f:F

    mul-float v6, v2, v1

    const/4 v7, 0x0

    iget-object v8, p0, Lapp/flux/phone/AnimatedIcon;->brush:Landroid/graphics/Paint;

    const/high16 v1, -0x3ef00000    # -9.0f

    const/high16 v2, -0x3ee00000    # -10.0f

    const/high16 v3, 0x41200000    # 10.0f

    const/high16 v4, 0x41200000    # 10.0f

    move-object v0, p1

    invoke-virtual/range {v0 .. v8}, Landroid/graphics/Canvas;->drawArc(FFFFFFZLandroid/graphics/Paint;)V

    .line 89
    :cond_4
    :goto_0
    invoke-virtual {p1}, Landroid/graphics/Canvas;->restore()V

    .line 90
    return-void
.end method

.method output(I)V
    .locals 1

    .line 25
    iget v0, p0, Lapp/flux/phone/AnimatedIcon;->output:I

    if-eq p1, v0, :cond_0

    .line 26
    iput p1, p0, Lapp/flux/phone/AnimatedIcon;->output:I

    .line 27
    invoke-virtual {p0}, Lapp/flux/phone/AnimatedIcon;->invalidate()V

    .line 29
    :cond_0
    return-void
.end method

.method symbol(Landroid/graphics/Canvas;IFF)V
    .locals 2

    .line 15
    const/4 v0, 0x0

    cmpg-float v0, p3, v0

    if-gtz v0, :cond_0

    return-void

    .line 16
    :cond_0
    int-to-char p2, p2

    invoke-static {p2}, Ljava/lang/String;->valueOf(C)Ljava/lang/String;

    move-result-object p2

    .line 17
    iget-object v0, p0, Lapp/flux/phone/AnimatedIcon;->symbol:Landroid/graphics/Paint;

    const/high16 v1, 0x41c00000    # 24.0f

    mul-float/2addr p4, v1

    invoke-virtual {v0, p4}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 18
    iget-object p4, p0, Lapp/flux/phone/AnimatedIcon;->symbol:Landroid/graphics/Paint;

    invoke-virtual {p0}, Lapp/flux/phone/AnimatedIcon;->getCurrentTextColor()I

    move-result v0

    invoke-virtual {p4, v0}, Landroid/graphics/Paint;->setColor(I)V

    .line 19
    iget-object p4, p0, Lapp/flux/phone/AnimatedIcon;->symbol:Landroid/graphics/Paint;

    const/high16 v0, 0x437f0000    # 255.0f

    mul-float/2addr p3, v0

    invoke-static {p3}, Ljava/lang/Math;->round(F)I

    move-result p3

    invoke-virtual {p4, p3}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 20
    iget-object p3, p0, Lapp/flux/phone/AnimatedIcon;->symbol:Landroid/graphics/Paint;

    const/4 p4, 0x1

    iget-object v0, p0, Lapp/flux/phone/AnimatedIcon;->bounds:Landroid/graphics/Rect;

    const/4 v1, 0x0

    invoke-virtual {p3, p2, v1, p4, v0}, Landroid/graphics/Paint;->getTextBounds(Ljava/lang/String;IILandroid/graphics/Rect;)V

    .line 21
    iget-object p3, p0, Lapp/flux/phone/AnimatedIcon;->bounds:Landroid/graphics/Rect;

    invoke-virtual {p3}, Landroid/graphics/Rect;->exactCenterX()F

    move-result p3

    neg-float p3, p3

    iget-object p4, p0, Lapp/flux/phone/AnimatedIcon;->bounds:Landroid/graphics/Rect;

    invoke-virtual {p4}, Landroid/graphics/Rect;->exactCenterY()F

    move-result p4

    neg-float p4, p4

    iget-object v0, p0, Lapp/flux/phone/AnimatedIcon;->symbol:Landroid/graphics/Paint;

    invoke-virtual {p1, p2, p3, p4, v0}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 22
    return-void
.end method
