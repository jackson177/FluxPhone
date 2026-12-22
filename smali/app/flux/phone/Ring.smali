.class final Lapp/flux/phone/Ring;
.super Ljava/lang/Object;
.source "Ring.java"


# static fields
.field static final hints:[Ljava/lang/String;

.field static final names:[Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 4

    .line 4
    const-string v0, "Two-way slide"

    const-string v1, "Swipe up"

    const-string v2, "Tap buttons"

    const-string v3, "Slide right"

    filled-new-array {v2, v3, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lapp/flux/phone/Ring;->names:[Ljava/lang/String;

    .line 5
    nop

    .line 6
    nop

    .line 7
    nop

    .line 8
    nop

    .line 9
    const-string v0, "Swipe up to answer"

    const-string v1, "Tap to decline or answer"

    const-string v2, "Slide right to answer"

    const-string v3, "Left to decline \u2022 Right to answer"

    filled-new-array {v1, v2, v3, v0}, [Ljava/lang/String;

    move-result-object v0

    .line 5
    sput-object v0, Lapp/flux/phone/Ring;->hints:[Ljava/lang/String;

    .line 10
    return-void
.end method

.method constructor <init>()V
    .locals 0

    .line 3
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static nextShape(II)I
    .locals 4

    .line 13
    const/4 v0, 0x7

    new-array v1, v0, [I

    const/4 v2, 0x1

    aput v2, v1, v2

    const/4 v2, 0x2

    aput v2, v1, v2

    const/4 v2, 0x3

    aput v2, v1, v2

    const/4 v2, 0x4

    aput v2, v1, v2

    const/4 v2, 0x5

    aput v2, v1, v2

    const/4 v2, 0x6

    aput v0, v1, v2

    .line 14
    if-ne p0, v0, :cond_0

    move v3, v2

    goto :goto_0

    :cond_0
    move v3, p0

    .line 15
    :goto_0
    if-ltz v3, :cond_2

    if-ge v3, v0, :cond_2

    if-eq p0, v2, :cond_2

    .line 16
    rem-int/2addr p1, v2

    .line 17
    if-lt p1, v3, :cond_1

    add-int/lit8 p1, p1, 0x1

    :cond_1
    aget p0, v1, p1

    return p0

    .line 19
    :cond_2
    rem-int/2addr p1, v0

    aget p0, v1, p1

    return p0
.end method

.method static result(IFFF)I
    .locals 5

    .line 23
    const/4 v0, 0x0

    const/4 v1, 0x1

    if-lt p0, v1, :cond_3

    .line 24
    const/4 v2, 0x3

    if-gt p0, v2, :cond_3

    .line 25
    const/4 v2, 0x0

    cmpg-float v3, p3, v2

    if-lez v3, :cond_3

    .line 26
    invoke-static {p1}, Ljava/lang/Math;->abs(F)F

    move-result v3

    const v4, 0x3f3851ec    # 0.72f

    mul-float/2addr p3, v4

    cmpg-float p3, v3, p3

    if-ltz p3, :cond_3

    .line 27
    invoke-static {p2}, Ljava/lang/Math;->abs(F)F

    move-result p2

    invoke-static {p1}, Ljava/lang/Math;->abs(F)F

    move-result p3

    cmpl-float p2, p2, p3

    if-lez p2, :cond_0

    goto :goto_1

    .line 28
    :cond_0
    cmpl-float p1, p1, v2

    if-lez p1, :cond_1

    move v0, v1

    goto :goto_0

    :cond_1
    const/4 p1, 0x2

    if-ne p0, p1, :cond_2

    const/4 v0, -0x1

    :cond_2
    :goto_0
    return v0

    .line 27
    :cond_3
    :goto_1
    return v0
.end method
