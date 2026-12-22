.class final Lapp/flux/phone/OldCalls;
.super Ljava/lang/Object;
.source "OldCalls.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lapp/flux/phone/OldCalls$Row;
    }
.end annotation


# static fields
.field static final DATE:Ljava/util/regex/Pattern;

.field static final DURATION:Ljava/util/regex/Pattern;

.field static final EVENT:Ljava/util/regex/Pattern;


# instance fields
.field final data:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lapp/flux/phone/OldCalls$Row;",
            ">;"
        }
    .end annotation
.end field

.field me:Ljava/lang/String;

.field final monthFirst:Z

.field skipped:I


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 158
    nop

    .line 157
    const-string v0, "^\\[?(\\d{1,4})[./-](\\d{1,2})[./-](\\d{1,4})[,\u060c ]+ *(\\d{1,2}):(\\d{2})(?::(\\d{2}))? *([aApP][mM]|\u0635|\u0645)?\\]? *(?:- *)?(.+)$"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    .line 156
    sput-object v0, Lapp/flux/phone/OldCalls;->DATE:Ljava/util/regex/Pattern;

    .line 162
    nop

    .line 165
    nop

    .line 161
    const-string v0, "^(?:(.{1,100}?): *)?((?:missed |outgoing |incoming )?(?:voice|audio|video|group voice|group video) call|missed call|\u0645\u0643\u0627\u0644\u0645\u0629 (?:\u0635\u0648\u062a\u064a\u0629|\u0641\u064a\u062f\u064a\u0648)(?: \u0641\u0627\u0626\u062a\u0629| \u0644\u0645 \u064a\u062a\u0645 \u0627\u0644\u0631\u062f \u0639\u0644\u064a\u0647\u0627)?|\u0645\u0643\u0627\u0644\u0645\u0629 \u0641\u0627\u0626\u062a\u0629)(?:[\u060c, .\u00b7-]+(.+?))?[.]?$"

    const/4 v1, 0x2

    invoke-static {v0, v1}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;I)Ljava/util/regex/Pattern;

    move-result-object v0

    .line 160
    sput-object v0, Lapp/flux/phone/OldCalls;->EVENT:Ljava/util/regex/Pattern;

    .line 168
    nop

    .line 170
    nop

    .line 167
    const-string v0, "(\\d+) *(hours?|hrs?|h|minutes?|mins?|m|seconds?|secs?|s|\u0633\u0627\u0639\u0627\u062a|\u0633\u0627\u0639\u0629|\u062f\u0642\u0627\u0626\u0642|\u062f\u0642\u064a\u0642\u0629|\u062f|\u062b\u0627\u0646\u064a\u0629|\u062b\u0648\u0627\u0646\u064a|\u062b\u0648\u0627\u0646|\u062b)(?![a-z])"

    invoke-static {v0, v1}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;I)Ljava/util/regex/Pattern;

    move-result-object v0

    .line 166
    sput-object v0, Lapp/flux/phone/OldCalls;->DURATION:Ljava/util/regex/Pattern;

    .line 170
    return-void
.end method

.method constructor <init>(Z)V
    .locals 1

    .line 27
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 22
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lapp/flux/phone/OldCalls;->data:Ljava/util/List;

    .line 24
    const-string v0, ""

    iput-object v0, p0, Lapp/flux/phone/OldCalls;->me:Ljava/lang/String;

    .line 28
    iput-boolean p1, p0, Lapp/flux/phone/OldCalls;->monthFirst:Z

    .line 29
    return-void
.end method

.method static clean(Ljava/lang/String;)Ljava/lang/String;
    .locals 6

    .line 173
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 174
    invoke-virtual {p0}, Ljava/lang/String;->toCharArray()[C

    move-result-object p0

    array-length v1, p0

    const/4 v2, 0x0

    :goto_0
    if-lt v2, v1, :cond_0

    .line 179
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 174
    :cond_0
    aget-char v3, p0, v2

    .line 175
    invoke-static {v3}, Ljava/lang/Character;->getType(C)I

    move-result v4

    const/16 v5, 0x10

    if-ne v4, v5, :cond_1

    goto :goto_2

    .line 176
    :cond_1
    const/16 v4, 0xa

    invoke-static {v3, v4}, Ljava/lang/Character;->digit(CI)I

    move-result v4

    .line 177
    if-ltz v4, :cond_2

    add-int/lit8 v4, v4, 0x30

    int-to-char v3, v4

    goto :goto_1

    :cond_2
    invoke-static {v3}, Ljava/lang/Character;->isSpaceChar(C)Z

    move-result v4

    if-eqz v4, :cond_3

    const/16 v3, 0x20

    :cond_3
    :goto_1
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 174
    :goto_2
    add-int/lit8 v2, v2, 0x1

    goto :goto_0
.end method

.method static fingerprint(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;J)Ljava/lang/String;
    .locals 1

    .line 247
    invoke-static {p0}, Lapp/flux/phone/AppSource;->label(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 248
    const-string v0, "Exteragram"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const-string p0, "Telegram"

    .line 250
    :cond_0
    invoke-virtual {p2}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_1

    sget-object p2, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p1, p2}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    :cond_1
    const-string p1, "[^0-9]"

    const-string v0, ""

    invoke-virtual {p2, p1, v0}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 249
    :goto_0
    nop

    .line 251
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-static {p0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    invoke-direct {p2, p0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string p0, "|"

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-wide/16 p1, 0x3e8

    div-long/2addr p3, p1

    invoke-virtual {p0, p3, p4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static label(I)Ljava/lang/String;
    .locals 1

    .line 11
    const/4 v0, 0x1

    if-ne p0, v0, :cond_0

    .line 12
    const-string p0, "Incoming"

    goto :goto_0

    .line 13
    :cond_0
    const/4 v0, 0x2

    if-ne p0, v0, :cond_1

    const-string p0, "Outgoing"

    goto :goto_0

    :cond_1
    const/4 v0, 0x3

    if-ne p0, v0, :cond_2

    const-string p0, "Missed"

    goto :goto_0

    :cond_2
    const/4 v0, 0x5

    if-ne p0, v0, :cond_3

    const-string p0, "Declined"

    goto :goto_0

    :cond_3
    const-string p0, "App call"

    .line 11
    :goto_0
    return-object p0
.end method

.method static n(Ljava/util/regex/Matcher;I)I
    .locals 1

    .line 183
    invoke-virtual {p0, p1}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_0

    const/4 p0, 0x0

    goto :goto_0

    :cond_0
    invoke-virtual {p0, p1}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p0

    :goto_0
    return p0
.end method

.method static numeric(Ljava/lang/String;)J
    .locals 2

    .line 60
    :try_start_0
    invoke-static {p0}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-wide v0

    .line 61
    :catch_0
    move-exception p0

    .line 62
    const-wide/16 v0, 0x0

    return-wide v0
.end method

.method static timestamp(J)J
    .locals 2

    .line 32
    const-wide/32 v0, 0x3b9aca00

    cmp-long v0, p0, v0

    if-ltz v0, :cond_2

    const-wide v0, 0x3bb2cc3d800L

    cmp-long v0, p0, v0

    if-lez v0, :cond_0

    goto :goto_0

    .line 33
    :cond_0
    const-wide v0, 0xf4865700L

    cmp-long v0, p0, v0

    if-gez v0, :cond_1

    const-wide/16 v0, 0x3e8

    mul-long/2addr p0, v0

    :cond_1
    return-wide p0

    .line 32
    :cond_2
    :goto_0
    const-wide/16 p0, 0x0

    return-wide p0
.end method

.method static value(Landroid/util/JsonReader;)Ljava/lang/String;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 53
    invoke-virtual {p0}, Landroid/util/JsonReader;->peek()Landroid/util/JsonToken;

    move-result-object v0

    sget-object v1, Landroid/util/JsonToken;->STRING:Landroid/util/JsonToken;

    if-eq v0, v1, :cond_1

    invoke-virtual {p0}, Landroid/util/JsonReader;->peek()Landroid/util/JsonToken;

    move-result-object v0

    sget-object v1, Landroid/util/JsonToken;->NUMBER:Landroid/util/JsonToken;

    if-ne v0, v1, :cond_0

    goto :goto_0

    .line 54
    :cond_0
    invoke-virtual {p0}, Landroid/util/JsonReader;->skipValue()V

    .line 55
    const-string p0, ""

    return-object p0

    .line 53
    :cond_1
    :goto_0
    invoke-virtual {p0}, Landroid/util/JsonReader;->nextString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method add(Lapp/flux/phone/OldCalls$Row;)V
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 37
    iget-wide v0, p1, Lapp/flux/phone/OldCalls$Row;->at:J

    const-wide v2, 0xe8d4a51000L

    cmp-long v0, v0, v2

    if-ltz v0, :cond_5

    .line 38
    iget-wide v0, p1, Lapp/flux/phone/OldCalls$Row;->at:J

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    const-wide/32 v4, 0x5265c00

    add-long/2addr v2, v4

    cmp-long v0, v0, v2

    if-gtz v0, :cond_5

    .line 39
    iget-wide v0, p1, Lapp/flux/phone/OldCalls$Row;->seconds:J

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-ltz v0, :cond_5

    .line 40
    iget-wide v0, p1, Lapp/flux/phone/OldCalls$Row;->seconds:J

    const-wide/32 v2, 0x93a80

    cmp-long v0, v0, v2

    if-lez v0, :cond_0

    goto :goto_1

    .line 44
    :cond_0
    iget-object v0, p0, Lapp/flux/phone/OldCalls;->data:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    const/16 v1, 0x7530

    if-ge v0, v1, :cond_4

    .line 46
    iget-object v0, p1, Lapp/flux/phone/OldCalls$Row;->name:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    const-string v1, "[\\p{Cntrl}]"

    const-string v2, " "

    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p1, Lapp/flux/phone/OldCalls$Row;->name:Ljava/lang/String;

    .line 47
    iget-object v0, p1, Lapp/flux/phone/OldCalls$Row;->name:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_2

    iget-object v0, p1, Lapp/flux/phone/OldCalls$Row;->num:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_1

    const-string v0, "Unknown caller"

    goto :goto_0

    :cond_1
    iget-object v0, p1, Lapp/flux/phone/OldCalls$Row;->num:Ljava/lang/String;

    :goto_0
    iput-object v0, p1, Lapp/flux/phone/OldCalls$Row;->name:Ljava/lang/String;

    .line 48
    :cond_2
    iget-object v0, p1, Lapp/flux/phone/OldCalls$Row;->name:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    const/16 v1, 0x8c

    if-le v0, v1, :cond_3

    iget-object v0, p1, Lapp/flux/phone/OldCalls$Row;->name:Ljava/lang/String;

    const/4 v2, 0x0

    invoke-virtual {v0, v2, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p1, Lapp/flux/phone/OldCalls$Row;->name:Ljava/lang/String;

    .line 49
    :cond_3
    iget-object v0, p0, Lapp/flux/phone/OldCalls;->data:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 50
    return-void

    .line 45
    :cond_4
    new-instance p1, Ljava/io/IOException;

    const-string v0, "Choose fewer chats. The import limit is 30,000 calls."

    invoke-direct {p1, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 41
    :cond_5
    :goto_1
    iget p1, p0, Lapp/flux/phone/OldCalls;->skipped:I

    add-int/lit8 p1, p1, 0x1

    iput p1, p0, Lapp/flux/phone/OldCalls;->skipped:I

    .line 42
    return-void
.end method

.method chat(Landroid/util/JsonReader;Z)V
    .locals 11
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 73
    nop

    .line 74
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 75
    invoke-virtual {p1}, Landroid/util/JsonReader;->beginObject()V

    .line 76
    const-string v1, ""

    move-object v2, v1

    move-object v3, v2

    move-object v4, v3

    :goto_0
    invoke-virtual {p1}, Landroid/util/JsonReader;->hasNext()Z

    move-result v5

    const/4 v6, 0x0

    if-nez v5, :cond_8

    .line 139
    invoke-virtual {p1}, Landroid/util/JsonReader;->endObject()V

    .line 140
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :goto_1
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result p1

    if-nez p1, :cond_0

    .line 154
    return-void

    .line 140
    :cond_0
    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lapp/flux/phone/OldCalls$Row;

    .line 141
    iput-object v3, p1, Lapp/flux/phone/OldCalls$Row;->name:Ljava/lang/String;

    .line 142
    iget-object p2, p1, Lapp/flux/phone/OldCalls$Row;->actor:Ljava/lang/String;

    invoke-virtual {p2}, Ljava/lang/String;->isEmpty()Z

    move-result p2

    const/4 v0, 0x1

    if-nez p2, :cond_1

    iget-object p2, p1, Lapp/flux/phone/OldCalls$Row;->actor:Ljava/lang/String;

    invoke-virtual {p2, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_1

    move p2, v0

    goto :goto_2

    :cond_1
    move p2, v6

    .line 144
    :goto_2
    iget-object v1, p1, Lapp/flux/phone/OldCalls$Row;->actor:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_3

    .line 145
    if-nez p2, :cond_3

    .line 146
    iget-object v1, p1, Lapp/flux/phone/OldCalls$Row;->actor:Ljava/lang/String;

    iget-object v7, p0, Lapp/flux/phone/OldCalls;->me:Ljava/lang/String;

    invoke-virtual {v1, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2

    .line 147
    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_3

    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_2

    const-string v1, "personal_chat"

    invoke-virtual {v4, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_3

    .line 143
    :cond_2
    move v1, v0

    goto :goto_3

    :cond_3
    move v1, v6

    .line 148
    :goto_3
    nop

    .line 149
    if-eqz v1, :cond_4

    .line 150
    const/4 v0, 0x2

    goto :goto_4

    .line 151
    :cond_4
    if-eqz p2, :cond_6

    iget-object p2, p1, Lapp/flux/phone/OldCalls$Row;->reason:Ljava/lang/String;

    const-string v1, "missed"

    invoke-virtual {p2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_5

    const/4 v0, 0x3

    goto :goto_4

    :cond_5
    iget-object p2, p1, Lapp/flux/phone/OldCalls$Row;->reason:Ljava/lang/String;

    const-string v1, "busy"

    invoke-virtual {p2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_7

    const/4 v0, 0x5

    goto :goto_4

    :cond_6
    move v0, v6

    .line 148
    :cond_7
    :goto_4
    iput v0, p1, Lapp/flux/phone/OldCalls$Row;->type:I

    .line 152
    invoke-virtual {p0, p1}, Lapp/flux/phone/OldCalls;->add(Lapp/flux/phone/OldCalls$Row;)V

    goto :goto_1

    .line 77
    :cond_8
    invoke-virtual {p1}, Landroid/util/JsonReader;->nextName()Ljava/lang/String;

    move-result-object v5

    .line 78
    const-string v7, "name"

    invoke-virtual {v5, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_9

    invoke-static {p1}, Lapp/flux/phone/OldCalls;->value(Landroid/util/JsonReader;)Ljava/lang/String;

    move-result-object v3

    goto/16 :goto_0

    .line 79
    :cond_9
    const-string v7, "id"

    invoke-virtual {v5, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_a

    invoke-static {p1}, Lapp/flux/phone/OldCalls;->value(Landroid/util/JsonReader;)Ljava/lang/String;

    move-result-object v2

    goto/16 :goto_0

    .line 80
    :cond_a
    const-string v7, "type"

    invoke-virtual {v5, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_b

    invoke-static {p1}, Lapp/flux/phone/OldCalls;->value(Landroid/util/JsonReader;)Ljava/lang/String;

    move-result-object v4

    goto/16 :goto_0

    .line 81
    :cond_b
    if-eqz p2, :cond_e

    const-string v8, "personal_information"

    invoke-virtual {v5, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_e

    .line 82
    invoke-virtual {p1}, Landroid/util/JsonReader;->beginObject()V

    .line 83
    nop

    :goto_5
    invoke-virtual {p1}, Landroid/util/JsonReader;->hasNext()Z

    move-result v5

    if-nez v5, :cond_c

    .line 87
    invoke-virtual {p1}, Landroid/util/JsonReader;->endObject()V

    .line 88
    goto/16 :goto_0

    .line 84
    :cond_c
    invoke-virtual {p1}, Landroid/util/JsonReader;->nextName()Ljava/lang/String;

    move-result-object v5

    const-string v6, "user_id"

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_d

    invoke-static {p1}, Lapp/flux/phone/OldCalls;->value(Landroid/util/JsonReader;)Ljava/lang/String;

    move-result-object v5

    iput-object v5, p0, Lapp/flux/phone/OldCalls;->me:Ljava/lang/String;

    goto :goto_5

    .line 85
    :cond_d
    invoke-virtual {p1}, Landroid/util/JsonReader;->skipValue()V

    goto :goto_5

    .line 88
    :cond_e
    if-eqz p2, :cond_13

    const-string v8, "chats"

    invoke-virtual {v5, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_f

    const-string v8, "left_chats"

    invoke-virtual {v5, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_13

    .line 89
    :cond_f
    invoke-virtual {p1}, Landroid/util/JsonReader;->beginObject()V

    .line 90
    nop

    :goto_6
    invoke-virtual {p1}, Landroid/util/JsonReader;->hasNext()Z

    move-result v5

    if-nez v5, :cond_10

    .line 97
    invoke-virtual {p1}, Landroid/util/JsonReader;->endObject()V

    .line 98
    goto/16 :goto_0

    .line 91
    :cond_10
    invoke-virtual {p1}, Landroid/util/JsonReader;->nextName()Ljava/lang/String;

    move-result-object v5

    const-string v7, "list"

    invoke-virtual {v5, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_12

    .line 92
    invoke-virtual {p1}, Landroid/util/JsonReader;->beginArray()V

    .line 93
    nop

    :goto_7
    invoke-virtual {p1}, Landroid/util/JsonReader;->hasNext()Z

    move-result v5

    if-nez v5, :cond_11

    .line 94
    invoke-virtual {p1}, Landroid/util/JsonReader;->endArray()V

    .line 95
    goto :goto_6

    .line 93
    :cond_11
    invoke-virtual {p0, p1, v6}, Lapp/flux/phone/OldCalls;->chat(Landroid/util/JsonReader;Z)V

    goto :goto_7

    .line 95
    :cond_12
    invoke-virtual {p1}, Landroid/util/JsonReader;->skipValue()V

    goto :goto_6

    .line 98
    :cond_13
    const-string v6, "messages"

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_1f

    .line 99
    invoke-virtual {p1}, Landroid/util/JsonReader;->beginArray()V

    .line 100
    nop

    :cond_14
    :goto_8
    invoke-virtual {p1}, Landroid/util/JsonReader;->hasNext()Z

    move-result v5

    if-nez v5, :cond_15

    .line 136
    invoke-virtual {p1}, Landroid/util/JsonReader;->endArray()V

    .line 137
    goto/16 :goto_0

    .line 101
    :cond_15
    nop

    .line 102
    new-instance v5, Lapp/flux/phone/OldCalls$Row;

    invoke-direct {v5}, Lapp/flux/phone/OldCalls$Row;-><init>()V

    .line 103
    invoke-virtual {p1}, Landroid/util/JsonReader;->beginObject()V

    .line 104
    move-object v6, v1

    move-object v8, v6

    :goto_9
    invoke-virtual {p1}, Landroid/util/JsonReader;->hasNext()Z

    move-result v9

    if-nez v9, :cond_18

    .line 129
    invoke-virtual {p1}, Landroid/util/JsonReader;->endObject()V

    .line 130
    const-string v9, "phone_call"

    invoke-virtual {v6, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_14

    invoke-virtual {v8}, Ljava/lang/String;->isEmpty()Z

    move-result v6

    if-nez v6, :cond_16

    const-string v6, "service"

    invoke-virtual {v8, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_14

    .line 131
    :cond_16
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v6

    iget-object v8, p0, Lapp/flux/phone/OldCalls;->data:Ljava/util/List;

    invoke-interface {v8}, Ljava/util/List;->size()I

    move-result v8

    add-int/2addr v6, v8

    const/16 v8, 0x7530

    if-ge v6, v8, :cond_17

    .line 133
    invoke-interface {v0, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_8

    .line 132
    :cond_17
    new-instance p1, Ljava/io/IOException;

    const-string p2, "Choose fewer chats. The import limit is 30,000 calls."

    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 105
    :cond_18
    invoke-virtual {p1}, Landroid/util/JsonReader;->nextName()Ljava/lang/String;

    move-result-object v9

    .line 106
    invoke-virtual {v9}, Ljava/lang/String;->hashCode()I

    move-result v10

    sparse-switch v10, :sswitch_data_0

    :goto_a
    goto/16 :goto_b

    :sswitch_0
    const-string v10, "duration_seconds"

    invoke-virtual {v9, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-nez v9, :cond_19

    goto :goto_a

    .line 117
    :cond_19
    invoke-static {p1}, Lapp/flux/phone/OldCalls;->value(Landroid/util/JsonReader;)Ljava/lang/String;

    move-result-object v9

    invoke-static {v9}, Lapp/flux/phone/OldCalls;->numeric(Ljava/lang/String;)J

    move-result-wide v9

    iput-wide v9, v5, Lapp/flux/phone/OldCalls$Row;->seconds:J

    .line 118
    goto :goto_9

    .line 106
    :sswitch_1
    invoke-virtual {v9, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-nez v9, :cond_1a

    goto :goto_a

    .line 111
    :cond_1a
    invoke-static {p1}, Lapp/flux/phone/OldCalls;->value(Landroid/util/JsonReader;)Ljava/lang/String;

    move-result-object v8

    .line 112
    goto :goto_9

    .line 106
    :sswitch_2
    const-string v10, "date_unixtime"

    invoke-virtual {v9, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-nez v9, :cond_1b

    goto :goto_a

    .line 114
    :cond_1b
    invoke-static {p1}, Lapp/flux/phone/OldCalls;->value(Landroid/util/JsonReader;)Ljava/lang/String;

    move-result-object v9

    invoke-static {v9}, Lapp/flux/phone/OldCalls;->numeric(Ljava/lang/String;)J

    move-result-wide v9

    invoke-static {v9, v10}, Lapp/flux/phone/OldCalls;->timestamp(J)J

    move-result-wide v9

    iput-wide v9, v5, Lapp/flux/phone/OldCalls$Row;->at:J

    .line 115
    goto :goto_9

    .line 106
    :sswitch_3
    const-string v10, "discard_reason"

    invoke-virtual {v9, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-nez v9, :cond_1c

    goto :goto_a

    .line 123
    :cond_1c
    invoke-static {p1}, Lapp/flux/phone/OldCalls;->value(Landroid/util/JsonReader;)Ljava/lang/String;

    move-result-object v9

    iput-object v9, v5, Lapp/flux/phone/OldCalls$Row;->reason:Ljava/lang/String;

    .line 124
    goto/16 :goto_9

    .line 106
    :sswitch_4
    const-string v10, "action"

    invoke-virtual {v9, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-nez v9, :cond_1d

    goto :goto_a

    .line 108
    :cond_1d
    invoke-static {p1}, Lapp/flux/phone/OldCalls;->value(Landroid/util/JsonReader;)Ljava/lang/String;

    move-result-object v6

    .line 109
    goto/16 :goto_9

    .line 106
    :sswitch_5
    const-string v10, "actor_id"

    invoke-virtual {v9, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-nez v9, :cond_1e

    goto :goto_a

    .line 120
    :cond_1e
    invoke-static {p1}, Lapp/flux/phone/OldCalls;->value(Landroid/util/JsonReader;)Ljava/lang/String;

    move-result-object v9

    const-string v10, "^user"

    invoke-virtual {v9, v10, v1}, Ljava/lang/String;->replaceFirst(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    iput-object v9, v5, Lapp/flux/phone/OldCalls$Row;->actor:Ljava/lang/String;

    .line 121
    goto/16 :goto_9

    .line 126
    :goto_b
    invoke-virtual {p1}, Landroid/util/JsonReader;->skipValue()V

    goto/16 :goto_9

    .line 137
    :cond_1f
    invoke-virtual {p1}, Landroid/util/JsonReader;->skipValue()V

    goto/16 :goto_0

    nop

    :sswitch_data_0
    .sparse-switch
        -0x6261785b -> :sswitch_5
        -0x54d081ca -> :sswitch_4
        -0x5468c6fb -> :sswitch_3
        -0x1dacd23a -> :sswitch_2
        0x368f3a -> :sswitch_1
        0x54346ad4 -> :sswitch_0
    .end sparse-switch
.end method

.method telegram(Ljava/io/Reader;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 67
    new-instance v0, Landroid/util/JsonReader;

    invoke-direct {v0, p1}, Landroid/util/JsonReader;-><init>(Ljava/io/Reader;)V

    .line 68
    const/4 p1, 0x1

    invoke-virtual {p0, v0, p1}, Lapp/flux/phone/OldCalls;->chat(Landroid/util/JsonReader;Z)V

    .line 69
    invoke-virtual {v0}, Landroid/util/JsonReader;->peek()Landroid/util/JsonToken;

    move-result-object p1

    sget-object v0, Landroid/util/JsonToken;->END_DOCUMENT:Landroid/util/JsonToken;

    if-ne p1, v0, :cond_0

    .line 70
    return-void

    .line 69
    :cond_0
    new-instance p1, Ljava/io/IOException;

    invoke-direct {p1}, Ljava/io/IOException;-><init>()V

    throw p1
.end method

.method whatsapp(Ljava/io/Reader;Ljava/lang/String;)V
    .locals 24
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 187
    move-object/from16 v1, p0

    new-instance v2, Ljava/io/BufferedReader;

    move-object/from16 v0, p1

    invoke-direct {v2, v0}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V

    .line 189
    nop

    :goto_0
    invoke-virtual {v2}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_0

    .line 244
    return-void

    .line 190
    :cond_0
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Thread;->isInterrupted()Z

    move-result v3

    if-nez v3, :cond_18

    .line 191
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v3

    const/16 v4, 0x258

    if-le v3, v4, :cond_1

    goto :goto_0

    .line 192
    :cond_1
    sget-object v3, Lapp/flux/phone/OldCalls;->DATE:Ljava/util/regex/Pattern;

    invoke-static {v0}, Lapp/flux/phone/OldCalls;->clean(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v0

    .line 193
    invoke-virtual {v0}, Ljava/util/regex/Matcher;->matches()Z

    move-result v3

    if-nez v3, :cond_2

    goto :goto_0

    .line 194
    :cond_2
    sget-object v3, Lapp/flux/phone/OldCalls;->EVENT:Ljava/util/regex/Pattern;

    const/16 v4, 0x8

    invoke-virtual {v0, v4}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v3

    .line 195
    invoke-virtual {v3}, Ljava/util/regex/Matcher;->matches()Z

    move-result v4

    if-nez v4, :cond_3

    goto :goto_0

    .line 196
    :cond_3
    const/4 v4, 0x2

    invoke-virtual {v3, v4}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v5

    sget-object v6, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v5, v6}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v5

    .line 197
    const/4 v6, 0x3

    invoke-virtual {v3, v6}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v7

    if-nez v7, :cond_4

    const-string v7, ""

    goto :goto_1

    :cond_4
    invoke-virtual {v3, v6}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v7

    sget-object v8, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v7, v8}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v7

    .line 199
    :goto_1
    const-string v8, "missed"

    invoke-virtual {v5, v8}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v9

    const/4 v10, 0x0

    const/4 v11, 0x1

    if-nez v9, :cond_5

    .line 200
    const-string v9, "\u0641\u0627\u0626\u062a\u0629"

    invoke-virtual {v5, v9}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v9

    if-nez v9, :cond_5

    .line 201
    const-string v9, "\u0644\u0645 \u064a\u062a\u0645"

    invoke-virtual {v5, v9}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v9

    if-nez v9, :cond_5

    .line 202
    invoke-virtual {v7, v8}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v8

    if-nez v8, :cond_5

    .line 198
    move v8, v10

    goto :goto_2

    :cond_5
    move v8, v11

    .line 203
    :goto_2
    const-string v9, "no answer[.]?|\u0644\u0645 \u064a\u062a\u0645 \u0627\u0644\u0631\u062f|\u0644\u0627 \u064a\u0648\u062c\u062f \u0631\u062f"

    invoke-virtual {v7, v9}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v9

    .line 204
    sget-object v12, Lapp/flux/phone/OldCalls;->DURATION:Ljava/util/regex/Pattern;

    invoke-virtual {v12, v7}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v12

    .line 205
    nop

    .line 206
    nop

    .line 207
    const-wide/16 v13, 0x0

    move v15, v10

    :goto_3
    invoke-virtual {v12}, Ljava/util/regex/Matcher;->find()Z

    move-result v16

    if-nez v16, :cond_15

    .line 214
    if-nez v15, :cond_6

    if-nez v8, :cond_6

    if-nez v9, :cond_6

    invoke-virtual {v7}, Ljava/lang/String;->isEmpty()Z

    move-result v7

    if-nez v7, :cond_6

    goto/16 :goto_0

    .line 215
    :cond_6
    if-nez v15, :cond_7

    if-nez v8, :cond_7

    if-nez v9, :cond_7

    invoke-virtual {v3, v11}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_7

    goto/16 :goto_0

    .line 216
    :cond_7
    invoke-static {v0, v11}, Lapp/flux/phone/OldCalls;->n(Ljava/util/regex/Matcher;I)I

    move-result v3

    invoke-static {v0, v4}, Lapp/flux/phone/OldCalls;->n(Ljava/util/regex/Matcher;I)I

    move-result v7

    invoke-static {v0, v6}, Lapp/flux/phone/OldCalls;->n(Ljava/util/regex/Matcher;I)I

    move-result v12

    const/4 v15, 0x4

    invoke-static {v0, v15}, Lapp/flux/phone/OldCalls;->n(Ljava/util/regex/Matcher;I)I

    move-result v15

    .line 217
    const/16 v6, 0x3e7

    if-le v3, v6, :cond_8

    move v4, v3

    goto :goto_4

    :cond_8
    move v4, v12

    .line 218
    :goto_4
    if-le v3, v6, :cond_9

    move/from16 v20, v12

    goto :goto_5

    :cond_9
    iget-boolean v12, v1, Lapp/flux/phone/OldCalls;->monthFirst:Z

    if-eqz v12, :cond_a

    move/from16 v20, v7

    goto :goto_5

    :cond_a
    move/from16 v20, v3

    .line 219
    :goto_5
    if-le v3, v6, :cond_c

    :cond_b
    goto :goto_6

    :cond_c
    iget-boolean v6, v1, Lapp/flux/phone/OldCalls;->monthFirst:Z

    if-eqz v6, :cond_b

    goto :goto_7

    .line 220
    :goto_6
    move v3, v7

    :goto_7
    const/16 v6, 0x64

    if-ge v4, v6, :cond_d

    add-int/lit16 v4, v4, 0x7d0

    :cond_d
    move/from16 v18, v4

    .line 221
    const/4 v4, 0x7

    invoke-virtual {v0, v4}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v6

    if-eqz v6, :cond_10

    .line 222
    invoke-virtual {v0, v4}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v4

    sget-object v6, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v4, v6}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v4

    .line 223
    rem-int/lit8 v15, v15, 0xc

    const-string v6, "pm"

    invoke-virtual {v4, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_f

    const-string v6, "\u0645"

    invoke-virtual {v4, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_e

    goto :goto_8

    :cond_e
    move v4, v10

    goto :goto_9

    :cond_f
    :goto_8
    const/16 v4, 0xc

    :goto_9
    add-int/2addr v15, v4

    move/from16 v21, v15

    goto :goto_a

    .line 221
    :cond_10
    move/from16 v21, v15

    .line 225
    :goto_a
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v4

    .line 226
    invoke-virtual {v4}, Ljava/util/Calendar;->clear()V

    .line 227
    invoke-virtual {v4, v10}, Ljava/util/Calendar;->setLenient(Z)V

    .line 228
    add-int/lit8 v19, v3, -0x1

    const/4 v3, 0x5

    invoke-static {v0, v3}, Lapp/flux/phone/OldCalls;->n(Ljava/util/regex/Matcher;I)I

    move-result v22

    const/4 v3, 0x6

    invoke-static {v0, v3}, Lapp/flux/phone/OldCalls;->n(Ljava/util/regex/Matcher;I)I

    move-result v23

    move-object/from16 v17, v4

    invoke-virtual/range {v17 .. v23}, Ljava/util/Calendar;->set(IIIIII)V

    .line 229
    new-instance v0, Lapp/flux/phone/OldCalls$Row;

    invoke-direct {v0}, Lapp/flux/phone/OldCalls$Row;-><init>()V

    .line 231
    :try_start_0
    invoke-virtual {v4}, Ljava/util/Calendar;->getTimeInMillis()J

    move-result-wide v3

    iput-wide v3, v0, Lapp/flux/phone/OldCalls$Row;->at:J
    :try_end_0
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_0

    .line 232
    nop

    .line 236
    move-object/from16 v4, p2

    iput-object v4, v0, Lapp/flux/phone/OldCalls$Row;->name:Ljava/lang/String;

    .line 237
    nop

    .line 238
    if-eqz v8, :cond_11

    .line 239
    const/4 v10, 0x3

    goto :goto_c

    .line 240
    :cond_11
    if-nez v9, :cond_13

    const-string v3, "outgoing"

    invoke-virtual {v5, v3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_12

    goto :goto_b

    :cond_12
    const-string v3, "incoming"

    invoke-virtual {v5, v3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_14

    move v10, v11

    goto :goto_c

    :cond_13
    :goto_b
    const/4 v10, 0x2

    .line 237
    :cond_14
    :goto_c
    iput v10, v0, Lapp/flux/phone/OldCalls$Row;->type:I

    .line 241
    iput-wide v13, v0, Lapp/flux/phone/OldCalls$Row;->seconds:J

    .line 242
    invoke-virtual {v1, v0}, Lapp/flux/phone/OldCalls;->add(Lapp/flux/phone/OldCalls$Row;)V

    goto/16 :goto_0

    .line 232
    :catch_0
    move-exception v0

    move-object/from16 v4, p2

    .line 233
    iget v0, v1, Lapp/flux/phone/OldCalls;->skipped:I

    add-int/2addr v0, v11

    iput v0, v1, Lapp/flux/phone/OldCalls;->skipped:I

    .line 234
    goto/16 :goto_0

    .line 208
    :cond_15
    move-object/from16 v4, p2

    .line 209
    const/4 v6, 0x2

    invoke-virtual {v12, v6}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v15

    .line 210
    nop

    .line 211
    invoke-virtual {v12, v11}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v16

    invoke-static/range {v16 .. v16}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v16

    .line 212
    const-string v6, "h.*|\u0633\u0627\u0639\u0629|\u0633\u0627\u0639\u0627\u062a"

    invoke-virtual {v15, v6}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_16

    const/16 v6, 0xe10

    goto :goto_d

    :cond_16
    const-string v6, "m.*|\u062f.*"

    invoke-virtual {v15, v6}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_17

    const/16 v6, 0x3c

    goto :goto_d

    :cond_17
    move v6, v11

    :goto_d
    int-to-long v10, v6

    .line 211
    mul-long v16, v16, v10

    add-long v13, v13, v16

    const/4 v4, 0x2

    const/4 v6, 0x3

    const/4 v10, 0x0

    const/4 v11, 0x1

    const/4 v15, 0x1

    goto/16 :goto_3

    .line 190
    :cond_18
    new-instance v0, Ljava/io/InterruptedIOException;

    invoke-direct {v0}, Ljava/io/InterruptedIOException;-><init>()V

    throw v0
.end method
