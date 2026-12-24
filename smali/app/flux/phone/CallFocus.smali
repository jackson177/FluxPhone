.class final Lapp/flux/phone/CallFocus;
.super Ljava/lang/Object;
.source "CallFocus.java"


# direct methods
.method private constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static hold(Landroid/content/Context;)V
    .locals 1

    const/4 v0, 0x1

    invoke-static {p0, v0}, Lapp/flux/phone/FluxCards;->holdCallAudio(Landroid/content/Context;Z)V

    return-void
.end method

.method static check(Landroid/content/Context;)V
    .locals 1

    const/4 v0, 0x0

    invoke-static {p0, v0}, Lapp/flux/phone/FluxCards;->holdCallAudio(Landroid/content/Context;Z)V

    return-void
.end method

.method static release(Landroid/content/Context;)V
    .locals 0

    invoke-static {p0}, Lapp/flux/phone/FluxCards;->releaseCallAudio(Landroid/content/Context;)V

    return-void
.end method
