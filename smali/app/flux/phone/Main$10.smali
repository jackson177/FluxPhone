.class Lapp/flux/phone/Main$10;
.super Landroid/widget/HorizontalScrollView;
.source "Main.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lapp/flux/phone/Main;->refresh()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lapp/flux/phone/Main;

.field private final synthetic val$r:Landroid/widget/LinearLayout;


# direct methods
.method constructor <init>(Lapp/flux/phone/Main;Landroid/content/Context;Landroid/widget/LinearLayout;)V
    .locals 0

    .line 2039
    iput-object p1, p0, Lapp/flux/phone/Main$10;->this$0:Lapp/flux/phone/Main;

    iput-object p3, p0, Lapp/flux/phone/Main$10;->val$r:Landroid/widget/LinearLayout;

    invoke-direct {p0, p2}, Landroid/widget/HorizontalScrollView;-><init>(Landroid/content/Context;)V

    return-void
.end method


# virtual methods
.method protected onMeasure(II)V
    .locals 3

    .line 2042
    invoke-static {p1}, Landroid/view/View$MeasureSpec;->getSize(I)I

    move-result v0

    invoke-virtual {p0}, Lapp/flux/phone/Main$10;->getPaddingLeft()I

    move-result v1

    sub-int/2addr v0, v1

    invoke-virtual {p0}, Lapp/flux/phone/Main$10;->getPaddingRight()I

    move-result v1

    sub-int/2addr v0, v1

    .line 2043
    if-lez v0, :cond_1

    .line 2044
    iget-object v1, p0, Lapp/flux/phone/Main$10;->this$0:Lapp/flux/phone/Main;

    const/high16 v2, 0x42980000    # 76.0f

    invoke-virtual {v1, v2}, Lapp/flux/phone/Main;->d(F)I

    move-result v1

    invoke-static {v0, v1}, Lapp/flux/phone/Travel;->favoriteWidth(II)I

    move-result v0

    .line 2045
    const/4 v1, 0x0

    :goto_0
    iget-object v2, p0, Lapp/flux/phone/Main$10;->val$r:Landroid/widget/LinearLayout;

    invoke-virtual {v2}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v2

    if-lt v1, v2, :cond_0

    goto :goto_1

    .line 2046
    :cond_0
    iget-object v2, p0, Lapp/flux/phone/Main$10;->val$r:Landroid/widget/LinearLayout;

    invoke-virtual {v2, v1}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    invoke-virtual {v2}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v2

    iput v0, v2, Landroid/view/ViewGroup$LayoutParams;->width:I

    .line 2045
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 2048
    :cond_1
    :goto_1
    invoke-super {p0, p1, p2}, Landroid/widget/HorizontalScrollView;->onMeasure(II)V

    .line 2049
    return-void
.end method
