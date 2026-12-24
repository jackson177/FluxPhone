.class public Lapp/flux/phone/Line;
.super Landroid/telecom/InCallService;
.source "Line.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lapp/flux/phone/Line$Modern;
    }
.end annotation


# static fields
.field static final ACTIVE:Ljava/lang/String; = "active"

.field static final INCOMING:Ljava/lang/String; = "incoming"

.field static counter:I

.field static ids:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Landroid/telecom/Call;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field static lines:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Landroid/telecom/Call;",
            ">;"
        }
    .end annotation
.end field

.field static mixed:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Landroid/telecom/Call;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field static service:Lapp/flux/phone/Line;

.field static ui:Lapp/flux/phone/Live;


# instance fields
.field activeEndpoint:Ljava/lang/Object;

.field basic:Z

.field cb:Landroid/telecom/Call$Callback;

.field final checks:Landroid/os/Handler;

.field private endpoints:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "*>;"
        }
    .end annotation
.end field

.field foregroundId:I

.field generation:I

.field lastId:I

.field lastShown:Landroid/telecom/Call;

.field muted:Ljava/lang/Boolean;

.field final recorder:Lapp/flux/phone/Recorder;

.field sensors:Lapp/flux/phone/CallMotion;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 14
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    sput-object v0, Lapp/flux/phone/Line;->lines:Ljava/util/ArrayList;

    .line 15
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lapp/flux/phone/Line;->ids:Ljava/util/Map;

    .line 16
    const/4 v0, 0x0

    sput v0, Lapp/flux/phone/Line;->counter:I

    .line 17
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lapp/flux/phone/Line;->mixed:Ljava/util/Map;

    .line 327
    return-void
.end method

.method public constructor <init>()V
    .locals 2

    .line 10
    invoke-direct {p0}, Landroid/telecom/InCallService;-><init>()V

    .line 11
    new-instance v0, Lapp/flux/phone/Recorder;

    invoke-direct {v0}, Lapp/flux/phone/Recorder;-><init>()V

    iput-object v0, p0, Lapp/flux/phone/Line;->recorder:Lapp/flux/phone/Recorder;

    .line 33
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lapp/flux/phone/Line;->endpoints:Ljava/util/List;

    .line 203
    nop

    .line 204
    new-instance v0, Lapp/flux/phone/Line$1;

    invoke-direct {v0, p0}, Lapp/flux/phone/Line$1;-><init>(Lapp/flux/phone/Line;)V

    iput-object v0, p0, Lapp/flux/phone/Line;->cb:Landroid/telecom/Call$Callback;

    .line 353
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lapp/flux/phone/Line;->checks:Landroid/os/Handler;

    .line 10
    return-void
.end method

.method static synthetic access$0(Lapp/flux/phone/Line;)Ljava/util/List;
    .locals 0

    .line 33
    iget-object p0, p0, Lapp/flux/phone/Line;->endpoints:Ljava/util/List;

    return-object p0
.end method

.method static channels(Landroid/content/Context;)V
    .locals 5

    .line 330
    const-class v0, Landroid/app/NotificationManager;

    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/app/NotificationManager;

    .line 331
    const-string v0, "incoming"

    invoke-virtual {p0, v0}, Landroid/app/NotificationManager;->getNotificationChannel(Ljava/lang/String;)Landroid/app/NotificationChannel;

    move-result-object v1

    const/4 v2, 0x0

    if-nez v1, :cond_0

    .line 333
    new-instance v1, Landroid/app/NotificationChannel;

    const-string v3, "Incoming calls"

    const/4 v4, 0x4

    invoke-direct {v1, v0, v3, v4}, Landroid/app/NotificationChannel;-><init>(Ljava/lang/String;Ljava/lang/CharSequence;I)V

    .line 332
    nop

    .line 334
    const-string v0, "Answer, decline or reply to a call"

    invoke-virtual {v1, v0}, Landroid/app/NotificationChannel;->setDescription(Ljava/lang/String;)V

    .line 335
    invoke-virtual {v1, v2, v2}, Landroid/app/NotificationChannel;->setSound(Landroid/net/Uri;Landroid/media/AudioAttributes;)V

    .line 336
    invoke-virtual {p0, v1}, Landroid/app/NotificationManager;->createNotificationChannel(Landroid/app/NotificationChannel;)V

    .line 338
    :cond_0
    const-string v0, "active"

    invoke-virtual {p0, v0}, Landroid/app/NotificationManager;->getNotificationChannel(Ljava/lang/String;)Landroid/app/NotificationChannel;

    move-result-object v1

    if-nez v1, :cond_1

    .line 340
    new-instance v1, Landroid/app/NotificationChannel;

    const-string v3, "Ongoing calls"

    const/4 v4, 0x3

    invoke-direct {v1, v0, v3, v4}, Landroid/app/NotificationChannel;-><init>(Ljava/lang/String;Ljava/lang/CharSequence;I)V

    .line 339
    nop

    .line 341
    const-string v0, "Show duration and call controls while connected"

    invoke-virtual {v1, v0}, Landroid/app/NotificationChannel;->setDescription(Ljava/lang/String;)V

    .line 342
    invoke-virtual {v1, v2, v2}, Landroid/app/NotificationChannel;->setSound(Landroid/net/Uri;Landroid/media/AudioAttributes;)V

    .line 343
    const/4 v0, 0x0

    invoke-virtual {v1, v0}, Landroid/app/NotificationChannel;->setShowBadge(Z)V

    .line 344
    invoke-virtual {p0, v1}, Landroid/app/NotificationManager;->createNotificationChannel(Landroid/app/NotificationChannel;)V

    .line 346
    :cond_1
    return-void
.end method

.method static control(Landroid/content/Context;ILjava/lang/String;Landroid/app/PendingIntent;)Landroid/app/Notification$Action;
    .locals 1

    .line 369
    new-instance v0, Landroid/app/Notification$Action$Builder;

    .line 370
    invoke-static {p0, p1}, Landroid/graphics/drawable/Icon;->createWithResource(Landroid/content/Context;I)Landroid/graphics/drawable/Icon;

    move-result-object p0

    .line 369
    invoke-direct {v0, p0, p2, p3}, Landroid/app/Notification$Action$Builder;-><init>(Landroid/graphics/drawable/Icon;Ljava/lang/CharSequence;Landroid/app/PendingIntent;)V

    .line 371
    invoke-virtual {v0}, Landroid/app/Notification$Action$Builder;->build()Landroid/app/Notification$Action;

    move-result-object p0

    .line 369
    return-object p0
.end method

.method static main()Landroid/telecom/Call;
    .locals 5

    .line 170
    nop

    .line 171
    sget-object v0, Lapp/flux/phone/Line;->lines:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const/4 v1, 0x0

    :cond_0
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-nez v2, :cond_1

    .line 176
    return-object v1

    .line 171
    :cond_1
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/telecom/Call;

    .line 172
    invoke-virtual {v2}, Landroid/telecom/Call;->getParent()Landroid/telecom/Call;

    move-result-object v3

    if-nez v3, :cond_0

    invoke-static {v2}, Lapp/flux/phone/Line;->state(Landroid/telecom/Call;)I

    move-result v3

    const/4 v4, 0x7

    if-ne v3, v4, :cond_2

    goto :goto_0

    .line 173
    :cond_2
    invoke-static {v2}, Lapp/flux/phone/Line;->state(Landroid/telecom/Call;)I

    move-result v3

    const/4 v4, 0x2

    if-ne v3, v4, :cond_3

    return-object v2

    .line 174
    :cond_3
    if-eqz v1, :cond_4

    invoke-static {v2}, Lapp/flux/phone/Line;->state(Landroid/telecom/Call;)I

    move-result v3

    const/4 v4, 0x3

    if-eq v3, v4, :cond_0

    :cond_4
    move-object v1, v2

    goto :goto_0
.end method

.method static name(Landroid/telecom/Call;)Ljava/lang/String;
    .locals 2

    .line 190
    invoke-static {p0}, Lapp/flux/phone/Connect;->source(Landroid/telecom/Call;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 191
    invoke-virtual {p0}, Landroid/telecom/Call;->getDetails()Landroid/telecom/Call$Details;

    move-result-object v0

    invoke-virtual {v0}, Landroid/telecom/Call$Details;->getContactDisplayName()Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    .line 192
    :cond_0
    invoke-virtual {p0}, Landroid/telecom/Call;->getDetails()Landroid/telecom/Call$Details;

    move-result-object v0

    invoke-virtual {v0}, Landroid/telecom/Call$Details;->getCallerDisplayName()Ljava/lang/String;

    move-result-object v0

    .line 189
    :goto_0
    nop

    .line 193
    if-nez v0, :cond_2

    .line 195
    invoke-static {p0}, Lapp/flux/phone/Connect;->source(Landroid/telecom/Call;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 196
    invoke-virtual {p0}, Landroid/telecom/Call;->getDetails()Landroid/telecom/Call$Details;

    move-result-object v0

    invoke-virtual {v0}, Landroid/telecom/Call$Details;->getCallerDisplayName()Ljava/lang/String;

    move-result-object v0

    goto :goto_1

    .line 197
    :cond_1
    invoke-virtual {p0}, Landroid/telecom/Call;->getDetails()Landroid/telecom/Call$Details;

    move-result-object v0

    invoke-virtual {v0}, Landroid/telecom/Call$Details;->getContactDisplayName()Ljava/lang/String;

    move-result-object v0

    .line 194
    :goto_1
    nop

    .line 198
    :cond_2
    if-eqz v0, :cond_3

    invoke-interface {v0}, Ljava/lang/CharSequence;->length()I

    move-result v1

    if-lez v1, :cond_3

    .line 199
    invoke-interface {v0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p0

    goto :goto_2

    .line 200
    :cond_3
    invoke-static {p0}, Lapp/flux/phone/Line;->number(Landroid/telecom/Call;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_4

    const-string p0, "Private number"

    goto :goto_2

    :cond_4
    invoke-static {p0}, Lapp/flux/phone/Line;->number(Landroid/telecom/Call;)Ljava/lang/String;

    move-result-object p0

    .line 198
    :goto_2
    return-object p0
.end method

.method static number(Landroid/telecom/Call;)Ljava/lang/String;
    .locals 4

    .line 180
    invoke-virtual {p0}, Landroid/telecom/Call;->getDetails()Landroid/telecom/Call$Details;

    move-result-object v0

    invoke-virtual {v0}, Landroid/telecom/Call$Details;->getHandle()Landroid/net/Uri;

    move-result-object v0

    .line 181
    invoke-static {p0}, Lapp/flux/phone/Connect;->source(Landroid/telecom/Call;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    const-string v2, ""

    if-nez v1, :cond_1

    if-eqz v0, :cond_0

    const-string v1, "tel"

    invoke-virtual {v0}, Landroid/net/Uri;->getScheme()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1

    :cond_0
    return-object v2

    .line 182
    :cond_1
    if-eqz v0, :cond_3

    .line 183
    invoke-virtual {p0}, Landroid/telecom/Call;->getDetails()Landroid/telecom/Call$Details;

    move-result-object p0

    invoke-virtual {p0}, Landroid/telecom/Call$Details;->getHandlePresentation()I

    move-result p0

    const/4 v1, 0x1

    if-eq p0, v1, :cond_2

    goto :goto_0

    .line 185
    :cond_2
    invoke-virtual {v0}, Landroid/net/Uri;->getSchemeSpecificPart()Ljava/lang/String;

    move-result-object v2

    goto :goto_1

    .line 184
    :cond_3
    :goto_0
    nop

    .line 182
    :goto_1
    return-object v2
.end method

.method static shapeFor(Landroid/telecom/Call;Landroid/content/SharedPreferences;)I
    .locals 4

    .line 20
    const-string v0, "shape"

    const/4 v1, 0x0

    invoke-interface {p1, v0, v1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    const-string v1, "incomingShape"

    invoke-interface {p1, v1, v0}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    .line 21
    const/4 v1, 0x6

    if-eq v0, v1, :cond_0

    return v0

    .line 22
    :cond_0
    sget-object v0, Lapp/flux/phone/Line;->mixed:Ljava/util/Map;

    invoke-interface {v0, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    .line 23
    if-eqz v0, :cond_1

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    return p0

    .line 26
    :cond_1
    const/4 v0, -0x1

    const-string v1, "previousShape"

    invoke-interface {p1, v1, v0}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    .line 27
    invoke-static {}, Ljava/util/concurrent/ThreadLocalRandom;->current()Ljava/util/concurrent/ThreadLocalRandom;

    move-result-object v2

    const/16 v3, 0x2a

    invoke-virtual {v2, v3}, Ljava/util/concurrent/ThreadLocalRandom;->nextInt(I)I

    move-result v2

    .line 25
    invoke-static {v0, v2}, Lapp/flux/phone/Ring;->nextShape(II)I

    move-result v0

    .line 24
    nop

    .line 28
    sget-object v2, Lapp/flux/phone/Line;->mixed:Ljava/util/Map;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {v2, p0, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 29
    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0, v1, v0}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 30
    return v0
.end method

.method static state(Landroid/telecom/Call;)I
    .locals 0

    .line 166
    invoke-virtual {p0}, Landroid/telecom/Call;->getDetails()Landroid/telecom/Call$Details;

    move-result-object p0

    invoke-virtual {p0}, Landroid/telecom/Call$Details;->getState()I

    move-result p0

    return p0
.end method


# virtual methods
.method bluetoothAvailable()Z
    .locals 2

    .line 48
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x22

    if-lt v0, v1, :cond_0

    invoke-static {p0}, Lapp/flux/phone/Line$Modern;->bluetooth(Lapp/flux/phone/Line;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method command(Landroid/telecom/Call;Ljava/lang/String;)Landroid/app/PendingIntent;
    .locals 5

    .line 300
    const-string v0, "answer"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/high16 v1, 0xc000000

    const-string v2, "id"

    if-nez v0, :cond_1

    const-string v0, "message"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 307
    :cond_0
    nop

    .line 308
    sget-object v0, Lapp/flux/phone/Line;->ids:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    .line 309
    new-instance v3, Landroid/content/Intent;

    const-class v4, Lapp/flux/phone/Action;

    invoke-direct {v3, p0, v4}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {v3, p2}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object p2

    sget-object v3, Lapp/flux/phone/Line;->ids:Ljava/util/Map;

    invoke-interface {v3, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/io/Serializable;

    invoke-virtual {p2, v2, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/io/Serializable;)Landroid/content/Intent;

    move-result-object p1

    .line 310
    nop

    .line 306
    invoke-static {p0, v0, p1, v1}, Landroid/app/PendingIntent;->getBroadcast(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object p1

    return-object p1

    .line 302
    :cond_1
    :goto_0
    nop

    .line 303
    sget-object v0, Lapp/flux/phone/Line;->ids:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    .line 304
    invoke-virtual {p0}, Lapp/flux/phone/Line;->intent()Landroid/content/Intent;

    move-result-object v3

    invoke-virtual {v3, p2}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object p2

    sget-object v3, Lapp/flux/phone/Line;->ids:Ljava/util/Map;

    invoke-interface {v3, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/io/Serializable;

    invoke-virtual {p2, v2, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/io/Serializable;)Landroid/content/Intent;

    move-result-object p1

    .line 305
    nop

    .line 301
    invoke-static {p0, v0, p1, v1}, Landroid/app/PendingIntent;->getActivity(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object p1

    return-object p1
.end method

.method currentRoute(I)I
    .locals 2

    .line 52
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x22

    if-lt v0, v1, :cond_0

    iget-object v0, p0, Lapp/flux/phone/Line;->activeEndpoint:Ljava/lang/Object;

    if-eqz v0, :cond_0

    .line 53
    iget-object v0, p0, Lapp/flux/phone/Line;->activeEndpoint:Ljava/lang/Object;

    invoke-static {v0, p1}, Lapp/flux/phone/Line$Modern;->route(Ljava/lang/Object;I)I

    move-result p1

    goto :goto_0

    .line 54
    :cond_0
    nop

    .line 52
    :goto_0
    return p1
.end method

.method diagnostics(Ljava/lang/String;)V
    .locals 3

    .line 363
    const-string v0, "phone"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Lapp/flux/phone/Line;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    .line 364
    const-string v1, ""

    const-string v2, "callAlertStatus"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_0

    .line 365
    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0, v2, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 366
    :cond_0
    return-void
.end method

.method fallback(Landroid/app/NotificationManager;Landroid/telecom/Call;IZZZ)V
    .locals 6

    .line 376
    invoke-virtual {p0}, Lapp/flux/phone/Line;->releaseAlert()V

    .line 377
    const/4 v0, 0x1

    iput-boolean v0, p0, Lapp/flux/phone/Line;->basic:Z

    .line 380
    invoke-virtual {p0}, Lapp/flux/phone/Line;->intent()Landroid/content/Intent;

    move-result-object v1

    .line 379
    const/4 v2, 0x0

    const/high16 v3, 0xc000000

    invoke-static {p0, v2, v1, v3}, Landroid/app/PendingIntent;->getActivity(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v1

    .line 378
    nop

    .line 382
    new-instance v3, Landroid/app/Notification$Builder;

    if-eqz p4, :cond_0

    const-string v4, "incoming"

    goto :goto_0

    :cond_0
    const-string v4, "active"

    :goto_0
    invoke-direct {v3, p0, v4}, Landroid/app/Notification$Builder;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    .line 383
    const v4, 0x7f020001

    invoke-virtual {v3, v4}, Landroid/app/Notification$Builder;->setSmallIcon(I)Landroid/app/Notification$Builder;

    move-result-object v3

    .line 384
    const-string v4, "call"

    invoke-virtual {v3, v4}, Landroid/app/Notification$Builder;->setCategory(Ljava/lang/String;)Landroid/app/Notification$Builder;

    move-result-object v3

    .line 385
    invoke-virtual {v3, v2}, Landroid/app/Notification$Builder;->setVisibility(I)Landroid/app/Notification$Builder;

    move-result-object v3

    .line 386
    invoke-virtual {v3, v1}, Landroid/app/Notification$Builder;->setContentIntent(Landroid/app/PendingIntent;)Landroid/app/Notification$Builder;

    move-result-object v3

    .line 387
    invoke-static {p2}, Lapp/flux/phone/Line;->name(Landroid/telecom/Call;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/app/Notification$Builder;->setContentTitle(Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;

    move-result-object v3

    .line 388
    invoke-virtual {v3, v0}, Landroid/app/Notification$Builder;->setOnlyAlertOnce(Z)Landroid/app/Notification$Builder;

    move-result-object v3

    .line 389
    invoke-virtual {v3, v0}, Landroid/app/Notification$Builder;->setOngoing(Z)Landroid/app/Notification$Builder;

    move-result-object v3

    .line 391
    if-eqz p4, :cond_1

    .line 392
    const-string v4, "Incoming call"

    goto :goto_1

    .line 393
    :cond_1
    if-eqz p5, :cond_2

    .line 394
    const-string v4, "Ongoing call"

    goto :goto_1

    .line 395
    :cond_2
    invoke-static {p2}, Lapp/flux/phone/Line;->state(Landroid/telecom/Call;)I

    move-result v4

    const/4 v5, 0x3

    if-ne v4, v5, :cond_3

    const-string v4, "On hold"

    goto :goto_1

    :cond_3
    const-string v4, "Calling\u2026"

    .line 390
    :goto_1
    invoke-virtual {v3, v4}, Landroid/app/Notification$Builder;->setContentText(Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;

    move-result-object v3

    .line 381
    nop

    .line 396
    const v4, 0x108001d

    if-eqz p4, :cond_7

    .line 397
    const-string p4, "decline"

    invoke-virtual {p0, p2, p4}, Lapp/flux/phone/Line;->command(Landroid/telecom/Call;Ljava/lang/String;)Landroid/app/PendingIntent;

    move-result-object p4

    const-string p5, "Decline"

    invoke-static {p0, v4, p5, p4}, Lapp/flux/phone/Line;->control(Landroid/content/Context;ILjava/lang/String;Landroid/app/PendingIntent;)Landroid/app/Notification$Action;

    move-result-object p4

    invoke-virtual {v3, p4}, Landroid/app/Notification$Builder;->addAction(Landroid/app/Notification$Action;)Landroid/app/Notification$Builder;

    .line 398
    invoke-static {p2}, Lapp/flux/phone/Connect;->source(Landroid/telecom/Call;)Ljava/lang/String;

    move-result-object p4

    invoke-virtual {p4}, Ljava/lang/String;->isEmpty()Z

    move-result p4

    if-eqz p4, :cond_4

    invoke-static {p2}, Lapp/flux/phone/Line;->number(Landroid/telecom/Call;)Ljava/lang/String;

    move-result-object p4

    invoke-virtual {p4}, Ljava/lang/String;->isEmpty()Z

    move-result p4

    if-nez p4, :cond_4

    move v2, v0

    .line 399
    :cond_4
    nop

    .line 401
    nop

    .line 402
    nop

    .line 403
    if-eqz v2, :cond_5

    const-string p4, "Message"

    goto :goto_2

    :cond_5
    const-string p4, "Silence"

    .line 404
    :goto_2
    if-eqz v2, :cond_6

    const-string p5, "message"

    goto :goto_3

    :cond_6
    const-string p5, "silence"

    :goto_3
    invoke-virtual {p0, p2, p5}, Lapp/flux/phone/Line;->command(Landroid/telecom/Call;Ljava/lang/String;)Landroid/app/PendingIntent;

    move-result-object p5

    .line 400
    const v2, 0x1080029

    invoke-static {p0, v2, p4, p5}, Lapp/flux/phone/Line;->control(Landroid/content/Context;ILjava/lang/String;Landroid/app/PendingIntent;)Landroid/app/Notification$Action;

    move-result-object p4

    .line 399
    invoke-virtual {v3, p4}, Landroid/app/Notification$Builder;->addAction(Landroid/app/Notification$Action;)Landroid/app/Notification$Builder;

    .line 405
    nop

    .line 406
    const-string p4, "answer"

    invoke-virtual {p0, p2, p4}, Lapp/flux/phone/Line;->command(Landroid/telecom/Call;Ljava/lang/String;)Landroid/app/PendingIntent;

    move-result-object p2

    const p4, 0x108008d

    const-string p5, "Answer"

    invoke-static {p0, p4, p5, p2}, Lapp/flux/phone/Line;->control(Landroid/content/Context;ILjava/lang/String;Landroid/app/PendingIntent;)Landroid/app/Notification$Action;

    move-result-object p2

    .line 405
    invoke-virtual {v3, p2}, Landroid/app/Notification$Builder;->addAction(Landroid/app/Notification$Action;)Landroid/app/Notification$Builder;

    .line 407
    if-eqz p6, :cond_b

    invoke-virtual {v3, v1, v0}, Landroid/app/Notification$Builder;->setFullScreenIntent(Landroid/app/PendingIntent;Z)Landroid/app/Notification$Builder;

    .line 408
    goto :goto_5

    .line 409
    :cond_7
    if-eqz p5, :cond_a

    .line 410
    invoke-virtual {p2}, Landroid/telecom/Call;->getDetails()Landroid/telecom/Call$Details;

    move-result-object p4

    invoke-virtual {p4}, Landroid/telecom/Call$Details;->getConnectTimeMillis()J

    move-result-wide p4

    .line 411
    const-wide/16 v1, 0x0

    cmp-long p6, p4, v1

    if-lez p6, :cond_8

    invoke-virtual {v3, p4, p5}, Landroid/app/Notification$Builder;->setWhen(J)Landroid/app/Notification$Builder;

    move-result-object p4

    invoke-virtual {p4, v0}, Landroid/app/Notification$Builder;->setUsesChronometer(Z)Landroid/app/Notification$Builder;

    move-result-object p4

    invoke-virtual {p4, v0}, Landroid/app/Notification$Builder;->setShowWhen(Z)Landroid/app/Notification$Builder;

    .line 412
    :cond_8
    sget-object p4, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    iget-object p5, p0, Lapp/flux/phone/Line;->muted:Ljava/lang/Boolean;

    invoke-virtual {p4, p5}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result p4

    .line 413
    nop

    .line 415
    nop

    .line 416
    nop

    .line 417
    invoke-static {p4}, Lapp/flux/phone/CallAlerts;->audioAction(Z)Ljava/lang/String;

    move-result-object p5

    .line 418
    if-eqz p4, :cond_9

    const-string p4, "unmute"

    goto :goto_4

    :cond_9
    const-string p4, "mute"

    :goto_4
    invoke-virtual {p0, p2, p4}, Lapp/flux/phone/Line;->command(Landroid/telecom/Call;Ljava/lang/String;)Landroid/app/PendingIntent;

    move-result-object p4

    .line 414
    const p6, 0x10800a4

    invoke-static {p0, p6, p5, p4}, Lapp/flux/phone/Line;->control(Landroid/content/Context;ILjava/lang/String;Landroid/app/PendingIntent;)Landroid/app/Notification$Action;

    move-result-object p4

    .line 413
    invoke-virtual {v3, p4}, Landroid/app/Notification$Builder;->addAction(Landroid/app/Notification$Action;)Landroid/app/Notification$Builder;

    .line 420
    :cond_a
    const-string p4, "end"

    invoke-virtual {p0, p2, p4}, Lapp/flux/phone/Line;->command(Landroid/telecom/Call;Ljava/lang/String;)Landroid/app/PendingIntent;

    move-result-object p2

    const-string p4, "End call"

    invoke-static {p0, v4, p4, p2}, Lapp/flux/phone/Line;->control(Landroid/content/Context;ILjava/lang/String;Landroid/app/PendingIntent;)Landroid/app/Notification$Action;

    move-result-object p2

    invoke-virtual {v3, p2}, Landroid/app/Notification$Builder;->addAction(Landroid/app/Notification$Action;)Landroid/app/Notification$Builder;

    .line 422
    :cond_b
    :goto_5
    invoke-virtual {v3}, Landroid/app/Notification$Builder;->build()Landroid/app/Notification;

    move-result-object p2

    invoke-virtual {p1, p3, p2}, Landroid/app/NotificationManager;->notify(ILandroid/app/Notification;)V

    .line 423
    return-void
.end method

.method intent()Landroid/content/Intent;
    .locals 2

    .line 288
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lapp/flux/phone/Live;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 289
    const/high16 v1, 0x30000000

    invoke-virtual {v0, v1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    move-result-object v0

    .line 288
    return-object v0
.end method

.method synthetic lambda$0$app-flux-phone-Line(Landroid/app/NotificationManager;Landroid/telecom/Call;IZZ)V
    .locals 0

    .line 449
    invoke-virtual/range {p0 .. p5}, Lapp/flux/phone/Line;->verifyAlert(Landroid/app/NotificationManager;Landroid/telecom/Call;IZZ)V

    return-void
.end method

.method synthetic lambda$1$app-flux-phone-Line(Landroid/app/NotificationManager;Landroid/telecom/Call;IZZ)V
    .locals 0

    .line 578
    invoke-virtual/range {p0 .. p5}, Lapp/flux/phone/Line;->verifyAlert(Landroid/app/NotificationManager;Landroid/telecom/Call;IZZ)V

    return-void
.end method

.method synthetic lambda$2$app-flux-phone-Line(Landroid/app/NotificationManager;Landroid/telecom/Call;IZ)V
    .locals 6

    .line 592
    const/4 v5, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move v3, p3

    move v4, p4

    invoke-virtual/range {v0 .. v5}, Lapp/flux/phone/Line;->verifyAlert(Landroid/app/NotificationManager;Landroid/telecom/Call;IZZ)V

    return-void
.end method

.method synthetic lambda$3$app-flux-phone-Line(I)V
    .locals 0

    .line 615
    invoke-virtual {p0, p1}, Lapp/flux/phone/Line;->legacy(I)V

    return-void
.end method

.method synthetic lambda$4$app-flux-phone-Line(Landroid/bluetooth/BluetoothDevice;)V
    .locals 0

    .line 629
    invoke-virtual {p0, p1}, Lapp/flux/phone/Line;->requestBluetoothAudio(Landroid/bluetooth/BluetoothDevice;)V

    return-void
.end method

.method synthetic lambda$5$app-flux-phone-Line()V
    .locals 1

    .line 637
    const/4 v0, 0x2

    invoke-virtual {p0, v0}, Lapp/flux/phone/Line;->legacy(I)V

    return-void
.end method

.method legacy(I)V
    .locals 1

    const/4 v0, 0x1

    if-eq p1, v0, :cond_focus_leg

    const/16 v0, 0x8

    if-ne p1, v0, :cond_skip_leg

    :cond_focus_leg
    invoke-static {p0}, Lapp/flux/phone/CallFocus;->hold(Landroid/content/Context;)V

    :cond_skip_leg
    .line 68
    :try_start_0
    invoke-virtual {p0, p1}, Lapp/flux/phone/Line;->setAudioRoute(I)V
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    .line 69
    goto :goto_0

    :catch_0
    move-exception p1

    .line 70
    sget-object p1, Lapp/flux/phone/Line;->ui:Lapp/flux/phone/Live;

    if-eqz p1, :cond_0

    sget-object p1, Lapp/flux/phone/Line;->ui:Lapp/flux/phone/Live;

    const-string v0, "Couldn\u2019t switch audio"

    invoke-virtual {p1, v0}, Lapp/flux/phone/Live;->toast(Ljava/lang/String;)V

    .line 72
    :cond_0
    :goto_0
    return-void
.end method

.method public onAvailableCallEndpointsChanged(Ljava/util/List;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Landroid/telecom/CallEndpoint;",
            ">;)V"
        }
    .end annotation

    .line 36
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0, p1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    iput-object v0, p0, Lapp/flux/phone/Line;->endpoints:Ljava/util/List;

    .line 37
    sget-object p1, Lapp/flux/phone/Line;->ui:Lapp/flux/phone/Live;

    if-eqz p1, :cond_0

    sget-object p1, Lapp/flux/phone/Line;->service:Lapp/flux/phone/Line;

    if-ne p1, p0, :cond_0

    sget-object p1, Lapp/flux/phone/Line;->ui:Lapp/flux/phone/Live;

    invoke-virtual {p1}, Lapp/flux/phone/Live;->routesChanged()V

    .line 38
    :cond_0
    return-void
.end method

.method public onBringToForeground(Z)V
    .locals 0

    .line 271
    invoke-virtual {p0}, Lapp/flux/phone/Line;->show()V

    .line 272
    return-void
.end method

.method public onCallAdded(Landroid/telecom/Call;)V
    .locals 7

    .line 227
    invoke-super {p0, p1}, Landroid/telecom/InCallService;->onCallAdded(Landroid/telecom/Call;)V

    .line 228
    invoke-static {p0, p1}, Lapp/flux/phone/Connect;->accept(Landroid/content/Context;Landroid/telecom/Call;)Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 229
    :cond_0
    sput-object p0, Lapp/flux/phone/Line;->service:Lapp/flux/phone/Line;

    .line 230
    sget-object v0, Lapp/flux/phone/Line;->lines:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    invoke-static {p0, p1}, Lapp/flux/phone/CallFocus;->holdIfCellular(Landroid/content/Context;Landroid/telecom/Call;)V

    .line 231
    invoke-static {p1}, Lapp/flux/phone/Connect;->source(Landroid/telecom/Call;)Ljava/lang/String;

    move-result-object v0

    .line 232
    invoke-static {p0, v0}, Lapp/flux/phone/AppAlerts;->dismissShared(Landroid/content/Context;Ljava/lang/String;)V

    .line 233
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    const/4 v2, 0x0

    const-string v3, "phone"

    if-nez v1, :cond_1

    .line 234
    invoke-virtual {p0, v3, v2}, Lapp/flux/phone/Line;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v1

    .line 235
    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    .line 236
    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "shared."

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v5

    invoke-interface {v1, v4, v5, v6}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    .line 237
    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 238
    :cond_1
    sget-object v1, Lapp/flux/phone/Line;->ids:Ljava/util/Map;

    sget v4, Lapp/flux/phone/Line;->counter:I

    const/4 v5, 0x1

    add-int/2addr v4, v5

    sput v4, Lapp/flux/phone/Line;->counter:I

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-interface {v1, p1, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 239
    iget-object v1, p0, Lapp/flux/phone/Line;->cb:Landroid/telecom/Call$Callback;

    invoke-virtual {p1, v1}, Landroid/telecom/Call;->registerCallback(Landroid/telecom/Call$Callback;)V

    .line 240
    invoke-virtual {p0, v5}, Lapp/flux/phone/Line;->update(Z)V

    .line 242
    invoke-static {p1}, Lapp/flux/phone/Line;->state(Landroid/telecom/Call;)I

    move-result p1

    const/4 v1, 0x2

    if-ne p1, v1, :cond_2

    .line 243
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_3

    invoke-virtual {p0, v3, v2}, Lapp/flux/phone/Line;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p1

    const-string v0, "appFull"

    invoke-interface {p1, v0, v5}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p1

    if-eqz p1, :cond_3

    :cond_2
    invoke-virtual {p0}, Lapp/flux/phone/Line;->show()V

    .line 244
    :cond_3
    return-void
.end method

.method public onCallAudioStateChanged(Landroid/telecom/CallAudioState;)V
    .locals 2

    .line 262
    sget-object v0, Lapp/flux/phone/Line;->ui:Lapp/flux/phone/Live;

    if-eqz v0, :cond_0

    sget-object v0, Lapp/flux/phone/Line;->ui:Lapp/flux/phone/Live;

    invoke-virtual {v0, p1}, Lapp/flux/phone/Live;->audioChanged(Landroid/telecom/CallAudioState;)V

    .line 263
    :cond_0
    if-eqz p1, :cond_2

    invoke-virtual {p1}, Landroid/telecom/CallAudioState;->getRoute()I

    move-result v0

    const/4 v1, 0x1

    if-eq v0, v1, :cond_pause_bt

    const/16 v1, 0x8

    if-ne v0, v1, :cond_skip_bt

    :cond_pause_bt
    invoke-static {p0}, Lapp/flux/phone/CallFocus;->check(Landroid/content/Context;)V

    :cond_skip_bt
    iget-object v0, p0, Lapp/flux/phone/Line;->muted:Ljava/lang/Boolean;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lapp/flux/phone/Line;->muted:Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    invoke-virtual {p1}, Landroid/telecom/CallAudioState;->isMuted()Z

    move-result v1

    if-eq v0, v1, :cond_2

    .line 264
    :cond_1
    invoke-virtual {p1}, Landroid/telecom/CallAudioState;->isMuted()Z

    move-result p1

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    iput-object p1, p0, Lapp/flux/phone/Line;->muted:Ljava/lang/Boolean;

    .line 265
    invoke-static {}, Lapp/flux/phone/Line;->main()Landroid/telecom/Call;

    move-result-object p1

    .line 266
    if-eqz p1, :cond_2

    invoke-static {p1}, Lapp/flux/phone/Line;->state(Landroid/telecom/Call;)I

    move-result v0

    const/4 v1, 0x4

    if-ne v0, v1, :cond_2

    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Lapp/flux/phone/Line;->postCall(Landroid/telecom/Call;Z)V

    .line 268
    :cond_2
    return-void
.end method

.method public onCallEndpointChanged(Landroid/telecom/CallEndpoint;)V
    .locals 2

    .line 43
    iput-object p1, p0, Lapp/flux/phone/Line;->activeEndpoint:Ljava/lang/Object;

    if-eqz p1, :cond_skip_ep

    invoke-virtual {p1}, Landroid/telecom/CallEndpoint;->getEndpointType()I

    move-result v0

    const/4 v1, 0x1

    if-eq v0, v1, :cond_pause_ep

    const/4 v1, 0x4

    if-ne v0, v1, :cond_skip_ep

    :cond_pause_ep
    invoke-static {p0}, Lapp/flux/phone/CallFocus;->check(Landroid/content/Context;)V

    :cond_skip_ep
    .line 44
    sget-object p1, Lapp/flux/phone/Line;->ui:Lapp/flux/phone/Live;

    if-eqz p1, :cond_0

    sget-object p1, Lapp/flux/phone/Line;->service:Lapp/flux/phone/Line;

    if-ne p1, p0, :cond_0

    sget-object p1, Lapp/flux/phone/Line;->ui:Lapp/flux/phone/Live;

    invoke-virtual {p1}, Lapp/flux/phone/Live;->routesChanged()V

    .line 45
    :cond_0
    return-void
.end method

.method public onCallRemoved(Landroid/telecom/Call;)V
    .locals 1

    .line 247
    sget-object v0, Lapp/flux/phone/Line;->lines:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 248
    invoke-super {p0, p1}, Landroid/telecom/InCallService;->onCallRemoved(Landroid/telecom/Call;)V

    .line 249
    return-void

    .line 251
    :cond_0
    invoke-static {p0, p1}, Lapp/flux/phone/Connect;->remember(Landroid/content/Context;Landroid/telecom/Call;)V

    .line 252
    iget-object v0, p0, Lapp/flux/phone/Line;->cb:Landroid/telecom/Call$Callback;

    invoke-virtual {p1, v0}, Landroid/telecom/Call;->unregisterCallback(Landroid/telecom/Call$Callback;)V

    .line 253
    sget-object v0, Lapp/flux/phone/Line;->lines:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_keep_focus

    invoke-static {p0}, Lapp/flux/phone/CallFocus;->release(Landroid/content/Context;)V

    :cond_keep_focus

    .line 254
    sget-object v0, Lapp/flux/phone/Line;->ids:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 255
    sget-object v0, Lapp/flux/phone/Line;->mixed:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 256
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lapp/flux/phone/Line;->update(Z)V

    .line 257
    sget-object v0, Lapp/flux/phone/Main;->foreground:Lapp/flux/phone/Main;

    if-eqz v0, :cond_1

    sget-object v0, Lapp/flux/phone/Main;->foreground:Lapp/flux/phone/Main;

    invoke-virtual {v0}, Lapp/flux/phone/Main;->load()V

    .line 258
    :cond_1
    invoke-super {p0, p1}, Landroid/telecom/InCallService;->onCallRemoved(Landroid/telecom/Call;)V

    .line 259
    return-void
.end method

.method public onDestroy()V
    .locals 3

    .line 275
    iget-object v0, p0, Lapp/flux/phone/Line;->recorder:Lapp/flux/phone/Recorder;

    invoke-virtual {v0, p0}, Lapp/flux/phone/Recorder;->stop(Landroid/content/Context;)V

    invoke-static {p0}, Lapp/flux/phone/CallFocus;->release(Landroid/content/Context;)V

    .line 276
    sget-object v0, Lapp/flux/phone/Line;->service:Lapp/flux/phone/Line;

    if-ne v0, p0, :cond_1

    .line 277
    sget-object v0, Lapp/flux/phone/Line;->lines:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-nez v1, :cond_0

    .line 278
    sget-object v0, Lapp/flux/phone/Line;->lines:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    .line 279
    sget-object v0, Lapp/flux/phone/Line;->ids:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    .line 280
    sget-object v0, Lapp/flux/phone/Line;->mixed:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    .line 281
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lapp/flux/phone/Line;->update(Z)V

    .line 282
    const/4 v0, 0x0

    sput-object v0, Lapp/flux/phone/Line;->service:Lapp/flux/phone/Line;

    goto :goto_1

    .line 277
    :cond_0
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/telecom/Call;

    iget-object v2, p0, Lapp/flux/phone/Line;->cb:Landroid/telecom/Call$Callback;

    invoke-virtual {v1, v2}, Landroid/telecom/Call;->unregisterCallback(Landroid/telecom/Call$Callback;)V

    goto :goto_0

    .line 284
    :cond_1
    :goto_1
    invoke-super {p0}, Landroid/telecom/InCallService;->onDestroy()V

    .line 285
    return-void
.end method

.method options(Ljava/util/List;Ljava/util/List;Ljava/util/List;Ljava/util/List;)V
    .locals 11
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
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

    .line 603
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x22

    if-lt v0, v1, :cond_0

    iget-object v0, p0, Lapp/flux/phone/Line;->endpoints:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    .line 604
    invoke-static {p0, p1, p2, p3, p4}, Lapp/flux/phone/Line$Modern;->options(Lapp/flux/phone/Line;Ljava/util/List;Ljava/util/List;Ljava/util/List;Ljava/util/List;)V

    .line 605
    return-void

    .line 607
    :cond_0
    invoke-virtual {p0}, Lapp/flux/phone/Line;->getCallAudioState()Landroid/telecom/CallAudioState;

    move-result-object v0

    .line 608
    if-nez v0, :cond_1

    return-void

    .line 609
    :cond_1
    invoke-virtual {v0}, Landroid/telecom/CallAudioState;->getSupportedRouteMask()I

    move-result v1

    .line 610
    const/16 v2, 0x8

    const/4 v3, 0x1

    const/4 v4, 0x4

    filled-new-array {v3, v4, v2}, [I

    move-result-object v2

    const/4 v5, 0x0

    move v6, v5

    :goto_0
    const/4 v7, 0x3

    if-lt v6, v7, :cond_5

    .line 617
    nop

    .line 619
    const/4 v2, 0x2

    :try_start_0
    invoke-virtual {v0}, Landroid/telecom/CallAudioState;->getSupportedBluetoothDevices()Ljava/util/Collection;

    move-result-object v4

    invoke-interface {v4}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v4
    :try_end_0
    .catch Ljava/lang/SecurityException; {:try_start_0 .. :try_end_0} :catch_2

    move v6, v5

    :goto_1
    :try_start_1
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-nez v7, :cond_2

    .line 631
    goto :goto_3

    .line 619
    :cond_2
    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Landroid/bluetooth/BluetoothDevice;

    .line 620
    new-instance v8, Ljava/lang/StringBuilder;

    const-string v9, "Bluetooth "

    invoke-direct {v8, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    add-int/lit8 v6, v6, 0x1

    invoke-virtual {v8, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8
    :try_end_1
    .catch Ljava/lang/SecurityException; {:try_start_1 .. :try_end_1} :catch_1

    .line 621
    nop

    .line 623
    :try_start_2
    invoke-virtual {v0}, Landroid/telecom/CallAudioState;->getActiveBluetoothDevice()Landroid/bluetooth/BluetoothDevice;

    move-result-object v9

    invoke-virtual {v7, v9}, Landroid/bluetooth/BluetoothDevice;->equals(Ljava/lang/Object;)Z

    move-result v9
    :try_end_2
    .catch Ljava/lang/SecurityException; {:try_start_2 .. :try_end_2} :catch_0

    .line 624
    goto :goto_2

    :catch_0
    move-exception v9

    move v9, v5

    .line 626
    :goto_2
    :try_start_3
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    invoke-interface {p3, v10}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 627
    invoke-static {v9}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v9

    invoke-interface {p4, v9}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 628
    invoke-interface {p1, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 629
    new-instance v8, Lapp/flux/phone/Line$$ExternalSyntheticLambda1;

    invoke-direct {v8, p0, v7}, Lapp/flux/phone/Line$$ExternalSyntheticLambda1;-><init>(Lapp/flux/phone/Line;Landroid/bluetooth/BluetoothDevice;)V

    invoke-interface {p2, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_3
    .catch Ljava/lang/SecurityException; {:try_start_3 .. :try_end_3} :catch_1

    goto :goto_1

    .line 631
    :catch_1
    move-exception v4

    goto :goto_3

    :catch_2
    move-exception v4

    move v6, v5

    .line 633
    :goto_3
    if-nez v6, :cond_4

    and-int/2addr v1, v2

    if-eqz v1, :cond_4

    .line 634
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {p3, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 635
    invoke-virtual {v0}, Landroid/telecom/CallAudioState;->getRoute()I

    move-result p3

    if-ne p3, v2, :cond_3

    goto :goto_4

    :cond_3
    move v3, v5

    :goto_4
    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p3

    invoke-interface {p4, p3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 636
    const-string p3, "Bluetooth"

    invoke-interface {p1, p3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 637
    new-instance p1, Lapp/flux/phone/Line$$ExternalSyntheticLambda2;

    invoke-direct {p1, p0}, Lapp/flux/phone/Line$$ExternalSyntheticLambda2;-><init>(Lapp/flux/phone/Line;)V

    invoke-interface {p2, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 639
    :cond_4
    return-void

    .line 610
    :cond_5
    aget v7, v2, v6

    .line 611
    and-int v8, v1, v7

    if-eqz v8, :cond_9

    .line 612
    if-ne v7, v3, :cond_6

    const-string v8, "Phone"

    goto :goto_5

    :cond_6
    if-ne v7, v4, :cond_7

    const-string v8, "Wired headset"

    goto :goto_5

    :cond_7
    const-string v8, "Speaker"

    :goto_5
    invoke-interface {p1, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 613
    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    invoke-interface {p3, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 614
    invoke-virtual {v0}, Landroid/telecom/CallAudioState;->getRoute()I

    move-result v8

    if-ne v8, v7, :cond_8

    move v8, v3

    goto :goto_6

    :cond_8
    move v8, v5

    :goto_6
    invoke-static {v8}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v8

    invoke-interface {p4, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 615
    new-instance v8, Lapp/flux/phone/Line$$ExternalSyntheticLambda0;

    invoke-direct {v8, p0, v7}, Lapp/flux/phone/Line$$ExternalSyntheticLambda0;-><init>(Lapp/flux/phone/Line;I)V

    invoke-interface {p2, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 610
    :cond_9
    add-int/lit8 v6, v6, 0x1

    goto/16 :goto_0
.end method

.method postCall(Landroid/telecom/Call;Z)V
    .locals 22

    .line 460
    move-object/from16 v8, p0

    move-object/from16 v9, p1

    const-string v10, "FluxPhone"

    const-class v0, Landroid/app/NotificationManager;

    invoke-virtual {v8, v0}, Lapp/flux/phone/Line;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    move-object v11, v0

    check-cast v11, Landroid/app/NotificationManager;

    .line 461
    const/16 v0, 0x48

    const/16 v1, 0x47

    const/4 v2, 0x0

    const/4 v12, 0x0

    if-nez v9, :cond_0

    .line 462
    iget-object v3, v8, Lapp/flux/phone/Line;->checks:Landroid/os/Handler;

    invoke-virtual {v3, v2}, Landroid/os/Handler;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    .line 463
    iput-object v2, v8, Lapp/flux/phone/Line;->lastShown:Landroid/telecom/Call;

    .line 464
    iput v12, v8, Lapp/flux/phone/Line;->lastId:I

    .line 465
    iput-boolean v12, v8, Lapp/flux/phone/Line;->basic:Z

    .line 466
    invoke-virtual/range {p0 .. p0}, Lapp/flux/phone/Line;->releaseAlert()V

    .line 467
    invoke-virtual {v11, v1}, Landroid/app/NotificationManager;->cancel(I)V

    .line 468
    invoke-virtual {v11, v0}, Landroid/app/NotificationManager;->cancel(I)V

    .line 469
    iput-object v2, v8, Lapp/flux/phone/Line;->muted:Ljava/lang/Boolean;

    .line 470
    return-void

    .line 472
    :cond_0
    invoke-static/range {p1 .. p1}, Lapp/flux/phone/Line;->state(Landroid/telecom/Call;)I

    move-result v3

    const/4 v4, 0x2

    const/4 v13, 0x1

    if-ne v3, v4, :cond_1

    move v14, v13

    goto :goto_0

    :cond_1
    move v14, v12

    .line 473
    :goto_0
    invoke-static/range {p1 .. p1}, Lapp/flux/phone/Line;->state(Landroid/telecom/Call;)I

    move-result v3

    const/4 v4, 0x4

    if-ne v3, v4, :cond_2

    move v15, v13

    goto :goto_1

    :cond_2
    move v15, v12

    .line 474
    :goto_1
    if-eqz v14, :cond_3

    move v7, v1

    goto :goto_2

    :cond_3
    move v7, v0

    .line 475
    :goto_2
    iget-object v3, v8, Lapp/flux/phone/Line;->lastShown:Landroid/telecom/Call;

    if-ne v3, v9, :cond_4

    iget v3, v8, Lapp/flux/phone/Line;->lastId:I

    if-ne v3, v7, :cond_4

    move/from16 v16, v12

    goto :goto_3

    :cond_4
    move/from16 v16, v13

    .line 476
    :goto_3
    if-eqz v16, :cond_7

    .line 477
    iget-object v3, v8, Lapp/flux/phone/Line;->checks:Landroid/os/Handler;

    invoke-virtual {v3, v2}, Landroid/os/Handler;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    .line 478
    iget v2, v8, Lapp/flux/phone/Line;->foregroundId:I

    if-eq v2, v7, :cond_5

    invoke-virtual/range {p0 .. p0}, Lapp/flux/phone/Line;->releaseAlert()V

    .line 479
    :cond_5
    if-eqz v14, :cond_6

    goto :goto_4

    :cond_6
    move v0, v1

    :goto_4
    invoke-virtual {v11, v0}, Landroid/app/NotificationManager;->cancel(I)V

    .line 480
    iput-boolean v12, v8, Lapp/flux/phone/Line;->basic:Z

    .line 481
    iput-object v9, v8, Lapp/flux/phone/Line;->lastShown:Landroid/telecom/Call;

    .line 482
    iput v7, v8, Lapp/flux/phone/Line;->lastId:I

    .line 484
    :cond_7
    nop

    .line 486
    :try_start_0
    invoke-static/range {p0 .. p0}, Lapp/flux/phone/Line;->channels(Landroid/content/Context;)V

    .line 487
    const-class v0, Landroid/app/KeyguardManager;

    invoke-virtual {v8, v0}, Lapp/flux/phone/Line;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/KeyguardManager;

    invoke-virtual {v0}, Landroid/app/KeyguardManager;->isKeyguardLocked()Z

    move-result v3

    .line 488
    const-class v0, Landroid/os/PowerManager;

    invoke-virtual {v8, v0}, Lapp/flux/phone/Line;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/PowerManager;

    invoke-virtual {v0}, Landroid/os/PowerManager;->isInteractive()Z

    move-result v2

    .line 490
    invoke-static/range {p1 .. p1}, Lapp/flux/phone/Connect;->source(Landroid/telecom/Call;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_4

    const-string v1, "phone"

    if-eqz v0, :cond_8

    .line 491
    :try_start_1
    invoke-virtual {v8, v1, v12}, Lapp/flux/phone/Line;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v1, "compact"

    invoke-interface {v0, v1, v13}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0
    :try_end_1
    .catch Ljava/lang/RuntimeException; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_5

    .line 586
    :catch_0
    move-exception v0

    move/from16 v19, v12

    move v12, v7

    goto/16 :goto_f

    .line 492
    :cond_8
    :try_start_2
    invoke-virtual {v8, v1, v12}, Lapp/flux/phone/Line;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v1, "appFull"

    invoke-interface {v0, v1, v13}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0
    :try_end_2
    .catch Ljava/lang/RuntimeException; {:try_start_2 .. :try_end_2} :catch_4

    if-eqz v0, :cond_9

    move v0, v12

    goto :goto_5

    :cond_9
    move v0, v13

    .line 489
    :goto_5
    nop

    .line 494
    const-string v1, "incoming"

    if-eqz v14, :cond_a

    .line 496
    nop

    .line 497
    nop

    .line 498
    nop

    .line 499
    :try_start_3
    invoke-virtual {v11}, Landroid/app/NotificationManager;->areNotificationsEnabled()Z

    move-result v5

    .line 500
    invoke-virtual {v11, v1}, Landroid/app/NotificationManager;->getNotificationChannel(Ljava/lang/String;)Landroid/app/NotificationChannel;

    move-result-object v6

    invoke-virtual {v6}, Landroid/app/NotificationChannel;->getImportance()I

    move-result v6

    .line 495
    invoke-static {v3, v2, v0, v5, v6}, Lapp/flux/phone/CallAlerts;->fullscreen(ZZZZI)Z

    move-result v0

    if-nez v0, :cond_fs_yes

    invoke-static/range {p0 .. p0}, Lapp/flux/phone/FluxCards;->fullScreenWhenUnlocked(Landroid/content/Context;)Z

    move-result v0

    :cond_fs_yes
    :try_end_3
    .catch Ljava/lang/RuntimeException; {:try_start_3 .. :try_end_3} :catch_0

    .line 500
    if-eqz v0, :cond_a

    .line 493
    move/from16 v17, v13

    goto :goto_6

    :cond_a
    move/from16 v17, v12

    .line 503
    :goto_6
    :try_start_4
    invoke-virtual/range {p0 .. p0}, Lapp/flux/phone/Line;->intent()Landroid/content/Intent;

    move-result-object v0

    .line 502
    const/high16 v5, 0xc000000

    invoke-static {v8, v12, v0, v5}, Landroid/app/PendingIntent;->getActivity(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v0

    .line 501
    nop

    .line 504
    invoke-static/range {p1 .. p1}, Lapp/flux/phone/Line;->name(Landroid/telecom/Call;)Ljava/lang/String;

    move-result-object v5
    :try_end_4
    .catch Ljava/lang/RuntimeException; {:try_start_4 .. :try_end_4} :catch_4

    .line 505
    if-eqz v5, :cond_b

    :try_start_5
    invoke-virtual {v5}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/String;->isEmpty()Z

    move-result v6
    :try_end_5
    .catch Ljava/lang/RuntimeException; {:try_start_5 .. :try_end_5} :catch_0

    if-eqz v6, :cond_c

    :cond_b
    :try_start_6
    const-string v5, "Phone call"

    .line 506
    :cond_c
    new-instance v6, Landroid/app/Person$Builder;

    invoke-direct {v6}, Landroid/app/Person$Builder;-><init>()V

    invoke-virtual {v6, v5}, Landroid/app/Person$Builder;->setName(Ljava/lang/CharSequence;)Landroid/app/Person$Builder;

    move-result-object v6

    invoke-virtual {v6, v13}, Landroid/app/Person$Builder;->setImportant(Z)Landroid/app/Person$Builder;

    move-result-object v6

    invoke-virtual {v6}, Landroid/app/Person$Builder;->build()Landroid/app/Person;

    move-result-object v6

    .line 508
    new-instance v4, Landroid/app/Notification$Builder;

    if-eqz v14, :cond_d

    move-object v12, v1

    goto :goto_7

    :cond_d
    const-string v18, "active"

    move-object/from16 v12, v18

    :goto_7
    invoke-direct {v4, v8, v12}, Landroid/app/Notification$Builder;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    .line 509
    const v12, 0x7f020001

    invoke-virtual {v4, v12}, Landroid/app/Notification$Builder;->setSmallIcon(I)Landroid/app/Notification$Builder;

    move-result-object v4

    .line 510
    const-string v12, "call"

    invoke-virtual {v4, v12}, Landroid/app/Notification$Builder;->setCategory(Ljava/lang/String;)Landroid/app/Notification$Builder;

    move-result-object v4

    .line 511
    invoke-virtual {v4, v5}, Landroid/app/Notification$Builder;->setContentTitle(Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;

    move-result-object v4

    .line 513
    if-eqz v14, :cond_e

    .line 514
    const-string v5, "Incoming call"

    goto :goto_8

    .line 515
    :cond_e
    if-eqz v15, :cond_f

    .line 516
    const-string v5, "Ongoing call"

    goto :goto_8

    .line 517
    :cond_f
    invoke-static/range {p1 .. p1}, Lapp/flux/phone/Line;->state(Landroid/telecom/Call;)I

    move-result v5

    const/4 v12, 0x3

    if-ne v5, v12, :cond_10

    const-string v5, "On hold"

    goto :goto_8

    :cond_10
    const-string v5, "Calling\u2026"

    .line 512
    :goto_8
    invoke-virtual {v4, v5}, Landroid/app/Notification$Builder;->setContentText(Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;

    move-result-object v4

    .line 518
    invoke-virtual {v4, v13}, Landroid/app/Notification$Builder;->setOngoing(Z)Landroid/app/Notification$Builder;

    move-result-object v4

    .line 519
    invoke-virtual {v4, v13}, Landroid/app/Notification$Builder;->setOnlyAlertOnce(Z)Landroid/app/Notification$Builder;

    move-result-object v4

    .line 520
    invoke-virtual {v4, v0}, Landroid/app/Notification$Builder;->setContentIntent(Landroid/app/PendingIntent;)Landroid/app/Notification$Builder;

    move-result-object v4

    .line 521
    const/4 v12, 0x0

    invoke-virtual {v4, v12}, Landroid/app/Notification$Builder;->setVisibility(I)Landroid/app/Notification$Builder;

    move-result-object v4

    .line 507
    nop

    .line 522
    invoke-static/range {p1 .. p1}, Lapp/flux/phone/Connect;->source(Landroid/telecom/Call;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/String;->isEmpty()Z

    move-result v5
    :try_end_6
    .catch Ljava/lang/RuntimeException; {:try_start_6 .. :try_end_6} :catch_4

    if-nez v5, :cond_11

    :try_start_7
    invoke-static/range {p1 .. p1}, Lapp/flux/phone/Connect;->source(Landroid/telecom/Call;)Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Lapp/flux/phone/AppSource;->label(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Landroid/app/Notification$Builder;->setSubText(Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;
    :try_end_7
    .catch Ljava/lang/RuntimeException; {:try_start_7 .. :try_end_7} :catch_0

    .line 523
    :cond_11
    if-eqz v14, :cond_13

    .line 524
    nop

    .line 526
    :try_start_8
    const-string v5, "decline"

    invoke-virtual {v8, v9, v5}, Lapp/flux/phone/Line;->command(Landroid/telecom/Call;Ljava/lang/String;)Landroid/app/PendingIntent;

    move-result-object v5

    const-string v12, "answer"

    invoke-virtual {v8, v9, v12}, Lapp/flux/phone/Line;->command(Landroid/telecom/Call;Ljava/lang/String;)Landroid/app/PendingIntent;

    move-result-object v12

    .line 525
    invoke-static {v6, v5, v12}, Landroid/app/Notification$CallStyle;->forIncomingCall(Landroid/app/Person;Landroid/app/PendingIntent;Landroid/app/PendingIntent;)Landroid/app/Notification$CallStyle;

    move-result-object v5

    .line 524
    invoke-virtual {v4, v5}, Landroid/app/Notification$Builder;->setStyle(Landroid/app/Notification$Style;)Landroid/app/Notification$Builder;

    .line 527
    invoke-static/range {p1 .. p1}, Lapp/flux/phone/Connect;->source(Landroid/telecom/Call;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    if-eqz v5, :cond_12

    invoke-static/range {p1 .. p1}, Lapp/flux/phone/Line;->number(Landroid/telecom/Call;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    if-nez v5, :cond_12

    .line 528
    nop

    .line 529
    new-instance v5, Landroid/app/Notification$Action$Builder;

    .line 531
    nop

    .line 530
    const v6, 0x1080029

    invoke-static {v8, v6}, Landroid/graphics/drawable/Icon;->createWithResource(Landroid/content/Context;I)Landroid/graphics/drawable/Icon;

    move-result-object v6

    .line 532
    const-string v12, "Message"

    .line 533
    const-string v13, "message"

    invoke-virtual {v8, v9, v13}, Lapp/flux/phone/Line;->command(Landroid/telecom/Call;Ljava/lang/String;)Landroid/app/PendingIntent;

    move-result-object v13

    .line 529
    invoke-direct {v5, v6, v12, v13}, Landroid/app/Notification$Action$Builder;-><init>(Landroid/graphics/drawable/Icon;Ljava/lang/CharSequence;Landroid/app/PendingIntent;)V

    .line 534
    invoke-virtual {v5}, Landroid/app/Notification$Action$Builder;->build()Landroid/app/Notification$Action;

    move-result-object v5

    .line 528
    invoke-virtual {v4, v5}, Landroid/app/Notification$Builder;->addAction(Landroid/app/Notification$Action;)Landroid/app/Notification$Builder;

    .line 534
    goto :goto_9

    .line 536
    :cond_12
    nop

    .line 537
    new-instance v5, Landroid/app/Notification$Action$Builder;

    .line 539
    nop

    .line 538
    const v6, 0x1080031

    invoke-static {v8, v6}, Landroid/graphics/drawable/Icon;->createWithResource(Landroid/content/Context;I)Landroid/graphics/drawable/Icon;

    move-result-object v6

    .line 540
    const-string v12, "Silence"

    .line 541
    const-string v13, "silence"

    invoke-virtual {v8, v9, v13}, Lapp/flux/phone/Line;->command(Landroid/telecom/Call;Ljava/lang/String;)Landroid/app/PendingIntent;

    move-result-object v13

    .line 537
    invoke-direct {v5, v6, v12, v13}, Landroid/app/Notification$Action$Builder;-><init>(Landroid/graphics/drawable/Icon;Ljava/lang/CharSequence;Landroid/app/PendingIntent;)V

    .line 542
    invoke-virtual {v5}, Landroid/app/Notification$Action$Builder;->build()Landroid/app/Notification$Action;

    move-result-object v5

    .line 536
    invoke-virtual {v4, v5}, Landroid/app/Notification$Builder;->addAction(Landroid/app/Notification$Action;)Landroid/app/Notification$Builder;

    .line 543
    :goto_9
    if-eqz v17, :cond_19

    const/4 v5, 0x1

    invoke-virtual {v4, v0, v5}, Landroid/app/Notification$Builder;->setFullScreenIntent(Landroid/app/PendingIntent;Z)Landroid/app/Notification$Builder;

    .line 544
    goto/16 :goto_c

    .line 545
    :cond_13
    const-string v0, "end"

    invoke-virtual {v8, v9, v0}, Lapp/flux/phone/Line;->command(Landroid/telecom/Call;Ljava/lang/String;)Landroid/app/PendingIntent;

    move-result-object v0

    invoke-static {v6, v0}, Landroid/app/Notification$CallStyle;->forOngoingCall(Landroid/app/Person;Landroid/app/PendingIntent;)Landroid/app/Notification$CallStyle;

    move-result-object v0

    invoke-virtual {v4, v0}, Landroid/app/Notification$Builder;->setStyle(Landroid/app/Notification$Style;)Landroid/app/Notification$Builder;

    .line 546
    if-eqz v15, :cond_19

    .line 547
    invoke-virtual/range {p1 .. p1}, Landroid/telecom/Call;->getDetails()Landroid/telecom/Call$Details;

    move-result-object v0

    invoke-virtual {v0}, Landroid/telecom/Call$Details;->getConnectTimeMillis()J

    move-result-wide v5

    .line 548
    const-wide/16 v12, 0x0

    cmp-long v0, v5, v12

    if-lez v0, :cond_14

    invoke-virtual {v4, v5, v6}, Landroid/app/Notification$Builder;->setWhen(J)Landroid/app/Notification$Builder;

    move-result-object v0

    const/4 v5, 0x1

    invoke-virtual {v0, v5}, Landroid/app/Notification$Builder;->setUsesChronometer(Z)Landroid/app/Notification$Builder;

    move-result-object v0

    invoke-virtual {v0, v5}, Landroid/app/Notification$Builder;->setShowWhen(Z)Landroid/app/Notification$Builder;

    .line 549
    :cond_14
    iget-object v0, v8, Lapp/flux/phone/Line;->recorder:Lapp/flux/phone/Recorder;

    invoke-virtual {v0, v9}, Lapp/flux/phone/Recorder;->owns(Landroid/telecom/Call;)Z

    move-result v0

    if-eqz v0, :cond_15

    const-string v0, "\u25cf Recording"

    invoke-virtual {v4, v0}, Landroid/app/Notification$Builder;->setSubText(Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;

    .line 550
    :cond_15
    invoke-virtual/range {p0 .. p0}, Lapp/flux/phone/Line;->getCallAudioState()Landroid/telecom/CallAudioState;

    move-result-object v0

    .line 551
    iget-object v5, v8, Lapp/flux/phone/Line;->muted:Ljava/lang/Boolean;

    if-eqz v5, :cond_16

    iget-object v0, v8, Lapp/flux/phone/Line;->muted:Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    goto :goto_a

    :cond_16
    if-eqz v0, :cond_17

    invoke-virtual {v0}, Landroid/telecom/CallAudioState;->isMuted()Z

    move-result v0

    if-eqz v0, :cond_17

    const/4 v0, 0x1

    goto :goto_a

    :cond_17
    const/4 v0, 0x0

    .line 552
    :goto_a
    nop

    .line 553
    new-instance v5, Landroid/app/Notification$Action$Builder;

    .line 555
    nop

    .line 554
    const v6, 0x10800a4

    invoke-static {v8, v6}, Landroid/graphics/drawable/Icon;->createWithResource(Landroid/content/Context;I)Landroid/graphics/drawable/Icon;

    move-result-object v6

    .line 556
    invoke-static {v0}, Lapp/flux/phone/CallAlerts;->audioAction(Z)Ljava/lang/String;

    move-result-object v12

    .line 557
    if-eqz v0, :cond_18

    const-string v0, "unmute"

    goto :goto_b

    :cond_18
    const-string v0, "mute"

    :goto_b
    invoke-virtual {v8, v9, v0}, Lapp/flux/phone/Line;->command(Landroid/telecom/Call;Ljava/lang/String;)Landroid/app/PendingIntent;

    move-result-object v0

    .line 553
    invoke-direct {v5, v6, v12, v0}, Landroid/app/Notification$Action$Builder;-><init>(Landroid/graphics/drawable/Icon;Ljava/lang/CharSequence;Landroid/app/PendingIntent;)V

    .line 558
    invoke-virtual {v5}, Landroid/app/Notification$Action$Builder;->build()Landroid/app/Notification$Action;

    move-result-object v0

    .line 552
    invoke-virtual {v4, v0}, Landroid/app/Notification$Builder;->addAction(Landroid/app/Notification$Action;)Landroid/app/Notification$Builder;

    .line 559
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    invoke-static {v0, v15, v14}, Lapp/flux/phone/CallAlerts;->promote(IZZ)Z

    move-result v0

    if-eqz v0, :cond_19

    .line 560
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    .line 561
    const-string v5, "android.requestPromotedOngoing"

    const/4 v6, 0x1

    invoke-virtual {v0, v5, v6}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    .line 562
    invoke-virtual {v4, v0}, Landroid/app/Notification$Builder;->addExtras(Landroid/os/Bundle;)Landroid/app/Notification$Builder;

    .line 566
    :cond_19
    :goto_c
    const/4 v12, 0x1

    invoke-virtual {v4, v12}, Landroid/app/Notification$Builder;->setForegroundServiceBehavior(I)Landroid/app/Notification$Builder;

    .line 567
    iget-boolean v0, v8, Lapp/flux/phone/Line;->basic:Z
    :try_end_8
    .catch Ljava/lang/RuntimeException; {:try_start_8 .. :try_end_8} :catch_4

    if-eqz v0, :cond_1a

    move-object v13, v1

    move-object/from16 v1, p0

    move/from16 v18, v2

    move-object v2, v11

    move/from16 v20, v3

    move-object/from16 v3, p1

    move v4, v7

    move-object/from16 v21, v13

    const-wide/16 v12, 0x44c

    move v5, v14

    move v6, v15

    move v12, v7

    move/from16 v7, v17

    :try_start_9
    invoke-virtual/range {v1 .. v7}, Lapp/flux/phone/Line;->fallback(Landroid/app/NotificationManager;Landroid/telecom/Call;IZZZ)V
    :try_end_9
    .catch Ljava/lang/RuntimeException; {:try_start_9 .. :try_end_9} :catch_1

    goto :goto_d

    .line 586
    :catch_1
    move-exception v0

    goto/16 :goto_e

    .line 570
    :cond_1a
    move-object/from16 v21, v1

    move/from16 v18, v2

    move/from16 v20, v3

    move v12, v7

    .line 571
    :try_start_a
    invoke-virtual {v4}, Landroid/app/Notification$Builder;->build()Landroid/app/Notification;

    move-result-object v0

    .line 570
    const/4 v1, 0x4

    invoke-virtual {v8, v12, v0, v1}, Lapp/flux/phone/Line;->startForeground(ILandroid/app/Notification;I)V

    .line 572
    iput v12, v8, Lapp/flux/phone/Line;->foregroundId:I
    :try_end_a
    .catch Ljava/lang/RuntimeException; {:try_start_a .. :try_end_a} :catch_2

    .line 573
    goto :goto_d

    :catch_2
    move-exception v0

    .line 574
    :try_start_b
    const-string v1, "Foreground call style unavailable"

    invoke-static {v10, v1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 575
    move-object/from16 v1, p0

    move-object v2, v11

    move-object/from16 v3, p1

    move v4, v12

    move v5, v14

    move v6, v15

    move/from16 v7, v17

    invoke-virtual/range {v1 .. v7}, Lapp/flux/phone/Line;->fallback(Landroid/app/NotificationManager;Landroid/telecom/Call;IZZZ)V

    .line 578
    :goto_d
    if-eqz v16, :cond_1b

    iget-object v0, v8, Lapp/flux/phone/Line;->checks:Landroid/os/Handler;

    new-instance v13, Lapp/flux/phone/Line$$ExternalSyntheticLambda3;

    move-object v1, v13

    move-object/from16 v2, p0

    move-object v3, v11

    move-object/from16 v4, p1

    move v5, v12

    move v6, v14

    move/from16 v7, v17

    invoke-direct/range {v1 .. v7}, Lapp/flux/phone/Line$$ExternalSyntheticLambda3;-><init>(Lapp/flux/phone/Line;Landroid/app/NotificationManager;Landroid/telecom/Call;IZZ)V

    const-wide/16 v1, 0x44c

    invoke-virtual {v0, v13, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z
    :try_end_b
    .catch Ljava/lang/RuntimeException; {:try_start_b .. :try_end_b} :catch_1

    .line 579
    :cond_1b
    nop

    .line 580
    if-eqz p2, :cond_1c

    if-eqz v17, :cond_1c

    if-eqz v18, :cond_1c

    if-nez v20, :cond_1c

    :try_start_c
    invoke-virtual/range {p0 .. p0}, Lapp/flux/phone/Line;->show()V

    goto/16 :goto_11

    .line 581
    :cond_1c
    if-eqz p2, :cond_1f

    .line 582
    if-eqz v17, :cond_1f

    .line 583
    invoke-virtual {v11}, Landroid/app/NotificationManager;->areNotificationsEnabled()Z

    move-result v0

    if-eqz v0, :cond_1d

    .line 584
    move-object/from16 v1, v21

    invoke-virtual {v11, v1}, Landroid/app/NotificationManager;->getNotificationChannel(Ljava/lang/String;)Landroid/app/NotificationChannel;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/NotificationChannel;->getImportance()I

    move-result v0

    if-eqz v0, :cond_1d

    .line 585
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x22

    if-lt v0, v1, :cond_1f

    invoke-virtual {v11}, Landroid/app/NotificationManager;->canUseFullScreenIntent()Z

    move-result v0

    if-nez v0, :cond_1f

    :cond_1d
    invoke-virtual/range {p0 .. p0}, Lapp/flux/phone/Line;->show()V
    :try_end_c
    .catch Ljava/lang/RuntimeException; {:try_start_c .. :try_end_c} :catch_3

    .line 586
    goto :goto_11

    :catch_3
    move-exception v0

    const/16 v19, 0x1

    goto :goto_f

    :catch_4
    move-exception v0

    move v12, v7

    :goto_e
    const/16 v19, 0x0

    .line 587
    :goto_f
    const-string v1, "System call notification unavailable"

    invoke-static {v10, v1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 588
    if-nez v19, :cond_20

    iget-boolean v0, v8, Lapp/flux/phone/Line;->basic:Z

    if-nez v0, :cond_20

    .line 590
    const/4 v7, 0x0

    move-object/from16 v1, p0

    move-object v2, v11

    move-object/from16 v3, p1

    move v4, v12

    move v5, v14

    move v6, v15

    :try_start_d
    invoke-virtual/range {v1 .. v7}, Lapp/flux/phone/Line;->fallback(Landroid/app/NotificationManager;Landroid/telecom/Call;IZZZ)V
    :try_end_d
    .catch Ljava/lang/RuntimeException; {:try_start_d .. :try_end_d} :catch_6

    .line 591
    nop

    .line 592
    if-eqz v16, :cond_1e

    :try_start_e
    iget-object v0, v8, Lapp/flux/phone/Line;->checks:Landroid/os/Handler;

    new-instance v7, Lapp/flux/phone/Line$$ExternalSyntheticLambda4;

    move-object v1, v7

    move-object/from16 v2, p0

    move-object v3, v11

    move-object/from16 v4, p1

    move v5, v12

    move v6, v14

    invoke-direct/range {v1 .. v6}, Lapp/flux/phone/Line$$ExternalSyntheticLambda4;-><init>(Lapp/flux/phone/Line;Landroid/app/NotificationManager;Landroid/telecom/Call;IZ)V

    const-wide/16 v1, 0x44c

    invoke-virtual {v0, v7, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    goto :goto_10

    .line 594
    :catch_5
    move-exception v0

    const/4 v13, 0x1

    goto :goto_12

    .line 593
    :cond_1e
    :goto_10
    if-eqz p2, :cond_1f

    if-eqz v14, :cond_1f

    invoke-virtual/range {p0 .. p0}, Lapp/flux/phone/Line;->show()V
    :try_end_e
    .catch Ljava/lang/RuntimeException; {:try_start_e .. :try_end_e} :catch_5

    .line 594
    nop

    .line 598
    :cond_1f
    :goto_11
    const/4 v13, 0x1

    goto :goto_13

    .line 594
    :catch_6
    move-exception v0

    move/from16 v13, v19

    .line 595
    :goto_12
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Posting failed \u00b7 "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v8, v0}, Lapp/flux/phone/Line;->diagnostics(Ljava/lang/String;)V

    goto :goto_13

    .line 598
    :cond_20
    move/from16 v13, v19

    :goto_13
    if-nez v13, :cond_21

    if-eqz p2, :cond_21

    if-eqz v14, :cond_21

    invoke-virtual/range {p0 .. p0}, Lapp/flux/phone/Line;->show()V

    .line 599
    :cond_21
    return-void
.end method

.method releaseAlert()V
    .locals 1

    .line 356
    iget v0, p0, Lapp/flux/phone/Line;->foregroundId:I

    if-eqz v0, :cond_0

    .line 357
    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lapp/flux/phone/Line;->stopForeground(I)V

    .line 358
    const/4 v0, 0x0

    iput v0, p0, Lapp/flux/phone/Line;->foregroundId:I

    .line 360
    :cond_0
    return-void
.end method

.method route(I)V
    .locals 3

    const/4 v0, 0x1

    if-eq p1, v0, :cond_focus_rt

    const/16 v0, 0x8

    if-ne p1, v0, :cond_skip_rt

    :cond_focus_rt
    invoke-static {p0}, Lapp/flux/phone/CallFocus;->hold(Landroid/content/Context;)V

    :cond_skip_rt
    .line 61
    iget v0, p0, Lapp/flux/phone/Line;->generation:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lapp/flux/phone/Line;->generation:I

    .line 62
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x22

    if-lt v1, v2, :cond_0

    invoke-static {p0, p1, v0}, Lapp/flux/phone/Line$Modern;->request(Lapp/flux/phone/Line;II)Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 63
    :cond_0
    invoke-virtual {p0, p1}, Lapp/flux/phone/Line;->legacy(I)V

    .line 64
    return-void
.end method

.method show()V
    .locals 1

    .line 294
    :try_start_0
    invoke-virtual {p0}, Lapp/flux/phone/Line;->intent()Landroid/content/Intent;

    move-result-object v0

    invoke-virtual {p0, v0}, Lapp/flux/phone/Line;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 295
    :catch_0
    move-exception v0

    :goto_0
    nop

    .line 297
    return-void
.end method

.method update(Z)V
    .locals 4

    .line 314
    iget-object v0, p0, Lapp/flux/phone/Line;->recorder:Lapp/flux/phone/Recorder;

    invoke-virtual {v0}, Lapp/flux/phone/Recorder;->active()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 315
    sget-object v0, Lapp/flux/phone/Line;->lines:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    .line 316
    invoke-static {}, Lapp/flux/phone/Line;->main()Landroid/telecom/Call;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 317
    iget-object v0, p0, Lapp/flux/phone/Line;->recorder:Lapp/flux/phone/Recorder;

    invoke-static {}, Lapp/flux/phone/Line;->main()Landroid/telecom/Call;

    move-result-object v1

    invoke-virtual {v0, v1}, Lapp/flux/phone/Recorder;->owns(Landroid/telecom/Call;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 318
    invoke-static {}, Lapp/flux/phone/Line;->main()Landroid/telecom/Call;

    move-result-object v0

    invoke-static {v0}, Lapp/flux/phone/Line;->state(Landroid/telecom/Call;)I

    move-result v0

    const/4 v1, 0x4

    if-eq v0, v1, :cond_1

    :cond_0
    iget-object v0, p0, Lapp/flux/phone/Line;->recorder:Lapp/flux/phone/Recorder;

    invoke-virtual {v0, p0}, Lapp/flux/phone/Recorder;->stop(Landroid/content/Context;)V

    .line 319
    :cond_1
    invoke-static {}, Lapp/flux/phone/Line;->main()Landroid/telecom/Call;

    move-result-object v0

    .line 320
    iget-object v1, p0, Lapp/flux/phone/Line;->sensors:Lapp/flux/phone/CallMotion;

    if-nez v1, :cond_2

    if-eqz v0, :cond_2

    new-instance v1, Lapp/flux/phone/CallMotion;

    invoke-direct {v1, p0}, Lapp/flux/phone/CallMotion;-><init>(Lapp/flux/phone/Line;)V

    iput-object v1, p0, Lapp/flux/phone/Line;->sensors:Lapp/flux/phone/CallMotion;

    .line 321
    :cond_2
    iget-object v1, p0, Lapp/flux/phone/Line;->sensors:Lapp/flux/phone/CallMotion;

    if-eqz v1, :cond_4

    iget-object v1, p0, Lapp/flux/phone/Line;->sensors:Lapp/flux/phone/CallMotion;

    if-eqz v0, :cond_3

    invoke-static {v0}, Lapp/flux/phone/Line;->state(Landroid/telecom/Call;)I

    move-result v2

    const/4 v3, 0x2

    if-ne v2, v3, :cond_3

    move-object v2, v0

    goto :goto_0

    :cond_3
    const/4 v2, 0x0

    :goto_0
    invoke-virtual {v1, v2}, Lapp/flux/phone/CallMotion;->watch(Landroid/telecom/Call;)V

    .line 322
    :cond_4
    sget-object v1, Lapp/flux/phone/Line;->ui:Lapp/flux/phone/Live;

    if-eqz v1, :cond_5

    sget-object v1, Lapp/flux/phone/Line;->ui:Lapp/flux/phone/Live;

    invoke-virtual {v1}, Lapp/flux/phone/Live;->render()V

    .line 323
    :cond_5
    sget-object v1, Lapp/flux/phone/Main;->foreground:Lapp/flux/phone/Main;

    if-eqz v1, :cond_6

    sget-object v1, Lapp/flux/phone/Main;->foreground:Lapp/flux/phone/Main;

    invoke-virtual {v1}, Lapp/flux/phone/Main;->updateBanner()V

    .line 324
    :cond_6
    invoke-virtual {p0, v0, p1}, Lapp/flux/phone/Line;->postCall(Landroid/telecom/Call;Z)V

    .line 325
    return-void
.end method

.method verifyAlert(Landroid/app/NotificationManager;Landroid/telecom/Call;IZZ)V
    .locals 16

    .line 426
    move-object/from16 v8, p0

    move/from16 v0, p3

    move/from16 v9, p4

    const-string v10, "Incoming"

    const-string v11, "Ongoing"

    sget-object v1, Lapp/flux/phone/Line;->service:Lapp/flux/phone/Line;

    if-ne v1, v8, :cond_c

    .line 427
    invoke-static {}, Lapp/flux/phone/Line;->main()Landroid/telecom/Call;

    move-result-object v1

    move-object/from16 v12, p2

    if-ne v1, v12, :cond_c

    .line 428
    iget v1, v8, Lapp/flux/phone/Line;->lastId:I

    if-ne v1, v0, :cond_c

    .line 429
    invoke-static/range {p2 .. p2}, Lapp/flux/phone/Line;->state(Landroid/telecom/Call;)I

    move-result v1

    const/4 v2, 0x2

    const/4 v3, 0x1

    const/4 v4, 0x0

    if-ne v1, v2, :cond_0

    move v1, v3

    goto :goto_0

    :cond_0
    move v1, v4

    :goto_0
    if-eq v9, v1, :cond_1

    goto/16 :goto_8

    .line 430
    :cond_1
    nop

    .line 432
    :try_start_0
    invoke-virtual/range {p1 .. p1}, Landroid/app/NotificationManager;->getActiveNotifications()[Landroid/service/notification/StatusBarNotification;

    move-result-object v1

    array-length v2, v1

    move v5, v4

    :goto_1
    if-lt v5, v2, :cond_2

    move v1, v4

    goto :goto_2

    :cond_2
    aget-object v6, v1, v5

    .line 433
    invoke-virtual {v6}, Landroid/service/notification/StatusBarNotification;->getId()I

    move-result v6

    if-ne v6, v0, :cond_8

    .line 434
    nop

    .line 435
    move v1, v3

    .line 437
    :goto_2
    if-eqz v1, :cond_5

    .line 438
    nop

    .line 439
    new-instance v0, Ljava/lang/StringBuilder;

    if-eqz v9, :cond_3

    move-object v1, v10

    goto :goto_3

    :cond_3
    move-object v1, v11

    :goto_3
    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 440
    iget-boolean v1, v8, Lapp/flux/phone/Line;->basic:Z

    if-eqz v1, :cond_4

    const-string v1, " \u00b7 standard notification active"

    goto :goto_4

    :cond_4
    const-string v1, " \u00b7 call notification active"

    :goto_4
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 439
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 438
    invoke-virtual {v8, v0}, Lapp/flux/phone/Line;->diagnostics(Ljava/lang/String;)V

    .line 441
    return-void

    .line 443
    :cond_5
    if-eqz v9, :cond_6

    const-string v1, "incoming"

    goto :goto_5

    :cond_6
    const-string v1, "active"

    :goto_5
    move-object/from16 v13, p1

    invoke-virtual {v13, v1}, Landroid/app/NotificationManager;->getNotificationChannel(Ljava/lang/String;)Landroid/app/NotificationChannel;

    move-result-object v1

    .line 444
    iget-boolean v2, v8, Lapp/flux/phone/Line;->basic:Z

    if-nez v2, :cond_9

    .line 445
    invoke-virtual/range {p1 .. p1}, Landroid/app/NotificationManager;->areNotificationsEnabled()Z

    move-result v2

    if-eqz v2, :cond_9

    .line 446
    if-eqz v1, :cond_9

    .line 447
    invoke-virtual {v1}, Landroid/app/NotificationChannel;->getImportance()I

    move-result v1

    if-lez v1, :cond_9

    .line 448
    invoke-static/range {p2 .. p2}, Lapp/flux/phone/Line;->state(Landroid/telecom/Call;)I

    move-result v1

    const/4 v2, 0x4

    if-ne v1, v2, :cond_7

    move v6, v3

    goto :goto_6

    :cond_7
    move v6, v4

    :goto_6
    move-object/from16 v1, p0

    move-object/from16 v2, p1

    move-object/from16 v3, p2

    move/from16 v4, p3

    move/from16 v5, p4

    move/from16 v7, p5

    invoke-virtual/range {v1 .. v7}, Lapp/flux/phone/Line;->fallback(Landroid/app/NotificationManager;Landroid/telecom/Call;IZZZ)V

    .line 449
    iget-object v14, v8, Lapp/flux/phone/Line;->checks:Landroid/os/Handler;

    new-instance v15, Lapp/flux/phone/Line$$ExternalSyntheticLambda5;

    move-object v1, v15

    move-object/from16 v2, p0

    move-object/from16 v3, p1

    move-object/from16 v4, p2

    move/from16 v5, p3

    move/from16 v6, p4

    move/from16 v7, p5

    invoke-direct/range {v1 .. v7}, Lapp/flux/phone/Line$$ExternalSyntheticLambda5;-><init>(Lapp/flux/phone/Line;Landroid/app/NotificationManager;Landroid/telecom/Call;IZZ)V

    const-wide/16 v0, 0x384

    invoke-virtual {v14, v15, v0, v1}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    .line 450
    return-void

    .line 432
    :cond_8
    move-object/from16 v13, p1

    add-int/lit8 v5, v5, 0x1

    goto/16 :goto_1

    .line 452
    :catch_0
    move-exception v0

    .line 453
    const-string v1, "FluxPhone"

    const-string v2, "Cannot check call alert"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 455
    :cond_9
    new-instance v0, Ljava/lang/StringBuilder;

    if-eqz v9, :cond_a

    goto :goto_7

    :cond_a
    move-object v10, v11

    :goto_7
    invoke-static {v10}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v1, " \u00b7 notification unavailable"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v8, v0}, Lapp/flux/phone/Line;->diagnostics(Ljava/lang/String;)V

    .line 456
    if-eqz v9, :cond_b

    sget-object v0, Lapp/flux/phone/Line;->ui:Lapp/flux/phone/Live;

    if-nez v0, :cond_b

    invoke-virtual/range {p0 .. p0}, Lapp/flux/phone/Line;->show()V

    .line 457
    :cond_b
    return-void

    .line 429
    :cond_c
    :goto_8
    return-void
.end method
