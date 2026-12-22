.class final Lapp/flux/phone/Layouts;
.super Ljava/lang/Object;
.source "Layouts.java"


# direct methods
.method constructor <init>()V
    .locals 0

    .line 3
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static move(Ljava/lang/String;II)Ljava/lang/String;
    .locals 2

    .line 11
    invoke-virtual {p0}, Ljava/lang/String;->toCharArray()[C

    move-result-object v0

    .line 12
    add-int/lit8 p2, p2, 0x30

    int-to-char p2, p2

    .line 13
    invoke-virtual {p0, p2}, Ljava/lang/String;->indexOf(I)I

    move-result p0

    .line 14
    if-ltz p0, :cond_0

    aget-char v1, v0, p1

    aput-char v1, v0, p0

    .line 15
    :cond_0
    aput-char p2, v0, p1

    .line 16
    new-instance p0, Ljava/lang/String;

    invoke-direct {p0, v0}, Ljava/lang/String;-><init>([C)V

    return-object p0
.end method

.method static nav(Ljava/lang/String;)Ljava/lang/String;
    .locals 3

    .line 5
    const-string v0, "012"

    if-eqz p0, :cond_3

    const-string v1, "[01245678]{3}"

    invoke-virtual {p0, v1}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_3

    const/16 v1, 0x30

    invoke-virtual {p0, v1}, Ljava/lang/String;->indexOf(I)I

    move-result v1

    if-gez v1, :cond_0

    goto :goto_1

    .line 6
    :cond_0
    const/4 v1, 0x0

    :goto_0
    const/4 v2, 0x3

    if-lt v1, v2, :cond_1

    .line 7
    return-object p0

    .line 6
    :cond_1
    invoke-virtual {p0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v2

    invoke-virtual {p0, v2}, Ljava/lang/String;->indexOf(I)I

    move-result v2

    if-eq v2, v1, :cond_2

    return-object v0

    :cond_2
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 5
    :cond_3
    :goto_1
    return-object v0
.end method
