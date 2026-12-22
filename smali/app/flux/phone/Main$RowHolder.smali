.class Lapp/flux/phone/Main$RowHolder;
.super Ljava/lang/Object;
.source "Main.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lapp/flux/phone/Main;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "RowHolder"
.end annotation


# instance fields
.field final actionHeight:I

.field appIcon:Landroid/widget/ImageView;

.field avatarDp:I

.field body:Landroid/widget/LinearLayout;

.field call:Landroid/widget/TextView;

.field final corners:[F

.field counts:Landroid/widget/LinearLayout;

.field direction:Landroid/widget/TextView;

.field firstAction:Landroid/widget/LinearLayout;

.field firstGlyph:Landroid/widget/TextView;

.field firstLabel:Landroid/widget/TextView;

.field fraction:F

.field header:Landroid/widget/TextView;

.field info:Landroid/widget/TextView;

.field item:Lapp/flux/phone/Main$P;

.field labels:Landroid/widget/LinearLayout;

.field lastAction:Landroid/widget/LinearLayout;

.field lastCounts:Lapp/flux/phone/Recents$Counts;

.field lastGlyph:Landroid/widget/TextView;

.field lastLabel:Landroid/widget/TextView;

.field lastName:Ljava/lang/String;

.field lastPhoto:Ljava/lang/String;

.field lastRevision:I

.field lastSeed:I

.field lastShape:I

.field line:Landroid/widget/LinearLayout;

.field motion:Landroid/animation/ValueAnimator;

.field name:Landroid/widget/TextView;

.field opening:Z

.field photo:Landroid/widget/FrameLayout;

.field quick:Landroid/widget/LinearLayout;

.field recIcon:Landroid/widget/TextView;

.field reveal:Landroid/widget/FrameLayout;

.field rowSurface:Landroid/graphics/drawable/GradientDrawable;

.field final stripCorners:[F

.field stripSurface:Landroid/graphics/drawable/GradientDrawable;

.field summary:Landroid/widget/TextView;

.field swipe:Lapp/flux/phone/Main$Swipe;

.field final synthetic this$0:Lapp/flux/phone/Main;

.field wrap:Landroid/widget/LinearLayout;


# direct methods
.method constructor <init>(Lapp/flux/phone/Main;)V
    .locals 12

    .line 2390
    iput-object p1, p0, Lapp/flux/phone/Main$RowHolder;->this$0:Lapp/flux/phone/Main;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2212
    invoke-virtual {p1}, Lapp/flux/phone/Main;->col()Landroid/widget/LinearLayout;

    move-result-object v0

    iput-object v0, p0, Lapp/flux/phone/Main$RowHolder;->wrap:Landroid/widget/LinearLayout;

    .line 2219
    const/4 v0, -0x1

    iput v0, p0, Lapp/flux/phone/Main$RowHolder;->lastShape:I

    .line 2255
    const/16 v1, 0xfc

    iput v1, p0, Lapp/flux/phone/Main$RowHolder;->actionHeight:I

    .line 2335
    iget-object v1, p1, Lapp/flux/phone/Main;->prefs:Landroid/content/SharedPreferences;

    const-string v2, "rowStyle"

    const/4 v3, 0x0

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v1

    const/16 v4, 0x28

    const/4 v5, 0x2

    if-ne v1, v5, :cond_0

    move v1, v4

    goto :goto_0

    :cond_0
    const/16 v1, 0x36

    const/16 v6, 0x2a

    const-string v7, "avatar"

    invoke-virtual {p1, v7, v1, v6}, Lapp/flux/phone/Main;->dim(Ljava/lang/String;II)I

    move-result v1

    :goto_0
    iput v1, p0, Lapp/flux/phone/Main$RowHolder;->avatarDp:I

    .line 2341
    iget v1, p1, Lapp/flux/phone/Main;->CARD:I

    const/4 v6, 0x0

    invoke-virtual {p1, v1, v6}, Lapp/flux/phone/Main;->shape(IF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v1

    iput-object v1, p0, Lapp/flux/phone/Main$RowHolder;->rowSurface:Landroid/graphics/drawable/GradientDrawable;

    .line 2342
    iget v1, p1, Lapp/flux/phone/Main;->CARD:I

    invoke-virtual {p1, v1, v6}, Lapp/flux/phone/Main;->shape(IF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v1

    iput-object v1, p0, Lapp/flux/phone/Main$RowHolder;->stripSurface:Landroid/graphics/drawable/GradientDrawable;

    .line 2343
    const/16 v1, 0x8

    new-array v6, v1, [F

    iput-object v6, p0, Lapp/flux/phone/Main$RowHolder;->corners:[F

    new-array v6, v1, [F

    iput-object v6, p0, Lapp/flux/phone/Main$RowHolder;->stripCorners:[F

    .line 2391
    iget-object v6, p0, Lapp/flux/phone/Main$RowHolder;->wrap:Landroid/widget/LinearLayout;

    invoke-virtual {v6, p0}, Landroid/widget/LinearLayout;->setTag(Ljava/lang/Object;)V

    .line 2392
    iget-object v6, p0, Lapp/flux/phone/Main$RowHolder;->wrap:Landroid/widget/LinearLayout;

    const/16 v7, 0x15

    iget v8, p1, Lapp/flux/phone/Main;->FG:I

    const-string v9, ""

    invoke-virtual {p1, v9, v7, v8}, Lapp/flux/phone/Main;->left(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v7

    const/16 v8, 0x30

    invoke-virtual {p1, v6, v7, v0, v8}, Lapp/flux/phone/Main;->put(Landroid/widget/LinearLayout;Landroid/view/View;II)Landroid/view/View;

    move-result-object v6

    check-cast v6, Landroid/widget/TextView;

    iput-object v6, p0, Lapp/flux/phone/Main$RowHolder;->header:Landroid/widget/TextView;

    .line 2393
    iget-object v6, p0, Lapp/flux/phone/Main$RowHolder;->header:Landroid/widget/TextView;

    invoke-virtual {p1, v6, v1, v3}, Lapp/flux/phone/Main;->pad(Landroid/view/View;II)V

    .line 2394
    nop

    .line 2395
    nop

    .line 2396
    iget-object v6, p0, Lapp/flux/phone/Main$RowHolder;->wrap:Landroid/widget/LinearLayout;

    .line 2397
    new-instance v7, Lapp/flux/phone/Main$Swipe;

    invoke-direct {v7, p1, p0}, Lapp/flux/phone/Main$Swipe;-><init>(Lapp/flux/phone/Main;Lapp/flux/phone/Main$RowHolder;)V

    .line 2398
    nop

    .line 2399
    iget-object v8, p1, Lapp/flux/phone/Main;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v8, v2, v3}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v8

    if-ne v8, v5, :cond_1

    const/16 v8, 0x3e

    goto :goto_1

    :cond_1
    const/16 v8, 0x4c

    const/16 v10, 0x40

    const-string v11, "height"

    invoke-virtual {p1, v11, v8, v10}, Lapp/flux/phone/Main;->dim(Ljava/lang/String;II)I

    move-result v8

    .line 2395
    :goto_1
    invoke-virtual {p1, v6, v7, v0, v8}, Lapp/flux/phone/Main;->put(Landroid/widget/LinearLayout;Landroid/view/View;II)Landroid/view/View;

    move-result-object v6

    check-cast v6, Lapp/flux/phone/Main$Swipe;

    .line 2394
    iput-object v6, p0, Lapp/flux/phone/Main$RowHolder;->swipe:Lapp/flux/phone/Main$Swipe;

    .line 2400
    invoke-virtual {p1}, Lapp/flux/phone/Main;->row()Landroid/widget/LinearLayout;

    move-result-object v6

    iput-object v6, p0, Lapp/flux/phone/Main$RowHolder;->body:Landroid/widget/LinearLayout;

    .line 2401
    iget-object v6, p0, Lapp/flux/phone/Main$RowHolder;->swipe:Lapp/flux/phone/Main$Swipe;

    iget-object v7, p0, Lapp/flux/phone/Main$RowHolder;->body:Landroid/widget/LinearLayout;

    iput-object v7, v6, Lapp/flux/phone/Main$Swipe;->face:Landroid/view/View;

    .line 2402
    iget-object v6, p0, Lapp/flux/phone/Main$RowHolder;->swipe:Lapp/flux/phone/Main$Swipe;

    iget-object v7, p0, Lapp/flux/phone/Main$RowHolder;->body:Landroid/widget/LinearLayout;

    new-instance v8, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v8, v0, v0}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v6, v7, v8}, Lapp/flux/phone/Main$Swipe;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 2403
    iget-object v6, p0, Lapp/flux/phone/Main$RowHolder;->body:Landroid/widget/LinearLayout;

    const/16 v7, 0xd

    invoke-virtual {p1, v6, v7, v3}, Lapp/flux/phone/Main;->pad(Landroid/view/View;II)V

    .line 2404
    iget-object v6, p0, Lapp/flux/phone/Main$RowHolder;->body:Landroid/widget/LinearLayout;

    iget-object v8, p0, Lapp/flux/phone/Main$RowHolder;->rowSurface:Landroid/graphics/drawable/GradientDrawable;

    invoke-virtual {v6, v8}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 2405
    iget-object v6, p0, Lapp/flux/phone/Main$RowHolder;->wrap:Landroid/widget/LinearLayout;

    new-instance v8, Landroid/widget/FrameLayout;

    invoke-direct {v8, p1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    const/4 v10, 0x1

    invoke-virtual {p1, v6, v8, v0, v10}, Lapp/flux/phone/Main;->put(Landroid/widget/LinearLayout;Landroid/view/View;II)Landroid/view/View;

    move-result-object v6

    check-cast v6, Landroid/widget/FrameLayout;

    iput-object v6, p0, Lapp/flux/phone/Main$RowHolder;->reveal:Landroid/widget/FrameLayout;

    .line 2406
    iget-object v6, p0, Lapp/flux/phone/Main$RowHolder;->reveal:Landroid/widget/FrameLayout;

    iget-object v8, p0, Lapp/flux/phone/Main$RowHolder;->stripSurface:Landroid/graphics/drawable/GradientDrawable;

    invoke-virtual {v6, v8}, Landroid/widget/FrameLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 2407
    invoke-virtual {p1}, Lapp/flux/phone/Main;->col()Landroid/widget/LinearLayout;

    move-result-object v6

    iput-object v6, p0, Lapp/flux/phone/Main$RowHolder;->quick:Landroid/widget/LinearLayout;

    .line 2408
    iget-object v6, p0, Lapp/flux/phone/Main$RowHolder;->quick:Landroid/widget/LinearLayout;

    invoke-virtual {p1, v6, v7, v3}, Lapp/flux/phone/Main;->pad(Landroid/view/View;II)V

    .line 2409
    iget-object v6, p0, Lapp/flux/phone/Main$RowHolder;->reveal:Landroid/widget/FrameLayout;

    iget-object v7, p0, Lapp/flux/phone/Main$RowHolder;->quick:Landroid/widget/LinearLayout;

    new-instance v8, Landroid/widget/FrameLayout$LayoutParams;

    const/high16 v11, 0x437c0000    # 252.0f

    invoke-virtual {p1, v11}, Lapp/flux/phone/Main;->d(F)I

    move-result v11

    invoke-direct {v8, v0, v11}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v6, v7, v8}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 2410
    iget-object v6, p0, Lapp/flux/phone/Main$RowHolder;->quick:Landroid/widget/LinearLayout;

    iget v7, p1, Lapp/flux/phone/Main;->DIM:I

    const/16 v8, 0xe

    invoke-virtual {p1, v9, v8, v7}, Lapp/flux/phone/Main;->left(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v7

    invoke-virtual {p1, v6, v7, v0, v4}, Lapp/flux/phone/Main;->put(Landroid/widget/LinearLayout;Landroid/view/View;II)Landroid/view/View;

    move-result-object v4

    check-cast v4, Landroid/widget/TextView;

    iput-object v4, p0, Lapp/flux/phone/Main$RowHolder;->summary:Landroid/widget/TextView;

    .line 2411
    iget-object v4, p0, Lapp/flux/phone/Main$RowHolder;->summary:Landroid/widget/TextView;

    const/4 v6, 0x6

    invoke-virtual {p1, v4, v6, v3}, Lapp/flux/phone/Main;->pad(Landroid/view/View;II)V

    .line 2412
    nop

    .line 2413
    nop

    .line 2414
    nop

    .line 2415
    nop

    .line 2416
    new-instance v4, Lapp/flux/phone/Main$RowHolder$$ExternalSyntheticLambda3;

    invoke-direct {v4, p0}, Lapp/flux/phone/Main$RowHolder$$ExternalSyntheticLambda3;-><init>(Lapp/flux/phone/Main$RowHolder;)V

    .line 2420
    nop

    .line 2413
    const v6, 0xe7fe

    const-string v7, "Add contact"

    invoke-virtual {p0, v6, v7, v4, v3}, Lapp/flux/phone/Main$RowHolder;->action(ILjava/lang/String;Ljava/lang/Runnable;I)Landroid/widget/LinearLayout;

    move-result-object v4

    .line 2412
    iput-object v4, p0, Lapp/flux/phone/Main$RowHolder;->firstAction:Landroid/widget/LinearLayout;

    .line 2421
    iget-object v4, p0, Lapp/flux/phone/Main$RowHolder;->firstAction:Landroid/widget/LinearLayout;

    invoke-virtual {v4, v3}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v4

    check-cast v4, Landroid/widget/TextView;

    iput-object v4, p0, Lapp/flux/phone/Main$RowHolder;->firstGlyph:Landroid/widget/TextView;

    .line 2422
    iget-object v4, p0, Lapp/flux/phone/Main$RowHolder;->firstAction:Landroid/widget/LinearLayout;

    invoke-virtual {v4, v5}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v4

    check-cast v4, Landroid/widget/TextView;

    iput-object v4, p0, Lapp/flux/phone/Main$RowHolder;->firstLabel:Landroid/widget/TextView;

    .line 2423
    new-instance v4, Lapp/flux/phone/Main$RowHolder$$ExternalSyntheticLambda4;

    invoke-direct {v4, p0}, Lapp/flux/phone/Main$RowHolder$$ExternalSyntheticLambda4;-><init>(Lapp/flux/phone/Main$RowHolder;)V

    const v6, 0xe0c9

    const-string v7, "Message"

    invoke-virtual {p0, v6, v7, v4, v10}, Lapp/flux/phone/Main$RowHolder;->action(ILjava/lang/String;Ljava/lang/Runnable;I)Landroid/widget/LinearLayout;

    .line 2424
    new-instance v4, Lapp/flux/phone/Main$RowHolder$$ExternalSyntheticLambda5;

    invoke-direct {v4, p0}, Lapp/flux/phone/Main$RowHolder$$ExternalSyntheticLambda5;-><init>(Lapp/flux/phone/Main$RowHolder;)V

    const v6, 0xe889

    const-string v7, "History"

    invoke-virtual {p0, v6, v7, v4, v5}, Lapp/flux/phone/Main$RowHolder;->action(ILjava/lang/String;Ljava/lang/Runnable;I)Landroid/widget/LinearLayout;

    .line 2425
    nop

    .line 2426
    nop

    .line 2427
    nop

    .line 2428
    nop

    .line 2429
    new-instance v4, Lapp/flux/phone/Main$RowHolder$$ExternalSyntheticLambda6;

    invoke-direct {v4, p0}, Lapp/flux/phone/Main$RowHolder$$ExternalSyntheticLambda6;-><init>(Lapp/flux/phone/Main$RowHolder;)V

    .line 2433
    nop

    .line 2426
    const v6, 0xe8b6

    const-string v7, "Lookup"

    const/4 v11, 0x3

    invoke-virtual {p0, v6, v7, v4, v11}, Lapp/flux/phone/Main$RowHolder;->action(ILjava/lang/String;Ljava/lang/Runnable;I)Landroid/widget/LinearLayout;

    move-result-object v4

    .line 2425
    iput-object v4, p0, Lapp/flux/phone/Main$RowHolder;->lastAction:Landroid/widget/LinearLayout;

    .line 2434
    iget-object v4, p0, Lapp/flux/phone/Main$RowHolder;->lastAction:Landroid/widget/LinearLayout;

    invoke-virtual {v4, v3}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v4

    check-cast v4, Landroid/widget/TextView;

    iput-object v4, p0, Lapp/flux/phone/Main$RowHolder;->lastGlyph:Landroid/widget/TextView;

    .line 2435
    iget-object v4, p0, Lapp/flux/phone/Main$RowHolder;->lastAction:Landroid/widget/LinearLayout;

    invoke-virtual {v4, v5}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v4

    check-cast v4, Landroid/widget/TextView;

    iput-object v4, p0, Lapp/flux/phone/Main$RowHolder;->lastLabel:Landroid/widget/TextView;

    .line 2436
    iget-object v4, p0, Lapp/flux/phone/Main$RowHolder;->wrap:Landroid/widget/LinearLayout;

    iget-object v6, p1, Lapp/flux/phone/Main;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v6, v2, v3}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v2

    if-ne v2, v10, :cond_2

    goto :goto_2

    :cond_2
    const-string v1, "space"

    invoke-virtual {p1, v1, v5, v10}, Lapp/flux/phone/Main;->dim(Ljava/lang/String;II)I

    move-result v1

    :goto_2
    invoke-virtual {p1, v4, v1}, Lapp/flux/phone/Main;->gap(Landroid/widget/LinearLayout;I)V

    .line 2437
    iget-object v1, p0, Lapp/flux/phone/Main$RowHolder;->body:Landroid/widget/LinearLayout;

    new-instance v2, Landroid/widget/FrameLayout;

    invoke-direct {v2, p1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    iget v4, p0, Lapp/flux/phone/Main$RowHolder;->avatarDp:I

    iget v5, p0, Lapp/flux/phone/Main$RowHolder;->avatarDp:I

    invoke-virtual {p1, v1, v2, v4, v5}, Lapp/flux/phone/Main;->put(Landroid/widget/LinearLayout;Landroid/view/View;II)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/FrameLayout;

    iput-object v1, p0, Lapp/flux/phone/Main$RowHolder;->photo:Landroid/widget/FrameLayout;

    .line 2438
    iget-object v1, p0, Lapp/flux/phone/Main$RowHolder;->body:Landroid/widget/LinearLayout;

    invoke-virtual {p1, v1, v8}, Lapp/flux/phone/Main;->gap(Landroid/widget/LinearLayout;I)V

    .line 2439
    iget-object v1, p0, Lapp/flux/phone/Main$RowHolder;->body:Landroid/widget/LinearLayout;

    invoke-virtual {p1}, Lapp/flux/phone/Main;->col()Landroid/widget/LinearLayout;

    move-result-object v2

    const/4 v4, -0x2

    invoke-virtual {p1, v1, v2, v3, v4}, Lapp/flux/phone/Main;->put(Landroid/widget/LinearLayout;Landroid/view/View;II)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/LinearLayout;

    iput-object v1, p0, Lapp/flux/phone/Main$RowHolder;->labels:Landroid/widget/LinearLayout;

    .line 2440
    iget-object v1, p0, Lapp/flux/phone/Main$RowHolder;->labels:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v11}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 2441
    iget-object v1, p0, Lapp/flux/phone/Main$RowHolder;->labels:Landroid/widget/LinearLayout;

    invoke-virtual {p1}, Lapp/flux/phone/Main;->row()Landroid/widget/LinearLayout;

    move-result-object v2

    const/16 v5, 0x1c

    invoke-virtual {p1, v1, v2, v0, v5}, Lapp/flux/phone/Main;->put(Landroid/widget/LinearLayout;Landroid/view/View;II)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/LinearLayout;

    iput-object v1, p0, Lapp/flux/phone/Main$RowHolder;->line:Landroid/widget/LinearLayout;

    .line 2442
    iget-object v1, p0, Lapp/flux/phone/Main$RowHolder;->line:Landroid/widget/LinearLayout;

    const/16 v2, 0x13

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 2443
    iget-object v1, p0, Lapp/flux/phone/Main$RowHolder;->line:Landroid/widget/LinearLayout;

    iget v5, p1, Lapp/flux/phone/Main;->FG:I

    invoke-virtual {p1, v9, v2, v5}, Lapp/flux/phone/Main;->left(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v2

    invoke-virtual {p1, v1, v2, v4, v0}, Lapp/flux/phone/Main;->put(Landroid/widget/LinearLayout;Landroid/view/View;II)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    iput-object v1, p0, Lapp/flux/phone/Main$RowHolder;->name:Landroid/widget/TextView;

    .line 2444
    iget-object v1, p0, Lapp/flux/phone/Main$RowHolder;->line:Landroid/widget/LinearLayout;

    new-instance v2, Landroid/widget/ImageView;

    invoke-direct {v2, p1}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    const/16 v5, 0x12

    const/16 v6, 0x18

    invoke-virtual {p1, v1, v2, v6, v5}, Lapp/flux/phone/Main;->put(Landroid/widget/LinearLayout;Landroid/view/View;II)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/ImageView;

    iput-object v1, p0, Lapp/flux/phone/Main$RowHolder;->appIcon:Landroid/widget/ImageView;

    .line 2445
    iget-object v1, p0, Lapp/flux/phone/Main$RowHolder;->appIcon:Landroid/widget/ImageView;

    const/high16 v2, 0x40c00000    # 6.0f

    invoke-virtual {p1, v2}, Lapp/flux/phone/Main;->d(F)I

    move-result v2

    invoke-virtual {v1, v2, v3, v3, v3}, Landroid/widget/ImageView;->setPadding(IIII)V

    .line 2446
    iget-object v1, p0, Lapp/flux/phone/Main$RowHolder;->line:Landroid/widget/LinearLayout;

    invoke-virtual {p1}, Lapp/flux/phone/Main;->row()Landroid/widget/LinearLayout;

    move-result-object v2

    invoke-virtual {p1, v1, v2, v4, v0}, Lapp/flux/phone/Main;->put(Landroid/widget/LinearLayout;Landroid/view/View;II)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/LinearLayout;

    iput-object v1, p0, Lapp/flux/phone/Main$RowHolder;->counts:Landroid/widget/LinearLayout;

    .line 2447
    iget-object v1, p0, Lapp/flux/phone/Main$RowHolder;->labels:Landroid/widget/LinearLayout;

    invoke-virtual {p1}, Lapp/flux/phone/Main;->row()Landroid/widget/LinearLayout;

    move-result-object v2

    invoke-virtual {p1, v1, v2, v0, v6}, Lapp/flux/phone/Main;->put(Landroid/widget/LinearLayout;Landroid/view/View;II)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/LinearLayout;

    .line 2448
    const v2, 0xe0b5

    iget v4, p1, Lapp/flux/phone/Main;->DIM:I

    const/16 v5, 0x11

    invoke-virtual {p1, v2, v5, v4}, Lapp/flux/phone/Main;->icon(III)Landroid/widget/TextView;

    move-result-object v2

    const/16 v4, 0x16

    invoke-virtual {p1, v1, v2, v4, v0}, Lapp/flux/phone/Main;->put(Landroid/widget/LinearLayout;Landroid/view/View;II)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/TextView;

    iput-object v2, p0, Lapp/flux/phone/Main$RowHolder;->direction:Landroid/widget/TextView;

    .line 2449
    const/16 v2, 0xf

    iget v6, p1, Lapp/flux/phone/Main;->DIM:I

    invoke-virtual {p1, v9, v2, v6}, Lapp/flux/phone/Main;->left(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v2

    invoke-virtual {p1, v1, v2, v3, v0}, Lapp/flux/phone/Main;->put(Landroid/widget/LinearLayout;Landroid/view/View;II)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/TextView;

    iput-object v2, p0, Lapp/flux/phone/Main$RowHolder;->info:Landroid/widget/TextView;

    .line 2450
    const v2, 0xe1b8

    iget v3, p1, Lapp/flux/phone/Main;->accent:I

    invoke-virtual {p1, v2, v5, v3}, Lapp/flux/phone/Main;->icon(III)Landroid/widget/TextView;

    move-result-object v2

    invoke-virtual {p1, v1, v2, v4, v0}, Lapp/flux/phone/Main;->put(Landroid/widget/LinearLayout;Landroid/view/View;II)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lapp/flux/phone/Main$RowHolder;->recIcon:Landroid/widget/TextView;

    .line 2451
    iget-object v0, p0, Lapp/flux/phone/Main$RowHolder;->recIcon:Landroid/widget/TextView;

    const-string v1, "Recordings for this number"

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 2452
    iget-object v0, p0, Lapp/flux/phone/Main$RowHolder;->info:Landroid/widget/TextView;

    iget-object v1, p1, Lapp/flux/phone/Main;->regular:Landroid/graphics/Typeface;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 2453
    nop

    .line 2454
    nop

    .line 2455
    iget-object v0, p0, Lapp/flux/phone/Main$RowHolder;->body:Landroid/widget/LinearLayout;

    .line 2456
    nop

    .line 2457
    nop

    .line 2458
    nop

    .line 2459
    iget v1, p1, Lapp/flux/phone/Main;->accent:I

    .line 2460
    new-instance v2, Lapp/flux/phone/Main$RowHolder$$ExternalSyntheticLambda7;

    invoke-direct {v2, p0}, Lapp/flux/phone/Main$RowHolder$$ExternalSyntheticLambda7;-><init>(Lapp/flux/phone/Main$RowHolder;)V

    .line 2456
    const v3, 0xe0b0

    const-string v4, "Call"

    invoke-virtual {p1, v3, v4, v1, v2}, Lapp/flux/phone/Main;->btn(ILjava/lang/String;ILjava/lang/Runnable;)Landroid/widget/TextView;

    move-result-object v1

    .line 2464
    nop

    .line 2465
    nop

    .line 2454
    const/16 v2, 0x2e

    const/16 v3, 0x32

    invoke-virtual {p1, v0, v1, v2, v3}, Lapp/flux/phone/Main;->put(Landroid/widget/LinearLayout;Landroid/view/View;II)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    .line 2453
    iput-object p1, p0, Lapp/flux/phone/Main$RowHolder;->call:Landroid/widget/TextView;

    .line 2466
    iget-object p1, p0, Lapp/flux/phone/Main$RowHolder;->body:Landroid/widget/LinearLayout;

    .line 2467
    new-instance v0, Lapp/flux/phone/Main$RowHolder$$ExternalSyntheticLambda8;

    invoke-direct {v0, p0}, Lapp/flux/phone/Main$RowHolder$$ExternalSyntheticLambda8;-><init>(Lapp/flux/phone/Main$RowHolder;)V

    .line 2466
    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 2490
    iget-object p1, p0, Lapp/flux/phone/Main$RowHolder;->body:Landroid/widget/LinearLayout;

    .line 2491
    new-instance v0, Lapp/flux/phone/Main$RowHolder$$ExternalSyntheticLambda9;

    invoke-direct {v0, p0}, Lapp/flux/phone/Main$RowHolder$$ExternalSyntheticLambda9;-><init>(Lapp/flux/phone/Main$RowHolder;)V

    .line 2490
    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V

    .line 2495
    return-void
.end method


# virtual methods
.method action(ILjava/lang/String;Ljava/lang/Runnable;I)Landroid/widget/LinearLayout;
    .locals 10

    .line 2258
    iget-object v0, p0, Lapp/flux/phone/Main$RowHolder;->this$0:Lapp/flux/phone/Main;

    iget-object v1, p0, Lapp/flux/phone/Main$RowHolder;->quick:Landroid/widget/LinearLayout;

    iget-object v2, p0, Lapp/flux/phone/Main$RowHolder;->this$0:Lapp/flux/phone/Main;

    invoke-virtual {v2}, Lapp/flux/phone/Main;->row()Landroid/widget/LinearLayout;

    move-result-object v2

    const/16 v3, 0x30

    const/4 v4, -0x1

    invoke-virtual {v0, v1, v2, v4, v3}, Lapp/flux/phone/Main;->put(Landroid/widget/LinearLayout;Landroid/view/View;II)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    .line 2259
    iget-object v1, p0, Lapp/flux/phone/Main$RowHolder;->this$0:Lapp/flux/phone/Main;

    iget-object v2, p0, Lapp/flux/phone/Main$RowHolder;->this$0:Lapp/flux/phone/Main;

    iget v2, v2, Lapp/flux/phone/Main;->BG:I

    const/4 v3, 0x0

    invoke-virtual {v1, v2, v3}, Lapp/flux/phone/Main;->shape(IF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v1

    .line 2260
    iget-object v2, p0, Lapp/flux/phone/Main$RowHolder;->this$0:Lapp/flux/phone/Main;

    const/16 v3, 0x14

    const/4 v5, 0x4

    if-nez p4, :cond_0

    move v6, v3

    goto :goto_0

    :cond_0
    move v6, v5

    :goto_0
    int-to-float v6, v6

    invoke-virtual {v2, v6}, Lapp/flux/phone/Main;->d(F)I

    move-result v2

    int-to-float v2, v2

    iget-object v6, p0, Lapp/flux/phone/Main$RowHolder;->this$0:Lapp/flux/phone/Main;

    const/4 v7, 0x3

    if-ne p4, v7, :cond_1

    goto :goto_1

    :cond_1
    move v3, v5

    :goto_1
    int-to-float v3, v3

    invoke-virtual {v6, v3}, Lapp/flux/phone/Main;->d(F)I

    move-result v3

    int-to-float v3, v3

    .line 2261
    const/16 v6, 0x8

    new-array v6, v6, [F

    const/4 v8, 0x0

    aput v2, v6, v8

    const/4 v9, 0x1

    aput v2, v6, v9

    const/4 v9, 0x2

    aput v2, v6, v9

    aput v2, v6, v7

    aput v3, v6, v5

    const/4 v2, 0x5

    aput v3, v6, v2

    const/4 v2, 0x6

    aput v3, v6, v2

    const/4 v2, 0x7

    aput v3, v6, v2

    invoke-virtual {v1, v6}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadii([F)V

    .line 2262
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 2263
    iget-object v1, p0, Lapp/flux/phone/Main$RowHolder;->this$0:Lapp/flux/phone/Main;

    const/16 v2, 0xe

    invoke-virtual {v1, v0, v2, v8}, Lapp/flux/phone/Main;->pad(Landroid/view/View;II)V

    .line 2264
    iget-object v1, p0, Lapp/flux/phone/Main$RowHolder;->this$0:Lapp/flux/phone/Main;

    iget-object v2, p0, Lapp/flux/phone/Main$RowHolder;->this$0:Lapp/flux/phone/Main;

    iget-object v3, p0, Lapp/flux/phone/Main$RowHolder;->this$0:Lapp/flux/phone/Main;

    iget v3, v3, Lapp/flux/phone/Main;->accent:I

    const/16 v5, 0x16

    invoke-virtual {v2, p1, v5, v3}, Lapp/flux/phone/Main;->icon(III)Landroid/widget/TextView;

    move-result-object p1

    const/16 v2, 0x1e

    invoke-virtual {v1, v0, p1, v2, v4}, Lapp/flux/phone/Main;->put(Landroid/widget/LinearLayout;Landroid/view/View;II)Landroid/view/View;

    .line 2265
    iget-object p1, p0, Lapp/flux/phone/Main$RowHolder;->this$0:Lapp/flux/phone/Main;

    const/16 v1, 0xc

    invoke-virtual {p1, v0, v1}, Lapp/flux/phone/Main;->gap(Landroid/widget/LinearLayout;I)V

    .line 2266
    iget-object p1, p0, Lapp/flux/phone/Main$RowHolder;->this$0:Lapp/flux/phone/Main;

    iget-object v1, p0, Lapp/flux/phone/Main$RowHolder;->this$0:Lapp/flux/phone/Main;

    iget-object v2, p0, Lapp/flux/phone/Main$RowHolder;->this$0:Lapp/flux/phone/Main;

    iget v2, v2, Lapp/flux/phone/Main;->FG:I

    const/16 v3, 0x10

    invoke-virtual {v1, p2, v3, v2}, Lapp/flux/phone/Main;->left(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object p2

    invoke-virtual {p1, v0, p2, v8, v4}, Lapp/flux/phone/Main;->put(Landroid/widget/LinearLayout;Landroid/view/View;II)Landroid/view/View;

    .line 2267
    iget-object p1, p0, Lapp/flux/phone/Main$RowHolder;->this$0:Lapp/flux/phone/Main;

    invoke-virtual {p1, v0, p3}, Lapp/flux/phone/Main;->click(Landroid/view/View;Ljava/lang/Runnable;)V

    .line 2268
    if-ge p4, v7, :cond_2

    iget-object p1, p0, Lapp/flux/phone/Main$RowHolder;->this$0:Lapp/flux/phone/Main;

    iget-object p2, p0, Lapp/flux/phone/Main$RowHolder;->quick:Landroid/widget/LinearLayout;

    invoke-virtual {p1, p2, v9}, Lapp/flux/phone/Main;->gap(Landroid/widget/LinearLayout;I)V

    .line 2269
    :cond_2
    return-object v0
.end method

.method arrangeBadges()V
    .locals 11

    .line 2225
    iget-object v0, p0, Lapp/flux/phone/Main$RowHolder;->this$0:Lapp/flux/phone/Main;

    iget-object v0, v0, Lapp/flux/phone/Main;->list:Landroid/widget/ListView;

    invoke-virtual {v0}, Landroid/widget/ListView;->getWidth()I

    move-result v0

    .line 2226
    iget-object v1, p0, Lapp/flux/phone/Main$RowHolder;->this$0:Lapp/flux/phone/Main;

    iget-object v1, v1, Lapp/flux/phone/Main;->list:Landroid/widget/ListView;

    invoke-virtual {v1}, Landroid/widget/ListView;->getPaddingLeft()I

    move-result v1

    .line 2225
    sub-int/2addr v0, v1

    .line 2227
    iget-object v1, p0, Lapp/flux/phone/Main$RowHolder;->this$0:Lapp/flux/phone/Main;

    iget-object v1, v1, Lapp/flux/phone/Main;->list:Landroid/widget/ListView;

    invoke-virtual {v1}, Landroid/widget/ListView;->getPaddingRight()I

    move-result v1

    .line 2225
    sub-int/2addr v0, v1

    .line 2228
    iget-object v1, p0, Lapp/flux/phone/Main$RowHolder;->this$0:Lapp/flux/phone/Main;

    iget v2, p0, Lapp/flux/phone/Main$RowHolder;->avatarDp:I

    add-int/lit8 v2, v2, 0x1a

    add-int/lit8 v2, v2, 0xe

    add-int/lit8 v2, v2, 0x2e

    int-to-float v2, v2

    invoke-virtual {v1, v2}, Lapp/flux/phone/Main;->d(F)I

    move-result v1

    .line 2225
    sub-int/2addr v0, v1

    .line 2224
    nop

    .line 2229
    if-gtz v0, :cond_0

    iget-object v0, p0, Lapp/flux/phone/Main$RowHolder;->this$0:Lapp/flux/phone/Main;

    const/high16 v1, 0x433e0000    # 190.0f

    invoke-virtual {v0, v1}, Lapp/flux/phone/Main;->d(F)I

    move-result v0

    .line 2230
    :cond_0
    iget-object v1, p0, Lapp/flux/phone/Main$RowHolder;->item:Lapp/flux/phone/Main$P;

    iget-object v1, v1, Lapp/flux/phone/Main$P;->app:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    const/high16 v2, 0x41c00000    # 24.0f

    if-nez v1, :cond_1

    iget-object v1, p0, Lapp/flux/phone/Main$RowHolder;->this$0:Lapp/flux/phone/Main;

    invoke-virtual {v1, v2}, Lapp/flux/phone/Main;->d(F)I

    move-result v1

    sub-int/2addr v0, v1

    .line 2231
    :cond_1
    nop

    .line 2232
    iget-object v1, p0, Lapp/flux/phone/Main$RowHolder;->name:Landroid/widget/TextView;

    invoke-virtual {v1}, Landroid/widget/TextView;->getPaint()Landroid/text/TextPaint;

    move-result-object v1

    iget-object v3, p0, Lapp/flux/phone/Main$RowHolder;->item:Lapp/flux/phone/Main$P;

    iget-object v3, v3, Lapp/flux/phone/Main$P;->name:Ljava/lang/String;

    invoke-virtual {v1, v3}, Landroid/text/TextPaint;->measureText(Ljava/lang/String;)F

    move-result v1

    float-to-double v3, v1

    invoke-static {v3, v4}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v3

    double-to-int v1, v3

    iget-object v3, p0, Lapp/flux/phone/Main$RowHolder;->this$0:Lapp/flux/phone/Main;

    const/high16 v4, 0x40400000    # 3.0f

    invoke-virtual {v3, v4}, Lapp/flux/phone/Main;->d(F)I

    move-result v3

    add-int/2addr v1, v3

    .line 2233
    iget-object v3, p0, Lapp/flux/phone/Main$RowHolder;->counts:Landroid/widget/LinearLayout;

    invoke-virtual {v3}, Landroid/widget/LinearLayout;->getVisibility()I

    move-result v3

    const/4 v4, 0x1

    const/4 v5, 0x0

    if-nez v3, :cond_3

    .line 2234
    iget-object v3, p0, Lapp/flux/phone/Main$RowHolder;->counts:Landroid/widget/LinearLayout;

    invoke-virtual {v3, v5, v5}, Landroid/widget/LinearLayout;->measure(II)V

    .line 2235
    iget-object v3, p0, Lapp/flux/phone/Main$RowHolder;->counts:Landroid/widget/LinearLayout;

    invoke-virtual {v3}, Landroid/widget/LinearLayout;->getMeasuredWidth()I

    move-result v3

    sub-int v3, v0, v3

    .line 2236
    iget-object v6, p0, Lapp/flux/phone/Main$RowHolder;->this$0:Lapp/flux/phone/Main;

    const/high16 v7, 0x42fa0000    # 125.0f

    invoke-virtual {v6, v7}, Lapp/flux/phone/Main;->d(F)I

    move-result v6

    invoke-static {v1, v6}, Ljava/lang/Math;->min(II)I

    move-result v6

    if-ge v3, v6, :cond_2

    move v6, v4

    goto :goto_0

    :cond_2
    move v6, v5

    .line 2237
    :goto_0
    if-nez v6, :cond_4

    move v0, v3

    goto :goto_1

    .line 2233
    :cond_3
    move v6, v5

    .line 2239
    :cond_4
    :goto_1
    const/4 v3, -0x2

    if-eqz v6, :cond_5

    iget-object v7, p0, Lapp/flux/phone/Main$RowHolder;->counts:Landroid/widget/LinearLayout;

    invoke-virtual {v7}, Landroid/widget/LinearLayout;->getParent()Landroid/view/ViewParent;

    move-result-object v7

    iget-object v8, p0, Lapp/flux/phone/Main$RowHolder;->line:Landroid/widget/LinearLayout;

    if-ne v7, v8, :cond_5

    .line 2240
    iget-object v7, p0, Lapp/flux/phone/Main$RowHolder;->line:Landroid/widget/LinearLayout;

    iget-object v8, p0, Lapp/flux/phone/Main$RowHolder;->counts:Landroid/widget/LinearLayout;

    invoke-virtual {v7, v8}, Landroid/widget/LinearLayout;->removeView(Landroid/view/View;)V

    .line 2241
    iget-object v7, p0, Lapp/flux/phone/Main$RowHolder;->labels:Landroid/widget/LinearLayout;

    iget-object v8, p0, Lapp/flux/phone/Main$RowHolder;->counts:Landroid/widget/LinearLayout;

    new-instance v9, Landroid/widget/LinearLayout$LayoutParams;

    iget-object v10, p0, Lapp/flux/phone/Main$RowHolder;->this$0:Lapp/flux/phone/Main;

    invoke-virtual {v10, v2}, Lapp/flux/phone/Main;->d(F)I

    move-result v2

    invoke-direct {v9, v3, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v7, v8, v4, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)V

    goto :goto_2

    .line 2242
    :cond_5
    if-nez v6, :cond_6

    iget-object v2, p0, Lapp/flux/phone/Main$RowHolder;->counts:Landroid/widget/LinearLayout;

    invoke-virtual {v2}, Landroid/widget/LinearLayout;->getParent()Landroid/view/ViewParent;

    move-result-object v2

    iget-object v4, p0, Lapp/flux/phone/Main$RowHolder;->line:Landroid/widget/LinearLayout;

    if-eq v2, v4, :cond_6

    .line 2243
    iget-object v2, p0, Lapp/flux/phone/Main$RowHolder;->labels:Landroid/widget/LinearLayout;

    iget-object v4, p0, Lapp/flux/phone/Main$RowHolder;->counts:Landroid/widget/LinearLayout;

    invoke-virtual {v2, v4}, Landroid/widget/LinearLayout;->removeView(Landroid/view/View;)V

    .line 2244
    iget-object v2, p0, Lapp/flux/phone/Main$RowHolder;->line:Landroid/widget/LinearLayout;

    iget-object v4, p0, Lapp/flux/phone/Main$RowHolder;->counts:Landroid/widget/LinearLayout;

    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v8, -0x1

    invoke-direct {v7, v3, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v4, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    goto :goto_3

    .line 2242
    :cond_6
    :goto_2
    nop

    .line 2246
    :goto_3
    iget-object v2, p0, Lapp/flux/phone/Main$RowHolder;->name:Landroid/widget/TextView;

    invoke-virtual {v2}, Landroid/widget/TextView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v2

    iget-object v3, p0, Lapp/flux/phone/Main$RowHolder;->this$0:Lapp/flux/phone/Main;

    const/high16 v4, 0x42000000    # 32.0f

    invoke-virtual {v3, v4}, Lapp/flux/phone/Main;->d(F)I

    move-result v3

    invoke-static {v1, v0}, Ljava/lang/Math;->min(II)I

    move-result v0

    invoke-static {v3, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    iput v0, v2, Landroid/view/ViewGroup$LayoutParams;->width:I

    .line 2247
    iget-object v0, p0, Lapp/flux/phone/Main$RowHolder;->swipe:Lapp/flux/phone/Main$Swipe;

    invoke-virtual {v0}, Lapp/flux/phone/Main$Swipe;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    .line 2248
    iget-object v1, p0, Lapp/flux/phone/Main$RowHolder;->this$0:Lapp/flux/phone/Main;

    .line 2250
    if-eqz v6, :cond_7

    const/16 v2, 0x5c

    goto :goto_4

    :cond_7
    iget v2, p0, Lapp/flux/phone/Main$RowHolder;->avatarDp:I

    add-int/lit8 v2, v2, 0x8

    .line 2251
    :goto_4
    iget-object v3, p0, Lapp/flux/phone/Main$RowHolder;->this$0:Lapp/flux/phone/Main;

    iget-object v3, v3, Lapp/flux/phone/Main;->prefs:Landroid/content/SharedPreferences;

    const-string v4, "rowStyle"

    invoke-interface {v3, v4, v5}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v3

    const/4 v4, 0x2

    if-ne v3, v4, :cond_8

    const/16 v3, 0x3e

    goto :goto_5

    :cond_8
    iget-object v3, p0, Lapp/flux/phone/Main$RowHolder;->this$0:Lapp/flux/phone/Main;

    const/16 v4, 0x4c

    const/16 v5, 0x40

    const-string v6, "height"

    invoke-virtual {v3, v6, v4, v5}, Lapp/flux/phone/Main;->dim(Ljava/lang/String;II)I

    move-result v3

    .line 2249
    :goto_5
    invoke-static {v2, v3}, Ljava/lang/Math;->max(II)I

    move-result v2

    int-to-float v2, v2

    .line 2248
    invoke-virtual {v1, v2}, Lapp/flux/phone/Main;->d(F)I

    move-result v1

    .line 2247
    iput v1, v0, Landroid/view/ViewGroup$LayoutParams;->height:I

    .line 2252
    return-void
.end method

.method badges(Lapp/flux/phone/Main$P;)V
    .locals 18

    .line 2294
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    iget-object v2, v0, Lapp/flux/phone/Main$RowHolder;->counts:Landroid/widget/LinearLayout;

    invoke-virtual {v2}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 2295
    iget v2, v1, Lapp/flux/phone/Main$P;->type:I

    const/16 v3, 0x8

    if-eqz v2, :cond_9

    iget-object v2, v1, Lapp/flux/phone/Main$P;->counts:Lapp/flux/phone/Recents$Counts;

    if-eqz v2, :cond_9

    iget-object v2, v1, Lapp/flux/phone/Main$P;->counts:Lapp/flux/phone/Recents$Counts;

    iget v2, v2, Lapp/flux/phone/Recents$Counts;->total:I

    const/4 v4, 0x2

    if-ge v2, v4, :cond_0

    goto/16 :goto_8

    .line 2299
    :cond_0
    iget-object v2, v0, Lapp/flux/phone/Main$RowHolder;->counts:Landroid/widget/LinearLayout;

    const/4 v5, 0x0

    invoke-virtual {v2, v5}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 2300
    iget-object v2, v0, Lapp/flux/phone/Main$RowHolder;->counts:Landroid/widget/LinearLayout;

    .line 2301
    new-instance v6, Lapp/flux/phone/Main$RowHolder$$ExternalSyntheticLambda2;

    invoke-direct {v6, v0}, Lapp/flux/phone/Main$RowHolder$$ExternalSyntheticLambda2;-><init>(Lapp/flux/phone/Main$RowHolder;)V

    .line 2300
    invoke-virtual {v2, v6}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 2305
    nop

    .line 2306
    nop

    .line 2307
    nop

    .line 2308
    nop

    .line 2309
    nop

    .line 2310
    nop

    .line 2311
    nop

    .line 2312
    nop

    .line 2313
    const-string v14, "Answered elsewhere"

    const-string v7, "Other"

    const-string v8, "Incoming"

    const-string v9, "Outgoing"

    const-string v10, "Missed"

    const-string v11, "Voicemail"

    const-string v12, "Declined"

    const-string v13, "Blocked"

    filled-new-array/range {v7 .. v14}, [Ljava/lang/String;

    move-result-object v2

    .line 2305
    nop

    .line 2315
    new-array v6, v3, [I

    fill-array-data v6, :array_0

    .line 2316
    iget-object v7, v1, Lapp/flux/phone/Main$P;->counts:Lapp/flux/phone/Recents$Counts;

    iget v7, v7, Lapp/flux/phone/Recents$Counts;->total:I

    .line 2317
    new-array v8, v3, [I

    const/4 v9, 0x3

    aput v9, v8, v5

    const/4 v10, 0x1

    aput v4, v8, v10

    aput v10, v8, v4

    const/4 v11, 0x5

    aput v11, v8, v9

    const/4 v12, 0x4

    const/4 v13, 0x6

    aput v13, v8, v12

    aput v12, v8, v11

    const/4 v14, 0x7

    aput v14, v8, v13

    move v13, v5

    move v14, v13

    :goto_0
    if-lt v13, v3, :cond_1

    goto/16 :goto_6

    :cond_1
    aget v15, v8, v13

    .line 2318
    iget-object v10, v1, Lapp/flux/phone/Main$P;->counts:Lapp/flux/phone/Recents$Counts;

    iget-object v10, v10, Lapp/flux/phone/Recents$Counts;->byType:[I

    aget v10, v10, v15

    .line 2319
    if-nez v10, :cond_2

    move v3, v9

    goto/16 :goto_7

    .line 2320
    :cond_2
    if-ne v14, v4, :cond_3

    if-le v7, v10, :cond_3

    const/16 v16, 0x1

    goto :goto_1

    :cond_3
    move/from16 v16, v5

    .line 2321
    :goto_1
    iget-object v4, v0, Lapp/flux/phone/Main$RowHolder;->this$0:Lapp/flux/phone/Main;

    if-ne v15, v9, :cond_4

    iget v4, v4, Lapp/flux/phone/Main;->RED:I

    goto :goto_2

    :cond_4
    iget v4, v4, Lapp/flux/phone/Main;->accent:I

    .line 2322
    :goto_2
    iget-object v3, v0, Lapp/flux/phone/Main$RowHolder;->this$0:Lapp/flux/phone/Main;

    iget-object v9, v0, Lapp/flux/phone/Main$RowHolder;->counts:Landroid/widget/LinearLayout;

    invoke-virtual {v3, v9, v12}, Lapp/flux/phone/Main;->gap(Landroid/widget/LinearLayout;I)V

    .line 2323
    iget-object v3, v0, Lapp/flux/phone/Main$RowHolder;->this$0:Lapp/flux/phone/Main;

    iget-object v9, v0, Lapp/flux/phone/Main$RowHolder;->counts:Landroid/widget/LinearLayout;

    iget-object v12, v0, Lapp/flux/phone/Main$RowHolder;->this$0:Lapp/flux/phone/Main;

    invoke-virtual {v12}, Lapp/flux/phone/Main;->row()Landroid/widget/LinearLayout;

    move-result-object v12

    const/16 v5, 0x15

    const/4 v11, -0x2

    invoke-virtual {v3, v9, v12, v11, v5}, Lapp/flux/phone/Main;->put(Landroid/widget/LinearLayout;Landroid/view/View;II)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/LinearLayout;

    .line 2324
    iget-object v5, v0, Lapp/flux/phone/Main$RowHolder;->this$0:Lapp/flux/phone/Main;

    iget-object v9, v0, Lapp/flux/phone/Main$RowHolder;->this$0:Lapp/flux/phone/Main;

    iget v9, v9, Lapp/flux/phone/Main;->CARD:I

    const v12, 0x3e051eb8    # 0.13f

    invoke-static {v9, v4, v12}, Lapp/flux/phone/Main;->tone(IIF)I

    move-result v9

    const/16 v12, 0xe

    invoke-virtual {v5, v3, v9, v12}, Lapp/flux/phone/Main;->bg(Landroid/view/View;II)V

    .line 2325
    iget-object v5, v0, Lapp/flux/phone/Main$RowHolder;->this$0:Lapp/flux/phone/Main;

    const/4 v9, 0x5

    const/4 v12, 0x0

    invoke-virtual {v5, v3, v9, v12}, Lapp/flux/phone/Main;->pad(Landroid/view/View;II)V

    .line 2326
    iget-object v5, v0, Lapp/flux/phone/Main$RowHolder;->this$0:Lapp/flux/phone/Main;

    iget-object v9, v0, Lapp/flux/phone/Main$RowHolder;->this$0:Lapp/flux/phone/Main;

    if-eqz v16, :cond_5

    const v17, 0xe145

    goto :goto_3

    :cond_5
    aget v17, v6, v15

    :goto_3
    move/from16 v12, v17

    const/16 v11, 0xd

    invoke-virtual {v9, v12, v11, v4}, Lapp/flux/phone/Main;->icon(III)Landroid/widget/TextView;

    move-result-object v9

    const/16 v11, 0xf

    const/4 v12, -0x1

    invoke-virtual {v5, v3, v9, v11, v12}, Lapp/flux/phone/Main;->put(Landroid/widget/LinearLayout;Landroid/view/View;II)Landroid/view/View;

    .line 2327
    iget-object v5, v0, Lapp/flux/phone/Main$RowHolder;->this$0:Lapp/flux/phone/Main;

    iget-object v9, v0, Lapp/flux/phone/Main$RowHolder;->this$0:Lapp/flux/phone/Main;

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    if-eqz v16, :cond_6

    move v12, v7

    goto :goto_4

    :cond_6
    move v12, v10

    :goto_4
    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    const/16 v12, 0xb

    invoke-virtual {v9, v11, v12, v4}, Lapp/flux/phone/Main;->txt(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v4

    const/4 v9, -0x1

    const/4 v11, -0x2

    invoke-virtual {v5, v3, v4, v11, v9}, Lapp/flux/phone/Main;->put(Landroid/widget/LinearLayout;Landroid/view/View;II)Landroid/view/View;

    .line 2328
    new-instance v4, Ljava/lang/StringBuilder;

    if-eqz v16, :cond_7

    invoke-static {v7}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v5

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v5, " other calls"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    goto :goto_5

    :cond_7
    aget-object v5, v2, v15

    invoke-static {v5}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v5, " "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    :goto_5
    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 2329
    sub-int/2addr v7, v10

    .line 2330
    add-int/lit8 v14, v14, 0x1

    .line 2331
    const/4 v3, 0x3

    if-ne v14, v3, :cond_8

    .line 2333
    :goto_6
    return-void

    .line 2317
    :cond_8
    :goto_7
    add-int/lit8 v13, v13, 0x1

    move v9, v3

    const/16 v3, 0x8

    const/4 v4, 0x2

    const/4 v5, 0x0

    const/4 v10, 0x1

    const/4 v11, 0x5

    const/4 v12, 0x4

    goto/16 :goto_0

    .line 2296
    :cond_9
    :goto_8
    iget-object v0, v0, Lapp/flux/phone/Main$RowHolder;->counts:Landroid/widget/LinearLayout;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 2297
    return-void

    :array_0
    .array-data 4
        0xe0b0
        0xe0b5
        0xe0b2
        0xe0b4
        0xe0d9
        0xe0b1
        0xe14b
        0xe0b0
    .end array-data
.end method

.method bind(Lapp/flux/phone/Main$P;)V
    .locals 10

    .line 2498
    iget-object v0, p0, Lapp/flux/phone/Main$RowHolder;->swipe:Lapp/flux/phone/Main$Swipe;

    invoke-virtual {v0}, Lapp/flux/phone/Main$Swipe;->reset()V

    .line 2499
    iget-object v0, p0, Lapp/flux/phone/Main$RowHolder;->item:Lapp/flux/phone/Main$P;

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-ne v0, p1, :cond_0

    move v0, v1

    goto :goto_0

    :cond_0
    move v0, v2

    .line 2500
    :goto_0
    iput-object p1, p0, Lapp/flux/phone/Main$RowHolder;->item:Lapp/flux/phone/Main$P;

    .line 2501
    if-eqz v0, :cond_2

    iget-boolean v3, p0, Lapp/flux/phone/Main$RowHolder;->opening:Z

    iget-object v4, p0, Lapp/flux/phone/Main$RowHolder;->this$0:Lapp/flux/phone/Main;

    iget-object v4, v4, Lapp/flux/phone/Main;->expanded:Lapp/flux/phone/Main$P;

    if-ne v4, p1, :cond_1

    move v4, v1

    goto :goto_1

    :cond_1
    move v4, v2

    :goto_1
    if-ne v3, v4, :cond_2

    iget-object v3, p0, Lapp/flux/phone/Main$RowHolder;->motion:Landroid/animation/ValueAnimator;

    if-eqz v3, :cond_2

    iget-object v3, p0, Lapp/flux/phone/Main$RowHolder;->motion:Landroid/animation/ValueAnimator;

    invoke-virtual {v3}, Landroid/animation/ValueAnimator;->isRunning()Z

    move-result v3

    if-nez v3, :cond_4

    .line 2502
    :cond_2
    iget-object v3, p0, Lapp/flux/phone/Main$RowHolder;->this$0:Lapp/flux/phone/Main;

    iget-object v3, v3, Lapp/flux/phone/Main;->expanded:Lapp/flux/phone/Main$P;

    if-ne p1, v3, :cond_3

    move v3, v1

    goto :goto_2

    :cond_3
    move v3, v2

    :goto_2
    invoke-virtual {p0, v3, v2}, Lapp/flux/phone/Main$RowHolder;->setExpanded(ZZ)V

    .line 2503
    :cond_4
    iget-object v3, p0, Lapp/flux/phone/Main$RowHolder;->header:Landroid/widget/TextView;

    iget-boolean v4, p1, Lapp/flux/phone/Main$P;->first:Z

    const/16 v5, 0x8

    if-eqz v4, :cond_5

    move v4, v2

    goto :goto_3

    :cond_5
    move v4, v5

    :goto_3
    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setVisibility(I)V

    .line 2504
    iget-object v3, p0, Lapp/flux/phone/Main$RowHolder;->header:Landroid/widget/TextView;

    iget-object v4, p1, Lapp/flux/phone/Main$P;->group:Ljava/lang/String;

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 2505
    iget-object v3, p0, Lapp/flux/phone/Main$RowHolder;->this$0:Lapp/flux/phone/Main;

    iget-object v3, v3, Lapp/flux/phone/Main;->prefs:Landroid/content/SharedPreferences;

    const-string v4, "shape"

    invoke-interface {v3, v4, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v3

    .line 2506
    iget-object v4, p0, Lapp/flux/phone/Main$RowHolder;->this$0:Lapp/flux/phone/Main;

    invoke-virtual {v4, p1}, Lapp/flux/phone/Main;->pictureFor(Lapp/flux/phone/Main$P;)Ljava/lang/String;

    move-result-object v4

    .line 2507
    iget v6, p0, Lapp/flux/phone/Main$RowHolder;->lastRevision:I

    iget-object v7, p0, Lapp/flux/phone/Main$RowHolder;->this$0:Lapp/flux/phone/Main;

    iget v7, v7, Lapp/flux/phone/Main;->posterRevision:I

    if-ne v6, v7, :cond_6

    .line 2508
    iget v6, p0, Lapp/flux/phone/Main$RowHolder;->lastSeed:I

    iget-object v7, p0, Lapp/flux/phone/Main$RowHolder;->this$0:Lapp/flux/phone/Main;

    iget v7, v7, Lapp/flux/phone/Main;->mixSeed:I

    if-ne v6, v7, :cond_6

    .line 2509
    iget v6, p0, Lapp/flux/phone/Main$RowHolder;->lastShape:I

    if-ne v3, v6, :cond_6

    .line 2510
    iget-object v6, p1, Lapp/flux/phone/Main$P;->name:Ljava/lang/String;

    iget-object v7, p0, Lapp/flux/phone/Main$RowHolder;->lastName:Ljava/lang/String;

    invoke-static {v6, v7}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_6

    .line 2511
    iget-object v6, p0, Lapp/flux/phone/Main$RowHolder;->lastPhoto:Ljava/lang/String;

    invoke-static {v4, v6}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_7

    .line 2512
    :cond_6
    iget-object v6, p1, Lapp/flux/phone/Main$P;->name:Ljava/lang/String;

    iput-object v6, p0, Lapp/flux/phone/Main$RowHolder;->lastName:Ljava/lang/String;

    .line 2513
    iput-object v4, p0, Lapp/flux/phone/Main$RowHolder;->lastPhoto:Ljava/lang/String;

    .line 2514
    iget-object v6, p0, Lapp/flux/phone/Main$RowHolder;->this$0:Lapp/flux/phone/Main;

    iget v6, v6, Lapp/flux/phone/Main;->posterRevision:I

    iput v6, p0, Lapp/flux/phone/Main$RowHolder;->lastRevision:I

    .line 2515
    iget-object v6, p0, Lapp/flux/phone/Main$RowHolder;->this$0:Lapp/flux/phone/Main;

    iget v6, v6, Lapp/flux/phone/Main;->mixSeed:I

    iput v6, p0, Lapp/flux/phone/Main$RowHolder;->lastSeed:I

    .line 2516
    iput v3, p0, Lapp/flux/phone/Main$RowHolder;->lastShape:I

    .line 2517
    iget-object v3, p0, Lapp/flux/phone/Main$RowHolder;->photo:Landroid/widget/FrameLayout;

    invoke-virtual {v3}, Landroid/widget/FrameLayout;->removeAllViews()V

    .line 2518
    iget-object v3, p0, Lapp/flux/phone/Main$RowHolder;->this$0:Lapp/flux/phone/Main;

    iget-object v6, p1, Lapp/flux/phone/Main$P;->name:Ljava/lang/String;

    iget v7, p0, Lapp/flux/phone/Main$RowHolder;->avatarDp:I

    invoke-virtual {v3, v6, v4, v7}, Lapp/flux/phone/Main;->avatar(Ljava/lang/String;Ljava/lang/String;I)Lapp/flux/phone/Monogram;

    move-result-object v3

    .line 2519
    iget-object v4, p0, Lapp/flux/phone/Main$RowHolder;->photo:Landroid/widget/FrameLayout;

    new-instance v6, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v7, -0x1

    invoke-direct {v6, v7, v7}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v4, v3, v6}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 2520
    iget-object v4, p0, Lapp/flux/phone/Main$RowHolder;->rowSurface:Landroid/graphics/drawable/GradientDrawable;

    iget-object v6, p0, Lapp/flux/phone/Main$RowHolder;->this$0:Lapp/flux/phone/Main;

    iget v6, v6, Lapp/flux/phone/Main;->CARD:I

    invoke-virtual {v4, v6}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 2521
    iget-object v4, p0, Lapp/flux/phone/Main$RowHolder;->stripSurface:Landroid/graphics/drawable/GradientDrawable;

    iget-object v6, p0, Lapp/flux/phone/Main$RowHolder;->this$0:Lapp/flux/phone/Main;

    iget v6, v6, Lapp/flux/phone/Main;->CARD:I

    invoke-virtual {v4, v6}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 2522
    iget-object v4, p0, Lapp/flux/phone/Main$RowHolder;->this$0:Lapp/flux/phone/Main;

    iget-object v4, v4, Lapp/flux/phone/Main;->prefs:Landroid/content/SharedPreferences;

    const-string v6, "photoTone"

    invoke-interface {v4, v6, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v4

    if-eqz v4, :cond_7

    .line 2524
    new-instance v4, Lapp/flux/phone/Main$RowHolder$$ExternalSyntheticLambda0;

    invoke-direct {v4, p0, v3}, Lapp/flux/phone/Main$RowHolder$$ExternalSyntheticLambda0;-><init>(Lapp/flux/phone/Main$RowHolder;Lapp/flux/phone/Monogram;)V

    .line 2523
    nop

    .line 2535
    iput-object v4, v3, Lapp/flux/phone/Monogram;->onPhoto:Ljava/lang/Runnable;

    .line 2536
    invoke-interface {v4}, Ljava/lang/Runnable;->run()V

    .line 2539
    :cond_7
    iget-object v3, p0, Lapp/flux/phone/Main$RowHolder;->appIcon:Landroid/widget/ImageView;

    iget-object v4, p1, Lapp/flux/phone/Main$P;->app:Ljava/lang/String;

    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_8

    move v4, v5

    goto :goto_4

    :cond_8
    move v4, v2

    :goto_4
    invoke-virtual {v3, v4}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 2540
    iget-object v3, p1, Lapp/flux/phone/Main$P;->app:Ljava/lang/String;

    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_9

    iget-object v3, p0, Lapp/flux/phone/Main$RowHolder;->this$0:Lapp/flux/phone/Main;

    iget-object v4, p0, Lapp/flux/phone/Main$RowHolder;->appIcon:Landroid/widget/ImageView;

    iget-object v6, p1, Lapp/flux/phone/Main$P;->app:Ljava/lang/String;

    invoke-static {v3, v4, v6}, Lapp/flux/phone/Connect;->badge(Lapp/flux/phone/Base;Landroid/widget/ImageView;Ljava/lang/String;)V

    .line 2541
    :cond_9
    iget-object v3, p0, Lapp/flux/phone/Main$RowHolder;->name:Landroid/widget/TextView;

    iget-object v4, p1, Lapp/flux/phone/Main$P;->name:Ljava/lang/String;

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 2542
    if-eqz v0, :cond_a

    iget-object v0, p1, Lapp/flux/phone/Main$P;->counts:Lapp/flux/phone/Recents$Counts;

    iget-object v3, p0, Lapp/flux/phone/Main$RowHolder;->lastCounts:Lapp/flux/phone/Recents$Counts;

    if-eq v0, v3, :cond_b

    .line 2543
    :cond_a
    invoke-virtual {p0, p1}, Lapp/flux/phone/Main$RowHolder;->badges(Lapp/flux/phone/Main$P;)V

    .line 2544
    iget-object v0, p1, Lapp/flux/phone/Main$P;->counts:Lapp/flux/phone/Recents$Counts;

    iput-object v0, p0, Lapp/flux/phone/Main$RowHolder;->lastCounts:Lapp/flux/phone/Recents$Counts;

    .line 2546
    :cond_b
    invoke-virtual {p0}, Lapp/flux/phone/Main$RowHolder;->arrangeBadges()V

    .line 2547
    iget-wide v3, p1, Lapp/flux/phone/Main$P;->id:J

    const-wide/16 v6, 0x0

    cmp-long v0, v3, v6

    if-lez v0, :cond_c

    move v0, v1

    goto :goto_5

    :cond_c
    move v0, v2

    .line 2548
    :goto_5
    iget-object v3, p0, Lapp/flux/phone/Main$RowHolder;->firstLabel:Landroid/widget/TextView;

    if-eqz v0, :cond_d

    const-string v4, "Contact details"

    goto :goto_6

    :cond_d
    const-string v4, "Add contact"

    :goto_6
    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 2549
    iget-object v3, p0, Lapp/flux/phone/Main$RowHolder;->firstGlyph:Landroid/widget/TextView;

    if-eqz v0, :cond_e

    const-string v4, "\ue7fd"

    goto :goto_7

    :cond_e
    const-string v4, "\ue7fe"

    :goto_7
    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 2550
    iget-object v3, p0, Lapp/flux/phone/Main$RowHolder;->lastLabel:Landroid/widget/TextView;

    if-eqz v0, :cond_f

    const-string v4, "Remind me to call"

    goto :goto_8

    :cond_f
    const-string v4, "Lookup"

    :goto_8
    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 2551
    iget-object v3, p0, Lapp/flux/phone/Main$RowHolder;->lastGlyph:Landroid/widget/TextView;

    if-eqz v0, :cond_10

    const-string v4, "\ue855"

    goto :goto_9

    :cond_10
    const-string v4, "\ue8b6"

    :goto_9
    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 2552
    iget-object v3, p0, Lapp/flux/phone/Main$RowHolder;->summary:Landroid/widget/TextView;

    .line 2553
    new-instance v4, Ljava/lang/StringBuilder;

    if-eqz v0, :cond_11

    new-instance v0, Ljava/lang/StringBuilder;

    iget-object v8, p1, Lapp/flux/phone/Main$P;->num:Ljava/lang/String;

    invoke-static {v8}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v8

    invoke-direct {v0, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v8, "   \u00b7   "

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_a

    :cond_11
    const-string v0, ""

    :goto_a
    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {v4, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 2554
    iget-wide v8, p1, Lapp/flux/phone/Main$P;->duration:J

    cmp-long v0, v8, v6

    if-lez v0, :cond_12

    .line 2555
    iget-wide v8, p1, Lapp/flux/phone/Main$P;->duration:J

    invoke-static {v8, v9}, Landroid/text/format/DateUtils;->formatElapsedTime(J)Ljava/lang/String;

    move-result-object v0

    goto :goto_b

    .line 2556
    :cond_12
    iget-object v0, p1, Lapp/flux/phone/Main$P;->info:Ljava/lang/String;

    .line 2554
    :goto_b
    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 2553
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 2552
    invoke-virtual {v3, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 2557
    iget-object v0, p0, Lapp/flux/phone/Main$RowHolder;->info:Landroid/widget/TextView;

    iget-object v3, p1, Lapp/flux/phone/Main$P;->info:Ljava/lang/String;

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 2559
    iget v0, p1, Lapp/flux/phone/Main$P;->type:I

    if-eqz v0, :cond_13

    iget-object v0, p1, Lapp/flux/phone/Main$P;->matchKey:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_13

    iget-object v0, p0, Lapp/flux/phone/Main$RowHolder;->this$0:Lapp/flux/phone/Main;

    invoke-virtual {v0}, Lapp/flux/phone/Main;->locked()Z

    move-result v0

    if-nez v0, :cond_13

    iget-object v0, p0, Lapp/flux/phone/Main$RowHolder;->this$0:Lapp/flux/phone/Main;

    iget-object v0, v0, Lapp/flux/phone/Main;->recordedNumbers:Ljava/util/Set;

    iget-object v3, p1, Lapp/flux/phone/Main$P;->matchKey:Ljava/lang/String;

    invoke-interface {v0, v3}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_13

    .line 2558
    move v0, v1

    goto :goto_c

    :cond_13
    move v0, v2

    .line 2560
    :goto_c
    iget-object v3, p0, Lapp/flux/phone/Main$RowHolder;->recIcon:Landroid/widget/TextView;

    if-eqz v0, :cond_14

    move v0, v2

    goto :goto_d

    :cond_14
    move v0, v5

    :goto_d
    invoke-virtual {v3, v0}, Landroid/widget/TextView;->setVisibility(I)V

    .line 2561
    iget v0, p1, Lapp/flux/phone/Main$P;->type:I

    const/4 v3, 0x3

    if-ne v0, v3, :cond_15

    iget-object v0, p0, Lapp/flux/phone/Main$RowHolder;->this$0:Lapp/flux/phone/Main;

    iget v0, v0, Lapp/flux/phone/Main;->RED:I

    goto :goto_e

    :cond_15
    iget-object v0, p0, Lapp/flux/phone/Main$RowHolder;->this$0:Lapp/flux/phone/Main;

    iget v0, v0, Lapp/flux/phone/Main;->DIM:I

    .line 2562
    :goto_e
    iget-object v4, p0, Lapp/flux/phone/Main$RowHolder;->info:Landroid/widget/TextView;

    invoke-virtual {v4, v0}, Landroid/widget/TextView;->setTextColor(I)V

    .line 2563
    iget-object v4, p0, Lapp/flux/phone/Main$RowHolder;->direction:Landroid/widget/TextView;

    invoke-virtual {v4, v0}, Landroid/widget/TextView;->setTextColor(I)V

    .line 2564
    iget-object v0, p0, Lapp/flux/phone/Main$RowHolder;->direction:Landroid/widget/TextView;

    iget v4, p1, Lapp/flux/phone/Main$P;->type:I

    if-nez v4, :cond_16

    move v4, v5

    goto :goto_f

    :cond_16
    move v4, v2

    :goto_f
    invoke-virtual {v0, v4}, Landroid/widget/TextView;->setVisibility(I)V

    .line 2565
    iget-object v0, p0, Lapp/flux/phone/Main$RowHolder;->direction:Landroid/widget/TextView;

    iget v4, p1, Lapp/flux/phone/Main$P;->type:I

    const/4 v8, 0x2

    if-ne v4, v8, :cond_17

    const-string v3, "\ue0b2"

    goto :goto_10

    :cond_17
    iget v4, p1, Lapp/flux/phone/Main$P;->type:I

    if-ne v4, v3, :cond_18

    const-string v3, "\ue0b4"

    goto :goto_10

    :cond_18
    const-string v3, "\ue0b5"

    :goto_10
    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 2566
    iget-object v0, p0, Lapp/flux/phone/Main$RowHolder;->call:Landroid/widget/TextView;

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "Call "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v4, p1, Lapp/flux/phone/Main$P;->name:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 2567
    iget-object v0, p0, Lapp/flux/phone/Main$RowHolder;->call:Landroid/widget/TextView;

    iget-object v3, p1, Lapp/flux/phone/Main$P;->app:Ljava/lang/String;

    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_19

    iget-object v3, p1, Lapp/flux/phone/Main$P;->num:Ljava/lang/String;

    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_19

    goto :goto_11

    :cond_19
    move v5, v2

    :goto_11
    invoke-virtual {v0, v5}, Landroid/widget/TextView;->setVisibility(I)V

    .line 2568
    iget-object v0, p1, Lapp/flux/phone/Main$P;->app:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    const-string v3, "\ue0b0"

    if-nez v0, :cond_1c

    .line 2569
    iget-wide v4, p1, Lapp/flux/phone/Main$P;->logId:J

    cmp-long v0, v4, v6

    if-lez v0, :cond_1a

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v4, 0x24

    if-lt v0, v4, :cond_1a

    goto :goto_12

    :cond_1a
    move v1, v2

    .line 2570
    :goto_12
    iget-object v0, p0, Lapp/flux/phone/Main$RowHolder;->call:Landroid/widget/TextView;

    if-eqz v1, :cond_1b

    goto :goto_13

    :cond_1b
    const-string v3, "\ue889"

    :goto_13
    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 2571
    iget-object v0, p0, Lapp/flux/phone/Main$RowHolder;->call:Landroid/widget/TextView;

    new-instance v1, Ljava/lang/StringBuilder;

    iget-object p1, p1, Lapp/flux/phone/Main$P;->app:Ljava/lang/String;

    invoke-static {p1}, Lapp/flux/phone/AppSource;->label(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {v1, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string p1, " call details"

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 2572
    goto :goto_14

    :cond_1c
    iget-object p1, p0, Lapp/flux/phone/Main$RowHolder;->call:Landroid/widget/TextView;

    invoke-virtual {p1, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 2573
    :goto_14
    return-void
.end method

.method drawActions(F)V
    .locals 9

    .line 2363
    iput p1, p0, Lapp/flux/phone/Main$RowHolder;->fraction:F

    .line 2364
    iget-object v0, p0, Lapp/flux/phone/Main$RowHolder;->this$0:Lapp/flux/phone/Main;

    const/high16 v1, 0x437c0000    # 252.0f

    invoke-virtual {v0, v1}, Lapp/flux/phone/Main;->d(F)I

    move-result v0

    int-to-float v0, v0

    mul-float/2addr v0, p1

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    .line 2365
    iget-object v2, p0, Lapp/flux/phone/Main$RowHolder;->reveal:Landroid/widget/FrameLayout;

    const/16 v3, 0x8

    const/4 v4, 0x0

    if-nez v0, :cond_0

    move v5, v3

    goto :goto_0

    :cond_0
    move v5, v4

    :goto_0
    invoke-virtual {v2, v5}, Landroid/widget/FrameLayout;->setVisibility(I)V

    .line 2366
    iget-object v2, p0, Lapp/flux/phone/Main$RowHolder;->reveal:Landroid/widget/FrameLayout;

    invoke-virtual {v2}, Landroid/widget/FrameLayout;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v2

    iget v2, v2, Landroid/view/ViewGroup$LayoutParams;->height:I

    if-eq v2, v0, :cond_1

    .line 2367
    iget-object v2, p0, Lapp/flux/phone/Main$RowHolder;->reveal:Landroid/widget/FrameLayout;

    invoke-virtual {v2}, Landroid/widget/FrameLayout;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v2

    iput v0, v2, Landroid/view/ViewGroup$LayoutParams;->height:I

    .line 2368
    iget-object v2, p0, Lapp/flux/phone/Main$RowHolder;->reveal:Landroid/widget/FrameLayout;

    invoke-virtual {v2}, Landroid/widget/FrameLayout;->requestLayout()V

    .line 2370
    :cond_1
    iget-object v2, p0, Lapp/flux/phone/Main$RowHolder;->quick:Landroid/widget/LinearLayout;

    iget-object v5, p0, Lapp/flux/phone/Main$RowHolder;->this$0:Lapp/flux/phone/Main;

    invoke-virtual {v5, v1}, Lapp/flux/phone/Main;->d(F)I

    move-result v1

    sub-int/2addr v0, v1

    int-to-float v0, v0

    const v1, 0x3da3d70a    # 0.08f

    mul-float/2addr v0, v1

    invoke-virtual {v2, v0}, Landroid/widget/LinearLayout;->setTranslationY(F)V

    .line 2371
    invoke-static {p1}, Lapp/flux/phone/Artwork;->reveal(F)F

    move-result v0

    .line 2372
    iget-object v1, p0, Lapp/flux/phone/Main$RowHolder;->quick:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->setAlpha(F)V

    .line 2373
    move v1, v4

    :goto_1
    iget-object v2, p0, Lapp/flux/phone/Main$RowHolder;->quick:Landroid/widget/LinearLayout;

    invoke-virtual {v2}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v2

    const/4 v5, 0x1

    if-lt v1, v2, :cond_7

    .line 2380
    iget-object v0, p0, Lapp/flux/phone/Main$RowHolder;->this$0:Lapp/flux/phone/Main;

    iget-object v0, v0, Lapp/flux/phone/Main;->prefs:Landroid/content/SharedPreferences;

    const-string v1, "rowStyle"

    invoke-interface {v0, v1, v4}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    if-ne v0, v5, :cond_2

    goto :goto_2

    :cond_2
    move v5, v4

    .line 2381
    :goto_2
    iget-object v0, p0, Lapp/flux/phone/Main$RowHolder;->this$0:Lapp/flux/phone/Main;

    iget-object v1, p0, Lapp/flux/phone/Main$RowHolder;->this$0:Lapp/flux/phone/Main;

    iget-object v2, p0, Lapp/flux/phone/Main$RowHolder;->item:Lapp/flux/phone/Main$P;

    iget-boolean v2, v2, Lapp/flux/phone/Main$P;->first:Z

    const/16 v6, 0x1b

    const/4 v7, 0x4

    if-nez v2, :cond_4

    if-eqz v5, :cond_3

    goto :goto_3

    :cond_3
    move v2, v7

    goto :goto_4

    :cond_4
    :goto_3
    move v2, v6

    :goto_4
    int-to-float v2, v2

    invoke-virtual {v1, v2}, Lapp/flux/phone/Main;->corner(F)F

    move-result v1

    invoke-virtual {v0, v1}, Lapp/flux/phone/Main;->d(F)I

    move-result v0

    int-to-float v0, v0

    .line 2382
    iget-object v1, p0, Lapp/flux/phone/Main$RowHolder;->this$0:Lapp/flux/phone/Main;

    iget-object v2, p0, Lapp/flux/phone/Main$RowHolder;->this$0:Lapp/flux/phone/Main;

    iget-object v8, p0, Lapp/flux/phone/Main$RowHolder;->item:Lapp/flux/phone/Main$P;

    iget-boolean v8, v8, Lapp/flux/phone/Main$P;->last:Z

    if-nez v8, :cond_6

    if-eqz v5, :cond_5

    goto :goto_5

    :cond_5
    move v6, v7

    :cond_6
    :goto_5
    int-to-float v5, v6

    invoke-virtual {v2, v5}, Lapp/flux/phone/Main;->corner(F)F

    move-result v2

    invoke-virtual {v1, v2}, Lapp/flux/phone/Main;->d(F)I

    move-result v1

    int-to-float v1, v1

    .line 2383
    iget-object v2, p0, Lapp/flux/phone/Main$RowHolder;->corners:[F

    invoke-static {v2, v4, v7, v0}, Ljava/util/Arrays;->fill([FIIF)V

    .line 2384
    iget-object v0, p0, Lapp/flux/phone/Main$RowHolder;->corners:[F

    const/high16 v2, 0x3f800000    # 1.0f

    sub-float/2addr v2, p1

    mul-float/2addr v2, v1

    invoke-static {v0, v7, v3, v2}, Ljava/util/Arrays;->fill([FIIF)V

    .line 2385
    iget-object v0, p0, Lapp/flux/phone/Main$RowHolder;->rowSurface:Landroid/graphics/drawable/GradientDrawable;

    iget-object v2, p0, Lapp/flux/phone/Main$RowHolder;->corners:[F

    invoke-virtual {v0, v2}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadii([F)V

    .line 2386
    iget-object v0, p0, Lapp/flux/phone/Main$RowHolder;->stripCorners:[F

    mul-float/2addr v1, p1

    invoke-static {v0, v7, v3, v1}, Ljava/util/Arrays;->fill([FIIF)V

    .line 2387
    iget-object p1, p0, Lapp/flux/phone/Main$RowHolder;->stripSurface:Landroid/graphics/drawable/GradientDrawable;

    iget-object v0, p0, Lapp/flux/phone/Main$RowHolder;->stripCorners:[F

    invoke-virtual {p1, v0}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadii([F)V

    .line 2388
    return-void

    .line 2374
    :cond_7
    iget-object v2, p0, Lapp/flux/phone/Main$RowHolder;->quick:Landroid/widget/LinearLayout;

    invoke-virtual {v2, v1}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    .line 2375
    const v6, 0x3ca3d70a    # 0.02f

    mul-float/2addr v6, v0

    const v7, 0x3f7ae148    # 0.98f

    add-float/2addr v6, v7

    .line 2376
    invoke-virtual {v2, v6}, Landroid/view/View;->setScaleX(F)V

    .line 2377
    invoke-virtual {v2, v6}, Landroid/view/View;->setScaleY(F)V

    .line 2378
    const v6, 0x3f666666    # 0.9f

    cmpl-float v6, p1, v6

    if-lez v6, :cond_8

    iget-boolean v6, p0, Lapp/flux/phone/Main$RowHolder;->opening:Z

    if-eqz v6, :cond_8

    goto :goto_6

    :cond_8
    move v5, v4

    :goto_6
    invoke-virtual {v2, v5}, Landroid/view/View;->setEnabled(Z)V

    .line 2373
    add-int/lit8 v1, v1, 0x1

    goto/16 :goto_1
.end method

.method synthetic lambda$0$app-flux-phone-Main$RowHolder(Ljava/lang/String;Landroid/content/DialogInterface;I)V
    .locals 3

    .line 2282
    :try_start_0
    iget-object p2, p0, Lapp/flux/phone/Main$RowHolder;->this$0:Lapp/flux/phone/Main;

    .line 2283
    new-instance p3, Landroid/content/Intent;

    .line 2284
    const-string v0, "android.intent.action.VIEW"

    .line 2285
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "https://www.google.com/search?q="

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {p1}, Landroid/net/Uri;->encode(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p1

    .line 2283
    invoke-direct {p3, v0, p1}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    .line 2282
    invoke-virtual {p2, p3}, Lapp/flux/phone/Main;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 2286
    goto :goto_0

    :catch_0
    move-exception p1

    .line 2287
    iget-object p1, p0, Lapp/flux/phone/Main$RowHolder;->this$0:Lapp/flux/phone/Main;

    const-string p2, "No browser available"

    invoke-virtual {p1, p2}, Lapp/flux/phone/Main;->toast(Ljava/lang/String;)V

    .line 2289
    :goto_0
    return-void
.end method

.method synthetic lambda$1$app-flux-phone-Main$RowHolder(Landroid/view/View;)V
    .locals 1

    .line 2302
    iget-object v0, p0, Lapp/flux/phone/Main$RowHolder;->this$0:Lapp/flux/phone/Main;

    invoke-virtual {v0, p1}, Lapp/flux/phone/Main;->bounce(Landroid/view/View;)V

    .line 2303
    iget-object p1, p0, Lapp/flux/phone/Main$RowHolder;->this$0:Lapp/flux/phone/Main;

    iget-object v0, p0, Lapp/flux/phone/Main$RowHolder;->item:Lapp/flux/phone/Main$P;

    invoke-virtual {p1, v0}, Lapp/flux/phone/Main;->timeline(Lapp/flux/phone/Main$P;)V

    .line 2304
    return-void
.end method

.method synthetic lambda$10$app-flux-phone-Main$RowHolder(Lapp/flux/phone/Monogram;)V
    .locals 3

    .line 2525
    invoke-virtual {p1}, Lapp/flux/phone/Monogram;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    iget-object v1, p0, Lapp/flux/phone/Main$RowHolder;->photo:Landroid/widget/FrameLayout;

    if-ne v0, v1, :cond_0

    iget-object v0, p1, Lapp/flux/phone/Monogram;->face:Landroid/graphics/Bitmap;

    if-eqz v0, :cond_0

    .line 2528
    iget-object v0, p0, Lapp/flux/phone/Main$RowHolder;->this$0:Lapp/flux/phone/Main;

    iget v0, v0, Lapp/flux/phone/Main;->CARD:I

    .line 2529
    iget-object v1, p1, Lapp/flux/phone/Monogram;->face:Landroid/graphics/Bitmap;

    iget-object v2, p1, Lapp/flux/phone/Monogram;->face:Landroid/graphics/Bitmap;

    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v2

    div-int/lit8 v2, v2, 0x2

    iget-object p1, p1, Lapp/flux/phone/Monogram;->face:Landroid/graphics/Bitmap;

    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result p1

    div-int/lit8 p1, p1, 0x3

    invoke-virtual {v1, v2, p1}, Landroid/graphics/Bitmap;->getPixel(II)I

    move-result p1

    .line 2530
    nop

    .line 2527
    const v1, 0x3e147ae1    # 0.145f

    invoke-static {v0, p1, v1}, Lapp/flux/phone/Main;->tone(IIF)I

    move-result p1

    .line 2526
    nop

    .line 2531
    iget-object v0, p0, Lapp/flux/phone/Main$RowHolder;->rowSurface:Landroid/graphics/drawable/GradientDrawable;

    invoke-virtual {v0, p1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 2532
    iget-object v0, p0, Lapp/flux/phone/Main$RowHolder;->stripSurface:Landroid/graphics/drawable/GradientDrawable;

    invoke-virtual {v0, p1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 2534
    :cond_0
    return-void
.end method

.method synthetic lambda$2$app-flux-phone-Main$RowHolder(Landroid/animation/ValueAnimator;)V
    .locals 0

    .line 2358
    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->getAnimatedValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Float;

    invoke-virtual {p1}, Ljava/lang/Float;->floatValue()F

    move-result p1

    invoke-virtual {p0, p1}, Lapp/flux/phone/Main$RowHolder;->drawActions(F)V

    return-void
.end method

.method synthetic lambda$3$app-flux-phone-Main$RowHolder()V
    .locals 4

    .line 2417
    iget-object v0, p0, Lapp/flux/phone/Main$RowHolder;->item:Lapp/flux/phone/Main$P;

    iget-wide v0, v0, Lapp/flux/phone/Main$P;->id:J

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-lez v0, :cond_0

    iget-object v0, p0, Lapp/flux/phone/Main$RowHolder;->this$0:Lapp/flux/phone/Main;

    iget-object v1, p0, Lapp/flux/phone/Main$RowHolder;->item:Lapp/flux/phone/Main$P;

    invoke-virtual {v0, v1}, Lapp/flux/phone/Main;->details(Lapp/flux/phone/Main$P;)V

    goto :goto_0

    .line 2418
    :cond_0
    iget-object v0, p0, Lapp/flux/phone/Main$RowHolder;->this$0:Lapp/flux/phone/Main;

    iget-object v1, p0, Lapp/flux/phone/Main$RowHolder;->item:Lapp/flux/phone/Main$P;

    iget-object v1, v1, Lapp/flux/phone/Main$P;->num:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lapp/flux/phone/Main;->create(Ljava/lang/String;)V

    .line 2419
    :goto_0
    return-void
.end method

.method synthetic lambda$4$app-flux-phone-Main$RowHolder()V
    .locals 2

    .line 2423
    iget-object v0, p0, Lapp/flux/phone/Main$RowHolder;->this$0:Lapp/flux/phone/Main;

    iget-object v1, p0, Lapp/flux/phone/Main$RowHolder;->item:Lapp/flux/phone/Main$P;

    iget-object v1, v1, Lapp/flux/phone/Main$P;->num:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lapp/flux/phone/Main;->sms(Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$5$app-flux-phone-Main$RowHolder()V
    .locals 2

    .line 2424
    iget-object v0, p0, Lapp/flux/phone/Main$RowHolder;->this$0:Lapp/flux/phone/Main;

    iget-object v1, p0, Lapp/flux/phone/Main$RowHolder;->item:Lapp/flux/phone/Main$P;

    invoke-virtual {v0, v1}, Lapp/flux/phone/Main;->timeline(Lapp/flux/phone/Main$P;)V

    return-void
.end method

.method synthetic lambda$6$app-flux-phone-Main$RowHolder()V
    .locals 4

    .line 2430
    iget-object v0, p0, Lapp/flux/phone/Main$RowHolder;->item:Lapp/flux/phone/Main$P;

    iget-wide v0, v0, Lapp/flux/phone/Main$P;->id:J

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-lez v0, :cond_0

    iget-object v0, p0, Lapp/flux/phone/Main$RowHolder;->this$0:Lapp/flux/phone/Main;

    iget-object v1, p0, Lapp/flux/phone/Main$RowHolder;->item:Lapp/flux/phone/Main$P;

    invoke-virtual {v0, v1}, Lapp/flux/phone/Main;->remind(Lapp/flux/phone/Main$P;)V

    goto :goto_0

    .line 2431
    :cond_0
    invoke-virtual {p0}, Lapp/flux/phone/Main$RowHolder;->lookup()V

    .line 2432
    :goto_0
    return-void
.end method

.method synthetic lambda$7$app-flux-phone-Main$RowHolder()V
    .locals 2

    .line 2461
    iget-object v0, p0, Lapp/flux/phone/Main$RowHolder;->item:Lapp/flux/phone/Main$P;

    iget-object v0, v0, Lapp/flux/phone/Main$P;->app:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lapp/flux/phone/Main$RowHolder;->this$0:Lapp/flux/phone/Main;

    iget-object v1, p0, Lapp/flux/phone/Main$RowHolder;->item:Lapp/flux/phone/Main$P;

    iget-object v1, v1, Lapp/flux/phone/Main$P;->num:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lapp/flux/phone/Main;->dial(Ljava/lang/String;)V

    goto :goto_0

    .line 2462
    :cond_0
    iget-object v0, p0, Lapp/flux/phone/Main$RowHolder;->this$0:Lapp/flux/phone/Main;

    iget-object v1, p0, Lapp/flux/phone/Main$RowHolder;->item:Lapp/flux/phone/Main$P;

    invoke-virtual {v0, v1}, Lapp/flux/phone/Main;->details(Lapp/flux/phone/Main$P;)V

    .line 2463
    :goto_0
    return-void
.end method

.method synthetic lambda$8$app-flux-phone-Main$RowHolder(Landroid/view/View;)V
    .locals 5

    .line 2468
    iget-object p1, p0, Lapp/flux/phone/Main$RowHolder;->item:Lapp/flux/phone/Main$P;

    iget-object p1, p1, Lapp/flux/phone/Main$P;->app:Ljava/lang/String;

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_6

    .line 2469
    iget-object p1, p0, Lapp/flux/phone/Main$RowHolder;->item:Lapp/flux/phone/Main$P;

    iget p1, p1, Lapp/flux/phone/Main$P;->type:I

    if-eqz p1, :cond_6

    .line 2470
    iget-object p1, p0, Lapp/flux/phone/Main$RowHolder;->item:Lapp/flux/phone/Main$P;

    iget-object p1, p1, Lapp/flux/phone/Main$P;->num:Ljava/lang/String;

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_6

    .line 2471
    iget-object p1, p0, Lapp/flux/phone/Main$RowHolder;->this$0:Lapp/flux/phone/Main;

    iget-object p1, p1, Lapp/flux/phone/Main;->prefs:Landroid/content/SharedPreferences;

    const-string v0, "expandRows"

    const/4 v1, 0x1

    invoke-interface {p1, v0, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p1

    if-nez p1, :cond_0

    goto/16 :goto_3

    .line 2475
    :cond_0
    iget-object p1, p0, Lapp/flux/phone/Main$RowHolder;->this$0:Lapp/flux/phone/Main;

    iget-object v0, p0, Lapp/flux/phone/Main$RowHolder;->this$0:Lapp/flux/phone/Main;

    iget-object v0, v0, Lapp/flux/phone/Main;->expanded:Lapp/flux/phone/Main$P;

    iget-object v2, p0, Lapp/flux/phone/Main$RowHolder;->item:Lapp/flux/phone/Main$P;

    if-ne v0, v2, :cond_1

    const/4 v0, 0x0

    goto :goto_0

    :cond_1
    iget-object v0, p0, Lapp/flux/phone/Main$RowHolder;->item:Lapp/flux/phone/Main$P;

    :goto_0
    iput-object v0, p1, Lapp/flux/phone/Main;->expanded:Lapp/flux/phone/Main$P;

    .line 2476
    const/4 p1, 0x0

    move v0, p1

    :goto_1
    iget-object v2, p0, Lapp/flux/phone/Main$RowHolder;->this$0:Lapp/flux/phone/Main;

    iget-object v2, v2, Lapp/flux/phone/Main;->list:Landroid/widget/ListView;

    invoke-virtual {v2}, Landroid/widget/ListView;->getChildCount()I

    move-result v2

    if-lt v0, v2, :cond_3

    .line 2483
    iget-object p1, p0, Lapp/flux/phone/Main$RowHolder;->this$0:Lapp/flux/phone/Main;

    iget-object p1, p1, Lapp/flux/phone/Main;->expanded:Lapp/flux/phone/Main$P;

    if-eqz p1, :cond_2

    .line 2485
    iget-object p1, p0, Lapp/flux/phone/Main$RowHolder;->wrap:Landroid/widget/LinearLayout;

    invoke-virtual {p1}, Landroid/widget/LinearLayout;->getBottom()I

    move-result p1

    iget-object v0, p0, Lapp/flux/phone/Main$RowHolder;->this$0:Lapp/flux/phone/Main;

    const/high16 v1, 0x437c0000    # 252.0f

    invoke-virtual {v0, v1}, Lapp/flux/phone/Main;->d(F)I

    move-result v0

    add-int/2addr p1, v0

    iget-object v0, p0, Lapp/flux/phone/Main$RowHolder;->this$0:Lapp/flux/phone/Main;

    iget-object v0, v0, Lapp/flux/phone/Main;->list:Landroid/widget/ListView;

    invoke-virtual {v0}, Landroid/widget/ListView;->getHeight()I

    move-result v0

    sub-int/2addr p1, v0

    iget-object v0, p0, Lapp/flux/phone/Main$RowHolder;->this$0:Lapp/flux/phone/Main;

    iget-object v0, v0, Lapp/flux/phone/Main;->list:Landroid/widget/ListView;

    invoke-virtual {v0}, Landroid/widget/ListView;->getPaddingBottom()I

    move-result v0

    add-int/2addr p1, v0

    .line 2484
    nop

    .line 2486
    if-lez p1, :cond_2

    .line 2487
    iget-object v0, p0, Lapp/flux/phone/Main$RowHolder;->this$0:Lapp/flux/phone/Main;

    iget-object v0, v0, Lapp/flux/phone/Main;->list:Landroid/widget/ListView;

    iget-object v1, p0, Lapp/flux/phone/Main$RowHolder;->this$0:Lapp/flux/phone/Main;

    const/high16 v2, 0x438e0000    # 284.0f

    invoke-virtual {v1, v2}, Lapp/flux/phone/Main;->d(F)I

    move-result v1

    invoke-static {p1, v1}, Ljava/lang/Math;->min(II)I

    move-result p1

    iget-object v1, p0, Lapp/flux/phone/Main$RowHolder;->this$0:Lapp/flux/phone/Main;

    const/16 v2, 0x118

    invoke-virtual {v1, v2}, Lapp/flux/phone/Main;->ms(I)I

    move-result v1

    invoke-virtual {v0, p1, v1}, Landroid/widget/ListView;->smoothScrollBy(II)V

    .line 2489
    :cond_2
    return-void

    .line 2477
    :cond_3
    iget-object v2, p0, Lapp/flux/phone/Main$RowHolder;->this$0:Lapp/flux/phone/Main;

    iget-object v2, v2, Lapp/flux/phone/Main;->list:Landroid/widget/ListView;

    invoke-virtual {v2, v0}, Landroid/widget/ListView;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    invoke-virtual {v2}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v2

    .line 2478
    instance-of v3, v2, Lapp/flux/phone/Main$RowHolder;

    if-eqz v3, :cond_5

    .line 2479
    check-cast v2, Lapp/flux/phone/Main$RowHolder;

    .line 2480
    iget-object v3, v2, Lapp/flux/phone/Main$RowHolder;->item:Lapp/flux/phone/Main$P;

    iget-object v4, p0, Lapp/flux/phone/Main$RowHolder;->this$0:Lapp/flux/phone/Main;

    iget-object v4, v4, Lapp/flux/phone/Main;->expanded:Lapp/flux/phone/Main$P;

    if-ne v3, v4, :cond_4

    move v3, v1

    goto :goto_2

    :cond_4
    move v3, p1

    :goto_2
    invoke-virtual {v2, v3, v1}, Lapp/flux/phone/Main$RowHolder;->setExpanded(ZZ)V

    .line 2476
    :cond_5
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    .line 2472
    :cond_6
    :goto_3
    iget-object p1, p0, Lapp/flux/phone/Main$RowHolder;->this$0:Lapp/flux/phone/Main;

    iget-object v0, p0, Lapp/flux/phone/Main$RowHolder;->item:Lapp/flux/phone/Main$P;

    invoke-virtual {p1, v0}, Lapp/flux/phone/Main;->details(Lapp/flux/phone/Main$P;)V

    .line 2473
    return-void
.end method

.method synthetic lambda$9$app-flux-phone-Main$RowHolder(Landroid/view/View;)Z
    .locals 1

    .line 2492
    iget-object p1, p0, Lapp/flux/phone/Main$RowHolder;->this$0:Lapp/flux/phone/Main;

    iget-object v0, p0, Lapp/flux/phone/Main$RowHolder;->item:Lapp/flux/phone/Main$P;

    invoke-virtual {p1, v0}, Lapp/flux/phone/Main;->details(Lapp/flux/phone/Main$P;)V

    .line 2493
    const/4 p1, 0x1

    return p1
.end method

.method lookup()V
    .locals 4

    .line 2273
    iget-object v0, p0, Lapp/flux/phone/Main$RowHolder;->item:Lapp/flux/phone/Main$P;

    iget-object v0, v0, Lapp/flux/phone/Main$P;->num:Ljava/lang/String;

    .line 2274
    new-instance v1, Landroid/app/AlertDialog$Builder;

    iget-object v2, p0, Lapp/flux/phone/Main$RowHolder;->this$0:Lapp/flux/phone/Main;

    invoke-direct {v1, v2}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 2275
    const-string v2, "Search the web for this number?"

    invoke-virtual {v1, v2}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    .line 2276
    invoke-virtual {v1, v0}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    .line 2277
    const-string v2, "Cancel"

    const/4 v3, 0x0

    invoke-virtual {v1, v2, v3}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    .line 2279
    nop

    .line 2280
    new-instance v2, Lapp/flux/phone/Main$RowHolder$$ExternalSyntheticLambda1;

    invoke-direct {v2, p0, v0}, Lapp/flux/phone/Main$RowHolder$$ExternalSyntheticLambda1;-><init>(Lapp/flux/phone/Main$RowHolder;Ljava/lang/String;)V

    .line 2278
    const-string v0, "Search"

    invoke-virtual {v1, v0, v2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 2290
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    .line 2291
    return-void
.end method

.method setExpanded(ZZ)V
    .locals 4

    .line 2346
    if-eqz p2, :cond_0

    iget-boolean v0, p0, Lapp/flux/phone/Main$RowHolder;->opening:Z

    if-ne p1, v0, :cond_0

    return-void

    .line 2347
    :cond_0
    iget-object v0, p0, Lapp/flux/phone/Main$RowHolder;->motion:Landroid/animation/ValueAnimator;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lapp/flux/phone/Main$RowHolder;->motion:Landroid/animation/ValueAnimator;

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->cancel()V

    .line 2348
    :cond_1
    iput-boolean p1, p0, Lapp/flux/phone/Main$RowHolder;->opening:Z

    .line 2349
    int-to-float v0, p1

    .line 2350
    if-eqz p2, :cond_4

    iget p2, p0, Lapp/flux/phone/Main$RowHolder;->fraction:F

    sub-float/2addr p2, v0

    invoke-static {p2}, Ljava/lang/Math;->abs(F)F

    move-result p2

    const v1, 0x3c23d70a    # 0.01f

    cmpg-float p2, p2, v1

    if-gez p2, :cond_2

    goto :goto_1

    .line 2354
    :cond_2
    iget p2, p0, Lapp/flux/phone/Main$RowHolder;->fraction:F

    const/4 v1, 0x2

    new-array v1, v1, [F

    const/4 v2, 0x0

    aput p2, v1, v2

    const/4 p2, 0x1

    aput v0, v1, p2

    invoke-static {v1}, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;

    move-result-object p2

    iput-object p2, p0, Lapp/flux/phone/Main$RowHolder;->motion:Landroid/animation/ValueAnimator;

    .line 2355
    iget-object p2, p0, Lapp/flux/phone/Main$RowHolder;->motion:Landroid/animation/ValueAnimator;

    .line 2356
    iget-object v1, p0, Lapp/flux/phone/Main$RowHolder;->this$0:Lapp/flux/phone/Main;

    if-eqz p1, :cond_3

    const/16 p1, 0x140

    goto :goto_0

    :cond_3
    const/16 p1, 0xfa

    :goto_0
    int-to-float p1, p1

    iget v2, p0, Lapp/flux/phone/Main$RowHolder;->fraction:F

    sub-float/2addr v0, v2

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    const v2, 0x3f0ccccd    # 0.55f

    mul-float/2addr v0, v2

    const v2, 0x3ee66666    # 0.45f

    add-float/2addr v0, v2

    mul-float/2addr p1, v0

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    invoke-virtual {v1, p1}, Lapp/flux/phone/Main;->ms(I)I

    move-result p1

    int-to-long v0, p1

    .line 2355
    invoke-virtual {p2, v0, v1}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    .line 2357
    iget-object p1, p0, Lapp/flux/phone/Main$RowHolder;->motion:Landroid/animation/ValueAnimator;

    new-instance p2, Landroid/view/animation/PathInterpolator;

    const v0, 0x3e0f5c29    # 0.14f

    const/high16 v1, 0x3f800000    # 1.0f

    const v2, 0x3e6147ae    # 0.22f

    const/4 v3, 0x0

    invoke-direct {p2, v2, v3, v0, v1}, Landroid/view/animation/PathInterpolator;-><init>(FFFF)V

    invoke-virtual {p1, p2}, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    .line 2358
    iget-object p1, p0, Lapp/flux/phone/Main$RowHolder;->motion:Landroid/animation/ValueAnimator;

    new-instance p2, Lapp/flux/phone/Main$RowHolder$$ExternalSyntheticLambda10;

    invoke-direct {p2, p0}, Lapp/flux/phone/Main$RowHolder$$ExternalSyntheticLambda10;-><init>(Lapp/flux/phone/Main$RowHolder;)V

    invoke-virtual {p1, p2}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    .line 2359
    iget-object p1, p0, Lapp/flux/phone/Main$RowHolder;->motion:Landroid/animation/ValueAnimator;

    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->start()V

    .line 2360
    return-void

    .line 2351
    :cond_4
    :goto_1
    invoke-virtual {p0, v0}, Lapp/flux/phone/Main$RowHolder;->drawActions(F)V

    .line 2352
    return-void
.end method
