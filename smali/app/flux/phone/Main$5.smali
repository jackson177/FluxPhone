.class Lapp/flux/phone/Main$5;
.super Landroid/view/ViewOutlineProvider;
.source "Main.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lapp/flux/phone/Main;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lapp/flux/phone/Main;


# direct methods
.method constructor <init>(Lapp/flux/phone/Main;)V
    .locals 0

    .line 615
    iput-object p1, p0, Lapp/flux/phone/Main$5;->this$0:Lapp/flux/phone/Main;

    invoke-direct {p0}, Landroid/view/ViewOutlineProvider;-><init>()V

    return-void
.end method


# virtual methods
.method public getOutline(Landroid/view/View;Landroid/graphics/Outline;)V
    .locals 7

    .line 617
    iget-object v0, p0, Lapp/flux/phone/Main$5;->this$0:Lapp/flux/phone/Main;

    iget v0, v0, Lapp/flux/phone/Main;->cut:F

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v2

    invoke-virtual {p1}, Landroid/view/View;->getWidth()I

    move-result v4

    invoke-virtual {p1}, Landroid/view/View;->getHeight()I

    move-result v5

    iget-object p1, p0, Lapp/flux/phone/Main$5;->this$0:Lapp/flux/phone/Main;

    const/high16 v0, 0x41900000    # 18.0f

    invoke-virtual {p1, v0}, Lapp/flux/phone/Main;->d(F)I

    move-result p1

    int-to-float v6, p1

    const/4 v3, 0x0

    move-object v1, p2

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Outline;->setRoundRect(IIIIF)V

    .line 618
    return-void
.end method
