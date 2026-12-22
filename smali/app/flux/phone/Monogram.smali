.class final Lapp/flux/phone/Monogram;
.super Landroid/widget/TextView;
.source "Monogram.java"


# static fields
.field static final colors:[I

.field static final styles:[Ljava/lang/String;


# instance fields
.field face:Landroid/graphics/Bitmap;

.field final filter:Landroid/graphics/Paint;

.field final mask:Landroid/graphics/Path;

.field onPhoto:Ljava/lang/Runnable;

.field final style:I

.field final wash:Landroid/graphics/Paint;


# direct methods
.method static constructor <clinit>()V
    .locals 8

    .line 8
    nop

    .line 9
    const-string v6, "Mix"

    const-string v7, "Squircle"

    const-string v0, "Circle"

    const-string v1, "Rounded square"

    const-string v2, "Flower"

    const-string v3, "Cookie"

    const-string v4, "Diamond"

    const-string v5, "Oval"

    filled-new-array/range {v0 .. v7}, [Ljava/lang/String;

    move-result-object v0

    .line 8
    sput-object v0, Lapp/flux/phone/Monogram;->styles:[Ljava/lang/String;

    .line 11
    nop

    .line 12
    const/4 v0, 0x6

    new-array v0, v0, [I

    fill-array-data v0, :array_0

    .line 11
    sput-object v0, Lapp/flux/phone/Monogram;->colors:[I

    .line 13
    return-void

    nop

    :array_0
    .array-data 4
        -0x422c17
        -0x4a2436
        -0x2e3d16
        -0x103c44
        -0x182c57
        -0x432521
    .end array-data
.end method

.method constructor <init>(Lapp/flux/phone/Base;Ljava/lang/String;II)V
    .locals 4

    .line 22
    invoke-direct {p0, p1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 14
    new-instance v0, Landroid/graphics/Path;

    invoke-direct {v0}, Landroid/graphics/Path;-><init>()V

    iput-object v0, p0, Lapp/flux/phone/Monogram;->mask:Landroid/graphics/Path;

    .line 15
    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lapp/flux/phone/Monogram;->wash:Landroid/graphics/Paint;

    .line 19
    new-instance v0, Landroid/graphics/Paint;

    const/4 v2, 0x3

    invoke-direct {v0, v2}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lapp/flux/phone/Monogram;->filter:Landroid/graphics/Paint;

    .line 23
    if-nez p2, :cond_0

    const-string p2, ""

    goto :goto_0

    :cond_0
    invoke-virtual {p2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p2

    .line 24
    :goto_0
    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p2, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v0

    const v2, 0x7fffffff

    and-int/2addr v0, v2

    .line 25
    const/4 v2, 0x6

    if-ne p4, v2, :cond_1

    iget p4, p1, Lapp/flux/phone/Base;->mixSeed:I

    invoke-static {v0, p4}, Lapp/flux/phone/Recents;->mixed(II)I

    move-result p4

    :cond_1
    iput p4, p0, Lapp/flux/phone/Monogram;->style:I

    .line 26
    sget-object p4, Lapp/flux/phone/Monogram;->colors:[I

    sget-object v2, Lapp/flux/phone/Monogram;->colors:[I

    array-length v2, v2

    rem-int/2addr v0, v2

    aget p4, p4, v0

    .line 27
    iget-object v0, p0, Lapp/flux/phone/Monogram;->wash:Landroid/graphics/Paint;

    invoke-virtual {v0, p4}, Landroid/graphics/Paint;->setColor(I)V

    .line 28
    iget-object v0, p0, Lapp/flux/phone/Monogram;->wash:Landroid/graphics/Paint;

    const/16 v2, 0x2b

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 29
    invoke-virtual {p2}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    const/4 v2, 0x0

    if-nez v0, :cond_2

    invoke-virtual {p2, v2}, Ljava/lang/String;->codePointAt(I)I

    move-result v0

    invoke-static {v0}, Ljava/lang/Character;->isLetterOrDigit(I)Z

    move-result v0

    if-eqz v0, :cond_2

    move v0, v1

    goto :goto_1

    :cond_2
    move v0, v2

    .line 30
    :goto_1
    nop

    .line 31
    if-eqz v0, :cond_3

    new-instance v3, Ljava/lang/String;

    invoke-virtual {p2, v2}, Ljava/lang/String;->codePointAt(I)I

    move-result p2

    invoke-static {p2}, Ljava/lang/Character;->toUpperCase(I)I

    move-result p2

    invoke-static {p2}, Ljava/lang/Character;->toChars(I)[C

    move-result-object p2

    invoke-direct {v3, p2}, Ljava/lang/String;-><init>([C)V

    goto :goto_2

    :cond_3
    const-string v3, "\ue7fd"

    .line 30
    :goto_2
    invoke-virtual {p0, v3}, Lapp/flux/phone/Monogram;->setText(Ljava/lang/CharSequence;)V

    .line 32
    invoke-virtual {p0, p4}, Lapp/flux/phone/Monogram;->setTextColor(I)V

    .line 33
    const/16 p2, 0x11

    invoke-virtual {p0, p2}, Lapp/flux/phone/Monogram;->setGravity(I)V

    .line 34
    invoke-virtual {p0, v2}, Lapp/flux/phone/Monogram;->setIncludeFontPadding(Z)V

    .line 35
    if-eqz v0, :cond_4

    iget-object p1, p1, Lapp/flux/phone/Base;->bold:Landroid/graphics/Typeface;

    goto :goto_3

    :cond_4
    iget-object p1, p1, Lapp/flux/phone/Base;->icons:Landroid/graphics/Typeface;

    :goto_3
    invoke-virtual {p0, p1}, Lapp/flux/phone/Monogram;->setTypeface(Landroid/graphics/Typeface;)V

    .line 36
    int-to-float p1, p3

    const p2, 0x3edc28f6    # 0.43f

    mul-float/2addr p1, p2

    invoke-virtual {p0, v1, p1}, Lapp/flux/phone/Monogram;->setTextSize(IF)V

    .line 37
    return-void
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 5

    .line 87
    iget-object v0, p0, Lapp/flux/phone/Monogram;->face:Landroid/graphics/Bitmap;

    if-nez v0, :cond_0

    .line 88
    iget-object v0, p0, Lapp/flux/phone/Monogram;->mask:Landroid/graphics/Path;

    iget-object v1, p0, Lapp/flux/phone/Monogram;->wash:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 89
    invoke-super {p0, p1}, Landroid/widget/TextView;->onDraw(Landroid/graphics/Canvas;)V

    .line 90
    return-void

    .line 92
    :cond_0
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    .line 93
    iget-object v0, p0, Lapp/flux/phone/Monogram;->mask:Landroid/graphics/Path;

    invoke-virtual {p1, v0}, Landroid/graphics/Canvas;->clipPath(Landroid/graphics/Path;)Z

    .line 95
    invoke-virtual {p0}, Lapp/flux/phone/Monogram;->getWidth()I

    move-result v0

    int-to-float v0, v0

    iget-object v1, p0, Lapp/flux/phone/Monogram;->face:Landroid/graphics/Bitmap;

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v1

    int-to-float v1, v1

    div-float/2addr v0, v1

    invoke-virtual {p0}, Lapp/flux/phone/Monogram;->getHeight()I

    move-result v1

    int-to-float v1, v1

    iget-object v2, p0, Lapp/flux/phone/Monogram;->face:Landroid/graphics/Bitmap;

    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v2

    int-to-float v2, v2

    div-float/2addr v1, v2

    invoke-static {v0, v1}, Ljava/lang/Math;->max(FF)F

    move-result v0

    .line 94
    nop

    .line 96
    iget-object v1, p0, Lapp/flux/phone/Monogram;->face:Landroid/graphics/Bitmap;

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v1

    int-to-float v1, v1

    mul-float/2addr v1, v0

    iget-object v2, p0, Lapp/flux/phone/Monogram;->face:Landroid/graphics/Bitmap;

    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v2

    int-to-float v2, v2

    mul-float/2addr v2, v0

    .line 97
    invoke-virtual {p0}, Lapp/flux/phone/Monogram;->getWidth()I

    move-result v3

    int-to-float v3, v3

    sub-float/2addr v3, v1

    const/high16 v1, 0x40000000    # 2.0f

    div-float/2addr v3, v1

    invoke-virtual {p0}, Lapp/flux/phone/Monogram;->getHeight()I

    move-result v4

    int-to-float v4, v4

    sub-float/2addr v4, v2

    div-float/2addr v4, v1

    invoke-virtual {p1, v3, v4}, Landroid/graphics/Canvas;->translate(FF)V

    .line 98
    invoke-virtual {p1, v0, v0}, Landroid/graphics/Canvas;->scale(FF)V

    .line 99
    iget-object v0, p0, Lapp/flux/phone/Monogram;->face:Landroid/graphics/Bitmap;

    iget-object v1, p0, Lapp/flux/phone/Monogram;->filter:Landroid/graphics/Paint;

    const/4 v2, 0x0

    invoke-virtual {p1, v0, v2, v2, v1}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V

    .line 100
    invoke-virtual {p1}, Landroid/graphics/Canvas;->restore()V

    .line 101
    return-void
.end method

.method protected onSizeChanged(IIII)V
    .locals 20

    .line 46
    move-object/from16 v0, p0

    invoke-super/range {p0 .. p4}, Landroid/widget/TextView;->onSizeChanged(IIII)V

    .line 47
    move/from16 v1, p1

    int-to-float v4, v1

    const/high16 v1, 0x40000000    # 2.0f

    div-float v7, v4, v1

    move/from16 v2, p2

    int-to-float v5, v2

    div-float v8, v5, v1

    invoke-static {v7, v8}, Ljava/lang/Math;->min(FF)F

    move-result v1

    .line 48
    iget-object v2, v0, Lapp/flux/phone/Monogram;->mask:Landroid/graphics/Path;

    invoke-virtual {v2}, Landroid/graphics/Path;->reset()V

    .line 49
    iget v2, v0, Lapp/flux/phone/Monogram;->style:I

    if-nez v2, :cond_0

    iget-object v0, v0, Lapp/flux/phone/Monogram;->mask:Landroid/graphics/Path;

    sget-object v2, Landroid/graphics/Path$Direction;->CW:Landroid/graphics/Path$Direction;

    invoke-virtual {v0, v7, v8, v1, v2}, Landroid/graphics/Path;->addCircle(FFFLandroid/graphics/Path$Direction;)V

    goto/16 :goto_3

    .line 50
    :cond_0
    iget v2, v0, Lapp/flux/phone/Monogram;->style:I

    const/4 v3, 0x1

    if-ne v2, v3, :cond_1

    iget-object v0, v0, Lapp/flux/phone/Monogram;->mask:Landroid/graphics/Path;

    const v2, 0x3f147ae1    # 0.58f

    mul-float v6, v1, v2

    sget-object v7, Landroid/graphics/Path$Direction;->CW:Landroid/graphics/Path$Direction;

    const/4 v1, 0x0

    const/4 v2, 0x0

    move v3, v4

    move v4, v5

    move v5, v6

    invoke-virtual/range {v0 .. v7}, Landroid/graphics/Path;->addRoundRect(FFFFFFLandroid/graphics/Path$Direction;)V

    goto/16 :goto_3

    .line 51
    :cond_1
    iget v2, v0, Lapp/flux/phone/Monogram;->style:I

    const/4 v3, 0x4

    if-ne v2, v3, :cond_2

    .line 52
    const v2, 0x3f4e147b    # 0.805f

    mul-float/2addr v2, v1

    .line 53
    iget-object v9, v0, Lapp/flux/phone/Monogram;->mask:Landroid/graphics/Path;

    sub-float v10, v7, v2

    sub-float v11, v8, v2

    add-float v12, v7, v2

    add-float v13, v8, v2

    const/high16 v2, 0x3f000000    # 0.5f

    mul-float v15, v1, v2

    sget-object v16, Landroid/graphics/Path$Direction;->CW:Landroid/graphics/Path$Direction;

    move v14, v15

    invoke-virtual/range {v9 .. v16}, Landroid/graphics/Path;->addRoundRect(FFFFFFLandroid/graphics/Path$Direction;)V

    .line 54
    new-instance v1, Landroid/graphics/Matrix;

    invoke-direct {v1}, Landroid/graphics/Matrix;-><init>()V

    .line 55
    const/high16 v2, 0x42340000    # 45.0f

    invoke-virtual {v1, v2, v7, v8}, Landroid/graphics/Matrix;->setRotate(FFF)V

    .line 56
    iget-object v0, v0, Lapp/flux/phone/Monogram;->mask:Landroid/graphics/Path;

    invoke-virtual {v0, v1}, Landroid/graphics/Path;->transform(Landroid/graphics/Matrix;)V

    .line 57
    goto/16 :goto_3

    :cond_2
    iget v2, v0, Lapp/flux/phone/Monogram;->style:I

    const/4 v3, 0x5

    if-ne v2, v3, :cond_3

    .line 58
    iget-object v2, v0, Lapp/flux/phone/Monogram;->mask:Landroid/graphics/Path;

    const v3, 0x3f4a3d71    # 0.79f

    mul-float/2addr v1, v3

    sub-float v3, v8, v1

    add-float v5, v8, v1

    sget-object v6, Landroid/graphics/Path$Direction;->CW:Landroid/graphics/Path$Direction;

    const/4 v9, 0x0

    move-object v1, v2

    move v2, v9

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Path;->addOval(FFFFLandroid/graphics/Path$Direction;)V

    .line 59
    new-instance v1, Landroid/graphics/Matrix;

    invoke-direct {v1}, Landroid/graphics/Matrix;-><init>()V

    .line 60
    const/high16 v2, -0x3df40000    # -35.0f

    invoke-virtual {v1, v2, v7, v8}, Landroid/graphics/Matrix;->setRotate(FFF)V

    .line 61
    iget-object v0, v0, Lapp/flux/phone/Monogram;->mask:Landroid/graphics/Path;

    invoke-virtual {v0, v1}, Landroid/graphics/Path;->transform(Landroid/graphics/Matrix;)V

    .line 62
    goto :goto_3

    :cond_3
    iget v2, v0, Lapp/flux/phone/Monogram;->style:I

    const/4 v3, 0x7

    const-wide/high16 v4, 0x405e000000000000L    # 120.0

    const-wide v9, 0x400921fb54442d18L    # Math.PI

    const/16 v6, 0xf0

    const/4 v11, 0x0

    if-ne v2, v3, :cond_6

    .line 63
    nop

    :goto_0
    if-lt v11, v6, :cond_4

    .line 71
    iget-object v0, v0, Lapp/flux/phone/Monogram;->mask:Landroid/graphics/Path;

    invoke-virtual {v0}, Landroid/graphics/Path;->close()V

    .line 72
    goto :goto_3

    .line 64
    :cond_4
    int-to-double v2, v11

    mul-double/2addr v2, v9

    div-double/2addr v2, v4

    .line 65
    invoke-static {v2, v3}, Ljava/lang/Math;->cos(D)D

    move-result-wide v12

    invoke-static {v2, v3}, Ljava/lang/Math;->sin(D)D

    move-result-wide v2

    .line 66
    float-to-double v14, v1

    mul-double v16, v12, v12

    mul-double v16, v16, v12

    mul-double v16, v16, v12

    mul-double v18, v2, v2

    mul-double v18, v18, v2

    mul-double v18, v18, v2

    add-double v4, v16, v18

    const-wide/high16 v9, 0x3fd0000000000000L    # 0.25

    invoke-static {v4, v5, v9, v10}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v4

    div-double/2addr v14, v4

    double-to-float v4, v14

    .line 67
    double-to-float v5, v12

    mul-float/2addr v5, v4

    add-float/2addr v5, v7

    double-to-float v2, v2

    mul-float/2addr v4, v2

    add-float/2addr v4, v8

    .line 68
    if-nez v11, :cond_5

    iget-object v2, v0, Lapp/flux/phone/Monogram;->mask:Landroid/graphics/Path;

    invoke-virtual {v2, v5, v4}, Landroid/graphics/Path;->moveTo(FF)V

    goto :goto_1

    .line 69
    :cond_5
    iget-object v2, v0, Lapp/flux/phone/Monogram;->mask:Landroid/graphics/Path;

    invoke-virtual {v2, v5, v4}, Landroid/graphics/Path;->lineTo(FF)V

    .line 63
    :goto_1
    add-int/lit8 v11, v11, 0x1

    const-wide/high16 v4, 0x405e000000000000L    # 120.0

    const-wide v9, 0x400921fb54442d18L    # Math.PI

    goto :goto_0

    .line 73
    :cond_6
    nop

    :goto_2
    if-lt v11, v6, :cond_7

    .line 82
    iget-object v0, v0, Lapp/flux/phone/Monogram;->mask:Landroid/graphics/Path;

    invoke-virtual {v0}, Landroid/graphics/Path;->close()V

    .line 84
    :goto_3
    return-void

    .line 74
    :cond_7
    int-to-double v2, v11

    const-wide v4, 0x400921fb54442d18L    # Math.PI

    mul-double/2addr v2, v4

    const-wide/high16 v9, 0x405e000000000000L    # 120.0

    div-double/2addr v2, v9

    .line 76
    float-to-double v12, v1

    iget v14, v0, Lapp/flux/phone/Monogram;->style:I

    const/4 v15, 0x2

    if-ne v14, v15, :cond_8

    const-wide/high16 v14, 0x4018000000000000L    # 6.0

    mul-double/2addr v14, v2

    invoke-static {v14, v15}, Ljava/lang/Math;->cos(D)D

    move-result-wide v14

    const-wide v16, 0x3fbc28f5c28f5c29L    # 0.11

    mul-double v14, v14, v16

    const-wide v16, 0x3fec7ae147ae147bL    # 0.89

    goto :goto_4

    :cond_8
    const-wide/high16 v14, 0x4024000000000000L    # 10.0

    mul-double/2addr v14, v2

    invoke-static {v14, v15}, Ljava/lang/Math;->cos(D)D

    move-result-wide v14

    const-wide v16, 0x3fac28f5c28f5c29L    # 0.055

    mul-double v14, v14, v16

    const-wide v16, 0x3fee3d70a3d70a3dL    # 0.945

    :goto_4
    add-double v14, v14, v16

    mul-double/2addr v12, v14

    .line 75
    nop

    .line 77
    invoke-static {v2, v3}, Ljava/lang/Math;->cos(D)D

    move-result-wide v14

    mul-double/2addr v14, v12

    double-to-float v14, v14

    add-float/2addr v14, v7

    .line 78
    invoke-static {v2, v3}, Ljava/lang/Math;->sin(D)D

    move-result-wide v2

    mul-double/2addr v12, v2

    double-to-float v2, v12

    add-float/2addr v2, v8

    .line 79
    if-nez v11, :cond_9

    iget-object v3, v0, Lapp/flux/phone/Monogram;->mask:Landroid/graphics/Path;

    invoke-virtual {v3, v14, v2}, Landroid/graphics/Path;->moveTo(FF)V

    goto :goto_5

    .line 80
    :cond_9
    iget-object v3, v0, Lapp/flux/phone/Monogram;->mask:Landroid/graphics/Path;

    invoke-virtual {v3, v14, v2}, Landroid/graphics/Path;->lineTo(FF)V

    .line 73
    :goto_5
    add-int/lit8 v11, v11, 0x1

    goto :goto_2
.end method

.method show(Landroid/graphics/Bitmap;)V
    .locals 0

    .line 40
    iput-object p1, p0, Lapp/flux/phone/Monogram;->face:Landroid/graphics/Bitmap;

    .line 41
    iget-object p1, p0, Lapp/flux/phone/Monogram;->onPhoto:Ljava/lang/Runnable;

    if-eqz p1, :cond_0

    iget-object p1, p0, Lapp/flux/phone/Monogram;->onPhoto:Ljava/lang/Runnable;

    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    .line 42
    :cond_0
    invoke-virtual {p0}, Lapp/flux/phone/Monogram;->invalidate()V

    .line 43
    return-void
.end method
