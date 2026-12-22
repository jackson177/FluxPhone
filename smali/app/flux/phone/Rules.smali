.class final Lapp/flux/phone/Rules;
.super Ljava/lang/Object;
.source "Rules.java"


# direct methods
.method constructor <init>()V
    .locals 0

    .line 7
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static busy(ZZILjava/lang/String;)Z
    .locals 1

    .line 9
    const/4 v0, 0x0

    if-eqz p0, :cond_5

    if-eqz p1, :cond_0

    goto :goto_1

    .line 10
    :cond_0
    const/4 p0, 0x7

    const/4 p1, 0x1

    if-eq p2, p0, :cond_4

    const/4 p0, 0x6

    if-ne p2, p0, :cond_1

    goto :goto_0

    .line 11
    :cond_1
    if-eq p2, p1, :cond_2

    const/4 p0, 0x3

    if-eq p2, p0, :cond_2

    if-eqz p2, :cond_2

    const/16 p0, 0x9

    if-eq p2, p0, :cond_2

    return v0

    .line 12
    :cond_2
    sget-object p0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p3, p0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0

    const/16 p2, 0x5f

    const/16 p3, 0x20

    invoke-virtual {p0, p2, p3}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object p0

    .line 13
    const-string p2, "user busy"

    invoke-virtual {p0, p2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p2

    if-nez p2, :cond_3

    .line 14
    const-string p2, "line busy"

    invoke-virtual {p0, p2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p2

    if-nez p2, :cond_3

    .line 15
    const-string p2, "call rejected"

    invoke-virtual {p0, p2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p2

    if-nez p2, :cond_3

    .line 16
    const-string p2, "call declined"

    invoke-virtual {p0, p2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p2

    if-nez p2, :cond_3

    .line 17
    const-string p2, "486 busy"

    invoke-virtual {p0, p2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p2

    if-nez p2, :cond_3

    .line 18
    const-string p2, "\u0645\u0634\u063a\u0648\u0644"

    invoke-virtual {p0, p2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    if-nez p0, :cond_3

    .line 13
    return v0

    :cond_3
    return p1

    .line 10
    :cond_4
    :goto_0
    return p1

    .line 9
    :cond_5
    :goto_1
    return v0
.end method

.method static expire(JJIZ)Z
    .locals 4

    .line 36
    const/4 v0, 0x0

    const/4 v1, 0x1

    if-ne p4, v1, :cond_0

    const/4 p4, 0x7

    goto :goto_0

    :cond_0
    const/4 v2, 0x2

    if-ne p4, v2, :cond_1

    const/16 p4, 0x1e

    goto :goto_0

    :cond_1
    const/4 v2, 0x3

    if-ne p4, v2, :cond_2

    const/16 p4, 0x5a

    goto :goto_0

    :cond_2
    move p4, v0

    .line 37
    :goto_0
    if-lez p4, :cond_3

    if-nez p5, :cond_3

    const-wide/16 v2, 0x0

    cmp-long p5, p2, v2

    if-lez p5, :cond_3

    sub-long/2addr p0, p2

    int-to-long p2, p4

    const-wide/32 p4, 0x5265c00

    mul-long/2addr p2, p4

    cmp-long p0, p0, p2

    if-lez p0, :cond_3

    return v1

    :cond_3
    return v0
.end method

.method static matches(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z
    .locals 6

    .line 28
    const-string v0, "[,;\\s]+"

    invoke-virtual {p2, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p2

    array-length v0, p2

    const/4 v1, 0x0

    move v2, v1

    :goto_0
    if-lt v2, v0, :cond_0

    .line 32
    return v1

    .line 28
    :cond_0
    aget-object v3, p2, v2

    .line 29
    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v4

    const/4 v5, 0x2

    if-lt v4, v5, :cond_3

    const-string v4, "[+]?[0-9]+"

    invoke-virtual {v3, v4}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_1

    goto :goto_1

    .line 30
    :cond_1
    invoke-virtual {p0, v3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_2

    invoke-virtual {p1, v3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_3

    :cond_2
    const/4 p0, 0x1

    return p0

    .line 28
    :cond_3
    :goto_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0
.end method

.method static result(ZZILjava/lang/String;Z)Z
    .locals 0

    .line 23
    invoke-static {p0, p1, p2, p3}, Lapp/flux/phone/Rules;->busy(ZZILjava/lang/String;)Z

    move-result p3

    if-nez p3, :cond_1

    .line 24
    if-eqz p4, :cond_0

    if-eqz p0, :cond_0

    if-nez p1, :cond_0

    const/4 p0, 0x3

    if-eq p2, p0, :cond_1

    .line 23
    :cond_0
    const/4 p0, 0x0

    return p0

    :cond_1
    const/4 p0, 0x1

    return p0
.end method
