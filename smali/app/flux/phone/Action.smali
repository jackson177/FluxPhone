.class public Lapp/flux/phone/Action;
.super Landroid/content/BroadcastReceiver;
.source "Action.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 6
    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 4

    .line 8
    invoke-static {}, Lapp/flux/phone/Line;->main()Landroid/telecom/Call;

    move-result-object v0

    .line 9
    if-eqz v0, :cond_7

    .line 10
    sget-object v1, Lapp/flux/phone/Line;->service:Lapp/flux/phone/Line;

    if-eqz v1, :cond_7

    .line 11
    const-string v1, "id"

    const/4 v2, -0x1

    invoke-virtual {p2, v1, v2}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    sget-object v2, Lapp/flux/phone/Line;->ids:Ljava/util/Map;

    invoke-interface {v2, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/Integer;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_0

    goto/16 :goto_1

    .line 12
    :cond_0
    invoke-static {v0}, Lapp/flux/phone/Line;->state(Landroid/telecom/Call;)I

    move-result v1

    const/4 v2, 0x2

    const/4 v3, 0x0

    if-ne v1, v2, :cond_3

    .line 13
    const-string v1, "answer"

    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 14
    invoke-virtual {v0, v3}, Landroid/telecom/Call;->answer(I)V

    .line 15
    sget-object p1, Lapp/flux/phone/Line;->service:Lapp/flux/phone/Line;

    invoke-virtual {p1}, Lapp/flux/phone/Line;->show()V

    .line 16
    goto :goto_0

    :cond_1
    const-string v1, "decline"

    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    const/4 p1, 0x0

    invoke-virtual {v0, v3, p1}, Landroid/telecom/Call;->reject(ZLjava/lang/String;)V

    goto :goto_0

    .line 17
    :cond_2
    const-string v0, "silence"

    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_6

    .line 19
    :try_start_0
    const-class p2, Landroid/telecom/TelecomManager;

    invoke-virtual {p1, p2}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/telecom/TelecomManager;

    invoke-virtual {p1}, Landroid/telecom/TelecomManager;->silenceRinger()V
    :try_end_0
    .catch Ljava/lang/SecurityException; {:try_start_0 .. :try_end_0} :catch_0

    .line 20
    goto :goto_0

    :catch_0
    move-exception p1

    .line 22
    goto :goto_0

    :cond_3
    const-string p1, "end"

    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_4

    invoke-virtual {v0}, Landroid/telecom/Call;->disconnect()V

    goto :goto_0

    .line 23
    :cond_4
    invoke-static {v0}, Lapp/flux/phone/Line;->state(Landroid/telecom/Call;)I

    move-result p1

    const/4 v0, 0x4

    if-ne p1, v0, :cond_6

    .line 24
    const-string p1, "mute"

    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_5

    sget-object p1, Lapp/flux/phone/Line;->service:Lapp/flux/phone/Line;

    const/4 p2, 0x1

    invoke-virtual {p1, p2}, Lapp/flux/phone/Line;->setMuted(Z)V

    goto :goto_0

    .line 25
    :cond_5
    const-string p1, "unmute"

    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_6

    sget-object p1, Lapp/flux/phone/Line;->service:Lapp/flux/phone/Line;

    invoke-virtual {p1, v3}, Lapp/flux/phone/Line;->setMuted(Z)V

    .line 27
    :cond_6
    :goto_0
    return-void

    .line 11
    :cond_7
    :goto_1
    return-void
.end method
