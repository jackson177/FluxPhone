.class Lapp/flux/phone/Motion$Aurora;
.super Landroid/view/View;
.source "Motion.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lapp/flux/phone/Motion;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "Aurora"
.end annotation


# instance fields
.field first:I

.field ink:Landroid/graphics/Paint;

.field second:I


# direct methods
.method constructor <init>(Lapp/flux/phone/Base;Landroid/graphics/Bitmap;)V
    .locals 1

    .line 43
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 39
    new-instance p1, Landroid/graphics/Paint;

    const/4 v0, 0x1

    invoke-direct {p1, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lapp/flux/phone/Motion$Aurora;->ink:Landroid/graphics/Paint;

    .line 44
    invoke-virtual {p2}, Landroid/graphics/Bitmap;->getWidth()I

    move-result p1

    div-int/lit8 p1, p1, 0x4

    invoke-virtual {p2}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v0

    div-int/lit8 v0, v0, 0x3

    invoke-virtual {p2, p1, v0}, Landroid/graphics/Bitmap;->getPixel(II)I

    move-result p1

    iput p1, p0, Lapp/flux/phone/Motion$Aurora;->first:I

    .line 45
    invoke-virtual {p2}, Landroid/graphics/Bitmap;->getWidth()I

    move-result p1

    mul-int/lit8 p1, p1, 0x3

    div-int/lit8 p1, p1, 0x4

    invoke-virtual {p2}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v0

    mul-int/lit8 v0, v0, 0x2

    div-int/lit8 v0, v0, 0x3

    invoke-virtual {p2, p1, v0}, Landroid/graphics/Bitmap;->getPixel(II)I

    move-result p1

    iput p1, p0, Lapp/flux/phone/Motion$Aurora;->second:I

    .line 46
    return-void
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 7

    .line 54
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    long-to-float v0, v0

    const v1, 0x455ac000    # 3500.0f

    div-float/2addr v0, v1

    .line 55
    nop

    .line 56
    float-to-double v0, v0

    invoke-static {v0, v1}, Ljava/lang/Math;->sin(D)D

    move-result-wide v2

    double-to-float v2, v2

    invoke-virtual {p0}, Lapp/flux/phone/Motion$Aurora;->getWidth()I

    move-result v3

    int-to-float v3, v3

    mul-float/2addr v2, v3

    const v3, 0x3f19999a    # 0.6f

    mul-float/2addr v2, v3

    invoke-static {v0, v1}, Ljava/lang/Math;->cos(D)D

    move-result-wide v0

    double-to-float v0, v0

    invoke-virtual {p0}, Lapp/flux/phone/Motion$Aurora;->getHeight()I

    move-result v1

    int-to-float v1, v1

    mul-float/2addr v0, v1

    const v1, 0x3ecccccd    # 0.4f

    mul-float/2addr v0, v1

    .line 55
    invoke-virtual {p1, v2, v0}, Landroid/graphics/Canvas;->translate(FF)V

    .line 57
    iget-object v0, p0, Lapp/flux/phone/Motion$Aurora;->ink:Landroid/graphics/Paint;

    const/16 v1, 0x52

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 58
    invoke-virtual {p0}, Lapp/flux/phone/Motion$Aurora;->getWidth()I

    move-result v0

    neg-int v0, v0

    int-to-float v2, v0

    invoke-virtual {p0}, Lapp/flux/phone/Motion$Aurora;->getHeight()I

    move-result v0

    neg-int v0, v0

    int-to-float v3, v0

    invoke-virtual {p0}, Lapp/flux/phone/Motion$Aurora;->getWidth()I

    move-result v0

    mul-int/lit8 v0, v0, 0x2

    int-to-float v4, v0

    invoke-virtual {p0}, Lapp/flux/phone/Motion$Aurora;->getHeight()I

    move-result v0

    mul-int/lit8 v0, v0, 0x2

    int-to-float v5, v0

    iget-object v6, p0, Lapp/flux/phone/Motion$Aurora;->ink:Landroid/graphics/Paint;

    move-object v1, p1

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 59
    invoke-virtual {p0}, Lapp/flux/phone/Motion$Aurora;->isShown()Z

    move-result p1

    if-eqz p1, :cond_0

    const-wide/16 v0, 0x30

    invoke-virtual {p0, v0, v1}, Lapp/flux/phone/Motion$Aurora;->postInvalidateDelayed(J)V

    .line 60
    :cond_0
    return-void
.end method

.method protected onSizeChanged(IIII)V
    .locals 8

    .line 49
    if-lez p1, :cond_0

    if-lez p2, :cond_0

    .line 50
    iget-object p3, p0, Lapp/flux/phone/Motion$Aurora;->ink:Landroid/graphics/Paint;

    new-instance p4, Landroid/graphics/LinearGradient;

    int-to-float v3, p1

    int-to-float v4, p2

    iget v5, p0, Lapp/flux/phone/Motion$Aurora;->first:I

    iget v6, p0, Lapp/flux/phone/Motion$Aurora;->second:I

    sget-object v7, Landroid/graphics/Shader$TileMode;->MIRROR:Landroid/graphics/Shader$TileMode;

    const/4 v1, 0x0

    const/4 v2, 0x0

    move-object v0, p4

    invoke-direct/range {v0 .. v7}, Landroid/graphics/LinearGradient;-><init>(FFFFIILandroid/graphics/Shader$TileMode;)V

    invoke-virtual {p3, p4}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 51
    :cond_0
    return-void
.end method
