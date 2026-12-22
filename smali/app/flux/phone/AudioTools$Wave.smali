.class Lapp/flux/phone/AudioTools$Wave;
.super Landroid/view/View;
.source "AudioTools.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lapp/flux/phone/AudioTools;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "Wave"
.end annotation


# instance fields
.field owner:Lapp/flux/phone/Main;

.field paint:Landroid/graphics/Paint;

.field peaks:[F

.field progress:F


# direct methods
.method constructor <init>(Lapp/flux/phone/Main;)V
    .locals 2

    .line 21
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 17
    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lapp/flux/phone/AudioTools$Wave;->paint:Landroid/graphics/Paint;

    .line 22
    iput-object p1, p0, Lapp/flux/phone/AudioTools$Wave;->owner:Lapp/flux/phone/Main;

    .line 23
    iget-object p1, p0, Lapp/flux/phone/AudioTools$Wave;->paint:Landroid/graphics/Paint;

    sget-object v0, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    .line 24
    return-void
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 11

    .line 27
    iget-object v0, p0, Lapp/flux/phone/AudioTools$Wave;->peaks:[F

    if-nez v0, :cond_0

    return-void

    .line 28
    :cond_0
    invoke-virtual {p0}, Lapp/flux/phone/AudioTools$Wave;->getWidth()I

    move-result v0

    int-to-float v0, v0

    iget-object v1, p0, Lapp/flux/phone/AudioTools$Wave;->peaks:[F

    array-length v1, v1

    int-to-float v1, v1

    div-float/2addr v0, v1

    invoke-virtual {p0}, Lapp/flux/phone/AudioTools$Wave;->getHeight()I

    move-result v1

    int-to-float v1, v1

    const/high16 v2, 0x3f000000    # 0.5f

    mul-float/2addr v1, v2

    .line 29
    iget-object v3, p0, Lapp/flux/phone/AudioTools$Wave;->paint:Landroid/graphics/Paint;

    const v4, 0x3f2147ae    # 0.63f

    mul-float/2addr v4, v0

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 30
    const/4 v3, 0x0

    :goto_0
    iget-object v4, p0, Lapp/flux/phone/AudioTools$Wave;->peaks:[F

    array-length v4, v4

    if-lt v3, v4, :cond_1

    .line 35
    return-void

    .line 31
    :cond_1
    int-to-float v4, v3

    add-float/2addr v4, v2

    mul-float v8, v4, v0

    const v4, 0x3f5eb852    # 0.87f

    mul-float/2addr v4, v1

    iget-object v5, p0, Lapp/flux/phone/AudioTools$Wave;->peaks:[F

    aget v5, v5, v3

    mul-float/2addr v4, v5

    const/high16 v5, 0x40000000    # 2.0f

    invoke-static {v5, v4}, Ljava/lang/Math;->max(FF)F

    move-result v4

    .line 32
    iget-object v5, p0, Lapp/flux/phone/AudioTools$Wave;->paint:Landroid/graphics/Paint;

    invoke-virtual {p0}, Lapp/flux/phone/AudioTools$Wave;->getWidth()I

    move-result v6

    int-to-float v6, v6

    iget v7, p0, Lapp/flux/phone/AudioTools$Wave;->progress:F

    mul-float/2addr v6, v7

    cmpg-float v6, v8, v6

    if-gtz v6, :cond_2

    iget-object v6, p0, Lapp/flux/phone/AudioTools$Wave;->owner:Lapp/flux/phone/Main;

    iget v6, v6, Lapp/flux/phone/Main;->accent:I

    goto :goto_1

    :cond_2
    iget-object v6, p0, Lapp/flux/phone/AudioTools$Wave;->owner:Lapp/flux/phone/Main;

    iget v6, v6, Lapp/flux/phone/Main;->DIM:I

    :goto_1
    invoke-virtual {v5, v6}, Landroid/graphics/Paint;->setColor(I)V

    .line 33
    sub-float v7, v1, v4

    add-float v9, v1, v4

    iget-object v10, p0, Lapp/flux/phone/AudioTools$Wave;->paint:Landroid/graphics/Paint;

    move-object v5, p1

    move v6, v8

    invoke-virtual/range {v5 .. v10}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 30
    add-int/lit8 v3, v3, 0x1

    goto :goto_0
.end method
