.class final Lapp/flux/phone/Line$Modern;
.super Ljava/lang/Object;
.source "Line.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lapp/flux/phone/Line;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Modern"
.end annotation


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 74
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static bluetooth(Lapp/flux/phone/Line;)Z
    .locals 2

    .line 76
    invoke-static {p0}, Lapp/flux/phone/Line;->access$0(Lapp/flux/phone/Line;)Ljava/util/List;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-nez v0, :cond_1

    .line 78
    const/4 p0, 0x0

    return p0

    .line 76
    :cond_1
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    .line 77
    check-cast v0, Landroid/telecom/CallEndpoint;

    invoke-virtual {v0}, Landroid/telecom/CallEndpoint;->getEndpointType()I

    move-result v0

    const/4 v1, 0x2

    if-ne v0, v1, :cond_0

    const/4 p0, 0x1

    return p0
.end method

.method static synthetic lambda$0(Lapp/flux/phone/Line;Landroid/telecom/CallEndpoint;)V
    .locals 2

    .line 113
    iget v0, p0, Lapp/flux/phone/Line;->generation:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lapp/flux/phone/Line;->generation:I

    .line 114
    nop

    .line 115
    nop

    .line 116
    invoke-virtual {p0}, Lapp/flux/phone/Line;->getMainExecutor()Ljava/util/concurrent/Executor;

    move-result-object v0

    .line 117
    new-instance v1, Lapp/flux/phone/Line$Modern$1;

    invoke-direct {v1}, Lapp/flux/phone/Line$Modern$1;-><init>()V

    .line 114
    invoke-virtual {p0, p1, v0, v1}, Lapp/flux/phone/Line;->requestCallEndpointChange(Landroid/telecom/CallEndpoint;Ljava/util/concurrent/Executor;Landroid/os/OutcomeReceiver;)V

    .line 124
    return-void
.end method

.method static options(Lapp/flux/phone/Line;Ljava/util/List;Ljava/util/List;Ljava/util/List;Ljava/util/List;)V
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lapp/flux/phone/Line;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/util/List<",
            "Ljava/lang/Runnable;",
            ">;",
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;",
            "Ljava/util/List<",
            "Ljava/lang/Boolean;",
            ">;)V"
        }
    .end annotation

    .line 102
    invoke-static {p0}, Lapp/flux/phone/Line;->access$0(Lapp/flux/phone/Line;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-nez v1, :cond_0

    .line 126
    return-void

    .line 102
    :cond_0
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    .line 103
    check-cast v1, Landroid/telecom/CallEndpoint;

    .line 104
    const/4 v2, 0x0

    invoke-static {v1, v2}, Lapp/flux/phone/Line$Modern;->route(Ljava/lang/Object;I)I

    move-result v3

    .line 105
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-interface {p3, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 106
    nop

    .line 107
    iget-object v4, p0, Lapp/flux/phone/Line;->activeEndpoint:Ljava/lang/Object;

    if-eqz v4, :cond_1

    .line 108
    iget-object v2, p0, Lapp/flux/phone/Line;->activeEndpoint:Ljava/lang/Object;

    invoke-virtual {v1, v2}, Landroid/telecom/CallEndpoint;->equals(Ljava/lang/Object;)Z

    move-result v2

    goto :goto_1

    .line 109
    :cond_1
    invoke-virtual {p0}, Lapp/flux/phone/Line;->getCallAudioState()Landroid/telecom/CallAudioState;

    move-result-object v4

    if-eqz v4, :cond_2

    invoke-virtual {p0}, Lapp/flux/phone/Line;->getCallAudioState()Landroid/telecom/CallAudioState;

    move-result-object v4

    invoke-virtual {v4}, Landroid/telecom/CallAudioState;->getRoute()I

    move-result v4

    if-ne v4, v3, :cond_2

    .line 107
    const/4 v2, 0x1

    goto :goto_1

    :cond_2
    nop

    :goto_1
    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    .line 106
    invoke-interface {p4, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 110
    invoke-virtual {v1}, Landroid/telecom/CallEndpoint;->getEndpointName()Ljava/lang/CharSequence;

    move-result-object v2

    invoke-interface {v2}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-interface {p1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 111
    nop

    .line 112
    new-instance v2, Lapp/flux/phone/Line$Modern$$ExternalSyntheticLambda0;

    invoke-direct {v2, p0, v1}, Lapp/flux/phone/Line$Modern$$ExternalSyntheticLambda0;-><init>(Lapp/flux/phone/Line;Landroid/telecom/CallEndpoint;)V

    .line 111
    invoke-interface {p2, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0
.end method

.method static request(Lapp/flux/phone/Line;II)Z
    .locals 7

    .line 130
    const/16 v0, 0x8

    const/4 v1, 0x1

    const/4 v2, 0x4

    if-ne p1, v0, :cond_0

    .line 131
    goto :goto_0

    .line 132
    :cond_0
    const/4 v0, 0x2

    if-ne p1, v0, :cond_1

    .line 133
    move v2, v0

    goto :goto_0

    .line 134
    :cond_1
    if-ne p1, v2, :cond_2

    const/4 v2, 0x3

    goto :goto_0

    :cond_2
    move v2, v1

    .line 129
    :goto_0
    nop

    .line 135
    const/4 v0, 0x5

    const/4 v3, 0x0

    if-ne p1, v0, :cond_3

    return v3

    .line 136
    :cond_3
    nop

    .line 137
    invoke-static {p0}, Lapp/flux/phone/Line;->access$0(Lapp/flux/phone/Line;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const/4 v4, 0x0

    :cond_4
    :goto_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-nez v5, :cond_6

    .line 144
    if-nez v4, :cond_5

    return v3

    .line 146
    :cond_5
    :try_start_0
    invoke-static {}, Lapp/flux/phone/Line;->main()Landroid/telecom/Call;

    move-result-object v0

    .line 147
    nop

    .line 148
    nop

    .line 149
    invoke-virtual {p0}, Lapp/flux/phone/Line;->getMainExecutor()Ljava/util/concurrent/Executor;

    move-result-object v2

    .line 150
    new-instance v5, Lapp/flux/phone/Line$Modern$2;

    invoke-direct {v5, p0, p2, v0, p1}, Lapp/flux/phone/Line$Modern$2;-><init>(Lapp/flux/phone/Line;ILandroid/telecom/Call;I)V

    .line 147
    invoke-virtual {p0, v4, v2, v5}, Lapp/flux/phone/Line;->requestCallEndpointChange(Landroid/telecom/CallEndpoint;Ljava/util/concurrent/Executor;Landroid/os/OutcomeReceiver;)V
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    .line 158
    return v1

    .line 159
    :catch_0
    move-exception p0

    .line 160
    return v3

    .line 137
    :cond_6
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    .line 138
    check-cast v5, Landroid/telecom/CallEndpoint;

    .line 139
    invoke-virtual {v5}, Landroid/telecom/CallEndpoint;->getEndpointType()I

    move-result v6

    if-ne v6, v2, :cond_4

    .line 140
    if-eqz v4, :cond_7

    return v3

    .line 141
    :cond_7
    move-object v4, v5

    goto :goto_1
.end method

.method static route(Ljava/lang/Object;I)I
    .locals 0

    .line 82
    check-cast p0, Landroid/telecom/CallEndpoint;

    invoke-virtual {p0}, Landroid/telecom/CallEndpoint;->getEndpointType()I

    move-result p0

    packed-switch p0, :pswitch_data_0

    .line 92
    return p1

    .line 90
    :pswitch_0
    const/16 p0, 0x8

    return p0

    .line 88
    :pswitch_1
    const/4 p0, 0x4

    return p0

    .line 86
    :pswitch_2
    const/4 p0, 0x2

    return p0

    .line 84
    :pswitch_3
    const/4 p0, 0x1

    return p0

    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
