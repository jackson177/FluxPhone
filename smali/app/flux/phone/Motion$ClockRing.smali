.class Lapp/flux/phone/Motion$ClockRing;
.super Landroid/view/View;
.source "Motion.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lapp/flux/phone/Motion;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "ClockRing"
.end annotation


# instance fields
.field final paint:Landroid/graphics/Paint;

.field time:J


# direct methods
.method constructor <init>(Lapp/flux/phone/Base;J)V
    .locals 2

    .line 19
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 15
    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lapp/flux/phone/Motion$ClockRing;->paint:Landroid/graphics/Paint;

    .line 20
    iput-wide p2, p0, Lapp/flux/phone/Motion$ClockRing;->time:J

    .line 21
    iget-object p2, p0, Lapp/flux/phone/Motion$ClockRing;->paint:Landroid/graphics/Paint;

    sget-object p3, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {p2, p3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 22
    iget-object p2, p0, Lapp/flux/phone/Motion$ClockRing;->paint:Landroid/graphics/Paint;

    sget-object p3, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    invoke-virtual {p2, p3}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    .line 23
    iget-object p2, p0, Lapp/flux/phone/Motion$ClockRing;->paint:Landroid/graphics/Paint;

    const/high16 p3, 0x40800000    # 4.0f

    invoke-virtual {p1, p3}, Lapp/flux/phone/Base;->d(F)I

    move-result p3

    int-to-float p3, p3

    invoke-virtual {p2, p3}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 24
    iget-object p2, p0, Lapp/flux/phone/Motion$ClockRing;->paint:Landroid/graphics/Paint;

    iget p1, p1, Lapp/flux/phone/Base;->accent:I

    invoke-virtual {p2, p1}, Landroid/graphics/Paint;->setColor(I)V

    .line 25
    return-void
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 14

    .line 28
    invoke-virtual {p0}, Lapp/flux/phone/Motion$ClockRing;->getWidth()I

    move-result v0

    int-to-float v0, v0

    const/high16 v1, 0x40000000    # 2.0f

    div-float/2addr v0, v1

    invoke-virtual {p0}, Lapp/flux/phone/Motion$ClockRing;->getHeight()I

    move-result v2

    int-to-float v2, v2

    div-float/2addr v2, v1

    invoke-static {v0, v2}, Ljava/lang/Math;->min(FF)F

    move-result v1

    iget-object v3, p0, Lapp/flux/phone/Motion$ClockRing;->paint:Landroid/graphics/Paint;

    invoke-virtual {v3}, Landroid/graphics/Paint;->getStrokeWidth()F

    move-result v3

    sub-float/2addr v1, v3

    .line 29
    iget-object v3, p0, Lapp/flux/phone/Motion$ClockRing;->paint:Landroid/graphics/Paint;

    const/16 v4, 0x37

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 30
    iget-object v3, p0, Lapp/flux/phone/Motion$ClockRing;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v2, v1, v3}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 31
    iget-object v3, p0, Lapp/flux/phone/Motion$ClockRing;->paint:Landroid/graphics/Paint;

    const/16 v4, 0xff

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 32
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    iget-wide v5, p0, Lapp/flux/phone/Motion$ClockRing;->time:J

    sub-long/2addr v3, v5

    const-wide/16 v5, 0x0

    invoke-static {v5, v6, v3, v4}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v3

    const-wide/32 v5, 0xea60

    rem-long/2addr v3, v5

    long-to-float v3, v3

    const v4, 0x3bc49ba6    # 0.006f

    mul-float v11, v3, v4

    .line 33
    sub-float v6, v0, v1

    sub-float v7, v2, v1

    add-float v8, v0, v1

    add-float v9, v2, v1

    const/4 v12, 0x0

    iget-object v13, p0, Lapp/flux/phone/Motion$ClockRing;->paint:Landroid/graphics/Paint;

    const/high16 v10, -0x3d4c0000    # -90.0f

    move-object v5, p1

    invoke-virtual/range {v5 .. v13}, Landroid/graphics/Canvas;->drawArc(FFFFFFZLandroid/graphics/Paint;)V

    .line 34
    invoke-virtual {p0}, Lapp/flux/phone/Motion$ClockRing;->isShown()Z

    move-result p1

    if-eqz p1, :cond_0

    const-wide/16 v0, 0xc8

    invoke-virtual {p0, v0, v1}, Lapp/flux/phone/Motion$ClockRing;->postInvalidateDelayed(J)V

    .line 35
    :cond_0
    return-void
.end method
