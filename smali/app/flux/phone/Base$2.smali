.class Lapp/flux/phone/Base$2;
.super Landroid/widget/LinearLayout;
.source "Base.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lapp/flux/phone/Base;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final fill:Landroid/graphics/Paint;

.field final synthetic this$0:Lapp/flux/phone/Base;


# direct methods
.method constructor <init>(Lapp/flux/phone/Base;Landroid/content/Context;)V
    .locals 0

    .line 145
    iput-object p1, p0, Lapp/flux/phone/Base$2;->this$0:Lapp/flux/phone/Base;

    invoke-direct {p0, p2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 146
    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1}, Landroid/graphics/Paint;-><init>()V

    iput-object p1, p0, Lapp/flux/phone/Base$2;->fill:Landroid/graphics/Paint;

    .line 145
    return-void
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 7

    .line 150
    invoke-super {p0, p1}, Landroid/widget/LinearLayout;->onDraw(Landroid/graphics/Canvas;)V

    .line 151
    iget-object v0, p0, Lapp/flux/phone/Base$2;->fill:Landroid/graphics/Paint;

    iget-object v1, p0, Lapp/flux/phone/Base$2;->this$0:Lapp/flux/phone/Base;

    invoke-virtual {v1}, Lapp/flux/phone/Base;->topSurface()I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 152
    invoke-virtual {p0}, Lapp/flux/phone/Base$2;->getWidth()I

    move-result v0

    int-to-float v4, v0

    invoke-virtual {p0}, Lapp/flux/phone/Base$2;->getPaddingTop()I

    move-result v0

    int-to-float v5, v0

    iget-object v6, p0, Lapp/flux/phone/Base$2;->fill:Landroid/graphics/Paint;

    const/4 v2, 0x0

    const/4 v3, 0x0

    move-object v1, p1

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 153
    invoke-virtual {p0}, Lapp/flux/phone/Base$2;->getPaddingBottom()I

    move-result v0

    if-lez v0, :cond_0

    invoke-virtual {p0}, Lapp/flux/phone/Base$2;->getChildCount()I

    move-result v0

    if-lez v0, :cond_0

    .line 154
    iget-object v0, p0, Lapp/flux/phone/Base$2;->fill:Landroid/graphics/Paint;

    iget-object v1, p0, Lapp/flux/phone/Base$2;->this$0:Lapp/flux/phone/Base;

    invoke-virtual {v1}, Lapp/flux/phone/Base;->bottomSurface()I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 155
    invoke-virtual {p0}, Lapp/flux/phone/Base$2;->getHeight()I

    move-result v0

    invoke-virtual {p0}, Lapp/flux/phone/Base$2;->getPaddingBottom()I

    move-result v1

    sub-int/2addr v0, v1

    int-to-float v3, v0

    invoke-virtual {p0}, Lapp/flux/phone/Base$2;->getWidth()I

    move-result v0

    int-to-float v4, v0

    invoke-virtual {p0}, Lapp/flux/phone/Base$2;->getHeight()I

    move-result v0

    int-to-float v5, v0

    iget-object v6, p0, Lapp/flux/phone/Base$2;->fill:Landroid/graphics/Paint;

    const/4 v2, 0x0

    move-object v1, p1

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 157
    :cond_0
    return-void
.end method
