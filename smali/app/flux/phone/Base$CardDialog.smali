.class Lapp/flux/phone/Base$CardDialog;
.super Landroid/app/Dialog;
.source "Base.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lapp/flux/phone/Base;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "CardDialog"
.end annotation


# instance fields
.field body:Landroid/widget/LinearLayout;

.field closing:Z

.field surface:Landroid/widget/ScrollView;

.field final synthetic this$0:Lapp/flux/phone/Base;


# direct methods
.method constructor <init>(Lapp/flux/phone/Base;ILjava/lang/String;Ljava/lang/String;)V
    .locals 9

    .line 853
    iput-object p1, p0, Lapp/flux/phone/Base$CardDialog;->this$0:Lapp/flux/phone/Base;

    .line 854
    const v0, 0x7f040001

    invoke-direct {p0, p1, v0}, Landroid/app/Dialog;-><init>(Landroid/content/Context;I)V

    .line 855
    new-instance v0, Landroid/widget/FrameLayout;

    invoke-direct {v0, p1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 856
    const/high16 v1, 0x73000000

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->setBackgroundColor(I)V

    .line 857
    new-instance v1, Lapp/flux/phone/Base$CardDialog$$ExternalSyntheticLambda1;

    invoke-direct {v1, p0}, Lapp/flux/phone/Base$CardDialog$$ExternalSyntheticLambda1;-><init>(Lapp/flux/phone/Base$CardDialog;)V

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 858
    new-instance v1, Landroid/widget/ScrollView;

    invoke-direct {v1, p1}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    iput-object v1, p0, Lapp/flux/phone/Base$CardDialog;->surface:Landroid/widget/ScrollView;

    .line 859
    iget-object v1, p0, Lapp/flux/phone/Base$CardDialog;->surface:Landroid/widget/ScrollView;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/widget/ScrollView;->setVerticalScrollBarEnabled(Z)V

    .line 860
    iget-object v1, p0, Lapp/flux/phone/Base$CardDialog;->surface:Landroid/widget/ScrollView;

    const/4 v3, 0x2

    invoke-virtual {v1, v3}, Landroid/widget/ScrollView;->setOverScrollMode(I)V

    .line 861
    iget-object v1, p0, Lapp/flux/phone/Base$CardDialog;->surface:Landroid/widget/ScrollView;

    const/4 v3, 0x1

    invoke-virtual {v1, v3}, Landroid/widget/ScrollView;->setClickable(Z)V

    .line 862
    iget-object v1, p0, Lapp/flux/phone/Base$CardDialog;->surface:Landroid/widget/ScrollView;

    iget v4, p1, Lapp/flux/phone/Base;->BAR:I

    const/16 v5, 0x22

    invoke-virtual {p1, v1, v4, v5}, Lapp/flux/phone/Base;->bg(Landroid/view/View;II)V

    .line 863
    iget-object v1, p0, Lapp/flux/phone/Base$CardDialog;->surface:Landroid/widget/ScrollView;

    invoke-virtual {v1, v3}, Landroid/widget/ScrollView;->setClipToOutline(Z)V

    .line 864
    iget-object v1, p0, Lapp/flux/phone/Base$CardDialog;->surface:Landroid/widget/ScrollView;

    new-instance v3, Landroid/widget/FrameLayout$LayoutParams;

    const/16 v4, 0x50

    const/4 v5, -0x1

    const/4 v6, -0x2

    invoke-direct {v3, v5, v6, v4}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    invoke-virtual {v0, v1, v3}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 865
    nop

    .line 866
    new-instance v1, Lapp/flux/phone/Base$CardDialog$$ExternalSyntheticLambda2;

    invoke-direct {v1, p0, v0}, Lapp/flux/phone/Base$CardDialog$$ExternalSyntheticLambda2;-><init>(Lapp/flux/phone/Base$CardDialog;Landroid/widget/FrameLayout;)V

    .line 865
    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->setOnApplyWindowInsetsListener(Landroid/view/View$OnApplyWindowInsetsListener;)V

    .line 875
    invoke-virtual {p1}, Lapp/flux/phone/Base;->col()Landroid/widget/LinearLayout;

    move-result-object v1

    iput-object v1, p0, Lapp/flux/phone/Base$CardDialog;->body:Landroid/widget/LinearLayout;

    .line 876
    iget-object v1, p0, Lapp/flux/phone/Base$CardDialog;->body:Landroid/widget/LinearLayout;

    const/16 v3, 0x12

    invoke-virtual {p1, v1, v3, v3}, Lapp/flux/phone/Base;->pad(Landroid/view/View;II)V

    .line 877
    iget-object v1, p0, Lapp/flux/phone/Base$CardDialog;->surface:Landroid/widget/ScrollView;

    iget-object v4, p0, Lapp/flux/phone/Base$CardDialog;->body:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v4}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    .line 878
    iget-object v1, p0, Lapp/flux/phone/Base$CardDialog;->body:Landroid/widget/LinearLayout;

    new-instance v4, Landroid/view/View;

    invoke-direct {v4, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    const/16 v7, 0x24

    const/4 v8, 0x4

    invoke-virtual {p1, v1, v4, v7, v8}, Lapp/flux/phone/Base;->put(Landroid/widget/LinearLayout;Landroid/view/View;II)Landroid/view/View;

    move-result-object v1

    .line 879
    iget v4, p1, Lapp/flux/phone/Base;->DIM:I

    const/16 v7, 0x8

    invoke-virtual {p1, v1, v4, v7}, Lapp/flux/phone/Base;->bg(Landroid/view/View;II)V

    .line 880
    iget-object v1, p0, Lapp/flux/phone/Base$CardDialog;->body:Landroid/widget/LinearLayout;

    const/16 v4, 0xf

    invoke-virtual {p1, v1, v4}, Lapp/flux/phone/Base;->gap(Landroid/widget/LinearLayout;I)V

    .line 881
    iget-object v1, p0, Lapp/flux/phone/Base$CardDialog;->body:Landroid/widget/LinearLayout;

    invoke-virtual {p1}, Lapp/flux/phone/Base;->row()Landroid/widget/LinearLayout;

    move-result-object v4

    const/16 v7, 0x3a

    invoke-virtual {p1, v1, v4, v5, v7}, Lapp/flux/phone/Base;->put(Landroid/widget/LinearLayout;Landroid/view/View;II)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/LinearLayout;

    .line 882
    const/16 v4, 0x17

    iget v7, p1, Lapp/flux/phone/Base;->onAccent:I

    invoke-virtual {p1, p2, v4, v7}, Lapp/flux/phone/Base;->icon(III)Landroid/widget/TextView;

    move-result-object p2

    const/16 v4, 0x2e

    invoke-virtual {p1, v1, p2, v4, v4}, Lapp/flux/phone/Base;->put(Landroid/widget/LinearLayout;Landroid/view/View;II)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/TextView;

    .line 883
    iget v4, p1, Lapp/flux/phone/Base;->accent:I

    invoke-virtual {p1, p2, v4, v3}, Lapp/flux/phone/Base;->bg(Landroid/view/View;II)V

    .line 884
    const/16 p2, 0xc

    invoke-virtual {p1, v1, p2}, Lapp/flux/phone/Base;->gap(Landroid/widget/LinearLayout;I)V

    .line 885
    invoke-virtual {p1}, Lapp/flux/phone/Base;->col()Landroid/widget/LinearLayout;

    move-result-object p2

    invoke-virtual {p1, v1, p2, v2, v6}, Lapp/flux/phone/Base;->put(Landroid/widget/LinearLayout;Landroid/view/View;II)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/LinearLayout;

    .line 886
    const/16 v2, 0x15

    iget v3, p1, Lapp/flux/phone/Base;->FG:I

    invoke-virtual {p1, p3, v2, v3}, Lapp/flux/phone/Base;->left(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object p3

    const/16 v2, 0x1d

    invoke-virtual {p1, p2, p3, v5, v2}, Lapp/flux/phone/Base;->put(Landroid/widget/LinearLayout;Landroid/view/View;II)Landroid/view/View;

    .line 887
    invoke-virtual {p4}, Ljava/lang/String;->isEmpty()Z

    move-result p3

    const/16 v2, 0xe

    if-nez p3, :cond_0

    iget p3, p1, Lapp/flux/phone/Base;->DIM:I

    invoke-virtual {p1, p4, v2, p3}, Lapp/flux/phone/Base;->left(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object p3

    const/16 p4, 0x16

    invoke-virtual {p1, p2, p3, v5, p4}, Lapp/flux/phone/Base;->put(Landroid/widget/LinearLayout;Landroid/view/View;II)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/TextView;

    iget-object p3, p1, Lapp/flux/phone/Base;->regular:Landroid/graphics/Typeface;

    invoke-virtual {p2, p3}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 888
    :cond_0
    iget p2, p1, Lapp/flux/phone/Base;->DIM:I

    new-instance p3, Lapp/flux/phone/Base$$ExternalSyntheticLambda10;

    invoke-direct {p3, p0}, Lapp/flux/phone/Base$$ExternalSyntheticLambda10;-><init>(Lapp/flux/phone/Base$CardDialog;)V

    const p4, 0xe5cd

    const-string v3, "Close"

    invoke-virtual {p1, p4, v3, p2, p3}, Lapp/flux/phone/Base;->btn(ILjava/lang/String;ILjava/lang/Runnable;)Landroid/widget/TextView;

    move-result-object p2

    const/16 p3, 0x30

    invoke-virtual {p1, v1, p2, p3, p3}, Lapp/flux/phone/Base;->put(Landroid/widget/LinearLayout;Landroid/view/View;II)Landroid/view/View;

    .line 889
    iget-object p2, p0, Lapp/flux/phone/Base$CardDialog;->body:Landroid/widget/LinearLayout;

    invoke-virtual {p1, p2, v2}, Lapp/flux/phone/Base;->gap(Landroid/widget/LinearLayout;I)V

    .line 890
    invoke-virtual {p0, v0}, Lapp/flux/phone/Base$CardDialog;->setContentView(Landroid/view/View;)V

    .line 891
    invoke-virtual {p0}, Lapp/flux/phone/Base$CardDialog;->getWindow()Landroid/view/Window;

    move-result-object p2

    invoke-virtual {p1, p2}, Lapp/flux/phone/Base;->sheetWindow(Landroid/view/Window;)V

    .line 892
    invoke-virtual {p0}, Lapp/flux/phone/Base$CardDialog;->getWindow()Landroid/view/Window;

    move-result-object p1

    const/16 p2, 0x2000

    invoke-virtual {p1, p2}, Landroid/view/Window;->addFlags(I)V

    .line 893
    invoke-virtual {p0}, Lapp/flux/phone/Base$CardDialog;->getWindow()Landroid/view/Window;

    move-result-object p1

    const/16 p2, 0x10

    invoke-virtual {p1, p2}, Landroid/view/Window;->setSoftInputMode(I)V

    .line 894
    return-void
.end method


# virtual methods
.method public cancel()V
    .locals 3

    .line 905
    iget-boolean v0, p0, Lapp/flux/phone/Base$CardDialog;->closing:Z

    if-eqz v0, :cond_0

    return-void

    .line 906
    :cond_0
    const/4 v0, 0x1

    iput-boolean v0, p0, Lapp/flux/phone/Base$CardDialog;->closing:Z

    .line 907
    invoke-virtual {p0}, Lapp/flux/phone/Base$CardDialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getInsetsController()Landroid/view/WindowInsetsController;

    move-result-object v0

    invoke-static {}, Landroid/view/WindowInsets$Type;->ime()I

    move-result v1

    invoke-interface {v0, v1}, Landroid/view/WindowInsetsController;->hide(I)V

    .line 908
    iget-object v0, p0, Lapp/flux/phone/Base$CardDialog;->surface:Landroid/widget/ScrollView;

    .line 909
    invoke-virtual {v0}, Landroid/widget/ScrollView;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    .line 910
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    .line 911
    iget-object v1, p0, Lapp/flux/phone/Base$CardDialog;->this$0:Lapp/flux/phone/Base;

    const/high16 v2, 0x42480000    # 50.0f

    invoke-virtual {v1, v2}, Lapp/flux/phone/Base;->d(F)I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->translationY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    .line 912
    iget-object v1, p0, Lapp/flux/phone/Base$CardDialog;->this$0:Lapp/flux/phone/Base;

    const/16 v2, 0xaa

    invoke-virtual {v1, v2}, Lapp/flux/phone/Base;->ms(I)I

    move-result v1

    int-to-long v1, v1

    invoke-virtual {v0, v1, v2}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    .line 913
    sget-object v1, Lapp/flux/phone/Base;->ease:Landroid/view/animation/Interpolator;

    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    .line 914
    new-instance v1, Lapp/flux/phone/Base$CardDialog$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0}, Lapp/flux/phone/Base$CardDialog$$ExternalSyntheticLambda0;-><init>(Lapp/flux/phone/Base$CardDialog;)V

    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->withEndAction(Ljava/lang/Runnable;)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    .line 915
    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->start()V

    .line 916
    return-void
.end method

.method synthetic lambda$0$app-flux-phone-Base$CardDialog(Landroid/view/View;)V
    .locals 0

    .line 857
    invoke-virtual {p0}, Lapp/flux/phone/Base$CardDialog;->cancel()V

    return-void
.end method

.method synthetic lambda$1$app-flux-phone-Base$CardDialog(Landroid/widget/FrameLayout;Landroid/view/View;Landroid/view/WindowInsets;)Landroid/view/WindowInsets;
    .locals 5

    .line 868
    nop

    .line 869
    invoke-static {}, Landroid/view/WindowInsets$Type;->systemBars()I

    move-result p2

    .line 870
    invoke-static {}, Landroid/view/WindowInsets$Type;->displayCutout()I

    move-result v0

    .line 869
    or-int/2addr p2, v0

    .line 871
    invoke-static {}, Landroid/view/WindowInsets$Type;->ime()I

    move-result v0

    .line 869
    or-int/2addr p2, v0

    .line 868
    invoke-virtual {p3, p2}, Landroid/view/WindowInsets;->getInsets(I)Landroid/graphics/Insets;

    move-result-object p2

    .line 867
    nop

    .line 872
    iget p3, p2, Landroid/graphics/Insets;->left:I

    iget-object v0, p0, Lapp/flux/phone/Base$CardDialog;->this$0:Lapp/flux/phone/Base;

    const/high16 v1, 0x41400000    # 12.0f

    invoke-virtual {v0, v1}, Lapp/flux/phone/Base;->d(F)I

    move-result v0

    add-int/2addr p3, v0

    iget v0, p2, Landroid/graphics/Insets;->top:I

    iget-object v2, p0, Lapp/flux/phone/Base$CardDialog;->this$0:Lapp/flux/phone/Base;

    const/high16 v3, 0x41200000    # 10.0f

    invoke-virtual {v2, v3}, Lapp/flux/phone/Base;->d(F)I

    move-result v2

    add-int/2addr v0, v2

    iget v2, p2, Landroid/graphics/Insets;->right:I

    iget-object v4, p0, Lapp/flux/phone/Base$CardDialog;->this$0:Lapp/flux/phone/Base;

    invoke-virtual {v4, v1}, Lapp/flux/phone/Base;->d(F)I

    move-result v1

    add-int/2addr v2, v1

    iget p2, p2, Landroid/graphics/Insets;->bottom:I

    iget-object v1, p0, Lapp/flux/phone/Base$CardDialog;->this$0:Lapp/flux/phone/Base;

    invoke-virtual {v1, v3}, Lapp/flux/phone/Base;->d(F)I

    move-result v1

    add-int/2addr p2, v1

    invoke-virtual {p1, p3, v0, v2, p2}, Landroid/widget/FrameLayout;->setPadding(IIII)V

    .line 873
    sget-object p1, Landroid/view/WindowInsets;->CONSUMED:Landroid/view/WindowInsets;

    return-object p1
.end method

.method public show()V
    .locals 3

    .line 897
    invoke-super {p0}, Landroid/app/Dialog;->show()V

    .line 898
    invoke-virtual {p0}, Lapp/flux/phone/Base$CardDialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    const/4 v1, -0x1

    invoke-virtual {v0, v1, v1}, Landroid/view/Window;->setLayout(II)V

    .line 899
    iget-object v0, p0, Lapp/flux/phone/Base$CardDialog;->surface:Landroid/widget/ScrollView;

    iget-object v1, p0, Lapp/flux/phone/Base$CardDialog;->this$0:Lapp/flux/phone/Base;

    const/high16 v2, 0x42500000    # 52.0f

    invoke-virtual {v1, v2}, Lapp/flux/phone/Base;->d(F)I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {v0, v1}, Landroid/widget/ScrollView;->setTranslationY(F)V

    .line 900
    iget-object v0, p0, Lapp/flux/phone/Base$CardDialog;->surface:Landroid/widget/ScrollView;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/ScrollView;->setAlpha(F)V

    .line 901
    iget-object v0, p0, Lapp/flux/phone/Base$CardDialog;->surface:Landroid/widget/ScrollView;

    invoke-virtual {v0}, Landroid/widget/ScrollView;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-virtual {v0, v2}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->translationY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    iget-object v1, p0, Lapp/flux/phone/Base$CardDialog;->this$0:Lapp/flux/phone/Base;

    const/16 v2, 0x136

    invoke-virtual {v1, v2}, Lapp/flux/phone/Base;->ms(I)I

    move-result v1

    int-to-long v1, v1

    invoke-virtual {v0, v1, v2}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    sget-object v1, Lapp/flux/phone/Base;->ease:Landroid/view/animation/Interpolator;

    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->start()V

    .line 902
    return-void
.end method
