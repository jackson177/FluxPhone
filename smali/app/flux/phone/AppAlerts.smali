.class public Lapp/flux/phone/AppAlerts;
.super Landroid/service/notification/NotificationListenerService;
.source "AppAlerts.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lapp/flux/phone/AppAlerts$Entry;
    }
.end annotation


# static fields
.field static final ID:I = 0x33b

.field static final active:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lapp/flux/phone/AppAlerts$Entry;",
            ">;"
        }
    .end annotation
.end field

.field static final mainThread:Landroid/os/Handler;

.field static panel:Lapp/flux/phone/AppPanel;

.field static visible:Lapp/flux/phone/AppAlerts$Entry;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 11
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v0, Lapp/flux/phone/AppAlerts;->mainThread:Landroid/os/Handler;

    .line 12
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    sput-object v0, Lapp/flux/phone/AppAlerts;->active:Ljava/util/Map;

    .line 14
    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 9
    invoke-direct {p0}, Landroid/service/notification/NotificationListenerService;-><init>()V

    return-void
.end method

.method static dismiss(Landroid/content/Context;)V
    .locals 1

    .line 37
    const/4 v0, 0x0

    sput-object v0, Lapp/flux/phone/AppAlerts;->visible:Lapp/flux/phone/AppAlerts$Entry;

    .line 38
    const-class v0, Landroid/app/NotificationManager;

    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/app/NotificationManager;

    const/16 v0, 0x33b

    invoke-virtual {p0, v0}, Landroid/app/NotificationManager;->cancel(I)V

    .line 39
    sget-object p0, Lapp/flux/phone/AppAlerts;->panel:Lapp/flux/phone/AppPanel;

    if-eqz p0, :cond_0

    sget-object p0, Lapp/flux/phone/AppAlerts;->panel:Lapp/flux/phone/AppPanel;

    invoke-virtual {p0}, Lapp/flux/phone/AppPanel;->finish()V

    .line 40
    :cond_0
    return-void
.end method

.method static dismissShared(Landroid/content/Context;Ljava/lang/String;)V
    .locals 2

    .line 31
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 32
    :cond_0
    sget-object v0, Lapp/flux/phone/AppAlerts;->active:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v0

    new-instance v1, Lapp/flux/phone/AppAlerts$$ExternalSyntheticLambda2;

    invoke-direct {v1, p1}, Lapp/flux/phone/AppAlerts$$ExternalSyntheticLambda2;-><init>(Ljava/lang/String;)V

    invoke-interface {v0, v1}, Ljava/util/Collection;->removeIf(Ljava/util/function/Predicate;)Z

    .line 33
    sget-object v0, Lapp/flux/phone/AppAlerts;->visible:Lapp/flux/phone/AppAlerts$Entry;

    if-eqz v0, :cond_1

    sget-object v0, Lapp/flux/phone/AppAlerts;->visible:Lapp/flux/phone/AppAlerts$Entry;

    iget-object v0, v0, Lapp/flux/phone/AppAlerts$Entry;->pkg:Ljava/lang/String;

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    invoke-static {p0}, Lapp/flux/phone/AppAlerts;->dismiss(Landroid/content/Context;)V

    .line 34
    :cond_1
    return-void
.end method

.method static synthetic lambda$0(Ljava/lang/String;Lapp/flux/phone/AppAlerts$Entry;)Z
    .locals 0

    .line 32
    iget-object p1, p1, Lapp/flux/phone/AppAlerts$Entry;->pkg:Ljava/lang/String;

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method static reset(Landroid/content/Context;)V
    .locals 1

    .line 43
    sget-object v0, Lapp/flux/phone/AppAlerts;->active:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    .line 44
    invoke-static {p0}, Lapp/flux/phone/AppAlerts;->dismiss(Landroid/content/Context;)V

    .line 45
    return-void
.end method

.method static shared(Ljava/lang/String;)Z
    .locals 2

    .line 26
    sget-object v0, Lapp/flux/phone/Line;->lines:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-nez v1, :cond_1

    .line 27
    const/4 p0, 0x0

    return p0

    .line 26
    :cond_1
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/telecom/Call;

    invoke-static {v1}, Lapp/flux/phone/Connect;->source(Landroid/telecom/Call;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/4 p0, 0x1

    return p0
.end method


# virtual methods
.method synthetic lambda$1$app-flux-phone-AppAlerts(Lapp/flux/phone/AppAlerts$Entry;Ljava/lang/String;)V
    .locals 1

    .line 138
    sget-object v0, Lapp/flux/phone/AppAlerts;->visible:Lapp/flux/phone/AppAlerts$Entry;

    if-eqz v0, :cond_0

    sget-object v0, Lapp/flux/phone/AppAlerts;->visible:Lapp/flux/phone/AppAlerts$Entry;

    iget-object v0, v0, Lapp/flux/phone/AppAlerts$Entry;->key:Ljava/lang/String;

    iget-object p1, p1, Lapp/flux/phone/AppAlerts$Entry;->key:Ljava/lang/String;

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    invoke-static {p2}, Lapp/flux/phone/AppAlerts;->shared(Ljava/lang/String;)Z

    move-result p1

    if-nez p1, :cond_0

    sget-object p1, Lapp/flux/phone/AppAlerts;->visible:Lapp/flux/phone/AppAlerts$Entry;

    invoke-virtual {p0, p1}, Lapp/flux/phone/AppAlerts;->publish(Lapp/flux/phone/AppAlerts$Entry;)V

    .line 139
    :cond_0
    return-void
.end method

.method synthetic lambda$2$app-flux-phone-AppAlerts(Lapp/flux/phone/AppAlerts$Entry;)V
    .locals 14

    .line 183
    sget-object v0, Lapp/flux/phone/AppAlerts;->active:Ljava/util/Map;

    iget-object v1, p1, Lapp/flux/phone/AppAlerts$Entry;->key:Ljava/lang/String;

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    if-eq v0, p1, :cond_0

    return-void

    .line 184
    :cond_0
    sget-object v0, Lapp/flux/phone/AppAlerts;->active:Ljava/util/Map;

    iget-object v1, p1, Lapp/flux/phone/AppAlerts$Entry;->key:Ljava/lang/String;

    invoke-interface {v0, v1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 185
    sget-object v0, Lapp/flux/phone/AppAlerts;->visible:Lapp/flux/phone/AppAlerts$Entry;

    if-ne v0, p1, :cond_1

    .line 186
    invoke-static {p0}, Lapp/flux/phone/AppAlerts;->dismiss(Landroid/content/Context;)V

    .line 187
    sget-object v0, Lapp/flux/phone/AppAlerts;->active:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_1

    .line 188
    sget-object v0, Lapp/flux/phone/AppAlerts;->active:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lapp/flux/phone/AppAlerts$Entry;

    sput-object v0, Lapp/flux/phone/AppAlerts;->visible:Lapp/flux/phone/AppAlerts$Entry;

    .line 189
    sget-object v0, Lapp/flux/phone/AppAlerts;->visible:Lapp/flux/phone/AppAlerts$Entry;

    invoke-virtual {p0, v0}, Lapp/flux/phone/AppAlerts;->publish(Lapp/flux/phone/AppAlerts$Entry;)V

    .line 192
    :cond_1
    iget-object v0, p1, Lapp/flux/phone/AppAlerts$Entry;->pkg:Ljava/lang/String;

    invoke-static {v0}, Lapp/flux/phone/AppAlerts;->shared(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_7

    iget-object v0, p1, Lapp/flux/phone/AppAlerts$Entry;->pkg:Ljava/lang/String;

    invoke-static {p0, v0}, Lapp/flux/phone/Connect;->allowed(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_2

    goto :goto_2

    .line 193
    :cond_2
    iget-boolean v0, p1, Lapp/flux/phone/AppAlerts$Entry;->incoming:Z

    const-wide/16 v1, 0x0

    if-eqz v0, :cond_5

    iget-boolean v0, p1, Lapp/flux/phone/AppAlerts$Entry;->declined:Z

    if-eqz v0, :cond_3

    const/4 v0, 0x5

    goto :goto_0

    :cond_3
    iget-wide v3, p1, Lapp/flux/phone/AppAlerts$Entry;->connected:J

    cmp-long v0, v3, v1

    if-nez v0, :cond_4

    const/4 v0, 0x3

    goto :goto_0

    :cond_4
    const/4 v0, 0x1

    goto :goto_0

    :cond_5
    const/4 v0, 0x0

    :goto_0
    move v9, v0

    .line 195
    nop

    .line 196
    iget-object v4, p1, Lapp/flux/phone/AppAlerts$Entry;->pkg:Ljava/lang/String;

    .line 197
    iget-object v5, p1, Lapp/flux/phone/AppAlerts$Entry;->name:Ljava/lang/String;

    .line 198
    nop

    .line 199
    iget-wide v7, p1, Lapp/flux/phone/AppAlerts$Entry;->date:J

    .line 200
    nop

    .line 201
    iget-wide v10, p1, Lapp/flux/phone/AppAlerts$Entry;->connected:J

    cmp-long v0, v10, v1

    if-gtz v0, :cond_6

    .line 202
    move-wide v10, v1

    goto :goto_1

    .line 203
    :cond_6
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v10

    iget-wide v12, p1, Lapp/flux/phone/AppAlerts$Entry;->connected:J

    sub-long/2addr v10, v12

    const-wide/16 v12, 0x3e8

    div-long/2addr v10, v12

    invoke-static {v1, v2, v10, v11}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v1

    move-wide v10, v1

    .line 194
    :goto_1
    const-string v6, ""

    move-object v3, p0

    invoke-static/range {v3 .. v11}, Lapp/flux/phone/Connect;->save(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;JIJ)V

    .line 204
    return-void

    .line 192
    :cond_7
    :goto_2
    return-void
.end method

.method public onListenerConnected()V
    .locals 4

    .line 52
    invoke-virtual {p0}, Lapp/flux/phone/AppAlerts;->getActiveNotifications()[Landroid/service/notification/StatusBarNotification;

    move-result-object v0

    .line 53
    if-eqz v0, :cond_1

    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-lt v2, v1, :cond_0

    goto :goto_1

    :cond_0
    aget-object v3, v0, v2

    invoke-virtual {p0, v3}, Lapp/flux/phone/AppAlerts;->onNotificationPosted(Landroid/service/notification/StatusBarNotification;)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 54
    :cond_1
    :goto_1
    return-void
.end method

.method public onListenerDisconnected()V
    .locals 0

    .line 48
    invoke-static {p0}, Lapp/flux/phone/AppAlerts;->reset(Landroid/content/Context;)V

    .line 49
    return-void
.end method

.method public onNotificationPosted(Landroid/service/notification/StatusBarNotification;)V
    .locals 13

    .line 57
    invoke-static {}, Landroid/os/Process;->myUserHandle()Landroid/os/UserHandle;

    move-result-object v0

    invoke-virtual {p1}, Landroid/service/notification/StatusBarNotification;->getUser()Landroid/os/UserHandle;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/os/UserHandle;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 58
    :cond_0
    invoke-virtual {p1}, Landroid/service/notification/StatusBarNotification;->getPackageName()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lapp/flux/phone/AppSource;->pkg(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 59
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_22

    invoke-static {p0, v0}, Lapp/flux/phone/Connect;->allowed(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_22

    invoke-static {v0}, Lapp/flux/phone/AppAlerts;->shared(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_1

    goto/16 :goto_f

    .line 60
    :cond_1
    invoke-virtual {p1}, Landroid/service/notification/StatusBarNotification;->getNotification()Landroid/app/Notification;

    move-result-object v8

    .line 61
    const-string v1, "call"

    iget-object v2, v8, Landroid/app/Notification;->category:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_21

    iget-object v1, v8, Landroid/app/Notification;->actions:[Landroid/app/Notification$Action;

    if-eqz v1, :cond_21

    iget-object v1, v8, Landroid/app/Notification;->extras:Landroid/os/Bundle;

    if-nez v1, :cond_2

    goto/16 :goto_e

    .line 65
    :cond_2
    new-instance v9, Lapp/flux/phone/AppAlerts$Entry;

    invoke-direct {v9}, Lapp/flux/phone/AppAlerts$Entry;-><init>()V

    .line 66
    invoke-virtual {p1}, Landroid/service/notification/StatusBarNotification;->getKey()Ljava/lang/String;

    move-result-object v1

    iput-object v1, v9, Lapp/flux/phone/AppAlerts$Entry;->key:Ljava/lang/String;

    .line 67
    iput-object v0, v9, Lapp/flux/phone/AppAlerts$Entry;->pkg:Ljava/lang/String;

    .line 68
    iget-object v1, v8, Landroid/app/Notification;->extras:Landroid/os/Bundle;

    const-string v2, "android.callType"

    const/4 v10, 0x0

    invoke-virtual {v1, v2, v10}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result v1

    .line 69
    const/4 v11, 0x1

    if-ne v1, v11, :cond_3

    .line 70
    iget-object v2, v8, Landroid/app/Notification;->extras:Landroid/os/Bundle;

    const-string v3, "android.answerIntent"

    invoke-virtual {v2, v3}, Landroid/os/Bundle;->getParcelable(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object v2

    check-cast v2, Landroid/app/PendingIntent;

    iput-object v2, v9, Lapp/flux/phone/AppAlerts$Entry;->answer:Landroid/app/PendingIntent;

    .line 71
    iget-object v2, v8, Landroid/app/Notification;->extras:Landroid/os/Bundle;

    const-string v3, "android.declineIntent"

    invoke-virtual {v2, v3}, Landroid/os/Bundle;->getParcelable(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object v2

    check-cast v2, Landroid/app/PendingIntent;

    iput-object v2, v9, Lapp/flux/phone/AppAlerts$Entry;->end:Landroid/app/PendingIntent;

    .line 73
    :cond_3
    const/4 v2, 0x2

    if-ne v1, v2, :cond_4

    iget-object v1, v8, Landroid/app/Notification;->extras:Landroid/os/Bundle;

    const-string v2, "android.hangUpIntent"

    invoke-virtual {v1, v2}, Landroid/os/Bundle;->getParcelable(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object v1

    check-cast v1, Landroid/app/PendingIntent;

    iput-object v1, v9, Lapp/flux/phone/AppAlerts$Entry;->end:Landroid/app/PendingIntent;

    .line 74
    :cond_4
    iget-object v1, v8, Landroid/app/Notification;->actions:[Landroid/app/Notification$Action;

    array-length v2, v1

    move v3, v10

    :goto_0
    if-lt v3, v2, :cond_1c

    .line 87
    iget-object v1, v9, Lapp/flux/phone/AppAlerts$Entry;->end:Landroid/app/PendingIntent;

    if-eqz v1, :cond_1b

    .line 88
    iget-object v1, v9, Lapp/flux/phone/AppAlerts$Entry;->end:Landroid/app/PendingIntent;

    invoke-virtual {v1}, Landroid/app/PendingIntent;->getCreatorPackage()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1b

    .line 89
    iget-object v1, v9, Lapp/flux/phone/AppAlerts$Entry;->answer:Landroid/app/PendingIntent;

    if-eqz v1, :cond_5

    iget-object v1, v9, Lapp/flux/phone/AppAlerts$Entry;->answer:Landroid/app/PendingIntent;

    invoke-virtual {v1}, Landroid/app/PendingIntent;->getCreatorPackage()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_5

    goto/16 :goto_c

    .line 93
    :cond_5
    sget-object v1, Lapp/flux/phone/AppAlerts;->active:Ljava/util/Map;

    iget-object v2, v9, Lapp/flux/phone/AppAlerts$Entry;->key:Ljava/lang/String;

    invoke-interface {v1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    move-object v12, v1

    check-cast v12, Lapp/flux/phone/AppAlerts$Entry;

    .line 94
    iget-object v1, v8, Landroid/app/Notification;->extras:Landroid/os/Bundle;

    const-string v2, "android.title"

    invoke-virtual {v1, v2}, Landroid/os/Bundle;->getCharSequence(Ljava/lang/String;)Ljava/lang/CharSequence;

    move-result-object v1

    .line 95
    if-nez v1, :cond_6

    invoke-static {v0}, Lapp/flux/phone/AppSource;->label(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    goto :goto_1

    :cond_6
    invoke-interface {v1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    :goto_1
    iput-object v1, v9, Lapp/flux/phone/AppAlerts$Entry;->name:Ljava/lang/String;

    .line 96
    iget-object v1, v9, Lapp/flux/phone/AppAlerts$Entry;->name:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_7

    invoke-static {v0}, Lapp/flux/phone/AppSource;->label(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v9, Lapp/flux/phone/AppAlerts$Entry;->name:Ljava/lang/String;

    .line 97
    :cond_7
    iget-object v1, v9, Lapp/flux/phone/AppAlerts$Entry;->name:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    const/16 v2, 0x64

    if-le v1, v2, :cond_8

    iget-object v1, v9, Lapp/flux/phone/AppAlerts$Entry;->name:Ljava/lang/String;

    invoke-virtual {v1, v10, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v9, Lapp/flux/phone/AppAlerts$Entry;->name:Ljava/lang/String;

    .line 98
    :cond_8
    if-nez v12, :cond_b

    .line 99
    sget-object v1, Lapp/flux/phone/AppAlerts;->visible:Lapp/flux/phone/AppAlerts$Entry;

    if-eqz v1, :cond_b

    .line 101
    sget-object v1, Lapp/flux/phone/AppAlerts;->visible:Lapp/flux/phone/AppAlerts$Entry;

    iget-object v1, v1, Lapp/flux/phone/AppAlerts$Entry;->pkg:Ljava/lang/String;

    .line 102
    sget-object v2, Lapp/flux/phone/AppAlerts;->visible:Lapp/flux/phone/AppAlerts$Entry;

    iget-object v2, v2, Lapp/flux/phone/AppAlerts$Entry;->name:Ljava/lang/String;

    .line 103
    sget-object v3, Lapp/flux/phone/AppAlerts;->visible:Lapp/flux/phone/AppAlerts$Entry;

    iget-object v3, v3, Lapp/flux/phone/AppAlerts$Entry;->answer:Landroid/app/PendingIntent;

    if-eqz v3, :cond_9

    move v3, v11

    goto :goto_2

    :cond_9
    move v3, v10

    .line 104
    :goto_2
    sget-object v4, Lapp/flux/phone/AppAlerts;->visible:Lapp/flux/phone/AppAlerts$Entry;

    iget-boolean v4, v4, Lapp/flux/phone/AppAlerts$Entry;->declined:Z

    .line 105
    nop

    .line 106
    iget-object v6, v9, Lapp/flux/phone/AppAlerts$Entry;->name:Ljava/lang/String;

    .line 107
    iget-object v5, v9, Lapp/flux/phone/AppAlerts$Entry;->answer:Landroid/app/PendingIntent;

    if-eqz v5, :cond_a

    move v7, v11

    goto :goto_3

    :cond_a
    move v7, v10

    .line 100
    :goto_3
    move-object v5, v0

    invoke-static/range {v1 .. v7}, Lapp/flux/phone/AppSource;->answerTransition(Ljava/lang/String;Ljava/lang/String;ZZLjava/lang/String;Ljava/lang/String;Z)Z

    move-result v1

    .line 107
    if-eqz v1, :cond_b

    .line 108
    sget-object v12, Lapp/flux/phone/AppAlerts;->visible:Lapp/flux/phone/AppAlerts$Entry;

    .line 109
    sget-object v1, Lapp/flux/phone/AppAlerts;->active:Ljava/util/Map;

    iget-object v2, v12, Lapp/flux/phone/AppAlerts$Entry;->key:Ljava/lang/String;

    invoke-interface {v1, v2}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 111
    :cond_b
    if-nez v12, :cond_c

    iget-object v1, v9, Lapp/flux/phone/AppAlerts$Entry;->key:Ljava/lang/String;

    goto :goto_4

    :cond_c
    iget-object v1, v12, Lapp/flux/phone/AppAlerts$Entry;->session:Ljava/lang/String;

    :goto_4
    iput-object v1, v9, Lapp/flux/phone/AppAlerts$Entry;->session:Ljava/lang/String;

    .line 112
    if-nez v12, :cond_d

    invoke-virtual {p1}, Landroid/service/notification/StatusBarNotification;->getPostTime()J

    move-result-wide v1

    goto :goto_5

    :cond_d
    iget-wide v1, v12, Lapp/flux/phone/AppAlerts$Entry;->date:J

    :goto_5
    iput-wide v1, v9, Lapp/flux/phone/AppAlerts$Entry;->date:J

    .line 113
    iget-object p1, v9, Lapp/flux/phone/AppAlerts$Entry;->answer:Landroid/app/PendingIntent;

    if-nez p1, :cond_f

    if-eqz v12, :cond_e

    iget-boolean p1, v12, Lapp/flux/phone/AppAlerts$Entry;->incoming:Z

    if-nez p1, :cond_f

    :cond_e
    move p1, v10

    goto :goto_6

    :cond_f
    move p1, v11

    :goto_6
    iput-boolean p1, v9, Lapp/flux/phone/AppAlerts$Entry;->incoming:Z

    .line 114
    if-eqz v12, :cond_10

    iget-boolean p1, v12, Lapp/flux/phone/AppAlerts$Entry;->declined:Z

    if-eqz p1, :cond_10

    move p1, v11

    goto :goto_7

    :cond_10
    move p1, v10

    :goto_7
    iput-boolean p1, v9, Lapp/flux/phone/AppAlerts$Entry;->declined:Z

    .line 115
    iget-object p1, v9, Lapp/flux/phone/AppAlerts$Entry;->answer:Landroid/app/PendingIntent;

    if-nez p1, :cond_13

    .line 116
    const-wide/16 v1, 0x0

    if-eqz v12, :cond_11

    iget-wide v3, v12, Lapp/flux/phone/AppAlerts$Entry;->connected:J

    cmp-long p1, v3, v1

    if-lez p1, :cond_11

    iget-wide v1, v12, Lapp/flux/phone/AppAlerts$Entry;->connected:J

    iput-wide v1, v9, Lapp/flux/phone/AppAlerts$Entry;->connected:J

    goto :goto_8

    .line 117
    :cond_11
    iget-object p1, v8, Landroid/app/Notification;->extras:Landroid/os/Bundle;

    const-string v3, "android.showChronometer"

    invoke-virtual {p1, v3}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_12

    .line 118
    iget-wide v3, v8, Landroid/app/Notification;->when:J

    cmp-long p1, v3, v1

    if-lez p1, :cond_12

    .line 119
    iget-wide v1, v8, Landroid/app/Notification;->when:J

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    cmp-long p1, v1, v3

    if-gtz p1, :cond_12

    iget-wide v1, v8, Landroid/app/Notification;->when:J

    iput-wide v1, v9, Lapp/flux/phone/AppAlerts$Entry;->connected:J

    goto :goto_8

    .line 120
    :cond_12
    iget-boolean p1, v9, Lapp/flux/phone/AppAlerts$Entry;->incoming:Z

    if-eqz p1, :cond_13

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    iput-wide v1, v9, Lapp/flux/phone/AppAlerts$Entry;->connected:J

    .line 122
    :cond_13
    :goto_8
    sget-object p1, Lapp/flux/phone/AppAlerts;->active:Ljava/util/Map;

    iget-object v1, v9, Lapp/flux/phone/AppAlerts$Entry;->key:Ljava/lang/String;

    invoke-interface {p1, v1, v9}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 123
    sget-object p1, Lapp/flux/phone/AppAlerts;->visible:Lapp/flux/phone/AppAlerts$Entry;

    if-eqz p1, :cond_14

    sget-object p1, Lapp/flux/phone/AppAlerts;->visible:Lapp/flux/phone/AppAlerts$Entry;

    if-eq p1, v12, :cond_14

    sget-object p1, Lapp/flux/phone/AppAlerts;->visible:Lapp/flux/phone/AppAlerts$Entry;

    iget-object p1, p1, Lapp/flux/phone/AppAlerts$Entry;->key:Ljava/lang/String;

    iget-object v1, v9, Lapp/flux/phone/AppAlerts$Entry;->key:Ljava/lang/String;

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_14

    iget-object p1, v9, Lapp/flux/phone/AppAlerts$Entry;->answer:Landroid/app/PendingIntent;

    if-nez p1, :cond_14

    return-void

    .line 125
    :cond_14
    sget-object p1, Lapp/flux/phone/AppAlerts;->visible:Lapp/flux/phone/AppAlerts$Entry;

    if-eqz p1, :cond_17

    .line 126
    iget-object p1, v9, Lapp/flux/phone/AppAlerts$Entry;->key:Ljava/lang/String;

    sget-object v1, Lapp/flux/phone/AppAlerts;->visible:Lapp/flux/phone/AppAlerts$Entry;

    iget-object v1, v1, Lapp/flux/phone/AppAlerts$Entry;->key:Ljava/lang/String;

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_17

    .line 127
    sget-object p1, Lapp/flux/phone/AppAlerts;->visible:Lapp/flux/phone/AppAlerts$Entry;

    iget-object p1, p1, Lapp/flux/phone/AppAlerts$Entry;->answer:Landroid/app/PendingIntent;

    if-nez p1, :cond_15

    move p1, v11

    goto :goto_9

    :cond_15
    move p1, v10

    :goto_9
    iget-object v1, v9, Lapp/flux/phone/AppAlerts$Entry;->answer:Landroid/app/PendingIntent;

    if-nez v1, :cond_16

    move v1, v11

    goto :goto_a

    :cond_16
    move v1, v10

    :goto_a
    if-ne p1, v1, :cond_17

    .line 124
    goto :goto_b

    :cond_17
    move v10, v11

    .line 128
    :goto_b
    sput-object v9, Lapp/flux/phone/AppAlerts;->visible:Lapp/flux/phone/AppAlerts$Entry;

    .line 129
    sget-object p1, Lapp/flux/phone/AppAlerts;->panel:Lapp/flux/phone/AppPanel;

    if-eqz p1, :cond_19

    .line 130
    if-nez v10, :cond_18

    .line 131
    if-eqz v12, :cond_18

    .line 132
    iget-object p1, v9, Lapp/flux/phone/AppAlerts$Entry;->micLabel:Ljava/lang/String;

    iget-object v1, v12, Lapp/flux/phone/AppAlerts$Entry;->micLabel:Ljava/lang/String;

    invoke-static {p1, v1}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_18

    .line 133
    iget-wide v1, v12, Lapp/flux/phone/AppAlerts$Entry;->connected:J

    iget-wide v3, v9, Lapp/flux/phone/AppAlerts$Entry;->connected:J

    cmp-long p1, v1, v3

    if-nez p1, :cond_18

    .line 134
    iget-object p1, v12, Lapp/flux/phone/AppAlerts$Entry;->name:Ljava/lang/String;

    iget-object v1, v9, Lapp/flux/phone/AppAlerts$Entry;->name:Ljava/lang/String;

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_19

    :cond_18
    sget-object p1, Lapp/flux/phone/AppAlerts;->panel:Lapp/flux/phone/AppPanel;

    invoke-virtual {p1}, Lapp/flux/phone/AppPanel;->render()V

    .line 135
    :cond_19
    if-eqz v10, :cond_1a

    .line 136
    sget-object p1, Lapp/flux/phone/AppAlerts;->mainThread:Landroid/os/Handler;

    .line 137
    new-instance v1, Lapp/flux/phone/AppAlerts$$ExternalSyntheticLambda1;

    invoke-direct {v1, p0, v9, v0}, Lapp/flux/phone/AppAlerts$$ExternalSyntheticLambda1;-><init>(Lapp/flux/phone/AppAlerts;Lapp/flux/phone/AppAlerts$Entry;Ljava/lang/String;)V

    .line 140
    nop

    .line 136
    const-wide/16 v2, 0x1c2

    invoke-virtual {p1, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 141
    :cond_1a
    return-void

    .line 90
    :cond_1b
    :goto_c
    invoke-virtual {p0, p1}, Lapp/flux/phone/AppAlerts;->remove(Landroid/service/notification/StatusBarNotification;)V

    .line 91
    return-void

    .line 74
    :cond_1c
    aget-object v4, v1, v3

    .line 75
    if-eqz v4, :cond_20

    .line 76
    iget-object v5, v4, Landroid/app/Notification$Action;->actionIntent:Landroid/app/PendingIntent;

    if-eqz v5, :cond_20

    .line 77
    iget-object v5, v4, Landroid/app/Notification$Action;->title:Ljava/lang/CharSequence;

    if-eqz v5, :cond_20

    .line 78
    iget-object v5, v4, Landroid/app/Notification$Action;->actionIntent:Landroid/app/PendingIntent;

    invoke-virtual {v5}, Landroid/app/PendingIntent;->getCreatorPackage()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v0, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_1d

    goto :goto_d

    .line 79
    :cond_1d
    iget-object v5, v4, Landroid/app/Notification$Action;->title:Ljava/lang/CharSequence;

    invoke-interface {v5}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Lapp/flux/phone/AppSource;->action(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 80
    const-string v6, "answer"

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_1e

    iget-object v6, v4, Landroid/app/Notification$Action;->actionIntent:Landroid/app/PendingIntent;

    iput-object v6, v9, Lapp/flux/phone/AppAlerts$Entry;->answer:Landroid/app/PendingIntent;

    .line 81
    :cond_1e
    const-string v6, "end"

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_1f

    iget-object v6, v4, Landroid/app/Notification$Action;->actionIntent:Landroid/app/PendingIntent;

    iput-object v6, v9, Lapp/flux/phone/AppAlerts$Entry;->end:Landroid/app/PendingIntent;

    .line 82
    :cond_1f
    const-string v6, "mute"

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_20

    .line 83
    iget-object v5, v4, Landroid/app/Notification$Action;->actionIntent:Landroid/app/PendingIntent;

    iput-object v5, v9, Lapp/flux/phone/AppAlerts$Entry;->mic:Landroid/app/PendingIntent;

    .line 84
    iget-object v4, v4, Landroid/app/Notification$Action;->title:Ljava/lang/CharSequence;

    invoke-interface {v4}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v4

    iput-object v4, v9, Lapp/flux/phone/AppAlerts$Entry;->micLabel:Ljava/lang/String;

    .line 74
    :cond_20
    :goto_d
    add-int/lit8 v3, v3, 0x1

    goto/16 :goto_0

    .line 62
    :cond_21
    :goto_e
    invoke-virtual {p0, p1}, Lapp/flux/phone/AppAlerts;->remove(Landroid/service/notification/StatusBarNotification;)V

    .line 63
    return-void

    .line 59
    :cond_22
    :goto_f
    return-void
.end method

.method public onNotificationRemoved(Landroid/service/notification/StatusBarNotification;)V
    .locals 0

    .line 175
    invoke-virtual {p0, p1}, Lapp/flux/phone/AppAlerts;->remove(Landroid/service/notification/StatusBarNotification;)V

    .line 176
    return-void
.end method

.method publish(Lapp/flux/phone/AppAlerts$Entry;)V
    .locals 8

    .line 144
    iget-object v0, p1, Lapp/flux/phone/AppAlerts$Entry;->pkg:Ljava/lang/String;

    invoke-static {p0, v0}, Lapp/flux/phone/Connect;->allowed(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    iget-object v0, p1, Lapp/flux/phone/AppAlerts$Entry;->pkg:Ljava/lang/String;

    invoke-static {p0, v0}, Lapp/flux/phone/Connect;->overlayAllowed(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_overlay_ok

    return-void

    .line 145
    :cond_overlay_ok
    iget-object v0, p1, Lapp/flux/phone/AppAlerts$Entry;->answer:Landroid/app/PendingIntent;

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eqz v0, :cond_1

    move v0, v2

    goto :goto_0

    :cond_1
    move v0, v1

    .line 146
    :goto_0
    invoke-static {p0}, Lapp/flux/phone/Line;->channels(Landroid/content/Context;)V

    .line 149
    nop

    .line 150
    nop

    .line 151
    new-instance v3, Landroid/content/Intent;

    const-class v4, Lapp/flux/phone/AppPanel;

    invoke-direct {v3, p0, v4}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 152
    const/high16 v4, 0x30000000

    invoke-virtual {v3, v4}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    move-result-object v3

    .line 153
    nop

    .line 148
    const/16 v4, 0x33b

    const/high16 v5, 0xc000000

    invoke-static {p0, v4, v3, v5}, Landroid/app/PendingIntent;->getActivity(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v3

    .line 147
    nop

    .line 155
    new-instance v5, Landroid/app/Notification$Builder;

    if-eqz v0, :cond_2

    const-string v6, "incoming"

    goto :goto_1

    :cond_2
    const-string v6, "active"

    :goto_1
    invoke-direct {v5, p0, v6}, Landroid/app/Notification$Builder;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    .line 156
    const-string v6, "call"

    invoke-virtual {v5, v6}, Landroid/app/Notification$Builder;->setCategory(Ljava/lang/String;)Landroid/app/Notification$Builder;

    move-result-object v5

    .line 157
    invoke-virtual {v5, v1}, Landroid/app/Notification$Builder;->setVisibility(I)Landroid/app/Notification$Builder;

    move-result-object v5

    .line 158
    const v6, 0x7f020001

    invoke-virtual {v5, v6}, Landroid/app/Notification$Builder;->setSmallIcon(I)Landroid/app/Notification$Builder;

    move-result-object v5

    .line 159
    iget-object v6, p1, Lapp/flux/phone/AppAlerts$Entry;->pkg:Ljava/lang/String;

    invoke-static {v6}, Lapp/flux/phone/AppSource;->label(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Landroid/app/Notification$Builder;->setContentTitle(Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;

    move-result-object v5

    .line 161
    if-eqz v0, :cond_3

    const-string v6, "Incoming call \u00b7 Open Flux controls"

    goto :goto_2

    :cond_3
    const-string v6, "App call \u00b7 Open Flux controls"

    .line 160
    :goto_2
    invoke-virtual {v5, v6}, Landroid/app/Notification$Builder;->setContentText(Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;

    move-result-object v5

    .line 162
    invoke-virtual {v5, v3}, Landroid/app/Notification$Builder;->setContentIntent(Landroid/app/PendingIntent;)Landroid/app/Notification$Builder;

    move-result-object v5

    .line 163
    invoke-virtual {v5, v2}, Landroid/app/Notification$Builder;->setOngoing(Z)Landroid/app/Notification$Builder;

    move-result-object v5

    .line 164
    invoke-virtual {v5, v2}, Landroid/app/Notification$Builder;->setOnlyAlertOnce(Z)Landroid/app/Notification$Builder;

    move-result-object v5

    .line 154
    nop

    .line 165
    if-eqz v0, :cond_4

    const-string v0, "phone"

    invoke-virtual {p0, v0, v1}, Lapp/flux/phone/AppAlerts;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v1, "appFull"

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_4

    invoke-static {p0}, Lapp/flux/phone/FluxCards;->useFullScreenForCall(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_4

    .line 166
    invoke-virtual {v5, v3, v2}, Landroid/app/Notification$Builder;->setFullScreenIntent(Landroid/app/PendingIntent;Z)Landroid/app/Notification$Builder;

    .line 167
    :cond_4
    iget-wide v0, p1, Lapp/flux/phone/AppAlerts$Entry;->connected:J

    const-wide/16 v6, 0x0

    cmp-long v0, v0, v6

    if-lez v0, :cond_5

    iget-wide v0, p1, Lapp/flux/phone/AppAlerts$Entry;->connected:J

    invoke-virtual {v5, v0, v1}, Landroid/app/Notification$Builder;->setWhen(J)Landroid/app/Notification$Builder;

    move-result-object p1

    invoke-virtual {p1, v2}, Landroid/app/Notification$Builder;->setUsesChronometer(Z)Landroid/app/Notification$Builder;

    .line 169
    :cond_5
    :try_start_0
    const-class p1, Landroid/app/NotificationManager;

    invoke-virtual {p0, p1}, Lapp/flux/phone/AppAlerts;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/app/NotificationManager;

    invoke-virtual {v5}, Landroid/app/Notification$Builder;->build()Landroid/app/Notification;

    move-result-object v0

    invoke-virtual {p1, v4, v0}, Landroid/app/NotificationManager;->notify(ILandroid/app/Notification;)V
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_3

    .line 170
    :catch_0
    move-exception p1

    :goto_3
    nop

    .line 172
    return-void
.end method

.method remove(Landroid/service/notification/StatusBarNotification;)V
    .locals 4

    .line 179
    sget-object v0, Lapp/flux/phone/AppAlerts;->active:Ljava/util/Map;

    invoke-virtual {p1}, Landroid/service/notification/StatusBarNotification;->getKey()Ljava/lang/String;

    move-result-object p1

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lapp/flux/phone/AppAlerts$Entry;

    .line 180
    if-nez p1, :cond_0

    return-void

    .line 181
    :cond_0
    sget-object v0, Lapp/flux/phone/AppAlerts;->mainThread:Landroid/os/Handler;

    .line 182
    new-instance v1, Lapp/flux/phone/AppAlerts$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0, p1}, Lapp/flux/phone/AppAlerts$$ExternalSyntheticLambda0;-><init>(Lapp/flux/phone/AppAlerts;Lapp/flux/phone/AppAlerts$Entry;)V

    .line 205
    nop

    .line 181
    const-wide/16 v2, 0x28a

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 206
    return-void
.end method
