.class final Lapp/flux/phone/CallFocus;
.super Ljava/lang/Object;
.source "CallFocus.java"


# direct methods
.method private constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static isCellularCall(Landroid/telecom/Call;)Z
    .locals 1

    if-nez p0, :cond_check

    const/4 v0, 0x0

    return v0

    :cond_check
    invoke-static {p0}, Lapp/flux/phone/Connect;->source(Landroid/telecom/Call;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_yes

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    return v0

    :cond_yes
    const/4 v0, 0x1

    return v0
.end method

.method static hasCellularCall()Z
    .locals 1

    invoke-static {}, Lapp/flux/phone/Line;->main()Landroid/telecom/Call;

    move-result-object v0

    invoke-static {v0}, Lapp/flux/phone/CallFocus;->isCellularCall(Landroid/telecom/Call;)Z

    move-result v0

    return v0
.end method

.method static holdIfCellular(Landroid/content/Context;Landroid/telecom/Call;)V
    .locals 1

    invoke-static {p1}, Lapp/flux/phone/CallFocus;->isCellularCall(Landroid/telecom/Call;)Z

    move-result v0

    if-eqz v0, :cond_release

    const/4 v0, 0x1

    invoke-static {p0, v0}, Lapp/flux/phone/FluxCards;->holdCallAudio(Landroid/content/Context;Z)V

    return-void

    :cond_release
    invoke-static {p0}, Lapp/flux/phone/FluxCards;->releaseCallAudio(Landroid/content/Context;)V

    return-void
.end method

.method static hold(Landroid/content/Context;)V
    .locals 1

    invoke-static {}, Lapp/flux/phone/CallFocus;->hasCellularCall()Z

    move-result v0

    if-eqz v0, :cond_release

    const/4 v0, 0x1

    invoke-static {p0, v0}, Lapp/flux/phone/FluxCards;->holdCallAudio(Landroid/content/Context;Z)V

    return-void

    :cond_release
    invoke-static {p0}, Lapp/flux/phone/FluxCards;->releaseCallAudio(Landroid/content/Context;)V

    return-void
.end method

.method static check(Landroid/content/Context;)V
    .locals 1

    invoke-static {}, Lapp/flux/phone/CallFocus;->hasCellularCall()Z

    move-result v0

    if-eqz v0, :cond_release

    const/4 v0, 0x0

    invoke-static {p0, v0}, Lapp/flux/phone/FluxCards;->holdCallAudio(Landroid/content/Context;Z)V

    return-void

    :cond_release
    invoke-static {p0}, Lapp/flux/phone/FluxCards;->releaseCallAudio(Landroid/content/Context;)V

    return-void
.end method

.method static release(Landroid/content/Context;)V
    .locals 0

    invoke-static {p0}, Lapp/flux/phone/FluxCards;->releaseCallAudio(Landroid/content/Context;)V

    return-void
.end method
