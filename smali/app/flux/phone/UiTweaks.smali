.class final Lapp/flux/phone/UiTweaks;
.super Ljava/lang/Object;
.source "UiTweaks.java"


# direct methods
.method private constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static addAppearanceOptions(Lapp/flux/phone/Main;Lapp/flux/phone/Main$Sheet;)V
    .locals 10

    const-string v0, "headerIconThemed"

    const-string v1, "Themed header icon"

    const v2, 0xe40a

    invoke-virtual {p1, v0, v1, v2}, Lapp/flux/phone/Main$Sheet;->toggle(Ljava/lang/String;Ljava/lang/String;I)V

    const-string v2, "Profile ring thickness"

    const-string v3, "profileRing"

    const/4 v4, 0x2

    const/4 v5, 0x0

    const/4 v6, 0x6

    const/4 v7, 0x1

    const-string v8, " dp"

    new-instance v9, Lapp/flux/phone/UiTweaks$RefreshRing;

    invoke-direct {v9, p0}, Lapp/flux/phone/UiTweaks$RefreshRing;-><init>(Lapp/flux/phone/Main;)V

    move-object v0, p0

    move-object v1, p1

    invoke-virtual/range {v0 .. v9}, Lapp/flux/phone/Main;->slider(Lapp/flux/phone/Main$Sheet;Ljava/lang/String;Ljava/lang/String;IIIILjava/lang/String;Ljava/lang/Runnable;)V

    const-string v2, "Keypad squish"

    const-string v3, "padSquish"

    const/16 v4, 0x64

    const/4 v5, 0x0

    const/16 v6, 0x96

    const/16 v7, 0xa

    const-string v8, "%"

    invoke-virtual/range {v0 .. v9}, Lapp/flux/phone/Main;->slider(Lapp/flux/phone/Main$Sheet;Ljava/lang/String;Ljava/lang/String;IIIILjava/lang/String;Ljava/lang/Runnable;)V

    const-string v2, "Keypad glow"

    const-string v3, "padGlow"

    const/16 v4, 0x40

    const/4 v5, 0x0

    const/16 v6, 0x64

    const/4 v7, 0x4

    const-string v8, "%"

    invoke-virtual/range {v0 .. v9}, Lapp/flux/phone/Main;->slider(Lapp/flux/phone/Main$Sheet;Ljava/lang/String;Ljava/lang/String;IIIILjava/lang/String;Ljava/lang/Runnable;)V

    return-void
.end method

.method static addRecordingsIcon(Lapp/flux/phone/Main;Landroid/widget/FrameLayout;ZI)V
    .locals 4

    new-instance v0, Landroid/widget/ImageView;

    invoke-direct {v0, p0}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    if-eqz p2, :cond_0

    const v1, 0x7f020007

    goto :goto_0

    :cond_0
    const v1, 0x7f020006

    :goto_0
    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageResource(I)V

    invoke-virtual {v0, p3}, Landroid/widget/ImageView;->setColorFilter(I)V

    sget-object v1, Landroid/widget/ImageView$ScaleType;->FIT_CENTER:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    const/4 v1, 0x2

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImportantForAccessibility(I)V

    const/high16 v1, 0x41c00000    # 24.0f

    invoke-virtual {p0, v1}, Lapp/flux/phone/Main;->d(F)I

    move-result v1

    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;

    const/16 v3, 0x11

    invoke-direct {v2, v1, v1, v3}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    invoke-virtual {p1, v0, v2}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method static applyProfileRing(Lapp/flux/phone/Base;Landroid/widget/FrameLayout;)V
    .locals 4

    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/GradientDrawable;->setShape(I)V

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    iget-object v1, p0, Lapp/flux/phone/Base;->prefs:Landroid/content/SharedPreferences;

    const-string v2, "profileRing"

    const/4 v3, 0x2

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v1

    if-gez v1, :cond_0

    const/4 v1, 0x0

    :cond_0
    const/4 v2, 0x6

    if-le v1, v2, :cond_1

    move v1, v2

    :cond_1
    if-lez v1, :cond_2

    int-to-float v2, v1

    invoke-virtual {p0, v2}, Lapp/flux/phone/Base;->d(F)I

    move-result v2

    iget v3, p0, Lapp/flux/phone/Base;->accent:I

    invoke-virtual {v0, v2, v3}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    const/high16 v3, 0x40000000    # 2.0f

    invoke-virtual {p0, v3}, Lapp/flux/phone/Base;->d(F)I

    move-result v3

    add-int/2addr v2, v3

    invoke-virtual {p1, v2, v2, v2, v2}, Landroid/widget/FrameLayout;->setPadding(IIII)V

    goto :goto_0

    :cond_2
    const/4 v2, 0x0

    invoke-virtual {p1, v2, v2, v2, v2}, Landroid/widget/FrameLayout;->setPadding(IIII)V

    :goto_0
    invoke-virtual {p1, v0}, Landroid/widget/FrameLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    return-void
.end method

.method static mountSquishPad(Lapp/flux/phone/Base;Landroid/widget/LinearLayout;Ljava/util/function/Consumer;)V
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lapp/flux/phone/Base;",
            "Landroid/widget/LinearLayout;",
            "Ljava/util/function/Consumer<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    # Append below the caller's number field, suggestions and delete control.

    iget-object v0, p0, Lapp/flux/phone/Base;->prefs:Landroid/content/SharedPreferences;

    invoke-virtual {p0}, Lapp/flux/phone/Base;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v1

    iget v1, v1, Landroid/content/res/Configuration;->screenHeightDp:I

    invoke-static {v1}, Lapp/flux/phone/Travel;->keyHeight(I)I

    move-result v1

    const-string v2, "keySize"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    iget-object v1, p0, Lapp/flux/phone/Base;->prefs:Landroid/content/SharedPreferences;

    const-string v2, "keyGap"

    const/4 v3, 0x5

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v1

    iget-object v2, p0, Lapp/flux/phone/Base;->prefs:Landroid/content/SharedPreferences;

    const-string v3, "keyStyle"

    const/4 v4, 0x0

    invoke-interface {v2, v3, v4}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v2

    int-to-float v3, v1

    invoke-virtual {p0, v3}, Lapp/flux/phone/Base;->d(F)I

    move-result v3

    int-to-float v3, v3

    new-instance v4, Lapp/flux/phone/SquishPad;

    invoke-direct {v4, p0, p2, v3, v2}, Lapp/flux/phone/SquishPad;-><init>(Lapp/flux/phone/Base;Ljava/util/function/Consumer;FI)V

    mul-int/lit8 v0, v0, 0x4

    mul-int/lit8 v1, v1, 0x3

    add-int/2addr v0, v1

    int-to-float v0, v0

    invoke-virtual {p0, v0}, Lapp/flux/phone/Base;->d(F)I

    move-result p0

    new-instance p2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v0, -0x1

    invoke-direct {p2, v0, p0}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 p0, 0x41600000    # 14.0f

    invoke-virtual {v4}, Lapp/flux/phone/SquishPad;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    mul-float/2addr p0, v0

    invoke-static {p0}, Ljava/lang/Math;->round(F)I

    move-result p0

    iput p0, p2, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    invoke-virtual {p1, v4, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method static styleLogo(Lapp/flux/phone/Base;Landroid/widget/ImageView;)V
    .locals 3

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    iget-object v0, p0, Lapp/flux/phone/Base;->prefs:Landroid/content/SharedPreferences;

    const-string v1, "headerIconThemed"

    const/4 v2, 0x1

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_0

    const v0, 0x7f020003

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setImageResource(I)V

    iget p0, p0, Lapp/flux/phone/Base;->accent:I

    invoke-virtual {p1, p0}, Landroid/widget/ImageView;->setColorFilter(I)V

    goto :goto_0

    :cond_0
    const v0, 0x7f020000

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setImageResource(I)V

    invoke-virtual {p1}, Landroid/widget/ImageView;->clearColorFilter()V

    :goto_0
    return-void
.end method
