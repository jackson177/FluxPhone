.class final Lapp/flux/phone/Artwork;
.super Ljava/lang/Object;
.source "Artwork.java"


# direct methods
.method constructor <init>()V
    .locals 0

    .line 3
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static avatarPixels(I)I
    .locals 1

    .line 10
    const/16 v0, 0x90

    if-gt p0, v0, :cond_0

    const/16 p0, 0xc0

    goto :goto_0

    :cond_0
    const/16 v0, 0x10e

    if-gt p0, v0, :cond_1

    const/16 p0, 0x140

    goto :goto_0

    :cond_1
    const/16 v0, 0x1d6

    if-gt p0, v0, :cond_2

    const/16 p0, 0x200

    goto :goto_0

    :cond_2
    const/16 p0, 0x3c0

    :goto_0
    return p0
.end method

.method static ratio(III)D
    .locals 4

    .line 6
    int-to-double v0, p2

    invoke-static {p0, p1}, Ljava/lang/Math;->max(II)I

    move-result p2

    int-to-double v2, p2

    div-double/2addr v0, v2

    int-to-double v2, p0

    int-to-double p0, p1

    mul-double/2addr v2, p0

    const-wide p0, 0x4153d62000000000L    # 5200000.0

    div-double/2addr p0, v2

    invoke-static {p0, p1}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide p0

    invoke-static {v0, v1, p0, p1}, Ljava/lang/Math;->min(DD)D

    move-result-wide p0

    .line 5
    const-wide/high16 v0, 0x3ff0000000000000L    # 1.0

    invoke-static {v0, v1, p0, p1}, Ljava/lang/Math;->min(DD)D

    move-result-wide p0

    return-wide p0
.end method

.method static reveal(F)F
    .locals 1

    .line 14
    const v0, 0x3da3d70a    # 0.08f

    sub-float/2addr p0, v0

    const v0, 0x3f6b851f    # 0.92f

    div-float/2addr p0, v0

    const/high16 v0, 0x3f800000    # 1.0f

    invoke-static {v0, p0}, Ljava/lang/Math;->min(FF)F

    move-result p0

    const/4 v0, 0x0

    invoke-static {v0, p0}, Ljava/lang/Math;->max(FF)F

    move-result p0

    return p0
.end method
