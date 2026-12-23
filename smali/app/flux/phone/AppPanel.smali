.class public Lapp/flux/phone/AppPanel;
.super Lapp/flux/phone/Base;
.source "AppPanel.java"


# instance fields
.field session:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 8
    invoke-direct {p0}, Lapp/flux/phone/Base;-><init>()V

    return-void
.end method


# virtual methods
.method synthetic lambda$0$app-flux-phone-AppPanel(Lapp/flux/phone/AppAlerts$Entry;)V
    .locals 1

    .line 79
    iget-object v0, p1, Lapp/flux/phone/AppAlerts$Entry;->end:Landroid/app/PendingIntent;

    invoke-virtual {p0, p1, v0}, Lapp/flux/phone/AppPanel;->send(Lapp/flux/phone/AppAlerts$Entry;Landroid/app/PendingIntent;)V

    return-void
.end method

.method synthetic lambda$1$app-flux-phone-AppPanel(Lapp/flux/phone/AppAlerts$Entry;)V
    .locals 1

    .line 79
    iget-object v0, p1, Lapp/flux/phone/AppAlerts$Entry;->answer:Landroid/app/PendingIntent;

    invoke-virtual {p0, p1, v0}, Lapp/flux/phone/AppPanel;->send(Lapp/flux/phone/AppAlerts$Entry;Landroid/app/PendingIntent;)V

    return-void
.end method

.method synthetic lambda$2$app-flux-phone-AppPanel(Lapp/flux/phone/AppAlerts$Entry;)V
    .locals 1

    .line 83
    iget-object v0, p1, Lapp/flux/phone/AppAlerts$Entry;->mic:Landroid/app/PendingIntent;

    invoke-virtual {p0, p1, v0}, Lapp/flux/phone/AppPanel;->send(Lapp/flux/phone/AppAlerts$Entry;Landroid/app/PendingIntent;)V

    return-void
.end method

.method synthetic lambda$3$app-flux-phone-AppPanel(Lapp/flux/phone/AppAlerts$Entry;)V
    .locals 1

    .line 86
    iget-object v0, p1, Lapp/flux/phone/AppAlerts$Entry;->end:Landroid/app/PendingIntent;

    invoke-virtual {p0, p1, v0}, Lapp/flux/phone/AppPanel;->send(Lapp/flux/phone/AppAlerts$Entry;Landroid/app/PendingIntent;)V

    return-void
.end method

.method bottomSurface()I
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method topSurface()I
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method protected onStart()V
    .locals 0

    .line 12
    invoke-super {p0}, Lapp/flux/phone/Base;->onStart()V

    .line 13
    sput-object p0, Lapp/flux/phone/AppAlerts;->panel:Lapp/flux/phone/AppPanel;

    .line 14
    invoke-virtual {p0}, Lapp/flux/phone/AppPanel;->render()V

    .line 15
    return-void
.end method

.method protected onStop()V
    .locals 1

    .line 18
    sget-object v0, Lapp/flux/phone/AppAlerts;->panel:Lapp/flux/phone/AppPanel;

    if-ne v0, p0, :cond_0

    const/4 v0, 0x0

    sput-object v0, Lapp/flux/phone/AppAlerts;->panel:Lapp/flux/phone/AppPanel;

    .line 19
    :cond_0
    invoke-super {p0}, Lapp/flux/phone/Base;->onStop()V

    .line 20
    return-void
.end method

.method render()V
    .locals 17

    .line 43
    move-object/from16 v0, p0

    sget-object v1, Lapp/flux/phone/AppAlerts;->visible:Lapp/flux/phone/AppAlerts$Entry;

    .line 44
    if-eqz v1, :cond_a

    .line 45
    iget-object v2, v0, Lapp/flux/phone/AppPanel;->session:Ljava/lang/String;

    if-eqz v2, :cond_0

    iget-object v2, v0, Lapp/flux/phone/AppPanel;->session:Ljava/lang/String;

    iget-object v3, v1, Lapp/flux/phone/AppAlerts$Entry;->session:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_a

    .line 46
    :cond_0
    iget-object v2, v1, Lapp/flux/phone/AppAlerts$Entry;->pkg:Ljava/lang/String;

    invoke-static {v0, v2}, Lapp/flux/phone/Connect;->allowed(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_1

    goto/16 :goto_6

    .line 50
    :cond_1
    iget-object v2, v0, Lapp/flux/phone/AppPanel;->session:Ljava/lang/String;

    const/4 v3, 0x0

    if-nez v2, :cond_2

    const/4 v2, 0x1

    goto :goto_0

    :cond_2
    move v2, v3

    .line 51
    :goto_0
    iget-object v4, v1, Lapp/flux/phone/AppAlerts$Entry;->session:Ljava/lang/String;

    iput-object v4, v0, Lapp/flux/phone/AppPanel;->session:Ljava/lang/String;

    .line 52
    iget-object v4, v0, Lapp/flux/phone/AppPanel;->root:Landroid/widget/LinearLayout;

    invoke-virtual {v4}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 53
    iget-object v4, v0, Lapp/flux/phone/AppPanel;->root:Landroid/widget/LinearLayout;

    const/16 v5, 0x1c

    invoke-virtual {v0, v4, v5}, Lapp/flux/phone/AppPanel;->gap(Landroid/widget/LinearLayout;I)V

    .line 54
    iget-object v4, v0, Lapp/flux/phone/AppPanel;->root:Landroid/widget/LinearLayout;

    invoke-virtual/range {p0 .. p0}, Lapp/flux/phone/AppPanel;->row()Landroid/widget/LinearLayout;

    move-result-object v5

    const/16 v6, 0x2c

    const/4 v7, -0x2

    invoke-virtual {v0, v4, v5, v7, v6}, Lapp/flux/phone/AppPanel;->put(Landroid/widget/LinearLayout;Landroid/view/View;II)Landroid/view/View;

    move-result-object v4

    check-cast v4, Landroid/widget/LinearLayout;

    .line 55
    iget v5, v0, Lapp/flux/phone/AppPanel;->CARD:I

    const/16 v6, 0x18

    invoke-virtual {v0, v4, v5, v6}, Lapp/flux/phone/AppPanel;->bg(Landroid/view/View;II)V

    .line 56
    const/16 v5, 0x12

    invoke-virtual {v0, v4, v5, v3}, Lapp/flux/phone/AppPanel;->pad(Landroid/view/View;II)V

    .line 57
    new-instance v6, Landroid/widget/ImageView;

    invoke-direct {v6, v0}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    const/16 v8, 0x16

    invoke-virtual {v0, v4, v6, v8, v8}, Lapp/flux/phone/AppPanel;->put(Landroid/widget/LinearLayout;Landroid/view/View;II)Landroid/view/View;

    move-result-object v6

    check-cast v6, Landroid/widget/ImageView;

    .line 58
    iget-object v8, v1, Lapp/flux/phone/AppAlerts$Entry;->pkg:Ljava/lang/String;

    invoke-static {v0, v6, v8}, Lapp/flux/phone/Connect;->badge(Lapp/flux/phone/Base;Landroid/widget/ImageView;Ljava/lang/String;)V

    .line 59
    const/16 v6, 0xa

    invoke-virtual {v0, v4, v6}, Lapp/flux/phone/AppPanel;->gap(Landroid/widget/LinearLayout;I)V

    .line 60
    iget-object v6, v1, Lapp/flux/phone/AppAlerts$Entry;->pkg:Ljava/lang/String;

    invoke-static {v6}, Lapp/flux/phone/AppSource;->label(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    iget v8, v0, Lapp/flux/phone/AppPanel;->accent:I

    const/16 v9, 0x11

    invoke-virtual {v0, v6, v9, v8}, Lapp/flux/phone/AppPanel;->txt(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v6

    const/4 v8, -0x1

    invoke-virtual {v0, v4, v6, v7, v8}, Lapp/flux/phone/AppPanel;->put(Landroid/widget/LinearLayout;Landroid/view/View;II)Landroid/view/View;

    .line 61
    iget-object v4, v0, Lapp/flux/phone/AppPanel;->root:Landroid/widget/LinearLayout;

    const/16 v6, 0x10

    invoke-virtual {v0, v4, v6}, Lapp/flux/phone/AppPanel;->gap(Landroid/widget/LinearLayout;I)V

    .line 62
    const-class v4, Landroid/app/KeyguardManager;

    invoke-virtual {v0, v4}, Lapp/flux/phone/AppPanel;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/app/KeyguardManager;

    invoke-virtual {v4}, Landroid/app/KeyguardManager;->isKeyguardLocked()Z

    move-result v4

    .line 63
    iget-object v10, v0, Lapp/flux/phone/AppPanel;->root:Landroid/widget/LinearLayout;

    if-eqz v4, :cond_3

    const-string v11, "App call"

    goto :goto_1

    :cond_3
    iget-object v11, v1, Lapp/flux/phone/AppAlerts$Entry;->name:Ljava/lang/String;

    :goto_1
    const/16 v12, 0x1e

    iget v13, v0, Lapp/flux/phone/AppPanel;->FG:I

    invoke-virtual {v0, v11, v12, v13}, Lapp/flux/phone/AppPanel;->txt(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v11

    const/16 v12, 0x38

    invoke-virtual {v0, v10, v11, v8, v12}, Lapp/flux/phone/AppPanel;->put(Landroid/widget/LinearLayout;Landroid/view/View;II)Landroid/view/View;

    move-result-object v10

    check-cast v10, Landroid/widget/TextView;

    .line 64
    invoke-virtual {v0, v10, v5, v3}, Lapp/flux/phone/AppPanel;->pad(Landroid/view/View;II)V

    .line 65
    iget-wide v10, v1, Lapp/flux/phone/AppAlerts$Entry;->connected:J

    const-wide/16 v13, 0x0

    cmp-long v5, v10, v13

    if-lez v5, :cond_4

    .line 66
    iget-object v5, v0, Lapp/flux/phone/AppPanel;->root:Landroid/widget/LinearLayout;

    new-instance v10, Landroid/widget/Chronometer;

    invoke-direct {v10, v0}, Landroid/widget/Chronometer;-><init>(Landroid/content/Context;)V

    const/16 v11, 0x26

    invoke-virtual {v0, v5, v10, v7, v11}, Lapp/flux/phone/AppPanel;->put(Landroid/widget/LinearLayout;Landroid/view/View;II)Landroid/view/View;

    move-result-object v5

    check-cast v5, Landroid/widget/Chronometer;

    .line 67
    iget v10, v0, Lapp/flux/phone/AppPanel;->accent:I

    invoke-virtual {v5, v10}, Landroid/widget/Chronometer;->setTextColor(I)V

    .line 68
    const/high16 v10, 0x41900000    # 18.0f

    invoke-virtual {v5, v10}, Landroid/widget/Chronometer;->setTextSize(F)V

    .line 69
    nop

    .line 70
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v10

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v15

    iget-wide v6, v1, Lapp/flux/phone/AppAlerts$Entry;->connected:J

    sub-long v6, v15, v6

    invoke-static {v13, v14, v6, v7}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v6

    sub-long/2addr v10, v6

    .line 69
    invoke-virtual {v5, v10, v11}, Landroid/widget/Chronometer;->setBase(J)V

    .line 71
    invoke-virtual {v5}, Landroid/widget/Chronometer;->start()V

    .line 72
    goto :goto_3

    :cond_4
    iget-object v5, v0, Lapp/flux/phone/AppPanel;->root:Landroid/widget/LinearLayout;

    iget-object v6, v1, Lapp/flux/phone/AppAlerts$Entry;->answer:Landroid/app/PendingIntent;

    if-nez v6, :cond_5

    const-string v6, "Call controls"

    goto :goto_2

    :cond_5
    const-string v6, "Incoming call"

    :goto_2
    iget v7, v0, Lapp/flux/phone/AppPanel;->DIM:I

    invoke-virtual {v0, v6, v9, v7}, Lapp/flux/phone/AppPanel;->txt(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v6

    const/16 v7, 0x20

    invoke-virtual {v0, v5, v6, v8, v7}, Lapp/flux/phone/AppPanel;->put(Landroid/widget/LinearLayout;Landroid/view/View;II)Landroid/view/View;

    .line 73
    :goto_3
    iget-object v5, v0, Lapp/flux/phone/AppPanel;->root:Landroid/widget/LinearLayout;

    invoke-virtual/range {p0 .. p0}, Lapp/flux/phone/AppPanel;->col()Landroid/widget/LinearLayout;

    move-result-object v6

    invoke-virtual {v0, v5, v6, v8, v3}, Lapp/flux/phone/AppPanel;->put(Landroid/widget/LinearLayout;Landroid/view/View;II)Landroid/view/View;

    move-result-object v5

    check-cast v5, Landroid/widget/LinearLayout;

    .line 74
    invoke-virtual {v5, v9}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 75
    if-eqz v4, :cond_6

    iget-object v4, v1, Lapp/flux/phone/AppAlerts$Entry;->pkg:Ljava/lang/String;

    invoke-static {v4}, Lapp/flux/phone/AppSource;->label(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    goto :goto_4

    :cond_6
    iget-object v4, v1, Lapp/flux/phone/AppAlerts$Entry;->name:Ljava/lang/String;

    :goto_4
    const/4 v6, 0x0

    const/16 v7, 0x92

    invoke-virtual {v0, v4, v6, v7}, Lapp/flux/phone/AppPanel;->avatar(Ljava/lang/String;Ljava/lang/String;I)Lapp/flux/phone/Monogram;

    move-result-object v4

    invoke-virtual {v0, v5, v4, v7, v7}, Lapp/flux/phone/AppPanel;->put(Landroid/widget/LinearLayout;Landroid/view/View;II)Landroid/view/View;

    .line 76
    iget-object v4, v0, Lapp/flux/phone/AppPanel;->root:Landroid/widget/LinearLayout;

    invoke-virtual/range {p0 .. p0}, Lapp/flux/phone/AppPanel;->col()Landroid/widget/LinearLayout;

    move-result-object v5

    const/4 v6, -0x2

    invoke-virtual {v0, v4, v5, v8, v6}, Lapp/flux/phone/AppPanel;->put(Landroid/widget/LinearLayout;Landroid/view/View;II)Landroid/view/View;

    move-result-object v4

    check-cast v4, Landroid/widget/LinearLayout;

    .line 77
    const/16 v5, 0x14

    const/16 v6, 0x10

    invoke-virtual {v0, v4, v6, v5}, Lapp/flux/phone/AppPanel;->pad(Landroid/view/View;II)V

    .line 78
    iget-object v5, v1, Lapp/flux/phone/AppAlerts$Entry;->answer:Landroid/app/PendingIntent;

    if-eqz v5, :cond_7

    .line 79
    invoke-virtual/range {p0 .. p0}, Lapp/flux/phone/AppPanel;->ringMode()I

    move-result v5

    new-instance v6, Lapp/flux/phone/AppPanel$$ExternalSyntheticLambda0;

    invoke-direct {v6, v0, v1}, Lapp/flux/phone/AppPanel$$ExternalSyntheticLambda0;-><init>(Lapp/flux/phone/AppPanel;Lapp/flux/phone/AppAlerts$Entry;)V

    new-instance v7, Lapp/flux/phone/AppPanel$$ExternalSyntheticLambda1;

    invoke-direct {v7, v0, v1}, Lapp/flux/phone/AppPanel$$ExternalSyntheticLambda1;-><init>(Lapp/flux/phone/AppPanel;Lapp/flux/phone/AppAlerts$Entry;)V

    invoke-virtual {v0, v4, v5, v6, v7}, Lapp/flux/phone/AppPanel;->ringActions(Landroid/widget/LinearLayout;ILjava/lang/Runnable;Ljava/lang/Runnable;)V

    goto :goto_5

    .line 81
    :cond_7
    invoke-virtual {v0, v4}, Lapp/flux/phone/AppPanel;->sheetSurface(Landroid/view/View;)V

    .line 82
    iget-object v5, v1, Lapp/flux/phone/AppAlerts$Entry;->mic:Landroid/app/PendingIntent;

    if-eqz v5, :cond_8

    .line 83
    iget-object v5, v1, Lapp/flux/phone/AppAlerts$Entry;->micLabel:Ljava/lang/String;

    iget v6, v0, Lapp/flux/phone/AppPanel;->SOFT:I

    new-instance v7, Lapp/flux/phone/AppPanel$$ExternalSyntheticLambda2;

    invoke-direct {v7, v0, v1}, Lapp/flux/phone/AppPanel$$ExternalSyntheticLambda2;-><init>(Lapp/flux/phone/AppPanel;Lapp/flux/phone/AppAlerts$Entry;)V

    const v8, 0xe02b

    invoke-virtual {v0, v5, v8, v6, v7}, Lapp/flux/phone/AppPanel;->pill(Ljava/lang/String;IILjava/lang/Runnable;)Landroid/widget/LinearLayout;

    move-result-object v5

    const/16 v6, 0xb8

    invoke-virtual {v0, v4, v5, v6, v12}, Lapp/flux/phone/AppPanel;->put(Landroid/widget/LinearLayout;Landroid/view/View;II)Landroid/view/View;

    .line 84
    const/16 v5, 0xe

    invoke-virtual {v0, v4, v5}, Lapp/flux/phone/AppPanel;->gap(Landroid/widget/LinearLayout;I)V

    .line 86
    :cond_8
    iget v5, v0, Lapp/flux/phone/AppPanel;->RED:I

    new-instance v6, Lapp/flux/phone/AppPanel$$ExternalSyntheticLambda3;

    invoke-direct {v6, v0, v1}, Lapp/flux/phone/AppPanel$$ExternalSyntheticLambda3;-><init>(Lapp/flux/phone/AppPanel;Lapp/flux/phone/AppAlerts$Entry;)V

    const-string v1, "End call"

    const v7, 0xe0b1

    invoke-virtual {v0, v1, v7, v5, v6}, Lapp/flux/phone/AppPanel;->pill(Ljava/lang/String;IILjava/lang/Runnable;)Landroid/widget/LinearLayout;

    move-result-object v1

    const/16 v5, 0xda

    const/16 v6, 0x42

    invoke-virtual {v0, v4, v1, v5, v6}, Lapp/flux/phone/AppPanel;->put(Landroid/widget/LinearLayout;Landroid/view/View;II)Landroid/view/View;

    .line 88
    :goto_5
    if-eqz v2, :cond_9

    const/16 v1, 0x10

    invoke-virtual {v0, v4, v1, v3}, Lapp/flux/phone/AppPanel;->enter(Landroid/view/View;II)V

    .line 89
    :cond_9
    return-void

    .line 47
    :cond_a
    :goto_6
    invoke-virtual/range {p0 .. p0}, Lapp/flux/phone/AppPanel;->finish()V

    .line 48
    return-void
.end method

.method send(Lapp/flux/phone/AppAlerts$Entry;Landroid/app/PendingIntent;)V
    .locals 3

    .line 23
    sget-object v0, Lapp/flux/phone/AppAlerts;->visible:Lapp/flux/phone/AppAlerts$Entry;

    .line 24
    if-eqz v0, :cond_7

    iget-object v1, v0, Lapp/flux/phone/AppAlerts$Entry;->session:Ljava/lang/String;

    iget-object v2, p1, Lapp/flux/phone/AppAlerts$Entry;->session:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_7

    if-eqz p2, :cond_7

    iget-object v1, p1, Lapp/flux/phone/AppAlerts$Entry;->pkg:Ljava/lang/String;

    invoke-static {v1}, Lapp/flux/phone/AppAlerts;->shared(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_4

    .line 26
    :cond_0
    if-eq v0, p1, :cond_4

    .line 27
    iget-object v1, p1, Lapp/flux/phone/AppAlerts$Entry;->answer:Landroid/app/PendingIntent;

    if-ne p2, v1, :cond_1

    iget-object p1, v0, Lapp/flux/phone/AppAlerts$Entry;->answer:Landroid/app/PendingIntent;

    :goto_0
    move-object p2, p1

    goto :goto_1

    :cond_1
    iget-object p1, p1, Lapp/flux/phone/AppAlerts$Entry;->mic:Landroid/app/PendingIntent;

    if-ne p2, p1, :cond_2

    iget-object p1, v0, Lapp/flux/phone/AppAlerts$Entry;->mic:Landroid/app/PendingIntent;

    goto :goto_0

    :cond_2
    iget-object p1, v0, Lapp/flux/phone/AppAlerts$Entry;->end:Landroid/app/PendingIntent;

    goto :goto_0

    .line 28
    :goto_1
    nop

    .line 29
    if-nez p2, :cond_3

    return-void

    :cond_3
    move-object p1, v0

    .line 32
    :cond_4
    :try_start_0
    invoke-virtual {p2}, Landroid/app/PendingIntent;->send()V

    .line 33
    iget-object v0, p1, Lapp/flux/phone/AppAlerts$Entry;->end:Landroid/app/PendingIntent;

    if-ne p2, v0, :cond_6

    .line 34
    iget-object p2, p1, Lapp/flux/phone/AppAlerts$Entry;->answer:Landroid/app/PendingIntent;

    if-eqz p2, :cond_5

    const/4 p2, 0x1

    goto :goto_2

    :cond_5
    const/4 p2, 0x0

    :goto_2
    iput-boolean p2, p1, Lapp/flux/phone/AppAlerts$Entry;->declined:Z

    .line 35
    invoke-virtual {p0}, Lapp/flux/phone/AppPanel;->finish()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 37
    goto :goto_3

    :catch_0
    move-exception p1

    .line 38
    const-string p1, "Call control unavailable"

    invoke-virtual {p0, p1}, Lapp/flux/phone/AppPanel;->toast(Ljava/lang/String;)V

    .line 40
    :cond_6
    :goto_3
    return-void

    .line 25
    :cond_7
    :goto_4
    return-void
.end method
