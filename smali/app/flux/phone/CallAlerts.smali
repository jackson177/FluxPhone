.class final Lapp/flux/phone/CallAlerts;
.super Ljava/lang/Object;
.source "CallAlerts.java"


# direct methods
.method constructor <init>()V
    .locals 0

    .line 3
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static audioAction(Z)Ljava/lang/String;
    .locals 0

    .line 14
    if-eqz p0, :cond_0

    const-string p0, "Unmute"

    goto :goto_0

    :cond_0
    const-string p0, "Mute"

    :goto_0
    return-object p0
.end method

.method static fullscreen(ZZZZI)Z
    .locals 0

    .line 6
    if-nez p0, :cond_0

    if-eqz p1, :cond_0

    if-eqz p2, :cond_0

    if-eqz p3, :cond_0

    const/4 p0, 0x4

    if-lt p4, p0, :cond_0

    const/4 p0, 0x0

    return p0

    :cond_0
    const/4 p0, 0x1

    return p0
.end method

.method static promote(IZZ)Z
    .locals 1

    .line 10
    const/16 v0, 0x24

    if-lt p0, v0, :cond_0

    if-eqz p1, :cond_0

    if-nez p2, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method
