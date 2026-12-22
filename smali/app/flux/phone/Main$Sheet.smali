.class Lapp/flux/phone/Main$Sheet;
.super Landroid/app/Dialog;
.source "Main.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lapp/flux/phone/Main;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "Sheet"
.end annotation


# instance fields
.field body:Landroid/widget/LinearLayout;

.field demoUpdate:Ljava/lang/Runnable;

.field full:Z

.field groupStart:I

.field final synthetic this$0:Lapp/flux/phone/Main;


# direct methods
.method constructor <init>(Lapp/flux/phone/Main;Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    .line 2634
    const/4 v0, 0x0

    invoke-direct {p0, p1, p2, p3, v0}, Lapp/flux/phone/Main$Sheet;-><init>(Lapp/flux/phone/Main;Ljava/lang/String;Ljava/lang/String;Z)V

    .line 2635
    return-void
.end method

.method constructor <init>(Lapp/flux/phone/Main;Ljava/lang/String;Ljava/lang/String;Z)V
    .locals 8

    .line 2637
    iput-object p1, p0, Lapp/flux/phone/Main$Sheet;->this$0:Lapp/flux/phone/Main;

    .line 2638
    const v0, 0x7f040001

    invoke-direct {p0, p1, v0}, Landroid/app/Dialog;-><init>(Landroid/content/Context;I)V

    .line 2631
    const/4 v0, -0x1

    iput v0, p0, Lapp/flux/phone/Main$Sheet;->groupStart:I

    .line 2639
    iput-boolean p4, p0, Lapp/flux/phone/Main$Sheet;->full:Z

    .line 2640
    iget-boolean p4, p0, Lapp/flux/phone/Main$Sheet;->full:Z

    const/16 v1, 0x26

    const/16 v2, 0x10

    const/4 v3, 0x0

    if-eqz p4, :cond_0

    .line 2641
    invoke-virtual {p1}, Lapp/flux/phone/Main;->col()Landroid/widget/LinearLayout;

    move-result-object p3

    .line 2642
    iget p4, p1, Lapp/flux/phone/Main;->BG:I

    invoke-virtual {p3, p4}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    .line 2643
    invoke-virtual {p1}, Lapp/flux/phone/Main;->row()Landroid/widget/LinearLayout;

    move-result-object p4

    const/16 v4, 0x40

    invoke-virtual {p1, p3, p4, v0, v4}, Lapp/flux/phone/Main;->put(Landroid/widget/LinearLayout;Landroid/view/View;II)Landroid/view/View;

    move-result-object p4

    check-cast p4, Landroid/widget/LinearLayout;

    .line 2644
    const/16 v4, 0xc

    invoke-virtual {p1, p4, v4, v3}, Lapp/flux/phone/Main;->pad(Landroid/view/View;II)V

    .line 2645
    iget v4, p1, Lapp/flux/phone/Main;->FG:I

    new-instance v5, Lapp/flux/phone/Main$$ExternalSyntheticLambda13;

    invoke-direct {v5, p0}, Lapp/flux/phone/Main$$ExternalSyntheticLambda13;-><init>(Lapp/flux/phone/Main$Sheet;)V

    const v6, 0xe5c4

    const-string v7, "Back"

    invoke-virtual {p1, v6, v7, v4, v5}, Lapp/flux/phone/Main;->btn(ILjava/lang/String;ILjava/lang/Runnable;)Landroid/widget/TextView;

    move-result-object v4

    const/16 v5, 0x30

    invoke-virtual {p1, p4, v4, v5, v5}, Lapp/flux/phone/Main;->put(Landroid/widget/LinearLayout;Landroid/view/View;II)Landroid/view/View;

    .line 2646
    const/16 v4, 0x8

    invoke-virtual {p1, p4, v4}, Lapp/flux/phone/Main;->gap(Landroid/widget/LinearLayout;I)V

    .line 2647
    const/16 v5, 0x18

    iget v6, p1, Lapp/flux/phone/Main;->FG:I

    invoke-virtual {p1, p2, v5, v6}, Lapp/flux/phone/Main;->left(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object p2

    invoke-virtual {p1, p4, p2, v3, v0}, Lapp/flux/phone/Main;->put(Landroid/widget/LinearLayout;Landroid/view/View;II)Landroid/view/View;

    .line 2648
    invoke-virtual {p1}, Lapp/flux/phone/Main;->logo()Landroid/widget/ImageView;

    move-result-object p2

    invoke-virtual {p1, p4, p2, v1, v1}, Lapp/flux/phone/Main;->put(Landroid/widget/LinearLayout;Landroid/view/View;II)Landroid/view/View;

    .line 2649
    new-instance p2, Landroid/widget/ScrollView;

    invoke-direct {p2, p1}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    invoke-virtual {p1, p3, p2, v0, v3}, Lapp/flux/phone/Main;->put(Landroid/widget/LinearLayout;Landroid/view/View;II)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/ScrollView;

    .line 2650
    invoke-virtual {p1}, Lapp/flux/phone/Main;->col()Landroid/widget/LinearLayout;

    move-result-object p4

    iput-object p4, p0, Lapp/flux/phone/Main$Sheet;->body:Landroid/widget/LinearLayout;

    .line 2651
    iget-object p4, p0, Lapp/flux/phone/Main$Sheet;->body:Landroid/widget/LinearLayout;

    invoke-virtual {p1, p4, v2, v4}, Lapp/flux/phone/Main;->pad(Landroid/view/View;II)V

    .line 2652
    iget-object p1, p0, Lapp/flux/phone/Main$Sheet;->body:Landroid/widget/LinearLayout;

    invoke-virtual {p2, p1}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    .line 2653
    invoke-virtual {p0, p3}, Lapp/flux/phone/Main$Sheet;->setContentView(Landroid/view/View;)V

    .line 2654
    invoke-virtual {p0}, Lapp/flux/phone/Main$Sheet;->getWindow()Landroid/view/Window;

    move-result-object p1

    .line 2655
    invoke-virtual {p1, v3}, Landroid/view/Window;->setDecorFitsSystemWindows(Z)V

    .line 2656
    invoke-virtual {p1, v3}, Landroid/view/Window;->setNavigationBarColor(I)V

    .line 2657
    invoke-virtual {p1, v3}, Landroid/view/Window;->setStatusBarColor(I)V

    .line 2658
    invoke-virtual {p1, v3}, Landroid/view/Window;->setNavigationBarContrastEnforced(Z)V

    .line 2659
    nop

    .line 2660
    new-instance p1, Lapp/flux/phone/Main$Sheet$$ExternalSyntheticLambda1;

    invoke-direct {p1, p3}, Lapp/flux/phone/Main$Sheet$$ExternalSyntheticLambda1;-><init>(Landroid/widget/LinearLayout;)V

    .line 2659
    invoke-virtual {p3, p1}, Landroid/widget/LinearLayout;->setOnApplyWindowInsetsListener(Landroid/view/View$OnApplyWindowInsetsListener;)V

    .line 2667
    return-void

    .line 2669
    :cond_0
    invoke-virtual {p1}, Lapp/flux/phone/Main;->col()Landroid/widget/LinearLayout;

    move-result-object p4

    iput-object p4, p0, Lapp/flux/phone/Main$Sheet;->body:Landroid/widget/LinearLayout;

    .line 2670
    iget-object p4, p0, Lapp/flux/phone/Main$Sheet;->body:Landroid/widget/LinearLayout;

    invoke-virtual {p1, p4}, Lapp/flux/phone/Main;->sheetSurface(Landroid/view/View;)V

    .line 2671
    iget-object p4, p0, Lapp/flux/phone/Main$Sheet;->body:Landroid/widget/LinearLayout;

    const/16 v4, 0xe

    invoke-virtual {p1, p4, v2, v4}, Lapp/flux/phone/Main;->pad(Landroid/view/View;II)V

    .line 2672
    iget-object p4, p0, Lapp/flux/phone/Main$Sheet;->body:Landroid/widget/LinearLayout;

    new-instance v4, Landroid/view/View;

    invoke-direct {v4, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    const/4 v5, 0x4

    invoke-virtual {p1, p4, v4, v1, v5}, Lapp/flux/phone/Main;->put(Landroid/widget/LinearLayout;Landroid/view/View;II)Landroid/view/View;

    move-result-object p4

    .line 2673
    iget v1, p1, Lapp/flux/phone/Main;->DIM:I

    const/4 v4, 0x6

    invoke-virtual {p1, p4, v1, v4}, Lapp/flux/phone/Main;->bg(Landroid/view/View;II)V

    .line 2674
    iget-object p4, p0, Lapp/flux/phone/Main$Sheet;->body:Landroid/widget/LinearLayout;

    const/16 v1, 0xd

    invoke-virtual {p1, p4, v1}, Lapp/flux/phone/Main;->gap(Landroid/widget/LinearLayout;I)V

    .line 2675
    iget-object p4, p0, Lapp/flux/phone/Main$Sheet;->body:Landroid/widget/LinearLayout;

    const/16 v1, 0x17

    iget v4, p1, Lapp/flux/phone/Main;->FG:I

    invoke-virtual {p1, p2, v1, v4}, Lapp/flux/phone/Main;->txt(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object p2

    const/16 v1, 0x21

    invoke-virtual {p1, p4, p2, v0, v1}, Lapp/flux/phone/Main;->put(Landroid/widget/LinearLayout;Landroid/view/View;II)Landroid/view/View;

    .line 2676
    invoke-virtual {p3}, Ljava/lang/String;->isEmpty()Z

    move-result p2

    const/16 p4, 0x1a

    if-nez p2, :cond_1

    iget-object p2, p0, Lapp/flux/phone/Main$Sheet;->body:Landroid/widget/LinearLayout;

    const/16 v1, 0xf

    iget v4, p1, Lapp/flux/phone/Main;->DIM:I

    invoke-virtual {p1, p3, v1, v4}, Lapp/flux/phone/Main;->txt(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object p3

    invoke-virtual {p1, p2, p3, v0, p4}, Lapp/flux/phone/Main;->put(Landroid/widget/LinearLayout;Landroid/view/View;II)Landroid/view/View;

    .line 2677
    :cond_1
    iget-object p2, p0, Lapp/flux/phone/Main$Sheet;->body:Landroid/widget/LinearLayout;

    invoke-virtual {p1, p2, v2}, Lapp/flux/phone/Main;->gap(Landroid/widget/LinearLayout;I)V

    .line 2678
    new-instance p2, Landroid/widget/FrameLayout;

    invoke-direct {p2, p1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 2679
    const/high16 p3, 0x57000000

    invoke-virtual {p2, p3}, Landroid/widget/FrameLayout;->setBackgroundColor(I)V

    .line 2680
    new-instance p3, Lapp/flux/phone/Main$Sheet$$ExternalSyntheticLambda2;

    invoke-direct {p3, p0}, Lapp/flux/phone/Main$Sheet$$ExternalSyntheticLambda2;-><init>(Lapp/flux/phone/Main$Sheet;)V

    invoke-virtual {p2, p3}, Landroid/widget/FrameLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 2681
    new-instance p3, Landroid/widget/ScrollView;

    invoke-direct {p3, p1}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    .line 2682
    const/4 v1, 0x1

    invoke-virtual {p3, v1}, Landroid/widget/ScrollView;->setClickable(Z)V

    .line 2683
    invoke-virtual {p3, v3}, Landroid/widget/ScrollView;->setVerticalScrollBarEnabled(Z)V

    .line 2684
    invoke-virtual {p1, p3}, Lapp/flux/phone/Main;->sheetSurface(Landroid/view/View;)V

    .line 2685
    invoke-virtual {p3, v1}, Landroid/widget/ScrollView;->setClipToOutline(Z)V

    .line 2686
    iget-object v1, p0, Lapp/flux/phone/Main$Sheet;->body:Landroid/widget/LinearLayout;

    invoke-virtual {p3, v1}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    .line 2687
    new-instance v1, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v2, -0x2

    const/16 v4, 0x50

    invoke-direct {v1, v0, v2, v4}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    invoke-virtual {p2, p3, v1}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 2688
    nop

    .line 2689
    new-instance v0, Lapp/flux/phone/Main$Sheet$$ExternalSyntheticLambda3;

    invoke-direct {v0, p2, p3}, Lapp/flux/phone/Main$Sheet$$ExternalSyntheticLambda3;-><init>(Landroid/widget/FrameLayout;Landroid/widget/ScrollView;)V

    .line 2688
    invoke-virtual {p2, v0}, Landroid/widget/FrameLayout;->setOnApplyWindowInsetsListener(Landroid/view/View$OnApplyWindowInsetsListener;)V

    .line 2699
    invoke-virtual {p0, p2}, Lapp/flux/phone/Main$Sheet;->setContentView(Landroid/view/View;)V

    .line 2700
    invoke-virtual {p0}, Lapp/flux/phone/Main$Sheet;->getWindow()Landroid/view/Window;

    move-result-object p2

    invoke-virtual {p1, p2}, Lapp/flux/phone/Main;->sheetWindow(Landroid/view/Window;)V

    .line 2701
    invoke-virtual {p1, p3, p4, v3}, Lapp/flux/phone/Main;->enter(Landroid/view/View;II)V

    .line 2702
    return-void
.end method

.method static synthetic lambda$1(Landroid/widget/LinearLayout;Landroid/view/View;Landroid/view/WindowInsets;)Landroid/view/WindowInsets;
    .locals 2

    .line 2662
    nop

    .line 2663
    invoke-static {}, Landroid/view/WindowInsets$Type;->systemBars()I

    move-result p1

    invoke-static {}, Landroid/view/WindowInsets$Type;->displayCutout()I

    move-result v0

    or-int/2addr p1, v0

    .line 2662
    invoke-virtual {p2, p1}, Landroid/view/WindowInsets;->getInsets(I)Landroid/graphics/Insets;

    move-result-object p1

    .line 2661
    nop

    .line 2664
    iget p2, p1, Landroid/graphics/Insets;->left:I

    iget v0, p1, Landroid/graphics/Insets;->top:I

    iget v1, p1, Landroid/graphics/Insets;->right:I

    iget p1, p1, Landroid/graphics/Insets;->bottom:I

    invoke-virtual {p0, p2, v0, v1, p1}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 2665
    sget-object p0, Landroid/view/WindowInsets;->CONSUMED:Landroid/view/WindowInsets;

    return-object p0
.end method

.method static synthetic lambda$3(Landroid/widget/FrameLayout;Landroid/widget/ScrollView;Landroid/view/View;Landroid/view/WindowInsets;)Landroid/view/WindowInsets;
    .locals 1

    .line 2691
    nop

    .line 2692
    invoke-static {}, Landroid/view/WindowInsets$Type;->systemBars()I

    move-result p2

    .line 2693
    invoke-static {}, Landroid/view/WindowInsets$Type;->ime()I

    move-result v0

    .line 2692
    or-int/2addr p2, v0

    .line 2694
    invoke-static {}, Landroid/view/WindowInsets$Type;->displayCutout()I

    move-result v0

    .line 2692
    or-int/2addr p2, v0

    .line 2691
    invoke-virtual {p3, p2}, Landroid/view/WindowInsets;->getInsets(I)Landroid/graphics/Insets;

    move-result-object p2

    .line 2690
    nop

    .line 2695
    iget p3, p2, Landroid/graphics/Insets;->top:I

    const/4 v0, 0x0

    invoke-virtual {p0, v0, p3, v0, v0}, Landroid/widget/FrameLayout;->setPadding(IIII)V

    .line 2696
    iget p0, p2, Landroid/graphics/Insets;->left:I

    iget p3, p2, Landroid/graphics/Insets;->right:I

    iget p2, p2, Landroid/graphics/Insets;->bottom:I

    invoke-virtual {p1, p0, v0, p3, p2}, Landroid/widget/ScrollView;->setPadding(IIII)V

    .line 2697
    sget-object p0, Landroid/view/WindowInsets;->CONSUMED:Landroid/view/WindowInsets;

    return-object p0
.end method


# virtual methods
.method public dismiss()V
    .locals 1

    .line 2623
    iget-object v0, p0, Lapp/flux/phone/Main$Sheet;->this$0:Lapp/flux/phone/Main;

    iget-object v0, v0, Lapp/flux/phone/Main;->visibleSheets:Ljava/util/Set;

    invoke-interface {v0, p0}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    .line 2624
    invoke-super {p0}, Landroid/app/Dialog;->dismiss()V

    .line 2625
    return-void
.end method

.method endGroup()V
    .locals 8

    .line 2712
    iget v0, p0, Lapp/flux/phone/Main$Sheet;->groupStart:I

    if-gez v0, :cond_0

    return-void

    .line 2713
    :cond_0
    iget v0, p0, Lapp/flux/phone/Main$Sheet;->groupStart:I

    :goto_0
    iget-object v1, p0, Lapp/flux/phone/Main$Sheet;->body:Landroid/widget/LinearLayout;

    invoke-virtual {v1}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v1

    if-lt v0, v1, :cond_1

    .line 2720
    const/4 v0, -0x1

    iput v0, p0, Lapp/flux/phone/Main$Sheet;->groupStart:I

    .line 2721
    return-void

    .line 2714
    :cond_1
    iget-object v1, p0, Lapp/flux/phone/Main$Sheet;->body:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    .line 2715
    iget-object v2, p0, Lapp/flux/phone/Main$Sheet;->this$0:Lapp/flux/phone/Main;

    iget v3, p0, Lapp/flux/phone/Main$Sheet;->groupStart:I

    const/16 v4, 0x19

    const/4 v5, 0x5

    if-ne v0, v3, :cond_2

    move v3, v4

    goto :goto_1

    :cond_2
    move v3, v5

    :goto_1
    int-to-float v3, v3

    invoke-virtual {v2, v3}, Lapp/flux/phone/Main;->d(F)I

    move-result v2

    int-to-float v2, v2

    iget-object v3, p0, Lapp/flux/phone/Main$Sheet;->this$0:Lapp/flux/phone/Main;

    add-int/lit8 v0, v0, 0x2

    iget-object v6, p0, Lapp/flux/phone/Main$Sheet;->body:Landroid/widget/LinearLayout;

    invoke-virtual {v6}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v6

    if-lt v0, v6, :cond_3

    goto :goto_2

    :cond_3
    move v4, v5

    :goto_2
    int-to-float v4, v4

    invoke-virtual {v3, v4}, Lapp/flux/phone/Main;->d(F)I

    move-result v3

    int-to-float v3, v3

    .line 2716
    iget-object v4, p0, Lapp/flux/phone/Main$Sheet;->this$0:Lapp/flux/phone/Main;

    iget-object v6, p0, Lapp/flux/phone/Main$Sheet;->this$0:Lapp/flux/phone/Main;

    iget v6, v6, Lapp/flux/phone/Main;->CARD:I

    const/4 v7, 0x0

    invoke-virtual {v4, v6, v7}, Lapp/flux/phone/Main;->shape(IF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v4

    .line 2717
    const/16 v6, 0x8

    new-array v6, v6, [F

    const/4 v7, 0x0

    aput v2, v6, v7

    const/4 v7, 0x1

    aput v2, v6, v7

    const/4 v7, 0x2

    aput v2, v6, v7

    const/4 v7, 0x3

    aput v2, v6, v7

    const/4 v2, 0x4

    aput v3, v6, v2

    aput v3, v6, v5

    const/4 v2, 0x6

    aput v3, v6, v2

    const/4 v2, 0x7

    aput v3, v6, v2

    invoke-virtual {v4, v6}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadii([F)V

    .line 2718
    invoke-virtual {v1, v4}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 2713
    goto :goto_0
.end method

.method item(ILjava/lang/String;Ljava/lang/Runnable;)V
    .locals 7

    .line 2724
    iget-object v0, p0, Lapp/flux/phone/Main$Sheet;->this$0:Lapp/flux/phone/Main;

    iget-object v1, p0, Lapp/flux/phone/Main$Sheet;->body:Landroid/widget/LinearLayout;

    iget-object v2, p0, Lapp/flux/phone/Main$Sheet;->this$0:Lapp/flux/phone/Main;

    invoke-virtual {v2}, Lapp/flux/phone/Main;->row()Landroid/widget/LinearLayout;

    move-result-object v2

    const/16 v3, 0x36

    const/4 v4, -0x1

    invoke-virtual {v0, v1, v2, v4, v3}, Lapp/flux/phone/Main;->put(Landroid/widget/LinearLayout;Landroid/view/View;II)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    .line 2725
    iget-object v1, p0, Lapp/flux/phone/Main$Sheet;->this$0:Lapp/flux/phone/Main;

    iget-object v2, p0, Lapp/flux/phone/Main$Sheet;->this$0:Lapp/flux/phone/Main;

    iget v2, v2, Lapp/flux/phone/Main;->SOFT:I

    const/16 v3, 0x11

    invoke-virtual {v1, v0, v2, v3}, Lapp/flux/phone/Main;->bg(Landroid/view/View;II)V

    .line 2726
    iget-object v1, p0, Lapp/flux/phone/Main$Sheet;->this$0:Lapp/flux/phone/Main;

    const/16 v2, 0xc

    const/4 v3, 0x0

    invoke-virtual {v1, v0, v2, v3}, Lapp/flux/phone/Main;->pad(Landroid/view/View;II)V

    .line 2727
    iget-object v1, p0, Lapp/flux/phone/Main$Sheet;->this$0:Lapp/flux/phone/Main;

    iget-object v2, p0, Lapp/flux/phone/Main$Sheet;->this$0:Lapp/flux/phone/Main;

    iget-object v5, p0, Lapp/flux/phone/Main$Sheet;->this$0:Lapp/flux/phone/Main;

    iget v5, v5, Lapp/flux/phone/Main;->accent:I

    const/16 v6, 0x16

    invoke-virtual {v2, p1, v6, v5}, Lapp/flux/phone/Main;->icon(III)Landroid/widget/TextView;

    move-result-object p1

    const/16 v2, 0x24

    invoke-virtual {v1, v0, p1, v2, v4}, Lapp/flux/phone/Main;->put(Landroid/widget/LinearLayout;Landroid/view/View;II)Landroid/view/View;

    .line 2728
    iget-object p1, p0, Lapp/flux/phone/Main$Sheet;->this$0:Lapp/flux/phone/Main;

    const/16 v1, 0xa

    invoke-virtual {p1, v0, v1}, Lapp/flux/phone/Main;->gap(Landroid/widget/LinearLayout;I)V

    .line 2729
    iget-object p1, p0, Lapp/flux/phone/Main$Sheet;->this$0:Lapp/flux/phone/Main;

    iget-object v1, p0, Lapp/flux/phone/Main$Sheet;->this$0:Lapp/flux/phone/Main;

    iget-object v2, p0, Lapp/flux/phone/Main$Sheet;->this$0:Lapp/flux/phone/Main;

    iget v2, v2, Lapp/flux/phone/Main;->FG:I

    const/16 v5, 0x10

    invoke-virtual {v1, p2, v5, v2}, Lapp/flux/phone/Main;->left(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object p2

    invoke-virtual {p1, v0, p2, v3, v4}, Lapp/flux/phone/Main;->put(Landroid/widget/LinearLayout;Landroid/view/View;II)Landroid/view/View;

    .line 2730
    iget-object p1, p0, Lapp/flux/phone/Main$Sheet;->this$0:Lapp/flux/phone/Main;

    iget-object p2, p0, Lapp/flux/phone/Main$Sheet;->this$0:Lapp/flux/phone/Main;

    iget-object v1, p0, Lapp/flux/phone/Main$Sheet;->this$0:Lapp/flux/phone/Main;

    iget v1, v1, Lapp/flux/phone/Main;->DIM:I

    const v2, 0xe5cc

    const/16 v3, 0x15

    invoke-virtual {p2, v2, v3, v1}, Lapp/flux/phone/Main;->icon(III)Landroid/widget/TextView;

    move-result-object p2

    const/16 v1, 0x1c

    invoke-virtual {p1, v0, p2, v1, v4}, Lapp/flux/phone/Main;->put(Landroid/widget/LinearLayout;Landroid/view/View;II)Landroid/view/View;

    .line 2731
    iget-object p1, p0, Lapp/flux/phone/Main$Sheet;->this$0:Lapp/flux/phone/Main;

    .line 2732
    nop

    .line 2733
    new-instance p2, Lapp/flux/phone/Main$Sheet$$ExternalSyntheticLambda4;

    invoke-direct {p2, p0, p3}, Lapp/flux/phone/Main$Sheet$$ExternalSyntheticLambda4;-><init>(Lapp/flux/phone/Main$Sheet;Ljava/lang/Runnable;)V

    .line 2731
    invoke-virtual {p1, v0, p2}, Lapp/flux/phone/Main;->click(Landroid/view/View;Ljava/lang/Runnable;)V

    .line 2737
    iget-object p1, p0, Lapp/flux/phone/Main$Sheet;->this$0:Lapp/flux/phone/Main;

    iget-object p2, p0, Lapp/flux/phone/Main$Sheet;->body:Landroid/widget/LinearLayout;

    const/4 p3, 0x4

    invoke-virtual {p1, p2, p3}, Lapp/flux/phone/Main;->gap(Landroid/widget/LinearLayout;I)V

    .line 2738
    return-void
.end method

.method synthetic lambda$2$app-flux-phone-Main$Sheet(Landroid/view/View;)V
    .locals 0

    .line 2680
    invoke-virtual {p0}, Lapp/flux/phone/Main$Sheet;->dismiss()V

    return-void
.end method

.method synthetic lambda$4$app-flux-phone-Main$Sheet(Ljava/lang/Runnable;)V
    .locals 1

    .line 2734
    iget-boolean v0, p0, Lapp/flux/phone/Main$Sheet;->full:Z

    if-nez v0, :cond_0

    invoke-virtual {p0}, Lapp/flux/phone/Main$Sheet;->dismiss()V

    .line 2735
    :cond_0
    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    .line 2736
    return-void
.end method

.method synthetic lambda$5$app-flux-phone-Main$Sheet(Landroid/widget/LinearLayout;Ljava/lang/String;Landroid/widget/FrameLayout;Landroid/view/View;)V
    .locals 4

    .line 2792
    invoke-virtual {p1}, Landroid/widget/LinearLayout;->isSelected()Z

    move-result v0

    .line 2793
    xor-int/lit8 v1, v0, 0x1

    invoke-virtual {p1, v1}, Landroid/widget/LinearLayout;->setSelected(Z)V

    .line 2794
    if-nez v0, :cond_0

    const-string v2, "On"

    goto :goto_0

    :cond_0
    const-string v2, "Off"

    :goto_0
    invoke-virtual {p1, v2}, Landroid/widget/LinearLayout;->setStateDescription(Ljava/lang/CharSequence;)V

    .line 2795
    iget-object v2, p0, Lapp/flux/phone/Main$Sheet;->this$0:Lapp/flux/phone/Main;

    iget-object v2, v2, Lapp/flux/phone/Main;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v2}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    invoke-interface {v2, p2, v1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 2796
    const-string v1, "connect."

    invoke-virtual {p2, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_1

    if-eqz v0, :cond_1

    iget-object v1, p0, Lapp/flux/phone/Main$Sheet;->this$0:Lapp/flux/phone/Main;

    invoke-static {v1}, Lapp/flux/phone/AppAlerts;->reset(Landroid/content/Context;)V

    .line 2797
    :cond_1
    const-string v1, "showRecordings"

    invoke-virtual {p2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    iget-object v1, p0, Lapp/flux/phone/Main$Sheet;->this$0:Lapp/flux/phone/Main;

    invoke-virtual {v1}, Lapp/flux/phone/Main;->updateNav()V

    .line 2798
    :cond_2
    iget-object v1, p0, Lapp/flux/phone/Main$Sheet;->this$0:Lapp/flux/phone/Main;

    iget-object v2, p0, Lapp/flux/phone/Main$Sheet;->this$0:Lapp/flux/phone/Main;

    if-nez v0, :cond_3

    iget v2, v2, Lapp/flux/phone/Main;->accent:I

    goto :goto_1

    :cond_3
    iget v2, v2, Lapp/flux/phone/Main;->BG:I

    :goto_1
    const/16 v3, 0x1e

    invoke-virtual {v1, p3, v2, v3}, Lapp/flux/phone/Main;->bg(Landroid/view/View;II)V

    .line 2799
    iget-object p3, p0, Lapp/flux/phone/Main$Sheet;->this$0:Lapp/flux/phone/Main;

    iget-object v1, p0, Lapp/flux/phone/Main$Sheet;->this$0:Lapp/flux/phone/Main;

    if-nez v0, :cond_4

    iget v1, v1, Lapp/flux/phone/Main;->BG:I

    goto :goto_2

    :cond_4
    iget v1, v1, Lapp/flux/phone/Main;->DIM:I

    :goto_2
    const/16 v2, 0x14

    invoke-virtual {p3, p4, v1, v2}, Lapp/flux/phone/Main;->bg(Landroid/view/View;II)V

    .line 2800
    nop

    .line 2801
    invoke-virtual {p4}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object p3

    .line 2802
    const/4 p4, 0x0

    if-nez v0, :cond_5

    iget-object v0, p0, Lapp/flux/phone/Main$Sheet;->this$0:Lapp/flux/phone/Main;

    const/high16 v1, 0x41a00000    # 20.0f

    invoke-virtual {v0, v1}, Lapp/flux/phone/Main;->d(F)I

    move-result v0

    goto :goto_3

    :cond_5
    move v0, p4

    :goto_3
    int-to-float v0, v0

    invoke-virtual {p3, v0}, Landroid/view/ViewPropertyAnimator;->translationX(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p3

    .line 2803
    sget-object v0, Lapp/flux/phone/Main;->ease:Landroid/view/animation/Interpolator;

    invoke-virtual {p3, v0}, Landroid/view/ViewPropertyAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)Landroid/view/ViewPropertyAnimator;

    move-result-object p3

    .line 2804
    iget-object v0, p0, Lapp/flux/phone/Main$Sheet;->this$0:Lapp/flux/phone/Main;

    const/16 v1, 0xbe

    invoke-virtual {v0, v1}, Lapp/flux/phone/Main;->ms(I)I

    move-result v0

    int-to-long v0, v0

    invoke-virtual {p3, v0, v1}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object p3

    .line 2805
    invoke-virtual {p3}, Landroid/view/ViewPropertyAnimator;->start()V

    .line 2806
    const-string p3, "twoRows"

    invoke-virtual {p2, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p3

    if-nez p3, :cond_6

    .line 2807
    const-string p3, "stats"

    invoke-virtual {p2, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p3

    if-nez p3, :cond_6

    .line 2808
    const-string p3, "index"

    invoke-virtual {p2, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p3

    if-nez p3, :cond_6

    .line 2809
    const-string p3, "firstOnly"

    invoke-virtual {p2, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p3

    if-nez p3, :cond_6

    .line 2810
    const-string p3, "favBox"

    invoke-virtual {p2, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p3

    if-nez p3, :cond_6

    .line 2811
    const-string p3, "expandRows"

    invoke-virtual {p2, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p3

    if-eqz p3, :cond_7

    .line 2812
    :cond_6
    iget-object p3, p0, Lapp/flux/phone/Main$Sheet;->this$0:Lapp/flux/phone/Main;

    const/4 v0, 0x0

    iput-object v0, p3, Lapp/flux/phone/Main;->expanded:Lapp/flux/phone/Main$P;

    .line 2813
    iget-object p3, p0, Lapp/flux/phone/Main$Sheet;->this$0:Lapp/flux/phone/Main;

    invoke-virtual {p3}, Lapp/flux/phone/Main;->refresh()V

    .line 2815
    :cond_7
    const-string p3, "collapse"

    invoke-virtual {p2, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p3

    if-eqz p3, :cond_8

    iget-object p3, p0, Lapp/flux/phone/Main$Sheet;->this$0:Lapp/flux/phone/Main;

    invoke-virtual {p3, p4}, Lapp/flux/phone/Main;->collapseHeader(Z)V

    .line 2816
    :cond_8
    const-string p3, "black"

    invoke-virtual {p2, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p3

    if-nez p3, :cond_9

    const-string p3, "floating"

    invoke-virtual {p2, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_a

    .line 2817
    :cond_9
    invoke-virtual {p1, p4}, Landroid/widget/LinearLayout;->setEnabled(Z)V

    .line 2818
    iget-object p1, p0, Lapp/flux/phone/Main$Sheet;->this$0:Lapp/flux/phone/Main;

    iget-object p1, p1, Lapp/flux/phone/Main;->root:Landroid/widget/LinearLayout;

    .line 2819
    new-instance p2, Lapp/flux/phone/Main$Sheet$$ExternalSyntheticLambda0;

    invoke-direct {p2, p0}, Lapp/flux/phone/Main$Sheet$$ExternalSyntheticLambda0;-><init>(Lapp/flux/phone/Main$Sheet;)V

    .line 2823
    nop

    .line 2818
    const-wide/16 p3, 0xcd

    invoke-virtual {p1, p2, p3, p4}, Landroid/widget/LinearLayout;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 2825
    :cond_a
    return-void
.end method

.method synthetic lambda$6$app-flux-phone-Main$Sheet()V
    .locals 1

    .line 2820
    invoke-virtual {p0}, Lapp/flux/phone/Main$Sheet;->dismiss()V

    .line 2821
    iget-object v0, p0, Lapp/flux/phone/Main$Sheet;->this$0:Lapp/flux/phone/Main;

    invoke-virtual {v0}, Lapp/flux/phone/Main;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lapp/flux/phone/Main$Sheet;->this$0:Lapp/flux/phone/Main;

    invoke-virtual {v0}, Lapp/flux/phone/Main;->isDestroyed()Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lapp/flux/phone/Main$Sheet;->this$0:Lapp/flux/phone/Main;

    invoke-virtual {v0}, Lapp/flux/phone/Main;->recreate()V

    .line 2822
    :cond_0
    return-void
.end method

.method section(Ljava/lang/String;)V
    .locals 5

    .line 2705
    invoke-virtual {p0}, Lapp/flux/phone/Main$Sheet;->endGroup()V

    .line 2706
    iget-object v0, p0, Lapp/flux/phone/Main$Sheet;->this$0:Lapp/flux/phone/Main;

    iget-object v1, p0, Lapp/flux/phone/Main$Sheet;->body:Landroid/widget/LinearLayout;

    iget-object v2, p0, Lapp/flux/phone/Main$Sheet;->this$0:Lapp/flux/phone/Main;

    iget-object v3, p0, Lapp/flux/phone/Main$Sheet;->this$0:Lapp/flux/phone/Main;

    iget v3, v3, Lapp/flux/phone/Main;->accent:I

    const/16 v4, 0xf

    invoke-virtual {v2, p1, v4, v3}, Lapp/flux/phone/Main;->left(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object p1

    const/4 v2, -0x1

    const/16 v3, 0x2c

    invoke-virtual {v0, v1, p1, v2, v3}, Lapp/flux/phone/Main;->put(Landroid/widget/LinearLayout;Landroid/view/View;II)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    .line 2707
    iget-object v0, p0, Lapp/flux/phone/Main$Sheet;->this$0:Lapp/flux/phone/Main;

    const/16 v1, 0xa

    const/4 v2, 0x0

    invoke-virtual {v0, p1, v1, v2}, Lapp/flux/phone/Main;->pad(Landroid/view/View;II)V

    .line 2708
    iget-object p1, p0, Lapp/flux/phone/Main$Sheet;->body:Landroid/widget/LinearLayout;

    invoke-virtual {p1}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result p1

    iput p1, p0, Lapp/flux/phone/Main$Sheet;->groupStart:I

    .line 2709
    return-void
.end method

.method public show()V
    .locals 4

    .line 2830
    invoke-super {p0}, Landroid/app/Dialog;->show()V

    .line 2831
    iget-object v0, p0, Lapp/flux/phone/Main$Sheet;->this$0:Lapp/flux/phone/Main;

    iget-object v0, v0, Lapp/flux/phone/Main;->visibleSheets:Ljava/util/Set;

    invoke-interface {v0, p0}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 2832
    invoke-virtual {p0}, Lapp/flux/phone/Main$Sheet;->getWindow()Landroid/view/Window;

    move-result-object v0

    const/4 v1, -0x1

    invoke-virtual {v0, v1, v1}, Landroid/view/Window;->setLayout(II)V

    .line 2833
    iget-object v0, p0, Lapp/flux/phone/Main$Sheet;->this$0:Lapp/flux/phone/Main;

    iget v0, v0, Lapp/flux/phone/Main;->FG:I

    const v1, -0xe6e3df

    if-ne v0, v1, :cond_1

    iget-object v0, p0, Lapp/flux/phone/Main$Sheet;->this$0:Lapp/flux/phone/Main;

    invoke-virtual {p0}, Lapp/flux/phone/Main$Sheet;->getWindow()Landroid/view/Window;

    move-result-object v1

    iget-boolean v2, p0, Lapp/flux/phone/Main$Sheet;->full:Z

    const/16 v3, 0x18

    if-eqz v2, :cond_0

    move v2, v3

    goto :goto_0

    :cond_0
    const/16 v2, 0x10

    :goto_0
    invoke-virtual {v0, v1, v2, v3}, Lapp/flux/phone/Main;->bars(Landroid/view/Window;II)V

    .line 2834
    :cond_1
    iget-boolean v0, p0, Lapp/flux/phone/Main$Sheet;->full:Z

    if-eqz v0, :cond_2

    iget-object v0, p0, Lapp/flux/phone/Main$Sheet;->this$0:Lapp/flux/phone/Main;

    iget-object v1, p0, Lapp/flux/phone/Main$Sheet;->body:Landroid/widget/LinearLayout;

    const/16 v2, 0xa

    const/4 v3, 0x0

    invoke-virtual {v0, v1, v2, v3}, Lapp/flux/phone/Main;->enter(Landroid/view/View;II)V

    .line 2835
    :cond_2
    return-void
.end method

.method toggle(Ljava/lang/String;Ljava/lang/String;I)V
    .locals 21

    .line 2742
    move-object/from16 v6, p0

    move-object/from16 v3, p1

    iget-object v0, v6, Lapp/flux/phone/Main$Sheet;->this$0:Lapp/flux/phone/Main;

    iget-object v0, v0, Lapp/flux/phone/Main;->prefs:Landroid/content/SharedPreferences;

    .line 2743
    nop

    .line 2744
    nop

    .line 2745
    nop

    .line 2746
    nop

    .line 2747
    nop

    .line 2748
    nop

    .line 2749
    nop

    .line 2750
    nop

    .line 2751
    nop

    .line 2752
    nop

    .line 2753
    nop

    .line 2754
    nop

    .line 2755
    nop

    .line 2756
    nop

    .line 2757
    nop

    .line 2758
    const-string v20, "sticky"

    const-string v7, "connectBuzz"

    const-string v8, "endBuzz"

    const-string v9, "lift"

    const-string v10, "flip"

    const-string v11, "showMemo"

    const-string v12, "busyFallback"

    const-string v13, "spamSilent"

    const-string v14, "autoCapture"

    const-string v15, "snap"

    const-string v16, "photoTone"

    const-string v17, "kinetic"

    const-string v18, "folder"

    const-string v19, "compactNav"

    filled-new-array/range {v7 .. v20}, [Ljava/lang/String;

    move-result-object v1

    .line 2744
    invoke-static {v1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    .line 2759
    invoke-interface {v1, v3}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_1

    .line 2760
    const-string v1, "black"

    invoke-virtual {v3, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1

    .line 2761
    const-string v1, "firstOnly"

    invoke-virtual {v3, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1

    .line 2762
    const-string v1, "slowPill"

    invoke-virtual {v3, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1

    .line 2763
    const-string v1, "floating"

    invoke-virtual {v3, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1

    .line 2764
    const-string v1, "blur"

    invoke-virtual {v3, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1

    .line 2765
    const-string v1, "favBox"

    invoke-virtual {v3, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1

    .line 2766
    const-string v1, "twoRows"

    invoke-virtual {v3, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1

    .line 2767
    const-string v1, "stats"

    invoke-virtual {v3, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1

    .line 2768
    const-string v1, "edge"

    invoke-virtual {v3, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1

    .line 2769
    const-string v1, "showRecordings"

    invoke-virtual {v3, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1

    .line 2770
    const-string v1, "cropCover"

    invoke-virtual {v3, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1

    .line 2771
    const-string v1, "floatCall"

    invoke-virtual {v3, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_0

    .line 2744
    :cond_0
    const/4 v1, 0x1

    goto :goto_1

    :cond_1
    :goto_0
    move v1, v2

    .line 2742
    :goto_1
    invoke-interface {v0, v3, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    .line 2741
    nop

    .line 2772
    iget-object v1, v6, Lapp/flux/phone/Main$Sheet;->this$0:Lapp/flux/phone/Main;

    iget-object v4, v6, Lapp/flux/phone/Main$Sheet;->body:Landroid/widget/LinearLayout;

    iget-object v5, v6, Lapp/flux/phone/Main$Sheet;->this$0:Lapp/flux/phone/Main;

    invoke-virtual {v5}, Lapp/flux/phone/Main;->row()Landroid/widget/LinearLayout;

    move-result-object v5

    const/16 v7, 0x3a

    const/4 v8, -0x1

    invoke-virtual {v1, v4, v5, v8, v7}, Lapp/flux/phone/Main;->put(Landroid/widget/LinearLayout;Landroid/view/View;II)Landroid/view/View;

    move-result-object v1

    move-object v7, v1

    check-cast v7, Landroid/widget/LinearLayout;

    .line 2773
    iget-object v1, v6, Lapp/flux/phone/Main$Sheet;->this$0:Lapp/flux/phone/Main;

    iget-object v4, v6, Lapp/flux/phone/Main$Sheet;->this$0:Lapp/flux/phone/Main;

    iget v4, v4, Lapp/flux/phone/Main;->SOFT:I

    const/16 v5, 0x11

    invoke-virtual {v1, v7, v4, v5}, Lapp/flux/phone/Main;->bg(Landroid/view/View;II)V

    .line 2774
    iget-object v1, v6, Lapp/flux/phone/Main$Sheet;->this$0:Lapp/flux/phone/Main;

    const/16 v4, 0xc

    invoke-virtual {v1, v7, v4, v2}, Lapp/flux/phone/Main;->pad(Landroid/view/View;II)V

    .line 2775
    iget-object v1, v6, Lapp/flux/phone/Main$Sheet;->this$0:Lapp/flux/phone/Main;

    iget-object v4, v6, Lapp/flux/phone/Main$Sheet;->this$0:Lapp/flux/phone/Main;

    iget-object v5, v6, Lapp/flux/phone/Main$Sheet;->this$0:Lapp/flux/phone/Main;

    iget v5, v5, Lapp/flux/phone/Main;->accent:I

    const/16 v9, 0x16

    move/from16 v10, p3

    invoke-virtual {v4, v10, v9, v5}, Lapp/flux/phone/Main;->icon(III)Landroid/widget/TextView;

    move-result-object v4

    const/16 v5, 0x24

    invoke-virtual {v1, v7, v4, v5, v8}, Lapp/flux/phone/Main;->put(Landroid/widget/LinearLayout;Landroid/view/View;II)Landroid/view/View;

    .line 2776
    iget-object v1, v6, Lapp/flux/phone/Main$Sheet;->this$0:Lapp/flux/phone/Main;

    const/16 v4, 0xa

    invoke-virtual {v1, v7, v4}, Lapp/flux/phone/Main;->gap(Landroid/widget/LinearLayout;I)V

    .line 2777
    iget-object v1, v6, Lapp/flux/phone/Main$Sheet;->this$0:Lapp/flux/phone/Main;

    iget-object v4, v6, Lapp/flux/phone/Main$Sheet;->this$0:Lapp/flux/phone/Main;

    iget-object v5, v6, Lapp/flux/phone/Main$Sheet;->this$0:Lapp/flux/phone/Main;

    iget v5, v5, Lapp/flux/phone/Main;->FG:I

    const/16 v9, 0x10

    move-object/from16 v10, p2

    invoke-virtual {v4, v10, v9, v5}, Lapp/flux/phone/Main;->left(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v4

    invoke-virtual {v1, v7, v4, v2, v8}, Lapp/flux/phone/Main;->put(Landroid/widget/LinearLayout;Landroid/view/View;II)Landroid/view/View;

    .line 2778
    iget-object v1, v6, Lapp/flux/phone/Main$Sheet;->this$0:Lapp/flux/phone/Main;

    new-instance v4, Landroid/widget/FrameLayout;

    iget-object v5, v6, Lapp/flux/phone/Main$Sheet;->this$0:Lapp/flux/phone/Main;

    invoke-direct {v4, v5}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    const/16 v5, 0x32

    const/16 v8, 0x1e

    invoke-virtual {v1, v7, v4, v5, v8}, Lapp/flux/phone/Main;->put(Landroid/widget/LinearLayout;Landroid/view/View;II)Landroid/view/View;

    move-result-object v1

    move-object v4, v1

    check-cast v4, Landroid/widget/FrameLayout;

    .line 2779
    iget-object v1, v6, Lapp/flux/phone/Main$Sheet;->this$0:Lapp/flux/phone/Main;

    iget-object v5, v6, Lapp/flux/phone/Main$Sheet;->this$0:Lapp/flux/phone/Main;

    if-eqz v0, :cond_2

    iget v5, v5, Lapp/flux/phone/Main;->accent:I

    goto :goto_2

    :cond_2
    iget v5, v5, Lapp/flux/phone/Main;->BG:I

    :goto_2
    invoke-virtual {v1, v4, v5, v8}, Lapp/flux/phone/Main;->bg(Landroid/view/View;II)V

    .line 2780
    new-instance v5, Landroid/view/View;

    iget-object v1, v6, Lapp/flux/phone/Main$Sheet;->this$0:Lapp/flux/phone/Main;

    invoke-direct {v5, v1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 2781
    iget-object v1, v6, Lapp/flux/phone/Main$Sheet;->this$0:Lapp/flux/phone/Main;

    iget-object v8, v6, Lapp/flux/phone/Main$Sheet;->this$0:Lapp/flux/phone/Main;

    if-eqz v0, :cond_3

    iget v8, v8, Lapp/flux/phone/Main;->BG:I

    goto :goto_3

    :cond_3
    iget v8, v8, Lapp/flux/phone/Main;->DIM:I

    :goto_3
    const/16 v9, 0x14

    invoke-virtual {v1, v5, v8, v9}, Lapp/flux/phone/Main;->bg(Landroid/view/View;II)V

    .line 2783
    new-instance v1, Landroid/widget/FrameLayout$LayoutParams;

    iget-object v8, v6, Lapp/flux/phone/Main$Sheet;->this$0:Lapp/flux/phone/Main;

    const/high16 v9, 0x41b00000    # 22.0f

    invoke-virtual {v8, v9}, Lapp/flux/phone/Main;->d(F)I

    move-result v8

    iget-object v10, v6, Lapp/flux/phone/Main$Sheet;->this$0:Lapp/flux/phone/Main;

    invoke-virtual {v10, v9}, Lapp/flux/phone/Main;->d(F)I

    move-result v9

    const/16 v10, 0x13

    invoke-direct {v1, v8, v9, v10}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    .line 2782
    nop

    .line 2784
    iget-object v8, v6, Lapp/flux/phone/Main$Sheet;->this$0:Lapp/flux/phone/Main;

    const/high16 v9, 0x40800000    # 4.0f

    invoke-virtual {v8, v9}, Lapp/flux/phone/Main;->d(F)I

    move-result v8

    iput v8, v1, Landroid/widget/FrameLayout$LayoutParams;->leftMargin:I

    .line 2785
    invoke-virtual {v4, v5, v1}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 2786
    if-eqz v0, :cond_4

    iget-object v1, v6, Lapp/flux/phone/Main$Sheet;->this$0:Lapp/flux/phone/Main;

    const/high16 v2, 0x41a00000    # 20.0f

    invoke-virtual {v1, v2}, Lapp/flux/phone/Main;->d(F)I

    move-result v2

    :cond_4
    int-to-float v1, v2

    invoke-virtual {v5, v1}, Landroid/view/View;->setTranslationX(F)V

    .line 2787
    invoke-virtual {v7, v0}, Landroid/widget/LinearLayout;->setSelected(Z)V

    .line 2788
    if-eqz v0, :cond_5

    const-string v0, "On"

    goto :goto_4

    :cond_5
    const-string v0, "Off"

    :goto_4
    invoke-virtual {v7, v0}, Landroid/widget/LinearLayout;->setStateDescription(Ljava/lang/CharSequence;)V

    .line 2789
    iget-object v8, v6, Lapp/flux/phone/Main$Sheet;->this$0:Lapp/flux/phone/Main;

    .line 2790
    nop

    .line 2791
    new-instance v9, Lapp/flux/phone/Main$Sheet$$ExternalSyntheticLambda5;

    move-object v0, v9

    move-object/from16 v1, p0

    move-object v2, v7

    move-object/from16 v3, p1

    invoke-direct/range {v0 .. v5}, Lapp/flux/phone/Main$Sheet$$ExternalSyntheticLambda5;-><init>(Lapp/flux/phone/Main$Sheet;Landroid/widget/LinearLayout;Ljava/lang/String;Landroid/widget/FrameLayout;Landroid/view/View;)V

    .line 2789
    invoke-virtual {v8, v7, v9}, Lapp/flux/phone/Main;->click(Landroid/view/View;Ljava/lang/Runnable;)V

    .line 2826
    iget-object v0, v6, Lapp/flux/phone/Main$Sheet;->this$0:Lapp/flux/phone/Main;

    iget-object v1, v6, Lapp/flux/phone/Main$Sheet;->body:Landroid/widget/LinearLayout;

    const/4 v2, 0x4

    invoke-virtual {v0, v1, v2}, Lapp/flux/phone/Main;->gap(Landroid/widget/LinearLayout;I)V

    .line 2827
    return-void
.end method
