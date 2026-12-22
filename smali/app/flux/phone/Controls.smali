.class final Lapp/flux/phone/Controls;
.super Ljava/lang/Object;
.source "Controls.java"


# static fields
.field static final icons:[I

.field static final names:[Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 7

    .line 4
    nop

    .line 5
    const-string v5, "Add call"

    const-string v6, "Bluetooth"

    const-string v0, "Mute"

    const-string v1, "Keypad"

    const-string v2, "Speaker"

    const-string v3, "More"

    const-string v4, "Hold"

    filled-new-array/range {v0 .. v6}, [Ljava/lang/String;

    move-result-object v0

    .line 4
    sput-object v0, Lapp/flux/phone/Controls;->names:[Ljava/lang/String;

    .line 7
    const/4 v0, 0x7

    new-array v0, v0, [I

    fill-array-data v0, :array_0

    sput-object v0, Lapp/flux/phone/Controls;->icons:[I

    return-void

    :array_0
    .array-data 4
        0xe02b
        0xe0bc
        0xe050
        0xe5d4
        0xe034
        0xe97c
        0xe1a7
    .end array-data
.end method

.method constructor <init>()V
    .locals 0

    .line 3
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static pick(Ljava/lang/String;II)Ljava/lang/String;
    .locals 2

    .line 19
    invoke-static {p0}, Lapp/flux/phone/Controls;->valid(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->toCharArray()[C

    move-result-object p0

    .line 20
    add-int/lit8 p2, p2, 0x30

    int-to-char p2, p2

    .line 21
    const/4 v0, 0x0

    :goto_0
    const/4 v1, 0x4

    if-lt v0, v1, :cond_0

    .line 22
    aput-char p2, p0, p1

    .line 23
    new-instance p1, Ljava/lang/String;

    invoke-direct {p1, p0}, Ljava/lang/String;-><init>([C)V

    invoke-static {p1}, Lapp/flux/phone/Controls;->valid(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 21
    :cond_0
    aget-char v1, p0, v0

    if-ne v1, p2, :cond_1

    aget-char v1, p0, p1

    aput-char v1, p0, v0

    :cond_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0
.end method

.method static valid(Ljava/lang/String;)Ljava/lang/String;
    .locals 5

    .line 10
    const-string v0, "0123"

    if-eqz p0, :cond_4

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    const/4 v2, 0x4

    if-eq v1, v2, :cond_0

    goto :goto_2

    .line 11
    :cond_0
    const/4 v1, 0x0

    :goto_0
    if-lt v1, v2, :cond_1

    .line 15
    return-object p0

    .line 12
    :cond_1
    invoke-virtual {p0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v3

    .line 13
    const/16 v4, 0x30

    if-lt v3, v4, :cond_3

    const/16 v4, 0x36

    if-gt v3, v4, :cond_3

    invoke-virtual {p0, v3}, Ljava/lang/String;->indexOf(I)I

    move-result v3

    if-eq v3, v1, :cond_2

    goto :goto_1

    .line 11
    :cond_2
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 13
    :cond_3
    :goto_1
    return-object v0

    .line 10
    :cond_4
    :goto_2
    return-object v0
.end method
