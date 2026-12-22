.class final Lapp/flux/phone/Recents;
.super Ljava/lang/Object;
.source "Recents.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lapp/flux/phone/Recents$Counts;
    }
.end annotation


# instance fields
.field private final groups:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lapp/flux/phone/Recents$Counts;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method constructor <init>()V
    .locals 1

    .line 5
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 31
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lapp/flux/phone/Recents;->groups:Ljava/util/Map;

    .line 5
    return-void
.end method

.method static synthetic lambda$0(Ljava/lang/String;)Lapp/flux/phone/Recents$Counts;
    .locals 0

    .line 35
    new-instance p0, Lapp/flux/phone/Recents$Counts;

    invoke-direct {p0}, Lapp/flux/phone/Recents$Counts;-><init>()V

    return-object p0
.end method

.method static mixed(II)I
    .locals 1

    .line 11
    xor-int/2addr p0, p1

    .line 12
    ushr-int/lit8 p1, p0, 0x10

    xor-int/2addr p0, p1

    .line 13
    const p1, 0x7feb352d

    mul-int/2addr p0, p1

    .line 14
    ushr-int/lit8 p1, p0, 0xf

    xor-int/2addr p0, p1

    .line 15
    const p1, -0x7b935975

    mul-int/2addr p0, p1

    .line 16
    ushr-int/lit8 p1, p0, 0x10

    xor-int/2addr p0, p1

    .line 17
    const p1, 0x7fffffff

    and-int/2addr p0, p1

    const/4 p1, 0x7

    rem-int/2addr p0, p1

    .line 18
    const/4 v0, 0x6

    if-ne p0, v0, :cond_0

    goto :goto_0

    :cond_0
    move p1, p0

    :goto_0
    return p1
.end method

.method static navigation(Ljava/lang/String;Z)Ljava/lang/String;
    .locals 2

    .line 41
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-static {p0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    if-eqz p1, :cond_0

    const-string p1, "8"

    invoke-virtual {p0, p1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    if-nez p0, :cond_0

    goto :goto_0

    :cond_0
    const-string p1, ""

    :goto_0
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, "3"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static replace(ZZZ)Z
    .locals 0

    .line 7
    if-eqz p0, :cond_1

    if-eqz p2, :cond_0

    if-eqz p1, :cond_1

    :cond_0
    const/4 p0, 0x0

    return p0

    :cond_1
    const/4 p0, 0x1

    return p0
.end method


# virtual methods
.method take(Ljava/lang/String;Ljava/lang/String;I)Lapp/flux/phone/Recents$Counts;
    .locals 2

    .line 35
    invoke-virtual {p2}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    new-instance p1, Lapp/flux/phone/Recents$Counts;

    invoke-direct {p1}, Lapp/flux/phone/Recents$Counts;-><init>()V

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lapp/flux/phone/Recents;->groups:Ljava/util/Map;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {v1, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string p1, "|"

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    new-instance p2, Lapp/flux/phone/Recents$$ExternalSyntheticLambda0;

    invoke-direct {p2}, Lapp/flux/phone/Recents$$ExternalSyntheticLambda0;-><init>()V

    invoke-interface {v0, p1, p2}, Ljava/util/Map;->computeIfAbsent(Ljava/lang/Object;Ljava/util/function/Function;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lapp/flux/phone/Recents$Counts;

    .line 34
    :goto_0
    nop

    .line 36
    invoke-virtual {p1, p3}, Lapp/flux/phone/Recents$Counts;->add(I)V

    .line 37
    return-object p1
.end method
