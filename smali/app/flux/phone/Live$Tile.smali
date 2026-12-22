.class Lapp/flux/phone/Live$Tile;
.super Ljava/lang/Object;
.source "Live.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lapp/flux/phone/Live;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "Tile"
.end annotation


# instance fields
.field caption:Landroid/widget/TextView;

.field container:Landroid/widget/LinearLayout;

.field fraction:F

.field glyph:Landroid/widget/TextView;

.field running:Landroid/animation/ValueAnimator;

.field selected:Z

.field size:I

.field surface:Landroid/graphics/drawable/GradientDrawable;

.field final synthetic this$0:Lapp/flux/phone/Live;


# direct methods
.method constructor <init>(Lapp/flux/phone/Live;Landroid/widget/LinearLayout;Ljava/lang/String;ILjava/lang/Runnable;)V
    .locals 7

    .line 1020
    iput-object p1, p0, Lapp/flux/phone/Live$Tile;->this$0:Lapp/flux/phone/Live;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1021
    invoke-virtual {p1}, Lapp/flux/phone/Live;->col()Landroid/widget/LinearLayout;

    move-result-object v0

    const/4 v1, 0x0

    const/4 v2, -0x1

    invoke-virtual {p1, p2, v0, v1, v2}, Lapp/flux/phone/Live;->put(Landroid/widget/LinearLayout;Landroid/view/View;II)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/LinearLayout;

    iput-object p2, p0, Lapp/flux/phone/Live$Tile;->container:Landroid/widget/LinearLayout;

    .line 1022
    iget-object p2, p0, Lapp/flux/phone/Live$Tile;->container:Landroid/widget/LinearLayout;

    const/16 v0, 0x11

    invoke-virtual {p2, v0}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 1023
    nop

    .line 1025
    nop

    .line 1027
    iget-object p2, p1, Lapp/flux/phone/Live;->prefs:Landroid/content/SharedPreferences;

    const-string v0, "tileStyle"

    invoke-interface {p2, v0, v1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result p2

    const/4 v3, 0x2

    if-ne p2, v3, :cond_0

    const/16 p2, 0x3a

    goto :goto_0

    :cond_0
    iget-object p2, p1, Lapp/flux/phone/Live;->prefs:Landroid/content/SharedPreferences;

    const-string v4, "tileSize"

    const/16 v5, 0x4e

    invoke-interface {p2, v4, v5}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result p2

    .line 1028
    :goto_0
    invoke-virtual {p1}, Lapp/flux/phone/Live;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    invoke-virtual {v4}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v4

    iget v4, v4, Landroid/content/res/Configuration;->screenWidthDp:I

    iget-boolean v5, p1, Lapp/flux/phone/Live;->floatingPanel:Z

    const/16 v6, 0x30

    if-eqz v5, :cond_1

    const/16 v5, 0x44

    goto :goto_1

    :cond_1
    move v5, v6

    :goto_1
    sub-int/2addr v4, v5

    .line 1029
    nop

    .line 1028
    div-int/lit8 v4, v4, 0x4

    .line 1026
    invoke-static {p2, v4}, Ljava/lang/Math;->min(II)I

    move-result p2

    .line 1024
    invoke-static {v6, p2}, Ljava/lang/Math;->max(II)I

    move-result p2

    .line 1023
    iput p2, p0, Lapp/flux/phone/Live$Tile;->size:I

    .line 1030
    nop

    .line 1031
    nop

    .line 1032
    iget-object p2, p0, Lapp/flux/phone/Live$Tile;->container:Landroid/widget/LinearLayout;

    .line 1033
    new-instance v4, Lapp/flux/phone/AnimatedIcon;

    iget v5, p0, Lapp/flux/phone/Live$Tile;->size:I

    mul-int/lit8 v5, v5, 0x2b

    div-int/lit8 v5, v5, 0x64

    const/16 v6, 0x19

    invoke-static {v6, v5}, Ljava/lang/Math;->max(II)I

    move-result v5

    int-to-float v5, v5

    invoke-direct {v4, p1, p4, v5}, Lapp/flux/phone/AnimatedIcon;-><init>(Lapp/flux/phone/Base;IF)V

    .line 1034
    iget v5, p0, Lapp/flux/phone/Live$Tile;->size:I

    .line 1035
    iget v6, p0, Lapp/flux/phone/Live$Tile;->size:I

    .line 1031
    invoke-virtual {p1, p2, v4, v5, v6}, Lapp/flux/phone/Live;->put(Landroid/widget/LinearLayout;Landroid/view/View;II)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/TextView;

    .line 1030
    iput-object p2, p0, Lapp/flux/phone/Live$Tile;->glyph:Landroid/widget/TextView;

    .line 1036
    iget-object p2, p0, Lapp/flux/phone/Live$Tile;->glyph:Landroid/widget/TextView;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    int-to-char v5, p4

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p2, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1037
    iget-object p2, p1, Lapp/flux/phone/Live;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {p2, v0, v1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result p2

    const/4 v0, 0x1

    if-ne p2, v0, :cond_2

    .line 1038
    iget-object p2, p0, Lapp/flux/phone/Live$Tile;->glyph:Landroid/widget/TextView;

    invoke-virtual {p2}, Landroid/widget/TextView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p2

    check-cast p2, Landroid/widget/LinearLayout$LayoutParams;

    .line 1039
    iput v2, p2, Landroid/widget/LinearLayout$LayoutParams;->width:I

    .line 1040
    const/high16 v4, 0x40000000    # 2.0f

    invoke-virtual {p1, v4}, Lapp/flux/phone/Live;->d(F)I

    move-result v5

    invoke-virtual {p1, v4}, Lapp/flux/phone/Live;->d(F)I

    move-result v4

    invoke-virtual {p2, v5, v1, v4, v1}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 1042
    :cond_2
    iget p2, p1, Lapp/flux/phone/Live;->SOFT:I

    iget v1, p0, Lapp/flux/phone/Live$Tile;->size:I

    int-to-float v1, v1

    invoke-virtual {p1, p2, v1}, Lapp/flux/phone/Live;->shape(IF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object p2

    iput-object p2, p0, Lapp/flux/phone/Live$Tile;->surface:Landroid/graphics/drawable/GradientDrawable;

    .line 1043
    iget-object p2, p0, Lapp/flux/phone/Live$Tile;->glyph:Landroid/widget/TextView;

    iget-object v1, p0, Lapp/flux/phone/Live$Tile;->surface:Landroid/graphics/drawable/GradientDrawable;

    invoke-virtual {p2, v1}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1044
    iget-object p2, p0, Lapp/flux/phone/Live$Tile;->container:Landroid/widget/LinearLayout;

    const/4 v1, 0x7

    invoke-virtual {p1, p2, v1}, Lapp/flux/phone/Live;->gap(Landroid/widget/LinearLayout;I)V

    .line 1045
    iget-object p2, p0, Lapp/flux/phone/Live$Tile;->container:Landroid/widget/LinearLayout;

    iget v1, p1, Lapp/flux/phone/Live;->FG:I

    const/16 v4, 0xe

    invoke-virtual {p1, p3, v4, v1}, Lapp/flux/phone/Live;->txt(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v1

    const/16 v5, 0x14

    invoke-virtual {p1, p2, v1, v2, v5}, Lapp/flux/phone/Live;->put(Landroid/widget/LinearLayout;Landroid/view/View;II)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lapp/flux/phone/Live$Tile;->caption:Landroid/widget/TextView;

    .line 1046
    iget-object p1, p0, Lapp/flux/phone/Live$Tile;->caption:Landroid/widget/TextView;

    const/16 p2, 0xa

    invoke-virtual {p1, p2, v4, v0, v3}, Landroid/widget/TextView;->setAutoSizeTextTypeUniformWithConfiguration(IIII)V

    .line 1047
    iget-object p1, p0, Lapp/flux/phone/Live$Tile;->container:Landroid/widget/LinearLayout;

    .line 1048
    new-instance p2, Lapp/flux/phone/Live$Tile$$ExternalSyntheticLambda0;

    invoke-direct {p2, p0, p5}, Lapp/flux/phone/Live$Tile$$ExternalSyntheticLambda0;-><init>(Lapp/flux/phone/Live$Tile;Ljava/lang/Runnable;)V

    .line 1047
    invoke-virtual {p1, p2}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1054
    iget-object p1, p0, Lapp/flux/phone/Live$Tile;->container:Landroid/widget/LinearLayout;

    .line 1055
    new-instance p2, Lapp/flux/phone/Live$Tile$$ExternalSyntheticLambda1;

    invoke-direct {p2, p0}, Lapp/flux/phone/Live$Tile$$ExternalSyntheticLambda1;-><init>(Lapp/flux/phone/Live$Tile;)V

    .line 1054
    invoke-virtual {p1, p2}, Landroid/widget/LinearLayout;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    .line 1079
    iget-object p1, p0, Lapp/flux/phone/Live$Tile;->container:Landroid/widget/LinearLayout;

    invoke-virtual {p1, p3}, Landroid/widget/LinearLayout;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 1080
    const p1, 0xe050

    if-ne p4, p1, :cond_3

    .line 1081
    iget-object p1, p0, Lapp/flux/phone/Live$Tile;->container:Landroid/widget/LinearLayout;

    .line 1082
    new-instance p2, Lapp/flux/phone/Live$Tile$$ExternalSyntheticLambda2;

    invoke-direct {p2, p0}, Lapp/flux/phone/Live$Tile$$ExternalSyntheticLambda2;-><init>(Lapp/flux/phone/Live$Tile;)V

    .line 1081
    invoke-virtual {p1, p2}, Landroid/widget/LinearLayout;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V

    .line 1086
    :cond_3
    return-void
.end method


# virtual methods
.method draw(F)V
    .locals 12

    .line 1089
    iput p1, p0, Lapp/flux/phone/Live$Tile;->fraction:F

    .line 1090
    iget-object v0, p0, Lapp/flux/phone/Live$Tile;->glyph:Landroid/widget/TextView;

    check-cast v0, Lapp/flux/phone/AnimatedIcon;

    iput p1, v0, Lapp/flux/phone/AnimatedIcon;->f:F

    .line 1091
    iget-object v0, p0, Lapp/flux/phone/Live$Tile;->glyph:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->invalidate()V

    .line 1092
    iget-object v0, p0, Lapp/flux/phone/Live$Tile;->this$0:Lapp/flux/phone/Live;

    iget-object v0, v0, Lapp/flux/phone/Live;->prefs:Landroid/content/SharedPreferences;

    const-string v1, "tileStyle"

    const/4 v2, 0x0

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    const/high16 v1, 0x3f800000    # 1.0f

    const v3, 0x3e8f5c29    # 0.28f

    const/4 v4, 0x1

    if-ne v0, v4, :cond_2

    .line 1093
    iget-object v0, p0, Lapp/flux/phone/Live$Tile;->container:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    .line 1094
    iget-object v5, p0, Lapp/flux/phone/Live$Tile;->container:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v5}, Landroid/widget/LinearLayout;->indexOfChild(Landroid/view/View;)I

    move-result v5

    .line 1095
    iget-object v6, p0, Lapp/flux/phone/Live$Tile;->this$0:Lapp/flux/phone/Live;

    const v7, 0x3ee66666    # 0.45f

    const/high16 v8, 0x40c00000    # 6.0f

    if-nez v5, :cond_0

    iget v9, p0, Lapp/flux/phone/Live$Tile;->size:I

    int-to-float v9, v9

    mul-float/2addr v9, v7

    goto :goto_0

    :cond_0
    move v9, v8

    :goto_0
    sub-float v10, v1, p1

    mul-float/2addr v9, v10

    iget v11, p0, Lapp/flux/phone/Live$Tile;->size:I

    int-to-float v11, v11

    mul-float/2addr v11, v3

    mul-float/2addr v11, p1

    add-float/2addr v9, v11

    invoke-virtual {v6, v9}, Lapp/flux/phone/Live;->d(F)I

    move-result v6

    int-to-float v6, v6

    .line 1097
    iget-object v9, p0, Lapp/flux/phone/Live$Tile;->this$0:Lapp/flux/phone/Live;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v0

    sub-int/2addr v0, v4

    if-ne v5, v0, :cond_1

    iget v0, p0, Lapp/flux/phone/Live$Tile;->size:I

    int-to-float v0, v0

    mul-float v8, v0, v7

    :cond_1
    mul-float/2addr v8, v10

    iget v0, p0, Lapp/flux/phone/Live$Tile;->size:I

    int-to-float v0, v0

    mul-float/2addr v0, v3

    mul-float/2addr v0, p1

    add-float/2addr v8, v0

    invoke-virtual {v9, v8}, Lapp/flux/phone/Live;->d(F)I

    move-result v0

    int-to-float v0, v0

    .line 1096
    nop

    .line 1098
    iget-object v5, p0, Lapp/flux/phone/Live$Tile;->surface:Landroid/graphics/drawable/GradientDrawable;

    const/16 v7, 0x8

    new-array v7, v7, [F

    aput v6, v7, v2

    aput v6, v7, v4

    const/4 v2, 0x2

    aput v0, v7, v2

    const/4 v2, 0x3

    aput v0, v7, v2

    const/4 v2, 0x4

    aput v0, v7, v2

    const/4 v2, 0x5

    aput v0, v7, v2

    const/4 v0, 0x6

    aput v6, v7, v0

    const/4 v0, 0x7

    aput v6, v7, v0

    invoke-virtual {v5, v7}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadii([F)V

    .line 1099
    goto :goto_1

    :cond_2
    iget-object v0, p0, Lapp/flux/phone/Live$Tile;->surface:Landroid/graphics/drawable/GradientDrawable;

    iget-object v2, p0, Lapp/flux/phone/Live$Tile;->this$0:Lapp/flux/phone/Live;

    iget v4, p0, Lapp/flux/phone/Live$Tile;->size:I

    int-to-float v4, v4

    const v5, 0x3e6147ae    # 0.22f

    mul-float/2addr v5, p1

    const/high16 v6, 0x3f000000    # 0.5f

    sub-float/2addr v6, v5

    mul-float/2addr v4, v6

    invoke-virtual {v2, v4}, Lapp/flux/phone/Live;->d(F)I

    move-result v2

    int-to-float v2, v2

    invoke-virtual {v0, v2}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 1100
    :goto_1
    iget-object v0, p0, Lapp/flux/phone/Live$Tile;->surface:Landroid/graphics/drawable/GradientDrawable;

    iget-object v2, p0, Lapp/flux/phone/Live$Tile;->this$0:Lapp/flux/phone/Live;

    iget v2, v2, Lapp/flux/phone/Live;->SOFT:I

    iget-object v4, p0, Lapp/flux/phone/Live$Tile;->this$0:Lapp/flux/phone/Live;

    iget v4, v4, Lapp/flux/phone/Live;->accent:I

    invoke-static {v2, v4, p1}, Lapp/flux/phone/Live;->tone(IIF)I

    move-result v2

    invoke-virtual {v0, v2}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 1101
    iget-object v0, p0, Lapp/flux/phone/Live$Tile;->glyph:Landroid/widget/TextView;

    iget-object v2, p0, Lapp/flux/phone/Live$Tile;->this$0:Lapp/flux/phone/Live;

    iget v2, v2, Lapp/flux/phone/Live;->FG:I

    iget-object v4, p0, Lapp/flux/phone/Live$Tile;->this$0:Lapp/flux/phone/Live;

    iget v4, v4, Lapp/flux/phone/Live;->BG:I

    sub-float/2addr p1, v3

    const/high16 v3, 0x40400000    # 3.0f

    mul-float/2addr p1, v3

    const/4 v3, 0x0

    invoke-static {v3, p1}, Ljava/lang/Math;->max(FF)F

    move-result p1

    invoke-static {v1, p1}, Ljava/lang/Math;->min(FF)F

    move-result p1

    invoke-static {v2, v4, p1}, Lapp/flux/phone/Live;->tone(IIF)I

    move-result p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1102
    return-void
.end method

.method synthetic lambda$0$app-flux-phone-Live$Tile(Ljava/lang/Runnable;Landroid/view/View;)V
    .locals 2

    .line 1049
    sget-object v0, Lapp/flux/phone/Line;->service:Lapp/flux/phone/Line;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lapp/flux/phone/Live$Tile;->this$0:Lapp/flux/phone/Live;

    iget-object v0, v0, Lapp/flux/phone/Live;->current:Landroid/telecom/Call;

    invoke-static {}, Lapp/flux/phone/Line;->main()Landroid/telecom/Call;

    move-result-object v1

    if-ne v0, v1, :cond_0

    .line 1050
    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    .line 1051
    iget-object p1, p0, Lapp/flux/phone/Live$Tile;->this$0:Lapp/flux/phone/Live;

    const-string v0, "callBuzz"

    invoke-virtual {p1, p2, v0}, Lapp/flux/phone/Live;->buzz(Landroid/view/View;Ljava/lang/String;)V

    .line 1053
    :cond_0
    return-void
.end method

.method synthetic lambda$1$app-flux-phone-Live$Tile(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .locals 2

    .line 1056
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result p1

    .line 1057
    if-nez p1, :cond_2

    .line 1058
    iget-object p1, p0, Lapp/flux/phone/Live$Tile;->glyph:Landroid/widget/TextView;

    invoke-virtual {p1}, Landroid/widget/TextView;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/ViewPropertyAnimator;->cancel()V

    .line 1059
    iget-object p1, p0, Lapp/flux/phone/Live$Tile;->glyph:Landroid/widget/TextView;

    .line 1060
    invoke-virtual {p1}, Landroid/widget/TextView;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    .line 1061
    const p2, 0x3f70a3d7    # 0.94f

    invoke-virtual {p1, p2}, Landroid/view/ViewPropertyAnimator;->scaleX(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    .line 1062
    invoke-virtual {p1, p2}, Landroid/view/ViewPropertyAnimator;->scaleY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    .line 1063
    iget-object p2, p0, Lapp/flux/phone/Live$Tile;->this$0:Lapp/flux/phone/Live;

    const/16 v0, 0x4e

    invoke-virtual {p2, v0}, Lapp/flux/phone/Live;->ms(I)I

    move-result p2

    int-to-long v0, p2

    invoke-virtual {p1, v0, v1}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    .line 1064
    sget-object p2, Lapp/flux/phone/Live;->ease:Landroid/view/animation/Interpolator;

    invoke-virtual {p1, p2}, Landroid/view/ViewPropertyAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    .line 1065
    invoke-virtual {p1}, Landroid/view/ViewPropertyAnimator;->start()V

    .line 1066
    iget-object p1, p0, Lapp/flux/phone/Live$Tile;->surface:Landroid/graphics/drawable/GradientDrawable;

    iget-boolean p2, p0, Lapp/flux/phone/Live$Tile;->selected:Z

    if-eqz p2, :cond_0

    iget-object p2, p0, Lapp/flux/phone/Live$Tile;->this$0:Lapp/flux/phone/Live;

    iget p2, p2, Lapp/flux/phone/Live;->accent:I

    goto :goto_0

    :cond_0
    iget-object p2, p0, Lapp/flux/phone/Live$Tile;->this$0:Lapp/flux/phone/Live;

    iget p2, p2, Lapp/flux/phone/Live;->SOFT:I

    :goto_0
    iget-boolean v0, p0, Lapp/flux/phone/Live$Tile;->selected:Z

    if-eqz v0, :cond_1

    iget-object v0, p0, Lapp/flux/phone/Live$Tile;->this$0:Lapp/flux/phone/Live;

    iget v0, v0, Lapp/flux/phone/Live;->BG:I

    goto :goto_1

    :cond_1
    iget-object v0, p0, Lapp/flux/phone/Live$Tile;->this$0:Lapp/flux/phone/Live;

    iget v0, v0, Lapp/flux/phone/Live;->accent:I

    :goto_1
    const v1, 0x3e6147ae    # 0.22f

    invoke-static {p2, v0, v1}, Lapp/flux/phone/Live;->tone(IIF)I

    move-result p2

    invoke-virtual {p1, p2}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    goto :goto_2

    .line 1067
    :cond_2
    const/4 p2, 0x1

    if-eq p1, p2, :cond_4

    const/4 p2, 0x3

    if-ne p1, p2, :cond_3

    goto :goto_3

    :cond_3
    :goto_2
    goto :goto_4

    .line 1068
    :cond_4
    :goto_3
    iget p1, p0, Lapp/flux/phone/Live$Tile;->fraction:F

    invoke-virtual {p0, p1}, Lapp/flux/phone/Live$Tile;->draw(F)V

    .line 1069
    iget-object p1, p0, Lapp/flux/phone/Live$Tile;->glyph:Landroid/widget/TextView;

    .line 1070
    invoke-virtual {p1}, Landroid/widget/TextView;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    .line 1071
    const/high16 p2, 0x3f800000    # 1.0f

    invoke-virtual {p1, p2}, Landroid/view/ViewPropertyAnimator;->scaleX(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    .line 1072
    invoke-virtual {p1, p2}, Landroid/view/ViewPropertyAnimator;->scaleY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    .line 1073
    iget-object p2, p0, Lapp/flux/phone/Live$Tile;->this$0:Lapp/flux/phone/Live;

    const/16 v0, 0xa5

    invoke-virtual {p2, v0}, Lapp/flux/phone/Live;->ms(I)I

    move-result p2

    int-to-long v0, p2

    invoke-virtual {p1, v0, v1}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    .line 1074
    sget-object p2, Lapp/flux/phone/Live;->ease:Landroid/view/animation/Interpolator;

    invoke-virtual {p1, p2}, Landroid/view/ViewPropertyAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    .line 1075
    invoke-virtual {p1}, Landroid/view/ViewPropertyAnimator;->start()V

    .line 1077
    :goto_4
    const/4 p1, 0x0

    return p1
.end method

.method synthetic lambda$2$app-flux-phone-Live$Tile(Landroid/view/View;)Z
    .locals 1

    .line 1083
    iget-object p1, p0, Lapp/flux/phone/Live$Tile;->this$0:Lapp/flux/phone/Live;

    iget-object p1, p1, Lapp/flux/phone/Live;->current:Landroid/telecom/Call;

    if-eqz p1, :cond_0

    iget-object p1, p0, Lapp/flux/phone/Live$Tile;->this$0:Lapp/flux/phone/Live;

    iget-object p1, p1, Lapp/flux/phone/Live;->current:Landroid/telecom/Call;

    invoke-static {}, Lapp/flux/phone/Line;->main()Landroid/telecom/Call;

    move-result-object v0

    if-ne p1, v0, :cond_0

    iget-object p1, p0, Lapp/flux/phone/Live$Tile;->this$0:Lapp/flux/phone/Live;

    iget-object v0, p0, Lapp/flux/phone/Live$Tile;->this$0:Lapp/flux/phone/Live;

    iget-object v0, v0, Lapp/flux/phone/Live;->current:Landroid/telecom/Call;

    invoke-virtual {p1, v0}, Lapp/flux/phone/Live;->devices(Landroid/telecom/Call;)V

    .line 1084
    :cond_0
    const/4 p1, 0x1

    return p1
.end method

.method synthetic lambda$3$app-flux-phone-Live$Tile(Landroid/animation/ValueAnimator;)V
    .locals 0

    .line 1118
    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->getAnimatedValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Float;

    invoke-virtual {p1}, Ljava/lang/Float;->floatValue()F

    move-result p1

    invoke-virtual {p0, p1}, Lapp/flux/phone/Live$Tile;->draw(F)V

    return-void
.end method

.method set(ZZ)V
    .locals 2

    .line 1105
    iget-boolean v0, p0, Lapp/flux/phone/Live$Tile;->selected:Z

    if-ne p1, v0, :cond_0

    if-eqz p2, :cond_0

    return-void

    .line 1106
    :cond_0
    iput-boolean p1, p0, Lapp/flux/phone/Live$Tile;->selected:Z

    .line 1107
    iget-object v0, p0, Lapp/flux/phone/Live$Tile;->container:Landroid/widget/LinearLayout;

    invoke-virtual {v0, p1}, Landroid/widget/LinearLayout;->setSelected(Z)V

    .line 1108
    iget-object v0, p0, Lapp/flux/phone/Live$Tile;->container:Landroid/widget/LinearLayout;

    if-eqz p1, :cond_1

    const-string v1, "On"

    goto :goto_0

    :cond_1
    const-string v1, "Off"

    :goto_0
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setStateDescription(Ljava/lang/CharSequence;)V

    .line 1109
    iget-object v0, p0, Lapp/flux/phone/Live$Tile;->running:Landroid/animation/ValueAnimator;

    if-eqz v0, :cond_2

    iget-object v0, p0, Lapp/flux/phone/Live$Tile;->running:Landroid/animation/ValueAnimator;

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->cancel()V

    .line 1110
    :cond_2
    int-to-float p1, p1

    .line 1111
    if-nez p2, :cond_3

    .line 1112
    invoke-virtual {p0, p1}, Lapp/flux/phone/Live$Tile;->draw(F)V

    .line 1113
    return-void

    .line 1115
    :cond_3
    iget p2, p0, Lapp/flux/phone/Live$Tile;->fraction:F

    const/4 v0, 0x2

    new-array v0, v0, [F

    const/4 v1, 0x0

    aput p2, v0, v1

    const/4 p2, 0x1

    aput p1, v0, p2

    invoke-static {v0}, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;

    move-result-object p1

    iput-object p1, p0, Lapp/flux/phone/Live$Tile;->running:Landroid/animation/ValueAnimator;

    .line 1116
    iget-object p1, p0, Lapp/flux/phone/Live$Tile;->running:Landroid/animation/ValueAnimator;

    iget-object p2, p0, Lapp/flux/phone/Live$Tile;->this$0:Lapp/flux/phone/Live;

    const/16 v0, 0xe6

    invoke-virtual {p2, v0}, Lapp/flux/phone/Live;->ms(I)I

    move-result p2

    int-to-long v0, p2

    invoke-virtual {p1, v0, v1}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    .line 1117
    iget-object p1, p0, Lapp/flux/phone/Live$Tile;->running:Landroid/animation/ValueAnimator;

    sget-object p2, Lapp/flux/phone/Live;->ease:Landroid/view/animation/Interpolator;

    invoke-virtual {p1, p2}, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    .line 1118
    iget-object p1, p0, Lapp/flux/phone/Live$Tile;->running:Landroid/animation/ValueAnimator;

    new-instance p2, Lapp/flux/phone/Live$Tile$$ExternalSyntheticLambda3;

    invoke-direct {p2, p0}, Lapp/flux/phone/Live$Tile$$ExternalSyntheticLambda3;-><init>(Lapp/flux/phone/Live$Tile;)V

    invoke-virtual {p1, p2}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    .line 1119
    iget-object p1, p0, Lapp/flux/phone/Live$Tile;->running:Landroid/animation/ValueAnimator;

    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->start()V

    .line 1120
    return-void
.end method
