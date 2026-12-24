.class final Lapp/flux/phone/Connect;
.super Ljava/lang/Object;
.source "Connect.java"


# direct methods
.method constructor <init>()V
    .locals 0

    .line 14
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static accept(Landroid/content/Context;Landroid/telecom/Call;)Z
    .locals 2

    .line 29
    invoke-static {p1}, Lapp/flux/phone/Connect;->source(Landroid/telecom/Call;)Ljava/lang/String;

    move-result-object v0

    .line 30
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-virtual {p1}, Landroid/telecom/Call;->getDetails()Landroid/telecom/Call$Details;

    move-result-object p0

    const/16 p1, 0x100

    invoke-virtual {p0, p1}, Landroid/telecom/Call$Details;->hasProperty(I)Z

    move-result p0

    xor-int/lit8 p0, p0, 0x1

    return p0

    .line 31
    :cond_0
    invoke-static {p0, v0}, Lapp/flux/phone/Connect;->allowed(Landroid/content/Context;Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method static allowed(Landroid/content/Context;Ljava/lang/String;)Z
    .locals 3

    .line 22
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    .line 23
    nop

    .line 24
    const-string v0, "phone"

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    .line 25
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "connect."

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {p1}, Lapp/flux/phone/AppSource;->label(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 v0, 0x1

    invoke-interface {p0, p1, v0}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p0

    if-eqz p0, :cond_0

    .line 22
    return v0

    :cond_0
    return v1
.end method

.method static overlayAllowed(Landroid/content/Context;Ljava/lang/String;)Z
    .locals 1

    invoke-static {p1}, Lapp/flux/phone/AppSource;->label(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lapp/flux/phone/FluxCards;->overlayAllowed(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v0

    return v0
.end method

.method static badge(Lapp/flux/phone/Base;Landroid/widget/ImageView;Ljava/lang/String;)V
    .locals 1

    .line 66
    invoke-static {p2}, Lapp/flux/phone/Connect;->icon(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 67
    iget p0, p0, Lapp/flux/phone/Base;->accent:I

    invoke-virtual {p1, p0}, Landroid/widget/ImageView;->setColorFilter(I)V

    .line 68
    invoke-static {p2}, Lapp/flux/phone/AppSource;->label(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Landroid/widget/ImageView;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 69
    return-void
.end method

.method static callback(Lapp/flux/phone/Main;Lapp/flux/phone/Main$P;)V
    .locals 8

    .line 163
    iget-object v0, p1, Lapp/flux/phone/Main$P;->app:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_8

    iget-wide v0, p1, Lapp/flux/phone/Main$P;->logId:J

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-lez v0, :cond_8

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x24

    if-ge v0, v1, :cond_0

    goto/16 :goto_2

    .line 164
    :cond_0
    sget-object v0, Landroid/provider/CallLog$Calls;->CONTENT_URI:Landroid/net/Uri;

    iget-wide v1, p1, Lapp/flux/phone/Main$P;->logId:J

    invoke-static {v0, v1, v2}, Landroid/content/ContentUris;->withAppendedId(Landroid/net/Uri;J)Landroid/net/Uri;

    move-result-object v0

    .line 165
    nop

    .line 166
    const/4 v1, 0x0

    :try_start_0
    invoke-virtual {p0}, Lapp/flux/phone/Main;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v2

    .line 168
    invoke-virtual {v0}, Landroid/net/Uri;->buildUpon()Landroid/net/Uri$Builder;

    move-result-object v3

    const-string v4, "include_voip_calls"

    const-string v5, "true"

    invoke-virtual {v3, v4, v5}, Landroid/net/Uri$Builder;->appendQueryParameter(Ljava/lang/String;Ljava/lang/String;)Landroid/net/Uri$Builder;

    move-result-object v3

    invoke-virtual {v3}, Landroid/net/Uri$Builder;->build()Landroid/net/Uri;

    move-result-object v3

    .line 169
    const-string v4, "subscription_component_name"

    const-string v5, "date"

    filled-new-array {v4, v5}, [Ljava/lang/String;

    move-result-object v4

    .line 170
    nop

    .line 171
    nop

    .line 172
    nop

    .line 167
    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    invoke-virtual/range {v2 .. v7}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 165
    nop

    .line 173
    if-eqz v2, :cond_2

    .line 174
    :try_start_1
    invoke-interface {v2}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v3

    if-eqz v3, :cond_2

    .line 175
    iget-object v3, p1, Lapp/flux/phone/Main$P;->app:Ljava/lang/String;

    const/4 v4, 0x0

    invoke-interface {v2, v4}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Lapp/flux/phone/AppSource;->pkg(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_2

    .line 176
    const/4 v3, 0x1

    invoke-interface {v2, v3}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v3

    iget-wide v5, p1, Lapp/flux/phone/Main$P;->date:J

    cmp-long p1, v3, v5

    if-eqz p1, :cond_1

    goto :goto_0

    .line 180
    :cond_1
    const-class p1, Landroid/telecom/TelecomManager;

    invoke-virtual {p0, p1}, Lapp/flux/phone/Main;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/telecom/TelecomManager;

    new-instance v3, Landroid/os/Bundle;

    invoke-direct {v3}, Landroid/os/Bundle;-><init>()V

    invoke-virtual {p1, v0, v3}, Landroid/telecom/TelecomManager;->placeCall(Landroid/net/Uri;Landroid/os/Bundle;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 181
    if-eqz v2, :cond_7

    :try_start_2
    invoke-interface {v2}, Landroid/database/Cursor;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    goto :goto_1

    .line 177
    :cond_2
    :goto_0
    :try_start_3
    const-string p1, "App callback unavailable"

    invoke-virtual {p0, p1}, Lapp/flux/phone/Main;->toast(Ljava/lang/String;)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 181
    if-eqz v2, :cond_3

    :try_start_4
    invoke-interface {v2}, Landroid/database/Cursor;->close()V

    .line 178
    :cond_3
    return-void

    .line 181
    :catchall_0
    move-exception p1

    move-object v1, p1

    if-eqz v2, :cond_4

    invoke-interface {v2}, Landroid/database/Cursor;->close()V

    :cond_4
    throw v1
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    :catchall_1
    move-exception p1

    if-eqz v1, :cond_6

    if-eq v1, p1, :cond_5

    :try_start_5
    invoke-virtual {v1, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_5
    move-object p1, v1

    :cond_6
    throw p1
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_0

    :catch_0
    move-exception p1

    .line 182
    const-string p1, "Android could not return this app call"

    invoke-virtual {p0, p1}, Lapp/flux/phone/Main;->toast(Ljava/lang/String;)V

    .line 184
    :cond_7
    :goto_1
    return-void

    .line 163
    :cond_8
    :goto_2
    iget-object v0, p1, Lapp/flux/phone/Main$P;->app:Ljava/lang/String;

    iget-object v1, p1, Lapp/flux/phone/Main$P;->num:Ljava/lang/String;

    invoke-static {p0, v0, v1}, Lapp/flux/phone/FluxCards;->openThirdPartyCallback(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method static icon(Ljava/lang/String;)I
    .locals 1

    .line 59
    invoke-static {p0}, Lapp/flux/phone/AppSource;->label(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 60
    const-string v0, "WhatsApp"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 61
    const p0, 0x7f020005

    goto :goto_0

    .line 62
    :cond_0
    const-string v0, "Instagram"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1

    const p0, 0x7f020002

    goto :goto_0

    :cond_1
    const p0, 0x7f020004

    .line 60
    :goto_0
    return p0
.end method

.method static synthetic lambda$0(Lapp/flux/phone/Main$P;Lapp/flux/phone/Main$P;)I
    .locals 2

    .line 157
    iget-wide v0, p1, Lapp/flux/phone/Main$P;->date:J

    iget-wide p0, p0, Lapp/flux/phone/Main$P;->date:J

    invoke-static {v0, v1, p0, p1}, Ljava/lang/Long;->compare(JJ)I

    move-result p0

    return p0
.end method

.method static merge(Lapp/flux/phone/Main;Ljava/util/List;)V
    .locals 27
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lapp/flux/phone/Main;",
            "Ljava/util/List<",
            "Lapp/flux/phone/Main$P;",
            ">;)V"
        }
    .end annotation

    .line 117
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    iget-object v2, v0, Lapp/flux/phone/Main;->prefs:Landroid/content/SharedPreferences;

    const-string v3, "connectLocal"

    const/4 v4, 0x1

    invoke-interface {v2, v3, v4}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v2

    if-nez v2, :cond_0

    return-void

    .line 120
    :cond_0
    :try_start_0
    new-instance v2, Lorg/json/JSONArray;

    const-string v3, "connected_calls"

    const/4 v5, 0x0

    invoke-virtual {v0, v3, v5}, Lapp/flux/phone/Main;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v3

    const-string v6, "rows"

    const-string v7, "[]"

    invoke-interface {v3, v6, v7}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Lorg/json/JSONArray;-><init>(Ljava/lang/String;)V

    .line 119
    nop

    .line 121
    new-instance v3, Ljava/text/SimpleDateFormat;

    const-string v6, "MMM d, yyyy"

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v7

    invoke-direct {v3, v6, v7}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    .line 122
    invoke-static/range {p0 .. p0}, Landroid/text/format/DateFormat;->getTimeFormat(Landroid/content/Context;)Ljava/text/DateFormat;

    move-result-object v6

    .line 123
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v7

    .line 124
    invoke-virtual {v7}, Ljava/util/Calendar;->getTime()Ljava/util/Date;

    move-result-object v8

    invoke-virtual {v3, v8}, Ljava/text/DateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v8

    .line 125
    const/4 v9, -0x1

    const/4 v10, 0x5

    invoke-virtual {v7, v10, v9}, Ljava/util/Calendar;->add(II)V

    .line 126
    invoke-virtual {v7}, Ljava/util/Calendar;->getTime()Ljava/util/Date;

    move-result-object v7

    invoke-virtual {v3, v7}, Ljava/text/DateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v7

    .line 128
    move v9, v5

    :goto_0
    invoke-virtual {v2}, Lorg/json/JSONArray;->length()I

    move-result v11

    if-lt v9, v11, :cond_1

    .line 157
    new-instance v0, Lapp/flux/phone/Connect$$ExternalSyntheticLambda0;

    invoke-direct {v0}, Lapp/flux/phone/Connect$$ExternalSyntheticLambda0;-><init>()V

    invoke-interface {v1, v0}, Ljava/util/List;->sort(Ljava/util/Comparator;)V

    goto/16 :goto_5

    .line 129
    :cond_1
    invoke-virtual {v2, v9}, Lorg/json/JSONArray;->getJSONArray(I)Lorg/json/JSONArray;

    move-result-object v11

    .line 130
    invoke-virtual {v11, v5}, Lorg/json/JSONArray;->getString(I)Ljava/lang/String;

    move-result-object v15

    .line 131
    invoke-static {v0, v15}, Lapp/flux/phone/Connect;->allowed(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v12

    if-nez v12, :cond_2

    move-object/from16 v23, v2

    move-object/from16 v24, v3

    move-object/from16 v25, v6

    goto/16 :goto_4

    .line 132
    :cond_2
    new-instance v13, Lapp/flux/phone/Main$P;

    invoke-virtual {v11, v4}, Lorg/json/JSONArray;->getString(I)Ljava/lang/String;

    move-result-object v12

    const/4 v14, 0x2

    invoke-virtual {v11, v14}, Lorg/json/JSONArray;->getString(I)Ljava/lang/String;

    move-result-object v4

    const/4 v5, 0x0

    invoke-direct {v13, v12, v4, v5}, Lapp/flux/phone/Main$P;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 133
    iput-object v15, v13, Lapp/flux/phone/Main$P;->app:Ljava/lang/String;

    .line 134
    const/4 v4, 0x3

    move-object v5, v15

    invoke-virtual {v11, v4}, Lorg/json/JSONArray;->getLong(I)J

    move-result-wide v14

    iput-wide v14, v13, Lapp/flux/phone/Main$P;->date:J

    .line 135
    const/4 v12, 0x4

    invoke-virtual {v11, v12}, Lorg/json/JSONArray;->getInt(I)I

    move-result v12

    iput v12, v13, Lapp/flux/phone/Main$P;->type:I

    .line 136
    invoke-virtual {v11, v10}, Lorg/json/JSONArray;->getLong(I)J

    move-result-wide v11

    iput-wide v11, v13, Lapp/flux/phone/Main$P;->duration:J

    .line 137
    iget-object v11, v13, Lapp/flux/phone/Main$P;->num:Ljava/lang/String;

    iget-object v12, v13, Lapp/flux/phone/Main$P;->name:Ljava/lang/String;

    iget-wide v14, v13, Lapp/flux/phone/Main$P;->date:J

    invoke-static {v5, v11, v12, v14, v15}, Lapp/flux/phone/AppSource;->key(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;J)Ljava/lang/String;

    move-result-object v11

    iput-object v11, v13, Lapp/flux/phone/Main$P;->matchKey:Ljava/lang/String;

    .line 138
    invoke-interface/range {p1 .. p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v11

    :goto_1
    invoke-interface {v11}, Ljava/util/Iterator;->hasNext()Z

    move-result v12

    if-nez v12, :cond_9

    .line 144
    new-instance v5, Ljava/util/Date;

    iget-wide v11, v13, Lapp/flux/phone/Main$P;->date:J

    invoke-direct {v5, v11, v12}, Ljava/util/Date;-><init>(J)V

    .line 145
    invoke-virtual {v3, v5}, Ljava/text/DateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v11

    .line 146
    invoke-virtual {v11, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v12

    if-eqz v12, :cond_3

    const-string v11, "Today"

    goto :goto_2

    :cond_3
    invoke-virtual {v11, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v12

    if-eqz v12, :cond_4

    const-string v11, "Yesterday"

    :cond_4
    :goto_2
    iput-object v11, v13, Lapp/flux/phone/Main$P;->group:Ljava/lang/String;

    .line 147
    nop

    .line 148
    new-instance v11, Ljava/lang/StringBuilder;

    iget v12, v13, Lapp/flux/phone/Main$P;->type:I

    if-nez v12, :cond_5

    .line 149
    const-string v4, "App call"

    goto :goto_3

    .line 150
    :cond_5
    iget v12, v13, Lapp/flux/phone/Main$P;->type:I

    const/4 v14, 0x2

    if-ne v12, v14, :cond_6

    .line 151
    const-string v4, "Outgoing"

    goto :goto_3

    .line 152
    :cond_6
    iget v12, v13, Lapp/flux/phone/Main$P;->type:I

    if-ne v12, v4, :cond_7

    const-string v4, "Missed"

    goto :goto_3

    :cond_7
    iget v4, v13, Lapp/flux/phone/Main$P;->type:I

    if-ne v4, v10, :cond_8

    const-string v4, "Declined"

    goto :goto_3

    :cond_8
    const-string v4, "Incoming"

    :goto_3
    invoke-static {v4}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    invoke-direct {v11, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 153
    const-string v4, "  \u2022  "

    invoke-virtual {v11, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    .line 154
    invoke-virtual {v6, v5}, Ljava/text/DateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    .line 148
    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 147
    iput-object v4, v13, Lapp/flux/phone/Main$P;->info:Ljava/lang/String;

    .line 155
    invoke-interface {v1, v13}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    move-object/from16 v23, v2

    move-object/from16 v24, v3

    move-object/from16 v25, v6

    goto/16 :goto_4

    .line 138
    :cond_9
    const/4 v14, 0x2

    invoke-interface {v11}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v12

    move-object v15, v12

    check-cast v15, Lapp/flux/phone/Main$P;

    .line 140
    move-object/from16 v22, v11

    iget-wide v10, v13, Lapp/flux/phone/Main$P;->date:J

    iget v12, v13, Lapp/flux/phone/Main$P;->type:I

    iget-object v4, v13, Lapp/flux/phone/Main$P;->matchKey:Ljava/lang/String;

    iget-object v0, v15, Lapp/flux/phone/Main$P;->app:Ljava/lang/String;

    move-object/from16 v23, v2

    iget-wide v1, v15, Lapp/flux/phone/Main$P;->date:J

    move-object/from16 v24, v3

    iget v3, v15, Lapp/flux/phone/Main$P;->type:I

    move-object/from16 v25, v6

    iget-object v6, v15, Lapp/flux/phone/Main$P;->matchKey:Ljava/lang/String;

    .line 139
    move/from16 v16, v12

    move-object v12, v5

    move-object/from16 v17, v5

    move-object v5, v13

    move/from16 v26, v14

    move-wide v13, v10

    move-object v11, v15

    move-object/from16 v10, v17

    move/from16 v15, v16

    move-object/from16 v16, v4

    move-object/from16 v17, v0

    move-wide/from16 v18, v1

    move/from16 v20, v3

    move-object/from16 v21, v6

    invoke-static/range {v12 .. v21}, Lapp/flux/phone/AppSource;->same(Ljava/lang/String;JILjava/lang/String;Ljava/lang/String;JILjava/lang/String;)Z

    move-result v0

    .line 140
    if-nez v0, :cond_b

    .line 142
    iget-wide v13, v5, Lapp/flux/phone/Main$P;->date:J

    iget v15, v5, Lapp/flux/phone/Main$P;->type:I

    iget-object v0, v5, Lapp/flux/phone/Main$P;->name:Ljava/lang/String;

    iget-object v1, v11, Lapp/flux/phone/Main$P;->app:Ljava/lang/String;

    iget-wide v2, v11, Lapp/flux/phone/Main$P;->date:J

    iget v4, v11, Lapp/flux/phone/Main$P;->type:I

    iget-object v6, v11, Lapp/flux/phone/Main$P;->name:Ljava/lang/String;

    .line 141
    move-object v12, v10

    move-object/from16 v16, v0

    move-object/from16 v17, v1

    move-wide/from16 v18, v2

    move/from16 v20, v4

    move-object/from16 v21, v6

    invoke-static/range {v12 .. v21}, Lapp/flux/phone/AppSource;->same(Ljava/lang/String;JILjava/lang/String;Ljava/lang/String;JILjava/lang/String;)Z

    move-result v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 142
    if-eqz v0, :cond_a

    .line 143
    goto :goto_4

    .line 142
    :cond_a
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object v13, v5

    move-object v5, v10

    move-object/from16 v11, v22

    move-object/from16 v2, v23

    move-object/from16 v3, v24

    move-object/from16 v6, v25

    const/4 v4, 0x3

    const/4 v10, 0x5

    goto/16 :goto_1

    .line 128
    :cond_b
    :goto_4
    add-int/lit8 v9, v9, 0x1

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, v23

    move-object/from16 v3, v24

    move-object/from16 v6, v25

    const/4 v4, 0x1

    const/4 v5, 0x0

    const/4 v10, 0x5

    goto/16 :goto_0

    .line 158
    :catch_0
    move-exception v0

    :goto_5
    nop

    .line 160
    return-void
.end method

.method static query(Landroid/content/Context;)Landroid/database/Cursor;
    .locals 18

    .line 36
    sget-object v0, Landroid/provider/CallLog$Calls;->CONTENT_URI:Landroid/net/Uri;

    .line 37
    invoke-virtual {v0}, Landroid/net/Uri;->buildUpon()Landroid/net/Uri$Builder;

    move-result-object v0

    .line 38
    const-string v1, "include_voip_calls"

    const-string v2, "true"

    invoke-virtual {v0, v1, v2}, Landroid/net/Uri$Builder;->appendQueryParameter(Ljava/lang/String;Ljava/lang/String;)Landroid/net/Uri$Builder;

    move-result-object v0

    .line 39
    invoke-virtual {v0}, Landroid/net/Uri$Builder;->build()Landroid/net/Uri;

    move-result-object v2

    .line 35
    nop

    .line 40
    nop

    .line 41
    nop

    .line 42
    nop

    .line 43
    nop

    .line 44
    nop

    .line 45
    nop

    .line 46
    nop

    .line 47
    nop

    .line 48
    nop

    .line 49
    const-string v11, "_id"

    const-string v3, "number"

    const-string v4, "name"

    const-string v5, "date"

    const-string v6, "type"

    const-string v7, "photo_uri"

    const-string v8, "presentation"

    const-string v9, "duration"

    const-string v10, "subscription_component_name"

    filled-new-array/range {v3 .. v11}, [Ljava/lang/String;

    move-result-object v14

    .line 40
    nop

    .line 52
    :try_start_0
    invoke-virtual/range {p0 .. p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    const-string v6, "date DESC"

    const/4 v4, 0x0

    const/4 v5, 0x0

    move-object v3, v14

    invoke-virtual/range {v1 .. v6}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v0
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    .line 53
    :catch_0
    move-exception v0

    .line 54
    invoke-virtual/range {p0 .. p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v12

    sget-object v13, Landroid/provider/CallLog$Calls;->CONTENT_URI:Landroid/net/Uri;

    const/16 v16, 0x0

    const-string v17, "date DESC"

    const/4 v15, 0x0

    invoke-virtual/range {v12 .. v17}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v0

    return-object v0
.end method

.method static remember(Landroid/content/Context;Landroid/telecom/Call;)V
    .locals 14

    .line 98
    invoke-static {p1}, Lapp/flux/phone/Connect;->source(Landroid/telecom/Call;)Ljava/lang/String;

    move-result-object v1

    .line 99
    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 100
    :cond_0
    invoke-virtual {p1}, Landroid/telecom/Call;->getDetails()Landroid/telecom/Call$Details;

    move-result-object v0

    .line 101
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    invoke-virtual {v0}, Landroid/telecom/Call$Details;->getConnectTimeMillis()J

    move-result-wide v4

    .line 102
    invoke-virtual {v0}, Landroid/telecom/Call$Details;->getCallDirection()I

    move-result v6

    const/4 v7, 0x0

    const/4 v8, 0x1

    if-ne v6, v8, :cond_1

    move v6, v8

    goto :goto_0

    :cond_1
    move v6, v7

    .line 104
    :goto_0
    invoke-virtual {v0}, Landroid/telecom/Call$Details;->getDisconnectCause()Landroid/telecom/DisconnectCause;

    move-result-object v9

    if-eqz v9, :cond_2

    .line 105
    invoke-virtual {v0}, Landroid/telecom/Call$Details;->getDisconnectCause()Landroid/telecom/DisconnectCause;

    move-result-object v9

    invoke-virtual {v9}, Landroid/telecom/DisconnectCause;->getCode()I

    move-result v9

    const/4 v10, 0x6

    if-ne v9, v10, :cond_2

    .line 103
    move v7, v8

    goto :goto_1

    :cond_2
    nop

    .line 107
    :goto_1
    nop

    .line 108
    nop

    .line 109
    invoke-static {p1}, Lapp/flux/phone/Line;->name(Landroid/telecom/Call;)Ljava/lang/String;

    move-result-object v9

    .line 110
    invoke-static {p1}, Lapp/flux/phone/Line;->number(Landroid/telecom/Call;)Ljava/lang/String;

    move-result-object p1

    .line 111
    invoke-virtual {v0}, Landroid/telecom/Call$Details;->getCreationTimeMillis()J

    move-result-wide v10

    const-wide/16 v12, 0x0

    cmp-long v10, v10, v12

    if-lez v10, :cond_3

    invoke-virtual {v0}, Landroid/telecom/Call$Details;->getCreationTimeMillis()J

    move-result-wide v10

    goto :goto_2

    :cond_3
    move-wide v10, v2

    .line 112
    :goto_2
    if-eqz v6, :cond_4

    const/4 v0, 0x2

    :goto_3
    move v6, v0

    goto :goto_4

    :cond_4
    cmp-long v0, v4, v12

    if-lez v0, :cond_5

    move v6, v8

    goto :goto_4

    :cond_5
    if-eqz v7, :cond_6

    const/4 v0, 0x5

    goto :goto_3

    :cond_6
    const/4 v0, 0x3

    goto :goto_3

    .line 113
    :goto_4
    cmp-long v0, v4, v12

    if-lez v0, :cond_7

    sub-long/2addr v2, v4

    const-wide/16 v4, 0x3e8

    div-long/2addr v2, v4

    invoke-static {v12, v13, v2, v3}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v2

    move-wide v7, v2

    goto :goto_5

    :cond_7
    move-wide v7, v12

    .line 106
    :goto_5
    move-object v0, p0

    move-object v2, v9

    move-object v3, p1

    move-wide v4, v10

    invoke-static/range {v0 .. v8}, Lapp/flux/phone/Connect;->save(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;JIJ)V

    .line 114
    return-void
.end method

.method static declared-synchronized save(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;JIJ)V
    .locals 21

    move-object/from16 v0, p0

    const-class v1, Lapp/flux/phone/Connect;

    monitor-enter v1

    .line 73
    :try_start_0
    invoke-static/range {p0 .. p1}, Lapp/flux/phone/Connect;->allowed(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_5

    const-string v2, "phone"

    const/4 v3, 0x0

    invoke-virtual {v0, v2, v3}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v2

    const-string v4, "connectLocal"

    const/4 v5, 0x1

    invoke-interface {v2, v4, v5}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez v2, :cond_0

    goto/16 :goto_3

    .line 76
    :cond_0
    :try_start_1
    const-string v2, "connected_calls"

    invoke-virtual {v0, v2, v3}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    .line 77
    new-instance v2, Lorg/json/JSONArray;

    const-string v4, "rows"

    const-string v6, "[]"

    invoke-interface {v0, v4, v6}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-direct {v2, v4}, Lorg/json/JSONArray;-><init>(Ljava/lang/String;)V

    new-instance v4, Lorg/json/JSONArray;

    invoke-direct {v4}, Lorg/json/JSONArray;-><init>()V

    .line 78
    new-instance v6, Lorg/json/JSONArray;

    invoke-direct {v6}, Lorg/json/JSONArray;-><init>()V

    move-object/from16 v15, p1

    invoke-virtual {v6, v15}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    move-result-object v6

    move-object/from16 v13, p2

    invoke-virtual {v6, v13}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    move-result-object v6

    move-object/from16 v7, p3

    invoke-virtual {v6, v7}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    move-result-object v6

    move-wide/from16 v11, p4

    invoke-virtual {v6, v11, v12}, Lorg/json/JSONArray;->put(J)Lorg/json/JSONArray;

    move-result-object v6

    move/from16 v14, p6

    invoke-virtual {v6, v14}, Lorg/json/JSONArray;->put(I)Lorg/json/JSONArray;

    move-result-object v6

    move-wide/from16 v7, p7

    invoke-virtual {v6, v7, v8}, Lorg/json/JSONArray;->put(J)Lorg/json/JSONArray;

    move-result-object v6

    invoke-virtual {v4, v6}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    .line 79
    move v6, v3

    :goto_0
    invoke-virtual {v2}, Lorg/json/JSONArray;->length()I

    move-result v7

    if-ge v6, v7, :cond_3

    invoke-virtual {v4}, Lorg/json/JSONArray;->length()I

    move-result v7

    const/16 v8, 0x1f4

    if-lt v7, v8, :cond_1

    goto :goto_1

    .line 80
    :cond_1
    invoke-virtual {v2, v6}, Lorg/json/JSONArray;->getJSONArray(I)Lorg/json/JSONArray;

    move-result-object v10

    .line 82
    nop

    .line 83
    nop

    .line 84
    nop

    .line 85
    nop

    .line 86
    invoke-virtual {v10, v3}, Lorg/json/JSONArray;->getString(I)Ljava/lang/String;

    move-result-object v16

    .line 87
    const/4 v7, 0x3

    invoke-virtual {v10, v7}, Lorg/json/JSONArray;->getLong(I)J

    move-result-wide v17

    .line 88
    const/4 v7, 0x4

    invoke-virtual {v10, v7}, Lorg/json/JSONArray;->getInt(I)I

    move-result v19

    .line 89
    invoke-virtual {v10, v5}, Lorg/json/JSONArray;->getString(I)Ljava/lang/String;

    move-result-object v20

    .line 81
    move-object/from16 v7, p1

    move-wide/from16 v8, p4

    move-object v3, v10

    move/from16 v10, p6

    move-object/from16 v11, p2

    move-object/from16 v12, v16

    move-wide/from16 v13, v17

    move/from16 v15, v19

    move-object/from16 v16, v20

    invoke-static/range {v7 .. v16}, Lapp/flux/phone/AppSource;->same(Ljava/lang/String;JILjava/lang/String;Ljava/lang/String;JILjava/lang/String;)Z

    move-result v7

    .line 89
    if-nez v7, :cond_2

    invoke-virtual {v4, v3}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    .line 79
    :cond_2
    add-int/lit8 v6, v6, 0x1

    move-object/from16 v15, p1

    move-object/from16 v13, p2

    move-wide/from16 v11, p4

    move/from16 v14, p6

    const/4 v3, 0x0

    goto :goto_0

    .line 91
    :cond_3
    :goto_1
    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v2, "rows"

    invoke-virtual {v4}, Lorg/json/JSONArray;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-interface {v0, v2, v3}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 92
    sget-object v0, Lapp/flux/phone/Main;->foreground:Lapp/flux/phone/Main;

    if-eqz v0, :cond_4

    sget-object v0, Lapp/flux/phone/Main;->foreground:Lapp/flux/phone/Main;

    invoke-virtual {v0}, Lapp/flux/phone/Main;->load()V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_2

    .line 93
    :catch_0
    move-exception v0

    :goto_2
    nop

    .line 95
    :cond_4
    monitor-exit v1

    return-void

    .line 74
    :cond_5
    :goto_3
    monitor-exit v1

    return-void

    .line 72
    :catchall_0
    move-exception v0

    :try_start_2
    monitor-exit v1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw v0
.end method

.method static source(Landroid/telecom/Call;)Ljava/lang/String;
    .locals 1

    .line 16
    const-string v0, ""

    if-nez p0, :cond_0

    return-object v0

    .line 17
    :cond_0
    invoke-virtual {p0}, Landroid/telecom/Call;->getDetails()Landroid/telecom/Call$Details;

    move-result-object p0

    invoke-virtual {p0}, Landroid/telecom/Call$Details;->getAccountHandle()Landroid/telecom/PhoneAccountHandle;

    move-result-object p0

    .line 18
    if-nez p0, :cond_1

    goto :goto_0

    :cond_1
    invoke-virtual {p0}, Landroid/telecom/PhoneAccountHandle;->getComponentName()Landroid/content/ComponentName;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lapp/flux/phone/AppSource;->pkg(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    :goto_0
    return-object v0
.end method
