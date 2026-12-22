.class final Lapp/flux/phone/AppSource;
.super Ljava/lang/Object;
.source "AppSource.java"


# static fields
.field static final packages:[Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 9

    .line 4
    nop

    .line 5
    nop

    .line 6
    nop

    .line 7
    nop

    .line 8
    nop

    .line 9
    nop

    .line 10
    nop

    .line 11
    nop

    .line 12
    nop

    .line 13
    const-string v8, "com.instagram.lite"

    const-string v0, "com.whatsapp"

    const-string v1, "com.wupp.app"

    const-string v2, "com.whatsapp.w4b"

    const-string v3, "org.telegram.messenger"

    const-string v4, "org.telegram.messenger.web"

    const-string v5, "org.thunderdog.challegram"

    const-string v6, "com.exteragram.messenger"

    const-string v7, "com.instagram.android"

    filled-new-array/range {v0 .. v8}, [Ljava/lang/String;

    move-result-object v0

    .line 4
    sput-object v0, Lapp/flux/phone/AppSource;->packages:[Ljava/lang/String;

    .line 14
    return-void
.end method

.method constructor <init>()V
    .locals 0

    .line 3
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static action(Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    .line 34
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p0, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0

    .line 35
    const-string v0, "answer|accept|answer call|accept call|\u0631\u062f|\u0627\u0644\u0631\u062f|\u0642\u0628\u0648\u0644|\u0631\u062f \u0639\u0644\u0649 \u0627\u0644\u0645\u0643\u0627\u0644\u0645\u0629"

    invoke-virtual {p0, v0}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 36
    const-string p0, "answer"

    return-object p0

    .line 37
    :cond_0
    nop

    .line 38
    nop

    .line 37
    const-string v0, "decline|decline call|reject|reject call|end|end call|hang up|hangup|\u0625\u0646\u0647\u0627\u0621|\u0627\u0646\u0647\u0627\u0621|\u0631\u0641\u0636|\u0625\u0646\u0647\u0627\u0621 \u0627\u0644\u0645\u0643\u0627\u0644\u0645\u0629|\u0631\u0641\u0636 \u0627\u0644\u0645\u0643\u0627\u0644\u0645\u0629"

    invoke-virtual {p0, v0}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v0

    .line 39
    if-eqz v0, :cond_1

    const-string p0, "end"

    return-object p0

    .line 40
    :cond_1
    nop

    .line 41
    nop

    .line 40
    const-string v0, "mute|unmute|mute microphone|unmute microphone|\u0643\u062a\u0645|\u0625\u0644\u063a\u0627\u0621 \u0627\u0644\u0643\u062a\u0645|\u0643\u062a\u0645 \u0627\u0644\u0635\u0648\u062a|\u0625\u0644\u063a\u0627\u0621 \u0643\u062a\u0645 \u0627\u0644\u0635\u0648\u062a"

    invoke-virtual {p0, v0}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result p0

    .line 41
    if-eqz p0, :cond_2

    .line 42
    const-string p0, "mute"

    return-object p0

    .line 43
    :cond_2
    const-string p0, ""

    return-object p0
.end method

.method static answerTransition(Ljava/lang/String;Ljava/lang/String;ZZLjava/lang/String;Ljava/lang/String;Z)Z
    .locals 0

    .line 24
    if-eqz p2, :cond_0

    .line 25
    if-nez p3, :cond_0

    .line 26
    if-nez p6, :cond_0

    .line 27
    invoke-virtual {p0, p4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    .line 28
    invoke-virtual {p1, p5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    .line 29
    invoke-virtual {p5}, Ljava/lang/String;->isEmpty()Z

    move-result p0

    if-nez p0, :cond_0

    .line 30
    invoke-static {p4}, Lapp/flux/phone/AppSource;->label(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p5, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_0

    .line 24
    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method static key(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;J)Ljava/lang/String;
    .locals 1

    .line 63
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    return-object p1

    .line 65
    :cond_0
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_3

    .line 66
    if-eqz p2, :cond_2

    invoke-virtual {p2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_1

    goto :goto_0

    :cond_1
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p3, "@"

    invoke-direct {p1, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    goto :goto_1

    :cond_2
    :goto_0
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p2, "#"

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p3, p4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p1

    :goto_1
    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    goto :goto_2

    .line 67
    :cond_3
    nop

    .line 64
    :goto_2
    nop

    .line 68
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-static {p0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    invoke-direct {p2, p0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string p0, "|"

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static label(Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    .line 54
    const-string v0, "instagram"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    const-string p0, "Instagram"

    return-object p0

    .line 55
    :cond_0
    const-string v0, "exteragram"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_1

    const-string p0, "Exteragram"

    return-object p0

    .line 56
    :cond_1
    const-string v0, "telegram"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_6

    const-string v0, "challegram"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_2

    goto :goto_1

    .line 57
    :cond_2
    const-string v0, "com.whatsapp.w4b"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    const-string p0, "WhatsApp Business"

    return-object p0

    .line 58
    :cond_3
    const-string v0, "whatsapp"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_5

    const-string v0, "com.wupp.app"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_4

    goto :goto_0

    .line 59
    :cond_4
    const-string p0, "Phone"

    return-object p0

    .line 58
    :cond_5
    :goto_0
    const-string p0, "WhatsApp"

    return-object p0

    .line 56
    :cond_6
    :goto_1
    const-string p0, "Telegram"

    return-object p0
.end method

.method static pkg(Ljava/lang/String;)Ljava/lang/String;
    .locals 6

    .line 47
    const-string v0, ""

    if-nez p0, :cond_0

    return-object v0

    .line 48
    :cond_0
    const-string v1, "/"

    const/4 v2, 0x2

    invoke-virtual {p0, v1, v2}, Ljava/lang/String;->split(Ljava/lang/String;I)[Ljava/lang/String;

    move-result-object p0

    const/4 v1, 0x0

    aget-object p0, p0, v1

    .line 49
    sget-object v2, Lapp/flux/phone/AppSource;->packages:[Ljava/lang/String;

    array-length v3, v2

    :goto_0
    if-lt v1, v3, :cond_1

    .line 50
    return-object v0

    .line 49
    :cond_1
    aget-object v4, v2, v1

    invoke-virtual {v4, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_2

    return-object v4

    :cond_2
    add-int/lit8 v1, v1, 0x1

    goto :goto_0
.end method

.method static same(Ljava/lang/String;JILjava/lang/String;Ljava/lang/String;JILjava/lang/String;)Z
    .locals 2

    .line 80
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_2

    .line 81
    invoke-virtual {p0, p5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_2

    .line 82
    sub-long/2addr p1, p6

    invoke-static {p1, p2}, Ljava/lang/Math;->abs(J)J

    move-result-wide p0

    const-wide/16 p5, 0x1388

    cmp-long p0, p0, p5

    if-gez p0, :cond_2

    .line 83
    const/4 p0, 0x2

    const/4 p1, 0x1

    if-ne p3, p0, :cond_0

    move p2, p1

    goto :goto_0

    :cond_0
    move p2, v1

    :goto_0
    if-ne p8, p0, :cond_1

    move p0, p1

    goto :goto_1

    :cond_1
    move p0, v1

    :goto_1
    if-ne p2, p0, :cond_2

    .line 84
    invoke-virtual {p4, p9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_2

    .line 80
    return p1

    :cond_2
    return v1
.end method
