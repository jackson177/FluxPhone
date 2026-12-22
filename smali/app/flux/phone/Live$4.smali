.class Lapp/flux/phone/Live$4;
.super Landroid/view/ViewOutlineProvider;
.source "Live.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lapp/flux/phone/Live;->roundedPanel(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lapp/flux/phone/Live;

.field private final synthetic val$radius:F


# direct methods
.method constructor <init>(Lapp/flux/phone/Live;F)V
    .locals 0

    .line 1606
    iput-object p1, p0, Lapp/flux/phone/Live$4;->this$0:Lapp/flux/phone/Live;

    iput p2, p0, Lapp/flux/phone/Live$4;->val$radius:F

    invoke-direct {p0}, Landroid/view/ViewOutlineProvider;-><init>()V

    return-void
.end method


# virtual methods
.method public getOutline(Landroid/view/View;Landroid/graphics/Outline;)V
    .locals 6

    .line 1608
    invoke-virtual {p1}, Landroid/view/View;->getWidth()I

    move-result v3

    invoke-virtual {p1}, Landroid/view/View;->getHeight()I

    move-result v4

    iget v5, p0, Lapp/flux/phone/Live$4;->val$radius:F

    const/4 v1, 0x0

    const/4 v2, 0x0

    move-object v0, p2

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Outline;->setRoundRect(IIIIF)V

    .line 1609
    return-void
.end method
