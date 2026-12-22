.class public Lapp/flux/phone/Live;
.super Lapp/flux/phone/Base;
.source "Live.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lapp/flux/phone/Live$Tile;
    }
.end annotation


# instance fields
.field audioOpen:Z

.field background:Landroid/widget/FrameLayout;

.field beep:Landroid/media/ToneGenerator;

.field cachedPad:Landroid/widget/LinearLayout;

.field cancelDigit:Z

.field choosing:Z

.field closeResult:Ljava/lang/Runnable;

.field confirmed:Landroid/telecom/CallAudioState;

.field connected:Z

.field current:Landroid/telecom/Call;

.field digits:Ljava/lang/String;

.field drawer:Landroid/widget/ScrollView;

.field ended:Z

.field expand:Landroid/animation/ValueAnimator;

.field expire:Ljava/lang/Runnable;

.field fixed:Landroid/widget/LinearLayout;

.field floatingPanel:Z

.field hadRecording:Z

.field lastLayout:Ljava/lang/String;

.field mini:Landroid/widget/LinearLayout;

.field minimizing:Z

.field more:Z

.field openHeight:I

.field order:Ljava/lang/String;

.field pad:Z

.field panel:Ljava/lang/String;

.field pending:I

.field pendingRecording:Landroid/telecom/Call;

.field photo:Ljava/lang/String;

.field portrait:Landroid/view/View;

.field prev:I

.field previousRoute:I

.field proximity:Landroid/os/PowerManager$WakeLock;

.field replies:Lapp/flux/phone/Base$CardDialog;

.field ringingControls:Landroid/widget/ScrollView;

.field routeRevision:I

.field ruleChecked:Landroid/telecom/Call;

.field safe:Landroid/graphics/Insets;

.field stopTone:Ljava/lang/Runnable;

.field swipePad:Z

.field swipeX:F

.field swipeY:F

.field tiles:[Lapp/flux/phone/Live$Tile;

.field final tones:Landroid/os/Handler;

.field tray:Landroid/widget/LinearLayout;


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 17
    invoke-direct {p0}, Lapp/flux/phone/Base;-><init>()V

    .line 20
    sget-object v0, Landroid/graphics/Insets;->NONE:Landroid/graphics/Insets;

    iput-object v0, p0, Lapp/flux/phone/Live;->safe:Landroid/graphics/Insets;

    .line 47
    const-string v0, ""

    iput-object v0, p0, Lapp/flux/phone/Live;->digits:Ljava/lang/String;

    .line 246
    iput-object v0, p0, Lapp/flux/phone/Live;->lastLayout:Ljava/lang/String;

    .line 285
    nop

    .line 286
    new-instance v1, Lapp/flux/phone/Live$$ExternalSyntheticLambda32;

    invoke-direct {v1, p0}, Lapp/flux/phone/Live$$ExternalSyntheticLambda32;-><init>(Lapp/flux/phone/Live;)V

    iput-object v1, p0, Lapp/flux/phone/Live;->closeResult:Ljava/lang/Runnable;

    .line 931
    const/4 v1, 0x1

    iput v1, p0, Lapp/flux/phone/Live;->previousRoute:I

    .line 933
    const/4 v1, 0x7

    new-array v1, v1, [Lapp/flux/phone/Live$Tile;

    iput-object v1, p0, Lapp/flux/phone/Live;->tiles:[Lapp/flux/phone/Live$Tile;

    .line 935
    nop

    .line 936
    new-instance v1, Lapp/flux/phone/Live$$ExternalSyntheticLambda33;

    invoke-direct {v1, p0}, Lapp/flux/phone/Live$$ExternalSyntheticLambda33;-><init>(Lapp/flux/phone/Live;)V

    iput-object v1, p0, Lapp/flux/phone/Live;->expire:Ljava/lang/Runnable;

    .line 1008
    iput-object v0, p0, Lapp/flux/phone/Live;->panel:Ljava/lang/String;

    .line 1293
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lapp/flux/phone/Live;->tones:Landroid/os/Handler;

    .line 17
    return-void
.end method

.method static synthetic lambda$14(Landroid/telecom/Call;Landroid/telecom/PhoneAccountHandle;)V
    .locals 1

    .line 722
    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Landroid/telecom/Call;->phoneAccountSelected(Landroid/telecom/PhoneAccountHandle;Z)V

    return-void
.end method

.method static synthetic lambda$34(Landroid/telecom/Call;)V
    .locals 2

    .line 1374
    invoke-virtual {p0}, Landroid/telecom/Call;->getConferenceableCalls()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    .line 1375
    invoke-virtual {p0}, Landroid/telecom/Call;->getConferenceableCalls()Ljava/util/List;

    move-result-object v0

    const/4 v1, 0x0

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/telecom/Call;

    invoke-virtual {p0, v0}, Landroid/telecom/Call;->conference(Landroid/telecom/Call;)V

    .line 1376
    :cond_0
    return-void
.end method


# virtual methods
.method accept(Landroid/content/Intent;)V
    .locals 6

    .line 71
    invoke-static {}, Lapp/flux/phone/Line;->main()Landroid/telecom/Call;

    move-result-object v0

    .line 72
    const-string v1, "message"

    invoke-virtual {p1}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    const/4 v2, 0x0

    const/4 v3, -0x1

    const-string v4, "id"

    if-eqz v1, :cond_0

    .line 73
    if-eqz v0, :cond_0

    .line 74
    invoke-virtual {p1, v4, v3}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    sget-object v5, Lapp/flux/phone/Line;->ids:Ljava/util/Map;

    invoke-interface {v5, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    invoke-virtual {v1, v5}, Ljava/lang/Integer;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 75
    invoke-virtual {p1, v2}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    .line 76
    iget-object p1, p0, Lapp/flux/phone/Live;->root:Landroid/widget/LinearLayout;

    .line 77
    new-instance v1, Lapp/flux/phone/Live$$ExternalSyntheticLambda9;

    invoke-direct {v1, p0, v0}, Lapp/flux/phone/Live$$ExternalSyntheticLambda9;-><init>(Lapp/flux/phone/Live;Landroid/telecom/Call;)V

    .line 76
    invoke-virtual {p1, v1}, Landroid/widget/LinearLayout;->post(Ljava/lang/Runnable;)Z

    .line 80
    return-void

    .line 82
    :cond_0
    const-string v1, "answer"

    invoke-virtual {p1}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v1, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 83
    if-eqz v0, :cond_1

    .line 84
    invoke-static {v0}, Lapp/flux/phone/Line;->state(Landroid/telecom/Call;)I

    move-result v1

    const/4 v5, 0x2

    if-ne v1, v5, :cond_1

    .line 85
    invoke-virtual {p1, v4, v3}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    sget-object v3, Lapp/flux/phone/Line;->ids:Ljava/util/Map;

    invoke-interface {v3, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/Integer;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 86
    invoke-virtual {p1, v2}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    .line 87
    const/4 p1, 0x0

    invoke-virtual {v0, p1}, Landroid/telecom/Call;->answer(I)V

    .line 89
    :cond_1
    return-void
.end method

.method action(Landroid/widget/LinearLayout;Ljava/lang/String;ILjava/lang/Runnable;)V
    .locals 5

    .line 1276
    invoke-virtual {p0}, Lapp/flux/phone/Live;->row()Landroid/widget/LinearLayout;

    move-result-object v0

    const/16 v1, 0x36

    const/4 v2, -0x1

    invoke-virtual {p0, p1, v0, v2, v1}, Lapp/flux/phone/Live;->put(Landroid/widget/LinearLayout;Landroid/view/View;II)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    .line 1277
    iget v1, p0, Lapp/flux/phone/Live;->SOFT:I

    const/16 v3, 0x18

    invoke-virtual {p0, v0, v1, v3}, Lapp/flux/phone/Live;->bg(Landroid/view/View;II)V

    .line 1278
    const/16 v1, 0x14

    const/4 v3, 0x0

    invoke-virtual {p0, v0, v1, v3}, Lapp/flux/phone/Live;->pad(Landroid/view/View;II)V

    .line 1279
    const/16 v1, 0x17

    iget v4, p0, Lapp/flux/phone/Live;->accent:I

    invoke-virtual {p0, p3, v1, v4}, Lapp/flux/phone/Live;->icon(III)Landroid/widget/TextView;

    move-result-object p3

    const/16 v1, 0x1c

    invoke-virtual {p0, v0, p3, v1, v2}, Lapp/flux/phone/Live;->put(Landroid/widget/LinearLayout;Landroid/view/View;II)Landroid/view/View;

    .line 1280
    const/16 p3, 0x10

    invoke-virtual {p0, v0, p3}, Lapp/flux/phone/Live;->gap(Landroid/widget/LinearLayout;I)V

    .line 1281
    iget v1, p0, Lapp/flux/phone/Live;->FG:I

    invoke-virtual {p0, p2, p3, v1}, Lapp/flux/phone/Live;->left(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object p2

    invoke-virtual {p0, v0, p2, v3, v2}, Lapp/flux/phone/Live;->put(Landroid/widget/LinearLayout;Landroid/view/View;II)Landroid/view/View;

    .line 1282
    nop

    .line 1283
    new-instance p2, Lapp/flux/phone/Live$$ExternalSyntheticLambda10;

    invoke-direct {p2, p0, p4}, Lapp/flux/phone/Live$$ExternalSyntheticLambda10;-><init>(Lapp/flux/phone/Live;Ljava/lang/Runnable;)V

    .line 1282
    invoke-virtual {v0, p2}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1286
    nop

    .line 1287
    new-instance p2, Landroid/graphics/drawable/RippleDrawable;

    .line 1288
    const p3, 0x30ffffff

    invoke-static {p3}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object p3

    const/high16 p4, 0x41c00000    # 24.0f

    invoke-virtual {p0, v2, p4}, Lapp/flux/phone/Live;->shape(IF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object p4

    .line 1287
    const/4 v1, 0x0

    invoke-direct {p2, p3, v1, p4}, Landroid/graphics/drawable/RippleDrawable;-><init>(Landroid/content/res/ColorStateList;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V

    .line 1286
    invoke-virtual {v0, p2}, Landroid/widget/LinearLayout;->setForeground(Landroid/graphics/drawable/Drawable;)V

    .line 1289
    const/16 p2, 0x8

    invoke-virtual {p0, p1, p2}, Lapp/flux/phone/Live;->gap(Landroid/widget/LinearLayout;I)V

    .line 1290
    return-void
.end method

.method applyBars(Landroid/graphics/Insets;)V
    .locals 4

    .line 38
    iput-object p1, p0, Lapp/flux/phone/Live;->safe:Landroid/graphics/Insets;

    .line 39
    iget-object v0, p0, Lapp/flux/phone/Live;->ringingControls:Landroid/widget/ScrollView;

    if-nez v0, :cond_0

    .line 40
    invoke-super {p0, p1}, Lapp/flux/phone/Base;->applyBars(Landroid/graphics/Insets;)V

    .line 41
    return-void

    .line 43
    :cond_0
    iget-object v0, p0, Lapp/flux/phone/Live;->root:Landroid/widget/LinearLayout;

    const/4 v1, 0x0

    invoke-virtual {v0, v1, v1, v1, v1}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 44
    iget-object v0, p0, Lapp/flux/phone/Live;->ringingControls:Landroid/widget/ScrollView;

    iget v1, p1, Landroid/graphics/Insets;->left:I

    iget v2, p1, Landroid/graphics/Insets;->top:I

    iget v3, p1, Landroid/graphics/Insets;->right:I

    iget p1, p1, Landroid/graphics/Insets;->bottom:I

    invoke-virtual {v0, v1, v2, v3, p1}, Landroid/widget/ScrollView;->setPadding(IIII)V

    .line 45
    return-void
.end method

.method audioChanged(Landroid/telecom/CallAudioState;)V
    .locals 4

    .line 261
    iput-object p1, p0, Lapp/flux/phone/Live;->confirmed:Landroid/telecom/CallAudioState;

    .line 262
    invoke-virtual {p0}, Lapp/flux/phone/Live;->isInPictureInPictureMode()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-static {}, Lapp/flux/phone/Line;->main()Landroid/telecom/Call;

    move-result-object v0

    if-eqz v0, :cond_0

    sget-object v0, Lapp/flux/phone/Line;->service:Lapp/flux/phone/Line;

    if-eqz v0, :cond_0

    .line 264
    :try_start_0
    invoke-static {}, Lapp/flux/phone/Line;->main()Landroid/telecom/Call;

    move-result-object v0

    invoke-virtual {p0, v0}, Lapp/flux/phone/Live;->miniParams(Landroid/telecom/Call;)Landroid/app/PictureInPictureParams;

    move-result-object v0

    invoke-virtual {p0, v0}, Lapp/flux/phone/Live;->setPictureInPictureParams(Landroid/app/PictureInPictureParams;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 265
    :catch_0
    move-exception v0

    :goto_0
    nop

    .line 267
    :cond_0
    iget-boolean v0, p0, Lapp/flux/phone/Live;->audioOpen:Z

    const/4 v1, 0x1

    if-eqz v0, :cond_1

    iget v0, p0, Lapp/flux/phone/Live;->routeRevision:I

    add-int/2addr v0, v1

    iput v0, p0, Lapp/flux/phone/Live;->routeRevision:I

    .line 268
    :cond_1
    const/4 v0, 0x0

    if-eqz p1, :cond_2

    invoke-virtual {p1}, Landroid/telecom/CallAudioState;->getRoute()I

    move-result v2

    iget v3, p0, Lapp/flux/phone/Live;->pending:I

    and-int/2addr v2, v3

    if-eqz v2, :cond_2

    .line 269
    iput v0, p0, Lapp/flux/phone/Live;->pending:I

    .line 270
    iget-object v2, p0, Lapp/flux/phone/Live;->tones:Landroid/os/Handler;

    iget-object v3, p0, Lapp/flux/phone/Live;->expire:Ljava/lang/Runnable;

    invoke-virtual {v2, v3}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 272
    :cond_2
    iget-object v2, p0, Lapp/flux/phone/Live;->current:Landroid/telecom/Call;

    if-eqz v2, :cond_5

    .line 273
    sget-object v2, Lapp/flux/phone/Line;->service:Lapp/flux/phone/Line;

    if-eqz v2, :cond_5

    .line 274
    if-eqz p1, :cond_5

    .line 275
    iget-object v2, p0, Lapp/flux/phone/Live;->current:Landroid/telecom/Call;

    invoke-static {}, Lapp/flux/phone/Line;->main()Landroid/telecom/Call;

    move-result-object v3

    if-ne v2, v3, :cond_5

    .line 276
    iget v2, p0, Lapp/flux/phone/Live;->prev:I

    const/4 v3, 0x2

    if-eq v2, v3, :cond_5

    .line 277
    iget-object v2, p0, Lapp/flux/phone/Live;->drawer:Landroid/widget/ScrollView;

    if-nez v2, :cond_3

    goto :goto_2

    .line 278
    :cond_3
    iget-object v2, p0, Lapp/flux/phone/Live;->current:Landroid/telecom/Call;

    invoke-virtual {p0, v2, p1, v1}, Lapp/flux/phone/Live;->syncControls(Landroid/telecom/Call;Landroid/telecom/CallAudioState;Z)V

    .line 279
    iget v2, p0, Lapp/flux/phone/Live;->pending:I

    const/16 v3, 0x8

    if-eq v2, v3, :cond_4

    invoke-virtual {p0, p1}, Lapp/flux/phone/Live;->audioRoute(Landroid/telecom/CallAudioState;)I

    move-result p1

    if-ne p1, v1, :cond_4

    iget p1, p0, Lapp/flux/phone/Live;->prev:I

    const/4 v2, 0x3

    if-eq p1, v2, :cond_4

    goto :goto_1

    :cond_4
    move v1, v0

    :goto_1
    invoke-virtual {p0, v1}, Lapp/flux/phone/Live;->near(Z)V

    .line 280
    return-void

    .line 277
    :cond_5
    :goto_2
    return-void
.end method

.method audioRoute(Landroid/telecom/CallAudioState;)I
    .locals 1

    .line 1570
    if-nez p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    invoke-virtual {p1}, Landroid/telecom/CallAudioState;->getRoute()I

    move-result p1

    .line 1571
    :goto_0
    sget-object v0, Lapp/flux/phone/Line;->service:Lapp/flux/phone/Line;

    if-nez v0, :cond_1

    goto :goto_1

    :cond_1
    sget-object v0, Lapp/flux/phone/Line;->service:Lapp/flux/phone/Line;

    invoke-virtual {v0, p1}, Lapp/flux/phone/Line;->currentRoute(I)I

    move-result p1

    :goto_1
    return p1
.end method

.method audioState()Landroid/telecom/CallAudioState;
    .locals 1

    .line 257
    iget-object v0, p0, Lapp/flux/phone/Live;->confirmed:Landroid/telecom/CallAudioState;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lapp/flux/phone/Live;->confirmed:Landroid/telecom/CallAudioState;

    goto :goto_0

    :cond_0
    sget-object v0, Lapp/flux/phone/Line;->service:Lapp/flux/phone/Line;

    if-nez v0, :cond_1

    const/4 v0, 0x0

    goto :goto_0

    :cond_1
    sget-object v0, Lapp/flux/phone/Line;->service:Lapp/flux/phone/Line;

    invoke-virtual {v0}, Lapp/flux/phone/Line;->getCallAudioState()Landroid/telecom/CallAudioState;

    move-result-object v0

    :goto_0
    return-object v0
.end method

.method available(ILandroid/telecom/Call;Landroid/telecom/CallAudioState;)Z
    .locals 2

    .line 952
    const/4 v0, 0x4

    const/4 v1, 0x1

    if-ne p1, v0, :cond_1

    .line 953
    invoke-virtual {p2}, Landroid/telecom/Call;->getDetails()Landroid/telecom/Call$Details;

    move-result-object p1

    invoke-virtual {p1, v1}, Landroid/telecom/Call$Details;->can(I)Z

    move-result p1

    if-nez p1, :cond_0

    invoke-static {p2}, Lapp/flux/phone/Line;->state(Landroid/telecom/Call;)I

    move-result p1

    const/4 p2, 0x3

    if-eq p1, p2, :cond_0

    const/4 p1, 0x0

    return p1

    :cond_0
    return v1

    .line 954
    :cond_1
    const/4 p2, 0x6

    if-ne p1, p2, :cond_2

    invoke-virtual {p0, p3}, Lapp/flux/phone/Live;->hasChoices(Landroid/telecom/CallAudioState;)Z

    move-result p1

    return p1

    .line 955
    :cond_2
    return v1
.end method

.method bottomSurface()I
    .locals 2

    .line 31
    iget v0, p0, Lapp/flux/phone/Live;->prev:I

    const/4 v1, 0x2

    if-eq v0, v1, :cond_1

    iget-boolean v0, p0, Lapp/flux/phone/Live;->floatingPanel:Z

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    iget v0, p0, Lapp/flux/phone/Live;->BAR:I

    goto :goto_1

    :cond_1
    :goto_0
    const/4 v0, 0x0

    :goto_1
    return v0
.end method

.method closed()V
    .locals 2

    .line 1256
    iget-object v0, p0, Lapp/flux/phone/Live;->drawer:Landroid/widget/ScrollView;

    const/4 v1, 0x4

    invoke-virtual {v0, v1}, Landroid/widget/ScrollView;->setVisibility(I)V

    .line 1257
    iget-boolean v0, p0, Lapp/flux/phone/Live;->floatingPanel:Z

    if-nez v0, :cond_0

    iget-object v0, p0, Lapp/flux/phone/Live;->fixed:Landroid/widget/LinearLayout;

    invoke-virtual {p0, v0}, Lapp/flux/phone/Live;->sheetSurface(Landroid/view/View;)V

    .line 1258
    :cond_0
    return-void
.end method

.method devices(Landroid/telecom/Call;)V
    .locals 2

    .line 1615
    sget-object v0, Lapp/flux/phone/Line;->service:Lapp/flux/phone/Line;

    if-eqz v0, :cond_1

    invoke-static {}, Lapp/flux/phone/Line;->main()Landroid/telecom/Call;

    move-result-object v0

    if-ne v0, p1, :cond_1

    invoke-virtual {p0}, Lapp/flux/phone/Live;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_1

    iget-boolean v0, p0, Lapp/flux/phone/Live;->ended:Z

    if-eqz v0, :cond_0

    goto :goto_0

    .line 1616
    :cond_0
    iget-boolean v0, p0, Lapp/flux/phone/Live;->audioOpen:Z

    const/4 v1, 0x1

    xor-int/2addr v0, v1

    iput-boolean v0, p0, Lapp/flux/phone/Live;->audioOpen:Z

    .line 1617
    const/4 v0, 0x0

    iput-boolean v0, p0, Lapp/flux/phone/Live;->more:Z

    iput-boolean v0, p0, Lapp/flux/phone/Live;->pad:Z

    .line 1618
    invoke-virtual {p0}, Lapp/flux/phone/Live;->audioState()Landroid/telecom/CallAudioState;

    move-result-object v0

    invoke-virtual {p0, p1, v0, v1}, Lapp/flux/phone/Live;->syncControls(Landroid/telecom/Call;Landroid/telecom/CallAudioState;Z)V

    .line 1619
    return-void

    .line 1615
    :cond_1
    :goto_0
    return-void
.end method

.method dismissPicker()V
    .locals 1

    .line 1560
    const/4 v0, 0x0

    iput-boolean v0, p0, Lapp/flux/phone/Live;->audioOpen:Z

    .line 1561
    return-void
.end method

.method public dispatchTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 6

    .line 1416
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    const/4 v1, 0x4

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-nez v0, :cond_4

    .line 1417
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawX()F

    move-result v0

    iput v0, p0, Lapp/flux/phone/Live;->swipeX:F

    .line 1418
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawY()F

    move-result v0

    iput v0, p0, Lapp/flux/phone/Live;->swipeY:F

    .line 1419
    iput-boolean v2, p0, Lapp/flux/phone/Live;->cancelDigit:Z

    .line 1420
    iput-boolean v2, p0, Lapp/flux/phone/Live;->swipePad:Z

    .line 1421
    iget-boolean v0, p0, Lapp/flux/phone/Live;->audioOpen:Z

    if-nez v0, :cond_0

    iget-boolean v0, p0, Lapp/flux/phone/Live;->pad:Z

    if-eqz v0, :cond_2

    :cond_0
    iget-object v0, p0, Lapp/flux/phone/Live;->drawer:Landroid/widget/ScrollView;

    if-eqz v0, :cond_2

    iget-object v0, p0, Lapp/flux/phone/Live;->drawer:Landroid/widget/ScrollView;

    invoke-virtual {v0}, Landroid/widget/ScrollView;->isShown()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 1422
    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    .line 1423
    nop

    .line 1424
    iget-object v4, p0, Lapp/flux/phone/Live;->drawer:Landroid/widget/ScrollView;

    invoke-virtual {v4, v0}, Landroid/widget/ScrollView;->getGlobalVisibleRect(Landroid/graphics/Rect;)Z

    move-result v4

    if-eqz v4, :cond_1

    .line 1425
    iget v4, p0, Lapp/flux/phone/Live;->swipeX:F

    float-to-int v4, v4

    iget v5, p0, Lapp/flux/phone/Live;->swipeY:F

    float-to-int v5, v5

    invoke-virtual {v0, v4, v5}, Landroid/graphics/Rect;->contains(II)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 1426
    iget-object v0, p0, Lapp/flux/phone/Live;->drawer:Landroid/widget/ScrollView;

    const/4 v4, -0x1

    invoke-virtual {v0, v4}, Landroid/widget/ScrollView;->canScrollVertically(I)Z

    move-result v0

    if-nez v0, :cond_1

    move v0, v3

    goto :goto_0

    :cond_1
    move v0, v2

    .line 1423
    :goto_0
    iput-boolean v0, p0, Lapp/flux/phone/Live;->swipePad:Z

    .line 1428
    :cond_2
    nop

    .line 1429
    iget-object v0, p0, Lapp/flux/phone/Live;->current:Landroid/telecom/Call;

    if-eqz v0, :cond_3

    .line 1430
    iget v0, p0, Lapp/flux/phone/Live;->prev:I

    if-ne v0, v1, :cond_3

    .line 1431
    iget-boolean v0, p0, Lapp/flux/phone/Live;->pad:Z

    if-nez v0, :cond_3

    .line 1432
    iget-boolean v0, p0, Lapp/flux/phone/Live;->more:Z

    if-nez v0, :cond_3

    .line 1433
    iget-boolean v0, p0, Lapp/flux/phone/Live;->audioOpen:Z

    if-nez v0, :cond_3

    .line 1434
    iget v0, p0, Lapp/flux/phone/Live;->swipeY:F

    iget-object v4, p0, Lapp/flux/phone/Live;->safe:Landroid/graphics/Insets;

    iget v4, v4, Landroid/graphics/Insets;->top:I

    const/high16 v5, 0x41f00000    # 30.0f

    invoke-virtual {p0, v5}, Lapp/flux/phone/Live;->d(F)I

    move-result v5

    add-int/2addr v4, v5

    int-to-float v4, v4

    cmpl-float v0, v0, v4

    if-lez v0, :cond_3

    .line 1435
    iget v0, p0, Lapp/flux/phone/Live;->swipeY:F

    iget-object v4, p0, Lapp/flux/phone/Live;->root:Landroid/widget/LinearLayout;

    invoke-virtual {v4}, Landroid/widget/LinearLayout;->getHeight()I

    move-result v4

    int-to-float v4, v4

    const v5, 0x3f07ae14    # 0.53f

    mul-float/2addr v4, v5

    cmpg-float v0, v0, v4

    if-gez v0, :cond_3

    .line 1436
    iget-object v0, p0, Lapp/flux/phone/Live;->prefs:Landroid/content/SharedPreferences;

    const-string v4, "minimize"

    invoke-interface {v0, v4, v3}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_3

    move v0, v3

    goto :goto_1

    :cond_3
    move v0, v2

    .line 1428
    :goto_1
    iput-boolean v0, p0, Lapp/flux/phone/Live;->minimizing:Z

    .line 1438
    :cond_4
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    const/4 v4, 0x5

    if-ne v0, v4, :cond_5

    iput-boolean v2, p0, Lapp/flux/phone/Live;->minimizing:Z

    iput-boolean v2, p0, Lapp/flux/phone/Live;->swipePad:Z

    .line 1439
    :cond_5
    iget-boolean v0, p0, Lapp/flux/phone/Live;->swipePad:Z

    if-eqz v0, :cond_7

    iget-boolean v0, p0, Lapp/flux/phone/Live;->cancelDigit:Z

    if-nez v0, :cond_7

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    const/4 v4, 0x2

    if-ne v0, v4, :cond_7

    .line 1440
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawY()F

    move-result v0

    iget v4, p0, Lapp/flux/phone/Live;->swipeY:F

    sub-float/2addr v0, v4

    .line 1441
    const/high16 v4, 0x41200000    # 10.0f

    invoke-virtual {p0, v4}, Lapp/flux/phone/Live;->d(F)I

    move-result v4

    neg-int v4, v4

    int-to-float v4, v4

    cmpg-float v4, v0, v4

    if-gez v4, :cond_6

    iput-boolean v2, p0, Lapp/flux/phone/Live;->swipePad:Z

    .line 1442
    :cond_6
    const/high16 v4, 0x41400000    # 12.0f

    invoke-virtual {p0, v4}, Lapp/flux/phone/Live;->d(F)I

    move-result v4

    int-to-float v4, v4

    cmpl-float v4, v0, v4

    if-lez v4, :cond_7

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawX()F

    move-result v4

    iget v5, p0, Lapp/flux/phone/Live;->swipeX:F

    sub-float/2addr v4, v5

    invoke-static {v4}, Ljava/lang/Math;->abs(F)F

    move-result v4

    const v5, 0x3fb33333    # 1.4f

    mul-float/2addr v4, v5

    cmpl-float v0, v0, v4

    if-lez v0, :cond_7

    .line 1443
    invoke-static {p1}, Landroid/view/MotionEvent;->obtain(Landroid/view/MotionEvent;)Landroid/view/MotionEvent;

    move-result-object v0

    .line 1444
    const/4 v4, 0x3

    invoke-virtual {v0, v4}, Landroid/view/MotionEvent;->setAction(I)V

    .line 1445
    invoke-super {p0, v0}, Lapp/flux/phone/Base;->dispatchTouchEvent(Landroid/view/MotionEvent;)Z

    .line 1446
    invoke-virtual {v0}, Landroid/view/MotionEvent;->recycle()V

    .line 1447
    iput-boolean v3, p0, Lapp/flux/phone/Live;->cancelDigit:Z

    .line 1450
    :cond_7
    iget-boolean v0, p0, Lapp/flux/phone/Live;->cancelDigit:Z

    if-eqz v0, :cond_a

    .line 1451
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    if-ne v0, v3, :cond_9

    .line 1452
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawY()F

    move-result p1

    iget v0, p0, Lapp/flux/phone/Live;->swipeY:F

    sub-float/2addr p1, v0

    const/high16 v0, 0x425c0000    # 55.0f

    invoke-virtual {p0, v0}, Lapp/flux/phone/Live;->d(F)I

    move-result v0

    int-to-float v0, v0

    cmpl-float p1, p1, v0

    if-lez p1, :cond_9

    .line 1453
    iget-boolean p1, p0, Lapp/flux/phone/Live;->pad:Z

    if-nez p1, :cond_8

    iget-boolean p1, p0, Lapp/flux/phone/Live;->audioOpen:Z

    if-eqz p1, :cond_9

    .line 1454
    :cond_8
    sget-object p1, Lapp/flux/phone/Line;->service:Lapp/flux/phone/Line;

    if-eqz p1, :cond_9

    .line 1455
    iget-object p1, p0, Lapp/flux/phone/Live;->current:Landroid/telecom/Call;

    if-eqz p1, :cond_9

    .line 1456
    iput-boolean v2, p0, Lapp/flux/phone/Live;->audioOpen:Z

    iput-boolean v2, p0, Lapp/flux/phone/Live;->pad:Z

    .line 1457
    iget-object p1, p0, Lapp/flux/phone/Live;->current:Landroid/telecom/Call;

    invoke-virtual {p0}, Lapp/flux/phone/Live;->audioState()Landroid/telecom/CallAudioState;

    move-result-object v0

    invoke-virtual {p0, p1, v0, v3}, Lapp/flux/phone/Live;->syncControls(Landroid/telecom/Call;Landroid/telecom/CallAudioState;Z)V

    .line 1459
    :cond_9
    return v3

    .line 1461
    :cond_a
    iget-boolean v0, p0, Lapp/flux/phone/Live;->minimizing:Z

    if-eqz v0, :cond_c

    .line 1462
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    if-ne v0, v3, :cond_c

    .line 1463
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawY()F

    move-result v0

    iget v4, p0, Lapp/flux/phone/Live;->swipeY:F

    sub-float/2addr v0, v4

    const/high16 v4, 0x42c80000    # 100.0f

    invoke-virtual {p0, v4}, Lapp/flux/phone/Live;->d(F)I

    move-result v4

    int-to-float v4, v4

    cmpl-float v0, v0, v4

    if-lez v0, :cond_c

    .line 1464
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawX()F

    move-result v0

    iget v4, p0, Lapp/flux/phone/Live;->swipeX:F

    sub-float/2addr v0, v4

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    const/high16 v4, 0x42820000    # 65.0f

    invoke-virtual {p0, v4}, Lapp/flux/phone/Live;->d(F)I

    move-result v4

    int-to-float v4, v4

    cmpg-float v0, v0, v4

    if-gez v0, :cond_c

    .line 1465
    iget-object v0, p0, Lapp/flux/phone/Live;->current:Landroid/telecom/Call;

    invoke-static {}, Lapp/flux/phone/Line;->main()Landroid/telecom/Call;

    move-result-object v4

    if-ne v0, v4, :cond_c

    .line 1466
    iget v0, p0, Lapp/flux/phone/Live;->prev:I

    if-ne v0, v1, :cond_c

    .line 1467
    iput-boolean v2, p0, Lapp/flux/phone/Live;->minimizing:Z

    .line 1468
    const-class p1, Landroid/app/KeyguardManager;

    invoke-virtual {p0, p1}, Lapp/flux/phone/Live;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/app/KeyguardManager;

    invoke-virtual {p1}, Landroid/app/KeyguardManager;->isKeyguardLocked()Z

    move-result p1

    if-eqz p1, :cond_b

    .line 1469
    const-string p1, "Unlock to minimize"

    invoke-virtual {p0, p1}, Lapp/flux/phone/Live;->toast(Ljava/lang/String;)V

    .line 1470
    return v3

    .line 1472
    :cond_b
    nop

    .line 1473
    new-instance p1, Landroid/content/Intent;

    const-class v0, Lapp/flux/phone/Main;

    invoke-direct {p1, p0, v0}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 1475
    nop

    .line 1474
    const/high16 v0, 0x34000000

    invoke-virtual {p1, v0}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    move-result-object p1

    .line 1472
    invoke-virtual {p0, p1}, Lapp/flux/phone/Live;->open(Landroid/content/Intent;)V

    .line 1478
    return v3

    .line 1480
    :cond_c
    invoke-super {p0, p1}, Lapp/flux/phone/Base;->dispatchTouchEvent(Landroid/view/MotionEvent;)Z

    move-result p1

    return p1
.end method

.method endResult()V
    .locals 22

    .line 300
    move-object/from16 v0, p0

    invoke-virtual/range {p0 .. p0}, Lapp/flux/phone/Live;->dismissPicker()V

    .line 301
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lapp/flux/phone/Live;->near(Z)V

    .line 302
    iget-boolean v2, v0, Lapp/flux/phone/Live;->ended:Z

    if-eqz v2, :cond_0

    return-void

    .line 303
    :cond_0
    invoke-virtual/range {p0 .. p0}, Lapp/flux/phone/Live;->isInPictureInPictureMode()Z

    move-result v2

    if-eqz v2, :cond_1

    .line 304
    invoke-virtual/range {p0 .. p0}, Lapp/flux/phone/Live;->finishAndRemoveTask()V

    .line 305
    return-void

    .line 307
    :cond_1
    iget-object v2, v0, Lapp/flux/phone/Live;->current:Landroid/telecom/Call;

    if-nez v2, :cond_2

    .line 308
    invoke-virtual/range {p0 .. p0}, Lapp/flux/phone/Live;->finishAndRemoveTask()V

    .line 309
    return-void

    .line 311
    :cond_2
    const/4 v2, 0x1

    iput-boolean v2, v0, Lapp/flux/phone/Live;->ended:Z

    .line 312
    iget-object v3, v0, Lapp/flux/phone/Live;->current:Landroid/telecom/Call;

    invoke-virtual {v3}, Landroid/telecom/Call;->getDetails()Landroid/telecom/Call$Details;

    move-result-object v3

    .line 313
    invoke-virtual {v3}, Landroid/telecom/Call$Details;->getDisconnectCause()Landroid/telecom/DisconnectCause;

    move-result-object v4

    .line 314
    if-nez v4, :cond_3

    move v5, v1

    goto :goto_0

    :cond_3
    invoke-virtual {v4}, Landroid/telecom/DisconnectCause;->getCode()I

    move-result v5

    .line 316
    :goto_0
    const-string v6, ""

    if-nez v4, :cond_4

    .line 317
    move-object v4, v6

    goto :goto_1

    .line 318
    :cond_4
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Landroid/telecom/DisconnectCause;->getReason()Ljava/lang/String;

    move-result-object v8

    invoke-static {v8}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v8

    invoke-direct {v7, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v8, " "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v4}, Landroid/telecom/DisconnectCause;->getLabel()Ljava/lang/CharSequence;

    move-result-object v9

    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v4}, Landroid/telecom/DisconnectCause;->getDescription()Ljava/lang/CharSequence;

    move-result-object v4

    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 315
    :goto_1
    nop

    .line 319
    invoke-virtual {v3}, Landroid/telecom/Call$Details;->getCallDirection()I

    move-result v7

    if-ne v7, v2, :cond_5

    move v7, v2

    goto :goto_2

    :cond_5
    move v7, v1

    .line 321
    :goto_2
    iget-boolean v8, v0, Lapp/flux/phone/Live;->connected:Z

    iget-object v9, v0, Lapp/flux/phone/Live;->prefs:Landroid/content/SharedPreferences;

    const-string v10, "busyFallback"

    invoke-interface {v9, v10, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v9

    invoke-static {v7, v8, v5, v4, v9}, Lapp/flux/phone/Rules;->result(ZZILjava/lang/String;Z)Z

    move-result v4

    .line 320
    nop

    .line 322
    iget-boolean v7, v0, Lapp/flux/phone/Live;->connected:Z

    if-eqz v7, :cond_6

    iget-object v7, v0, Lapp/flux/phone/Live;->prefs:Landroid/content/SharedPreferences;

    const-string v8, "endBuzz"

    invoke-interface {v7, v8, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v7

    if-eqz v7, :cond_6

    invoke-virtual/range {p0 .. p0}, Lapp/flux/phone/Live;->pulse()V

    .line 323
    :cond_6
    if-nez v4, :cond_7

    iget-object v7, v0, Lapp/flux/phone/Live;->prefs:Landroid/content/SharedPreferences;

    const-string v8, "summary"

    invoke-interface {v7, v8, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v7

    if-nez v7, :cond_7

    .line 324
    invoke-virtual/range {p0 .. p0}, Lapp/flux/phone/Live;->finishAndRemoveTask()V

    .line 325
    return-void

    .line 327
    :cond_7
    iget-object v7, v0, Lapp/flux/phone/Live;->expand:Landroid/animation/ValueAnimator;

    if-eqz v7, :cond_8

    iget-object v7, v0, Lapp/flux/phone/Live;->expand:Landroid/animation/ValueAnimator;

    invoke-virtual {v7}, Landroid/animation/ValueAnimator;->cancel()V

    .line 328
    :cond_8
    const/4 v7, 0x0

    iput-object v7, v0, Lapp/flux/phone/Live;->ringingControls:Landroid/widget/ScrollView;

    .line 329
    iput-boolean v2, v0, Lapp/flux/phone/Live;->floatingPanel:Z

    .line 330
    iget-object v7, v0, Lapp/flux/phone/Live;->safe:Landroid/graphics/Insets;

    invoke-virtual {v0, v7}, Lapp/flux/phone/Live;->applyBars(Landroid/graphics/Insets;)V

    .line 331
    iget-object v7, v0, Lapp/flux/phone/Live;->root:Landroid/widget/LinearLayout;

    invoke-virtual {v7}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 332
    iget-object v7, v0, Lapp/flux/phone/Live;->background:Landroid/widget/FrameLayout;

    invoke-virtual {v7}, Landroid/widget/FrameLayout;->removeAllViews()V

    .line 333
    iget-object v7, v0, Lapp/flux/phone/Live;->background:Landroid/widget/FrameLayout;

    iget v8, v0, Lapp/flux/phone/Live;->BG:I

    invoke-virtual {v7, v8}, Landroid/widget/FrameLayout;->setBackgroundColor(I)V

    .line 334
    invoke-virtual/range {p0 .. p0}, Lapp/flux/phone/Live;->getWindow()Landroid/view/Window;

    move-result-object v7

    iget v8, v0, Lapp/flux/phone/Live;->FG:I

    const v9, -0xe6e3df

    const/16 v10, 0x18

    if-ne v8, v9, :cond_9

    move v8, v10

    goto :goto_3

    :cond_9
    move v8, v1

    :goto_3
    invoke-virtual {v0, v7, v8, v10}, Lapp/flux/phone/Live;->bars(Landroid/view/Window;II)V

    .line 335
    iget-object v7, v0, Lapp/flux/phone/Live;->root:Landroid/widget/LinearLayout;

    const/16 v8, 0x1a

    invoke-virtual {v0, v7, v8}, Lapp/flux/phone/Live;->gap(Landroid/widget/LinearLayout;I)V

    .line 337
    if-eqz v4, :cond_a

    .line 338
    const-string v5, "Line busy"

    goto :goto_4

    .line 339
    :cond_a
    const/4 v7, 0x5

    if-ne v5, v7, :cond_b

    .line 340
    const-string v5, "Missed call"

    goto :goto_4

    .line 341
    :cond_b
    if-ne v5, v2, :cond_c

    .line 342
    const-string v5, "Call failed"

    goto :goto_4

    .line 343
    :cond_c
    const/4 v7, 0x6

    if-ne v5, v7, :cond_d

    const-string v5, "Call declined"

    goto :goto_4

    :cond_d
    const-string v5, "Call ended"

    .line 336
    :goto_4
    nop

    .line 344
    iget-object v7, v0, Lapp/flux/phone/Live;->root:Landroid/widget/LinearLayout;

    if-eqz v4, :cond_e

    iget v9, v0, Lapp/flux/phone/Live;->RED:I

    goto :goto_5

    :cond_e
    iget v9, v0, Lapp/flux/phone/Live;->accent:I

    :goto_5
    const/16 v11, 0x17

    invoke-virtual {v0, v5, v11, v9}, Lapp/flux/phone/Live;->txt(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v9

    const/4 v11, -0x2

    const/16 v12, 0x38

    invoke-virtual {v0, v7, v9, v11, v12}, Lapp/flux/phone/Live;->put(Landroid/widget/LinearLayout;Landroid/view/View;II)Landroid/view/View;

    move-result-object v7

    check-cast v7, Landroid/widget/TextView;

    .line 345
    invoke-virtual {v0, v7, v10, v1}, Lapp/flux/phone/Live;->pad(Landroid/view/View;II)V

    .line 346
    iget v9, v0, Lapp/flux/phone/Live;->CARD:I

    const/16 v10, 0x20

    invoke-virtual {v0, v7, v9, v10}, Lapp/flux/phone/Live;->bg(Landroid/view/View;II)V

    .line 347
    const/4 v9, 0x2

    invoke-virtual {v7, v9}, Landroid/widget/TextView;->setAccessibilityLiveRegion(I)V

    .line 348
    invoke-virtual {v7, v5}, Landroid/widget/TextView;->announceForAccessibility(Ljava/lang/CharSequence;)V

    .line 349
    iget-object v5, v0, Lapp/flux/phone/Live;->root:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v5, v8}, Lapp/flux/phone/Live;->gap(Landroid/widget/LinearLayout;I)V

    .line 350
    iget-object v5, v0, Lapp/flux/phone/Live;->root:Landroid/widget/LinearLayout;

    iget-object v8, v0, Lapp/flux/phone/Live;->current:Landroid/telecom/Call;

    invoke-static {v8}, Lapp/flux/phone/Line;->name(Landroid/telecom/Call;)Ljava/lang/String;

    move-result-object v8

    const/16 v11, 0x1d

    iget v13, v0, Lapp/flux/phone/Live;->FG:I

    invoke-virtual {v0, v8, v11, v13}, Lapp/flux/phone/Live;->txt(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v8

    const/4 v11, -0x1

    const/16 v13, 0x30

    invoke-virtual {v0, v5, v8, v11, v13}, Lapp/flux/phone/Live;->put(Landroid/widget/LinearLayout;Landroid/view/View;II)Landroid/view/View;

    move-result-object v5

    check-cast v5, Landroid/widget/TextView;

    .line 351
    const/16 v8, 0x10

    invoke-virtual {v0, v5, v8, v1}, Lapp/flux/phone/Live;->pad(Landroid/view/View;II)V

    .line 352
    iget-boolean v5, v0, Lapp/flux/phone/Live;->connected:Z

    const-wide/16 v14, 0x3e8

    if-eqz v5, :cond_10

    invoke-virtual {v3}, Landroid/telecom/Call$Details;->getConnectTimeMillis()J

    move-result-wide v16

    const-wide/16 v12, 0x0

    cmp-long v16, v16, v12

    if-lez v16, :cond_10

    .line 353
    nop

    .line 354
    iget-object v5, v0, Lapp/flux/phone/Live;->root:Landroid/widget/LinearLayout;

    .line 355
    nop

    .line 356
    new-instance v9, Ljava/lang/StringBuilder;

    .line 357
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v18

    invoke-virtual {v3}, Landroid/telecom/Call$Details;->getConnectTimeMillis()J

    move-result-wide v20

    sub-long v2, v18, v20

    invoke-static {v12, v13, v2, v3}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v2

    .line 358
    nop

    .line 357
    div-long/2addr v2, v14

    .line 356
    invoke-static {v2, v3}, Landroid/text/format/DateUtils;->formatElapsedTime(J)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v9, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 359
    iget-boolean v2, v0, Lapp/flux/phone/Live;->hadRecording:Z

    if-eqz v2, :cond_f

    const-string v6, "  \u00b7  Recorded"

    :cond_f
    invoke-virtual {v9, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    .line 356
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 360
    nop

    .line 361
    iget v3, v0, Lapp/flux/phone/Live;->DIM:I

    .line 355
    invoke-virtual {v0, v2, v8, v3}, Lapp/flux/phone/Live;->txt(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v2

    .line 362
    nop

    .line 363
    nop

    .line 353
    invoke-virtual {v0, v5, v2, v11, v10}, Lapp/flux/phone/Live;->put(Landroid/widget/LinearLayout;Landroid/view/View;II)Landroid/view/View;

    .line 364
    :cond_10
    iget-object v2, v0, Lapp/flux/phone/Live;->root:Landroid/widget/LinearLayout;

    invoke-virtual/range {p0 .. p0}, Lapp/flux/phone/Live;->col()Landroid/widget/LinearLayout;

    move-result-object v3

    invoke-virtual {v0, v2, v3, v11, v1}, Lapp/flux/phone/Live;->put(Landroid/widget/LinearLayout;Landroid/view/View;II)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/LinearLayout;

    .line 365
    const/16 v3, 0x11

    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 366
    iget-object v3, v0, Lapp/flux/phone/Live;->current:Landroid/telecom/Call;

    invoke-static {v3}, Lapp/flux/phone/Line;->number(Landroid/telecom/Call;)Ljava/lang/String;

    move-result-object v3

    .line 367
    nop

    .line 368
    nop

    .line 369
    iget-object v5, v0, Lapp/flux/phone/Live;->current:Landroid/telecom/Call;

    invoke-static {v5}, Lapp/flux/phone/Line;->name(Landroid/telecom/Call;)Ljava/lang/String;

    move-result-object v5

    iget-object v6, v0, Lapp/flux/phone/Live;->prefs:Landroid/content/SharedPreferences;

    new-instance v9, Ljava/lang/StringBuilder;

    const-string v10, "poster."

    invoke-direct {v9, v10}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v3}, Lapp/flux/phone/Live;->phoneKey(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    iget-object v10, v0, Lapp/flux/phone/Live;->photo:Ljava/lang/String;

    invoke-interface {v6, v9, v10}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    const/16 v9, 0x7c

    invoke-virtual {v0, v5, v6, v9}, Lapp/flux/phone/Live;->avatar(Ljava/lang/String;Ljava/lang/String;I)Lapp/flux/phone/Monogram;

    move-result-object v5

    .line 370
    nop

    .line 371
    nop

    .line 367
    invoke-virtual {v0, v2, v5, v9, v9}, Lapp/flux/phone/Live;->put(Landroid/widget/LinearLayout;Landroid/view/View;II)Landroid/view/View;

    .line 372
    iget-object v5, v0, Lapp/flux/phone/Live;->current:Landroid/telecom/Call;

    invoke-static {v5}, Lapp/flux/phone/Connect;->source(Landroid/telecom/Call;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    if-eqz v5, :cond_11

    .line 373
    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    if-nez v5, :cond_11

    .line 374
    const-class v5, Landroid/app/KeyguardManager;

    invoke-virtual {v0, v5}, Lapp/flux/phone/Live;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroid/app/KeyguardManager;

    invoke-virtual {v5}, Landroid/app/KeyguardManager;->isKeyguardLocked()Z

    move-result v5

    if-nez v5, :cond_11

    .line 375
    iget-object v5, v0, Lapp/flux/phone/Live;->root:Landroid/widget/LinearLayout;

    invoke-virtual/range {p0 .. p0}, Lapp/flux/phone/Live;->row()Landroid/widget/LinearLayout;

    move-result-object v6

    const/16 v9, 0x38

    invoke-virtual {v0, v5, v6, v11, v9}, Lapp/flux/phone/Live;->put(Landroid/widget/LinearLayout;Landroid/view/View;II)Landroid/view/View;

    move-result-object v5

    check-cast v5, Landroid/widget/LinearLayout;

    .line 376
    invoke-virtual {v0, v5, v8, v1}, Lapp/flux/phone/Live;->pad(Landroid/view/View;II)V

    .line 377
    nop

    .line 378
    nop

    .line 379
    nop

    .line 380
    nop

    .line 381
    nop

    .line 382
    iget v6, v0, Lapp/flux/phone/Live;->accent:I

    .line 383
    new-instance v9, Lapp/flux/phone/Live$$ExternalSyntheticLambda1;

    invoke-direct {v9, v0, v3}, Lapp/flux/phone/Live$$ExternalSyntheticLambda1;-><init>(Lapp/flux/phone/Live;Ljava/lang/String;)V

    .line 379
    const-string v10, "Call back"

    const v12, 0xe0b0

    invoke-virtual {v0, v10, v12, v6, v9}, Lapp/flux/phone/Live;->pill(Ljava/lang/String;IILjava/lang/Runnable;)Landroid/widget/LinearLayout;

    move-result-object v6

    .line 388
    nop

    .line 389
    nop

    .line 377
    invoke-virtual {v0, v5, v6, v1, v11}, Lapp/flux/phone/Live;->put(Landroid/widget/LinearLayout;Landroid/view/View;II)Landroid/view/View;

    .line 390
    const/16 v6, 0x8

    invoke-virtual {v0, v5, v6}, Lapp/flux/phone/Live;->gap(Landroid/widget/LinearLayout;I)V

    .line 391
    nop

    .line 392
    nop

    .line 393
    nop

    .line 394
    nop

    .line 395
    nop

    .line 396
    iget v6, v0, Lapp/flux/phone/Live;->SOFT:I

    .line 397
    new-instance v9, Lapp/flux/phone/Live$$ExternalSyntheticLambda2;

    invoke-direct {v9, v0, v3}, Lapp/flux/phone/Live$$ExternalSyntheticLambda2;-><init>(Lapp/flux/phone/Live;Ljava/lang/String;)V

    .line 393
    const-string v10, "Remind me"

    const v12, 0xe855

    invoke-virtual {v0, v10, v12, v6, v9}, Lapp/flux/phone/Live;->pill(Ljava/lang/String;IILjava/lang/Runnable;)Landroid/widget/LinearLayout;

    move-result-object v6

    .line 405
    nop

    .line 406
    nop

    .line 391
    invoke-virtual {v0, v5, v6, v1, v11}, Lapp/flux/phone/Live;->put(Landroid/widget/LinearLayout;Landroid/view/View;II)Landroid/view/View;

    .line 407
    iget-object v5, v0, Lapp/flux/phone/Live;->root:Landroid/widget/LinearLayout;

    const-string v6, "Call notes"

    iget v9, v0, Lapp/flux/phone/Live;->accent:I

    invoke-virtual {v0, v6, v8, v9}, Lapp/flux/phone/Live;->txt(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v6

    const/16 v9, 0x30

    invoke-virtual {v0, v5, v6, v11, v9}, Lapp/flux/phone/Live;->put(Landroid/widget/LinearLayout;Landroid/view/View;II)Landroid/view/View;

    move-result-object v5

    check-cast v5, Landroid/widget/TextView;

    .line 408
    nop

    .line 409
    nop

    .line 410
    new-instance v6, Lapp/flux/phone/Live$$ExternalSyntheticLambda3;

    invoke-direct {v6, v0, v3}, Lapp/flux/phone/Live$$ExternalSyntheticLambda3;-><init>(Lapp/flux/phone/Live;Ljava/lang/String;)V

    .line 408
    invoke-virtual {v0, v5, v6}, Lapp/flux/phone/Live;->click(Landroid/view/View;Ljava/lang/Runnable;)V

    .line 415
    :cond_11
    iget-object v3, v0, Lapp/flux/phone/Live;->root:Landroid/widget/LinearLayout;

    const-string v5, "Done"

    iget v6, v0, Lapp/flux/phone/Live;->FG:I

    invoke-virtual {v0, v5, v8, v6}, Lapp/flux/phone/Live;->txt(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v5

    const/16 v6, 0x36

    invoke-virtual {v0, v3, v5, v11, v6}, Lapp/flux/phone/Live;->put(Landroid/widget/LinearLayout;Landroid/view/View;II)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/TextView;

    .line 416
    new-instance v5, Lapp/flux/phone/Live$$ExternalSyntheticLambda4;

    invoke-direct {v5, v0}, Lapp/flux/phone/Live$$ExternalSyntheticLambda4;-><init>(Lapp/flux/phone/Live;)V

    invoke-virtual {v0, v3, v5}, Lapp/flux/phone/Live;->click(Landroid/view/View;Ljava/lang/Runnable;)V

    .line 417
    const/16 v3, 0xe

    invoke-virtual {v0, v7, v3, v1}, Lapp/flux/phone/Live;->enter(Landroid/view/View;II)V

    .line 418
    const/16 v3, 0x12

    const/16 v5, 0xf

    invoke-virtual {v0, v2, v3, v5}, Lapp/flux/phone/Live;->enter(Landroid/view/View;II)V

    .line 419
    iget-object v2, v0, Lapp/flux/phone/Live;->tones:Landroid/os/Handler;

    iget-object v3, v0, Lapp/flux/phone/Live;->closeResult:Ljava/lang/Runnable;

    iget-object v5, v0, Lapp/flux/phone/Live;->prefs:Landroid/content/SharedPreferences;

    const-string v6, "resultTime"

    const/4 v7, 0x4

    invoke-interface {v5, v6, v7}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v5

    int-to-long v5, v5

    mul-long/2addr v5, v14

    invoke-virtual {v2, v3, v5, v6}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 420
    if-eqz v4, :cond_13

    .line 421
    iget-object v2, v0, Lapp/flux/phone/Live;->prefs:Landroid/content/SharedPreferences;

    const-string v3, "busyTone"

    const/4 v4, 0x1

    invoke-interface {v2, v3, v4}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v2

    if-eqz v2, :cond_13

    .line 422
    const-class v2, Landroid/media/AudioManager;

    invoke-virtual {v0, v2}, Lapp/flux/phone/Live;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/media/AudioManager;

    invoke-virtual {v2}, Landroid/media/AudioManager;->getRingerMode()I

    move-result v2

    .line 423
    nop

    .line 422
    const/4 v3, 0x2

    if-ne v2, v3, :cond_13

    .line 425
    :try_start_0
    new-instance v2, Landroid/media/ToneGenerator;

    const/16 v3, 0x26

    invoke-direct {v2, v1, v3}, Landroid/media/ToneGenerator;-><init>(II)V

    iput-object v2, v0, Lapp/flux/phone/Live;->beep:Landroid/media/ToneGenerator;

    .line 426
    iget-object v2, v0, Lapp/flux/phone/Live;->beep:Landroid/media/ToneGenerator;

    .line 427
    nop

    :goto_6
    const/4 v3, 0x3

    if-lt v1, v3, :cond_12

    .line 437
    goto :goto_7

    .line 428
    :cond_12
    iget-object v3, v0, Lapp/flux/phone/Live;->tones:Landroid/os/Handler;

    .line 429
    new-instance v4, Lapp/flux/phone/Live$$ExternalSyntheticLambda5;

    invoke-direct {v4, v0, v2}, Lapp/flux/phone/Live$$ExternalSyntheticLambda5;-><init>(Lapp/flux/phone/Live;Landroid/media/ToneGenerator;)V

    .line 436
    mul-int/lit16 v5, v1, 0x127

    add-int/lit8 v5, v5, 0x78

    int-to-long v5, v5

    .line 428
    invoke-virtual {v3, v4, v5, v6}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    .line 427
    add-int/lit8 v1, v1, 0x1

    goto :goto_6

    .line 437
    :catch_0
    move-exception v0

    .line 440
    :cond_13
    :goto_7
    return-void
.end method

.method fillAudioTray(Landroid/telecom/Call;)V
    .locals 19

    .line 1622
    move-object/from16 v9, p0

    new-instance v10, Ljava/util/ArrayList;

    invoke-direct {v10}, Ljava/util/ArrayList;-><init>()V

    .line 1623
    new-instance v11, Ljava/util/ArrayList;

    invoke-direct {v11}, Ljava/util/ArrayList;-><init>()V

    .line 1624
    new-instance v12, Ljava/util/ArrayList;

    invoke-direct {v12}, Ljava/util/ArrayList;-><init>()V

    .line 1625
    new-instance v13, Ljava/util/ArrayList;

    invoke-direct {v13}, Ljava/util/ArrayList;-><init>()V

    .line 1627
    :try_start_0
    sget-object v0, Lapp/flux/phone/Line;->service:Lapp/flux/phone/Line;

    invoke-virtual {v0, v10, v11, v12, v13}, Lapp/flux/phone/Line;->options(Ljava/util/List;Ljava/util/List;Ljava/util/List;Ljava/util/List;)V
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    .line 1628
    goto :goto_0

    :catch_0
    move-exception v0

    .line 1629
    invoke-virtual {v10}, Ljava/util/ArrayList;->clear()V

    .line 1631
    :goto_0
    iget-object v0, v9, Lapp/flux/phone/Live;->tray:Landroid/widget/LinearLayout;

    .line 1632
    invoke-virtual/range {p0 .. p0}, Lapp/flux/phone/Live;->row()Landroid/widget/LinearLayout;

    move-result-object v1

    const/16 v2, 0x34

    const/4 v14, -0x1

    invoke-virtual {v9, v0, v1, v14, v2}, Lapp/flux/phone/Live;->put(Landroid/widget/LinearLayout;Landroid/view/View;II)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/LinearLayout;

    .line 1633
    const/16 v15, 0x8

    const/4 v8, 0x0

    invoke-virtual {v9, v1, v15, v8}, Lapp/flux/phone/Live;->pad(Landroid/view/View;II)V

    .line 1634
    const/16 v2, 0x16

    iget v3, v9, Lapp/flux/phone/Live;->FG:I

    const-string v4, "Call audio"

    invoke-virtual {v9, v4, v2, v3}, Lapp/flux/phone/Live;->left(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v2

    invoke-virtual {v9, v1, v2, v8, v14}, Lapp/flux/phone/Live;->put(Landroid/widget/LinearLayout;Landroid/view/View;II)Landroid/view/View;

    .line 1635
    iget v2, v9, Lapp/flux/phone/Live;->DIM:I

    new-instance v3, Lapp/flux/phone/Live$$ExternalSyntheticLambda34;

    invoke-direct {v3, v9}, Lapp/flux/phone/Live$$ExternalSyntheticLambda34;-><init>(Lapp/flux/phone/Live;)V

    const v4, 0xe5cf

    const-string v5, "Hide call audio"

    invoke-virtual {v9, v4, v5, v2, v3}, Lapp/flux/phone/Live;->btn(ILjava/lang/String;ILjava/lang/Runnable;)Landroid/widget/TextView;

    move-result-object v2

    const/16 v3, 0x30

    invoke-virtual {v9, v1, v2, v3, v3}, Lapp/flux/phone/Live;->put(Landroid/widget/LinearLayout;Landroid/view/View;II)Landroid/view/View;

    .line 1636
    invoke-virtual {v10}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    const/16 v1, 0xf

    iget v2, v9, Lapp/flux/phone/Live;->DIM:I

    const-string v3, "No audio devices available"

    invoke-virtual {v9, v3, v1, v2}, Lapp/flux/phone/Live;->txt(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v1

    const/16 v2, 0x38

    invoke-virtual {v9, v0, v1, v14, v2}, Lapp/flux/phone/Live;->put(Landroid/widget/LinearLayout;Landroid/view/View;II)Landroid/view/View;

    .line 1637
    :cond_0
    invoke-virtual {v9, v0, v15}, Lapp/flux/phone/Live;->gap(Landroid/widget/LinearLayout;I)V

    .line 1638
    move v7, v8

    :goto_1
    invoke-virtual {v10}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-lt v7, v1, :cond_1

    .line 1673
    invoke-virtual {v9, v0, v15}, Lapp/flux/phone/Live;->gap(Landroid/widget/LinearLayout;I)V

    .line 1674
    return-void

    .line 1639
    :cond_1
    nop

    .line 1640
    invoke-virtual {v13, v7}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Boolean;

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v5

    .line 1641
    invoke-virtual {v12, v7}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v6

    .line 1642
    invoke-virtual/range {p0 .. p0}, Lapp/flux/phone/Live;->row()Landroid/widget/LinearLayout;

    move-result-object v1

    const/16 v2, 0x3c

    invoke-virtual {v9, v0, v1, v14, v2}, Lapp/flux/phone/Live;->put(Landroid/widget/LinearLayout;Landroid/view/View;II)Landroid/view/View;

    move-result-object v1

    move-object v4, v1

    check-cast v4, Landroid/widget/LinearLayout;

    .line 1643
    const/16 v1, 0x10

    invoke-virtual {v9, v4, v1, v8}, Lapp/flux/phone/Live;->pad(Landroid/view/View;II)V

    .line 1644
    if-eqz v5, :cond_2

    iget v2, v9, Lapp/flux/phone/Live;->onAccent:I

    goto :goto_2

    :cond_2
    iget v2, v9, Lapp/flux/phone/Live;->FG:I

    .line 1645
    :goto_2
    if-eqz v5, :cond_3

    iget v3, v9, Lapp/flux/phone/Live;->accent:I

    goto :goto_3

    :cond_3
    iget v3, v9, Lapp/flux/phone/Live;->SOFT:I

    :goto_3
    if-eqz v5, :cond_4

    const/16 v15, 0x1c

    goto :goto_4

    :cond_4
    const/16 v16, 0x11

    move/from16 v15, v16

    :goto_4
    invoke-virtual {v9, v4, v3, v15}, Lapp/flux/phone/Live;->bg(Landroid/view/View;II)V

    .line 1646
    invoke-static {v6}, Lapp/flux/phone/Routes;->glyph(I)I

    move-result v3

    const/16 v15, 0x18

    invoke-virtual {v9, v3, v15, v2}, Lapp/flux/phone/Live;->icon(III)Landroid/widget/TextView;

    move-result-object v3

    const/16 v15, 0x1e

    invoke-virtual {v9, v4, v3, v15, v14}, Lapp/flux/phone/Live;->put(Landroid/widget/LinearLayout;Landroid/view/View;II)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/TextView;

    iget-object v15, v9, Lapp/flux/phone/Live;->controlSymbols:Landroid/graphics/Typeface;

    invoke-virtual {v3, v15}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 1647
    const/16 v3, 0xc

    invoke-virtual {v9, v4, v3}, Lapp/flux/phone/Live;->gap(Landroid/widget/LinearLayout;I)V

    .line 1648
    invoke-virtual {v10, v7}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    invoke-virtual {v9, v3, v1, v2}, Lapp/flux/phone/Live;->left(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v1

    invoke-virtual {v9, v4, v1, v8, v14}, Lapp/flux/phone/Live;->put(Landroid/widget/LinearLayout;Landroid/view/View;II)Landroid/view/View;

    .line 1649
    if-eqz v5, :cond_5

    const v1, 0xe5ca

    const/16 v3, 0x17

    invoke-virtual {v9, v1, v3, v2}, Lapp/flux/phone/Live;->icon(III)Landroid/widget/TextView;

    move-result-object v1

    const/16 v2, 0x1c

    invoke-virtual {v9, v4, v1, v2, v14}, Lapp/flux/phone/Live;->put(Landroid/widget/LinearLayout;Landroid/view/View;II)Landroid/view/View;

    .line 1650
    :cond_5
    invoke-virtual {v4, v5}, Landroid/widget/LinearLayout;->setSelected(Z)V

    .line 1651
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-virtual {v10, v7}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-static {v2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    if-eqz v5, :cond_6

    const-string v2, ", selected"

    goto :goto_5

    :cond_6
    const-string v2, ""

    :goto_5
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v4, v1}, Landroid/widget/LinearLayout;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 1652
    nop

    .line 1653
    nop

    .line 1654
    new-instance v15, Lapp/flux/phone/Live$$ExternalSyntheticLambda35;

    move-object v1, v15

    move-object/from16 v2, p0

    move-object/from16 v3, p1

    move-object/from16 v16, v4

    move/from16 v17, v7

    move-object v7, v11

    move/from16 v18, v8

    move/from16 v8, v17

    invoke-direct/range {v1 .. v8}, Lapp/flux/phone/Live$$ExternalSyntheticLambda35;-><init>(Lapp/flux/phone/Live;Landroid/telecom/Call;Landroid/widget/LinearLayout;ZILjava/util/ArrayList;I)V

    .line 1652
    move-object/from16 v1, v16

    invoke-virtual {v9, v1, v15}, Lapp/flux/phone/Live;->click(Landroid/view/View;Ljava/lang/Runnable;)V

    .line 1671
    add-int/lit8 v7, v17, 0x1

    invoke-virtual {v10}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-ge v7, v1, :cond_7

    const/4 v1, 0x5

    invoke-virtual {v9, v0, v1}, Lapp/flux/phone/Live;->gap(Landroid/widget/LinearLayout;I)V

    .line 1638
    :cond_7
    move/from16 v8, v18

    const/16 v15, 0x8

    goto/16 :goto_1
.end method

.method fillTray(Landroid/telecom/Call;Landroid/telecom/CallAudioState;I)V
    .locals 6

    .line 1344
    iget-object v0, p0, Lapp/flux/phone/Live;->tray:Landroid/widget/LinearLayout;

    .line 1345
    iget-boolean v1, p0, Lapp/flux/phone/Live;->more:Z

    if-eqz v1, :cond_b

    .line 1346
    invoke-static {p1}, Lapp/flux/phone/Connect;->source(Landroid/telecom/Call;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    const/4 v2, 0x4

    if-eqz v1, :cond_0

    invoke-static {p1}, Lapp/flux/phone/Line;->state(Landroid/telecom/Call;)I

    move-result v1

    if-ne v1, v2, :cond_0

    .line 1347
    new-instance v1, Lapp/flux/phone/Live$$ExternalSyntheticLambda24;

    invoke-direct {v1, p0, p1}, Lapp/flux/phone/Live$$ExternalSyntheticLambda24;-><init>(Lapp/flux/phone/Live;Landroid/telecom/Call;)V

    const-string v3, "Flux AI"

    const v4, 0xe838

    invoke-virtual {p0, v0, v3, v4, v1}, Lapp/flux/phone/Live;->action(Landroid/widget/LinearLayout;Ljava/lang/String;ILjava/lang/Runnable;)V

    .line 1348
    :cond_0
    invoke-static {p1}, Lapp/flux/phone/Connect;->source(Landroid/telecom/Call;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-static {p1}, Lapp/flux/phone/Line;->state(Landroid/telecom/Call;)I

    move-result v1

    if-ne v1, v2, :cond_2

    .line 1349
    nop

    .line 1350
    nop

    .line 1351
    sget-object v1, Lapp/flux/phone/Line;->service:Lapp/flux/phone/Line;

    iget-object v1, v1, Lapp/flux/phone/Line;->recorder:Lapp/flux/phone/Recorder;

    invoke-virtual {v1, p1}, Lapp/flux/phone/Recorder;->owns(Landroid/telecom/Call;)Z

    move-result v1

    if-eqz v1, :cond_1

    const-string v1, "Stop recording"

    goto :goto_0

    :cond_1
    const-string v1, "Record call"

    .line 1352
    :goto_0
    nop

    .line 1353
    new-instance v3, Lapp/flux/phone/Live$$ExternalSyntheticLambda25;

    invoke-direct {v3, p0, p1}, Lapp/flux/phone/Live$$ExternalSyntheticLambda25;-><init>(Lapp/flux/phone/Live;Landroid/telecom/Call;)V

    .line 1349
    const v4, 0xe061

    invoke-virtual {p0, v0, v1, v4, v3}, Lapp/flux/phone/Live;->action(Landroid/widget/LinearLayout;Ljava/lang/String;ILjava/lang/Runnable;)V

    .line 1354
    :cond_2
    invoke-static {p1}, Lapp/flux/phone/Line;->state(Landroid/telecom/Call;)I

    move-result v1

    if-ne v1, v2, :cond_3

    .line 1355
    invoke-virtual {p0}, Lapp/flux/phone/Live;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v1

    const-string v2, "android.software.picture_in_picture"

    invoke-virtual {v1, v2}, Landroid/content/pm/PackageManager;->hasSystemFeature(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_3

    .line 1356
    new-instance v1, Lapp/flux/phone/Live$$ExternalSyntheticLambda26;

    invoke-direct {v1, p0, p1}, Lapp/flux/phone/Live$$ExternalSyntheticLambda26;-><init>(Lapp/flux/phone/Live;Landroid/telecom/Call;)V

    const-string v2, "Mini call window"

    const v3, 0xe8aa

    invoke-virtual {p0, v0, v2, v3, v1}, Lapp/flux/phone/Live;->action(Landroid/widget/LinearLayout;Ljava/lang/String;ILjava/lang/Runnable;)V

    .line 1357
    :cond_3
    iget-object v1, p0, Lapp/flux/phone/Live;->tiles:[Lapp/flux/phone/Live$Tile;

    const/4 v2, 0x2

    aget-object v1, v1, v2

    const/4 v2, 0x6

    if-nez v1, :cond_4

    iget-object v1, p0, Lapp/flux/phone/Live;->tiles:[Lapp/flux/phone/Live$Tile;

    aget-object v1, v1, v2

    if-nez v1, :cond_4

    invoke-virtual {p0, p2}, Lapp/flux/phone/Live;->hasChoices(Landroid/telecom/CallAudioState;)Z

    move-result v1

    if-nez v1, :cond_4

    .line 1358
    new-instance v1, Lapp/flux/phone/Live$$ExternalSyntheticLambda27;

    invoke-direct {v1, p0, p1}, Lapp/flux/phone/Live$$ExternalSyntheticLambda27;-><init>(Lapp/flux/phone/Live;Landroid/telecom/Call;)V

    const-string v3, "Audio devices"

    const v4, 0xe1a7

    invoke-virtual {p0, v0, v3, v4, v1}, Lapp/flux/phone/Live;->action(Landroid/widget/LinearLayout;Ljava/lang/String;ILjava/lang/Runnable;)V

    .line 1359
    :cond_4
    invoke-static {p1}, Lapp/flux/phone/Line;->number(Landroid/telecom/Call;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_5

    new-instance v1, Lapp/flux/phone/Live$$ExternalSyntheticLambda28;

    invoke-direct {v1, p0, p1}, Lapp/flux/phone/Live$$ExternalSyntheticLambda28;-><init>(Lapp/flux/phone/Live;Landroid/telecom/Call;)V

    const-string v3, "Call notes"

    const v4, 0xe3c9

    invoke-virtual {p0, v0, v3, v4, v1}, Lapp/flux/phone/Live;->action(Landroid/widget/LinearLayout;Ljava/lang/String;ILjava/lang/Runnable;)V

    .line 1360
    :cond_5
    const/4 v1, 0x0

    :goto_1
    const/4 v3, 0x7

    const/4 v4, 0x3

    if-lt v1, v3, :cond_9

    .line 1365
    sget-object p2, Lapp/flux/phone/Line;->lines:Ljava/util/ArrayList;

    invoke-virtual {p2}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_6
    :goto_2
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-nez p2, :cond_8

    .line 1368
    invoke-virtual {p1}, Landroid/telecom/Call;->getConferenceableCalls()Ljava/util/List;

    move-result-object p2

    invoke-interface {p2}, Ljava/util/List;->isEmpty()Z

    move-result p2

    if-nez p2, :cond_7

    .line 1369
    nop

    .line 1370
    nop

    .line 1371
    nop

    .line 1372
    nop

    .line 1373
    new-instance p2, Lapp/flux/phone/Live$$ExternalSyntheticLambda31;

    invoke-direct {p2, p1}, Lapp/flux/phone/Live$$ExternalSyntheticLambda31;-><init>(Landroid/telecom/Call;)V

    .line 1369
    const-string p1, "Merge calls"

    const p3, 0xe252

    invoke-virtual {p0, v0, p1, p3, p2}, Lapp/flux/phone/Live;->action(Landroid/widget/LinearLayout;Ljava/lang/String;ILjava/lang/Runnable;)V

    .line 1377
    :cond_7
    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result p1

    if-nez p1, :cond_b

    .line 1378
    const/16 p1, 0x10

    iget p2, p0, Lapp/flux/phone/Live;->DIM:I

    const-string p3, "No other actions available"

    invoke-virtual {p0, p3, p1, p2}, Lapp/flux/phone/Live;->txt(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object p1

    const/4 p2, -0x1

    const/16 p3, 0x38

    invoke-virtual {p0, v0, p1, p2, p3}, Lapp/flux/phone/Live;->put(Landroid/widget/LinearLayout;Landroid/view/View;II)Landroid/view/View;

    goto :goto_3

    .line 1365
    :cond_8
    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Landroid/telecom/Call;

    .line 1366
    if-eq p2, p1, :cond_6

    invoke-static {p2}, Lapp/flux/phone/Line;->state(Landroid/telecom/Call;)I

    move-result p3

    if-ne p3, v4, :cond_6

    .line 1367
    new-instance p3, Ljava/lang/StringBuilder;

    const-string v1, "Swap \u00b7 "

    invoke-direct {p3, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {p2}, Lapp/flux/phone/Line;->name(Landroid/telecom/Call;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v1, Lapp/flux/phone/Live$$ExternalSyntheticLambda30;

    invoke-direct {v1, p2}, Lapp/flux/phone/Live$$ExternalSyntheticLambda30;-><init>(Landroid/telecom/Call;)V

    const p2, 0xe0d7

    invoke-virtual {p0, v0, p3, p2, v1}, Lapp/flux/phone/Live;->action(Landroid/widget/LinearLayout;Ljava/lang/String;ILjava/lang/Runnable;)V

    goto :goto_2

    .line 1361
    :cond_9
    nop

    .line 1362
    if-eq v1, v4, :cond_a

    if-eq v1, v2, :cond_a

    iget-object v3, p0, Lapp/flux/phone/Live;->tiles:[Lapp/flux/phone/Live$Tile;

    aget-object v3, v3, v1

    if-nez v3, :cond_a

    invoke-virtual {p0, v1, p1, p2}, Lapp/flux/phone/Live;->available(ILandroid/telecom/Call;Landroid/telecom/CallAudioState;)Z

    move-result v3

    if-eqz v3, :cond_a

    .line 1363
    invoke-virtual {p0, v1, p1, p3}, Lapp/flux/phone/Live;->title(ILandroid/telecom/Call;I)Ljava/lang/String;

    move-result-object v3

    sget-object v4, Lapp/flux/phone/Controls;->icons:[I

    aget v4, v4, v1

    new-instance v5, Lapp/flux/phone/Live$$ExternalSyntheticLambda29;

    invoke-direct {v5, p0, v1, p1}, Lapp/flux/phone/Live$$ExternalSyntheticLambda29;-><init>(Lapp/flux/phone/Live;ILandroid/telecom/Call;)V

    invoke-virtual {p0, v0, v3, v4, v5}, Lapp/flux/phone/Live;->action(Landroid/widget/LinearLayout;Ljava/lang/String;ILjava/lang/Runnable;)V

    .line 1360
    :cond_a
    add-int/lit8 v1, v1, 0x1

    goto/16 :goto_1

    .line 1380
    :cond_b
    :goto_3
    return-void
.end method

.method hasChoices(Landroid/telecom/CallAudioState;)Z
    .locals 3

    .line 1576
    invoke-virtual {p0, p1}, Lapp/flux/phone/Live;->audioRoute(Landroid/telecom/CallAudioState;)I

    move-result v0

    .line 1577
    const/4 v1, 0x0

    if-nez p1, :cond_0

    move p1, v1

    goto :goto_0

    :cond_0
    invoke-virtual {p1}, Landroid/telecom/CallAudioState;->getSupportedRouteMask()I

    move-result p1

    .line 1578
    :goto_0
    sget-object v2, Lapp/flux/phone/Line;->service:Lapp/flux/phone/Line;

    if-eqz v2, :cond_1

    sget-object v2, Lapp/flux/phone/Line;->service:Lapp/flux/phone/Line;

    invoke-virtual {v2}, Lapp/flux/phone/Line;->bluetoothAvailable()Z

    move-result v2

    if-eqz v2, :cond_1

    const/4 v1, 0x1

    .line 1575
    :cond_1
    invoke-static {v0, p1, v1}, Lapp/flux/phone/Routes;->chooser(IIZ)Z

    move-result p1

    return p1
.end method

.method hideAudio()V
    .locals 3

    .line 1564
    const/4 v0, 0x0

    iput-boolean v0, p0, Lapp/flux/phone/Live;->audioOpen:Z

    .line 1565
    sget-object v0, Lapp/flux/phone/Line;->service:Lapp/flux/phone/Line;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lapp/flux/phone/Live;->current:Landroid/telecom/Call;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lapp/flux/phone/Live;->current:Landroid/telecom/Call;

    invoke-static {}, Lapp/flux/phone/Line;->main()Landroid/telecom/Call;

    move-result-object v1

    if-ne v0, v1, :cond_0

    iget-boolean v0, p0, Lapp/flux/phone/Live;->ended:Z

    if-nez v0, :cond_0

    .line 1566
    iget-object v0, p0, Lapp/flux/phone/Live;->current:Landroid/telecom/Call;

    invoke-virtual {p0}, Lapp/flux/phone/Live;->audioState()Landroid/telecom/CallAudioState;

    move-result-object v1

    const/4 v2, 0x1

    invoke-virtual {p0, v0, v1, v2}, Lapp/flux/phone/Live;->syncControls(Landroid/telecom/Call;Landroid/telecom/CallAudioState;Z)V

    .line 1567
    :cond_0
    return-void
.end method

.method incoming(Landroid/widget/LinearLayout;Landroid/telecom/Call;I)V
    .locals 4

    .line 1383
    invoke-static {p2}, Lapp/flux/phone/Connect;->source(Landroid/telecom/Call;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-static {p2}, Lapp/flux/phone/Line;->number(Landroid/telecom/Call;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    .line 1384
    nop

    .line 1385
    nop

    .line 1386
    nop

    .line 1387
    nop

    .line 1388
    nop

    .line 1389
    iget v0, p0, Lapp/flux/phone/Live;->CARD:I

    .line 1390
    new-instance v1, Lapp/flux/phone/Live$$ExternalSyntheticLambda36;

    invoke-direct {v1, p0, p2}, Lapp/flux/phone/Live$$ExternalSyntheticLambda36;-><init>(Lapp/flux/phone/Live;Landroid/telecom/Call;)V

    .line 1386
    const-string v2, "Message"

    const v3, 0xe0c9

    invoke-virtual {p0, v2, v3, v0, v1}, Lapp/flux/phone/Live;->pill(Ljava/lang/String;IILjava/lang/Runnable;)Landroid/widget/LinearLayout;

    move-result-object v0

    .line 1393
    nop

    .line 1394
    nop

    .line 1384
    const/16 v1, 0x9e

    const/16 v2, 0x2e

    invoke-virtual {p0, p1, v0, v1, v2}, Lapp/flux/phone/Live;->put(Landroid/widget/LinearLayout;Landroid/view/View;II)Landroid/view/View;

    .line 1396
    :cond_0
    const/16 v0, 0x12

    invoke-virtual {p0, p1, v0}, Lapp/flux/phone/Live;->gap(Landroid/widget/LinearLayout;I)V

    .line 1397
    invoke-virtual {p0}, Lapp/flux/phone/Live;->col()Landroid/widget/LinearLayout;

    move-result-object v0

    const/4 v1, -0x1

    const/4 v2, -0x2

    invoke-virtual {p0, p1, v0, v1, v2}, Lapp/flux/phone/Live;->put(Landroid/widget/LinearLayout;Landroid/view/View;II)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    .line 1398
    const/16 v1, 0xc

    const/4 v2, 0x0

    invoke-virtual {p0, v0, v1, v2}, Lapp/flux/phone/Live;->pad(Landroid/view/View;II)V

    .line 1399
    nop

    .line 1400
    nop

    .line 1401
    nop

    .line 1402
    new-instance v1, Lapp/flux/phone/Live$$ExternalSyntheticLambda37;

    invoke-direct {v1, p0, p2}, Lapp/flux/phone/Live$$ExternalSyntheticLambda37;-><init>(Lapp/flux/phone/Live;Landroid/telecom/Call;)V

    .line 1405
    new-instance v2, Lapp/flux/phone/Live$$ExternalSyntheticLambda38;

    invoke-direct {v2, p0, p2}, Lapp/flux/phone/Live$$ExternalSyntheticLambda38;-><init>(Lapp/flux/phone/Live;Landroid/telecom/Call;)V

    .line 1399
    invoke-virtual {p0, v0, p3, v1, v2}, Lapp/flux/phone/Live;->ringActions(Landroid/widget/LinearLayout;ILjava/lang/Runnable;Ljava/lang/Runnable;)V

    .line 1408
    const/16 p2, 0x18

    invoke-virtual {p0, p1, p2}, Lapp/flux/phone/Live;->gap(Landroid/widget/LinearLayout;I)V

    .line 1409
    return-void
.end method

.method synthetic lambda$0$app-flux-phone-Live()V
    .locals 1

    .line 287
    iget-boolean v0, p0, Lapp/flux/phone/Live;->ended:Z

    if-eqz v0, :cond_0

    invoke-static {}, Lapp/flux/phone/Line;->main()Landroid/telecom/Call;

    move-result-object v0

    if-nez v0, :cond_0

    invoke-virtual {p0}, Lapp/flux/phone/Live;->finishAndRemoveTask()V

    .line 288
    :cond_0
    return-void
.end method

.method synthetic lambda$1$app-flux-phone-Live()V
    .locals 2

    .line 937
    const/4 v0, 0x0

    iput v0, p0, Lapp/flux/phone/Live;->pending:I

    .line 938
    iget-object v0, p0, Lapp/flux/phone/Live;->current:Landroid/telecom/Call;

    if-eqz v0, :cond_0

    .line 939
    iget-object v0, p0, Lapp/flux/phone/Live;->current:Landroid/telecom/Call;

    invoke-static {}, Lapp/flux/phone/Line;->main()Landroid/telecom/Call;

    move-result-object v1

    if-ne v0, v1, :cond_0

    .line 940
    iget-object v0, p0, Lapp/flux/phone/Live;->drawer:Landroid/widget/ScrollView;

    if-eqz v0, :cond_0

    .line 941
    iget v0, p0, Lapp/flux/phone/Live;->prev:I

    const/4 v1, 0x2

    if-eq v0, v1, :cond_0

    invoke-virtual {p0}, Lapp/flux/phone/Live;->audioState()Landroid/telecom/CallAudioState;

    move-result-object v0

    invoke-virtual {p0, v0}, Lapp/flux/phone/Live;->audioChanged(Landroid/telecom/CallAudioState;)V

    .line 942
    :cond_0
    return-void
.end method

.method synthetic lambda$10$app-flux-phone-Live(Landroid/telecom/Call;Ljava/lang/String;)V
    .locals 4

    .line 467
    invoke-virtual {p0}, Lapp/flux/phone/Live;->isInPictureInPictureMode()Z

    move-result v0

    if-nez v0, :cond_5

    .line 468
    sget-object v0, Lapp/flux/phone/Line;->ui:Lapp/flux/phone/Live;

    if-ne v0, p0, :cond_5

    .line 469
    invoke-static {}, Lapp/flux/phone/Line;->main()Landroid/telecom/Call;

    move-result-object v0

    if-ne v0, p1, :cond_5

    .line 470
    sget-object v0, Lapp/flux/phone/Line;->service:Lapp/flux/phone/Line;

    if-eqz v0, :cond_5

    .line 471
    iget-object v0, p0, Lapp/flux/phone/Live;->ai:Lapp/flux/phone/FluxAI;

    iget-object v0, v0, Lapp/flux/phone/FluxAI;->session:Lapp/flux/phone/CaptionSession;

    if-nez v0, :cond_5

    .line 472
    sget-object v0, Lapp/flux/phone/Line;->service:Lapp/flux/phone/Line;

    iget-object v0, v0, Lapp/flux/phone/Line;->recorder:Lapp/flux/phone/Recorder;

    invoke-virtual {v0}, Lapp/flux/phone/Recorder;->active()Z

    move-result v0

    if-nez v0, :cond_5

    .line 473
    invoke-static {p1}, Lapp/flux/phone/Line;->state(Landroid/telecom/Call;)I

    move-result v0

    const/4 v1, 0x4

    if-ne v0, v1, :cond_5

    .line 474
    sget-object v0, Lapp/flux/phone/Line;->lines:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_5

    .line 475
    const-class v0, Landroid/app/KeyguardManager;

    invoke-virtual {p0, v0}, Lapp/flux/phone/Live;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/KeyguardManager;

    invoke-virtual {v0}, Landroid/app/KeyguardManager;->isKeyguardLocked()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_2

    .line 477
    :cond_0
    :try_start_0
    const-class v0, Landroid/telephony/TelephonyManager;

    invoke-virtual {p0, v0}, Lapp/flux/phone/Live;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/telephony/TelephonyManager;

    .line 478
    invoke-static {p1}, Lapp/flux/phone/Line;->number(Landroid/telecom/Call;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/telephony/TelephonyManager;->isEmergencyNumber(Ljava/lang/String;)Z

    move-result v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    if-eqz v0, :cond_1

    return-void

    .line 482
    :cond_1
    iget-object v0, p0, Lapp/flux/phone/Live;->prefs:Landroid/content/SharedPreferences;

    const-string v1, "autoCapture"

    const/4 v2, 0x0

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_4

    iget-object v0, p0, Lapp/flux/phone/Live;->prefs:Landroid/content/SharedPreferences;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v3, "consent."

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-interface {v0, p2, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p2

    if-nez p2, :cond_2

    goto :goto_1

    .line 484
    :cond_2
    sget-object p2, Lapp/flux/phone/Line;->service:Lapp/flux/phone/Line;

    iget-object p2, p2, Lapp/flux/phone/Line;->recorder:Lapp/flux/phone/Recorder;

    invoke-virtual {p2, p0, p1}, Lapp/flux/phone/Recorder;->start(Lapp/flux/phone/Live;Landroid/telecom/Call;)Z

    move-result p1

    if-eqz p1, :cond_3

    invoke-virtual {p0}, Lapp/flux/phone/Live;->recordChanged()V

    goto :goto_0

    .line 485
    :cond_3
    const-string p1, "Recording unavailable"

    invoke-virtual {p0, p1}, Lapp/flux/phone/Live;->toast(Ljava/lang/String;)V

    .line 486
    :goto_0
    return-void

    .line 483
    :cond_4
    :goto_1
    return-void

    .line 479
    :catch_0
    move-exception p1

    .line 480
    return-void

    .line 475
    :cond_5
    :goto_2
    return-void
.end method

.method synthetic lambda$11$app-flux-phone-Live(Landroid/telecom/Call;)V
    .locals 0

    .line 651
    invoke-virtual {p0, p1}, Lapp/flux/phone/Live;->record(Landroid/telecom/Call;)V

    return-void
.end method

.method synthetic lambda$12$app-flux-phone-Live(Landroid/telecom/Call;)V
    .locals 1

    .line 665
    sget-object v0, Lapp/flux/phone/Line;->service:Lapp/flux/phone/Line;

    if-eqz v0, :cond_0

    sget-object v0, Lapp/flux/phone/Line;->service:Lapp/flux/phone/Line;

    iget-object v0, v0, Lapp/flux/phone/Line;->recorder:Lapp/flux/phone/Recorder;

    invoke-virtual {v0, p1}, Lapp/flux/phone/Recorder;->owns(Landroid/telecom/Call;)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 666
    sget-object p1, Lapp/flux/phone/Line;->service:Lapp/flux/phone/Line;

    iget-object p1, p1, Lapp/flux/phone/Line;->recorder:Lapp/flux/phone/Recorder;

    invoke-virtual {p1}, Lapp/flux/phone/Recorder;->mark()V

    .line 667
    const-string p1, "Bookmark added"

    invoke-virtual {p0, p1}, Lapp/flux/phone/Live;->toast(Ljava/lang/String;)V

    .line 669
    :cond_0
    return-void
.end method

.method synthetic lambda$13$app-flux-phone-Live(Landroid/telecom/Call;)V
    .locals 0

    .line 696
    invoke-static {p1}, Lapp/flux/phone/Line;->number(Landroid/telecom/Call;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lapp/flux/phone/Live;->note(Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$15$app-flux-phone-Live(Ljava/lang/String;Landroid/telecom/Call;Landroid/widget/ImageView;Landroid/widget/FrameLayout;ZLandroid/widget/TextView;Landroid/widget/LinearLayout;ZLandroid/widget/LinearLayout;Landroid/view/View;ZILandroid/widget/FrameLayout;)V
    .locals 13

    .line 764
    move-object v0, p0

    move-object/from16 v1, p3

    move/from16 v2, p5

    move-object/from16 v3, p7

    move-object/from16 v4, p10

    sget-object v5, Lapp/flux/phone/Live;->cache:Landroid/util/LruCache;

    move-object v6, p1

    invoke-virtual {v5, p1}, Landroid/util/LruCache;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroid/graphics/Bitmap;

    .line 765
    if-eqz v5, :cond_8

    .line 766
    iget-object v6, v0, Lapp/flux/phone/Live;->current:Landroid/telecom/Call;

    move-object v7, p2

    if-ne v6, v7, :cond_8

    .line 767
    invoke-virtual/range {p3 .. p3}, Landroid/widget/ImageView;->getParent()Landroid/view/ViewParent;

    move-result-object v6

    iget-object v7, v0, Lapp/flux/phone/Live;->background:Landroid/widget/FrameLayout;

    if-ne v6, v7, :cond_8

    .line 768
    invoke-virtual/range {p4 .. p4}, Landroid/widget/FrameLayout;->getParent()Landroid/view/ViewParent;

    move-result-object v6

    iget-object v7, v0, Lapp/flux/phone/Live;->root:Landroid/widget/LinearLayout;

    if-ne v6, v7, :cond_8

    .line 769
    invoke-virtual {p0}, Lapp/flux/phone/Live;->isDestroyed()Z

    move-result v6

    if-nez v6, :cond_8

    .line 770
    invoke-virtual {p0, v1, v5, v2}, Lapp/flux/phone/Live;->setCover(Landroid/widget/ImageView;Landroid/graphics/Bitmap;Z)V

    .line 771
    iget-object v6, v0, Lapp/flux/phone/Live;->prefs:Landroid/content/SharedPreferences;

    const-string v7, "kinetic"

    const/4 v8, 0x0

    invoke-interface {v6, v7, v8}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v6

    const/4 v7, -0x1

    const/4 v9, 0x1

    if-eqz v6, :cond_0

    .line 772
    iget-object v6, v0, Lapp/flux/phone/Live;->prefs:Landroid/content/SharedPreferences;

    const-string v10, "motionStyle"

    invoke-interface {v6, v10, v8}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v6

    const/4 v10, 0x2

    if-eq v6, v10, :cond_0

    .line 773
    invoke-static {}, Landroid/animation/ValueAnimator;->areAnimatorsEnabled()Z

    move-result v6

    if-eqz v6, :cond_0

    .line 774
    iget-object v6, v0, Lapp/flux/phone/Live;->background:Landroid/widget/FrameLayout;

    .line 775
    new-instance v10, Lapp/flux/phone/Motion$Aurora;

    invoke-direct {v10, p0, v5}, Lapp/flux/phone/Motion$Aurora;-><init>(Lapp/flux/phone/Base;Landroid/graphics/Bitmap;)V

    new-instance v11, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v11, v7, v7}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    .line 774
    invoke-virtual {v6, v10, v9, v11}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)V

    .line 776
    :cond_0
    iget-object v6, v0, Lapp/flux/phone/Live;->background:Landroid/widget/FrameLayout;

    const/high16 v10, -0x1000000

    invoke-virtual {v6, v10}, Landroid/widget/FrameLayout;->setBackgroundColor(I)V

    .line 777
    iget-object v6, v0, Lapp/flux/phone/Live;->prefs:Landroid/content/SharedPreferences;

    const-string v10, "brightness"

    const/16 v11, 0x64

    invoke-interface {v6, v10, v11}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v6

    int-to-float v6, v6

    const/high16 v10, 0x42c80000    # 100.0f

    div-float/2addr v6, v10

    invoke-virtual {v1, v6}, Landroid/widget/ImageView;->setAlpha(F)V

    .line 778
    invoke-virtual {p0}, Lapp/flux/phone/Live;->getWindow()Landroid/view/Window;

    move-result-object v1

    const/16 v6, 0x8

    invoke-virtual {p0, v1, v8, v6}, Lapp/flux/phone/Live;->bars(Landroid/view/Window;II)V

    .line 779
    iget v1, v0, Lapp/flux/phone/Live;->FG:I

    const v10, -0xe6e3df

    if-ne v1, v10, :cond_3

    .line 780
    move-object/from16 v1, p6

    invoke-virtual {v1, v7}, Landroid/widget/TextView;->setTextColor(I)V

    .line 781
    move v1, v8

    :goto_0
    invoke-virtual/range {p7 .. p7}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v10

    if-lt v1, v10, :cond_1

    .line 784
    if-eqz p8, :cond_3

    iget v1, v0, Lapp/flux/phone/Live;->BAR:I

    const/16 v3, 0x1a

    move-object/from16 v10, p9

    invoke-virtual {p0, v10, v1, v3}, Lapp/flux/phone/Live;->bg(Landroid/view/View;II)V

    goto :goto_1

    .line 782
    :cond_1
    move-object/from16 v10, p9

    invoke-virtual {v3, v1}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v11

    instance-of v11, v11, Landroid/widget/TextView;

    if-eqz v11, :cond_2

    .line 783
    invoke-virtual {v3, v1}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v11

    check-cast v11, Landroid/widget/TextView;

    invoke-virtual {v11, v7}, Landroid/widget/TextView;->setTextColor(I)V

    .line 781
    :cond_2
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 787
    :cond_3
    :goto_1
    invoke-virtual {v4, v8}, Landroid/view/View;->setVisibility(I)V

    .line 788
    if-nez v2, :cond_5

    .line 789
    if-eqz p8, :cond_4

    if-nez p11, :cond_4

    if-nez p12, :cond_5

    iget-object v0, v0, Lapp/flux/phone/Live;->prefs:Landroid/content/SharedPreferences;

    const-string v1, "incomingShape"

    invoke-interface {v0, v1}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_5

    .line 790
    :cond_4
    const/4 v0, 0x4

    move-object/from16 v1, p13

    invoke-virtual {v1, v0}, Landroid/widget/FrameLayout;->setVisibility(I)V

    goto :goto_4

    .line 791
    :cond_5
    if-eqz v2, :cond_8

    .line 792
    nop

    .line 793
    move v0, v8

    move v1, v0

    move v2, v1

    move v3, v2

    :goto_2
    if-lt v0, v6, :cond_6

    .line 802
    div-int/lit8 v1, v1, 0x40

    div-int/lit8 v2, v2, 0x40

    div-int/lit8 v3, v3, 0x40

    invoke-static {v1, v2, v3}, Landroid/graphics/Color;->rgb(III)I

    move-result v0

    const v1, 0x3ee147ae    # 0.44f

    const v2, -0xe6e5e5

    invoke-static {v2, v0, v1}, Lapp/flux/phone/Live;->tone(IIF)I

    move-result v0

    .line 803
    const v1, 0xffffff

    and-int/2addr v0, v1

    const/high16 v1, -0x44000000    # -0.0078125f

    or-int/2addr v0, v1

    invoke-virtual {v4, v0}, Landroid/view/View;->setBackgroundColor(I)V

    goto :goto_4

    .line 794
    :cond_6
    move v7, v8

    :goto_3
    if-lt v7, v6, :cond_7

    .line 793
    add-int/lit8 v0, v0, 0x1

    goto :goto_2

    .line 796
    :cond_7
    nop

    .line 797
    invoke-virtual {v5}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v10

    mul-int/lit8 v11, v0, 0x2

    add-int/2addr v11, v9

    mul-int/2addr v10, v11

    div-int/lit8 v10, v10, 0x10

    invoke-virtual {v5}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v11

    mul-int/lit8 v12, v7, 0x2

    add-int/2addr v12, v9

    mul-int/2addr v11, v12

    div-int/lit8 v11, v11, 0x10

    .line 796
    invoke-virtual {v5, v10, v11}, Landroid/graphics/Bitmap;->getPixel(II)I

    move-result v10

    .line 795
    nop

    .line 798
    invoke-static {v10}, Landroid/graphics/Color;->red(I)I

    move-result v11

    add-int/2addr v1, v11

    .line 799
    invoke-static {v10}, Landroid/graphics/Color;->green(I)I

    move-result v11

    add-int/2addr v2, v11

    .line 800
    invoke-static {v10}, Landroid/graphics/Color;->blue(I)I

    move-result v10

    add-int/2addr v3, v10

    .line 794
    add-int/lit8 v7, v7, 0x1

    goto :goto_3

    .line 806
    :cond_8
    :goto_4
    return-void
.end method

.method synthetic lambda$16$app-flux-phone-Live(Ljava/lang/String;ZLjava/lang/String;Landroid/telecom/Call;Ljava/lang/String;Ljava/lang/Runnable;)V
    .locals 1

    .line 814
    :try_start_0
    invoke-virtual {p0, p1, p2}, Lapp/flux/phone/Live;->readCover(Ljava/lang/String;Z)Landroid/graphics/Bitmap;

    move-result-object p1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 815
    goto :goto_0

    :catch_0
    move-exception v0

    .line 816
    if-eqz p3, :cond_1

    :try_start_1
    invoke-virtual {p3, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_1

    iget-object p1, p0, Lapp/flux/phone/Live;->current:Landroid/telecom/Call;

    if-eq p1, p4, :cond_0

    goto :goto_2

    .line 818
    :cond_0
    invoke-virtual {p0, p3, p2}, Lapp/flux/phone/Live;->readCover(Ljava/lang/String;Z)Landroid/graphics/Bitmap;

    move-result-object p1

    .line 820
    :goto_0
    sget-object p2, Lapp/flux/phone/Live;->cache:Landroid/util/LruCache;

    invoke-virtual {p2, p5, p1}, Landroid/util/LruCache;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 821
    invoke-virtual {p0, p6}, Lapp/flux/phone/Live;->runOnUiThread(Ljava/lang/Runnable;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_1

    .line 822
    :catch_1
    move-exception p1

    :goto_1
    nop

    .line 824
    return-void

    .line 817
    :cond_1
    :goto_2
    return-void
.end method

.method synthetic lambda$17$app-flux-phone-Live(ILandroid/widget/FrameLayout;Landroid/view/View;IIIIIIII)V
    .locals 0

    .line 829
    sub-int/2addr p7, p5

    int-to-float p3, p7

    add-int/lit8 p1, p1, 0x24

    int-to-float p1, p1

    invoke-virtual {p0, p1}, Lapp/flux/phone/Live;->d(F)I

    move-result p1

    int-to-float p1, p1

    div-float/2addr p3, p1

    const/high16 p1, 0x3f800000    # 1.0f

    invoke-static {p1, p3}, Ljava/lang/Math;->min(FF)F

    move-result p3

    .line 830
    invoke-virtual {p2, p3}, Landroid/widget/FrameLayout;->setScaleX(F)V

    .line 831
    invoke-virtual {p2, p3}, Landroid/widget/FrameLayout;->setScaleY(F)V

    .line 832
    const/high16 p4, 0x40800000    # 4.0f

    mul-float/2addr p3, p4

    invoke-static {p1, p3}, Ljava/lang/Math;->min(FF)F

    move-result p1

    invoke-virtual {p2, p1}, Landroid/widget/FrameLayout;->setAlpha(F)V

    .line 833
    return-void
.end method

.method synthetic lambda$18$app-flux-phone-Live(ILandroid/telecom/Call;)V
    .locals 0

    .line 908
    invoke-virtual {p0, p1, p2}, Lapp/flux/phone/Live;->perform(ILandroid/telecom/Call;)V

    return-void
.end method

.method synthetic lambda$2$app-flux-phone-Live(Landroid/telecom/Call;)V
    .locals 1

    .line 78
    invoke-virtual {p0}, Lapp/flux/phone/Live;->isDestroyed()Z

    move-result v0

    if-nez v0, :cond_0

    invoke-virtual {p0}, Lapp/flux/phone/Live;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_0

    invoke-virtual {p0, p1}, Lapp/flux/phone/Live;->quickReply(Landroid/telecom/Call;)V

    .line 79
    :cond_0
    return-void
.end method

.method synthetic lambda$20$app-flux-phone-Live(Landroid/telecom/Call;)V
    .locals 1

    .line 919
    const/4 v0, 0x3

    invoke-virtual {p0, v0, p1}, Lapp/flux/phone/Live;->perform(ILandroid/telecom/Call;)V

    return-void
.end method

.method synthetic lambda$21$app-flux-phone-Live(Landroid/view/View;IIIIIIII)V
    .locals 0

    .line 923
    iget-object p2, p0, Lapp/flux/phone/Live;->drawer:Landroid/widget/ScrollView;

    invoke-virtual {p2}, Landroid/widget/ScrollView;->getParent()Landroid/view/ViewParent;

    move-result-object p2

    if-ne p1, p2, :cond_0

    sub-int/2addr p5, p3

    sub-int/2addr p9, p7

    if-eq p5, p9, :cond_0

    iget p1, p0, Lapp/flux/phone/Live;->openHeight:I

    if-lez p1, :cond_0

    .line 924
    iget p1, p0, Lapp/flux/phone/Live;->openHeight:I

    iget-object p2, p0, Lapp/flux/phone/Live;->drawer:Landroid/widget/ScrollView;

    invoke-virtual {p2}, Landroid/widget/ScrollView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p2

    iget p2, p2, Landroid/view/ViewGroup$LayoutParams;->height:I

    invoke-virtual {p0, p1, p2}, Lapp/flux/phone/Live;->position(II)V

    .line 925
    :cond_0
    return-void
.end method

.method synthetic lambda$22$app-flux-phone-Live(ILandroid/animation/ValueAnimator;)V
    .locals 0

    .line 1233
    invoke-virtual {p2}, Landroid/animation/ValueAnimator;->getAnimatedValue()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/lang/Integer;

    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result p2

    invoke-virtual {p0, p2, p1}, Lapp/flux/phone/Live;->position(II)V

    return-void
.end method

.method synthetic lambda$23$app-flux-phone-Live(Ljava/lang/Runnable;Landroid/view/View;)V
    .locals 0

    .line 1284
    sget-object p2, Lapp/flux/phone/Line;->service:Lapp/flux/phone/Line;

    if-eqz p2, :cond_0

    iget-boolean p2, p0, Lapp/flux/phone/Live;->more:Z

    if-eqz p2, :cond_0

    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    .line 1285
    :cond_0
    return-void
.end method

.method synthetic lambda$24$app-flux-phone-Live(Landroid/telecom/Call;)V
    .locals 2

    .line 1312
    sget-object v0, Lapp/flux/phone/Line;->service:Lapp/flux/phone/Line;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lapp/flux/phone/Live;->current:Landroid/telecom/Call;

    if-ne v0, p1, :cond_0

    .line 1313
    const/4 v0, 0x0

    iput-boolean v0, p0, Lapp/flux/phone/Live;->pad:Z

    .line 1314
    invoke-virtual {p0}, Lapp/flux/phone/Live;->audioState()Landroid/telecom/CallAudioState;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {p0, p1, v0, v1}, Lapp/flux/phone/Live;->syncControls(Landroid/telecom/Call;Landroid/telecom/CallAudioState;Z)V

    .line 1316
    :cond_0
    return-void
.end method

.method synthetic lambda$25$app-flux-phone-Live(Landroid/telecom/Call;Landroid/widget/TextView;Ljava/lang/String;)V
    .locals 2

    .line 1324
    const/4 v0, 0x0

    invoke-virtual {p3, v0}, Ljava/lang/String;->charAt(I)C

    move-result p3

    .line 1325
    iget-boolean v0, p0, Lapp/flux/phone/Live;->pad:Z

    if-eqz v0, :cond_2

    iget-object v0, p0, Lapp/flux/phone/Live;->current:Landroid/telecom/Call;

    if-ne v0, p1, :cond_2

    invoke-static {}, Lapp/flux/phone/Line;->main()Landroid/telecom/Call;

    move-result-object v0

    if-eq v0, p1, :cond_0

    goto :goto_0

    .line 1326
    :cond_0
    iget-object v0, p0, Lapp/flux/phone/Live;->digits:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lapp/flux/phone/Live;->digits:Ljava/lang/String;

    .line 1327
    iget-object v0, p0, Lapp/flux/phone/Live;->digits:Ljava/lang/String;

    invoke-virtual {p2, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1328
    iget-object v0, p0, Lapp/flux/phone/Live;->stopTone:Ljava/lang/Runnable;

    if-eqz v0, :cond_1

    .line 1329
    iget-object v0, p0, Lapp/flux/phone/Live;->tones:Landroid/os/Handler;

    iget-object v1, p0, Lapp/flux/phone/Live;->stopTone:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 1330
    iget-object v0, p0, Lapp/flux/phone/Live;->stopTone:Ljava/lang/Runnable;

    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    .line 1332
    :cond_1
    invoke-virtual {p1, p3}, Landroid/telecom/Call;->playDtmfTone(C)V

    .line 1333
    invoke-virtual {p0, p2}, Lapp/flux/phone/Live;->digitPulse(Landroid/widget/TextView;)V

    .line 1334
    nop

    .line 1335
    new-instance p2, Lapp/flux/phone/Live$$ExternalSyntheticLambda8;

    invoke-direct {p2, p0, p1}, Lapp/flux/phone/Live$$ExternalSyntheticLambda8;-><init>(Lapp/flux/phone/Live;Landroid/telecom/Call;)V

    .line 1334
    iput-object p2, p0, Lapp/flux/phone/Live;->stopTone:Ljava/lang/Runnable;

    .line 1339
    iget-object p1, p0, Lapp/flux/phone/Live;->tones:Landroid/os/Handler;

    iget-object p2, p0, Lapp/flux/phone/Live;->stopTone:Ljava/lang/Runnable;

    const-wide/16 v0, 0x73

    invoke-virtual {p1, p2, v0, v1}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 1340
    return-void

    .line 1325
    :cond_2
    :goto_0
    return-void
.end method

.method synthetic lambda$26$app-flux-phone-Live(Landroid/telecom/Call;)V
    .locals 0

    .line 1336
    invoke-virtual {p1}, Landroid/telecom/Call;->stopDtmfTone()V

    .line 1337
    const/4 p1, 0x0

    iput-object p1, p0, Lapp/flux/phone/Live;->stopTone:Ljava/lang/Runnable;

    .line 1338
    return-void
.end method

.method synthetic lambda$27$app-flux-phone-Live(Landroid/telecom/Call;)V
    .locals 1

    .line 1347
    iget-object v0, p0, Lapp/flux/phone/Live;->ai:Lapp/flux/phone/FluxAI;

    invoke-virtual {v0, p1}, Lapp/flux/phone/FluxAI;->live(Landroid/telecom/Call;)V

    return-void
.end method

.method synthetic lambda$28$app-flux-phone-Live(Landroid/telecom/Call;)V
    .locals 0

    .line 1353
    invoke-virtual {p0, p1}, Lapp/flux/phone/Live;->record(Landroid/telecom/Call;)V

    return-void
.end method

.method synthetic lambda$29$app-flux-phone-Live(Landroid/telecom/Call;)V
    .locals 0

    .line 1356
    invoke-virtual {p0, p1}, Lapp/flux/phone/Live;->minimizeCall(Landroid/telecom/Call;)V

    return-void
.end method

.method synthetic lambda$3$app-flux-phone-Live(Landroid/telecom/Call;)V
    .locals 7

    .line 221
    nop

    .line 222
    const/4 v0, 0x0

    :try_start_0
    invoke-virtual {p0}, Lapp/flux/phone/Live;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    .line 225
    sget-object v2, Landroid/provider/ContactsContract$PhoneLookup;->CONTENT_FILTER_URI:Landroid/net/Uri;

    invoke-static {p1}, Lapp/flux/phone/Line;->number(Landroid/telecom/Call;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Landroid/net/Uri;->encode(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 224
    invoke-static {v2, v3}, Landroid/net/Uri;->withAppendedPath(Landroid/net/Uri;Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v2

    .line 226
    const-string v3, "photo_uri"

    const-string v4, "photo_thumb_uri"

    filled-new-array {v3, v4}, [Ljava/lang/String;

    move-result-object v3

    .line 227
    nop

    .line 228
    nop

    .line 229
    nop

    .line 223
    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    invoke-virtual/range {v1 .. v6}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 221
    nop

    .line 230
    if-eqz v1, :cond_2

    :try_start_1
    invoke-interface {v1}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v2

    if-eqz v2, :cond_2

    .line 231
    const/4 v2, 0x0

    invoke-interface {v1, v2}, Landroid/database/Cursor;->isNull(I)Z

    move-result v3

    if-eqz v3, :cond_0

    const/4 v2, 0x1

    invoke-interface {v1, v2}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v2

    goto :goto_0

    :cond_0
    invoke-interface {v1, v2}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v2

    .line 232
    :goto_0
    if-eqz v2, :cond_2

    .line 233
    nop

    .line 234
    new-instance v3, Lapp/flux/phone/Live$$ExternalSyntheticLambda40;

    invoke-direct {v3, p0, p1, v2}, Lapp/flux/phone/Live$$ExternalSyntheticLambda40;-><init>(Lapp/flux/phone/Live;Landroid/telecom/Call;Ljava/lang/String;)V

    .line 233
    invoke-virtual {p0, v3}, Lapp/flux/phone/Live;->runOnUiThread(Ljava/lang/Runnable;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_1

    .line 241
    :catchall_0
    move-exception p1

    move-object v0, p1

    if-eqz v1, :cond_1

    :try_start_2
    invoke-interface {v1}, Landroid/database/Cursor;->close()V

    :cond_1
    throw v0

    :cond_2
    :goto_1
    if-eqz v1, :cond_5

    invoke-interface {v1}, Landroid/database/Cursor;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    goto :goto_2

    :catchall_1
    move-exception p1

    if-eqz v0, :cond_4

    if-eq v0, p1, :cond_3

    :try_start_3
    invoke-virtual {v0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_3
    move-object p1, v0

    :cond_4
    throw p1
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_0

    :catch_0
    move-exception p1

    .line 243
    :cond_5
    :goto_2
    return-void
.end method

.method synthetic lambda$30$app-flux-phone-Live(Landroid/telecom/Call;)V
    .locals 0

    .line 1358
    invoke-virtual {p0, p1}, Lapp/flux/phone/Live;->devices(Landroid/telecom/Call;)V

    return-void
.end method

.method synthetic lambda$31$app-flux-phone-Live(Landroid/telecom/Call;)V
    .locals 0

    .line 1359
    invoke-static {p1}, Lapp/flux/phone/Line;->number(Landroid/telecom/Call;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lapp/flux/phone/Live;->note(Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$32$app-flux-phone-Live(ILandroid/telecom/Call;)V
    .locals 0

    .line 1363
    invoke-virtual {p0, p1, p2}, Lapp/flux/phone/Live;->perform(ILandroid/telecom/Call;)V

    return-void
.end method

.method synthetic lambda$35$app-flux-phone-Live(Landroid/telecom/Call;)V
    .locals 0

    .line 1391
    invoke-virtual {p0, p1}, Lapp/flux/phone/Live;->quickReply(Landroid/telecom/Call;)V

    .line 1392
    return-void
.end method

.method synthetic lambda$36$app-flux-phone-Live(Landroid/telecom/Call;)V
    .locals 2

    .line 1403
    iget-object v0, p0, Lapp/flux/phone/Live;->current:Landroid/telecom/Call;

    if-ne v0, p1, :cond_0

    invoke-static {p1}, Lapp/flux/phone/Line;->state(Landroid/telecom/Call;)I

    move-result v0

    const/4 v1, 0x2

    if-ne v0, v1, :cond_0

    const/4 v0, 0x0

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/telecom/Call;->reject(ZLjava/lang/String;)V

    .line 1404
    :cond_0
    return-void
.end method

.method synthetic lambda$37$app-flux-phone-Live(Landroid/telecom/Call;)V
    .locals 2

    .line 1406
    iget-object v0, p0, Lapp/flux/phone/Live;->current:Landroid/telecom/Call;

    if-ne v0, p1, :cond_0

    invoke-static {p1}, Lapp/flux/phone/Line;->state(Landroid/telecom/Call;)I

    move-result v0

    const/4 v1, 0x2

    if-ne v0, v1, :cond_0

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/telecom/Call;->answer(I)V

    .line 1407
    :cond_0
    return-void
.end method

.method synthetic lambda$38$app-flux-phone-Live(Landroid/telecom/Call;Lapp/flux/phone/Base$CardDialog;Ljava/lang/String;)V
    .locals 5

    .line 1495
    invoke-static {}, Lapp/flux/phone/Line;->main()Landroid/telecom/Call;

    move-result-object v0

    if-ne v0, p1, :cond_1

    .line 1496
    invoke-static {p1}, Lapp/flux/phone/Line;->state(Landroid/telecom/Call;)I

    move-result v0

    const/4 v1, 0x2

    if-ne v0, v1, :cond_1

    .line 1497
    const-class v0, Landroid/app/KeyguardManager;

    invoke-virtual {p0, v0}, Lapp/flux/phone/Live;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/KeyguardManager;

    invoke-virtual {v0}, Landroid/app/KeyguardManager;->isKeyguardLocked()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_1

    .line 1499
    :cond_0
    nop

    .line 1500
    :try_start_0
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.intent.action.SENDTO"

    const-string v2, "smsto"

    invoke-static {p1}, Lapp/flux/phone/Line;->number(Landroid/telecom/Call;)Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x0

    invoke-static {v2, v3, v4}, Landroid/net/Uri;->fromParts(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    .line 1501
    const-string v1, "sms_body"

    invoke-virtual {v0, v1, p3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object p3

    .line 1499
    invoke-virtual {p0, p3}, Lapp/flux/phone/Live;->startActivity(Landroid/content/Intent;)V

    .line 1502
    invoke-virtual {p2}, Lapp/flux/phone/Base$CardDialog;->dismiss()V

    .line 1503
    const/4 p2, 0x0

    invoke-virtual {p1, p2, v4}, Landroid/telecom/Call;->reject(ZLjava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 1504
    goto :goto_0

    :catch_0
    move-exception p1

    .line 1505
    const-string p1, "Messaging unavailable"

    invoke-virtual {p0, p1}, Lapp/flux/phone/Live;->toast(Ljava/lang/String;)V

    .line 1507
    :goto_0
    return-void

    .line 1497
    :cond_1
    :goto_1
    return-void
.end method

.method synthetic lambda$39$app-flux-phone-Live(Landroid/telecom/Call;Lapp/flux/phone/Base$CardDialog;I[Ljava/lang/String;)V
    .locals 4

    .line 1523
    invoke-static {}, Lapp/flux/phone/Line;->main()Landroid/telecom/Call;

    move-result-object v0

    if-ne v0, p1, :cond_2

    invoke-static {p1}, Lapp/flux/phone/Line;->state(Landroid/telecom/Call;)I

    move-result v0

    const/4 v1, 0x2

    if-eq v0, v1, :cond_0

    goto :goto_1

    .line 1528
    :cond_0
    new-instance v0, Landroid/content/Intent;

    const-string v1, "smsto"

    invoke-static {p1}, Lapp/flux/phone/Line;->number(Landroid/telecom/Call;)Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x0

    invoke-static {v1, v2, v3}, Landroid/net/Uri;->fromParts(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    const-string v2, "android.intent.action.SENDTO"

    invoke-direct {v0, v2, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    .line 1527
    nop

    .line 1529
    const/4 v1, 0x3

    if-ge p3, v1, :cond_1

    const-string v1, "sms_body"

    aget-object p3, p4, p3

    invoke-virtual {v0, v1, p3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 1531
    :cond_1
    :try_start_0
    invoke-virtual {p0, v0}, Lapp/flux/phone/Live;->startActivity(Landroid/content/Intent;)V

    .line 1532
    invoke-virtual {p2}, Lapp/flux/phone/Base$CardDialog;->dismiss()V

    .line 1533
    const/4 p2, 0x0

    invoke-virtual {p1, p2, v3}, Landroid/telecom/Call;->reject(ZLjava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    .line 1534
    goto :goto_0

    :catch_0
    move-exception p1

    .line 1535
    const-string p1, "Messaging unavailable"

    invoke-virtual {p0, p1}, Lapp/flux/phone/Live;->toast(Ljava/lang/String;)V

    .line 1537
    :goto_0
    return-void

    .line 1524
    :cond_2
    :goto_1
    invoke-virtual {p2}, Lapp/flux/phone/Base$CardDialog;->dismiss()V

    .line 1525
    return-void
.end method

.method synthetic lambda$4$app-flux-phone-Live(Landroid/telecom/Call;Ljava/lang/String;)V
    .locals 1

    .line 235
    iget-object v0, p0, Lapp/flux/phone/Live;->current:Landroid/telecom/Call;

    if-ne p1, v0, :cond_0

    .line 236
    iput-object p2, p0, Lapp/flux/phone/Live;->photo:Ljava/lang/String;

    .line 237
    sget-object p1, Lapp/flux/phone/Line;->ui:Lapp/flux/phone/Live;

    if-ne p1, p0, :cond_0

    invoke-virtual {p0}, Lapp/flux/phone/Live;->render()V

    .line 239
    :cond_0
    return-void
.end method

.method synthetic lambda$40$app-flux-phone-Live(Lapp/flux/phone/Base$CardDialog;Landroid/content/DialogInterface;)V
    .locals 0

    .line 1551
    iget-object p2, p0, Lapp/flux/phone/Live;->replies:Lapp/flux/phone/Base$CardDialog;

    if-ne p2, p1, :cond_0

    const/4 p1, 0x0

    iput-object p1, p0, Lapp/flux/phone/Live;->replies:Lapp/flux/phone/Base$CardDialog;

    .line 1552
    :cond_0
    return-void
.end method

.method synthetic lambda$42$app-flux-phone-Live(Landroid/telecom/Call;Landroid/widget/LinearLayout;ZILjava/util/ArrayList;I)V
    .locals 1

    .line 1655
    sget-object v0, Lapp/flux/phone/Line;->service:Lapp/flux/phone/Line;

    if-eqz v0, :cond_3

    invoke-static {}, Lapp/flux/phone/Line;->main()Landroid/telecom/Call;

    move-result-object v0

    if-ne p1, v0, :cond_3

    iget-boolean v0, p0, Lapp/flux/phone/Live;->audioOpen:Z

    if-eqz v0, :cond_3

    invoke-virtual {p2}, Landroid/widget/LinearLayout;->getParent()Landroid/view/ViewParent;

    move-result-object p2

    iget-object v0, p0, Lapp/flux/phone/Live;->tray:Landroid/widget/LinearLayout;

    if-eq p2, v0, :cond_0

    goto :goto_1

    .line 1656
    :cond_0
    invoke-virtual {p0}, Lapp/flux/phone/Live;->hideAudio()V

    .line 1657
    if-eqz p3, :cond_1

    return-void

    .line 1659
    :cond_1
    const/4 p2, 0x1

    if-eq p4, p2, :cond_2

    const/4 p2, 0x0

    :try_start_0
    invoke-virtual {p0, p2}, Lapp/flux/phone/Live;->near(Z)V

    .line 1660
    :cond_2
    invoke-virtual {p5, p6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/lang/Runnable;

    invoke-interface {p2}, Ljava/lang/Runnable;->run()V

    .line 1661
    iget-object p2, p0, Lapp/flux/phone/Live;->tones:Landroid/os/Handler;

    .line 1662
    new-instance p3, Lapp/flux/phone/Live$$ExternalSyntheticLambda6;

    invoke-direct {p3, p0, p1}, Lapp/flux/phone/Live$$ExternalSyntheticLambda6;-><init>(Lapp/flux/phone/Live;Landroid/telecom/Call;)V

    .line 1666
    nop

    .line 1661
    const-wide/16 p4, 0x4b0

    invoke-virtual {p2, p3, p4, p5}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    .line 1667
    goto :goto_0

    :catch_0
    move-exception p1

    .line 1668
    const-string p1, "Audio device disconnected"

    invoke-virtual {p0, p1}, Lapp/flux/phone/Live;->toast(Ljava/lang/String;)V

    .line 1670
    :goto_0
    return-void

    .line 1655
    :cond_3
    :goto_1
    return-void
.end method

.method synthetic lambda$43$app-flux-phone-Live(Landroid/telecom/Call;)V
    .locals 1

    .line 1663
    iget-object v0, p0, Lapp/flux/phone/Live;->current:Landroid/telecom/Call;

    if-ne v0, p1, :cond_0

    invoke-static {}, Lapp/flux/phone/Line;->main()Landroid/telecom/Call;

    move-result-object v0

    if-ne v0, p1, :cond_0

    sget-object p1, Lapp/flux/phone/Line;->service:Lapp/flux/phone/Line;

    if-eqz p1, :cond_0

    sget-object p1, Lapp/flux/phone/Line;->ui:Lapp/flux/phone/Live;

    if-ne p1, p0, :cond_0

    .line 1664
    invoke-virtual {p0}, Lapp/flux/phone/Live;->routesChanged()V

    .line 1665
    :cond_0
    return-void
.end method

.method synthetic lambda$44$app-flux-phone-Live(Landroid/telecom/Call;Landroid/content/DialogInterface;I)V
    .locals 0

    .line 1722
    sget-object p2, Lapp/flux/phone/Line;->service:Lapp/flux/phone/Line;

    if-eqz p2, :cond_2

    .line 1723
    sget-object p2, Lapp/flux/phone/Line;->ui:Lapp/flux/phone/Live;

    if-ne p2, p0, :cond_2

    .line 1724
    invoke-static {}, Lapp/flux/phone/Line;->main()Landroid/telecom/Call;

    move-result-object p2

    if-ne p2, p1, :cond_2

    .line 1725
    invoke-static {p1}, Lapp/flux/phone/Line;->state(Landroid/telecom/Call;)I

    move-result p2

    const/4 p3, 0x4

    if-ne p2, p3, :cond_2

    .line 1726
    const-class p2, Landroid/app/KeyguardManager;

    invoke-virtual {p0, p2}, Lapp/flux/phone/Live;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Landroid/app/KeyguardManager;

    invoke-virtual {p2}, Landroid/app/KeyguardManager;->isKeyguardLocked()Z

    move-result p2

    if-eqz p2, :cond_0

    goto :goto_1

    .line 1727
    :cond_0
    iput-object p1, p0, Lapp/flux/phone/Live;->ruleChecked:Landroid/telecom/Call;

    .line 1728
    sget-object p2, Lapp/flux/phone/Line;->service:Lapp/flux/phone/Line;

    iget-object p2, p2, Lapp/flux/phone/Line;->recorder:Lapp/flux/phone/Recorder;

    invoke-virtual {p2, p0, p1}, Lapp/flux/phone/Recorder;->start(Lapp/flux/phone/Live;Landroid/telecom/Call;)Z

    move-result p1

    if-eqz p1, :cond_1

    .line 1729
    const/4 p1, 0x0

    iput-boolean p1, p0, Lapp/flux/phone/Live;->more:Z

    .line 1730
    invoke-virtual {p0}, Lapp/flux/phone/Live;->recordChanged()V

    .line 1731
    goto :goto_0

    :cond_1
    const-string p1, "The device couldn\u2019t start call audio capture"

    invoke-virtual {p0, p1}, Lapp/flux/phone/Live;->toast(Ljava/lang/String;)V

    .line 1732
    :goto_0
    return-void

    .line 1726
    :cond_2
    :goto_1
    return-void
.end method

.method synthetic lambda$5$app-flux-phone-Live(Ljava/lang/String;)V
    .locals 0

    .line 384
    invoke-virtual {p0}, Lapp/flux/phone/Live;->stopResult()V

    .line 385
    invoke-virtual {p0, p1}, Lapp/flux/phone/Live;->dial(Ljava/lang/String;)V

    .line 386
    invoke-virtual {p0}, Lapp/flux/phone/Live;->finish()V

    .line 387
    return-void
.end method

.method synthetic lambda$6$app-flux-phone-Live(Ljava/lang/String;)V
    .locals 4

    .line 399
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lapp/flux/phone/Main;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 400
    const/high16 v1, 0x24000000

    invoke-virtual {v0, v1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    move-result-object v0

    .line 398
    nop

    .line 401
    new-instance v1, Lapp/flux/phone/Main$P;

    iget-object v2, p0, Lapp/flux/phone/Live;->current:Landroid/telecom/Call;

    invoke-static {v2}, Lapp/flux/phone/Line;->name(Landroid/telecom/Call;)Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x0

    invoke-direct {v1, v2, p1, v3}, Lapp/flux/phone/Main$P;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    sput-object v1, Lapp/flux/phone/Main;->reminderTarget:Lapp/flux/phone/Main$P;

    .line 402
    invoke-virtual {p0, v0}, Lapp/flux/phone/Live;->open(Landroid/content/Intent;)V

    .line 403
    invoke-virtual {p0}, Lapp/flux/phone/Live;->finish()V

    .line 404
    return-void
.end method

.method synthetic lambda$7$app-flux-phone-Live(Ljava/lang/String;)V
    .locals 2

    .line 411
    iget-object v0, p0, Lapp/flux/phone/Live;->tones:Landroid/os/Handler;

    iget-object v1, p0, Lapp/flux/phone/Live;->closeResult:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 412
    invoke-virtual {p0, p1}, Lapp/flux/phone/Live;->note(Ljava/lang/String;)V

    .line 413
    return-void
.end method

.method synthetic lambda$9$app-flux-phone-Live(Landroid/media/ToneGenerator;)V
    .locals 2

    .line 430
    iget-boolean v0, p0, Lapp/flux/phone/Live;->ended:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Lapp/flux/phone/Live;->beep:Landroid/media/ToneGenerator;

    if-ne v0, p1, :cond_0

    invoke-static {}, Lapp/flux/phone/Line;->main()Landroid/telecom/Call;

    move-result-object v0

    if-nez v0, :cond_0

    .line 432
    const/16 v0, 0x18

    const/16 v1, 0x73

    :try_start_0
    invoke-virtual {p1, v0, v1}, Landroid/media/ToneGenerator;->startTone(II)Z
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    .line 433
    :goto_0
    goto :goto_1

    :catch_0
    move-exception p1

    goto :goto_0

    .line 435
    :cond_0
    :goto_1
    return-void
.end method

.method lookup(Landroid/telecom/Call;)V
    .locals 2

    .line 217
    const/4 v0, 0x0

    iput-object v0, p0, Lapp/flux/phone/Live;->photo:Ljava/lang/String;

    .line 218
    invoke-static {p1}, Lapp/flux/phone/Line;->number(Landroid/telecom/Call;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "android.permission.READ_CONTACTS"

    invoke-virtual {p0, v0}, Lapp/flux/phone/Live;->ok(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 219
    :cond_0
    sget-object v0, Lapp/flux/phone/Live;->pool:Ljava/util/concurrent/ExecutorService;

    .line 220
    new-instance v1, Lapp/flux/phone/Live$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0, p1}, Lapp/flux/phone/Live$$ExternalSyntheticLambda0;-><init>(Lapp/flux/phone/Live;Landroid/telecom/Call;)V

    .line 219
    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 244
    return-void

    .line 218
    :cond_1
    :goto_0
    return-void
.end method

.method makePad(Landroid/telecom/Call;Landroid/widget/LinearLayout;)V
    .locals 7

    .line 1296
    invoke-virtual {p0}, Lapp/flux/phone/Live;->row()Landroid/widget/LinearLayout;

    move-result-object v0

    const/4 v1, -0x1

    const/16 v2, 0x30

    invoke-virtual {p0, p2, v0, v1, v2}, Lapp/flux/phone/Live;->put(Landroid/widget/LinearLayout;Landroid/view/View;II)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    .line 1297
    iget-object v3, p0, Lapp/flux/phone/Live;->digits:Ljava/lang/String;

    const/16 v4, 0x18

    iget v5, p0, Lapp/flux/phone/Live;->FG:I

    invoke-virtual {p0, v3, v4, v5}, Lapp/flux/phone/Live;->left(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v3

    const/4 v4, 0x0

    invoke-virtual {p0, v0, v3, v4, v1}, Lapp/flux/phone/Live;->put(Landroid/widget/LinearLayout;Landroid/view/View;II)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    .line 1298
    const/4 v3, 0x3

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setTextDirection(I)V

    .line 1299
    sget-object v3, Landroid/text/TextUtils$TruncateAt;->START:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 1300
    const-string v3, "Keypad"

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setHint(Ljava/lang/CharSequence;)V

    .line 1301
    iget v3, p0, Lapp/flux/phone/Live;->DIM:I

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setHintTextColor(I)V

    .line 1302
    const v3, 0x3d3851ec    # 0.045f

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setLetterSpacing(F)V

    .line 1303
    const/16 v3, 0xa

    invoke-virtual {p0, v1, v3, v4}, Lapp/flux/phone/Live;->pad(Landroid/view/View;II)V

    .line 1305
    nop

    .line 1306
    nop

    .line 1307
    nop

    .line 1308
    nop

    .line 1309
    nop

    .line 1310
    iget v3, p0, Lapp/flux/phone/Live;->FG:I

    .line 1311
    new-instance v4, Lapp/flux/phone/Live$$ExternalSyntheticLambda11;

    invoke-direct {v4, p0, p1}, Lapp/flux/phone/Live$$ExternalSyntheticLambda11;-><init>(Lapp/flux/phone/Live;Landroid/telecom/Call;)V

    .line 1307
    const v5, 0xe5cf

    const-string v6, "Hide keypad"

    invoke-virtual {p0, v5, v6, v3, v4}, Lapp/flux/phone/Live;->btn(ILjava/lang/String;ILjava/lang/Runnable;)Landroid/widget/TextView;

    move-result-object v3

    .line 1317
    nop

    .line 1318
    nop

    .line 1305
    invoke-virtual {p0, v0, v3, v2, v2}, Lapp/flux/phone/Live;->put(Landroid/widget/LinearLayout;Landroid/view/View;II)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    .line 1304
    nop

    .line 1319
    iget v2, p0, Lapp/flux/phone/Live;->SOFT:I

    const/16 v3, 0x19

    invoke-virtual {p0, v0, v2, v3}, Lapp/flux/phone/Live;->bg(Landroid/view/View;II)V

    .line 1320
    const/16 v0, 0x8

    invoke-virtual {p0, p2, v0}, Lapp/flux/phone/Live;->gap(Landroid/widget/LinearLayout;I)V

    .line 1321
    nop

    .line 1322
    nop

    .line 1323
    new-instance v0, Lapp/flux/phone/Live$$ExternalSyntheticLambda12;

    invoke-direct {v0, p0, p1, v1}, Lapp/flux/phone/Live$$ExternalSyntheticLambda12;-><init>(Lapp/flux/phone/Live;Landroid/telecom/Call;Landroid/widget/TextView;)V

    .line 1321
    invoke-virtual {p0, p2, v0}, Lapp/flux/phone/Live;->showPad(Landroid/widget/LinearLayout;Ljava/util/function/Consumer;)V

    .line 1341
    return-void
.end method

.method maybeRecord(Landroid/telecom/Call;)V
    .locals 5

    .line 451
    invoke-virtual {p0}, Lapp/flux/phone/Live;->isInPictureInPictureMode()Z

    move-result v0

    if-nez v0, :cond_3

    .line 452
    iget-object v0, p0, Lapp/flux/phone/Live;->ruleChecked:Landroid/telecom/Call;

    if-eq v0, p1, :cond_3

    .line 453
    invoke-static {p1}, Lapp/flux/phone/Line;->state(Landroid/telecom/Call;)I

    move-result v0

    const/4 v1, 0x4

    if-ne v0, v1, :cond_3

    .line 454
    sget-object v0, Lapp/flux/phone/Line;->lines:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_3

    .line 455
    const-string v0, "android.permission.CAPTURE_AUDIO_OUTPUT"

    invoke-virtual {p0, v0}, Lapp/flux/phone/Live;->ok(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 456
    const-string v0, "android.permission.RECORD_AUDIO"

    invoke-virtual {p0, v0}, Lapp/flux/phone/Live;->ok(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 457
    const-class v0, Landroid/app/KeyguardManager;

    invoke-virtual {p0, v0}, Lapp/flux/phone/Live;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/KeyguardManager;

    invoke-virtual {v0}, Landroid/app/KeyguardManager;->isKeyguardLocked()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_1

    .line 458
    :cond_0
    invoke-static {p1}, Lapp/flux/phone/Line;->number(Landroid/telecom/Call;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lapp/flux/phone/Live;->phoneKey(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 459
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_2

    .line 460
    iget-object v1, p0, Lapp/flux/phone/Live;->prefs:Landroid/content/SharedPreferences;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "consent."

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x0

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    if-eqz v1, :cond_2

    .line 461
    iget-object v1, p0, Lapp/flux/phone/Live;->prefs:Landroid/content/SharedPreferences;

    const-string v2, "autoCapture"

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    if-eqz v1, :cond_2

    .line 462
    invoke-virtual {p1}, Landroid/telecom/Call;->getDetails()Landroid/telecom/Call$Details;

    move-result-object v1

    const/16 v2, 0x800

    invoke-virtual {v1, v2}, Landroid/telecom/Call$Details;->hasProperty(I)Z

    move-result v1

    if-eqz v1, :cond_1

    goto :goto_0

    .line 464
    :cond_1
    iput-object p1, p0, Lapp/flux/phone/Live;->ruleChecked:Landroid/telecom/Call;

    .line 465
    iget-object v1, p0, Lapp/flux/phone/Live;->tones:Landroid/os/Handler;

    .line 466
    new-instance v2, Lapp/flux/phone/Live$$ExternalSyntheticLambda44;

    invoke-direct {v2, p0, p1, v0}, Lapp/flux/phone/Live$$ExternalSyntheticLambda44;-><init>(Lapp/flux/phone/Live;Landroid/telecom/Call;Ljava/lang/String;)V

    .line 487
    nop

    .line 465
    const-wide/16 v3, 0x1c2

    invoke-virtual {v1, v2, v3, v4}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 488
    return-void

    .line 463
    :cond_2
    :goto_0
    return-void

    .line 457
    :cond_3
    :goto_1
    return-void
.end method

.method miniParams(Landroid/telecom/Call;)Landroid/app/PictureInPictureParams;
    .locals 6

    .line 126
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 127
    invoke-virtual {p0}, Lapp/flux/phone/Live;->audioState()Landroid/telecom/CallAudioState;

    move-result-object v1

    if-eqz v1, :cond_0

    invoke-virtual {p0}, Lapp/flux/phone/Live;->audioState()Landroid/telecom/CallAudioState;

    move-result-object v1

    invoke-virtual {v1}, Landroid/telecom/CallAudioState;->isMuted()Z

    move-result v1

    if-eqz v1, :cond_0

    const/4 v1, 0x1

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    .line 128
    :goto_0
    if-eqz v1, :cond_1

    const-string v2, "Unmute"

    goto :goto_1

    :cond_1
    const-string v2, "Mute"

    .line 129
    :goto_1
    nop

    .line 130
    new-instance v3, Landroid/app/RemoteAction;

    .line 132
    nop

    .line 131
    const v4, 0x10800a4

    invoke-static {p0, v4}, Landroid/graphics/drawable/Icon;->createWithResource(Landroid/content/Context;I)Landroid/graphics/drawable/Icon;

    move-result-object v4

    .line 133
    nop

    .line 134
    nop

    .line 135
    sget-object v5, Lapp/flux/phone/Line;->service:Lapp/flux/phone/Line;

    if-eqz v1, :cond_2

    const-string v1, "unmute"

    goto :goto_2

    :cond_2
    const-string v1, "mute"

    :goto_2
    invoke-virtual {v5, p1, v1}, Lapp/flux/phone/Line;->command(Landroid/telecom/Call;Ljava/lang/String;)Landroid/app/PendingIntent;

    move-result-object v1

    .line 130
    invoke-direct {v3, v4, v2, v2, v1}, Landroid/app/RemoteAction;-><init>(Landroid/graphics/drawable/Icon;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Landroid/app/PendingIntent;)V

    .line 129
    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 136
    nop

    .line 137
    new-instance v1, Landroid/app/RemoteAction;

    .line 139
    nop

    .line 138
    const v2, 0x1080038

    invoke-static {p0, v2}, Landroid/graphics/drawable/Icon;->createWithResource(Landroid/content/Context;I)Landroid/graphics/drawable/Icon;

    move-result-object v2

    .line 140
    nop

    .line 141
    nop

    .line 142
    sget-object v3, Lapp/flux/phone/Line;->service:Lapp/flux/phone/Line;

    const-string v4, "end"

    invoke-virtual {v3, p1, v4}, Lapp/flux/phone/Line;->command(Landroid/telecom/Call;Ljava/lang/String;)Landroid/app/PendingIntent;

    move-result-object p1

    .line 137
    const-string v3, "End call"

    invoke-direct {v1, v2, v3, v3, p1}, Landroid/app/RemoteAction;-><init>(Landroid/graphics/drawable/Icon;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Landroid/app/PendingIntent;)V

    .line 136
    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 143
    new-instance p1, Landroid/app/PictureInPictureParams$Builder;

    invoke-direct {p1}, Landroid/app/PictureInPictureParams$Builder;-><init>()V

    .line 144
    new-instance v1, Landroid/util/Rational;

    const/16 v2, 0x10

    const/16 v3, 0x9

    invoke-direct {v1, v2, v3}, Landroid/util/Rational;-><init>(II)V

    invoke-virtual {p1, v1}, Landroid/app/PictureInPictureParams$Builder;->setAspectRatio(Landroid/util/Rational;)Landroid/app/PictureInPictureParams$Builder;

    move-result-object p1

    .line 145
    invoke-virtual {p1, v0}, Landroid/app/PictureInPictureParams$Builder;->setActions(Ljava/util/List;)Landroid/app/PictureInPictureParams$Builder;

    move-result-object p1

    .line 146
    invoke-virtual {p1}, Landroid/app/PictureInPictureParams$Builder;->build()Landroid/app/PictureInPictureParams;

    move-result-object p1

    .line 143
    return-object p1
.end method

.method minimizeCall(Landroid/telecom/Call;)V
    .locals 2

    .line 150
    invoke-static {}, Lapp/flux/phone/Line;->main()Landroid/telecom/Call;

    move-result-object v0

    if-ne p1, v0, :cond_3

    sget-object v0, Lapp/flux/phone/Line;->service:Lapp/flux/phone/Line;

    if-eqz v0, :cond_3

    invoke-static {p1}, Lapp/flux/phone/Line;->state(Landroid/telecom/Call;)I

    move-result v0

    const/4 v1, 0x4

    if-eq v0, v1, :cond_0

    goto :goto_1

    .line 151
    :cond_0
    const-class v0, Landroid/app/KeyguardManager;

    invoke-virtual {p0, v0}, Lapp/flux/phone/Live;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/KeyguardManager;

    invoke-virtual {v0}, Landroid/app/KeyguardManager;->isKeyguardLocked()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 152
    const-string p1, "Unlock to minimize"

    invoke-virtual {p0, p1}, Lapp/flux/phone/Live;->toast(Ljava/lang/String;)V

    .line 153
    return-void

    .line 156
    :cond_1
    const/4 v0, 0x0

    :try_start_0
    iput-boolean v0, p0, Lapp/flux/phone/Live;->more:Z

    iput-boolean v0, p0, Lapp/flux/phone/Live;->audioOpen:Z

    .line 157
    iput-boolean v0, p0, Lapp/flux/phone/Live;->pad:Z

    .line 158
    invoke-virtual {p0}, Lapp/flux/phone/Live;->audioState()Landroid/telecom/CallAudioState;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {p0, p1, v0, v1}, Lapp/flux/phone/Live;->syncControls(Landroid/telecom/Call;Landroid/telecom/CallAudioState;Z)V

    .line 159
    invoke-virtual {p0, p1}, Lapp/flux/phone/Live;->miniParams(Landroid/telecom/Call;)Landroid/app/PictureInPictureParams;

    move-result-object p1

    invoke-virtual {p0, p1}, Lapp/flux/phone/Live;->enterPictureInPictureMode(Landroid/app/PictureInPictureParams;)Z

    move-result p1

    if-nez p1, :cond_2

    .line 160
    const-string p1, "Allow picture-in-picture in Android settings"

    invoke-virtual {p0, p1}, Lapp/flux/phone/Live;->toast(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 161
    goto :goto_0

    :catch_0
    move-exception p1

    .line 162
    const-string p1, "Picture-in-picture unavailable"

    invoke-virtual {p0, p1}, Lapp/flux/phone/Live;->toast(Ljava/lang/String;)V

    .line 164
    :cond_2
    :goto_0
    return-void

    .line 150
    :cond_3
    :goto_1
    return-void
.end method

.method near(Z)V
    .locals 1

    .line 198
    invoke-virtual {p0}, Lapp/flux/phone/Live;->isInPictureInPictureMode()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 p1, 0x0

    .line 199
    :cond_0
    iget-object v0, p0, Lapp/flux/phone/Live;->proximity:Landroid/os/PowerManager$WakeLock;

    if-eqz v0, :cond_2

    iget-object v0, p0, Lapp/flux/phone/Live;->proximity:Landroid/os/PowerManager$WakeLock;

    invoke-virtual {v0}, Landroid/os/PowerManager$WakeLock;->isHeld()Z

    move-result v0

    if-eq v0, p1, :cond_2

    .line 200
    if-eqz p1, :cond_1

    iget-object p1, p0, Lapp/flux/phone/Live;->proximity:Landroid/os/PowerManager$WakeLock;

    invoke-virtual {p1}, Landroid/os/PowerManager$WakeLock;->acquire()V

    goto :goto_0

    .line 201
    :cond_1
    iget-object p1, p0, Lapp/flux/phone/Live;->proximity:Landroid/os/PowerManager$WakeLock;

    invoke-virtual {p1}, Landroid/os/PowerManager$WakeLock;->release()V

    .line 203
    :cond_2
    :goto_0
    return-void
.end method

.method public onBackPressed()V
    .locals 1

    .line 206
    iget-boolean v0, p0, Lapp/flux/phone/Live;->audioOpen:Z

    if-eqz v0, :cond_0

    .line 207
    invoke-virtual {p0}, Lapp/flux/phone/Live;->hideAudio()V

    .line 208
    return-void

    .line 210
    :cond_0
    iget-boolean v0, p0, Lapp/flux/phone/Live;->more:Z

    if-nez v0, :cond_2

    iget-boolean v0, p0, Lapp/flux/phone/Live;->pad:Z

    if-eqz v0, :cond_1

    goto :goto_0

    .line 213
    :cond_1
    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lapp/flux/phone/Live;->moveTaskToBack(Z)Z

    goto :goto_1

    .line 211
    :cond_2
    :goto_0
    const/4 v0, 0x0

    iput-boolean v0, p0, Lapp/flux/phone/Live;->pad:Z

    iput-boolean v0, p0, Lapp/flux/phone/Live;->more:Z

    iput-boolean v0, p0, Lapp/flux/phone/Live;->audioOpen:Z

    .line 212
    invoke-virtual {p0}, Lapp/flux/phone/Live;->render()V

    .line 213
    nop

    .line 214
    :goto_1
    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 2

    .line 52
    invoke-super {p0, p1}, Lapp/flux/phone/Base;->onCreate(Landroid/os/Bundle;)V

    .line 53
    new-instance p1, Landroid/widget/FrameLayout;

    invoke-direct {p1, p0}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 54
    iget-object v0, p0, Lapp/flux/phone/Live;->root:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    iget-object v1, p0, Lapp/flux/phone/Live;->root:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    .line 55
    invoke-virtual {p0, p1}, Lapp/flux/phone/Live;->setContentView(Landroid/view/View;)V

    .line 56
    iget v0, p0, Lapp/flux/phone/Live;->BG:I

    invoke-virtual {p1, v0}, Landroid/widget/FrameLayout;->setBackgroundColor(I)V

    .line 57
    iget-object v0, p0, Lapp/flux/phone/Live;->root:Landroid/widget/LinearLayout;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    .line 58
    new-instance v0, Landroid/widget/FrameLayout;

    invoke-direct {v0, p0}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lapp/flux/phone/Live;->background:Landroid/widget/FrameLayout;

    .line 59
    iget-object v0, p0, Lapp/flux/phone/Live;->background:Landroid/widget/FrameLayout;

    invoke-virtual {p1, v0}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;)V

    .line 60
    iget-object v0, p0, Lapp/flux/phone/Live;->root:Landroid/widget/LinearLayout;

    invoke-virtual {p1, v0}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;)V

    .line 61
    invoke-virtual {p0}, Lapp/flux/phone/Live;->getWindow()Landroid/view/Window;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/Window;->getAttributes()Landroid/view/WindowManager$LayoutParams;

    move-result-object p1

    .line 62
    nop

    .line 63
    nop

    .line 62
    const/4 v0, 0x3

    iput v0, p1, Landroid/view/WindowManager$LayoutParams;->layoutInDisplayCutoutMode:I

    .line 64
    invoke-virtual {p0}, Lapp/flux/phone/Live;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/view/Window;->setAttributes(Landroid/view/WindowManager$LayoutParams;)V

    .line 65
    invoke-virtual {p0}, Lapp/flux/phone/Live;->getIntent()Landroid/content/Intent;

    move-result-object p1

    invoke-virtual {p0, p1}, Lapp/flux/phone/Live;->accept(Landroid/content/Intent;)V

    .line 66
    const-class p1, Landroid/os/PowerManager;

    invoke-virtual {p0, p1}, Lapp/flux/phone/Live;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/os/PowerManager;

    .line 67
    const/16 v0, 0x20

    invoke-virtual {p1, v0}, Landroid/os/PowerManager;->isWakeLockLevelSupported(I)Z

    move-result v1

    if-eqz v1, :cond_0

    const-string v1, "FluxPhone:proximity"

    invoke-virtual {p1, v0, v1}, Landroid/os/PowerManager;->newWakeLock(ILjava/lang/String;)Landroid/os/PowerManager$WakeLock;

    move-result-object p1

    iput-object p1, p0, Lapp/flux/phone/Live;->proximity:Landroid/os/PowerManager$WakeLock;

    .line 68
    :cond_0
    return-void
.end method

.method protected onNewIntent(Landroid/content/Intent;)V
    .locals 0

    .line 92
    invoke-super {p0, p1}, Lapp/flux/phone/Base;->onNewIntent(Landroid/content/Intent;)V

    .line 93
    invoke-virtual {p0, p1}, Lapp/flux/phone/Live;->accept(Landroid/content/Intent;)V

    .line 94
    return-void
.end method

.method public onPictureInPictureModeChanged(ZLandroid/content/res/Configuration;)V
    .locals 7

    .line 168
    invoke-super {p0, p1, p2}, Lapp/flux/phone/Base;->onPictureInPictureModeChanged(ZLandroid/content/res/Configuration;)V

    .line 169
    iget-object p2, p0, Lapp/flux/phone/Live;->mini:Landroid/widget/LinearLayout;

    if-eqz p2, :cond_0

    iget-object p2, p0, Lapp/flux/phone/Live;->mini:Landroid/widget/LinearLayout;

    invoke-virtual {p2}, Landroid/widget/LinearLayout;->getParent()Landroid/view/ViewParent;

    move-result-object p2

    check-cast p2, Landroid/view/ViewGroup;

    iget-object v0, p0, Lapp/flux/phone/Live;->mini:Landroid/widget/LinearLayout;

    invoke-virtual {p2, v0}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    .line 170
    :cond_0
    const/4 p2, 0x0

    iput-object p2, p0, Lapp/flux/phone/Live;->mini:Landroid/widget/LinearLayout;

    .line 171
    iget-object p2, p0, Lapp/flux/phone/Live;->root:Landroid/widget/LinearLayout;

    const/4 v0, 0x0

    if-eqz p1, :cond_1

    const/16 v1, 0x8

    goto :goto_0

    :cond_1
    move v1, v0

    :goto_0
    invoke-virtual {p2, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 172
    if-nez p1, :cond_3

    .line 173
    const-string p1, ""

    iput-object p1, p0, Lapp/flux/phone/Live;->lastLayout:Ljava/lang/String;

    .line 174
    sget-object p1, Lapp/flux/phone/Line;->ui:Lapp/flux/phone/Live;

    if-ne p1, p0, :cond_2

    invoke-virtual {p0}, Lapp/flux/phone/Live;->render()V

    .line 175
    :cond_2
    return-void

    .line 177
    :cond_3
    invoke-static {}, Lapp/flux/phone/Line;->main()Landroid/telecom/Call;

    move-result-object p1

    .line 178
    if-eqz p1, :cond_6

    sget-object p2, Lapp/flux/phone/Line;->service:Lapp/flux/phone/Line;

    if-nez p2, :cond_4

    goto/16 :goto_1

    .line 182
    :cond_4
    invoke-virtual {p0, v0}, Lapp/flux/phone/Live;->near(Z)V

    .line 183
    invoke-virtual {p0}, Lapp/flux/phone/Live;->col()Landroid/widget/LinearLayout;

    move-result-object p2

    iput-object p2, p0, Lapp/flux/phone/Live;->mini:Landroid/widget/LinearLayout;

    .line 184
    iget-object p2, p0, Lapp/flux/phone/Live;->mini:Landroid/widget/LinearLayout;

    const/16 v0, 0x11

    invoke-virtual {p2, v0}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 185
    iget-object p2, p0, Lapp/flux/phone/Live;->mini:Landroid/widget/LinearLayout;

    iget v0, p0, Lapp/flux/phone/Live;->BAR:I

    invoke-virtual {p2, v0}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    .line 186
    iget-object p2, p0, Lapp/flux/phone/Live;->root:Landroid/widget/LinearLayout;

    invoke-virtual {p2}, Landroid/widget/LinearLayout;->getParent()Landroid/view/ViewParent;

    move-result-object p2

    check-cast p2, Landroid/view/ViewGroup;

    iget-object v0, p0, Lapp/flux/phone/Live;->mini:Landroid/widget/LinearLayout;

    new-instance v1, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v2, -0x1

    invoke-direct {v1, v2, v2}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p2, v0, v1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 187
    iget-object p2, p0, Lapp/flux/phone/Live;->mini:Landroid/widget/LinearLayout;

    invoke-static {p1}, Lapp/flux/phone/Line;->name(Landroid/telecom/Call;)Ljava/lang/String;

    move-result-object v0

    const/16 v1, 0x13

    iget v3, p0, Lapp/flux/phone/Live;->FG:I

    invoke-virtual {p0, v0, v1, v3}, Lapp/flux/phone/Live;->txt(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v0

    const/16 v1, 0x20

    invoke-virtual {p0, p2, v0, v2, v1}, Lapp/flux/phone/Live;->put(Landroid/widget/LinearLayout;Landroid/view/View;II)Landroid/view/View;

    .line 188
    iget-object p2, p0, Lapp/flux/phone/Live;->mini:Landroid/widget/LinearLayout;

    new-instance v0, Landroid/widget/Chronometer;

    invoke-direct {v0, p0}, Landroid/widget/Chronometer;-><init>(Landroid/content/Context;)V

    const/4 v1, -0x2

    invoke-virtual {p0, p2, v0, v1, v1}, Lapp/flux/phone/Live;->put(Landroid/widget/LinearLayout;Landroid/view/View;II)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/Chronometer;

    .line 189
    nop

    .line 190
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    .line 191
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    invoke-virtual {p1}, Landroid/telecom/Call;->getDetails()Landroid/telecom/Call$Details;

    move-result-object v5

    invoke-virtual {v5}, Landroid/telecom/Call$Details;->getConnectTimeMillis()J

    move-result-wide v5

    sub-long/2addr v3, v5

    const-wide/16 v5, 0x0

    invoke-static {v5, v6, v3, v4}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v3

    .line 190
    sub-long/2addr v0, v3

    .line 189
    invoke-virtual {p2, v0, v1}, Landroid/widget/Chronometer;->setBase(J)V

    .line 192
    iget v0, p0, Lapp/flux/phone/Live;->accent:I

    invoke-virtual {p2, v0}, Landroid/widget/Chronometer;->setTextColor(I)V

    .line 193
    invoke-virtual {p2}, Landroid/widget/Chronometer;->start()V

    .line 194
    sget-object p2, Lapp/flux/phone/Line;->service:Lapp/flux/phone/Line;

    iget-object p2, p2, Lapp/flux/phone/Line;->recorder:Lapp/flux/phone/Recorder;

    invoke-virtual {p2, p1}, Lapp/flux/phone/Recorder;->owns(Landroid/telecom/Call;)Z

    move-result p1

    if-eqz p1, :cond_5

    iget-object p1, p0, Lapp/flux/phone/Live;->mini:Landroid/widget/LinearLayout;

    const/16 p2, 0xe

    iget v0, p0, Lapp/flux/phone/Live;->RED:I

    const-string v1, "\u25cf Recording"

    invoke-virtual {p0, v1, p2, v0}, Lapp/flux/phone/Live;->txt(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object p2

    const/16 v0, 0x18

    invoke-virtual {p0, p1, p2, v2, v0}, Lapp/flux/phone/Live;->put(Landroid/widget/LinearLayout;Landroid/view/View;II)Landroid/view/View;

    .line 195
    :cond_5
    return-void

    .line 179
    :cond_6
    :goto_1
    invoke-virtual {p0}, Lapp/flux/phone/Live;->finishAndRemoveTask()V

    .line 180
    return-void
.end method

.method public onRequestPermissionsResult(I[Ljava/lang/String;[I)V
    .locals 0

    .line 1738
    invoke-super {p0, p1, p2, p3}, Lapp/flux/phone/Base;->onRequestPermissionsResult(I[Ljava/lang/String;[I)V

    .line 1739
    const/16 p2, 0xca

    if-ne p1, p2, :cond_1

    .line 1740
    iget-object p1, p0, Lapp/flux/phone/Live;->pendingRecording:Landroid/telecom/Call;

    .line 1741
    const/4 p2, 0x0

    iput-object p2, p0, Lapp/flux/phone/Live;->pendingRecording:Landroid/telecom/Call;

    .line 1742
    if-eqz p1, :cond_0

    invoke-static {}, Lapp/flux/phone/Line;->main()Landroid/telecom/Call;

    move-result-object p2

    if-ne p1, p2, :cond_0

    const-string p2, "android.permission.RECORD_AUDIO"

    invoke-virtual {p0, p2}, Lapp/flux/phone/Live;->ok(Ljava/lang/String;)Z

    move-result p2

    if-eqz p2, :cond_0

    invoke-virtual {p0, p1}, Lapp/flux/phone/Live;->record(Landroid/telecom/Call;)V

    goto :goto_0

    .line 1743
    :cond_0
    const-string p1, "Recording didn\u2019t start"

    invoke-virtual {p0, p1}, Lapp/flux/phone/Live;->toast(Ljava/lang/String;)V

    .line 1745
    :cond_1
    :goto_0
    return-void
.end method

.method protected onResume()V
    .locals 1

    .line 250
    invoke-super {p0}, Lapp/flux/phone/Base;->onResume()V

    .line 251
    sget-object v0, Lapp/flux/phone/Line;->ui:Lapp/flux/phone/Live;

    if-ne v0, p0, :cond_0

    invoke-virtual {p0}, Lapp/flux/phone/Live;->render()V

    .line 252
    :cond_0
    return-void
.end method

.method protected onStart()V
    .locals 2

    .line 97
    invoke-super {p0}, Lapp/flux/phone/Base;->onStart()V

    .line 98
    const/4 v0, 0x0

    iput-object v0, p0, Lapp/flux/phone/Live;->confirmed:Landroid/telecom/CallAudioState;

    .line 99
    const/4 v0, 0x0

    iput v0, p0, Lapp/flux/phone/Live;->pending:I

    .line 100
    iget-object v0, p0, Lapp/flux/phone/Live;->tones:Landroid/os/Handler;

    iget-object v1, p0, Lapp/flux/phone/Live;->expire:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 101
    sput-object p0, Lapp/flux/phone/Line;->ui:Lapp/flux/phone/Live;

    .line 102
    invoke-virtual {p0}, Lapp/flux/phone/Live;->render()V

    .line 103
    return-void
.end method

.method protected onStop()V
    .locals 3

    .line 106
    iget-object v0, p0, Lapp/flux/phone/Live;->ai:Lapp/flux/phone/FluxAI;

    invoke-virtual {v0}, Lapp/flux/phone/FluxAI;->close()V

    .line 107
    invoke-virtual {p0}, Lapp/flux/phone/Live;->dismissPicker()V

    .line 108
    sget-object v0, Lapp/flux/phone/Line;->service:Lapp/flux/phone/Line;

    if-eqz v0, :cond_0

    sget-object v0, Lapp/flux/phone/Line;->ui:Lapp/flux/phone/Live;

    if-ne v0, p0, :cond_0

    sget-object v0, Lapp/flux/phone/Line;->service:Lapp/flux/phone/Line;

    iget-object v0, v0, Lapp/flux/phone/Line;->recorder:Lapp/flux/phone/Recorder;

    invoke-virtual {v0, p0}, Lapp/flux/phone/Recorder;->stop(Landroid/content/Context;)V

    .line 109
    :cond_0
    iget-object v0, p0, Lapp/flux/phone/Live;->privateNote:Landroid/app/Dialog;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lapp/flux/phone/Live;->privateNote:Landroid/app/Dialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->dismiss()V

    .line 110
    :cond_1
    iget-object v0, p0, Lapp/flux/phone/Live;->replies:Lapp/flux/phone/Base$CardDialog;

    if-eqz v0, :cond_2

    iget-object v0, p0, Lapp/flux/phone/Live;->replies:Lapp/flux/phone/Base$CardDialog;

    invoke-virtual {v0}, Lapp/flux/phone/Base$CardDialog;->dismiss()V

    .line 111
    :cond_2
    sget-object v0, Lapp/flux/phone/Line;->ui:Lapp/flux/phone/Live;

    if-ne v0, p0, :cond_3

    const/4 v0, 0x0

    sput-object v0, Lapp/flux/phone/Line;->ui:Lapp/flux/phone/Live;

    .line 112
    :cond_3
    const-string v0, ""

    iput-object v0, p0, Lapp/flux/phone/Live;->lastLayout:Ljava/lang/String;

    .line 113
    const/4 v0, 0x0

    iput v0, p0, Lapp/flux/phone/Live;->pending:I

    .line 114
    iget-object v1, p0, Lapp/flux/phone/Live;->tones:Landroid/os/Handler;

    iget-object v2, p0, Lapp/flux/phone/Live;->expire:Ljava/lang/Runnable;

    invoke-virtual {v1, v2}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 115
    invoke-virtual {p0, v0}, Lapp/flux/phone/Live;->near(Z)V

    .line 116
    iget-boolean v0, p0, Lapp/flux/phone/Live;->ended:Z

    if-eqz v0, :cond_4

    .line 117
    invoke-virtual {p0}, Lapp/flux/phone/Live;->stopResult()V

    .line 118
    invoke-virtual {p0}, Lapp/flux/phone/Live;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_4

    invoke-virtual {p0}, Lapp/flux/phone/Live;->finishAndRemoveTask()V

    .line 120
    :cond_4
    invoke-super {p0}, Lapp/flux/phone/Base;->onStop()V

    .line 121
    return-void
.end method

.method perform(ILandroid/telecom/Call;)V
    .locals 5

    .line 959
    sget-object v0, Lapp/flux/phone/Line;->service:Lapp/flux/phone/Line;

    if-eqz v0, :cond_b

    invoke-static {}, Lapp/flux/phone/Line;->main()Landroid/telecom/Call;

    move-result-object v0

    if-eq p2, v0, :cond_0

    goto/16 :goto_4

    .line 960
    :cond_0
    invoke-virtual {p0}, Lapp/flux/phone/Live;->audioState()Landroid/telecom/CallAudioState;

    move-result-object v0

    .line 961
    invoke-virtual {p0, v0}, Lapp/flux/phone/Live;->audioRoute(Landroid/telecom/CallAudioState;)I

    move-result v1

    .line 962
    const/4 v2, 0x1

    const/4 v3, 0x0

    packed-switch p1, :pswitch_data_0

    goto/16 :goto_3

    .line 1000
    :pswitch_0
    invoke-virtual {p0, p2}, Lapp/flux/phone/Live;->devices(Landroid/telecom/Call;)V

    goto/16 :goto_3

    .line 994
    :pswitch_1
    nop

    .line 995
    new-instance p1, Landroid/content/Intent;

    const-class v0, Lapp/flux/phone/Main;

    invoke-direct {p1, p0, v0}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 996
    const-string v0, "android.intent.action.DIAL"

    invoke-virtual {p1, v0}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object p1

    .line 997
    const/high16 v0, 0x10000000

    invoke-virtual {p1, v0}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    move-result-object p1

    .line 994
    invoke-virtual {p0, p1}, Lapp/flux/phone/Live;->open(Landroid/content/Intent;)V

    .line 998
    goto/16 :goto_3

    .line 990
    :pswitch_2
    invoke-static {p2}, Lapp/flux/phone/Line;->state(Landroid/telecom/Call;)I

    move-result p1

    const/4 v0, 0x3

    if-ne p1, v0, :cond_1

    invoke-virtual {p2}, Landroid/telecom/Call;->unhold()V

    goto/16 :goto_3

    .line 991
    :cond_1
    invoke-virtual {p2}, Landroid/telecom/Call;->hold()V

    .line 992
    goto/16 :goto_3

    .line 985
    :pswitch_3
    iput-boolean v3, p0, Lapp/flux/phone/Live;->audioOpen:Z

    .line 986
    iget-boolean p1, p0, Lapp/flux/phone/Live;->more:Z

    xor-int/2addr p1, v2

    iput-boolean p1, p0, Lapp/flux/phone/Live;->more:Z

    .line 987
    iput-boolean v3, p0, Lapp/flux/phone/Live;->pad:Z

    .line 988
    goto :goto_3

    .line 972
    :pswitch_4
    iget-boolean p1, p0, Lapp/flux/phone/Live;->audioOpen:Z

    if-nez p1, :cond_9

    invoke-virtual {p0, v0}, Lapp/flux/phone/Live;->hasChoices(Landroid/telecom/CallAudioState;)Z

    move-result p1

    if-eqz p1, :cond_2

    goto :goto_2

    .line 976
    :cond_2
    iget p1, p0, Lapp/flux/phone/Live;->pending:I

    if-nez p1, :cond_8

    if-nez v0, :cond_3

    goto :goto_1

    .line 977
    :cond_3
    const/16 p1, 0x8

    if-eq v1, p1, :cond_4

    iput v1, p0, Lapp/flux/phone/Live;->previousRoute:I

    .line 978
    :cond_4
    nop

    .line 979
    if-eq v1, p1, :cond_5

    move v0, p1

    goto :goto_0

    :cond_5
    invoke-virtual {v0}, Landroid/telecom/CallAudioState;->getSupportedRouteMask()I

    move-result v0

    iget v1, p0, Lapp/flux/phone/Live;->previousRoute:I

    and-int/2addr v0, v1

    if-eqz v0, :cond_6

    iget v0, p0, Lapp/flux/phone/Live;->previousRoute:I

    goto :goto_0

    :cond_6
    const/4 v0, 0x5

    .line 978
    :goto_0
    iput v0, p0, Lapp/flux/phone/Live;->pending:I

    .line 980
    iget v0, p0, Lapp/flux/phone/Live;->pending:I

    if-ne v0, p1, :cond_7

    invoke-virtual {p0, v3}, Lapp/flux/phone/Live;->near(Z)V

    .line 981
    :cond_7
    iget-object p1, p0, Lapp/flux/phone/Live;->tones:Landroid/os/Handler;

    iget-object v0, p0, Lapp/flux/phone/Live;->expire:Ljava/lang/Runnable;

    const-wide/16 v3, 0x708

    invoke-virtual {p1, v0, v3, v4}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 982
    sget-object p1, Lapp/flux/phone/Line;->service:Lapp/flux/phone/Line;

    iget v0, p0, Lapp/flux/phone/Live;->pending:I

    invoke-virtual {p1, v0}, Lapp/flux/phone/Line;->route(I)V

    .line 983
    goto :goto_3

    .line 976
    :cond_8
    :goto_1
    return-void

    .line 973
    :cond_9
    :goto_2
    invoke-virtual {p0, p2}, Lapp/flux/phone/Live;->devices(Landroid/telecom/Call;)V

    .line 974
    return-void

    .line 967
    :pswitch_5
    iput-boolean v3, p0, Lapp/flux/phone/Live;->audioOpen:Z

    .line 968
    iget-boolean p1, p0, Lapp/flux/phone/Live;->pad:Z

    xor-int/2addr p1, v2

    iput-boolean p1, p0, Lapp/flux/phone/Live;->pad:Z

    .line 969
    iput-boolean v3, p0, Lapp/flux/phone/Live;->more:Z

    .line 970
    goto :goto_3

    .line 964
    :pswitch_6
    if-eqz v0, :cond_a

    sget-object p1, Lapp/flux/phone/Line;->service:Lapp/flux/phone/Line;

    invoke-virtual {v0}, Landroid/telecom/CallAudioState;->isMuted()Z

    move-result v0

    xor-int/2addr v0, v2

    invoke-virtual {p1, v0}, Lapp/flux/phone/Line;->setMuted(Z)V

    .line 965
    nop

    .line 1003
    :cond_a
    :goto_3
    invoke-virtual {p0}, Lapp/flux/phone/Live;->audioState()Landroid/telecom/CallAudioState;

    move-result-object p1

    invoke-virtual {p0, p2, p1, v2}, Lapp/flux/phone/Live;->syncControls(Landroid/telecom/Call;Landroid/telecom/CallAudioState;Z)V

    .line 1004
    return-void

    .line 959
    :cond_b
    :goto_4
    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method position(II)V
    .locals 3

    .line 1261
    iput p1, p0, Lapp/flux/phone/Live;->openHeight:I

    .line 1262
    iget-object v0, p0, Lapp/flux/phone/Live;->drawer:Landroid/widget/ScrollView;

    const/4 v1, 0x0

    sub-int/2addr p2, p1

    invoke-static {v1, p2}, Ljava/lang/Math;->max(II)I

    move-result p2

    int-to-float p2, p2

    invoke-virtual {v0, p2}, Landroid/widget/ScrollView;->setTranslationY(F)V

    .line 1264
    iget-object p2, p0, Lapp/flux/phone/Live;->drawer:Landroid/widget/ScrollView;

    const/high16 v0, 0x3f800000    # 1.0f

    invoke-virtual {p2, v0}, Landroid/widget/ScrollView;->setAlpha(F)V

    .line 1265
    iget-object p2, p0, Lapp/flux/phone/Live;->portrait:Landroid/view/View;

    if-eqz p2, :cond_0

    iget-object p2, p0, Lapp/flux/phone/Live;->portrait:Landroid/view/View;

    invoke-virtual {p2}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object p2

    if-eqz p2, :cond_0

    .line 1266
    iget-object p2, p0, Lapp/flux/phone/Live;->portrait:Landroid/view/View;

    invoke-virtual {p2}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object p2

    check-cast p2, Landroid/view/View;

    invoke-virtual {p2}, Landroid/view/View;->getHeight()I

    move-result p2

    .line 1267
    iget-object v1, p0, Lapp/flux/phone/Live;->portrait:Landroid/view/View;

    invoke-virtual {v1}, Landroid/view/View;->getHeight()I

    move-result v1

    invoke-static {p2, p1, v1}, Lapp/flux/phone/Travel;->portraitScale(III)F

    move-result p2

    .line 1268
    iget-object v1, p0, Lapp/flux/phone/Live;->portrait:Landroid/view/View;

    invoke-virtual {v1, p2}, Landroid/view/View;->setScaleX(F)V

    .line 1269
    iget-object v1, p0, Lapp/flux/phone/Live;->portrait:Landroid/view/View;

    invoke-virtual {v1, p2}, Landroid/view/View;->setScaleY(F)V

    .line 1270
    iget-object v1, p0, Lapp/flux/phone/Live;->portrait:Landroid/view/View;

    neg-int p1, p1

    int-to-float p1, p1

    const/high16 v2, 0x3f000000    # 0.5f

    mul-float/2addr p1, v2

    invoke-virtual {v1, p1}, Landroid/view/View;->setTranslationY(F)V

    .line 1271
    iget-object p1, p0, Lapp/flux/phone/Live;->portrait:Landroid/view/View;

    const/high16 v1, 0x40000000    # 2.0f

    mul-float/2addr p2, v1

    invoke-static {v0, p2}, Ljava/lang/Math;->min(FF)F

    move-result p2

    invoke-virtual {p1, p2}, Landroid/view/View;->setAlpha(F)V

    .line 1273
    :cond_0
    return-void
.end method

.method pulse()V
    .locals 4

    .line 444
    :try_start_0
    const-class v0, Landroid/os/Vibrator;

    invoke-virtual {p0, v0}, Lapp/flux/phone/Live;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/Vibrator;

    .line 445
    const-wide/16 v1, 0x41

    const/4 v3, -0x1

    invoke-static {v1, v2, v3}, Landroid/os/VibrationEffect;->createOneShot(JI)Landroid/os/VibrationEffect;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/os/Vibrator;->vibrate(Landroid/os/VibrationEffect;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 446
    :catch_0
    move-exception v0

    :goto_0
    nop

    .line 448
    return-void
.end method

.method quickReply(Landroid/telecom/Call;)V
    .locals 14

    .line 1486
    invoke-static {}, Lapp/flux/phone/Line;->main()Landroid/telecom/Call;

    move-result-object v0

    if-ne v0, p1, :cond_7

    .line 1487
    invoke-static {p1}, Lapp/flux/phone/Line;->state(Landroid/telecom/Call;)I

    move-result v0

    const/4 v1, 0x2

    if-ne v0, v1, :cond_7

    .line 1488
    invoke-static {p1}, Lapp/flux/phone/Line;->number(Landroid/telecom/Call;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_7

    .line 1489
    iget-object v0, p0, Lapp/flux/phone/Live;->replies:Lapp/flux/phone/Base$CardDialog;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lapp/flux/phone/Live;->replies:Lapp/flux/phone/Base$CardDialog;

    invoke-virtual {v0}, Lapp/flux/phone/Base$CardDialog;->isShowing()Z

    move-result v0

    if-eqz v0, :cond_0

    goto/16 :goto_5

    .line 1490
    :cond_0
    new-instance v0, Lapp/flux/phone/Base$CardDialog;

    const-string v2, "Reply with a message"

    invoke-static {p1}, Lapp/flux/phone/Line;->name(Landroid/telecom/Call;)Ljava/lang/String;

    move-result-object v3

    const v4, 0xe0c9

    invoke-direct {v0, p0, v4, v2, v3}, Lapp/flux/phone/Base$CardDialog;-><init>(Lapp/flux/phone/Base;ILjava/lang/String;Ljava/lang/String;)V

    iput-object v0, p0, Lapp/flux/phone/Live;->replies:Lapp/flux/phone/Base$CardDialog;

    .line 1491
    iget-object v2, p0, Lapp/flux/phone/Live;->ai:Lapp/flux/phone/FluxAI;

    .line 1492
    nop

    .line 1493
    nop

    .line 1494
    new-instance v3, Lapp/flux/phone/Live$$ExternalSyntheticLambda41;

    invoke-direct {v3, p0, p1, v0}, Lapp/flux/phone/Live$$ExternalSyntheticLambda41;-><init>(Lapp/flux/phone/Live;Landroid/telecom/Call;Lapp/flux/phone/Base$CardDialog;)V

    .line 1491
    invoke-virtual {v2, p1, v0, v3}, Lapp/flux/phone/FluxAI;->smartReply(Landroid/telecom/Call;Lapp/flux/phone/Base$CardDialog;Ljava/util/function/Consumer;)V

    .line 1508
    const/4 v8, 0x4

    new-array v9, v8, [Ljava/lang/String;

    const/4 v10, 0x0

    invoke-virtual {p0, v10}, Lapp/flux/phone/Live;->reply(I)Ljava/lang/String;

    move-result-object v2

    aput-object v2, v9, v10

    const/4 v2, 0x1

    invoke-virtual {p0, v2}, Lapp/flux/phone/Live;->reply(I)Ljava/lang/String;

    move-result-object v3

    aput-object v3, v9, v2

    invoke-virtual {p0, v1}, Lapp/flux/phone/Live;->reply(I)Ljava/lang/String;

    move-result-object v2

    aput-object v2, v9, v1

    const-string v1, "Write a message"

    const/4 v11, 0x3

    aput-object v1, v9, v11

    .line 1509
    iget-object v1, p0, Lapp/flux/phone/Live;->prefs:Landroid/content/SharedPreferences;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "quick."

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {p1}, Lapp/flux/phone/Line;->number(Landroid/telecom/Call;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p0, v3}, Lapp/flux/phone/Live;->phoneKey(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, ""

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 1510
    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_1

    aput-object v1, v9, v10

    .line 1511
    :cond_1
    move v1, v10

    :goto_0
    const/4 v2, -0x1

    const/4 v3, -0x2

    if-lt v1, v8, :cond_2

    .line 1541
    nop

    .line 1542
    iget-object p1, v0, Lapp/flux/phone/Base$CardDialog;->body:Landroid/widget/LinearLayout;

    .line 1543
    const/16 v1, 0xd

    iget v4, p0, Lapp/flux/phone/Live;->DIM:I

    const-string v5, "Choosing a reply declines the call and opens a draft."

    invoke-virtual {p0, v5, v1, v4}, Lapp/flux/phone/Live;->txt(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v1

    .line 1544
    nop

    .line 1545
    nop

    .line 1541
    invoke-virtual {p0, p1, v1, v2, v3}, Lapp/flux/phone/Live;->put(Landroid/widget/LinearLayout;Landroid/view/View;II)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    .line 1540
    nop

    .line 1546
    invoke-virtual {p1, v10}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 1547
    iget-object v1, p0, Lapp/flux/phone/Live;->regular:Landroid/graphics/Typeface;

    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 1548
    const/4 v1, 0x6

    const/16 v2, 0x8

    invoke-virtual {p0, p1, v1, v2}, Lapp/flux/phone/Live;->pad(Landroid/view/View;II)V

    .line 1549
    nop

    .line 1550
    new-instance p1, Lapp/flux/phone/Live$$ExternalSyntheticLambda43;

    invoke-direct {p1, p0, v0}, Lapp/flux/phone/Live$$ExternalSyntheticLambda43;-><init>(Lapp/flux/phone/Live;Lapp/flux/phone/Base$CardDialog;)V

    .line 1549
    invoke-virtual {v0, p1}, Lapp/flux/phone/Base$CardDialog;->setOnDismissListener(Landroid/content/DialogInterface$OnDismissListener;)V

    .line 1553
    invoke-virtual {v0}, Lapp/flux/phone/Base$CardDialog;->show()V

    .line 1554
    return-void

    .line 1512
    :cond_2
    nop

    .line 1513
    iget-object v4, v0, Lapp/flux/phone/Base$CardDialog;->body:Landroid/widget/LinearLayout;

    invoke-virtual {p0}, Lapp/flux/phone/Live;->row()Landroid/widget/LinearLayout;

    move-result-object v5

    invoke-virtual {p0, v4, v5, v2, v3}, Lapp/flux/phone/Live;->put(Landroid/widget/LinearLayout;Landroid/view/View;II)Landroid/view/View;

    move-result-object v2

    move-object v12, v2

    check-cast v12, Landroid/widget/LinearLayout;

    .line 1514
    const/high16 v2, 0x42600000    # 56.0f

    invoke-virtual {p0, v2}, Lapp/flux/phone/Live;->d(F)I

    move-result v2

    invoke-virtual {v12, v2}, Landroid/widget/LinearLayout;->setMinimumHeight(I)V

    .line 1515
    const/16 v2, 0xe

    const/16 v4, 0xc

    invoke-virtual {p0, v12, v2, v4}, Lapp/flux/phone/Live;->pad(Landroid/view/View;II)V

    .line 1516
    if-ne v1, v11, :cond_3

    iget v2, p0, Lapp/flux/phone/Live;->accent:I

    goto :goto_1

    :cond_3
    iget v2, p0, Lapp/flux/phone/Live;->SOFT:I

    :goto_1
    const/16 v4, 0x14

    invoke-virtual {p0, v12, v2, v4}, Lapp/flux/phone/Live;->bg(Landroid/view/View;II)V

    .line 1517
    aget-object v2, v9, v1

    if-ne v1, v11, :cond_4

    iget v5, p0, Lapp/flux/phone/Live;->onAccent:I

    goto :goto_2

    :cond_4
    iget v5, p0, Lapp/flux/phone/Live;->FG:I

    :goto_2
    const/16 v6, 0x10

    invoke-virtual {p0, v2, v6, v5}, Lapp/flux/phone/Live;->left(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v2

    invoke-virtual {p0, v12, v2, v10, v3}, Lapp/flux/phone/Live;->put(Landroid/widget/LinearLayout;Landroid/view/View;II)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/TextView;

    .line 1518
    invoke-virtual {v2, v10}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 1519
    if-ne v1, v11, :cond_5

    const v2, 0xe3c9

    goto :goto_3

    :cond_5
    const v2, 0xe5cc

    :goto_3
    if-ne v1, v11, :cond_6

    iget v3, p0, Lapp/flux/phone/Live;->onAccent:I

    goto :goto_4

    :cond_6
    iget v3, p0, Lapp/flux/phone/Live;->DIM:I

    :goto_4
    invoke-virtual {p0, v2, v4, v3}, Lapp/flux/phone/Live;->icon(III)Landroid/widget/TextView;

    move-result-object v2

    const/16 v3, 0x1c

    const/16 v4, 0x1a

    invoke-virtual {p0, v12, v2, v3, v4}, Lapp/flux/phone/Live;->put(Landroid/widget/LinearLayout;Landroid/view/View;II)Landroid/view/View;

    .line 1520
    nop

    .line 1521
    nop

    .line 1522
    new-instance v13, Lapp/flux/phone/Live$$ExternalSyntheticLambda42;

    move-object v2, v13

    move-object v3, p0

    move-object v4, p1

    move-object v5, v0

    move v6, v1

    move-object v7, v9

    invoke-direct/range {v2 .. v7}, Lapp/flux/phone/Live$$ExternalSyntheticLambda42;-><init>(Lapp/flux/phone/Live;Landroid/telecom/Call;Lapp/flux/phone/Base$CardDialog;I[Ljava/lang/String;)V

    .line 1520
    invoke-virtual {p0, v12, v13}, Lapp/flux/phone/Live;->click(Landroid/view/View;Ljava/lang/Runnable;)V

    .line 1538
    iget-object v2, v0, Lapp/flux/phone/Base$CardDialog;->body:Landroid/widget/LinearLayout;

    const/4 v3, 0x5

    invoke-virtual {p0, v2, v3}, Lapp/flux/phone/Live;->gap(Landroid/widget/LinearLayout;I)V

    .line 1511
    add-int/lit8 v1, v1, 0x1

    goto/16 :goto_0

    .line 1489
    :cond_7
    :goto_5
    return-void
.end method

.method record(Landroid/telecom/Call;)V
    .locals 3

    .line 1684
    sget-object v0, Lapp/flux/phone/Line;->service:Lapp/flux/phone/Line;

    if-eqz v0, :cond_7

    invoke-static {}, Lapp/flux/phone/Line;->main()Landroid/telecom/Call;

    move-result-object v0

    if-eq p1, v0, :cond_0

    goto/16 :goto_1

    .line 1685
    :cond_0
    sget-object v0, Lapp/flux/phone/Line;->service:Lapp/flux/phone/Line;

    iget-object v0, v0, Lapp/flux/phone/Line;->recorder:Lapp/flux/phone/Recorder;

    invoke-virtual {v0}, Lapp/flux/phone/Recorder;->active()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 1686
    sget-object p1, Lapp/flux/phone/Line;->service:Lapp/flux/phone/Line;

    iget-object p1, p1, Lapp/flux/phone/Line;->recorder:Lapp/flux/phone/Recorder;

    invoke-virtual {p1, p0}, Lapp/flux/phone/Recorder;->stop(Landroid/content/Context;)V

    .line 1687
    invoke-virtual {p0}, Lapp/flux/phone/Live;->recordChanged()V

    .line 1688
    return-void

    .line 1690
    :cond_1
    invoke-static {p1}, Lapp/flux/phone/Line;->state(Landroid/telecom/Call;)I

    move-result v0

    const/4 v1, 0x4

    if-ne v0, v1, :cond_6

    sget-object v0, Lapp/flux/phone/Line;->lines:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    const/4 v1, 0x1

    if-eq v0, v1, :cond_2

    goto :goto_0

    .line 1694
    :cond_2
    const-class v0, Landroid/app/KeyguardManager;

    invoke-virtual {p0, v0}, Lapp/flux/phone/Live;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/KeyguardManager;

    invoke-virtual {v0}, Landroid/app/KeyguardManager;->isKeyguardLocked()Z

    move-result v0

    if-eqz v0, :cond_3

    .line 1695
    const-string p1, "Unlock before recording"

    invoke-virtual {p0, p1}, Lapp/flux/phone/Live;->toast(Ljava/lang/String;)V

    .line 1696
    return-void

    .line 1698
    :cond_3
    const-string v0, "android.permission.CAPTURE_AUDIO_OUTPUT"

    invoke-virtual {p0, v0}, Lapp/flux/phone/Live;->ok(Ljava/lang/String;)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_4

    .line 1699
    new-instance p1, Landroid/app/AlertDialog$Builder;

    invoke-direct {p1, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 1700
    const-string v0, "Call audio unavailable"

    invoke-virtual {p1, v0}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 1702
    nop

    .line 1701
    const-string v0, "This installation lacks privileged call audio access. Check Menu \u2192 Call recordings. Flux won\u2019t substitute a microphone recording."

    invoke-virtual {p1, v0}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 1704
    const-string v0, "OK"

    invoke-virtual {p1, v0, v1}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 1705
    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    .line 1706
    return-void

    .line 1708
    :cond_4
    const-string v0, "android.permission.RECORD_AUDIO"

    invoke-virtual {p0, v0}, Lapp/flux/phone/Live;->ok(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_5

    .line 1709
    iput-object p1, p0, Lapp/flux/phone/Live;->pendingRecording:Landroid/telecom/Call;

    .line 1710
    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object p1

    const/16 v0, 0xca

    invoke-virtual {p0, p1, v0}, Lapp/flux/phone/Live;->requestPermissions([Ljava/lang/String;I)V

    .line 1711
    return-void

    .line 1713
    :cond_5
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 1714
    const-string v2, "Start call recording?"

    invoke-virtual {v0, v2}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 1716
    nop

    .line 1715
    const-string v2, "Get everyone\u2019s permission first. Recording stays on this device and stops if you leave this screen or put the call on hold."

    invoke-virtual {v0, v2}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 1718
    const-string v2, "Cancel"

    invoke-virtual {v0, v2, v1}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 1720
    nop

    .line 1721
    new-instance v1, Lapp/flux/phone/Live$$ExternalSyntheticLambda39;

    invoke-direct {v1, p0, p1}, Lapp/flux/phone/Live$$ExternalSyntheticLambda39;-><init>(Lapp/flux/phone/Live;Landroid/telecom/Call;)V

    .line 1719
    const-string p1, "Start recording"

    invoke-virtual {v0, p1, v1}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 1733
    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    .line 1734
    return-void

    .line 1691
    :cond_6
    :goto_0
    const-string p1, "Recording needs one connected call"

    invoke-virtual {p0, p1}, Lapp/flux/phone/Live;->toast(Ljava/lang/String;)V

    .line 1692
    return-void

    .line 1684
    :cond_7
    :goto_1
    return-void
.end method

.method recordChanged()V
    .locals 2

    .line 1679
    const-string v0, ""

    iput-object v0, p0, Lapp/flux/phone/Live;->lastLayout:Ljava/lang/String;

    .line 1680
    sget-object v0, Lapp/flux/phone/Line;->ui:Lapp/flux/phone/Live;

    if-ne v0, p0, :cond_0

    invoke-static {}, Lapp/flux/phone/Line;->main()Landroid/telecom/Call;

    move-result-object v0

    if-eqz v0, :cond_0

    sget-object v0, Lapp/flux/phone/Line;->service:Lapp/flux/phone/Line;

    if-eqz v0, :cond_0

    sget-object v0, Lapp/flux/phone/Line;->service:Lapp/flux/phone/Line;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lapp/flux/phone/Line;->update(Z)V

    .line 1681
    :cond_0
    return-void
.end method

.method render()V
    .locals 48

    .line 491
    move-object/from16 v15, p0

    invoke-static {}, Lapp/flux/phone/Line;->main()Landroid/telecom/Call;

    move-result-object v14

    .line 492
    const/4 v13, 0x4

    const/4 v12, 0x1

    if-eqz v14, :cond_0

    iget-object v0, v15, Lapp/flux/phone/Live;->current:Landroid/telecom/Call;

    if-ne v14, v0, :cond_0

    invoke-static {v14}, Lapp/flux/phone/Line;->state(Landroid/telecom/Call;)I

    move-result v0

    if-ne v0, v13, :cond_0

    sget-object v0, Lapp/flux/phone/Line;->lines:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-eq v0, v12, :cond_1

    :cond_0
    iget-object v0, v15, Lapp/flux/phone/Live;->ai:Lapp/flux/phone/FluxAI;

    invoke-virtual {v0}, Lapp/flux/phone/FluxAI;->close()V

    .line 493
    :cond_1
    iget-object v0, v15, Lapp/flux/phone/Live;->replies:Lapp/flux/phone/Base$CardDialog;

    const/4 v11, 0x2

    if-eqz v0, :cond_3

    iget-object v0, v15, Lapp/flux/phone/Live;->current:Landroid/telecom/Call;

    if-ne v0, v14, :cond_2

    if-eqz v14, :cond_2

    invoke-static {v14}, Lapp/flux/phone/Line;->state(Landroid/telecom/Call;)I

    move-result v0

    if-eq v0, v11, :cond_3

    .line 494
    :cond_2
    iget-object v0, v15, Lapp/flux/phone/Live;->replies:Lapp/flux/phone/Base$CardDialog;

    invoke-virtual {v0}, Lapp/flux/phone/Base$CardDialog;->dismiss()V

    .line 495
    :cond_3
    iget-object v0, v15, Lapp/flux/phone/Live;->privateNote:Landroid/app/Dialog;

    if-eqz v0, :cond_4

    if-eqz v14, :cond_4

    iget-object v0, v15, Lapp/flux/phone/Live;->current:Landroid/telecom/Call;

    if-eq v14, v0, :cond_4

    iget-object v0, v15, Lapp/flux/phone/Live;->privateNote:Landroid/app/Dialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->dismiss()V

    .line 496
    :cond_4
    if-eqz v14, :cond_58

    sget-object v0, Lapp/flux/phone/Line;->service:Lapp/flux/phone/Line;

    if-nez v0, :cond_5

    move-object v7, v15

    goto/16 :goto_2c

    .line 500
    :cond_5
    iget-boolean v0, v15, Lapp/flux/phone/Live;->ended:Z

    const-string v10, ""

    if-eqz v0, :cond_6

    .line 501
    invoke-virtual/range {p0 .. p0}, Lapp/flux/phone/Live;->stopResult()V

    .line 502
    iput-object v10, v15, Lapp/flux/phone/Live;->lastLayout:Ljava/lang/String;

    .line 504
    :cond_6
    invoke-virtual/range {p0 .. p0}, Lapp/flux/phone/Live;->isInPictureInPictureMode()Z

    move-result v0

    if-eqz v0, :cond_7

    iget-object v0, v15, Lapp/flux/phone/Live;->current:Landroid/telecom/Call;

    if-eq v14, v0, :cond_7

    .line 505
    invoke-virtual/range {p0 .. p0}, Lapp/flux/phone/Live;->finishAndRemoveTask()V

    .line 506
    sget-object v0, Lapp/flux/phone/Line;->service:Lapp/flux/phone/Line;

    invoke-virtual {v0}, Lapp/flux/phone/Line;->show()V

    .line 507
    return-void

    .line 509
    :cond_7
    invoke-static {v14}, Lapp/flux/phone/Line;->state(Landroid/telecom/Call;)I

    move-result v9

    .line 510
    const/4 v8, 0x0

    if-ne v9, v11, :cond_8

    move/from16 v16, v12

    goto :goto_0

    :cond_8
    move/from16 v16, v8

    .line 511
    :goto_0
    iget-object v0, v15, Lapp/flux/phone/Live;->current:Landroid/telecom/Call;

    if-eq v0, v14, :cond_9

    move/from16 v17, v12

    goto :goto_1

    :cond_9
    move/from16 v17, v8

    .line 512
    :goto_1
    if-nez v17, :cond_a

    iget v0, v15, Lapp/flux/phone/Live;->prev:I

    if-ne v0, v11, :cond_a

    if-nez v16, :cond_a

    move/from16 v18, v12

    goto :goto_2

    :cond_a
    move/from16 v18, v8

    .line 513
    :goto_2
    const/4 v7, 0x0

    if-eqz v17, :cond_b

    .line 514
    invoke-virtual/range {p0 .. p0}, Lapp/flux/phone/Live;->dismissPicker()V

    .line 515
    iput-object v7, v15, Lapp/flux/phone/Live;->confirmed:Landroid/telecom/CallAudioState;

    .line 516
    iput v8, v15, Lapp/flux/phone/Live;->pending:I

    .line 517
    iget-object v0, v15, Lapp/flux/phone/Live;->tones:Landroid/os/Handler;

    iget-object v1, v15, Lapp/flux/phone/Live;->expire:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 519
    iput-object v14, v15, Lapp/flux/phone/Live;->current:Landroid/telecom/Call;

    .line 520
    iput-boolean v8, v15, Lapp/flux/phone/Live;->hadRecording:Z

    iput-boolean v8, v15, Lapp/flux/phone/Live;->connected:Z

    .line 521
    iput v12, v15, Lapp/flux/phone/Live;->previousRoute:I

    .line 522
    iput-object v10, v15, Lapp/flux/phone/Live;->digits:Ljava/lang/String;

    .line 523
    iput-boolean v8, v15, Lapp/flux/phone/Live;->pad:Z

    iput-boolean v8, v15, Lapp/flux/phone/Live;->more:Z

    iput-boolean v8, v15, Lapp/flux/phone/Live;->audioOpen:Z

    .line 524
    invoke-virtual {v15, v14}, Lapp/flux/phone/Live;->lookup(Landroid/telecom/Call;)V

    .line 526
    :cond_b
    if-ne v9, v13, :cond_d

    .line 527
    iget-boolean v0, v15, Lapp/flux/phone/Live;->connected:Z

    if-nez v0, :cond_c

    .line 528
    iget v0, v15, Lapp/flux/phone/Live;->prev:I

    if-eq v0, v13, :cond_c

    .line 529
    iget-object v0, v15, Lapp/flux/phone/Live;->prefs:Landroid/content/SharedPreferences;

    const-string v1, "connectBuzz"

    invoke-interface {v0, v1, v8}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_c

    .line 530
    invoke-virtual {v14}, Landroid/telecom/Call;->getDetails()Landroid/telecom/Call$Details;

    move-result-object v0

    invoke-virtual {v0}, Landroid/telecom/Call$Details;->getCallDirection()I

    move-result v0

    if-ne v0, v12, :cond_c

    invoke-virtual/range {p0 .. p0}, Lapp/flux/phone/Live;->pulse()V

    .line 531
    :cond_c
    iput-boolean v12, v15, Lapp/flux/phone/Live;->connected:Z

    .line 532
    invoke-static {v14}, Lapp/flux/phone/Connect;->source(Landroid/telecom/Call;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_d

    invoke-virtual {v15, v14}, Lapp/flux/phone/Live;->maybeRecord(Landroid/telecom/Call;)V

    .line 534
    :cond_d
    iget v0, v15, Lapp/flux/phone/Live;->prev:I

    if-eq v9, v0, :cond_e

    .line 535
    iput v9, v15, Lapp/flux/phone/Live;->prev:I

    .line 536
    iput-boolean v8, v15, Lapp/flux/phone/Live;->pad:Z

    iput-boolean v8, v15, Lapp/flux/phone/Live;->more:Z

    iput-boolean v8, v15, Lapp/flux/phone/Live;->audioOpen:Z

    .line 538
    :cond_e
    invoke-virtual/range {p0 .. p0}, Lapp/flux/phone/Live;->audioState()Landroid/telecom/CallAudioState;

    move-result-object v6

    .line 539
    invoke-virtual {v15, v6}, Lapp/flux/phone/Live;->audioRoute(Landroid/telecom/CallAudioState;)I

    move-result v5

    .line 540
    iget v0, v15, Lapp/flux/phone/Live;->pending:I

    const/4 v4, 0x3

    const/16 v3, 0x8

    if-eq v0, v3, :cond_f

    if-nez v16, :cond_f

    if-ne v5, v12, :cond_f

    if-eq v9, v4, :cond_f

    move v0, v12

    goto :goto_3

    :cond_f
    move v0, v8

    :goto_3
    invoke-virtual {v15, v0}, Lapp/flux/phone/Live;->near(Z)V

    .line 542
    new-instance v0, Ljava/lang/StringBuilder;

    sget-object v1, Lapp/flux/phone/Line;->service:Lapp/flux/phone/Line;

    iget-object v1, v1, Lapp/flux/phone/Line;->recorder:Lapp/flux/phone/Recorder;

    invoke-virtual {v1}, Lapp/flux/phone/Recorder;->active()Z

    move-result v1

    invoke-static {v1}, Ljava/lang/String;->valueOf(Z)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 543
    const-string v1, ":"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 544
    sget-object v2, Lapp/flux/phone/Line;->ids:Ljava/util/Map;

    invoke-interface {v2, v14}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 545
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 546
    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 547
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 548
    invoke-static {v14}, Lapp/flux/phone/Line;->name(Landroid/telecom/Call;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 549
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 550
    invoke-static {v14}, Lapp/flux/phone/Line;->number(Landroid/telecom/Call;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 551
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 552
    iget-object v2, v15, Lapp/flux/phone/Live;->photo:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 553
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 554
    invoke-virtual {v14}, Landroid/telecom/Call;->getDetails()Landroid/telecom/Call$Details;

    move-result-object v2

    invoke-virtual {v2}, Landroid/telecom/Call$Details;->getCallCapabilities()I

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 555
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 556
    invoke-virtual {v14}, Landroid/telecom/Call;->getDetails()Landroid/telecom/Call$Details;

    move-result-object v2

    move/from16 v19, v5

    invoke-virtual {v2}, Landroid/telecom/Call$Details;->getConnectTimeMillis()J

    move-result-wide v4

    invoke-virtual {v0, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 557
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 558
    sget-object v2, Lapp/flux/phone/Line;->lines:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 559
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 560
    invoke-virtual {v14}, Landroid/telecom/Call;->getConferenceableCalls()Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 542
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 541
    nop

    .line 561
    iget-object v1, v15, Lapp/flux/phone/Live;->lastLayout:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_11

    if-eq v9, v3, :cond_11

    .line 562
    if-nez v16, :cond_10

    iget-object v0, v15, Lapp/flux/phone/Live;->drawer:Landroid/widget/ScrollView;

    if-eqz v0, :cond_10

    invoke-virtual {v15, v14, v6, v12}, Lapp/flux/phone/Live;->syncControls(Landroid/telecom/Call;Landroid/telecom/CallAudioState;Z)V

    .line 563
    :cond_10
    return-void

    .line 565
    :cond_11
    iput-object v0, v15, Lapp/flux/phone/Live;->lastLayout:Ljava/lang/String;

    .line 566
    iget-object v0, v15, Lapp/flux/phone/Live;->expand:Landroid/animation/ValueAnimator;

    if-eqz v0, :cond_12

    iget-object v0, v15, Lapp/flux/phone/Live;->expand:Landroid/animation/ValueAnimator;

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->cancel()V

    .line 567
    :cond_12
    iget-object v0, v15, Lapp/flux/phone/Live;->root:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->invalidate()V

    .line 568
    iget-object v0, v15, Lapp/flux/phone/Live;->root:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 569
    iget-object v0, v15, Lapp/flux/phone/Live;->root:Landroid/widget/LinearLayout;

    new-instance v1, Landroid/widget/FrameLayout;

    invoke-direct {v1, v15}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    const/4 v5, -0x1

    invoke-virtual {v15, v0, v1, v5, v8}, Lapp/flux/phone/Live;->put(Landroid/widget/LinearLayout;Landroid/view/View;II)Landroid/view/View;

    move-result-object v0

    move-object v4, v0

    check-cast v4, Landroid/widget/FrameLayout;

    .line 570
    new-instance v2, Landroid/widget/ImageView;

    invoke-direct {v2, v15}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 571
    sget-object v0, Landroid/widget/ImageView$ScaleType;->CENTER_CROP:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v2, v0}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    .line 572
    iget-object v0, v15, Lapp/flux/phone/Live;->background:Landroid/widget/FrameLayout;

    invoke-virtual {v0}, Landroid/widget/FrameLayout;->removeAllViews()V

    .line 573
    iget-object v0, v15, Lapp/flux/phone/Live;->background:Landroid/widget/FrameLayout;

    iget v1, v15, Lapp/flux/phone/Live;->BG:I

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->setBackgroundColor(I)V

    .line 574
    invoke-virtual/range {p0 .. p0}, Lapp/flux/phone/Live;->getWindow()Landroid/view/Window;

    move-result-object v0

    iget v1, v15, Lapp/flux/phone/Live;->FG:I

    const v7, -0xe6e3df

    const/16 v11, 0x18

    if-ne v1, v7, :cond_13

    move v1, v11

    goto :goto_4

    :cond_13
    move v1, v8

    :goto_4
    invoke-virtual {v15, v0, v1, v11}, Lapp/flux/phone/Live;->bars(Landroid/view/Window;II)V

    .line 575
    iget-object v0, v15, Lapp/flux/phone/Live;->prefs:Landroid/content/SharedPreferences;

    const-string v1, "floatCall"

    invoke-interface {v0, v1, v8}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    iput-boolean v0, v15, Lapp/flux/phone/Live;->floatingPanel:Z

    .line 576
    invoke-static {v14}, Lapp/flux/phone/Line;->number(Landroid/telecom/Call;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v15, v0}, Lapp/flux/phone/Live;->phoneKey(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 577
    iget-object v1, v15, Lapp/flux/phone/Live;->prefs:Landroid/content/SharedPreferences;

    new-instance v7, Ljava/lang/StringBuilder;

    const-string v11, "layout."

    invoke-direct {v7, v11}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-virtual/range {p0 .. p0}, Lapp/flux/phone/Live;->ringMode()I

    move-result v11

    invoke-interface {v1, v7, v11}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v11

    .line 578
    invoke-virtual {v14}, Landroid/telecom/Call;->getDetails()Landroid/telecom/Call$Details;

    move-result-object v1

    invoke-virtual {v1}, Landroid/telecom/Call$Details;->getCallDirection()I

    move-result v1

    if-ne v1, v12, :cond_14

    move v1, v12

    goto :goto_5

    :cond_14
    move v1, v8

    .line 579
    :goto_5
    iget-object v7, v15, Lapp/flux/phone/Live;->prefs:Landroid/content/SharedPreferences;

    new-instance v13, Ljava/lang/StringBuilder;

    const-string v12, "during."

    invoke-direct {v13, v12}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v13, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    invoke-interface {v7, v12, v8}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v7

    .line 580
    if-nez v7, :cond_16

    iget-object v7, v15, Lapp/flux/phone/Live;->prefs:Landroid/content/SharedPreferences;

    if-eqz v1, :cond_15

    const-string v1, "outLook"

    goto :goto_6

    :cond_15
    const-string v1, "inLook"

    :goto_6
    invoke-interface {v7, v1, v8}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v7

    .line 581
    :cond_16
    iget-object v1, v15, Lapp/flux/phone/Live;->prefs:Landroid/content/SharedPreferences;

    new-instance v12, Ljava/lang/StringBuilder;

    const-string v13, "faceMode."

    invoke-direct {v12, v13}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v12, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    invoke-interface {v1, v12, v8}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v13

    .line 582
    iget-object v1, v15, Lapp/flux/phone/Live;->background:Landroid/widget/FrameLayout;

    new-instance v12, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v12, v5, v5}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v2, v12}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 583
    new-instance v12, Landroid/view/View;

    invoke-direct {v12, v15}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 584
    nop

    .line 585
    new-instance v1, Landroid/graphics/drawable/GradientDrawable;

    .line 586
    sget-object v8, Landroid/graphics/drawable/GradientDrawable$Orientation;->TOP_BOTTOM:Landroid/graphics/drawable/GradientDrawable$Orientation;

    .line 587
    const/high16 v5, 0x28000000

    const/high16 v3, -0x35000000    # -8388608.0f

    move-object/from16 v29, v2

    const/high16 v2, -0x32000000

    filled-new-array {v2, v5, v3}, [I

    move-result-object v2

    .line 585
    invoke-direct {v1, v8, v2}, Landroid/graphics/drawable/GradientDrawable;-><init>(Landroid/graphics/drawable/GradientDrawable$Orientation;[I)V

    .line 584
    invoke-virtual {v12, v1}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 588
    const/16 v1, 0x8

    invoke-virtual {v12, v1}, Landroid/view/View;->setVisibility(I)V

    .line 589
    iget-object v1, v15, Lapp/flux/phone/Live;->background:Landroid/widget/FrameLayout;

    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v3, -0x1

    invoke-direct {v2, v3, v3}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v12, v2}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 590
    if-eqz v16, :cond_17

    iget-object v1, v15, Lapp/flux/phone/Live;->prefs:Landroid/content/SharedPreferences;

    const-string v2, "edge"

    const/4 v3, 0x0

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    if-eqz v1, :cond_17

    iget-object v1, v15, Lapp/flux/phone/Live;->background:Landroid/widget/FrameLayout;

    new-instance v2, Lapp/flux/phone/Motion$Edge;

    invoke-direct {v2, v15}, Lapp/flux/phone/Motion$Edge;-><init>(Lapp/flux/phone/Base;)V

    invoke-virtual {v1, v2}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;)V

    .line 591
    :cond_17
    new-instance v1, Landroid/widget/ScrollView;

    invoke-direct {v1, v15}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    .line 592
    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v3, -0x1

    invoke-direct {v2, v3, v3}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v4, v1, v2}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 593
    if-eqz v16, :cond_18

    move-object v2, v1

    goto :goto_7

    :cond_18
    const/4 v2, 0x0

    :goto_7
    iput-object v2, v15, Lapp/flux/phone/Live;->ringingControls:Landroid/widget/ScrollView;

    .line 594
    iget-object v2, v15, Lapp/flux/phone/Live;->safe:Landroid/graphics/Insets;

    invoke-virtual {v15, v2}, Lapp/flux/phone/Live;->applyBars(Landroid/graphics/Insets;)V

    .line 595
    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Landroid/widget/ScrollView;->setFillViewport(Z)V

    .line 596
    invoke-virtual/range {p0 .. p0}, Lapp/flux/phone/Live;->col()Landroid/widget/LinearLayout;

    move-result-object v8

    .line 597
    invoke-virtual {v1, v8}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    .line 598
    const/16 v5, 0xe

    if-eqz v17, :cond_19

    const/4 v1, 0x0

    invoke-virtual {v15, v8, v5, v1}, Lapp/flux/phone/Live;->enter(Landroid/view/View;II)V

    .line 599
    :cond_19
    const/high16 v3, 0x41200000    # 10.0f

    if-eqz v18, :cond_1a

    .line 600
    const v1, 0x3f2e147b    # 0.68f

    invoke-virtual {v8, v1}, Landroid/widget/LinearLayout;->setAlpha(F)V

    .line 601
    invoke-virtual {v15, v3}, Lapp/flux/phone/Live;->d(F)I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {v8, v1}, Landroid/widget/LinearLayout;->setTranslationY(F)V

    .line 602
    invoke-virtual {v8}, Landroid/widget/LinearLayout;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/view/ViewPropertyAnimator;->translationY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v1

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-virtual {v1, v2}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v1

    const/16 v2, 0x118

    invoke-virtual {v15, v2}, Lapp/flux/phone/Live;->ms(I)I

    move-result v2

    move-object/from16 v30, v4

    int-to-long v3, v2

    invoke-virtual {v1, v3, v4}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v1

    sget-object v2, Lapp/flux/phone/Live;->ease:Landroid/view/animation/Interpolator;

    invoke-virtual {v1, v2}, Landroid/view/ViewPropertyAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)Landroid/view/ViewPropertyAnimator;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/ViewPropertyAnimator;->start()V

    goto :goto_8

    .line 599
    :cond_1a
    move-object/from16 v30, v4

    .line 605
    :goto_8
    invoke-virtual/range {p0 .. p0}, Lapp/flux/phone/Live;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v1

    iget v1, v1, Landroid/content/res/Configuration;->screenHeightDp:I

    .line 606
    const/16 v2, 0x2a8

    if-ge v1, v2, :cond_1b

    const/16 v2, 0xa

    goto :goto_9

    :cond_1b
    const/16 v2, 0x1a

    :goto_9
    invoke-virtual {v15, v8, v2}, Lapp/flux/phone/Live;->gap(Landroid/widget/LinearLayout;I)V

    .line 607
    invoke-virtual/range {p0 .. p0}, Lapp/flux/phone/Live;->row()Landroid/widget/LinearLayout;

    move-result-object v2

    const/16 v3, 0x2c

    const/4 v4, -0x2

    invoke-virtual {v15, v8, v2, v4, v3}, Lapp/flux/phone/Live;->put(Landroid/widget/LinearLayout;Landroid/view/View;II)Landroid/view/View;

    move-result-object v2

    move-object v3, v2

    check-cast v3, Landroid/widget/LinearLayout;

    .line 608
    move-object/from16 v32, v6

    const/16 v2, 0xc

    if-eqz v16, :cond_1c

    .line 609
    invoke-virtual/range {p0 .. p0}, Lapp/flux/phone/Live;->logo()Landroid/widget/ImageView;

    move-result-object v6

    const/16 v5, 0x2a

    const/16 v4, 0x2a

    invoke-virtual {v15, v3, v6, v5, v4}, Lapp/flux/phone/Live;->put(Landroid/widget/LinearLayout;Landroid/view/View;II)Landroid/view/View;

    .line 610
    invoke-virtual {v15, v3, v2}, Lapp/flux/phone/Live;->gap(Landroid/widget/LinearLayout;I)V

    .line 611
    const/16 v4, 0x15

    iget v5, v15, Lapp/flux/phone/Live;->FG:I

    const-string v6, "Incoming call"

    invoke-virtual {v15, v6, v4, v5}, Lapp/flux/phone/Live;->txt(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v4

    const/4 v5, -0x2

    const/4 v6, -0x1

    invoke-virtual {v15, v3, v4, v5, v6}, Lapp/flux/phone/Live;->put(Landroid/widget/LinearLayout;Landroid/view/View;II)Landroid/view/View;

    .line 612
    move/from16 v39, v11

    move-object/from16 v40, v12

    const/16 v5, 0x11

    const-wide/16 v11, 0x0

    goto/16 :goto_d

    .line 613
    :cond_1c
    iget v4, v15, Lapp/flux/phone/Live;->CARD:I

    const/16 v5, 0x1c

    invoke-virtual {v15, v3, v4, v5}, Lapp/flux/phone/Live;->bg(Landroid/view/View;II)V

    .line 614
    const/16 v4, 0x12

    const/4 v5, 0x0

    invoke-virtual {v15, v3, v4, v5}, Lapp/flux/phone/Live;->pad(Landroid/view/View;II)V

    .line 615
    const/4 v4, 0x4

    if-ne v9, v4, :cond_1e

    .line 616
    iget-object v4, v15, Lapp/flux/phone/Live;->prefs:Landroid/content/SharedPreferences;

    iget-object v5, v15, Lapp/flux/phone/Live;->prefs:Landroid/content/SharedPreferences;

    const-string v6, "wave"

    const/4 v2, 0x1

    invoke-interface {v5, v6, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v5

    const-string v6, "timerStyle"

    invoke-interface {v4, v6, v5}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v4

    if-ne v4, v2, :cond_1d

    .line 617
    new-instance v2, Lapp/flux/phone/Motion$Signal;

    const/4 v4, 0x0

    invoke-direct {v2, v15, v4}, Lapp/flux/phone/Motion$Signal;-><init>(Lapp/flux/phone/Base;Z)V

    const/16 v4, 0x1b

    const/16 v6, 0x18

    invoke-virtual {v15, v3, v2, v4, v6}, Lapp/flux/phone/Live;->put(Landroid/widget/LinearLayout;Landroid/view/View;II)Landroid/view/View;

    goto :goto_b

    .line 616
    :cond_1d
    const/16 v6, 0x18

    goto :goto_a

    .line 615
    :cond_1e
    const/16 v6, 0x18

    .line 618
    :goto_a
    const/4 v2, 0x4

    if-eq v9, v2, :cond_1f

    const v2, 0xe1b8

    iget v4, v15, Lapp/flux/phone/Live;->accent:I

    invoke-virtual {v15, v2, v6, v4}, Lapp/flux/phone/Live;->icon(III)Landroid/widget/TextView;

    move-result-object v2

    const/16 v4, 0x1c

    const/4 v5, -0x1

    invoke-virtual {v15, v3, v2, v4, v5}, Lapp/flux/phone/Live;->put(Landroid/widget/LinearLayout;Landroid/view/View;II)Landroid/view/View;

    .line 619
    :cond_1f
    :goto_b
    const/16 v2, 0x9

    invoke-virtual {v15, v3, v2}, Lapp/flux/phone/Live;->gap(Landroid/widget/LinearLayout;I)V

    .line 620
    invoke-virtual {v14}, Landroid/telecom/Call;->getDetails()Landroid/telecom/Call$Details;

    move-result-object v2

    invoke-virtual {v2}, Landroid/telecom/Call$Details;->getConnectTimeMillis()J

    move-result-wide v4

    .line 621
    const/4 v2, 0x4

    if-ne v9, v2, :cond_20

    const-wide/16 v34, 0x0

    cmp-long v2, v4, v34

    if-lez v2, :cond_20

    .line 622
    new-instance v2, Landroid/widget/Chronometer;

    invoke-direct {v2, v15}, Landroid/widget/Chronometer;-><init>(Landroid/content/Context;)V

    const/4 v6, -0x2

    invoke-virtual {v15, v3, v2, v6, v6}, Lapp/flux/phone/Live;->put(Landroid/widget/LinearLayout;Landroid/view/View;II)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/Chronometer;

    .line 623
    iget-object v6, v15, Lapp/flux/phone/Live;->bold:Landroid/graphics/Typeface;

    invoke-virtual {v2, v6}, Landroid/widget/Chronometer;->setTypeface(Landroid/graphics/Typeface;)V

    .line 624
    iget v6, v15, Lapp/flux/phone/Live;->FG:I

    invoke-virtual {v2, v6}, Landroid/widget/Chronometer;->setTextColor(I)V

    .line 625
    const/high16 v6, 0x41980000    # 19.0f

    invoke-virtual {v2, v6}, Landroid/widget/Chronometer;->setTextSize(F)V

    .line 626
    nop

    .line 627
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v37

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v39

    sub-long v4, v39, v4

    move/from16 v39, v11

    move-object/from16 v40, v12

    const-wide/16 v11, 0x0

    invoke-static {v11, v12, v4, v5}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v4

    sub-long v4, v37, v4

    .line 626
    invoke-virtual {v2, v4, v5}, Landroid/widget/Chronometer;->setBase(J)V

    .line 628
    invoke-virtual {v2}, Landroid/widget/Chronometer;->start()V

    .line 629
    const/16 v5, 0x11

    goto :goto_d

    .line 621
    :cond_20
    move/from16 v39, v11

    move-object/from16 v40, v12

    const-wide/16 v11, 0x0

    .line 630
    nop

    .line 631
    nop

    .line 632
    nop

    .line 633
    const/4 v2, 0x3

    if-ne v9, v2, :cond_21

    .line 634
    const-string v2, "On hold"

    goto :goto_c

    .line 635
    :cond_21
    const/4 v2, 0x4

    if-ne v9, v2, :cond_22

    .line 636
    const-string v2, "Connected"

    goto :goto_c

    .line 637
    :cond_22
    const/16 v2, 0xa

    if-ne v9, v2, :cond_23

    .line 638
    const-string v2, "Ending call"

    goto :goto_c

    .line 639
    :cond_23
    const/16 v2, 0x8

    if-ne v9, v2, :cond_24

    const-string v2, "Choose SIM"

    goto :goto_c

    :cond_24
    const-string v2, "Calling\u2026"

    .line 640
    :goto_c
    nop

    .line 641
    iget v4, v15, Lapp/flux/phone/Live;->FG:I

    .line 632
    const/16 v5, 0x11

    invoke-virtual {v15, v2, v5, v4}, Lapp/flux/phone/Live;->txt(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v2

    .line 642
    nop

    .line 643
    nop

    .line 630
    const/4 v4, -0x2

    const/4 v6, -0x1

    invoke-virtual {v15, v3, v2, v4, v6}, Lapp/flux/phone/Live;->put(Landroid/widget/LinearLayout;Landroid/view/View;II)Landroid/view/View;

    .line 645
    :goto_d
    sget-object v2, Lapp/flux/phone/Line;->service:Lapp/flux/phone/Line;

    iget-object v2, v2, Lapp/flux/phone/Line;->recorder:Lapp/flux/phone/Recorder;

    invoke-virtual {v2, v14}, Lapp/flux/phone/Recorder;->owns(Landroid/telecom/Call;)Z

    move-result v2

    const/4 v4, 0x6

    const/16 v6, 0x30

    if-eqz v2, :cond_25

    .line 646
    const/4 v2, 0x1

    iput-boolean v2, v15, Lapp/flux/phone/Live;->hadRecording:Z

    .line 647
    const/16 v2, 0x8

    invoke-virtual {v15, v8, v2}, Lapp/flux/phone/Live;->gap(Landroid/widget/LinearLayout;I)V

    .line 648
    invoke-virtual/range {p0 .. p0}, Lapp/flux/phone/Live;->row()Landroid/widget/LinearLayout;

    move-result-object v2

    const/4 v5, -0x2

    invoke-virtual {v15, v8, v2, v5, v6}, Lapp/flux/phone/Live;->put(Landroid/widget/LinearLayout;Landroid/view/View;II)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/LinearLayout;

    .line 649
    iget v5, v15, Lapp/flux/phone/Live;->CARD:I

    const/16 v11, 0x1a

    invoke-virtual {v15, v2, v5, v11}, Lapp/flux/phone/Live;->bg(Landroid/view/View;II)V

    .line 650
    const/4 v5, 0x0

    invoke-virtual {v15, v2, v4, v5}, Lapp/flux/phone/Live;->pad(Landroid/view/View;II)V

    .line 651
    iget v5, v15, Lapp/flux/phone/Live;->RED:I

    new-instance v11, Lapp/flux/phone/Live$$ExternalSyntheticLambda13;

    invoke-direct {v11, v15, v14}, Lapp/flux/phone/Live$$ExternalSyntheticLambda13;-><init>(Lapp/flux/phone/Live;Landroid/telecom/Call;)V

    const v12, 0xe047

    const-string v4, "Stop recording"

    invoke-virtual {v15, v12, v4, v5, v11}, Lapp/flux/phone/Live;->btn(ILjava/lang/String;ILjava/lang/Runnable;)Landroid/widget/TextView;

    move-result-object v4

    invoke-virtual {v15, v2, v4, v6, v6}, Lapp/flux/phone/Live;->put(Landroid/widget/LinearLayout;Landroid/view/View;II)Landroid/view/View;

    .line 652
    new-instance v4, Landroid/widget/Chronometer;

    invoke-direct {v4, v15}, Landroid/widget/Chronometer;-><init>(Landroid/content/Context;)V

    const/4 v5, -0x2

    invoke-virtual {v15, v2, v4, v5, v5}, Lapp/flux/phone/Live;->put(Landroid/widget/LinearLayout;Landroid/view/View;II)Landroid/view/View;

    move-result-object v4

    check-cast v4, Landroid/widget/Chronometer;

    .line 653
    sget-object v5, Lapp/flux/phone/Line;->service:Lapp/flux/phone/Line;

    iget-object v5, v5, Lapp/flux/phone/Line;->recorder:Lapp/flux/phone/Recorder;

    iget-wide v11, v5, Lapp/flux/phone/Recorder;->startTime:J

    invoke-virtual {v4, v11, v12}, Landroid/widget/Chronometer;->setBase(J)V

    .line 654
    iget v5, v15, Lapp/flux/phone/Live;->RED:I

    invoke-virtual {v4, v5}, Landroid/widget/Chronometer;->setTextColor(I)V

    .line 655
    iget-object v5, v15, Lapp/flux/phone/Live;->bold:Landroid/graphics/Typeface;

    invoke-virtual {v4, v5}, Landroid/widget/Chronometer;->setTypeface(Landroid/graphics/Typeface;)V

    .line 656
    const-string v5, "REC  %s"

    invoke-virtual {v4, v5}, Landroid/widget/Chronometer;->setFormat(Ljava/lang/String;)V

    .line 657
    invoke-virtual {v4}, Landroid/widget/Chronometer;->start()V

    .line 658
    nop

    .line 659
    nop

    .line 660
    nop

    .line 661
    nop

    .line 662
    nop

    .line 663
    iget v4, v15, Lapp/flux/phone/Live;->accent:I

    .line 664
    new-instance v5, Lapp/flux/phone/Live$$ExternalSyntheticLambda15;

    invoke-direct {v5, v15, v14}, Lapp/flux/phone/Live$$ExternalSyntheticLambda15;-><init>(Lapp/flux/phone/Live;Landroid/telecom/Call;)V

    .line 660
    const v11, 0xe866

    const-string v12, "Bookmark"

    invoke-virtual {v15, v11, v12, v4, v5}, Lapp/flux/phone/Live;->btn(ILjava/lang/String;ILjava/lang/Runnable;)Landroid/widget/TextView;

    move-result-object v4

    .line 670
    nop

    .line 671
    nop

    .line 658
    invoke-virtual {v15, v2, v4, v6, v6}, Lapp/flux/phone/Live;->put(Landroid/widget/LinearLayout;Landroid/view/View;II)Landroid/view/View;

    .line 673
    :cond_25
    iget-object v2, v15, Lapp/flux/phone/Live;->prefs:Landroid/content/SharedPreferences;

    const-string v4, "nameOffset"

    const/16 v5, 0xc

    invoke-interface {v2, v4, v5}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v2

    invoke-virtual {v15, v8, v2}, Lapp/flux/phone/Live;->gap(Landroid/widget/LinearLayout;I)V

    .line 674
    iget-object v2, v15, Lapp/flux/phone/Live;->prefs:Landroid/content/SharedPreferences;

    const-string v4, "nameSize"

    const/16 v5, 0x24

    invoke-interface {v2, v4, v5}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v2

    .line 675
    invoke-static {v14}, Lapp/flux/phone/Line;->name(Landroid/telecom/Call;)Ljava/lang/String;

    move-result-object v4

    iget v11, v15, Lapp/flux/phone/Live;->FG:I

    invoke-virtual {v15, v4, v2, v11}, Lapp/flux/phone/Live;->txt(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v4

    add-int/lit8 v11, v2, 0xe

    const/4 v12, -0x1

    invoke-virtual {v15, v8, v4, v12, v11}, Lapp/flux/phone/Live;->put(Landroid/widget/LinearLayout;Landroid/view/View;II)Landroid/view/View;

    move-result-object v4

    move-object v11, v4

    check-cast v11, Landroid/widget/TextView;

    .line 676
    const/16 v4, 0xf

    const/4 v12, 0x0

    invoke-virtual {v15, v11, v4, v12}, Lapp/flux/phone/Live;->pad(Landroid/view/View;II)V

    .line 677
    const/16 v4, 0x12

    const/4 v6, 0x1

    const/4 v12, 0x2

    invoke-virtual {v11, v4, v2, v6, v12}, Landroid/widget/TextView;->setAutoSizeTextTypeUniformWithConfiguration(IIII)V

    .line 678
    invoke-static {v14}, Lapp/flux/phone/Connect;->source(Landroid/telecom/Call;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_26

    .line 679
    invoke-virtual/range {p0 .. p0}, Lapp/flux/phone/Live;->row()Landroid/widget/LinearLayout;

    move-result-object v2

    const/16 v4, 0x20

    const/4 v6, -0x2

    invoke-virtual {v15, v8, v2, v6, v4}, Lapp/flux/phone/Live;->put(Landroid/widget/LinearLayout;Landroid/view/View;II)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/LinearLayout;

    .line 680
    iget v4, v15, Lapp/flux/phone/Live;->CARD:I

    const/16 v6, 0x10

    invoke-virtual {v15, v2, v4, v6}, Lapp/flux/phone/Live;->bg(Landroid/view/View;II)V

    .line 681
    const/16 v4, 0xc

    const/4 v6, 0x0

    invoke-virtual {v15, v2, v4, v6}, Lapp/flux/phone/Live;->pad(Landroid/view/View;II)V

    .line 682
    new-instance v6, Landroid/widget/ImageView;

    invoke-direct {v6, v15}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    const/16 v12, 0x12

    invoke-virtual {v15, v2, v6, v12, v12}, Lapp/flux/phone/Live;->put(Landroid/widget/LinearLayout;Landroid/view/View;II)Landroid/view/View;

    move-result-object v6

    check-cast v6, Landroid/widget/ImageView;

    .line 683
    invoke-static {v14}, Lapp/flux/phone/Connect;->source(Landroid/telecom/Call;)Ljava/lang/String;

    move-result-object v12

    invoke-static {v15, v6, v12}, Lapp/flux/phone/Connect;->badge(Lapp/flux/phone/Base;Landroid/widget/ImageView;Ljava/lang/String;)V

    .line 684
    const/4 v6, 0x6

    invoke-virtual {v15, v2, v6}, Lapp/flux/phone/Live;->gap(Landroid/widget/LinearLayout;I)V

    .line 685
    invoke-static {v14}, Lapp/flux/phone/Connect;->source(Landroid/telecom/Call;)Ljava/lang/String;

    move-result-object v6

    invoke-static {v6}, Lapp/flux/phone/AppSource;->label(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    iget v12, v15, Lapp/flux/phone/Live;->accent:I

    const/16 v4, 0xe

    invoke-virtual {v15, v6, v4, v12}, Lapp/flux/phone/Live;->txt(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v6

    const/16 v4, 0x20

    const/4 v12, -0x2

    invoke-virtual {v15, v2, v6, v12, v4}, Lapp/flux/phone/Live;->put(Landroid/widget/LinearLayout;Landroid/view/View;II)Landroid/view/View;

    .line 686
    const/16 v6, 0x1c

    goto :goto_e

    :cond_26
    const/4 v12, -0x2

    invoke-static {v14}, Lapp/flux/phone/Line;->number(Landroid/telecom/Call;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v14}, Lapp/flux/phone/Line;->name(Landroid/telecom/Call;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_27

    invoke-static {v14}, Lapp/flux/phone/Line;->number(Landroid/telecom/Call;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_27

    .line 687
    invoke-static {v14}, Lapp/flux/phone/Line;->number(Landroid/telecom/Call;)Ljava/lang/String;

    move-result-object v2

    iget v4, v15, Lapp/flux/phone/Live;->DIM:I

    const/16 v6, 0x12

    invoke-virtual {v15, v2, v6, v4}, Lapp/flux/phone/Live;->txt(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v2

    const/4 v4, -0x1

    const/16 v6, 0x1c

    invoke-virtual {v15, v8, v2, v4, v6}, Lapp/flux/phone/Live;->put(Landroid/widget/LinearLayout;Landroid/view/View;II)Landroid/view/View;

    goto :goto_e

    .line 686
    :cond_27
    const/16 v6, 0x1c

    .line 688
    :goto_e
    iget-object v2, v15, Lapp/flux/phone/Live;->prefs:Landroid/content/SharedPreferences;

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v6, "note."

    invoke-direct {v4, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-interface {v2, v4, v10}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 689
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_2b

    .line 690
    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_2a

    .line 691
    iget-object v0, v15, Lapp/flux/phone/Live;->prefs:Landroid/content/SharedPreferences;

    const-string v4, "showMemo"

    const/4 v6, 0x0

    invoke-interface {v0, v4, v6}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_29

    .line 692
    const-class v0, Landroid/app/KeyguardManager;

    invoke-virtual {v15, v0}, Lapp/flux/phone/Live;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/KeyguardManager;

    invoke-virtual {v0}, Landroid/app/KeyguardManager;->isKeyguardLocked()Z

    move-result v0

    if-nez v0, :cond_28

    .line 693
    iget v0, v15, Lapp/flux/phone/Live;->FG:I

    const/16 v6, 0xe

    invoke-virtual {v15, v2, v6, v0}, Lapp/flux/phone/Live;->txt(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v0

    const/4 v2, -0x1

    invoke-virtual {v15, v8, v0, v2, v5}, Lapp/flux/phone/Live;->put(Landroid/widget/LinearLayout;Landroid/view/View;II)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    .line 694
    iget v2, v15, Lapp/flux/phone/Live;->CARD:I

    const/16 v4, 0x12

    invoke-virtual {v15, v0, v2, v4}, Lapp/flux/phone/Live;->bg(Landroid/view/View;II)V

    .line 695
    const/16 v2, 0x10

    const/4 v4, 0x0

    invoke-virtual {v15, v0, v2, v4}, Lapp/flux/phone/Live;->pad(Landroid/view/View;II)V

    .line 696
    new-instance v2, Lapp/flux/phone/Live$$ExternalSyntheticLambda16;

    invoke-direct {v2, v15, v14}, Lapp/flux/phone/Live$$ExternalSyntheticLambda16;-><init>(Lapp/flux/phone/Live;Landroid/telecom/Call;)V

    invoke-virtual {v15, v0, v2}, Lapp/flux/phone/Live;->click(Landroid/view/View;Ljava/lang/Runnable;)V

    goto :goto_f

    .line 692
    :cond_28
    const/16 v6, 0xe

    goto :goto_f

    .line 691
    :cond_29
    const/16 v6, 0xe

    goto :goto_f

    .line 690
    :cond_2a
    const/16 v6, 0xe

    goto :goto_f

    .line 689
    :cond_2b
    const/16 v6, 0xe

    .line 698
    :goto_f
    const/16 v4, 0x8

    if-ne v9, v4, :cond_32

    .line 699
    invoke-virtual {v14}, Landroid/telecom/Call;->getDetails()Landroid/telecom/Call$Details;

    move-result-object v0

    invoke-virtual {v0}, Landroid/telecom/Call$Details;->getIntentExtras()Landroid/os/Bundle;

    move-result-object v0

    .line 701
    if-nez v0, :cond_2c

    const/4 v2, 0x0

    goto :goto_10

    :cond_2c
    const-string v2, "selectPhoneAccountAccounts"

    invoke-virtual {v0, v2}, Landroid/os/Bundle;->getParcelableArrayList(Ljava/lang/String;)Ljava/util/ArrayList;

    move-result-object v0

    move-object v2, v0

    .line 700
    :goto_10
    nop

    .line 702
    if-eqz v2, :cond_2d

    invoke-virtual {v2}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_2e

    .line 705
    :cond_2d
    :try_start_0
    new-instance v0, Ljava/util/ArrayList;

    const-class v5, Landroid/telecom/TelecomManager;

    invoke-virtual {v15, v5}, Lapp/flux/phone/Live;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroid/telecom/TelecomManager;

    invoke-virtual {v5}, Landroid/telecom/TelecomManager;->getCallCapablePhoneAccounts()Ljava/util/List;

    move-result-object v5

    invoke-direct {v0, v5}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V
    :try_end_0
    .catch Ljava/lang/SecurityException; {:try_start_0 .. :try_end_0} :catch_0

    .line 704
    nop

    .line 706
    move-object v2, v0

    goto :goto_11

    :catch_0
    move-exception v0

    .line 708
    :cond_2e
    :goto_11
    if-eqz v2, :cond_31

    .line 709
    invoke-virtual {v2}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_12
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-nez v0, :cond_2f

    const/16 v6, 0x30

    goto :goto_15

    :cond_2f
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    move-object v5, v0

    check-cast v5, Landroid/telecom/PhoneAccountHandle;

    .line 710
    nop

    .line 712
    :try_start_1
    const-class v0, Landroid/telecom/TelecomManager;

    invoke-virtual {v15, v0}, Lapp/flux/phone/Live;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/telecom/TelecomManager;

    invoke-virtual {v0, v5}, Landroid/telecom/TelecomManager;->getPhoneAccount(Landroid/telecom/PhoneAccountHandle;)Landroid/telecom/PhoneAccount;

    move-result-object v0
    :try_end_1
    .catch Ljava/lang/SecurityException; {:try_start_1 .. :try_end_1} :catch_1

    .line 713
    goto :goto_13

    :catch_1
    move-exception v0

    const/4 v0, 0x0

    .line 715
    :goto_13
    const/4 v4, 0x5

    invoke-virtual {v15, v8, v4}, Lapp/flux/phone/Live;->gap(Landroid/widget/LinearLayout;I)V

    .line 716
    nop

    .line 717
    nop

    .line 718
    nop

    .line 719
    if-nez v0, :cond_30

    const-string v0, "SIM"

    goto :goto_14

    :cond_30
    invoke-virtual {v0}, Landroid/telecom/PhoneAccount;->getLabel()Ljava/lang/CharSequence;

    move-result-object v0

    invoke-interface {v0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v0

    .line 720
    :goto_14
    nop

    .line 721
    iget v4, v15, Lapp/flux/phone/Live;->SOFT:I

    .line 722
    new-instance v6, Lapp/flux/phone/Live$$ExternalSyntheticLambda17;

    invoke-direct {v6, v14, v5}, Lapp/flux/phone/Live$$ExternalSyntheticLambda17;-><init>(Landroid/telecom/Call;Landroid/telecom/PhoneAccountHandle;)V

    .line 718
    const v5, 0xe0b0

    invoke-virtual {v15, v0, v5, v4, v6}, Lapp/flux/phone/Live;->pill(Ljava/lang/String;IILjava/lang/Runnable;)Landroid/widget/LinearLayout;

    move-result-object v0

    .line 723
    nop

    .line 724
    nop

    .line 716
    const/16 v4, 0x104

    const/16 v6, 0x30

    invoke-virtual {v15, v8, v0, v4, v6}, Lapp/flux/phone/Live;->put(Landroid/widget/LinearLayout;Landroid/view/View;II)Landroid/view/View;

    const/16 v4, 0x8

    const/16 v6, 0xe

    goto :goto_12

    .line 708
    :cond_31
    const/16 v6, 0x30

    goto :goto_15

    .line 698
    :cond_32
    const/16 v6, 0x30

    .line 728
    :goto_15
    invoke-virtual/range {p0 .. p0}, Lapp/flux/phone/Live;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v0

    iget v0, v0, Landroid/content/res/Configuration;->screenWidthDp:I

    const/4 v2, 0x2

    div-int/2addr v0, v2

    const/16 v2, 0x2a3

    if-ge v1, v2, :cond_33

    const/16 v1, 0x90

    goto :goto_16

    :cond_33
    const/16 v1, 0xd2

    :goto_16
    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result v0

    .line 729
    new-instance v5, Landroid/widget/FrameLayout;

    invoke-direct {v5, v15}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 731
    nop

    .line 732
    nop

    .line 733
    new-instance v1, Lapp/flux/phone/Live$1;

    invoke-direct {v1, v15, v15}, Lapp/flux/phone/Live$1;-><init>(Lapp/flux/phone/Live;Landroid/content/Context;)V

    .line 741
    nop

    .line 742
    nop

    .line 731
    const/4 v2, 0x0

    const/4 v4, -0x1

    invoke-virtual {v15, v8, v1, v4, v2}, Lapp/flux/phone/Live;->put(Landroid/widget/LinearLayout;Landroid/view/View;II)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/FrameLayout;

    .line 730
    nop

    .line 744
    if-eqz v16, :cond_35

    if-nez v13, :cond_34

    iget-object v4, v15, Lapp/flux/phone/Live;->prefs:Landroid/content/SharedPreferences;

    const-string v6, "cover"

    invoke-interface {v4, v6, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v4

    move/from16 v36, v4

    goto :goto_17

    :cond_34
    const/4 v2, 0x1

    if-ne v13, v2, :cond_36

    move/from16 v36, v2

    goto :goto_17

    :cond_35
    const/4 v2, 0x1

    if-ne v7, v2, :cond_36

    const/16 v36, 0x1

    goto :goto_17

    :cond_36
    const/16 v36, 0x0

    .line 743
    :goto_17
    nop

    .line 745
    if-nez v16, :cond_37

    const/4 v2, 0x2

    if-ne v7, v2, :cond_37

    const/4 v2, 0x1

    goto :goto_18

    :cond_37
    const/4 v2, 0x0

    .line 746
    :goto_18
    if-nez v2, :cond_3a

    if-nez v36, :cond_3a

    if-nez v16, :cond_38

    const/4 v4, 0x3

    if-eq v7, v4, :cond_39

    goto :goto_19

    :cond_38
    const/4 v4, 0x3

    :goto_19
    iget-object v6, v15, Lapp/flux/phone/Live;->prefs:Landroid/content/SharedPreferences;

    const-string v7, "blur"

    const/4 v4, 0x0

    invoke-interface {v6, v7, v4}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v6

    if-eqz v6, :cond_3a

    :cond_39
    const/4 v7, 0x1

    goto :goto_1a

    :cond_3a
    const/4 v7, 0x0

    .line 747
    :goto_1a
    if-eqz v36, :cond_3b

    .line 748
    const/4 v4, 0x4

    invoke-virtual {v1, v4}, Landroid/widget/FrameLayout;->setVisibility(I)V

    .line 749
    nop

    .line 750
    new-instance v4, Landroid/graphics/drawable/GradientDrawable;

    .line 751
    sget-object v6, Landroid/graphics/drawable/GradientDrawable$Orientation;->TOP_BOTTOM:Landroid/graphics/drawable/GradientDrawable$Orientation;

    .line 752
    const/4 v12, 0x6

    new-array v12, v12, [I

    .line 753
    const/high16 v37, -0x4b000000

    const/16 v26, 0x0

    aput v37, v12, v26

    const/high16 v37, -0x6e000000

    const/16 v25, 0x1

    aput v37, v12, v25

    const/high16 v37, 0x9000000

    const/16 v22, 0x2

    aput v37, v12, v22

    const/16 v24, 0x4

    aput v37, v12, v24

    const/16 v37, 0x5

    const/high16 v41, -0x6e000000

    aput v41, v12, v37

    .line 750
    invoke-direct {v4, v6, v12}, Landroid/graphics/drawable/GradientDrawable;-><init>(Landroid/graphics/drawable/GradientDrawable$Orientation;[I)V

    .line 749
    move-object/from16 v12, v40

    invoke-virtual {v12, v4}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    goto :goto_1b

    .line 747
    :cond_3b
    move-object/from16 v12, v40

    const/16 v22, 0x2

    const/16 v24, 0x4

    const/16 v25, 0x1

    const/16 v26, 0x0

    .line 757
    :goto_1b
    invoke-static {v14}, Lapp/flux/phone/Line;->number(Landroid/telecom/Call;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_3c

    move-object/from16 v37, v1

    const/4 v1, 0x0

    const/4 v6, 0x0

    goto :goto_1c

    :cond_3c
    iget-object v4, v15, Lapp/flux/phone/Live;->prefs:Landroid/content/SharedPreferences;

    new-instance v6, Ljava/lang/StringBuilder;

    move-object/from16 v37, v1

    const-string v1, "poster."

    invoke-direct {v6, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {v14}, Lapp/flux/phone/Line;->number(Landroid/telecom/Call;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v15, v1}, Lapp/flux/phone/Live;->phoneKey(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v6, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const/4 v6, 0x0

    invoke-interface {v4, v1, v6}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 756
    :goto_1c
    nop

    .line 758
    if-eqz v2, :cond_3e

    :cond_3d
    move-object v4, v6

    goto :goto_1e

    :cond_3e
    if-eqz v1, :cond_3f

    :goto_1d
    move-object v4, v1

    goto :goto_1e

    :cond_3f
    if-nez v7, :cond_40

    if-eqz v36, :cond_3d

    :cond_40
    iget-object v1, v15, Lapp/flux/phone/Live;->photo:Ljava/lang/String;

    goto :goto_1d

    .line 759
    :goto_1e
    if-eqz v4, :cond_42

    .line 760
    iget-object v2, v15, Lapp/flux/phone/Live;->photo:Ljava/lang/String;

    .line 761
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v6, "poster20:"

    invoke-direct {v1, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v7}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    .line 763
    new-instance v40, Lapp/flux/phone/Live$$ExternalSyntheticLambda18;

    move-object/from16 v41, v37

    move-object/from16 v1, v40

    move-object/from16 v33, v2

    move-object/from16 v2, p0

    move-object/from16 v28, v3

    move-object v3, v6

    move-object/from16 v20, v4

    move-object/from16 v31, v30

    const/16 v27, 0x3

    const/16 v30, -0x1

    move-object v4, v14

    move-object/from16 v43, v5

    move/from16 v42, v19

    const/16 v19, 0xe

    const/16 v30, 0x1c

    const-wide/16 v34, 0x0

    move-object/from16 v5, v29

    move/from16 v21, v0

    move-object v0, v6

    move-object/from16 v44, v32

    const/16 v23, 0x18

    const/16 v29, 0x0

    move-object/from16 v6, v31

    move/from16 v29, v7

    move-object/from16 v26, v8

    move-object v8, v11

    move v11, v9

    move-object/from16 v9, v26

    move-object/from16 v45, v10

    move/from16 v10, v16

    move/from16 v46, v11

    move/from16 v22, v23

    move/from16 v47, v39

    move-object/from16 v11, v28

    move/from16 v23, v13

    move/from16 v13, v36

    move-object/from16 v24, v14

    move/from16 v14, v23

    move-object/from16 v15, v41

    invoke-direct/range {v1 .. v15}, Lapp/flux/phone/Live$$ExternalSyntheticLambda18;-><init>(Lapp/flux/phone/Live;Ljava/lang/String;Landroid/telecom/Call;Landroid/widget/ImageView;Landroid/widget/FrameLayout;ZLandroid/widget/TextView;Landroid/widget/LinearLayout;ZLandroid/widget/LinearLayout;Landroid/view/View;ZILandroid/widget/FrameLayout;)V

    .line 762
    nop

    .line 807
    sget-object v1, Lapp/flux/phone/Live;->cache:Landroid/util/LruCache;

    invoke-virtual {v1, v0}, Landroid/util/LruCache;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    if-eqz v1, :cond_41

    invoke-interface/range {v40 .. v40}, Ljava/lang/Runnable;->run()V

    goto :goto_1f

    .line 809
    :cond_41
    sget-object v9, Lapp/flux/phone/Live;->pool:Ljava/util/concurrent/ExecutorService;

    .line 810
    new-instance v10, Lapp/flux/phone/Live$$ExternalSyntheticLambda19;

    move-object v1, v10

    move-object/from16 v2, p0

    move-object/from16 v3, v20

    move/from16 v4, v29

    move-object/from16 v5, v33

    move-object/from16 v6, v24

    move-object v7, v0

    move-object/from16 v8, v40

    invoke-direct/range {v1 .. v8}, Lapp/flux/phone/Live$$ExternalSyntheticLambda19;-><init>(Lapp/flux/phone/Live;Ljava/lang/String;ZLjava/lang/String;Landroid/telecom/Call;Ljava/lang/String;Ljava/lang/Runnable;)V

    .line 809
    invoke-interface {v9, v10}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    goto :goto_1f

    .line 759
    :cond_42
    move/from16 v21, v0

    move-object/from16 v43, v5

    move-object/from16 v26, v8

    move/from16 v46, v9

    move-object/from16 v45, v10

    move-object/from16 v24, v14

    move/from16 v42, v19

    move-object/from16 v31, v30

    move-object/from16 v44, v32

    move-object/from16 v41, v37

    move/from16 v47, v39

    const/16 v19, 0xe

    const/16 v22, 0x18

    const/16 v27, 0x3

    const/16 v30, 0x1c

    const-wide/16 v34, 0x0

    .line 826
    :goto_1f
    new-instance v0, Landroid/widget/FrameLayout$LayoutParams;

    add-int/lit8 v1, v21, 0x24

    int-to-float v1, v1

    move-object/from16 v7, p0

    invoke-virtual {v7, v1}, Lapp/flux/phone/Live;->d(F)I

    move-result v2

    invoke-virtual {v7, v1}, Lapp/flux/phone/Live;->d(F)I

    move-result v1

    const/16 v3, 0x11

    invoke-direct {v0, v2, v1, v3}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    move-object/from16 v2, v41

    move-object/from16 v1, v43

    invoke-virtual {v2, v1, v0}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 827
    nop

    .line 828
    new-instance v0, Lapp/flux/phone/Live$$ExternalSyntheticLambda20;

    move/from16 v4, v21

    invoke-direct {v0, v7, v4, v1}, Lapp/flux/phone/Live$$ExternalSyntheticLambda20;-><init>(Lapp/flux/phone/Live;ILandroid/widget/FrameLayout;)V

    .line 827
    invoke-virtual {v2, v0}, Landroid/widget/FrameLayout;->addOnLayoutChangeListener(Landroid/view/View$OnLayoutChangeListener;)V

    .line 834
    iput-object v1, v7, Lapp/flux/phone/Live;->portrait:Landroid/view/View;

    .line 836
    if-eqz v16, :cond_43

    if-nez v36, :cond_43

    .line 837
    invoke-static/range {v24 .. v24}, Lapp/flux/phone/Line;->name(Landroid/telecom/Call;)Ljava/lang/String;

    move-result-object v0

    iget-object v2, v7, Lapp/flux/phone/Live;->photo:Ljava/lang/String;

    iget-object v5, v7, Lapp/flux/phone/Live;->prefs:Landroid/content/SharedPreferences;

    move-object/from16 v8, v24

    invoke-static {v8, v5}, Lapp/flux/phone/Line;->shapeFor(Landroid/telecom/Call;Landroid/content/SharedPreferences;)I

    move-result v5

    invoke-virtual {v7, v0, v2, v4, v5}, Lapp/flux/phone/Live;->avatar(Ljava/lang/String;Ljava/lang/String;II)Lapp/flux/phone/Monogram;

    move-result-object v0

    goto :goto_21

    .line 836
    :cond_43
    move-object/from16 v8, v24

    .line 838
    invoke-static {v8}, Lapp/flux/phone/Line;->name(Landroid/telecom/Call;)Ljava/lang/String;

    move-result-object v0

    if-eqz v36, :cond_44

    const/4 v2, 0x0

    goto :goto_20

    :cond_44
    iget-object v2, v7, Lapp/flux/phone/Live;->photo:Ljava/lang/String;

    :goto_20
    invoke-virtual {v7, v0, v2, v4}, Lapp/flux/phone/Live;->avatar(Ljava/lang/String;Ljava/lang/String;I)Lapp/flux/phone/Monogram;

    move-result-object v0

    .line 835
    :goto_21
    nop

    .line 839
    if-nez v16, :cond_49

    .line 840
    if-nez v36, :cond_48

    .line 841
    move/from16 v2, v46

    const/4 v5, 0x4

    if-ne v2, v5, :cond_47

    .line 842
    iget-object v2, v7, Lapp/flux/phone/Live;->prefs:Landroid/content/SharedPreferences;

    const-string v5, "timerStyle"

    const/4 v6, 0x1

    invoke-interface {v2, v5, v6}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v2

    const/4 v5, 0x2

    if-ne v2, v5, :cond_46

    .line 843
    invoke-virtual {v8}, Landroid/telecom/Call;->getDetails()Landroid/telecom/Call$Details;

    move-result-object v2

    invoke-virtual {v2}, Landroid/telecom/Call$Details;->getConnectTimeMillis()J

    move-result-wide v9

    cmp-long v2, v9, v34

    if-lez v2, :cond_45

    .line 844
    nop

    .line 845
    new-instance v2, Lapp/flux/phone/Motion$ClockRing;

    invoke-virtual {v8}, Landroid/telecom/Call;->getDetails()Landroid/telecom/Call$Details;

    move-result-object v9

    invoke-virtual {v9}, Landroid/telecom/Call$Details;->getConnectTimeMillis()J

    move-result-wide v9

    invoke-direct {v2, v7, v9, v10}, Lapp/flux/phone/Motion$ClockRing;-><init>(Lapp/flux/phone/Base;J)V

    .line 846
    new-instance v9, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v10, -0x1

    invoke-direct {v9, v10, v10}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    .line 844
    invoke-virtual {v1, v2, v9}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    goto :goto_22

    .line 843
    :cond_45
    const/4 v10, -0x1

    goto :goto_22

    .line 842
    :cond_46
    const/4 v10, -0x1

    goto :goto_22

    .line 841
    :cond_47
    const/4 v5, 0x2

    const/4 v6, 0x1

    const/4 v10, -0x1

    goto :goto_22

    .line 840
    :cond_48
    const/4 v5, 0x2

    const/4 v6, 0x1

    const/4 v10, -0x1

    goto :goto_22

    .line 839
    :cond_49
    const/4 v5, 0x2

    const/4 v6, 0x1

    const/4 v10, -0x1

    .line 847
    :goto_22
    if-eqz v16, :cond_4a

    if-nez v36, :cond_4a

    .line 848
    new-instance v2, Lapp/flux/phone/Motion$Signal;

    invoke-direct {v2, v7, v0}, Lapp/flux/phone/Motion$Signal;-><init>(Lapp/flux/phone/Base;Lapp/flux/phone/Monogram;)V

    new-instance v9, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v9, v10, v10}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v2, v9}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 849
    :cond_4a
    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;

    int-to-float v4, v4

    invoke-virtual {v7, v4}, Lapp/flux/phone/Live;->d(F)I

    move-result v9

    invoke-virtual {v7, v4}, Lapp/flux/phone/Live;->d(F)I

    move-result v4

    invoke-direct {v2, v9, v4, v3}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    invoke-virtual {v1, v0, v2}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 851
    if-eqz v16, :cond_4b

    .line 852
    move-object/from16 v2, v26

    move/from16 v1, v47

    invoke-virtual {v7, v2, v8, v1}, Lapp/flux/phone/Live;->incoming(Landroid/widget/LinearLayout;Landroid/telecom/Call;I)V

    .line 853
    return-void

    .line 855
    :cond_4b
    iget-object v0, v7, Lapp/flux/phone/Live;->root:Landroid/widget/LinearLayout;

    invoke-virtual/range {p0 .. p0}, Lapp/flux/phone/Live;->col()Landroid/widget/LinearLayout;

    move-result-object v1

    const/4 v2, -0x2

    invoke-virtual {v7, v0, v1, v10, v2}, Lapp/flux/phone/Live;->put(Landroid/widget/LinearLayout;Landroid/view/View;II)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    .line 856
    iget-boolean v1, v7, Lapp/flux/phone/Live;->floatingPanel:Z

    if-eqz v1, :cond_4c

    .line 857
    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v1

    check-cast v1, Landroid/widget/LinearLayout$LayoutParams;

    .line 858
    const/high16 v3, 0x41200000    # 10.0f

    invoke-virtual {v7, v3}, Lapp/flux/phone/Live;->d(F)I

    move-result v4

    invoke-virtual {v7, v3}, Lapp/flux/phone/Live;->d(F)I

    move-result v9

    invoke-virtual {v7, v3}, Lapp/flux/phone/Live;->d(F)I

    move-result v11

    const/4 v12, 0x0

    invoke-virtual {v1, v4, v12, v9, v11}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 859
    invoke-virtual {v7, v0}, Lapp/flux/phone/Live;->roundedPanel(Landroid/view/View;)V

    .line 860
    goto :goto_23

    :cond_4c
    const/high16 v3, 0x41200000    # 10.0f

    const/4 v12, 0x0

    invoke-virtual {v7, v0}, Lapp/flux/phone/Live;->sheetSurface(Landroid/view/View;)V

    .line 861
    :goto_23
    invoke-virtual/range {p0 .. p0}, Lapp/flux/phone/Live;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v1

    iget v1, v1, Landroid/content/res/Configuration;->screenHeightDp:I

    const/16 v4, 0x2bc

    if-lt v1, v4, :cond_4d

    const/16 v1, 0x14

    goto :goto_24

    :cond_4d
    move/from16 v1, v19

    :goto_24
    const/16 v4, 0xc

    invoke-virtual {v7, v0, v4, v1}, Lapp/flux/phone/Live;->pad(Landroid/view/View;II)V

    .line 862
    if-nez v17, :cond_4e

    if-eqz v18, :cond_51

    .line 863
    :cond_4e
    if-eqz v18, :cond_4f

    const/16 v11, 0x44

    goto :goto_25

    :cond_4f
    move/from16 v11, v22

    :goto_25
    int-to-float v1, v11

    invoke-virtual {v7, v1}, Lapp/flux/phone/Live;->d(F)I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setTranslationY(F)V

    .line 864
    const v1, 0x3eb851ec    # 0.36f

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setAlpha(F)V

    .line 865
    nop

    .line 866
    invoke-virtual {v0}, Landroid/widget/LinearLayout;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v1

    .line 867
    const/4 v4, 0x0

    invoke-virtual {v1, v4}, Landroid/view/ViewPropertyAnimator;->translationY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v1

    .line 868
    const/high16 v4, 0x3f800000    # 1.0f

    invoke-virtual {v1, v4}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v1

    .line 869
    if-eqz v18, :cond_50

    const/16 v4, 0x1c2

    goto :goto_26

    :cond_50
    const/16 v4, 0x140

    :goto_26
    invoke-virtual {v7, v4}, Lapp/flux/phone/Live;->ms(I)I

    move-result v4

    int-to-long v13, v4

    invoke-virtual {v1, v13, v14}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v1

    .line 870
    sget-object v4, Lapp/flux/phone/Live;->ease:Landroid/view/animation/Interpolator;

    invoke-virtual {v1, v4}, Landroid/view/ViewPropertyAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)Landroid/view/ViewPropertyAnimator;

    move-result-object v1

    .line 871
    invoke-virtual {v1}, Landroid/view/ViewPropertyAnimator;->start()V

    .line 873
    :cond_51
    iput-object v0, v7, Lapp/flux/phone/Live;->fixed:Landroid/widget/LinearLayout;

    .line 874
    nop

    .line 875
    new-instance v1, Lapp/flux/phone/Live$2;

    invoke-direct {v1, v7, v7}, Lapp/flux/phone/Live$2;-><init>(Lapp/flux/phone/Live;Landroid/content/Context;)V

    .line 874
    iput-object v1, v7, Lapp/flux/phone/Live;->drawer:Landroid/widget/ScrollView;

    .line 880
    iget-object v1, v7, Lapp/flux/phone/Live;->drawer:Landroid/widget/ScrollView;

    invoke-virtual {v1, v12}, Landroid/widget/ScrollView;->setVerticalScrollBarEnabled(Z)V

    .line 881
    iget-object v1, v7, Lapp/flux/phone/Live;->drawer:Landroid/widget/ScrollView;

    new-instance v4, Landroid/widget/FrameLayout$LayoutParams;

    const/16 v9, 0x50

    invoke-direct {v4, v10, v2, v9}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    move-object/from16 v9, v31

    invoke-virtual {v9, v1, v4}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 882
    iget-object v1, v7, Lapp/flux/phone/Live;->drawer:Landroid/widget/ScrollView;

    const/16 v2, 0x8

    invoke-virtual {v1, v2}, Landroid/widget/ScrollView;->setVisibility(I)V

    .line 883
    iget-boolean v1, v7, Lapp/flux/phone/Live;->floatingPanel:Z

    if-eqz v1, :cond_52

    .line 884
    iget-object v1, v7, Lapp/flux/phone/Live;->drawer:Landroid/widget/ScrollView;

    invoke-virtual {v7, v1}, Lapp/flux/phone/Live;->roundedPanel(Landroid/view/View;)V

    .line 885
    iget-object v1, v7, Lapp/flux/phone/Live;->drawer:Landroid/widget/ScrollView;

    invoke-virtual {v1, v5}, Landroid/widget/ScrollView;->setOverScrollMode(I)V

    .line 886
    iget-object v1, v7, Lapp/flux/phone/Live;->drawer:Landroid/widget/ScrollView;

    invoke-virtual {v1}, Landroid/widget/ScrollView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v1

    check-cast v1, Landroid/widget/FrameLayout$LayoutParams;

    .line 887
    invoke-virtual {v7, v3}, Lapp/flux/phone/Live;->d(F)I

    move-result v2

    invoke-virtual {v7, v3}, Lapp/flux/phone/Live;->d(F)I

    move-result v3

    const/high16 v4, 0x40c00000    # 6.0f

    invoke-virtual {v7, v4}, Lapp/flux/phone/Live;->d(F)I

    move-result v4

    invoke-virtual {v1, v2, v12, v3, v4}, Landroid/widget/FrameLayout$LayoutParams;->setMargins(IIII)V

    .line 888
    goto :goto_27

    :cond_52
    iget-object v1, v7, Lapp/flux/phone/Live;->drawer:Landroid/widget/ScrollView;

    invoke-virtual {v7, v1}, Lapp/flux/phone/Live;->sheetSurface(Landroid/view/View;)V

    .line 889
    :goto_27
    iget-object v1, v7, Lapp/flux/phone/Live;->drawer:Landroid/widget/ScrollView;

    const/high16 v2, 0x41800000    # 16.0f

    invoke-virtual {v7, v2}, Lapp/flux/phone/Live;->d(F)I

    move-result v2

    const/high16 v3, 0x41800000    # 16.0f

    invoke-virtual {v7, v3}, Lapp/flux/phone/Live;->d(F)I

    move-result v3

    const/high16 v4, 0x41800000    # 16.0f

    invoke-virtual {v7, v4}, Lapp/flux/phone/Live;->d(F)I

    move-result v4

    invoke-virtual {v1, v2, v3, v4, v12}, Landroid/widget/ScrollView;->setPadding(IIII)V

    .line 890
    iget-object v1, v7, Lapp/flux/phone/Live;->drawer:Landroid/widget/ScrollView;

    invoke-virtual {v1, v6}, Landroid/widget/ScrollView;->setClipToOutline(Z)V

    .line 891
    invoke-virtual/range {p0 .. p0}, Lapp/flux/phone/Live;->col()Landroid/widget/LinearLayout;

    move-result-object v1

    iput-object v1, v7, Lapp/flux/phone/Live;->tray:Landroid/widget/LinearLayout;

    .line 892
    iget-object v1, v7, Lapp/flux/phone/Live;->drawer:Landroid/widget/ScrollView;

    iget-object v2, v7, Lapp/flux/phone/Live;->tray:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v2}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    .line 893
    invoke-virtual/range {p0 .. p0}, Lapp/flux/phone/Live;->col()Landroid/widget/LinearLayout;

    move-result-object v1

    iput-object v1, v7, Lapp/flux/phone/Live;->cachedPad:Landroid/widget/LinearLayout;

    .line 894
    iget-object v1, v7, Lapp/flux/phone/Live;->cachedPad:Landroid/widget/LinearLayout;

    invoke-virtual {v7, v8, v1}, Lapp/flux/phone/Live;->makePad(Landroid/telecom/Call;Landroid/widget/LinearLayout;)V

    .line 895
    iput v12, v7, Lapp/flux/phone/Live;->openHeight:I

    .line 896
    move-object/from16 v1, v45

    iput-object v1, v7, Lapp/flux/phone/Live;->panel:Ljava/lang/String;

    .line 898
    nop

    .line 899
    nop

    .line 900
    invoke-virtual/range {p0 .. p0}, Lapp/flux/phone/Live;->row()Landroid/widget/LinearLayout;

    move-result-object v1

    .line 901
    nop

    .line 902
    iget-object v2, v7, Lapp/flux/phone/Live;->prefs:Landroid/content/SharedPreferences;

    const-string v3, "tileStyle"

    invoke-interface {v2, v3, v12}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v2

    if-ne v2, v5, :cond_53

    const/16 v2, 0x3a

    goto :goto_28

    :cond_53
    iget-object v2, v7, Lapp/flux/phone/Live;->prefs:Landroid/content/SharedPreferences;

    const-string v3, "tileSize"

    const/16 v4, 0x4e

    invoke-interface {v2, v3, v4}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v2

    :goto_28
    add-int/lit8 v2, v2, 0x1c

    .line 898
    invoke-virtual {v7, v0, v1, v10, v2}, Lapp/flux/phone/Live;->put(Landroid/widget/LinearLayout;Landroid/view/View;II)Landroid/view/View;

    move-result-object v1

    move-object v11, v1

    check-cast v11, Landroid/widget/LinearLayout;

    .line 897
    nop

    .line 904
    iget-object v1, v7, Lapp/flux/phone/Live;->prefs:Landroid/content/SharedPreferences;

    const-string v2, "controls"

    const-string v3, "0123"

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lapp/flux/phone/Controls;->valid(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v7, Lapp/flux/phone/Live;->order:Ljava/lang/String;

    .line 905
    iget-object v1, v7, Lapp/flux/phone/Live;->tiles:[Lapp/flux/phone/Live$Tile;

    const/4 v2, 0x0

    invoke-static {v1, v2}, Ljava/util/Arrays;->fill([Ljava/lang/Object;Ljava/lang/Object;)V

    .line 906
    iget-object v1, v7, Lapp/flux/phone/Live;->order:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->toCharArray()[C

    move-result-object v13

    array-length v14, v13

    move v15, v12

    :goto_29
    if-lt v15, v14, :cond_57

    .line 910
    invoke-virtual/range {p0 .. p0}, Lapp/flux/phone/Live;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v1

    iget v1, v1, Landroid/content/res/Configuration;->screenHeightDp:I

    const/16 v2, 0x2bc

    if-lt v1, v2, :cond_54

    const/16 v5, 0x14

    goto :goto_2a

    :cond_54
    move/from16 v5, v19

    :goto_2a
    invoke-virtual {v7, v0, v5}, Lapp/flux/phone/Live;->gap(Landroid/widget/LinearLayout;I)V

    .line 911
    invoke-virtual/range {p0 .. p0}, Lapp/flux/phone/Live;->row()Landroid/widget/LinearLayout;

    move-result-object v1

    const/16 v2, 0x42

    invoke-virtual {v7, v0, v1, v10, v2}, Lapp/flux/phone/Live;->put(Landroid/widget/LinearLayout;Landroid/view/View;II)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    .line 912
    iget-object v1, v7, Lapp/flux/phone/Live;->tiles:[Lapp/flux/phone/Live$Tile;

    aget-object v1, v1, v27

    if-nez v1, :cond_55

    .line 913
    new-instance v1, Landroid/widget/Space;

    invoke-direct {v1, v7}, Landroid/widget/Space;-><init>(Landroid/content/Context;)V

    const/16 v6, 0x30

    invoke-virtual {v7, v0, v1, v6, v6}, Lapp/flux/phone/Live;->put(Landroid/widget/LinearLayout;Landroid/view/View;II)Landroid/view/View;

    goto :goto_2b

    .line 912
    :cond_55
    const/16 v6, 0x30

    .line 915
    :goto_2b
    invoke-virtual/range {p0 .. p0}, Lapp/flux/phone/Live;->col()Landroid/widget/LinearLayout;

    move-result-object v1

    const/16 v2, 0x42

    invoke-virtual {v7, v0, v1, v12, v2}, Lapp/flux/phone/Live;->put(Landroid/widget/LinearLayout;Landroid/view/View;II)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/LinearLayout;

    .line 916
    iget v2, v7, Lapp/flux/phone/Live;->BG:I

    invoke-virtual {v8}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v3, Lapp/flux/phone/Live$$ExternalSyntheticLambda22;

    invoke-direct {v3, v8}, Lapp/flux/phone/Live$$ExternalSyntheticLambda22;-><init>(Landroid/telecom/Call;)V

    const v4, 0xe0b1

    const-string v5, "End call"

    invoke-virtual {v7, v4, v5, v2, v3}, Lapp/flux/phone/Live;->btn(ILjava/lang/String;ILjava/lang/Runnable;)Landroid/widget/TextView;

    move-result-object v2

    .line 917
    const/high16 v3, 0x42000000    # 32.0f

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTextSize(F)V

    .line 918
    iget v3, v7, Lapp/flux/phone/Live;->RED:I

    invoke-virtual {v7, v1, v2, v3, v12}, Lapp/flux/phone/Live;->callButton(Landroid/widget/LinearLayout;Landroid/view/View;IZ)V

    .line 919
    iget-object v1, v7, Lapp/flux/phone/Live;->tiles:[Lapp/flux/phone/Live$Tile;

    aget-object v1, v1, v27

    if-nez v1, :cond_56

    iget v1, v7, Lapp/flux/phone/Live;->FG:I

    new-instance v2, Lapp/flux/phone/Live$$ExternalSyntheticLambda23;

    invoke-direct {v2, v7, v8}, Lapp/flux/phone/Live$$ExternalSyntheticLambda23;-><init>(Lapp/flux/phone/Live;Landroid/telecom/Call;)V

    const v3, 0xe5d4

    const-string v4, "More"

    invoke-virtual {v7, v3, v4, v1, v2}, Lapp/flux/phone/Live;->btn(ILjava/lang/String;ILjava/lang/Runnable;)Landroid/widget/TextView;

    move-result-object v1

    invoke-virtual {v7, v0, v1, v6, v6}, Lapp/flux/phone/Live;->put(Landroid/widget/LinearLayout;Landroid/view/View;II)Landroid/view/View;

    .line 920
    :cond_56
    move-object/from16 v5, v44

    invoke-virtual {v7, v8, v5, v12}, Lapp/flux/phone/Live;->syncControls(Landroid/telecom/Call;Landroid/telecom/CallAudioState;Z)V

    .line 921
    nop

    .line 922
    new-instance v0, Lapp/flux/phone/Live$$ExternalSyntheticLambda14;

    invoke-direct {v0, v7}, Lapp/flux/phone/Live$$ExternalSyntheticLambda14;-><init>(Lapp/flux/phone/Live;)V

    .line 921
    invoke-virtual {v9, v0}, Landroid/widget/FrameLayout;->addOnLayoutChangeListener(Landroid/view/View$OnLayoutChangeListener;)V

    .line 926
    return-void

    .line 906
    :cond_57
    move-object/from16 v5, v44

    const/16 v6, 0x30

    aget-char v1, v13, v15

    .line 907
    add-int/lit8 v4, v1, -0x30

    .line 908
    iget-object v3, v7, Lapp/flux/phone/Live;->tiles:[Lapp/flux/phone/Live$Tile;

    new-instance v16, Lapp/flux/phone/Live$Tile;

    move/from16 v2, v42

    invoke-virtual {v7, v4, v8, v2}, Lapp/flux/phone/Live;->title(ILandroid/telecom/Call;I)Ljava/lang/String;

    move-result-object v17

    sget-object v1, Lapp/flux/phone/Controls;->icons:[I

    aget v18, v1, v4

    new-instance v1, Lapp/flux/phone/Live$$ExternalSyntheticLambda21;

    invoke-direct {v1, v7, v4, v8}, Lapp/flux/phone/Live$$ExternalSyntheticLambda21;-><init>(Lapp/flux/phone/Live;ILandroid/telecom/Call;)V

    move-object/from16 v20, v1

    move-object/from16 v1, v16

    move/from16 v21, v2

    move-object/from16 v2, p0

    move-object/from16 v22, v3

    move-object v3, v11

    move/from16 v23, v4

    move-object/from16 v4, v17

    move-object/from16 v17, v5

    move/from16 v5, v18

    move/from16 v18, v6

    move-object/from16 v6, v20

    invoke-direct/range {v1 .. v6}, Lapp/flux/phone/Live$Tile;-><init>(Lapp/flux/phone/Live;Landroid/widget/LinearLayout;Ljava/lang/String;ILjava/lang/Runnable;)V

    aput-object v16, v22, v23

    .line 906
    add-int/lit8 v15, v15, 0x1

    move-object/from16 v44, v17

    move/from16 v42, v21

    goto/16 :goto_29

    .line 496
    :cond_58
    move-object v7, v15

    .line 497
    :goto_2c
    invoke-virtual/range {p0 .. p0}, Lapp/flux/phone/Live;->endResult()V

    .line 498
    return-void
.end method

.method roundedPanel(Landroid/view/View;)V
    .locals 3

    .line 1599
    const/high16 v0, 0x42100000    # 36.0f

    invoke-virtual {p0, v0}, Lapp/flux/phone/Live;->corner(F)F

    move-result v0

    const/high16 v1, 0x42200000    # 40.0f

    invoke-static {v1, v0}, Ljava/lang/Math;->min(FF)F

    move-result v0

    const/high16 v1, 0x41e00000    # 28.0f

    invoke-static {v1, v0}, Ljava/lang/Math;->max(FF)F

    move-result v0

    invoke-virtual {p0, v0}, Lapp/flux/phone/Live;->d(F)I

    move-result v0

    int-to-float v0, v0

    .line 1601
    new-instance v1, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v1}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 1600
    nop

    .line 1602
    iget v2, p0, Lapp/flux/phone/Live;->BAR:I

    invoke-virtual {v1, v2}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 1603
    invoke-virtual {v1, v0}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 1604
    invoke-virtual {p1, v1}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1605
    nop

    .line 1606
    new-instance v1, Lapp/flux/phone/Live$4;

    invoke-direct {v1, p0, v0}, Lapp/flux/phone/Live$4;-><init>(Lapp/flux/phone/Live;F)V

    .line 1605
    invoke-virtual {p1, v1}, Landroid/view/View;->setOutlineProvider(Landroid/view/ViewOutlineProvider;)V

    .line 1611
    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Landroid/view/View;->setClipToOutline(Z)V

    .line 1612
    return-void
.end method

.method routesChanged()V
    .locals 5

    .line 1582
    iget-object v0, p0, Lapp/flux/phone/Live;->current:Landroid/telecom/Call;

    if-eqz v0, :cond_3

    .line 1583
    iget-object v0, p0, Lapp/flux/phone/Live;->current:Landroid/telecom/Call;

    invoke-static {}, Lapp/flux/phone/Line;->main()Landroid/telecom/Call;

    move-result-object v1

    if-ne v0, v1, :cond_3

    .line 1584
    sget-object v0, Lapp/flux/phone/Line;->service:Lapp/flux/phone/Line;

    if-eqz v0, :cond_3

    .line 1585
    iget-object v0, p0, Lapp/flux/phone/Live;->drawer:Landroid/widget/ScrollView;

    if-eqz v0, :cond_3

    .line 1586
    iget v0, p0, Lapp/flux/phone/Live;->prev:I

    const/4 v1, 0x2

    if-eq v0, v1, :cond_3

    .line 1587
    iget-boolean v0, p0, Lapp/flux/phone/Live;->ended:Z

    if-eqz v0, :cond_0

    goto :goto_1

    .line 1588
    :cond_0
    invoke-virtual {p0}, Lapp/flux/phone/Live;->audioState()Landroid/telecom/CallAudioState;

    move-result-object v0

    .line 1589
    iget v1, p0, Lapp/flux/phone/Live;->routeRevision:I

    const/4 v2, 0x1

    add-int/2addr v1, v2

    iput v1, p0, Lapp/flux/phone/Live;->routeRevision:I

    .line 1590
    invoke-virtual {p0, v0}, Lapp/flux/phone/Live;->audioRoute(Landroid/telecom/CallAudioState;)I

    move-result v1

    iget v3, p0, Lapp/flux/phone/Live;->pending:I

    and-int/2addr v1, v3

    const/4 v3, 0x0

    if-eqz v1, :cond_1

    .line 1591
    iput v3, p0, Lapp/flux/phone/Live;->pending:I

    .line 1592
    iget-object v1, p0, Lapp/flux/phone/Live;->tones:Landroid/os/Handler;

    iget-object v4, p0, Lapp/flux/phone/Live;->expire:Ljava/lang/Runnable;

    invoke-virtual {v1, v4}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 1594
    :cond_1
    iget-object v1, p0, Lapp/flux/phone/Live;->current:Landroid/telecom/Call;

    invoke-virtual {p0, v1, v0, v2}, Lapp/flux/phone/Live;->syncControls(Landroid/telecom/Call;Landroid/telecom/CallAudioState;Z)V

    .line 1595
    iget v1, p0, Lapp/flux/phone/Live;->pending:I

    const/16 v4, 0x8

    if-eq v1, v4, :cond_2

    invoke-virtual {p0, v0}, Lapp/flux/phone/Live;->audioRoute(Landroid/telecom/CallAudioState;)I

    move-result v0

    if-ne v0, v2, :cond_2

    iget v0, p0, Lapp/flux/phone/Live;->prev:I

    const/4 v1, 0x3

    if-eq v0, v1, :cond_2

    goto :goto_0

    :cond_2
    move v2, v3

    :goto_0
    invoke-virtual {p0, v2}, Lapp/flux/phone/Live;->near(Z)V

    .line 1596
    return-void

    .line 1587
    :cond_3
    :goto_1
    return-void
.end method

.method stopResult()V
    .locals 2

    .line 291
    const/4 v0, 0x0

    iput-boolean v0, p0, Lapp/flux/phone/Live;->ended:Z

    .line 292
    iget-object v0, p0, Lapp/flux/phone/Live;->tones:Landroid/os/Handler;

    iget-object v1, p0, Lapp/flux/phone/Live;->closeResult:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 293
    iget-object v0, p0, Lapp/flux/phone/Live;->beep:Landroid/media/ToneGenerator;

    if-eqz v0, :cond_0

    .line 294
    iget-object v0, p0, Lapp/flux/phone/Live;->beep:Landroid/media/ToneGenerator;

    invoke-virtual {v0}, Landroid/media/ToneGenerator;->release()V

    .line 295
    const/4 v0, 0x0

    iput-object v0, p0, Lapp/flux/phone/Live;->beep:Landroid/media/ToneGenerator;

    .line 297
    :cond_0
    return-void
.end method

.method syncControls(Landroid/telecom/Call;Landroid/telecom/CallAudioState;Z)V
    .locals 11

    .line 1124
    invoke-virtual {p0, p2}, Lapp/flux/phone/Live;->audioRoute(Landroid/telecom/CallAudioState;)I

    move-result v0

    .line 1126
    const/4 v1, 0x0

    move v2, v1

    :goto_0
    iget-object v3, p0, Lapp/flux/phone/Live;->tiles:[Lapp/flux/phone/Live$Tile;

    array-length v3, v3

    const/high16 v4, 0x3f800000    # 1.0f

    const/4 v5, 0x1

    if-lt v2, v3, :cond_18

    .line 1176
    iget-boolean v2, p0, Lapp/flux/phone/Live;->audioOpen:Z

    const-string v3, ":"

    if-eqz v2, :cond_1

    .line 1177
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v6, "audio:"

    invoke-direct {v2, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 1178
    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    .line 1179
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    .line 1180
    iget v6, p0, Lapp/flux/phone/Live;->routeRevision:I

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    .line 1181
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    .line 1182
    if-nez p2, :cond_0

    move v6, v1

    goto :goto_1

    :cond_0
    invoke-virtual {p2}, Landroid/telecom/CallAudioState;->getSupportedRouteMask()I

    move-result v6

    :goto_1
    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    .line 1177
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 1182
    goto :goto_3

    .line 1183
    :cond_1
    iget-boolean v2, p0, Lapp/flux/phone/Live;->pad:Z

    if-eqz v2, :cond_2

    .line 1184
    const-string v2, "pad"

    goto :goto_3

    .line 1185
    :cond_2
    iget-boolean v2, p0, Lapp/flux/phone/Live;->more:Z

    if-eqz v2, :cond_4

    .line 1186
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v6, "more:"

    invoke-direct {v2, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    if-nez p2, :cond_3

    move v6, v1

    goto :goto_2

    :cond_3
    invoke-virtual {p2}, Landroid/telecom/CallAudioState;->getSupportedRouteMask()I

    move-result v6

    :goto_2
    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    goto :goto_3

    .line 1187
    :cond_4
    const-string v2, ""

    .line 1175
    :goto_3
    nop

    .line 1188
    iget-object v6, p0, Lapp/flux/phone/Live;->panel:Ljava/lang/String;

    invoke-virtual {v2, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_5

    return-void

    .line 1190
    :cond_5
    iget-object v6, p0, Lapp/flux/phone/Live;->panel:Ljava/lang/String;

    invoke-virtual {v6}, Ljava/lang/String;->isEmpty()Z

    move-result v6

    if-nez v6, :cond_6

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v6

    if-nez v6, :cond_6

    iget-object v6, p0, Lapp/flux/phone/Live;->panel:Ljava/lang/String;

    invoke-virtual {v6, v3}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v6

    aget-object v6, v6, v1

    invoke-virtual {v2, v3}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v3

    aget-object v3, v3, v1

    invoke-virtual {v6, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_6

    .line 1189
    move v3, v5

    goto :goto_4

    :cond_6
    move v3, v1

    .line 1191
    :goto_4
    iput-object v2, p0, Lapp/flux/phone/Live;->panel:Ljava/lang/String;

    .line 1192
    iget-object v6, p0, Lapp/flux/phone/Live;->expand:Landroid/animation/ValueAnimator;

    if-eqz v6, :cond_7

    iget-object v6, p0, Lapp/flux/phone/Live;->expand:Landroid/animation/ValueAnimator;

    invoke-virtual {v6}, Landroid/animation/ValueAnimator;->cancel()V

    .line 1193
    :cond_7
    iget v6, p0, Lapp/flux/phone/Live;->openHeight:I

    .line 1194
    nop

    .line 1195
    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_13

    .line 1196
    iget-boolean v2, p0, Lapp/flux/phone/Live;->pad:Z

    if-eqz v2, :cond_8

    iget-object v2, p0, Lapp/flux/phone/Live;->cachedPad:Landroid/widget/LinearLayout;

    invoke-virtual {v2}, Landroid/widget/LinearLayout;->getParent()Landroid/view/ViewParent;

    move-result-object v2

    iget-object v7, p0, Lapp/flux/phone/Live;->tray:Landroid/widget/LinearLayout;

    if-eq v2, v7, :cond_b

    .line 1197
    :cond_8
    iget-object v2, p0, Lapp/flux/phone/Live;->tray:Landroid/widget/LinearLayout;

    invoke-virtual {v2}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 1198
    iget-boolean v2, p0, Lapp/flux/phone/Live;->audioOpen:Z

    if-eqz v2, :cond_9

    invoke-virtual {p0, p1}, Lapp/flux/phone/Live;->fillAudioTray(Landroid/telecom/Call;)V

    goto :goto_5

    .line 1199
    :cond_9
    iget-boolean v2, p0, Lapp/flux/phone/Live;->pad:Z

    if-eqz v2, :cond_a

    iget-object p1, p0, Lapp/flux/phone/Live;->tray:Landroid/widget/LinearLayout;

    iget-object p2, p0, Lapp/flux/phone/Live;->cachedPad:Landroid/widget/LinearLayout;

    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v2, -0x1

    const/4 v7, -0x2

    invoke-direct {v0, v2, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p1, p2, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    goto :goto_5

    .line 1200
    :cond_a
    invoke-virtual {p0, p1, p2, v0}, Lapp/flux/phone/Live;->fillTray(Landroid/telecom/Call;Landroid/telecom/CallAudioState;I)V

    .line 1202
    :cond_b
    :goto_5
    if-eqz v3, :cond_c

    iget-object p1, p0, Lapp/flux/phone/Live;->tray:Landroid/widget/LinearLayout;

    const/16 p2, 0x9

    invoke-virtual {p0, p1, p2, v1}, Lapp/flux/phone/Live;->enter(Landroid/view/View;II)V

    .line 1205
    :cond_c
    nop

    .line 1206
    iget-object p1, p0, Lapp/flux/phone/Live;->root:Landroid/widget/LinearLayout;

    invoke-virtual {p1}, Landroid/widget/LinearLayout;->getWidth()I

    move-result p1

    if-lez p1, :cond_d

    .line 1207
    iget-object p1, p0, Lapp/flux/phone/Live;->root:Landroid/widget/LinearLayout;

    invoke-virtual {p1}, Landroid/widget/LinearLayout;->getWidth()I

    move-result p1

    goto :goto_6

    .line 1208
    :cond_d
    invoke-virtual {p0}, Lapp/flux/phone/Live;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p1

    iget p1, p1, Landroid/util/DisplayMetrics;->widthPixels:I

    .line 1209
    :goto_6
    iget-boolean p2, p0, Lapp/flux/phone/Live;->floatingPanel:Z

    if-eqz p2, :cond_e

    const/16 p2, 0x34

    goto :goto_7

    :cond_e
    const/16 p2, 0x20

    :goto_7
    int-to-float p2, p2

    invoke-virtual {p0, p2}, Lapp/flux/phone/Live;->d(F)I

    move-result p2

    .line 1206
    sub-int/2addr p1, p2

    .line 1204
    invoke-static {v5, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    .line 1203
    nop

    .line 1210
    iget-object p2, p0, Lapp/flux/phone/Live;->tray:Landroid/widget/LinearLayout;

    .line 1211
    const/high16 v0, 0x40000000    # 2.0f

    invoke-static {p1, v0}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result p1

    .line 1212
    invoke-static {v1, v1}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v0

    .line 1210
    invoke-virtual {p2, p1, v0}, Landroid/widget/LinearLayout;->measure(II)V

    .line 1213
    iget-object p1, p0, Lapp/flux/phone/Live;->drawer:Landroid/widget/ScrollView;

    invoke-virtual {p1}, Landroid/widget/ScrollView;->getParent()Landroid/view/ViewParent;

    move-result-object p1

    check-cast p1, Landroid/view/View;

    invoke-virtual {p1}, Landroid/view/View;->getHeight()I

    move-result p1

    .line 1214
    if-gtz p1, :cond_f

    .line 1215
    const/high16 p1, 0x43160000    # 150.0f

    invoke-virtual {p0, p1}, Lapp/flux/phone/Live;->d(F)I

    move-result p1

    invoke-virtual {p0}, Lapp/flux/phone/Live;->getResources()Landroid/content/res/Resources;

    move-result-object p2

    invoke-virtual {p2}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object p2

    iget p2, p2, Landroid/content/res/Configuration;->screenHeightDp:I

    add-int/lit16 p2, p2, -0xfc

    int-to-float p2, p2

    invoke-virtual {p0, p2}, Lapp/flux/phone/Live;->d(F)I

    move-result p2

    invoke-static {p1, p2}, Ljava/lang/Math;->max(II)I

    move-result p1

    .line 1216
    :cond_f
    iget-object p2, p0, Lapp/flux/phone/Live;->tray:Landroid/widget/LinearLayout;

    invoke-virtual {p2}, Landroid/widget/LinearLayout;->getMeasuredHeight()I

    move-result p2

    const/high16 v0, 0x41900000    # 18.0f

    invoke-virtual {p0, v0}, Lapp/flux/phone/Live;->d(F)I

    move-result v0

    add-int/2addr p2, v0

    const/high16 v0, 0x42900000    # 72.0f

    invoke-virtual {p0, v0}, Lapp/flux/phone/Live;->d(F)I

    move-result v0

    iget-boolean v2, p0, Lapp/flux/phone/Live;->pad:Z

    if-eqz v2, :cond_10

    const/16 v2, 0x4e

    goto :goto_8

    :cond_10
    const/16 v2, 0x6a

    :goto_8
    int-to-float v2, v2

    invoke-virtual {p0, v2}, Lapp/flux/phone/Live;->d(F)I

    move-result v2

    sub-int/2addr p1, v2

    invoke-static {v0, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    invoke-static {p2, p1}, Ljava/lang/Math;->min(II)I

    move-result p1

    .line 1217
    iget-object p2, p0, Lapp/flux/phone/Live;->drawer:Landroid/widget/ScrollView;

    invoke-virtual {p2}, Landroid/widget/ScrollView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p2

    if-eqz p3, :cond_11

    invoke-static {v6, p1}, Ljava/lang/Math;->max(II)I

    move-result v0

    goto :goto_9

    :cond_11
    move v0, p1

    :goto_9
    iput v0, p2, Landroid/view/ViewGroup$LayoutParams;->height:I

    .line 1218
    iget-object p2, p0, Lapp/flux/phone/Live;->drawer:Landroid/widget/ScrollView;

    invoke-virtual {p2}, Landroid/widget/ScrollView;->requestLayout()V

    .line 1219
    iget-object p2, p0, Lapp/flux/phone/Live;->drawer:Landroid/widget/ScrollView;

    invoke-virtual {p2, v1, v1}, Landroid/widget/ScrollView;->scrollTo(II)V

    .line 1220
    iget-object p2, p0, Lapp/flux/phone/Live;->drawer:Landroid/widget/ScrollView;

    invoke-virtual {p2, v1}, Landroid/widget/ScrollView;->setVisibility(I)V

    .line 1221
    iget-boolean p2, p0, Lapp/flux/phone/Live;->floatingPanel:Z

    if-nez p2, :cond_12

    iget-object p2, p0, Lapp/flux/phone/Live;->fixed:Landroid/widget/LinearLayout;

    iget v0, p0, Lapp/flux/phone/Live;->BAR:I

    invoke-virtual {p0, p2, v0, v1}, Lapp/flux/phone/Live;->bg(Landroid/view/View;II)V

    .line 1223
    :cond_12
    move v1, p1

    :cond_13
    iget-object p1, p0, Lapp/flux/phone/Live;->drawer:Landroid/widget/ScrollView;

    invoke-virtual {p1}, Landroid/widget/ScrollView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p1

    iget p1, p1, Landroid/view/ViewGroup$LayoutParams;->height:I

    .line 1224
    if-eqz p3, :cond_16

    if-ne v6, v1, :cond_14

    goto :goto_b

    .line 1229
    :cond_14
    nop

    .line 1230
    filled-new-array {v6, v1}, [I

    move-result-object p2

    invoke-static {p2}, Landroid/animation/ValueAnimator;->ofInt([I)Landroid/animation/ValueAnimator;

    move-result-object p2

    iput-object p2, p0, Lapp/flux/phone/Live;->expand:Landroid/animation/ValueAnimator;

    .line 1231
    iget-object p2, p0, Lapp/flux/phone/Live;->expand:Landroid/animation/ValueAnimator;

    if-nez v1, :cond_15

    const/16 p3, 0xfa

    goto :goto_a

    :cond_15
    const/16 p3, 0x15e

    :goto_a
    invoke-virtual {p0, p3}, Lapp/flux/phone/Live;->ms(I)I

    move-result p3

    int-to-long v2, p3

    invoke-virtual {p2, v2, v3}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    .line 1232
    iget-object p2, p0, Lapp/flux/phone/Live;->expand:Landroid/animation/ValueAnimator;

    new-instance p3, Landroid/view/animation/PathInterpolator;

    const v0, 0x3ca3d70a    # 0.02f

    const v2, 0x3e0f5c29    # 0.14f

    const v3, 0x3e6147ae    # 0.22f

    invoke-direct {p3, v3, v0, v2, v4}, Landroid/view/animation/PathInterpolator;-><init>(FFFF)V

    invoke-virtual {p2, p3}, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    .line 1233
    iget-object p2, p0, Lapp/flux/phone/Live;->expand:Landroid/animation/ValueAnimator;

    new-instance p3, Lapp/flux/phone/Live$$ExternalSyntheticLambda7;

    invoke-direct {p3, p0, p1}, Lapp/flux/phone/Live$$ExternalSyntheticLambda7;-><init>(Lapp/flux/phone/Live;I)V

    invoke-virtual {p2, p3}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    .line 1234
    iget-object p2, p0, Lapp/flux/phone/Live;->expand:Landroid/animation/ValueAnimator;

    .line 1235
    new-instance p3, Lapp/flux/phone/Live$3;

    invoke-direct {p3, p0, v1, p1}, Lapp/flux/phone/Live$3;-><init>(Lapp/flux/phone/Live;II)V

    .line 1234
    invoke-virtual {p2, p3}, Landroid/animation/ValueAnimator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    .line 1252
    iget-object p1, p0, Lapp/flux/phone/Live;->expand:Landroid/animation/ValueAnimator;

    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->start()V

    .line 1253
    return-void

    .line 1225
    :cond_16
    :goto_b
    invoke-virtual {p0, v1, p1}, Lapp/flux/phone/Live;->position(II)V

    .line 1226
    if-nez v1, :cond_17

    invoke-virtual {p0}, Lapp/flux/phone/Live;->closed()V

    .line 1227
    :cond_17
    return-void

    .line 1127
    :cond_18
    iget-object v3, p0, Lapp/flux/phone/Live;->tiles:[Lapp/flux/phone/Live$Tile;

    aget-object v3, v3, v2

    .line 1128
    if-nez v3, :cond_19

    goto/16 :goto_13

    .line 1129
    :cond_19
    invoke-virtual {p0, v2, p1, p2}, Lapp/flux/phone/Live;->available(ILandroid/telecom/Call;Landroid/telecom/CallAudioState;)Z

    move-result v6

    .line 1130
    iget-object v7, v3, Lapp/flux/phone/Live$Tile;->container:Landroid/widget/LinearLayout;

    invoke-virtual {v7, v6}, Landroid/widget/LinearLayout;->setEnabled(Z)V

    .line 1131
    iget-object v7, v3, Lapp/flux/phone/Live$Tile;->container:Landroid/widget/LinearLayout;

    if-eqz v6, :cond_1a

    move v6, v4

    goto :goto_c

    :cond_1a
    const v6, 0x3ed70a3d    # 0.42f

    :goto_c
    invoke-virtual {v7, v6}, Landroid/widget/LinearLayout;->setAlpha(F)V

    .line 1132
    const/4 v6, 0x2

    if-ne v2, v6, :cond_1b

    iget v7, p0, Lapp/flux/phone/Live;->pending:I

    if-eqz v7, :cond_1b

    const-string v7, "Switching\u2026"

    goto :goto_d

    :cond_1b
    invoke-virtual {p0, v2, p1, v0}, Lapp/flux/phone/Live;->title(ILandroid/telecom/Call;I)Ljava/lang/String;

    move-result-object v7

    .line 1133
    :goto_d
    iget-object v8, v3, Lapp/flux/phone/Live$Tile;->caption:Landroid/widget/TextView;

    invoke-virtual {v8}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/lang/String;->contentEquals(Ljava/lang/CharSequence;)Z

    move-result v8

    if-nez v8, :cond_1c

    .line 1134
    iget-object v8, v3, Lapp/flux/phone/Live$Tile;->caption:Landroid/widget/TextView;

    invoke-virtual {v8, v7}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1135
    iget-object v8, v3, Lapp/flux/phone/Live$Tile;->container:Landroid/widget/LinearLayout;

    invoke-virtual {v8, v7}, Landroid/widget/LinearLayout;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 1137
    :cond_1c
    if-ne v2, v6, :cond_1e

    .line 1138
    iget-object v8, v3, Lapp/flux/phone/Live$Tile;->container:Landroid/widget/LinearLayout;

    .line 1139
    invoke-virtual {p0, p2}, Lapp/flux/phone/Live;->hasChoices(Landroid/telecom/CallAudioState;)Z

    move-result v9

    if-eqz v9, :cond_1d

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-static {v7}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v7

    invoke-direct {v9, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v7, ", choose call audio"

    invoke-virtual {v9, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    .line 1138
    :cond_1d
    invoke-virtual {v8, v7}, Landroid/widget/LinearLayout;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 1140
    :cond_1e
    iget-boolean v7, v3, Lapp/flux/phone/Live$Tile;->selected:Z

    .line 1141
    nop

    .line 1142
    const/4 v8, 0x6

    const/4 v9, 0x3

    if-nez v2, :cond_20

    .line 1143
    if-eqz p2, :cond_1f

    invoke-virtual {p2}, Landroid/telecom/CallAudioState;->isMuted()Z

    move-result v10

    if-eqz v10, :cond_1f

    move v10, v5

    goto :goto_f

    :cond_1f
    move v10, v1

    goto :goto_f

    .line 1144
    :cond_20
    if-ne v2, v5, :cond_21

    .line 1145
    iget-boolean v10, p0, Lapp/flux/phone/Live;->pad:Z

    goto :goto_f

    .line 1146
    :cond_21
    if-ne v2, v6, :cond_23

    .line 1147
    const/16 v10, 0x8

    if-eq v0, v10, :cond_22

    if-eq v0, v6, :cond_22

    move v10, v1

    goto :goto_f

    :cond_22
    move v10, v5

    goto :goto_f

    .line 1148
    :cond_23
    if-ne v2, v9, :cond_24

    .line 1149
    iget-boolean v10, p0, Lapp/flux/phone/Live;->more:Z

    goto :goto_f

    .line 1150
    :cond_24
    const/4 v10, 0x4

    if-ne v2, v10, :cond_25

    invoke-static {p1}, Lapp/flux/phone/Line;->state(Landroid/telecom/Call;)I

    move-result v10

    if-ne v10, v9, :cond_26

    :goto_e
    move v10, v5

    goto :goto_f

    :cond_25
    if-ne v2, v8, :cond_26

    if-ne v0, v6, :cond_26

    goto :goto_e

    :cond_26
    move v10, v1

    .line 1151
    :goto_f
    nop

    .line 1141
    invoke-virtual {v3, v10, p3}, Lapp/flux/phone/Live$Tile;->set(ZZ)V

    .line 1152
    if-eq v2, v6, :cond_27

    if-ne v2, v8, :cond_2a

    .line 1153
    :cond_27
    iget-object v8, v3, Lapp/flux/phone/Live$Tile;->container:Landroid/widget/LinearLayout;

    .line 1154
    iget-boolean v10, p0, Lapp/flux/phone/Live;->audioOpen:Z

    if-eqz v10, :cond_28

    const-string v10, "Audio choices open"

    goto :goto_10

    :cond_28
    iget-boolean v10, v3, Lapp/flux/phone/Live$Tile;->selected:Z

    if-eqz v10, :cond_29

    const-string v10, "On"

    goto :goto_10

    :cond_29
    const-string v10, "Off"

    .line 1153
    :goto_10
    invoke-virtual {v8, v10}, Landroid/widget/LinearLayout;->setStateDescription(Ljava/lang/CharSequence;)V

    .line 1155
    :cond_2a
    if-ge v2, v9, :cond_32

    .line 1156
    if-ne v2, v6, :cond_2c

    iget-object v6, v3, Lapp/flux/phone/Live$Tile;->glyph:Landroid/widget/TextView;

    check-cast v6, Lapp/flux/phone/AnimatedIcon;

    invoke-virtual {p0, p2}, Lapp/flux/phone/Live;->hasChoices(Landroid/telecom/CallAudioState;)Z

    move-result v8

    if-eqz v8, :cond_2b

    invoke-static {v0}, Lapp/flux/phone/Routes;->glyph(I)I

    move-result v8

    goto :goto_11

    :cond_2b
    move v8, v1

    :goto_11
    invoke-virtual {v6, v8}, Lapp/flux/phone/AnimatedIcon;->output(I)V

    .line 1158
    :cond_2c
    if-nez v2, :cond_2e

    .line 1159
    iget-boolean v5, v3, Lapp/flux/phone/Live$Tile;->selected:Z

    if-eqz v5, :cond_2d

    const v5, 0xe02b

    goto :goto_12

    :cond_2d
    const v5, 0xe02a

    goto :goto_12

    .line 1160
    :cond_2e
    if-ne v2, v5, :cond_30

    iget-boolean v5, v3, Lapp/flux/phone/Live$Tile;->selected:Z

    if-eqz v5, :cond_2f

    const v5, 0xe5cd

    goto :goto_12

    :cond_2f
    const v5, 0xe0bc

    goto :goto_12

    :cond_30
    iget-boolean v5, v3, Lapp/flux/phone/Live$Tile;->selected:Z

    if-eqz v5, :cond_31

    const v5, 0xe050

    goto :goto_12

    :cond_31
    const v5, 0xe04d

    .line 1157
    :goto_12
    nop

    .line 1161
    iget-object v6, v3, Lapp/flux/phone/Live$Tile;->glyph:Landroid/widget/TextView;

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    int-to-char v5, v5

    invoke-virtual {v8, v5}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v6, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1162
    if-eqz p3, :cond_32

    iget-boolean v5, v3, Lapp/flux/phone/Live$Tile;->selected:Z

    if-eq v7, v5, :cond_32

    .line 1163
    iget-object v5, v3, Lapp/flux/phone/Live$Tile;->glyph:Landroid/widget/TextView;

    const v6, 0x3f6147ae    # 0.88f

    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setScaleX(F)V

    .line 1164
    iget-object v5, v3, Lapp/flux/phone/Live$Tile;->glyph:Landroid/widget/TextView;

    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setScaleY(F)V

    .line 1165
    iget-object v3, v3, Lapp/flux/phone/Live$Tile;->glyph:Landroid/widget/TextView;

    .line 1166
    invoke-virtual {v3}, Landroid/widget/TextView;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v3

    .line 1167
    invoke-virtual {v3, v4}, Landroid/view/ViewPropertyAnimator;->scaleX(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v3

    .line 1168
    invoke-virtual {v3, v4}, Landroid/view/ViewPropertyAnimator;->scaleY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v3

    .line 1169
    sget-object v4, Lapp/flux/phone/Motion;->spring:Landroid/view/animation/Interpolator;

    invoke-virtual {v3, v4}, Landroid/view/ViewPropertyAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)Landroid/view/ViewPropertyAnimator;

    move-result-object v3

    .line 1170
    const/16 v4, 0xf5

    invoke-virtual {p0, v4}, Lapp/flux/phone/Live;->ms(I)I

    move-result v4

    int-to-long v4, v4

    invoke-virtual {v3, v4, v5}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v3

    .line 1171
    invoke-virtual {v3}, Landroid/view/ViewPropertyAnimator;->start()V

    .line 1126
    :cond_32
    :goto_13
    add-int/lit8 v2, v2, 0x1

    goto/16 :goto_0
.end method

.method title(ILandroid/telecom/Call;I)Ljava/lang/String;
    .locals 1

    .line 945
    const/4 v0, 0x4

    if-ne p1, v0, :cond_0

    invoke-static {p2}, Lapp/flux/phone/Line;->state(Landroid/telecom/Call;)I

    move-result p2

    const/4 v0, 0x3

    if-ne p2, v0, :cond_0

    const-string p1, "Resume"

    return-object p1

    .line 946
    :cond_0
    const/4 p2, 0x2

    if-ne p1, p2, :cond_1

    invoke-virtual {p0}, Lapp/flux/phone/Live;->audioState()Landroid/telecom/CallAudioState;

    move-result-object p1

    invoke-virtual {p0, p1}, Lapp/flux/phone/Live;->hasChoices(Landroid/telecom/CallAudioState;)Z

    move-result p1

    invoke-static {p3, p1}, Lapp/flux/phone/Routes;->label(IZ)Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 947
    :cond_1
    const/4 p2, 0x6

    if-ne p1, p2, :cond_2

    const-string p1, "Bluetooth"

    return-object p1

    .line 948
    :cond_2
    sget-object p2, Lapp/flux/phone/Controls;->names:[Ljava/lang/String;

    aget-object p1, p2, p1

    return-object p1
.end method

.method topSurface()I
    .locals 1

    .line 26
    const/4 v0, 0x0

    return v0
.end method
