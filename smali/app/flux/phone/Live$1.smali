.class Lapp/flux/phone/Live$1;
.super Landroid/widget/FrameLayout;
.source "Live.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lapp/flux/phone/Live;->render()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lapp/flux/phone/Live;


# direct methods
.method constructor <init>(Lapp/flux/phone/Live;Landroid/content/Context;)V
    .locals 0

    .line 733
    iput-object p1, p0, Lapp/flux/phone/Live$1;->this$0:Lapp/flux/phone/Live;

    invoke-direct {p0, p2}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    return-void
.end method


# virtual methods
.method protected onMeasure(II)V
    .locals 1

    .line 736
    invoke-static {p2}, Landroid/view/View$MeasureSpec;->getMode(I)I

    move-result v0

    if-nez v0, :cond_0

    .line 737
    const/4 p2, 0x0

    const/high16 v0, 0x40000000    # 2.0f

    invoke-static {p2, v0}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result p2

    .line 738
    :cond_0
    invoke-super {p0, p1, p2}, Landroid/widget/FrameLayout;->onMeasure(II)V

    .line 739
    return-void
.end method
