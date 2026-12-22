.class final Lapp/flux/phone/Insights;
.super Ljava/lang/Object;
.source "Insights.java"


# static fields
.field static final RISK:Ljava/util/regex/Pattern;

.field static final TASK:Ljava/util/regex/Pattern;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 9
    nop

    .line 8
    const-string v0, "(?iu)(?<![\\p{L}\\p{N}])(tomorrow|today|tonight|monday|tuesday|wednesday|thursday|friday|saturday|sunday|remind|appointment|meeting|deadline|please|next week|call back|send|bring|need to|i will|we will|i\'ll|we\'ll|at [0-9]+|\u0628\u0627\u062c\u0631|\u063a\u062f\u0627|\u063a\u062f\u0627\u064b|\u0628\u0643\u0631\u0629|\u0628\u0643\u0631\u0627|\u0645\u0648\u0639\u062f|\u0627\u0644\u064a\u0648\u0645|\u0627\u0644\u0633\u0627\u0639\u0629|\u0630\u0643\u0631\u0646\u064a|\u0644\u0627\u0632\u0645|\u0627\u062c\u062a\u0645\u0627\u0639|\u062f\u0632\u0644\u064a|\u0627\u0631\u0633\u0644|\u0623\u0631\u0633\u0644|\u0631\u0627\u062d|\u0627\u0644\u0623\u062d\u062f|\u0627\u0644\u062e\u0645\u064a\u0633|\u0627\u0644\u062c\u0645\u0639\u0629|\u0627\u0644\u062b\u0644\u0627\u062b\u0627\u0621|\u0627\u0644\u0627\u062b\u0646\u064a\u0646|\u0627\u0644\u0623\u0631\u0628\u0639\u0627\u0621|\u0627\u0644\u0633\u0628\u062a)(?![\\p{L}\\p{N}])"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    .line 7
    sput-object v0, Lapp/flux/phone/Insights;->TASK:Ljava/util/regex/Pattern;

    .line 14
    nop

    .line 13
    const-string v0, "(?iu)(?<![\\p{L}\\p{N}])(otp|pin code|security code|verification code|one.time (password|code)|gift cards?|remote access|share your screen|transfer money|password|passcode|safe account|cvv|\u0631\u0645\u0632 \u0627\u0644\u062a\u062d\u0642\u0642|\u0631\u0645\u0632 \u0627\u0644\u062a\u0623\u0643\u064a\u062f|\u0631\u0645\u0632 \u0627\u0644\u0628\u0637\u0627\u0642\u0629|\u062f\u0632\u0644\u064a \u0627\u0644\u0643\u0648\u062f|\u0643\u0644\u0645\u0629 (\u0627\u0644\u0633\u0631|\u0627\u0644\u0645\u0631\u0648\u0631)|\u062d\u0648\u0627\u0644\u0629 \u0645\u0627\u0644\u064a\u0629|\u0634\u0627\u0631\u0643 \u0627\u0644\u0634\u0627\u0634\u0629|\u0631\u0645\u0632 \u0627\u0644\u062f\u062e\u0648\u0644|\u0627\u0644\u0631\u0642\u0645 \u0627\u0644\u0633\u0631\u064a)(?![\\p{L}\\p{N}])"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    .line 12
    sput-object v0, Lapp/flux/phone/Insights;->RISK:Ljava/util/regex/Pattern;

    .line 18
    return-void
.end method

.method constructor <init>()V
    .locals 0

    .line 6
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static containsTerms(Ljava/lang/String;Ljava/lang/String;)Z
    .locals 4

    .line 122
    invoke-static {p1}, Lapp/flux/phone/Insights;->norm(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 123
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    return v1

    .line 124
    :cond_0
    const-string v0, " "

    invoke-virtual {p1, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p1

    array-length v0, p1

    move v2, v1

    :goto_0
    if-lt v2, v0, :cond_1

    .line 125
    const/4 p0, 0x1

    return p0

    .line 124
    :cond_1
    aget-object v3, p1, v2

    invoke-virtual {p0, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_2

    return v1

    :cond_2
    add-int/lit8 v2, v2, 0x1

    goto :goto_0
.end method

.method static lines(Ljava/lang/String;)[Ljava/lang/String;
    .locals 2

    .line 44
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    .line 45
    const-string v0, "([.!?\u061f\u061b\u060c\\n]+)"

    const-string v1, "$1\n"

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 46
    const-string v0, "((?:[^\\s]+[ \\t]+){18})"

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 47
    const-string v0, "\\s*\\n+\\s*"

    invoke-virtual {p0, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    .line 44
    return-object p0
.end method

.method static matches(Ljava/lang/String;Ljava/lang/String;)Z
    .locals 0

    .line 118
    invoke-static {p0}, Lapp/flux/phone/Insights;->norm(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0, p1}, Lapp/flux/phone/Insights;->containsTerms(Ljava/lang/String;Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method static norm(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    .line 21
    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p0, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0

    .line 22
    const-string v0, "[\u064b-\u0652\u0640]"

    const-string v1, ""

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 23
    const-string v0, "[\u0623\u0625\u0622]"

    const-string v1, "\u0627"

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 24
    const-string v0, "[^\\p{L}\\p{N}]+"

    const-string v1, " "

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 25
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    .line 21
    return-object p0
.end method

.method static ranked(Ljava/lang/String;Ljava/lang/String;I)Ljava/lang/String;
    .locals 17

    .line 51
    invoke-static/range {p0 .. p0}, Lapp/flux/phone/Insights;->lines(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    .line 52
    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    .line 53
    invoke-static/range {p1 .. p1}, Lapp/flux/phone/Insights;->tokens(Ljava/lang/String;)Ljava/util/Set;

    move-result-object v2

    .line 54
    invoke-virtual/range {p1 .. p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    .line 55
    array-length v4, v0

    const/4 v6, 0x0

    :goto_0
    if-lt v6, v4, :cond_f

    .line 56
    array-length v4, v0

    new-array v7, v4, [D

    .line 57
    const/4 v8, 0x0

    :goto_1
    array-length v4, v0

    const-wide/16 v9, 0x0

    if-lt v8, v4, :cond_8

    .line 66
    new-instance v4, Ljava/util/TreeSet;

    invoke-direct {v4}, Ljava/util/TreeSet;-><init>()V

    .line 67
    new-instance v6, Ljava/util/HashSet;

    invoke-direct {v6}, Ljava/util/HashSet;-><init>()V

    .line 68
    const/4 v11, 0x0

    :goto_2
    move/from16 v12, p2

    if-lt v11, v12, :cond_0

    goto :goto_4

    .line 69
    :cond_0
    nop

    .line 70
    const/4 v1, -0x1

    const/4 v2, 0x0

    :goto_3
    array-length v8, v0

    if-lt v2, v8, :cond_4

    .line 73
    if-gez v1, :cond_3

    .line 77
    :goto_4
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    .line 78
    invoke-interface {v4}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v8

    :goto_5
    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-nez v1, :cond_2

    .line 79
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->length()I

    move-result v0

    if-nez v0, :cond_1

    .line 80
    const-string v0, "No matching passage. Try a word used in the call."

    goto :goto_6

    .line 81
    :cond_1
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    .line 79
    :goto_6
    return-object v0

    .line 78
    :cond_2
    invoke-interface {v8}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    const-string v3, "\u2022 "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    aget-object v1, v0, v1

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, "\n"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_5

    .line 74
    :cond_3
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v4, v2}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 75
    aget-object v1, v0, v1

    invoke-interface {v6, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 68
    add-int/lit8 v11, v11, 0x1

    goto :goto_2

    .line 71
    :cond_4
    aget-object v8, v0, v2

    invoke-interface {v6, v8}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_7

    if-nez v3, :cond_5

    aget-wide v13, v7, v2

    cmpl-double v8, v13, v9

    if-lez v8, :cond_7

    :cond_5
    if-ltz v1, :cond_6

    aget-wide v13, v7, v2

    aget-wide v15, v7, v1

    cmpl-double v8, v13, v15

    if-lez v8, :cond_7

    .line 72
    :cond_6
    move v1, v2

    .line 70
    :cond_7
    add-int/lit8 v2, v2, 0x1

    goto :goto_3

    .line 58
    :cond_8
    move/from16 v12, p2

    aget-object v4, v0, v8

    invoke-static {v4}, Lapp/flux/phone/Insights;->tokens(Ljava/lang/String;)Ljava/util/Set;

    move-result-object v11

    .line 59
    nop

    .line 60
    invoke-interface {v11}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v13

    :goto_7
    invoke-interface {v13}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-nez v4, :cond_d

    .line 61
    sget-object v4, Lapp/flux/phone/Insights;->TASK:Ljava/util/regex/Pattern;

    aget-object v6, v0, v8

    invoke-virtual {v4, v6}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v4

    invoke-virtual {v4}, Ljava/util/regex/Matcher;->find()Z

    move-result v4

    if-eqz v4, :cond_b

    .line 62
    if-nez v3, :cond_9

    const-string v4, "(?isu).*(when|time|date|\u0645\u062a\u0649|\u0634\u0648\u0643\u062a|\u0645\u0648\u0639\u062f).*"

    move-object/from16 v14, p1

    invoke-virtual {v14, v4}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_c

    goto :goto_8

    :cond_9
    move-object/from16 v14, p1

    .line 63
    :goto_8
    if-nez v3, :cond_a

    const-wide v15, 0x3fe3333333333333L    # 0.6

    goto :goto_9

    :cond_a
    const-wide/high16 v15, 0x4008000000000000L    # 3.0

    :goto_9
    add-double/2addr v9, v15

    goto :goto_a

    .line 61
    :cond_b
    move-object/from16 v14, p1

    .line 64
    :cond_c
    :goto_a
    invoke-interface {v11}, Ljava/util/Set;->size()I

    move-result v4

    add-int/lit8 v4, v4, 0x1

    int-to-double v5, v4

    invoke-static {v5, v6}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v4

    div-double/2addr v9, v4

    aput-wide v9, v7, v8

    .line 57
    add-int/lit8 v8, v8, 0x1

    goto/16 :goto_1

    .line 60
    :cond_d
    move-object/from16 v14, p1

    invoke-interface {v13}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    if-nez v3, :cond_e

    invoke-interface {v2, v4}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v4

    int-to-double v4, v4

    goto :goto_b

    :cond_e
    invoke-interface {v1, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Integer;

    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v4

    int-to-double v4, v4

    invoke-static {v4, v5}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v4

    :goto_b
    add-double/2addr v9, v4

    goto :goto_7

    .line 55
    :cond_f
    move-object/from16 v14, p1

    move/from16 v12, p2

    aget-object v5, v0, v6

    invoke-static {v5}, Lapp/flux/phone/Insights;->tokens(Ljava/lang/String;)Ljava/util/Set;

    move-result-object v5

    invoke-interface {v5}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :goto_c
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-nez v7, :cond_10

    add-int/lit8 v6, v6, 0x1

    goto/16 :goto_0

    :cond_10
    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/String;

    const/4 v8, 0x0

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    invoke-interface {v1, v7, v9}, Ljava/util/Map;->getOrDefault(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/Integer;

    invoke-virtual {v9}, Ljava/lang/Integer;->intValue()I

    move-result v9

    add-int/lit8 v9, v9, 0x1

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    invoke-interface {v1, v7, v9}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_c
.end method

.method static recordings(Ljava/lang/String;)Z
    .locals 1

    .line 102
    nop

    .line 103
    nop

    .line 102
    const-string v0, "(?ius).*((?<![\\p{L}\\p{N}])(recordings?|recorded|transcripts?)(?![\\p{L}\\p{N}])|\u062a\u0633\u062c\u064a\u0644|\u0645\u0633\u062c\u0644).*"

    invoke-virtual {p0, v0}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method static reply(Ljava/lang/String;ZZ)Ljava/lang/String;
    .locals 0

    .line 129
    if-eqz p2, :cond_1

    .line 130
    if-eqz p1, :cond_0

    const-string p0, "\u0623\u0646\u0627 \u0628\u0645\u0643\u0627\u0644\u0645\u0629 \u062d\u0627\u0644\u064a\u0627\u064b\u060c \u0623\u0631\u062c\u0639 \u0623\u062a\u0635\u0644 \u0628\u064a\u0643."

    goto :goto_0

    :cond_0
    const-string p0, "I\u2019m on another call. I\u2019ll call you back."

    :goto_0
    return-object p0

    .line 131
    :cond_1
    const-string p2, "(?ius).*(meeting|appointment|\u0645\u0648\u0639\u062f|\u0627\u062c\u062a\u0645\u0627\u0639).*"

    invoke-virtual {p0, p2}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_3

    .line 132
    if-eqz p1, :cond_2

    .line 133
    const-string p0, "\u0645\u0627 \u0623\u0642\u062f\u0631 \u0623\u0631\u062f \u0647\u0633\u0647\u060c \u0645\u0645\u0643\u0646 \u062a\u062f\u0632\u0644\u064a \u062a\u0641\u0627\u0635\u064a\u0644 \u0627\u0644\u0645\u0648\u0639\u062f\u061f"

    goto :goto_1

    .line 134
    :cond_2
    const-string p0, "I can\u2019t answer right now. Can you text me the appointment details?"

    .line 132
    :goto_1
    return-object p0

    .line 135
    :cond_3
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object p0

    const/16 p2, 0xb

    invoke-virtual {p0, p2}, Ljava/util/Calendar;->get(I)I

    move-result p0

    .line 136
    const/16 p2, 0x16

    if-ge p0, p2, :cond_6

    const/4 p2, 0x6

    if-ge p0, p2, :cond_4

    goto :goto_3

    .line 137
    :cond_4
    if-eqz p1, :cond_5

    .line 138
    const-string p0, "\u0645\u0627 \u0623\u0642\u062f\u0631 \u0623\u0631\u062f \u0647\u0633\u0647\u060c \u062f\u0632\u0644\u064a \u0631\u0633\u0627\u0644\u0629 \u0625\u0630\u0627 \u0627\u0644\u0645\u0648\u0636\u0648\u0639 \u0645\u0633\u062a\u0639\u062c\u0644."

    goto :goto_2

    .line 139
    :cond_5
    const-string p0, "I can\u2019t pick up right now. Please text me if it\u2019s urgent."

    .line 137
    :goto_2
    return-object p0

    .line 136
    :cond_6
    :goto_3
    if-eqz p1, :cond_7

    const-string p0, "\u0645\u0645\u0643\u0646 \u0623\u062d\u0686\u064a \u0648\u064a\u0627\u0643 \u0627\u0644\u0635\u0628\u062d\u061f"

    goto :goto_4

    :cond_7
    const-string p0, "Can we talk in the morning?"

    :goto_4
    return-object p0
.end method

.method static risk(Ljava/lang/String;)Z
    .locals 1

    .line 29
    sget-object v0, Lapp/flux/phone/Insights;->RISK:Ljava/util/regex/Pattern;

    invoke-virtual {v0, p0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/regex/Matcher;->find()Z

    move-result v0

    if-nez v0, :cond_0

    sget-object v0, Lapp/flux/phone/Insights;->RISK:Ljava/util/regex/Pattern;

    invoke-static {p0}, Lapp/flux/phone/Insights;->norm(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object p0

    invoke-virtual {p0}, Ljava/util/regex/Matcher;->find()Z

    move-result p0

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return p0

    :cond_0
    const/4 p0, 0x1

    return p0
.end method

.method static search(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    .line 107
    invoke-static {p0}, Lapp/flux/phone/Insights;->norm(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 109
    nop

    .line 112
    nop

    .line 108
    const-string v0, "(?iu)(?<![\\p{L}\\p{N}])(find|me|my|show|search|for|the|from|with|about|of|in|contacts?|calls?|recorded|recordings?|transcripts?|look up|\u0627\u0628\u062d\u062b|\u062f\u0648\u0631|\u0639\u0646|\u062a\u0633\u062c\u064a\u0644\u0627\u062a|\u062a\u0633\u062c\u064a\u0644|\u0645\u0643\u0627\u0644\u0645\u0627\u062a|\u0627\u0644\u0645\u0643\u0627\u0644\u0645\u0627\u062a|\u0645\u0643\u0627\u0644\u0645\u0629|\u0645\u0639|\u062c\u0647\u0627\u062a \u0627\u0644\u0627\u062a\u0635\u0627\u0644|\u0631\u0642\u0645|\u0627\u0639\u0631\u0636)(?![\\p{L}\\p{N}])"

    const-string v1, " "

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 113
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    .line 114
    const-string v0, " +"

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 107
    return-object p0
.end method

.method static tasks(Ljava/lang/String;)Ljava/util/List;
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 92
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 93
    invoke-static {p0}, Lapp/flux/phone/Insights;->lines(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    array-length v1, p0

    const/4 v2, 0x0

    :goto_0
    if-lt v2, v1, :cond_0

    goto :goto_1

    :cond_0
    aget-object v3, p0, v2

    .line 94
    sget-object v4, Lapp/flux/phone/Insights;->TASK:Ljava/util/regex/Pattern;

    invoke-virtual {v4, v3}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v4

    invoke-virtual {v4}, Ljava/util/regex/Matcher;->find()Z

    move-result v4

    if-eqz v4, :cond_1

    invoke-interface {v0, v3}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_1

    .line 95
    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 96
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v3

    const/16 v4, 0xc

    if-ne v3, v4, :cond_1

    .line 98
    :goto_1
    return-object v0

    .line 93
    :cond_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0
.end method

.method static title(Ljava/lang/String;)Ljava/lang/String;
    .locals 4

    .line 85
    const-string v0, ""

    const/4 v1, 0x1

    invoke-static {p0, v0, v1}, Lapp/flux/phone/Insights;->ranked(Ljava/lang/String;Ljava/lang/String;I)Ljava/lang/String;

    move-result-object p0

    const/4 v0, 0x2

    invoke-virtual {p0, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    .line 86
    const-string v0, "\\s+"

    const/16 v1, 0x8

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->split(Ljava/lang/String;I)[Ljava/lang/String;

    move-result-object v2

    array-length v2, v2

    const/4 v3, 0x7

    if-gt v2, v3, :cond_0

    .line 87
    goto :goto_0

    .line 88
    :cond_0
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->split(Ljava/lang/String;I)[Ljava/lang/String;

    move-result-object p0

    invoke-static {p0, v3}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object p0

    check-cast p0, [Ljava/lang/CharSequence;

    const-string v0, " "

    invoke-static {v0, p0}, Ljava/lang/String;->join(Ljava/lang/CharSequence;[Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    invoke-direct {v2, p0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string p0, "\u2026"

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 86
    :goto_0
    return-object p0
.end method

.method static tokens(Ljava/lang/String;)Ljava/util/Set;
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 33
    new-instance v0, Ljava/util/LinkedHashSet;

    invoke-direct {v0}, Ljava/util/LinkedHashSet;-><init>()V

    .line 34
    invoke-static {p0}, Lapp/flux/phone/Insights;->norm(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    const-string v1, " "

    invoke-virtual {p0, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    array-length v2, p0

    const/4 v3, 0x0

    :goto_0
    if-lt v3, v2, :cond_0

    .line 40
    return-object v0

    .line 34
    :cond_0
    aget-object v4, p0, v3

    .line 35
    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v5

    const/4 v6, 0x1

    if-le v5, v6, :cond_1

    .line 36
    nop

    .line 39
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    const-string v6, " is are what did when was how who where tell about this that the you and for with me we it to of in on at do they my he she said will \u0647\u0644 \u0645\u062a\u0649 \u0645\u0646 \u0627\u0644\u0649 \u0641\u064a \u0645\u0627 \u0634\u0646\u0648 \u0648\u064a\u0646 \u0639\u0644\u0649 \u0647\u0630\u0627 \u0639\u0646 \u0631\u0627\u062d \u0647\u0648 \u0647\u064a \u0627\u064a\u0634 \u0627\u0646 "

    invoke-virtual {v6, v5}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v5

    if-nez v5, :cond_1

    invoke-interface {v0, v4}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 34
    :cond_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0
.end method
