.class final Lapp/flux/phone/Sample;
.super Ljava/lang/Object;
.source "Sample.java"


# direct methods
.method constructor <init>()V
    .locals 0

    .line 5
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static scene()Landroid/graphics/Bitmap;
    .locals 24

    .line 7
    const/16 v0, 0x924

    sget-object v1, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    const/16 v2, 0x438

    invoke-static {v2, v0, v1}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v0

    .line 8
    new-instance v1, Landroid/graphics/Canvas;

    invoke-direct {v1, v0}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    .line 9
    new-instance v9, Landroid/graphics/Paint;

    const/4 v3, 0x1

    invoke-direct {v9, v3}, Landroid/graphics/Paint;-><init>(I)V

    .line 10
    nop

    .line 11
    new-instance v3, Landroid/graphics/LinearGradient;

    .line 12
    nop

    .line 13
    nop

    .line 14
    nop

    .line 15
    nop

    .line 16
    const v4, -0xbec08c

    const v5, -0xefd9bd

    const v6, -0xe8dbbb

    const v7, -0x96a16e

    const/16 v8, -0x5a87

    filled-new-array {v6, v7, v8, v4, v5}, [I

    move-result-object v15

    .line 17
    const/4 v4, 0x5

    new-array v4, v4, [F

    fill-array-data v4, :array_0

    .line 18
    sget-object v17, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    .line 11
    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const v14, 0x450d4000    # 2260.0f

    move-object v10, v3

    move-object/from16 v16, v4

    invoke-direct/range {v10 .. v17}, Landroid/graphics/LinearGradient;-><init>(FFFF[I[FLandroid/graphics/Shader$TileMode;)V

    .line 10
    invoke-virtual {v9, v3}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 19
    invoke-virtual {v1, v9}, Landroid/graphics/Canvas;->drawPaint(Landroid/graphics/Paint;)V

    .line 20
    const/4 v10, 0x0

    invoke-virtual {v9, v10}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 21
    new-instance v11, Ljava/util/Random;

    const-wide/16 v3, 0x4e

    invoke-direct {v11, v3, v4}, Ljava/util/Random;-><init>(J)V

    .line 22
    const/4 v3, 0x0

    :goto_0
    const/16 v4, 0x4a

    if-lt v3, v4, :cond_3

    .line 26
    const/16 v3, -0x1c52

    invoke-virtual {v9, v3}, Landroid/graphics/Paint;->setColor(I)V

    .line 27
    const v3, 0x44848000    # 1060.0f

    const/high16 v4, 0x43230000    # 163.0f

    const/high16 v13, 0x442f0000    # 700.0f

    invoke-virtual {v1, v13, v3, v4, v9}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 28
    const v3, -0xb6c198

    const v4, -0xd7d1ad

    const v5, -0x428e80

    const v6, -0x7bb18b

    filled-new-array {v5, v6, v3, v4}, [I

    move-result-object v4

    .line 29
    const/4 v5, 0x0

    :goto_1
    const/4 v3, 0x4

    const/high16 v14, 0x44870000    # 1080.0f

    const/4 v15, 0x0

    if-lt v5, v3, :cond_1

    .line 49
    nop

    .line 50
    new-instance v2, Landroid/graphics/LinearGradient;

    const v22, -0xefd7b9

    sget-object v23, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/16 v17, 0x0

    const v18, 0x44a78000    # 1340.0f

    const/16 v19, 0x0

    const v20, 0x4505c000    # 2140.0f

    const v21, -0x497a65

    move-object/from16 v16, v2

    invoke-direct/range {v16 .. v23}, Landroid/graphics/LinearGradient;-><init>(FFFFIILandroid/graphics/Shader$TileMode;)V

    .line 49
    invoke-virtual {v9, v2}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 51
    const/high16 v6, 0x44870000    # 1080.0f

    const v7, 0x45124000    # 2340.0f

    const/4 v4, 0x0

    const v5, 0x44a78000    # 1340.0f

    move-object v3, v1

    move-object v8, v9

    invoke-virtual/range {v3 .. v8}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 52
    invoke-virtual {v9, v10}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 53
    sget-object v2, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    invoke-virtual {v9, v2}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    .line 54
    const/4 v12, 0x0

    :goto_2
    const/16 v2, 0xaf

    if-lt v12, v2, :cond_0

    .line 62
    new-instance v2, Landroid/graphics/Path;

    invoke-direct {v2}, Landroid/graphics/Path;-><init>()V

    .line 63
    const v3, 0x448fc000    # 1150.0f

    invoke-virtual {v2, v15, v3}, Landroid/graphics/Path;->moveTo(FF)V

    .line 64
    const/high16 v21, 0x44340000    # 720.0f

    const v22, 0x44d34000    # 1690.0f

    const/high16 v17, 0x43a50000    # 330.0f

    const/high16 v18, 0x44b40000    # 1440.0f

    const/high16 v19, 0x43660000    # 230.0f

    const v20, 0x44ba4000    # 1490.0f

    move-object/from16 v16, v2

    invoke-virtual/range {v16 .. v22}, Landroid/graphics/Path;->cubicTo(FFFFFF)V

    .line 65
    const v3, 0x44d34000    # 1690.0f

    invoke-virtual {v2, v15, v3}, Landroid/graphics/Path;->lineTo(FF)V

    .line 66
    invoke-virtual {v2}, Landroid/graphics/Path;->close()V

    .line 67
    const v3, -0xdfd0b2

    invoke-virtual {v9, v3}, Landroid/graphics/Paint;->setColor(I)V

    .line 68
    invoke-virtual {v1, v2, v9}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 69
    invoke-virtual {v2}, Landroid/graphics/Path;->reset()V

    .line 70
    const v3, 0x44b7c000    # 1470.0f

    invoke-virtual {v2, v14, v3}, Landroid/graphics/Path;->moveTo(FF)V

    .line 71
    const/16 v21, 0x0

    const v22, 0x45034000    # 2100.0f

    const v17, 0x4450c000    # 835.0f

    const v18, 0x44e4c000    # 1830.0f

    const/high16 v19, 0x43960000    # 300.0f

    const/high16 v20, 0x44d20000    # 1680.0f

    invoke-virtual/range {v16 .. v22}, Landroid/graphics/Path;->cubicTo(FFFFFF)V

    .line 72
    const v3, 0x45124000    # 2340.0f

    invoke-virtual {v2, v15, v3}, Landroid/graphics/Path;->lineTo(FF)V

    .line 73
    invoke-virtual {v2, v14, v3}, Landroid/graphics/Path;->lineTo(FF)V

    .line 74
    invoke-virtual {v2}, Landroid/graphics/Path;->close()V

    .line 75
    const v3, -0xeee1ca

    invoke-virtual {v9, v3}, Landroid/graphics/Paint;->setColor(I)V

    .line 76
    invoke-virtual {v1, v2, v9}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 77
    return-object v0

    .line 55
    :cond_0
    invoke-virtual {v11}, Ljava/util/Random;->nextFloat()F

    move-result v2

    .line 56
    invoke-virtual {v11}, Ljava/util/Random;->nextFloat()F

    move-result v3

    const/high16 v4, 0x3f000000    # 0.5f

    sub-float/2addr v3, v4

    const/high16 v4, 0x43a00000    # 320.0f

    mul-float/2addr v4, v2

    const/high16 v5, 0x42b40000    # 90.0f

    add-float/2addr v4, v5

    mul-float/2addr v3, v4

    add-float v4, v3, v13

    .line 57
    const/high16 v3, 0x44160000    # 600.0f

    mul-float/2addr v2, v3

    const v3, 0x44a82000    # 1345.0f

    add-float v7, v2, v3

    .line 58
    const v2, 0x70ffcca5

    invoke-virtual {v9, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 59
    invoke-virtual {v11}, Ljava/util/Random;->nextFloat()F

    move-result v2

    const/high16 v3, 0x40a00000    # 5.0f

    mul-float/2addr v2, v3

    const/high16 v3, 0x3f800000    # 1.0f

    add-float/2addr v2, v3

    invoke-virtual {v9, v2}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 60
    invoke-virtual {v11}, Ljava/util/Random;->nextFloat()F

    move-result v2

    const/high16 v3, 0x42680000    # 58.0f

    mul-float/2addr v2, v3

    add-float v6, v4, v2

    move-object v3, v1

    move v5, v7

    move-object v8, v9

    invoke-virtual/range {v3 .. v8}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 54
    add-int/lit8 v12, v12, 0x1

    goto/16 :goto_2

    .line 30
    :cond_1
    new-instance v6, Landroid/graphics/Path;

    invoke-direct {v6}, Landroid/graphics/Path;-><init>()V

    .line 31
    const v7, 0x44bb8000    # 1500.0f

    invoke-virtual {v6, v15, v7}, Landroid/graphics/Path;->moveTo(FF)V

    .line 32
    const/4 v3, 0x0

    :goto_3
    if-le v3, v2, :cond_2

    .line 44
    invoke-virtual {v6, v14, v7}, Landroid/graphics/Path;->lineTo(FF)V

    .line 45
    invoke-virtual {v6}, Landroid/graphics/Path;->close()V

    .line 46
    aget v3, v4, v5

    invoke-virtual {v9, v3}, Landroid/graphics/Paint;->setColor(I)V

    .line 47
    invoke-virtual {v1, v6, v9}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 29
    add-int/lit8 v5, v5, 0x1

    goto/16 :goto_1

    .line 33
    :cond_2
    int-to-float v8, v3

    div-float v15, v8, v14

    .line 36
    nop

    .line 37
    mul-int/lit8 v7, v5, 0x57

    .line 36
    add-int/lit16 v7, v7, 0x3e8

    int-to-double v12, v7

    .line 38
    const/high16 v7, 0x40c00000    # 6.0f

    mul-float/2addr v7, v15

    move/from16 v20, v3

    float-to-double v2, v7

    move-object v7, v11

    int-to-double v10, v5

    const-wide v22, 0x3fe6666666666666L    # 0.7

    mul-double v22, v22, v10

    add-double v2, v2, v22

    invoke-static {v2, v3}, Ljava/lang/Math;->sin(D)D

    move-result-wide v2

    const-wide v22, 0x4057c00000000000L    # 95.0

    mul-double v2, v2, v22

    .line 36
    add-double/2addr v12, v2

    .line 39
    float-to-double v2, v15

    const-wide v22, 0x402c666666666666L    # 14.2

    mul-double v2, v2, v22

    sub-double/2addr v2, v10

    invoke-static {v2, v3}, Ljava/lang/Math;->cos(D)D

    move-result-wide v2

    const-wide/high16 v10, 0x4043000000000000L    # 38.0

    mul-double/2addr v2, v10

    .line 36
    add-double/2addr v12, v2

    .line 40
    const/high16 v2, 0x42080000    # 34.0f

    mul-float/2addr v15, v2

    int-to-float v2, v5

    add-float/2addr v15, v2

    float-to-double v2, v15

    invoke-static {v2, v3}, Ljava/lang/Math;->sin(D)D

    move-result-wide v2

    const-wide/high16 v10, 0x4022000000000000L    # 9.0

    mul-double/2addr v2, v10

    .line 36
    add-double/2addr v12, v2

    .line 41
    invoke-virtual {v7}, Ljava/util/Random;->nextFloat()F

    move-result v2

    const/high16 v3, 0x40400000    # 3.0f

    mul-float/2addr v2, v3

    float-to-double v2, v2

    .line 36
    add-double/2addr v12, v2

    double-to-float v2, v12

    .line 34
    nop

    .line 42
    invoke-virtual {v6, v8, v2}, Landroid/graphics/Path;->lineTo(FF)V

    .line 32
    add-int/lit8 v3, v20, 0x6

    move-object v11, v7

    const/16 v2, 0x438

    const v7, 0x44bb8000    # 1500.0f

    const/4 v10, 0x0

    const/high16 v13, 0x442f0000    # 700.0f

    goto :goto_3

    .line 23
    :cond_3
    move-object v7, v11

    const v2, -0x66000a1d

    invoke-virtual {v9, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 24
    const/16 v2, 0x438

    invoke-virtual {v7, v2}, Ljava/util/Random;->nextInt(I)I

    move-result v4

    int-to-float v4, v4

    const/16 v5, 0x320

    invoke-virtual {v7, v5}, Ljava/util/Random;->nextInt(I)I

    move-result v5

    int-to-float v5, v5

    invoke-virtual {v7}, Ljava/util/Random;->nextFloat()F

    move-result v6

    const v8, 0x400ccccd    # 2.2f

    mul-float/2addr v6, v8

    const v8, 0x3f333333    # 0.7f

    add-float/2addr v6, v8

    invoke-virtual {v1, v4, v5, v6, v9}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 22
    add-int/lit8 v3, v3, 0x1

    const/4 v10, 0x0

    goto/16 :goto_0

    nop

    :array_0
    .array-data 4
        0x0
        0x3ea3d70a    # 0.32f
        0x3f028f5c    # 0.51f
        0x3f2147ae    # 0.63f
        0x3f800000    # 1.0f
    .end array-data
.end method
