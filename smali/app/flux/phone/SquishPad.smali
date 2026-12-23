.class final Lapp/flux/phone/SquishPad;
.super Landroid/view/View;
.source "SquishPad.java"


# instance fields
.field anim:Landroid/animation/ValueAnimator;

.field final base:Lapp/flux/phone/Base;

.field final bounds:[Landroid/graphics/RectF;

.field final digits:[Ljava/lang/String;

.field from:[F

.field fx:F

.field fy:F

.field final gap:F

.field glow:F

.field glowAnim:Landroid/animation/ValueAnimator;

.field hot:I

.field final keyStyle:I

.field final letters:[Ljava/lang/String;

.field final now:[F

.field final onKey:Ljava/util/function/Consumer;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/function/Consumer<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field final p:Landroid/graphics/Paint;

.field final path:Landroid/graphics/Path;

.field to:[F


# direct methods
.method constructor <init>(Lapp/flux/phone/Base;Ljava/util/function/Consumer;FI)V
    .locals 14
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lapp/flux/phone/Base;",
            "Ljava/util/function/Consumer<",
            "Ljava/lang/String;",
            ">;FI)V"
        }
    .end annotation

    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    iput-object p1, p0, Lapp/flux/phone/SquishPad;->base:Lapp/flux/phone/Base;

    move-object/from16 v0, p2

    iput-object v0, p0, Lapp/flux/phone/SquishPad;->onKey:Ljava/util/function/Consumer;

    move/from16 v0, p3

    iput v0, p0, Lapp/flux/phone/SquishPad;->gap:F

    move/from16 v0, p4

    iput v0, p0, Lapp/flux/phone/SquishPad;->keyStyle:I

    const/4 v0, -0x1

    iput v0, p0, Lapp/flux/phone/SquishPad;->hot:I

    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x3

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lapp/flux/phone/SquishPad;->p:Landroid/graphics/Paint;

    new-instance v0, Landroid/graphics/Path;

    invoke-direct {v0}, Landroid/graphics/Path;-><init>()V

    iput-object v0, p0, Lapp/flux/phone/SquishPad;->path:Landroid/graphics/Path;

    const-string v1, "1"

    const-string v2, "2"

    const-string v3, "3"

    const-string v4, "4"

    const-string v5, "5"

    const-string v6, "6"

    const-string v7, "7"

    const-string v8, "8"

    const-string v9, "9"

    const-string v10, "*"

    const-string v11, "0"

    const-string v12, "#"

    filled-new-array/range {v1 .. v12}, [Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lapp/flux/phone/SquishPad;->digits:[Ljava/lang/String;

    const-string v1, ""

    const-string v2, "ABC"

    const-string v3, "DEF"

    const-string v4, "GHI"

    const-string v5, "JKL"

    const-string v6, "MNO"

    const-string v7, "PQRS"

    const-string v8, "TUV"

    const-string v9, "WXYZ"

    const-string v10, ""

    const-string v11, "+"

    const-string v12, ""

    filled-new-array/range {v1 .. v12}, [Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lapp/flux/phone/SquishPad;->letters:[Ljava/lang/String;

    const/16 v0, 0xc

    new-array v1, v0, [F

    iput-object v1, p0, Lapp/flux/phone/SquishPad;->now:[F

    new-array v1, v0, [F

    iput-object v1, p0, Lapp/flux/phone/SquishPad;->from:[F

    new-array v1, v0, [F

    iput-object v1, p0, Lapp/flux/phone/SquishPad;->to:[F

    new-array v1, v0, [Landroid/graphics/RectF;

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v0, :cond_0

    new-instance v3, Landroid/graphics/RectF;

    invoke-direct {v3}, Landroid/graphics/RectF;-><init>()V

    aput-object v3, v1, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_0
    iput-object v1, p0, Lapp/flux/phone/SquishPad;->bounds:[Landroid/graphics/RectF;

    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lapp/flux/phone/SquishPad;->setFocusable(Z)V

    const-string v0, "Dialpad"

    invoke-virtual {p0, v0}, Lapp/flux/phone/SquishPad;->setContentDescription(Ljava/lang/CharSequence;)V

    return-void
.end method


# virtual methods
.method fade()V
    .locals 3

    iget-object v0, p0, Lapp/flux/phone/SquishPad;->glowAnim:Landroid/animation/ValueAnimator;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->cancel()V

    :cond_0
    const/4 v0, 0x2

    new-array v0, v0, [F

    const/4 v1, 0x0

    iget v2, p0, Lapp/flux/phone/SquishPad;->glow:F

    aput v2, v0, v1

    const/4 v1, 0x1

    const/4 v2, 0x0

    aput v2, v0, v1

    invoke-static {v0}, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;

    move-result-object v0

    iput-object v0, p0, Lapp/flux/phone/SquishPad;->glowAnim:Landroid/animation/ValueAnimator;

    const-wide/16 v1, 0xd2

    invoke-virtual {v0, v1, v2}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    new-instance v1, Lapp/flux/phone/SquishPad$2;

    invoke-direct {v1, p0}, Lapp/flux/phone/SquishPad$2;-><init>(Lapp/flux/phone/SquishPad;)V

    invoke-virtual {v0, v1}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->start()V

    return-void
.end method

.method hit(FF)I
    .locals 3

    const/4 v0, 0x0

    :goto_0
    const/16 v1, 0xc

    if-ge v0, v1, :cond_1

    iget-object v1, p0, Lapp/flux/phone/SquishPad;->bounds:[Landroid/graphics/RectF;

    aget-object v1, v1, v0

    invoke-virtual {v1, p1, p2}, Landroid/graphics/RectF;->contains(FF)Z

    move-result v1

    if-eqz v1, :cond_0

    return v0

    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    const/4 v0, -0x1

    return v0
.end method

.method layoutKeys()V
    .locals 14

    invoke-virtual {p0}, Lapp/flux/phone/SquishPad;->getWidth()I

    move-result v0

    int-to-float v0, v0

    invoke-virtual {p0}, Lapp/flux/phone/SquishPad;->getHeight()I

    move-result v1

    int-to-float v1, v1

    iget v2, p0, Lapp/flux/phone/SquishPad;->gap:F

    const/4 v3, 0x4

    new-array v4, v3, [F

    const/4 v5, 0x0

    const/4 v6, 0x0

    move v7, v5

    :goto_0
    if-ge v7, v3, :cond_3

    const/high16 v8, 0x3f800000    # 1.0f

    move v9, v5

    :goto_1
    const/16 v10, 0xc

    if-ge v9, v10, :cond_2

    div-int/lit8 v10, v9, 0x3

    sub-int v10, v7, v10

    invoke-static {v10}, Ljava/lang/Math;->abs(I)I

    move-result v10

    iget-object v11, p0, Lapp/flux/phone/SquishPad;->now:[F

    aget v11, v11, v9

    if-nez v10, :cond_0

    const v10, 0x3e99999a    # 0.3f

    mul-float/2addr v11, v10

    iget-object v10, p0, Lapp/flux/phone/SquishPad;->base:Lapp/flux/phone/Base;

    iget-object v10, v10, Lapp/flux/phone/Base;->prefs:Landroid/content/SharedPreferences;

    const-string v12, "padSquish"

    const/16 v13, 0x64

    invoke-interface {v10, v12, v13}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v10

    int-to-float v10, v10

    const/high16 v12, 0x42c80000    # 100.0f

    div-float/2addr v10, v12

    mul-float/2addr v11, v10

    add-float/2addr v8, v11

    goto :goto_2

    :cond_0
    const/4 v12, 0x1

    if-ne v10, v12, :cond_1

    const v10, 0x3e19999a    # 0.15f

    mul-float/2addr v11, v10

    iget-object v10, p0, Lapp/flux/phone/SquishPad;->base:Lapp/flux/phone/Base;

    iget-object v10, v10, Lapp/flux/phone/Base;->prefs:Landroid/content/SharedPreferences;

    const-string v12, "padSquish"

    const/16 v13, 0x64

    invoke-interface {v10, v12, v13}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v10

    int-to-float v10, v10

    const/high16 v12, 0x42c80000    # 100.0f

    div-float/2addr v10, v12

    mul-float/2addr v11, v10

    sub-float/2addr v8, v11

    :cond_1
    :goto_2
    add-int/lit8 v9, v9, 0x1

    goto :goto_1

    :cond_2
    aput v8, v4, v7

    add-float/2addr v6, v8

    add-int/lit8 v7, v7, 0x1

    goto :goto_0

    :cond_3
    const/high16 v7, 0x40400000    # 3.0f

    mul-float/2addr v7, v2

    sub-float/2addr v1, v7

    const/4 v7, 0x0

    invoke-static {v7, v1}, Ljava/lang/Math;->max(FF)F

    move-result v1

    const/high16 v7, 0x40000000    # 2.0f

    mul-float/2addr v7, v2

    sub-float/2addr v0, v7

    const/4 v7, 0x0

    invoke-static {v7, v0}, Ljava/lang/Math;->max(FF)F

    move-result v0

    const/4 v7, 0x0

    move v8, v5

    :goto_3
    if-ge v8, v3, :cond_5

    aget v9, v4, v8

    mul-float/2addr v9, v1

    div-float/2addr v9, v6

    mul-int/lit8 v10, v8, 0x3

    invoke-virtual {p0, v10}, Lapp/flux/phone/SquishPad;->weight(I)F

    move-result v11

    add-int/lit8 v12, v10, 0x1

    invoke-virtual {p0, v12}, Lapp/flux/phone/SquishPad;->weight(I)F

    move-result v12

    add-float/2addr v11, v12

    add-int/lit8 v12, v10, 0x2

    invoke-virtual {p0, v12}, Lapp/flux/phone/SquishPad;->weight(I)F

    move-result v12

    add-float/2addr v11, v12

    const/4 v12, 0x0

    move v13, v5

    :goto_4
    const/4 v5, 0x3

    if-ge v13, v5, :cond_4

    add-int v5, v10, v13

    invoke-virtual {p0, v5}, Lapp/flux/phone/SquishPad;->weight(I)F

    move-result v5

    mul-float/2addr v5, v0

    div-float/2addr v5, v11

    iget-object v3, p0, Lapp/flux/phone/SquishPad;->bounds:[Landroid/graphics/RectF;

    add-int v10, v8, v8

    add-int/2addr v10, v8

    add-int/2addr v10, v13

    aget-object v3, v3, v10

    add-float v10, v12, v5

    add-float v11, v7, v9

    invoke-virtual {v3, v12, v7, v10, v11}, Landroid/graphics/RectF;->set(FFFF)V

    add-float/2addr v12, v5

    add-float/2addr v12, v2

    mul-int/lit8 v10, v8, 0x3

    invoke-virtual {p0, v10}, Lapp/flux/phone/SquishPad;->weight(I)F

    move-result v11

    add-int/lit8 v5, v10, 0x1

    invoke-virtual {p0, v5}, Lapp/flux/phone/SquishPad;->weight(I)F

    move-result v5

    add-float/2addr v11, v5

    add-int/lit8 v5, v10, 0x2

    invoke-virtual {p0, v5}, Lapp/flux/phone/SquishPad;->weight(I)F

    move-result v5

    add-float/2addr v11, v5

    add-int/lit8 v13, v13, 0x1

    const/4 v3, 0x4

    goto :goto_4

    :cond_4
    add-float/2addr v7, v9

    add-float/2addr v7, v2

    add-int/lit8 v8, v8, 0x1

    const/4 v5, 0x0

    goto :goto_3

    :cond_5
    return-void
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 14

    invoke-super {p0, p1}, Landroid/view/View;->onDraw(Landroid/graphics/Canvas;)V

    invoke-virtual {p0}, Lapp/flux/phone/SquishPad;->layoutKeys()V

    iget-object v0, p0, Lapp/flux/phone/SquishPad;->base:Lapp/flux/phone/Base;

    iget-object v1, p0, Lapp/flux/phone/SquishPad;->p:Landroid/graphics/Paint;

    const/4 v2, 0x0

    :goto_0
    const/16 v3, 0xc

    if-ge v2, v3, :cond_5

    iget-object v3, p0, Lapp/flux/phone/SquishPad;->bounds:[Landroid/graphics/RectF;

    aget-object v3, v3, v2

    invoke-virtual {v3}, Landroid/graphics/RectF;->height()F

    move-result v4

    const/high16 v5, 0x40400000    # 3.0f

    invoke-virtual {v0, v5}, Lapp/flux/phone/Base;->d(F)I

    move-result v5

    int-to-float v5, v5

    cmpg-float v4, v4, v5

    if-gez v4, :cond_0

    goto/16 :goto_2

    :cond_0
    iget-object v4, p0, Lapp/flux/phone/SquishPad;->now:[F

    aget v4, v4, v2

    const/4 v5, 0x0

    invoke-static {v5, v4}, Ljava/lang/Math;->max(FF)F

    move-result v4

    const/high16 v5, 0x3f800000    # 1.0f

    invoke-static {v5, v4}, Ljava/lang/Math;->min(FF)F

    move-result v4

    invoke-virtual {v3}, Landroid/graphics/RectF;->width()F

    move-result v5

    invoke-virtual {v3}, Landroid/graphics/RectF;->height()F

    move-result v6

    invoke-static {v5, v6}, Ljava/lang/Math;->min(FF)F

    move-result v5

    const/high16 v6, 0x40000000    # 2.0f

    div-float/2addr v5, v6

    iget v6, p0, Lapp/flux/phone/SquishPad;->keyStyle:I

    const/4 v7, 0x2

    if-ne v6, v7, :cond_1

    move v6, v5

    goto :goto_1

    :cond_1
    const/4 v7, 0x1

    if-ne v6, v7, :cond_2

    const/high16 v6, 0x41900000    # 18.0f

    invoke-virtual {v0, v6}, Lapp/flux/phone/Base;->d(F)I

    move-result v6

    int-to-float v6, v6

    goto :goto_1

    :cond_2
    const/high16 v6, 0x41c00000    # 24.0f

    invoke-virtual {v0, v6}, Lapp/flux/phone/Base;->d(F)I

    move-result v6

    int-to-float v6, v6

    :goto_1
    sub-float v7, v5, v6

    mul-float/2addr v7, v4

    add-float/2addr v6, v7

    invoke-static {v5, v6}, Ljava/lang/Math;->min(FF)F

    move-result v5

    iget-object v4, p0, Lapp/flux/phone/SquishPad;->path:Landroid/graphics/Path;

    invoke-virtual {v4}, Landroid/graphics/Path;->reset()V

    sget-object v6, Landroid/graphics/Path$Direction;->CW:Landroid/graphics/Path$Direction;

    invoke-virtual {v4, v3, v5, v5, v6}, Landroid/graphics/Path;->addRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Path$Direction;)V

    iget v5, v0, Lapp/flux/phone/Base;->CARD:I

    invoke-virtual {v1, v5}, Landroid/graphics/Paint;->setColor(I)V

    sget-object v5, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v1, v5}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    const/4 v5, 0x0

    invoke-virtual {v1, v5}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    invoke-virtual {p1, v4, v1}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    iget v6, p0, Lapp/flux/phone/SquishPad;->glow:F

    const/4 v7, 0x0

    cmpl-float v6, v6, v7

    if-lez v6, :cond_3

    new-instance v6, Landroid/graphics/RadialGradient;

    iget v7, p0, Lapp/flux/phone/SquishPad;->fx:F

    iget v8, p0, Lapp/flux/phone/SquishPad;->fy:F

    const/high16 v9, 0x42d00000    # 104.0f

    invoke-virtual {v0, v9}, Lapp/flux/phone/Base;->d(F)I

    move-result v9

    int-to-float v9, v9

    const/4 v10, 0x3

    new-array v11, v10, [I

    const/4 v12, 0x0

    aput v12, v11, v12

    iget v12, p0, Lapp/flux/phone/SquishPad;->glow:F

    iget-object v5, v0, Lapp/flux/phone/Base;->prefs:Landroid/content/SharedPreferences;

    const-string v13, "padGlow"

    const/16 v10, 0x40

    invoke-interface {v5, v13, v10}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v5

    int-to-float v5, v5

    mul-float/2addr v12, v5

    const/4 v10, 0x3

    iget v13, v0, Lapp/flux/phone/Base;->accent:I

    const v5, 0xffffff

    and-int/2addr v13, v5

    float-to-int v5, v12

    shl-int/lit8 v5, v5, 0x18

    or-int/2addr v5, v13

    const/4 v12, 0x1

    aput v5, v11, v12

    const/4 v5, 0x2

    const/4 v12, 0x0

    aput v12, v11, v5

    new-array v12, v10, [F

    fill-array-data v12, :array_0

    sget-object v13, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    move-object v5, v6

    move-object v10, v11

    move-object v11, v12

    move-object v12, v13

    invoke-direct/range {v6 .. v12}, Landroid/graphics/RadialGradient;-><init>(FFF[I[FLandroid/graphics/Shader$TileMode;)V

    invoke-virtual {v1, v5}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    sget-object v5, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v1, v5}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    const/high16 v5, 0x40a00000    # 5.0f

    invoke-virtual {v0, v5}, Lapp/flux/phone/Base;->d(F)I

    move-result v5

    int-to-float v5, v5

    invoke-virtual {v1, v5}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    invoke-virtual {p1, v4, v1}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    const/4 v4, 0x0

    invoke-virtual {v1, v4}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    sget-object v4, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v1, v4}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    :cond_3
    sget-object v4, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    invoke-virtual {v1, v4}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    iget-object v4, v0, Lapp/flux/phone/Base;->bold:Landroid/graphics/Typeface;

    invoke-virtual {v1, v4}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    iget v4, v0, Lapp/flux/phone/Base;->FG:I

    invoke-virtual {v1, v4}, Landroid/graphics/Paint;->setColor(I)V

    const/high16 v4, 0x41d80000    # 27.0f

    invoke-virtual {v0, v4}, Lapp/flux/phone/Base;->d(F)I

    move-result v4

    int-to-float v4, v4

    invoke-virtual {v3}, Landroid/graphics/RectF;->height()F

    move-result v5

    const v6, 0x3ef5c28f    # 0.48f

    mul-float/2addr v5, v6

    invoke-static {v4, v5}, Ljava/lang/Math;->min(FF)F

    move-result v4

    invoke-virtual {v1, v4}, Landroid/graphics/Paint;->setTextSize(F)V

    iget-object v4, p0, Lapp/flux/phone/SquishPad;->digits:[Ljava/lang/String;

    aget-object v4, v4, v2

    invoke-virtual {v3}, Landroid/graphics/RectF;->centerX()F

    move-result v5

    iget-object v6, p0, Lapp/flux/phone/SquishPad;->letters:[Ljava/lang/String;

    aget-object v6, v6, v2

    invoke-virtual {v6}, Ljava/lang/String;->isEmpty()Z

    move-result v7

    invoke-virtual {v3}, Landroid/graphics/RectF;->centerY()F

    move-result v8

    invoke-virtual {v1}, Landroid/graphics/Paint;->ascent()F

    move-result v9

    invoke-virtual {v1}, Landroid/graphics/Paint;->descent()F

    move-result v10

    add-float/2addr v9, v10

    const/high16 v10, 0x40000000    # 2.0f

    div-float/2addr v9, v10

    sub-float/2addr v8, v9

    if-nez v7, :cond_4

    const/high16 v9, 0x40e00000    # 7.0f

    invoke-virtual {v0, v9}, Lapp/flux/phone/Base;->d(F)I

    move-result v9

    int-to-float v9, v9

    sub-float/2addr v8, v9

    :cond_4
    invoke-virtual {p1, v4, v5, v8, v1}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    if-nez v7, :cond_5_next

    iget-object v4, v0, Lapp/flux/phone/Base;->regular:Landroid/graphics/Typeface;

    invoke-virtual {v1, v4}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    iget v4, v0, Lapp/flux/phone/Base;->DIM:I

    invoke-virtual {v1, v4}, Landroid/graphics/Paint;->setColor(I)V

    const/high16 v4, 0x41200000    # 10.0f

    invoke-virtual {v0, v4}, Lapp/flux/phone/Base;->d(F)I

    move-result v4

    int-to-float v4, v4

    invoke-virtual {v1, v4}, Landroid/graphics/Paint;->setTextSize(F)V

    invoke-virtual {v3}, Landroid/graphics/RectF;->centerY()F

    move-result v3

    const/high16 v4, 0x41600000    # 14.0f

    invoke-virtual {v0, v4}, Lapp/flux/phone/Base;->d(F)I

    move-result v4

    int-to-float v4, v4

    add-float/2addr v3, v4

    invoke-virtual {p1, v6, v5, v3, v1}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    :cond_5_next
    :goto_2
    add-int/lit8 v2, v2, 0x1

    goto/16 :goto_0

    :cond_5
    return-void

    nop

    :array_0
    .array-data 4
        0x0
        0x3ec28f5c    # 0.38f
        0x3f800000    # 1.0f
    .end array-data
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 4

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    iput v0, p0, Lapp/flux/phone/SquishPad;->fx:F

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v1

    iput v1, p0, Lapp/flux/phone/SquishPad;->fy:F

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result p1

    const/4 v2, -0x1

    const/4 v3, 0x1

    if-eqz p1, :cond_3

    if-eq p1, v3, :cond_1

    const/4 v2, 0x2

    if-eq p1, v2, :cond_0

    const/4 v0, 0x3

    if-ne p1, v0, :cond_4

    const/4 v2, -0x1

    invoke-virtual {p0, v2}, Lapp/flux/phone/SquishPad;->select(I)V

    invoke-virtual {p0}, Lapp/flux/phone/SquishPad;->fade()V

    goto :goto_0

    :cond_0
    invoke-virtual {p0, v0, v1}, Lapp/flux/phone/SquishPad;->hit(FF)I

    move-result p1

    invoke-virtual {p0, p1}, Lapp/flux/phone/SquishPad;->select(I)V

    goto :goto_0

    :cond_1
    invoke-virtual {p0, v0, v1}, Lapp/flux/phone/SquishPad;->hit(FF)I

    move-result p1

    invoke-virtual {p0, v2}, Lapp/flux/phone/SquishPad;->select(I)V

    invoke-virtual {p0}, Lapp/flux/phone/SquishPad;->fade()V

    if-ltz p1, :cond_2

    iget-object v0, p0, Lapp/flux/phone/SquishPad;->onKey:Ljava/util/function/Consumer;

    iget-object v1, p0, Lapp/flux/phone/SquishPad;->digits:[Ljava/lang/String;

    aget-object p1, v1, p1

    invoke-interface {v0, p1}, Ljava/util/function/Consumer;->accept(Ljava/lang/Object;)V

    :cond_2
    invoke-virtual {p0}, Lapp/flux/phone/SquishPad;->performClick()Z

    goto :goto_0

    :cond_3
    invoke-virtual {p0}, Lapp/flux/phone/SquishPad;->getParent()Landroid/view/ViewParent;

    move-result-object p1

    if-eqz p1, :cond_3_np

    invoke-interface {p1, v3}, Landroid/view/ViewParent;->requestDisallowInterceptTouchEvent(Z)V

    :cond_3_np
    iget-object p1, p0, Lapp/flux/phone/SquishPad;->glowAnim:Landroid/animation/ValueAnimator;

    if-eqz p1, :cond_3_ng

    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->cancel()V

    :cond_3_ng
    const/high16 p1, 0x3f800000    # 1.0f

    iput p1, p0, Lapp/flux/phone/SquishPad;->glow:F

    invoke-virtual {p0, v0, v1}, Lapp/flux/phone/SquishPad;->hit(FF)I

    move-result p1

    invoke-virtual {p0, p1}, Lapp/flux/phone/SquishPad;->select(I)V

    :cond_4
    :goto_0
    invoke-virtual {p0}, Lapp/flux/phone/SquishPad;->invalidate()V

    return v3
.end method

.method public performClick()Z
    .locals 1

    invoke-super {p0}, Landroid/view/View;->performClick()Z

    const/4 v0, 0x1

    return v0
.end method

.method select(I)V
    .locals 3

    iget v0, p0, Lapp/flux/phone/SquishPad;->hot:I

    if-ne v0, p1, :cond_0

    return-void

    :cond_0
    iput p1, p0, Lapp/flux/phone/SquishPad;->hot:I

    if-ltz p1, :cond_1

    const/4 v0, 0x3

    invoke-virtual {p0, v0}, Lapp/flux/phone/SquishPad;->performHapticFeedback(I)Z

    :cond_1
    iget-object v0, p0, Lapp/flux/phone/SquishPad;->anim:Landroid/animation/ValueAnimator;

    if-eqz v0, :cond_2

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->cancel()V

    :cond_2
    iget-object v0, p0, Lapp/flux/phone/SquishPad;->now:[F

    invoke-virtual {v0}, [F->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [F

    iput-object v0, p0, Lapp/flux/phone/SquishPad;->from:[F

    const/16 v0, 0xc

    new-array v0, v0, [F

    if-ltz p1, :cond_3

    const/high16 v1, 0x3f800000    # 1.0f

    aput v1, v0, p1

    :cond_3
    iput-object v0, p0, Lapp/flux/phone/SquishPad;->to:[F

    const/4 p1, 0x2

    new-array p1, p1, [F

    fill-array-data p1, :array_0

    invoke-static {p1}, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;

    move-result-object p1

    iput-object p1, p0, Lapp/flux/phone/SquishPad;->anim:Landroid/animation/ValueAnimator;

    const-wide/16 v0, 0x154

    invoke-virtual {p1, v0, v1}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    new-instance v0, Landroid/view/animation/OvershootInterpolator;

    const/high16 v1, 0x3fa00000    # 1.25f

    invoke-direct {v0, v1}, Landroid/view/animation/OvershootInterpolator;-><init>(F)V

    invoke-virtual {p1, v0}, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    new-instance v0, Lapp/flux/phone/SquishPad$1;

    invoke-direct {v0, p0}, Lapp/flux/phone/SquishPad$1;-><init>(Lapp/flux/phone/SquishPad;)V

    invoke-virtual {p1, v0}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->start()V

    return-void

    nop

    :array_0
    .array-data 4
        0x0
        0x3f800000    # 1.0f
    .end array-data
.end method

.method weight(I)F
    .locals 5

    rem-int/lit8 v0, p1, 0x3

    iget-object v1, p0, Lapp/flux/phone/SquishPad;->now:[F

    aget v2, v1, p1

    const v3, 0x3f0ccccd    # 0.55f

    mul-float/2addr v2, v3

    const/high16 v3, 0x3f800000    # 1.0f

    add-float/2addr v3, v2

    const v2, 0x3e6147ae    # 0.22f

    if-lez v0, :cond_0

    add-int/lit8 v4, p1, -0x1

    aget v4, v1, v4

    mul-float/2addr v4, v2

    sub-float/2addr v3, v4

    :cond_0
    const/4 v4, 0x2

    if-ge v0, v4, :cond_1

    add-int/lit8 v4, p1, 0x1

    aget v4, v1, v4

    mul-float/2addr v4, v2

    sub-float/2addr v3, v4

    :cond_1
    const v0, 0x3ee66666    # 0.45f

    invoke-static {v0, v3}, Ljava/lang/Math;->max(FF)F

    move-result v0

    return v0
.end method
