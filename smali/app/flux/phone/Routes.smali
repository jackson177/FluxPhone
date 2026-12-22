.class final Lapp/flux/phone/Routes;
.super Ljava/lang/Object;
.source "Routes.java"


# direct methods
.method constructor <init>()V
    .locals 0

    .line 3
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static chooser(IIZ)Z
    .locals 1

    .line 5
    const/4 v0, 0x2

    if-eq p0, v0, :cond_0

    and-int/lit8 p0, p1, 0x2

    if-nez p0, :cond_0

    if-nez p2, :cond_0

    const/4 p0, 0x0

    return p0

    :cond_0
    const/4 p0, 0x1

    return p0
.end method

.method static glyph(I)I
    .locals 0

    .line 17
    sparse-switch p0, :sswitch_data_0

    .line 25
    const p0, 0xe324

    return p0

    .line 23
    :sswitch_0
    const p0, 0xe050

    return p0

    .line 21
    :sswitch_1
    const p0, 0xe310

    return p0

    .line 19
    :sswitch_2
    const p0, 0xe1a8

    return p0

    nop

    :sswitch_data_0
    .sparse-switch
        0x2 -> :sswitch_2
        0x4 -> :sswitch_1
        0x8 -> :sswitch_0
    .end sparse-switch
.end method

.method static label(IZ)Ljava/lang/String;
    .locals 1

    .line 9
    const-string v0, "Speaker"

    if-nez p1, :cond_0

    return-object v0

    .line 10
    :cond_0
    const/4 p1, 0x2

    if-ne p0, p1, :cond_1

    const-string p0, "Bluetooth"

    return-object p0

    .line 11
    :cond_1
    const/16 p1, 0x8

    if-ne p0, p1, :cond_2

    return-object v0

    .line 12
    :cond_2
    const/4 p1, 0x4

    if-ne p0, p1, :cond_3

    const-string p0, "Headset"

    return-object p0

    .line 13
    :cond_3
    const-string p0, "Audio"

    return-object p0
.end method
