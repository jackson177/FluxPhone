.class Lapp/flux/phone/Main$3;
.super Landroid/widget/BaseAdapter;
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

    .line 564
    iput-object p1, p0, Lapp/flux/phone/Main$3;->this$0:Lapp/flux/phone/Main;

    invoke-direct {p0}, Landroid/widget/BaseAdapter;-><init>()V

    return-void
.end method


# virtual methods
.method public getCount()I
    .locals 1

    .line 566
    iget-object v0, p0, Lapp/flux/phone/Main$3;->this$0:Lapp/flux/phone/Main;

    iget-object v0, v0, Lapp/flux/phone/Main;->shown:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    return v0
.end method

.method public getItem(I)Lapp/flux/phone/Main$P;
    .locals 1

    .line 570
    iget-object v0, p0, Lapp/flux/phone/Main$3;->this$0:Lapp/flux/phone/Main;

    iget-object v0, v0, Lapp/flux/phone/Main;->shown:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lapp/flux/phone/Main$P;

    return-object p1
.end method

.method public bridge synthetic getItem(I)Ljava/lang/Object;
    .locals 0

    .line 1
    invoke-virtual {p0, p1}, Lapp/flux/phone/Main$3;->getItem(I)Lapp/flux/phone/Main$P;

    move-result-object p1

    return-object p1
.end method

.method public getItemId(I)J
    .locals 2

    .line 574
    int-to-long v0, p1

    return-wide v0
.end method

.method public getItemViewType(I)I
    .locals 0

    .line 582
    invoke-virtual {p0, p1}, Lapp/flux/phone/Main$3;->getItem(I)Lapp/flux/phone/Main$P;

    move-result-object p1

    iget-object p1, p1, Lapp/flux/phone/Main$P;->clip:Ljava/io/File;

    if-nez p1, :cond_0

    const/4 p1, 0x0

    goto :goto_0

    :cond_0
    const/4 p1, 0x1

    :goto_0
    return p1
.end method

.method public getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
    .locals 0

    .line 586
    invoke-virtual {p0, p1}, Lapp/flux/phone/Main$3;->getItem(I)Lapp/flux/phone/Main$P;

    move-result-object p3

    iget-object p3, p3, Lapp/flux/phone/Main$P;->clip:Ljava/io/File;

    if-eqz p3, :cond_0

    iget-object p2, p0, Lapp/flux/phone/Main$3;->this$0:Lapp/flux/phone/Main;

    invoke-virtual {p0, p1}, Lapp/flux/phone/Main$3;->getItem(I)Lapp/flux/phone/Main$P;

    move-result-object p1

    invoke-virtual {p2, p1}, Lapp/flux/phone/Main;->clipView(Lapp/flux/phone/Main$P;)Landroid/view/View;

    move-result-object p1

    return-object p1

    .line 587
    :cond_0
    iget-object p3, p0, Lapp/flux/phone/Main$3;->this$0:Lapp/flux/phone/Main;

    invoke-virtual {p0, p1}, Lapp/flux/phone/Main$3;->getItem(I)Lapp/flux/phone/Main$P;

    move-result-object p1

    invoke-virtual {p3, p1, p2}, Lapp/flux/phone/Main;->card(Lapp/flux/phone/Main$P;Landroid/view/View;)Landroid/view/View;

    move-result-object p1

    return-object p1
.end method

.method public getViewTypeCount()I
    .locals 1

    .line 578
    const/4 v0, 0x2

    return v0
.end method
