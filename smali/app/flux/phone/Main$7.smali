.class Lapp/flux/phone/Main$7;
.super Ljava/lang/Object;
.source "Main.java"

# interfaces
.implements Landroid/widget/AbsListView$OnScrollListener;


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

    .line 654
    iput-object p1, p0, Lapp/flux/phone/Main$7;->this$0:Lapp/flux/phone/Main;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onScroll(Landroid/widget/AbsListView;III)V
    .locals 5

    .line 660
    iget-object p3, p0, Lapp/flux/phone/Main$7;->this$0:Lapp/flux/phone/Main;

    iget-object p3, p3, Lapp/flux/phone/Main;->dayHeader:Landroid/widget/TextView;

    if-nez p3, :cond_0

    return-void

    .line 662
    :cond_0
    iget-object p3, p0, Lapp/flux/phone/Main$7;->this$0:Lapp/flux/phone/Main;

    iget-object p3, p3, Lapp/flux/phone/Main;->prefs:Landroid/content/SharedPreferences;

    const-string p4, "sticky"

    const/4 v0, 0x0

    invoke-interface {p3, p4, v0}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p3

    const/16 p4, 0x8

    const/4 v1, 0x1

    if-eqz p3, :cond_2

    .line 663
    iget-object p3, p0, Lapp/flux/phone/Main$7;->this$0:Lapp/flux/phone/Main;

    iget-boolean p3, p3, Lapp/flux/phone/Main;->searching:Z

    if-nez p3, :cond_2

    .line 664
    iget-object p3, p0, Lapp/flux/phone/Main$7;->this$0:Lapp/flux/phone/Main;

    iget p3, p3, Lapp/flux/phone/Main;->tab:I

    if-eqz p3, :cond_1

    iget-object p3, p0, Lapp/flux/phone/Main$7;->this$0:Lapp/flux/phone/Main;

    iget p3, p3, Lapp/flux/phone/Main;->tab:I

    if-ne p3, p4, :cond_2

    .line 665
    :cond_1
    if-lez p2, :cond_2

    .line 666
    iget-object p3, p0, Lapp/flux/phone/Main$7;->this$0:Lapp/flux/phone/Main;

    iget-object p3, p3, Lapp/flux/phone/Main;->shown:Ljava/util/List;

    invoke-interface {p3}, Ljava/util/List;->size()I

    move-result p3

    if-gt p2, p3, :cond_2

    .line 667
    invoke-virtual {p1}, Landroid/widget/AbsListView;->getChildCount()I

    move-result p3

    .line 661
    if-lez p3, :cond_2

    move p3, v1

    goto :goto_0

    :cond_2
    move p3, v0

    .line 668
    :goto_0
    if-eqz p3, :cond_6

    .line 669
    iget-object p3, p0, Lapp/flux/phone/Main$7;->this$0:Lapp/flux/phone/Main;

    iget-object p3, p3, Lapp/flux/phone/Main;->shown:Ljava/util/List;

    add-int/lit8 v2, p2, -0x1

    invoke-interface {p3, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Lapp/flux/phone/Main$P;

    .line 670
    invoke-virtual {p1, v0}, Landroid/widget/AbsListView;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    .line 671
    iget-boolean v3, p3, Lapp/flux/phone/Main$P;->first:Z

    if-eqz v3, :cond_3

    invoke-virtual {v2}, Landroid/view/View;->getTop()I

    move-result v2

    iget-object v3, p0, Lapp/flux/phone/Main$7;->this$0:Lapp/flux/phone/Main;

    const/high16 v4, 0x41f00000    # 30.0f

    invoke-virtual {v3, v4}, Lapp/flux/phone/Main;->d(F)I

    move-result v3

    neg-int v3, v3

    if-lt v2, v3, :cond_3

    move v2, v0

    goto :goto_1

    :cond_3
    move v2, v1

    .line 672
    :goto_1
    if-eqz v2, :cond_5

    .line 673
    iget-object v3, p0, Lapp/flux/phone/Main$7;->this$0:Lapp/flux/phone/Main;

    iget-object v3, v3, Lapp/flux/phone/Main;->dayHeader:Landroid/widget/TextView;

    iget-object p3, p3, Lapp/flux/phone/Main$P;->group:Ljava/lang/String;

    invoke-virtual {v3, p3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 674
    iget-object p3, p0, Lapp/flux/phone/Main$7;->this$0:Lapp/flux/phone/Main;

    iget-object p3, p3, Lapp/flux/phone/Main;->list:Landroid/widget/ListView;

    invoke-virtual {p3}, Landroid/widget/ListView;->getTranslationY()F

    move-result p3

    .line 675
    iget-object v3, p0, Lapp/flux/phone/Main$7;->this$0:Lapp/flux/phone/Main;

    iget-object v3, v3, Lapp/flux/phone/Main;->shown:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    if-ge p2, v3, :cond_4

    iget-object v3, p0, Lapp/flux/phone/Main$7;->this$0:Lapp/flux/phone/Main;

    iget-object v3, v3, Lapp/flux/phone/Main;->shown:Ljava/util/List;

    invoke-interface {v3, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lapp/flux/phone/Main$P;

    iget-boolean p2, p2, Lapp/flux/phone/Main$P;->first:Z

    if-eqz p2, :cond_4

    invoke-virtual {p1}, Landroid/widget/AbsListView;->getChildCount()I

    move-result p2

    if-le p2, v1, :cond_4

    .line 676
    invoke-virtual {p1, v1}, Landroid/widget/AbsListView;->getChildAt(I)Landroid/view/View;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/View;->getTop()I

    move-result p1

    iget-object p2, p0, Lapp/flux/phone/Main$7;->this$0:Lapp/flux/phone/Main;

    const/high16 v1, 0x42100000    # 36.0f

    invoke-virtual {p2, v1}, Lapp/flux/phone/Main;->d(F)I

    move-result p2

    sub-int/2addr p1, p2

    invoke-static {v0, p1}, Ljava/lang/Math;->min(II)I

    move-result p1

    int-to-float p1, p1

    add-float/2addr p3, p1

    .line 677
    :cond_4
    iget-object p1, p0, Lapp/flux/phone/Main$7;->this$0:Lapp/flux/phone/Main;

    iget-object p1, p1, Lapp/flux/phone/Main;->dayHeader:Landroid/widget/TextView;

    invoke-virtual {p1, p3}, Landroid/widget/TextView;->setTranslationY(F)V

    .line 680
    :cond_5
    move p3, v2

    :cond_6
    iget-object p1, p0, Lapp/flux/phone/Main$7;->this$0:Lapp/flux/phone/Main;

    iget-object p1, p1, Lapp/flux/phone/Main;->dayHeader:Landroid/widget/TextView;

    if-eqz p3, :cond_7

    goto :goto_2

    :cond_7
    move v0, p4

    :goto_2
    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setVisibility(I)V

    .line 681
    return-void
.end method

.method public onScrollStateChanged(Landroid/widget/AbsListView;I)V
    .locals 0

    .line 656
    if-nez p2, :cond_0

    const/4 p2, -0x1

    invoke-virtual {p1, p2}, Landroid/widget/AbsListView;->canScrollVertically(I)Z

    move-result p1

    if-nez p1, :cond_0

    iget-object p1, p0, Lapp/flux/phone/Main$7;->this$0:Lapp/flux/phone/Main;

    const/4 p2, 0x0

    invoke-virtual {p1, p2}, Lapp/flux/phone/Main;->direction(Z)V

    .line 657
    :cond_0
    return-void
.end method
