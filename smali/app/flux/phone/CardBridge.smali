.class final Lapp/flux/phone/CardBridge;
.super Ljava/lang/Object;
.source "CardBridge.java"


# direct methods
.method private constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static mountFavorites(Lapp/flux/phone/Main;Landroid/widget/LinearLayout;)Z
    .locals 14

    invoke-virtual {p0}, Lapp/flux/phone/Main;->favorites()Ljava/util/List;

    move-result-object v0

    if-eqz v0, :cond_empty

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_has

    :cond_empty
    const/4 v0, 0x0

    return v0

    :cond_has
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    new-instance v5, Ljava/util/HashSet;

    invoke-direct {v5}, Ljava/util/HashSet;-><init>()V

    iget-object v6, p0, Lapp/flux/phone/Main;->prefs:Landroid/content/SharedPreferences;

    const-string v7, "firstOnly"

    const/4 v8, 0x0

    invoke-interface {v6, v7, v8}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v6

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_loop
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_build

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lapp/flux/phone/Main$P;

    iget-wide v9, v7, Lapp/flux/phone/Main$P;->id:J

    invoke-static {v9, v10}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v9

    invoke-virtual {v5, v9}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_loop

    iget-object v9, v7, Lapp/flux/phone/Main$P;->name:Ljava/lang/String;

    if-nez v9, :cond_nn

    const-string v9, ""

    :cond_nn
    if-eqz v6, :cond_fullname

    invoke-virtual {v9}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v10

    const-string v11, "\\s+"

    const/4 v12, 0x2

    invoke-virtual {v10, v11, v12}, Ljava/lang/String;->split(Ljava/lang/String;I)[Ljava/lang/String;

    move-result-object v10

    aget-object v9, v10, v8

    :cond_fullname
    invoke-virtual {v1, v9}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    invoke-virtual {p0, v7}, Lapp/flux/phone/Main;->pictureFor(Lapp/flux/phone/Main$P;)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v2, v9}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    new-instance v9, Lapp/flux/phone/FavCallRun;

    iget-object v10, v7, Lapp/flux/phone/Main$P;->num:Ljava/lang/String;

    invoke-direct {v9, p0, v10}, Lapp/flux/phone/FavCallRun;-><init>(Lapp/flux/phone/Main;Ljava/lang/String;)V

    invoke-virtual {v3, v9}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    new-instance v9, Lapp/flux/phone/FavOptRun;

    invoke-direct {v9, p0, v7}, Lapp/flux/phone/FavOptRun;-><init>(Lapp/flux/phone/Main;Lapp/flux/phone/Main$P;)V

    invoke-virtual {v4, v9}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    invoke-virtual {v5}, Ljava/util/HashSet;->size()I

    move-result v7

    const/16 v9, 0x14

    if-ne v7, v9, :cond_loop

    :cond_build
    invoke-virtual {v1}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_go

    const/4 v0, 0x0

    return v0

    :cond_go
    iget-object v0, p0, Lapp/flux/phone/Main;->prefs:Landroid/content/SharedPreferences;

    const-string v5, "stats"

    const/4 v6, 0x0

    invoke-interface {v0, v5, v6}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v5

    if-eqz v5, :cond_no_top_stats

    const-string v5, "statsTop"

    invoke-interface {v0, v5, v6}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v5

    if-eqz v5, :cond_no_top_stats

    iget-object v5, p0, Lapp/flux/phone/Main;->history:Ljava/util/List;

    invoke-static {p0, p1, v5}, Lapp/flux/phone/CardBridge;->mountStats(Lapp/flux/phone/Main;Landroid/widget/LinearLayout;Ljava/util/List;)V

    :cond_no_top_stats
    iget-object v5, p0, Lapp/flux/phone/Main;->bold:Landroid/graphics/Typeface;

    iget-object v6, p0, Lapp/flux/phone/Main;->icons:Landroid/graphics/Typeface;

    iget v7, p0, Lapp/flux/phone/Main;->BG:I

    iget v8, p0, Lapp/flux/phone/Main;->CARD:I

    iget v9, p0, Lapp/flux/phone/Main;->FG:I

    iget v10, p0, Lapp/flux/phone/Main;->accent:I

    iget v11, p0, Lapp/flux/phone/Main;->onAccent:I

    move-object v0, p0

    invoke-static/range {v0 .. v11}, Lapp/flux/phone/FluxCards;->buildFavoritesCarousel(Landroid/app/Activity;Ljava/util/List;Ljava/util/List;Ljava/util/List;Ljava/util/List;Landroid/graphics/Typeface;Landroid/graphics/Typeface;IIIII)Landroid/view/View;

    move-result-object v0

    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v2, -0x1

    const/4 v3, -0x2

    invoke-direct {v1, v2, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p1, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const/16 v0, 0xc

    invoke-virtual {p0, p1, v0}, Lapp/flux/phone/Main;->gap(Landroid/widget/LinearLayout;I)V

    const/4 v0, 0x1

    return v0
.end method

.method static mountStats(Lapp/flux/phone/Main;Landroid/widget/LinearLayout;Ljava/util/List;)V
    .locals 14
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lapp/flux/phone/Main;",
            "Landroid/widget/LinearLayout;",
            "Ljava/util/List<",
            "Lapp/flux/phone/Main$P;",
            ">;)V"
        }
    .end annotation

    move-object/from16 v0, p2

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    const/4 v2, 0x0

    const-wide/16 v3, 0x0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v7

    :goto_0
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_done

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lapp/flux/phone/Main$P;

    iget-wide v5, v0, Lapp/flux/phone/Main$P;->duration:J

    add-long/2addr v3, v5

    iget v0, v0, Lapp/flux/phone/Main$P;->type:I

    const/4 v5, 0x3

    if-ne v0, v5, :cond_goto0

    add-int/lit8 v2, v2, 0x1

    :cond_goto0
    goto :goto_0

    :cond_done
    iget-object v5, p0, Lapp/flux/phone/Main;->bold:Landroid/graphics/Typeface;

    iget-object v6, p0, Lapp/flux/phone/Main;->regular:Landroid/graphics/Typeface;

    iget v7, p0, Lapp/flux/phone/Main;->CARD:I

    iget v8, p0, Lapp/flux/phone/Main;->SOFT:I

    iget v9, p0, Lapp/flux/phone/Main;->FG:I

    iget v10, p0, Lapp/flux/phone/Main;->DIM:I

    iget v11, p0, Lapp/flux/phone/Main;->accent:I

    iget v12, p0, Lapp/flux/phone/Main;->onAccent:I

    new-instance v13, Lapp/flux/phone/StatsOpenRun;

    invoke-direct {v13, p0}, Lapp/flux/phone/StatsOpenRun;-><init>(Lapp/flux/phone/Main;)V

    move-object v0, p0

    invoke-static/range {v0 .. v13}, Lapp/flux/phone/FluxCards;->buildStatsTabs(Landroid/app/Activity;IIJLandroid/graphics/Typeface;Landroid/graphics/Typeface;IIIIIILjava/lang/Runnable;)Landroid/view/View;

    move-result-object v0

    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v2, -0x1

    const/4 v3, -0x2

    invoke-direct {v1, v2, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p1, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const/16 v0, 0xa

    invoke-virtual {p0, p1, v0}, Lapp/flux/phone/Main;->gap(Landroid/widget/LinearLayout;I)V

    return-void
.end method
