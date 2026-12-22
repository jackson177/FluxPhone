.class final Lapp/flux/phone/Digits;
.super Ljava/lang/Object;
.source "Digits.java"


# static fields
.field static final arabic:[Ljava/lang/String;

.field static final keys:[Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 11

    .line 7
    nop

    .line 8
    const-string v8, "\u0645\u0646\u0647"

    const-string v9, "\u0648\u064a"

    const-string v0, ""

    const-string v1, ""

    const-string v2, "\u0627\u0628\u062a"

    const-string v3, "\u062b\u062c\u062d\u062e"

    const-string v4, "\u062f\u0630\u0631\u0632"

    const-string v5, "\u0633\u0634\u0635\u0636"

    const-string v6, "\u0637\u0638\u0639\u063a"

    const-string v7, "\u0641\u0642\u0643\u0644"

    filled-new-array/range {v0 .. v9}, [Ljava/lang/String;

    move-result-object v0

    .line 7
    sput-object v0, Lapp/flux/phone/Digits;->arabic:[Ljava/lang/String;

    .line 10
    nop

    .line 11
    nop

    .line 12
    nop

    .line 13
    nop

    .line 14
    nop

    .line 15
    nop

    .line 16
    nop

    .line 17
    nop

    .line 18
    nop

    .line 19
    nop

    .line 20
    const-string v10, "WXYZ\u0648\u064a\u0649\u0624\u0626"

    const-string v1, ""

    const-string v2, ""

    const-string v3, "ABC\u0627\u0628\u0623\u062a\u0622\u0625\u0629\u0621"

    const-string v4, "DEF\u062b\u062c\u062d\u062e"

    const-string v5, "GHI\u062f\u0630\u0631\u0632"

    const-string v6, "JKL\u0633\u0634\u0635\u0636"

    const-string v7, "MNO\u0637\u0638\u0639\u063a"

    const-string v8, "PQRS\u0641\u0642\u0643\u0644"

    const-string v9, "TUV\u0645\u0646\u0647"

    filled-new-array/range {v1 .. v10}, [Ljava/lang/String;

    move-result-object v0

    .line 10
    sput-object v0, Lapp/flux/phone/Digits;->keys:[Ljava/lang/String;

    .line 21
    return-void
.end method

.method constructor <init>()V
    .locals 0

    .line 6
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static only(Ljava/lang/String;)Ljava/lang/String;
    .locals 5

    .line 42
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 43
    invoke-virtual {p0}, Ljava/lang/String;->toCharArray()[C

    move-result-object p0

    array-length v1, p0

    const/4 v2, 0x0

    :goto_0
    if-lt v2, v1, :cond_0

    .line 47
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 43
    :cond_0
    aget-char v3, p0, v2

    .line 44
    const/16 v4, 0xa

    invoke-static {v3, v4}, Ljava/lang/Character;->digit(CI)I

    move-result v3

    .line 45
    if-ltz v3, :cond_1

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 43
    :cond_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0
.end method

.method static score(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)I
    .locals 2

    .line 51
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    const/4 v1, -0x1

    if-eqz v0, :cond_0

    return v1

    .line 53
    :cond_0
    invoke-virtual {p2, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 54
    const/16 p0, 0xa

    goto :goto_0

    .line 55
    :cond_1
    invoke-virtual {p1, p0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 56
    const/16 p0, 0x8

    goto :goto_0

    .line 57
    :cond_2
    invoke-virtual {p2, p0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_3

    const/4 p0, 0x6

    goto :goto_0

    :cond_3
    invoke-virtual {p1, p0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_4

    const/4 p0, 0x4

    goto :goto_0

    :cond_4
    invoke-virtual {p2, p0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    if-eqz p0, :cond_5

    const/4 p0, 0x2

    goto :goto_0

    :cond_5
    move p0, v1

    .line 52
    :goto_0
    nop

    .line 58
    if-gez p0, :cond_6

    goto :goto_1

    :cond_6
    add-int v1, p0, p3

    :goto_1
    return v1
.end method

.method static swipe(FF)I
    .locals 2

    .line 62
    invoke-static {p0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    const v1, 0x3ed70a3d    # 0.42f

    mul-float/2addr p1, v1

    cmpl-float p1, v0, p1

    if-ltz p1, :cond_1

    const/4 p1, 0x0

    cmpl-float p0, p0, p1

    if-lez p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, -0x1

    goto :goto_0

    :cond_1
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method static t9(Ljava/lang/String;)Ljava/lang/String;
    .locals 7

    .line 24
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 26
    sget-object v1, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p0, v1}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0

    sget-object v1, Ljava/text/Normalizer$Form;->NFD:Ljava/text/Normalizer$Form;

    invoke-static {p0, v1}, Ljava/text/Normalizer;->normalize(Ljava/lang/CharSequence;Ljava/text/Normalizer$Form;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->toCharArray()[C

    move-result-object p0

    array-length v1, p0

    const/4 v2, 0x0

    .line 25
    :goto_0
    if-lt v2, v1, :cond_0

    .line 38
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 26
    :cond_0
    aget-char v3, p0, v2

    .line 27
    const/16 v4, 0xa

    invoke-static {v3, v4}, Ljava/lang/Character;->digit(CI)I

    move-result v5

    .line 28
    if-ltz v5, :cond_1

    .line 29
    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 30
    goto :goto_2

    .line 32
    :cond_1
    const/4 v5, 0x2

    :goto_1
    if-lt v5, v4, :cond_2

    goto :goto_2

    .line 33
    :cond_2
    sget-object v6, Lapp/flux/phone/Digits;->keys:[Ljava/lang/String;

    aget-object v6, v6, v5

    invoke-virtual {v6, v3}, Ljava/lang/String;->indexOf(I)I

    move-result v6

    if-ltz v6, :cond_3

    .line 34
    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 35
    nop

    .line 25
    :goto_2
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 32
    :cond_3
    add-int/lit8 v5, v5, 0x1

    goto :goto_1
.end method
