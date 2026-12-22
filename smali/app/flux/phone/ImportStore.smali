.class final Lapp/flux/phone/ImportStore;
.super Landroid/database/sqlite/SQLiteOpenHelper;
.source "ImportStore.java"


# direct methods
.method constructor <init>(Landroid/content/Context;)V
    .locals 3

    .line 10
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    const/4 v0, 0x0

    const/4 v1, 0x1

    const-string v2, "imported_calls.db"

    invoke-direct {p0, p1, v2, v0, v1}, Landroid/database/sqlite/SQLiteOpenHelper;-><init>(Landroid/content/Context;Ljava/lang/String;Landroid/database/sqlite/SQLiteDatabase$CursorFactory;I)V

    .line 11
    return-void
.end method

.method static clear(Lapp/flux/phone/Main;)V
    .locals 3

    .line 58
    const/4 v0, 0x0

    :try_start_0
    new-instance v1, Lapp/flux/phone/ImportStore;

    invoke-direct {v1, p0}, Lapp/flux/phone/ImportStore;-><init>(Landroid/content/Context;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 59
    :try_start_1
    invoke-virtual {v1}, Lapp/flux/phone/ImportStore;->getWritableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object p0

    const-string v2, "calls"

    invoke-virtual {p0, v2, v0, v0}, Landroid/database/sqlite/SQLiteDatabase;->delete(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 60
    :try_start_2
    invoke-virtual {v1}, Lapp/flux/phone/ImportStore;->close()V

    .line 61
    return-void

    .line 60
    :catchall_0
    move-exception p0

    move-object v0, p0

    invoke-virtual {v1}, Lapp/flux/phone/ImportStore;->close()V

    throw v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    :catchall_1
    move-exception p0

    if-eqz v0, :cond_1

    if-eq v0, p0, :cond_0

    invoke-virtual {v0, p0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_0
    move-object p0, v0

    :cond_1
    throw p0
.end method

.method static keys(Ljava/util/List;)Ljava/util/Set;
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lapp/flux/phone/Main$P;",
            ">;)",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 26
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    .line 27
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_0
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-nez v1, :cond_1

    .line 29
    return-object v0

    .line 27
    :cond_1
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lapp/flux/phone/Main$P;

    .line 28
    iget-object v2, v1, Lapp/flux/phone/Main$P;->app:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_0

    iget-object v2, v1, Lapp/flux/phone/Main$P;->app:Ljava/lang/String;

    iget-object v3, v1, Lapp/flux/phone/Main$P;->name:Ljava/lang/String;

    iget-object v4, v1, Lapp/flux/phone/Main$P;->num:Ljava/lang/String;

    iget-wide v5, v1, Lapp/flux/phone/Main$P;->date:J

    invoke-static {v2, v3, v4, v5, v6}, Lapp/flux/phone/OldCalls;->fingerprint(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;J)Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_0
.end method

.method static synthetic lambda$0(Lapp/flux/phone/Main;Ljava/lang/String;)Ljava/lang/Boolean;
    .locals 0

    .line 78
    invoke-static {p0, p1}, Lapp/flux/phone/Connect;->allowed(Landroid/content/Context;Ljava/lang/String;)Z

    move-result p0

    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method static synthetic lambda$1(Lapp/flux/phone/Main$P;Lapp/flux/phone/Main$P;)I
    .locals 2

    .line 92
    iget-wide v0, p1, Lapp/flux/phone/Main$P;->date:J

    iget-wide p0, p0, Lapp/flux/phone/Main$P;->date:J

    invoke-static {v0, v1, p0, p1}, Ljava/lang/Long;->compare(JJ)I

    move-result p0

    return p0
.end method

.method static synthetic lambda$2(Lapp/flux/phone/Main;)V
    .locals 1

    .line 94
    const-string v0, "Couldn\u2019t load imported calls"

    invoke-virtual {p0, v0}, Lapp/flux/phone/Main;->toast(Ljava/lang/String;)V

    return-void
.end method

.method static merge(Lapp/flux/phone/Main;Ljava/util/List;)V
    .locals 17
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lapp/flux/phone/Main;",
            "Ljava/util/List<",
            "Lapp/flux/phone/Main$P;",
            ">;)V"
        }
    .end annotation

    .line 64
    move-object/from16 v1, p0

    move-object/from16 v0, p1

    const/4 v2, 0x0

    :try_start_0
    new-instance v3, Lapp/flux/phone/ImportStore;

    invoke-direct {v3, v1}, Lapp/flux/phone/ImportStore;-><init>(Landroid/content/Context;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_7

    .line 66
    :try_start_1
    invoke-virtual {v3}, Lapp/flux/phone/ImportStore;->getReadableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v4

    const-string v5, "SELECT * FROM calls ORDER BY stamp DESC"

    invoke-virtual {v4, v5, v2}, Landroid/database/sqlite/SQLiteDatabase;->rawQuery(Ljava/lang/String;[Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v4
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_5

    .line 65
    nop

    .line 67
    :try_start_2
    invoke-interface {v4}, Landroid/database/Cursor;->getCount()I

    move-result v5
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_3

    if-nez v5, :cond_1

    .line 93
    if-eqz v4, :cond_0

    :try_start_3
    invoke-interface {v4}, Landroid/database/Cursor;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    move-object/from16 v16, v3

    goto/16 :goto_5

    :cond_0
    :goto_0
    :try_start_4
    invoke-virtual {v3}, Lapp/flux/phone/ImportStore;->close()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_6

    .line 67
    return-void

    .line 68
    :cond_1
    :try_start_5
    invoke-static/range {p1 .. p1}, Lapp/flux/phone/ImportStore;->keys(Ljava/util/List;)Ljava/util/Set;

    move-result-object v5

    .line 69
    new-instance v6, Ljava/util/HashMap;

    invoke-direct {v6}, Ljava/util/HashMap;-><init>()V

    .line 70
    new-instance v7, Ljava/text/SimpleDateFormat;

    const-string v8, "MMM d, yyyy"

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v9

    invoke-direct {v7, v8, v9}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    .line 71
    invoke-static/range {p0 .. p0}, Landroid/text/format/DateFormat;->getTimeFormat(Landroid/content/Context;)Ljava/text/DateFormat;

    move-result-object v8

    .line 72
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v9

    .line 73
    invoke-virtual {v9}, Ljava/util/Calendar;->getTime()Ljava/util/Date;

    move-result-object v10

    invoke-virtual {v7, v10}, Ljava/text/DateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v10

    .line 74
    const/4 v11, -0x1

    const/4 v12, 0x5

    invoke-virtual {v9, v12, v11}, Ljava/util/Calendar;->add(II)V

    .line 75
    invoke-virtual {v9}, Ljava/util/Calendar;->getTime()Ljava/util/Date;

    move-result-object v9

    invoke-virtual {v7, v9}, Ljava/text/DateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v9

    .line 76
    nop

    :goto_1
    invoke-interface {v4}, Landroid/database/Cursor;->moveToNext()Z

    move-result v11
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_3

    if-nez v11, :cond_3

    .line 92
    :try_start_6
    new-instance v5, Lapp/flux/phone/ImportStore$$ExternalSyntheticLambda1;

    invoke-direct {v5}, Lapp/flux/phone/ImportStore$$ExternalSyntheticLambda1;-><init>()V

    invoke-interface {v0, v5}, Ljava/util/List;->sort(Ljava/util/Comparator;)V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_1

    .line 93
    if-eqz v4, :cond_2

    :try_start_7
    invoke-interface {v4}, Landroid/database/Cursor;->close()V
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_0

    :cond_2
    :try_start_8
    invoke-virtual {v3}, Lapp/flux/phone/ImportStore;->close()V
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_6

    goto/16 :goto_9

    :catchall_1
    move-exception v0

    move-object v2, v0

    move-object/from16 v16, v3

    goto/16 :goto_4

    .line 77
    :cond_3
    const/4 v11, 0x1

    :try_start_9
    invoke-interface {v4, v11}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v11

    .line 78
    new-instance v13, Lapp/flux/phone/ImportStore$$ExternalSyntheticLambda0;

    invoke-direct {v13, v1}, Lapp/flux/phone/ImportStore$$ExternalSyntheticLambda0;-><init>(Lapp/flux/phone/Main;)V

    invoke-interface {v6, v11, v13}, Ljava/util/Map;->computeIfAbsent(Ljava/lang/Object;Ljava/util/function/Function;)Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Ljava/lang/Boolean;

    invoke-virtual {v13}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v13

    if-eqz v13, :cond_7

    const/4 v13, 0x0

    invoke-interface {v4, v13}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v13

    invoke-interface {v5, v13}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    move-result v13

    if-nez v13, :cond_4

    .line 79
    goto :goto_1

    .line 80
    :cond_4
    new-instance v13, Lapp/flux/phone/Main$P;

    const/4 v14, 0x2

    invoke-interface {v4, v14}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v14

    const/4 v15, 0x3

    invoke-interface {v4, v15}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v15

    invoke-direct {v13, v14, v15, v2}, Lapp/flux/phone/Main$P;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 81
    iput-object v11, v13, Lapp/flux/phone/Main$P;->app:Ljava/lang/String;

    .line 82
    const/4 v14, 0x4

    invoke-interface {v4, v14}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v14

    iput-wide v14, v13, Lapp/flux/phone/Main$P;->date:J

    .line 83
    invoke-interface {v4, v12}, Landroid/database/Cursor;->getInt(I)I

    move-result v14

    iput v14, v13, Lapp/flux/phone/Main$P;->type:I

    .line 84
    const/4 v14, 0x6

    invoke-interface {v4, v14}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v14

    iput-wide v14, v13, Lapp/flux/phone/Main$P;->duration:J

    .line 85
    iget-object v14, v13, Lapp/flux/phone/Main$P;->num:Ljava/lang/String;

    iget-object v15, v13, Lapp/flux/phone/Main$P;->name:Ljava/lang/String;
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_3

    move-object/from16 v16, v3

    :try_start_a
    iget-wide v2, v13, Lapp/flux/phone/Main$P;->date:J

    invoke-static {v11, v14, v15, v2, v3}, Lapp/flux/phone/AppSource;->key(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;J)Ljava/lang/String;

    move-result-object v2

    iput-object v2, v13, Lapp/flux/phone/Main$P;->matchKey:Ljava/lang/String;

    .line 86
    new-instance v2, Ljava/util/Date;

    iget-wide v14, v13, Lapp/flux/phone/Main$P;->date:J

    invoke-direct {v2, v14, v15}, Ljava/util/Date;-><init>(J)V

    .line 87
    invoke-virtual {v7, v2}, Ljava/text/DateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v3

    .line 88
    invoke-virtual {v3, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_5

    const-string v3, "Today"

    goto :goto_2

    :cond_5
    invoke-virtual {v3, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_6

    const-string v3, "Yesterday"

    :cond_6
    :goto_2
    iput-object v3, v13, Lapp/flux/phone/Main$P;->group:Ljava/lang/String;

    .line 89
    new-instance v3, Ljava/lang/StringBuilder;

    iget v11, v13, Lapp/flux/phone/Main$P;->type:I

    invoke-static {v11}, Lapp/flux/phone/OldCalls;->label(I)Ljava/lang/String;

    move-result-object v11

    invoke-static {v11}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v11

    invoke-direct {v3, v11}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v11, "  \u2022  "

    invoke-virtual {v3, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v8, v2}, Ljava/text/DateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    iput-object v2, v13, Lapp/flux/phone/Main$P;->info:Ljava/lang/String;

    .line 90
    invoke-interface {v0, v13}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_2

    move-object/from16 v3, v16

    const/4 v2, 0x0

    goto/16 :goto_1

    .line 93
    :catchall_2
    move-exception v0

    goto :goto_3

    .line 78
    :cond_7
    move-object/from16 v16, v3

    const/4 v2, 0x0

    goto/16 :goto_1

    .line 93
    :catchall_3
    move-exception v0

    move-object/from16 v16, v3

    :goto_3
    move-object v2, v0

    :goto_4
    if-eqz v4, :cond_8

    :try_start_b
    invoke-interface {v4}, Landroid/database/Cursor;->close()V

    :cond_8
    throw v2
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_4

    :catchall_4
    move-exception v0

    goto :goto_5

    :catchall_5
    move-exception v0

    move-object/from16 v16, v3

    const/4 v2, 0x0

    :goto_5
    if-eqz v2, :cond_9

    if-eq v2, v0, :cond_a

    :try_start_c
    invoke-virtual {v2, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    goto :goto_6

    :catchall_6
    move-exception v0

    goto :goto_7

    :cond_9
    move-object v2, v0

    :cond_a
    :goto_6
    invoke-virtual/range {v16 .. v16}, Lapp/flux/phone/ImportStore;->close()V

    throw v2
    :try_end_c
    .catchall {:try_start_c .. :try_end_c} :catchall_6

    :catchall_7
    move-exception v0

    const/4 v2, 0x0

    :goto_7
    if-eqz v2, :cond_b

    if-eq v2, v0, :cond_c

    :try_start_d
    invoke-virtual {v2, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    goto :goto_8

    :cond_b
    move-object v2, v0

    :cond_c
    :goto_8
    throw v2
    :try_end_d
    .catch Landroid/database/sqlite/SQLiteException; {:try_start_d .. :try_end_d} :catch_0

    :catch_0
    move-exception v0

    .line 94
    new-instance v0, Lapp/flux/phone/ImportStore$$ExternalSyntheticLambda2;

    invoke-direct {v0, v1}, Lapp/flux/phone/ImportStore$$ExternalSyntheticLambda2;-><init>(Lapp/flux/phone/Main;)V

    invoke-virtual {v1, v0}, Lapp/flux/phone/Main;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 96
    :goto_9
    return-void
.end method

.method static save(Lapp/flux/phone/Main;Ljava/lang/String;Ljava/util/List;)I
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lapp/flux/phone/Main;",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Lapp/flux/phone/OldCalls$Row;",
            ">;)I"
        }
    .end annotation

    .line 33
    const/4 v0, 0x0

    :try_start_0
    new-instance v1, Lapp/flux/phone/ImportStore;

    invoke-direct {v1, p0}, Lapp/flux/phone/ImportStore;-><init>(Landroid/content/Context;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_4

    .line 34
    :try_start_1
    invoke-virtual {v1}, Lapp/flux/phone/ImportStore;->getWritableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object p0

    .line 35
    invoke-virtual {p0}, Landroid/database/sqlite/SQLiteDatabase;->beginTransaction()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_3

    .line 36
    nop

    .line 37
    :try_start_2
    const-string v2, "INSERT OR IGNORE INTO calls VALUES(?,?,?,?,?,?,?)"

    invoke-virtual {p0, v2}, Landroid/database/sqlite/SQLiteDatabase;->compileStatement(Ljava/lang/String;)Landroid/database/sqlite/SQLiteStatement;

    move-result-object v2
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 36
    nop

    .line 38
    nop

    .line 39
    :try_start_3
    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p2

    const/4 v3, 0x0

    :cond_0
    :goto_0
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-nez v4, :cond_2

    .line 49
    invoke-virtual {p0}, Landroid/database/sqlite/SQLiteDatabase;->setTransactionSuccessful()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 50
    nop

    .line 51
    if-eqz v2, :cond_1

    :try_start_4
    invoke-virtual {v2}, Landroid/database/sqlite/SQLiteStatement;->close()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    .line 52
    :cond_1
    :try_start_5
    invoke-virtual {p0}, Landroid/database/sqlite/SQLiteDatabase;->endTransaction()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_3

    .line 54
    :try_start_6
    invoke-virtual {v1}, Lapp/flux/phone/ImportStore;->close()V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_4

    .line 50
    return v3

    .line 39
    :cond_2
    :try_start_7
    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lapp/flux/phone/OldCalls$Row;

    .line 40
    invoke-static {p1, v4}, Lapp/flux/phone/ImportStore;->token(Ljava/lang/String;Lapp/flux/phone/OldCalls$Row;)Ljava/lang/String;

    move-result-object v5

    const/4 v6, 0x1

    invoke-virtual {v2, v6, v5}, Landroid/database/sqlite/SQLiteStatement;->bindString(ILjava/lang/String;)V

    .line 41
    const/4 v5, 0x2

    invoke-virtual {v2, v5, p1}, Landroid/database/sqlite/SQLiteStatement;->bindString(ILjava/lang/String;)V

    .line 42
    iget-object v5, v4, Lapp/flux/phone/OldCalls$Row;->name:Ljava/lang/String;

    const/4 v6, 0x3

    invoke-virtual {v2, v6, v5}, Landroid/database/sqlite/SQLiteStatement;->bindString(ILjava/lang/String;)V

    .line 43
    iget-object v5, v4, Lapp/flux/phone/OldCalls$Row;->num:Ljava/lang/String;

    const/4 v6, 0x4

    invoke-virtual {v2, v6, v5}, Landroid/database/sqlite/SQLiteStatement;->bindString(ILjava/lang/String;)V

    .line 44
    iget-wide v5, v4, Lapp/flux/phone/OldCalls$Row;->at:J

    const/4 v7, 0x5

    invoke-virtual {v2, v7, v5, v6}, Landroid/database/sqlite/SQLiteStatement;->bindLong(IJ)V

    .line 45
    iget v5, v4, Lapp/flux/phone/OldCalls$Row;->type:I

    int-to-long v5, v5

    const/4 v7, 0x6

    invoke-virtual {v2, v7, v5, v6}, Landroid/database/sqlite/SQLiteStatement;->bindLong(IJ)V

    .line 46
    iget-wide v4, v4, Lapp/flux/phone/OldCalls$Row;->seconds:J

    const/4 v6, 0x7

    invoke-virtual {v2, v6, v4, v5}, Landroid/database/sqlite/SQLiteStatement;->bindLong(IJ)V

    .line 47
    invoke-virtual {v2}, Landroid/database/sqlite/SQLiteStatement;->executeInsert()J

    move-result-wide v4
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_0

    const-wide/16 v6, -0x1

    cmp-long v4, v4, v6

    if-eqz v4, :cond_0

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 50
    :catchall_0
    move-exception p1

    move-object v0, p1

    .line 51
    if-eqz v2, :cond_3

    :try_start_8
    invoke-virtual {v2}, Landroid/database/sqlite/SQLiteStatement;->close()V

    :cond_3
    throw v0
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_1

    :catchall_1
    move-exception p1

    if-eqz v0, :cond_5

    if-eq v0, p1, :cond_4

    :try_start_9
    invoke-virtual {v0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_4
    move-object p1, v0

    :cond_5
    throw p1
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_2

    :catchall_2
    move-exception p1

    .line 52
    :try_start_a
    invoke-virtual {p0}, Landroid/database/sqlite/SQLiteDatabase;->endTransaction()V

    .line 53
    throw p1
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_3

    :catchall_3
    move-exception p0

    move-object v0, p0

    .line 54
    :try_start_b
    invoke-virtual {v1}, Lapp/flux/phone/ImportStore;->close()V

    throw v0
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_4

    :catchall_4
    move-exception p0

    if-eqz v0, :cond_7

    if-eq v0, p0, :cond_6

    invoke-virtual {v0, p0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_6
    move-object p0, v0

    :cond_7
    throw p0
.end method

.method static token(Ljava/lang/String;Lapp/flux/phone/OldCalls$Row;)Ljava/lang/String;
    .locals 4

    .line 22
    iget-object v0, p1, Lapp/flux/phone/OldCalls$Row;->name:Ljava/lang/String;

    iget-object v1, p1, Lapp/flux/phone/OldCalls$Row;->num:Ljava/lang/String;

    iget-wide v2, p1, Lapp/flux/phone/OldCalls$Row;->at:J

    invoke-static {p0, v0, v1, v2, v3}, Lapp/flux/phone/OldCalls;->fingerprint(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;J)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public onCreate(Landroid/database/sqlite/SQLiteDatabase;)V
    .locals 1

    .line 14
    nop

    .line 15
    nop

    .line 14
    const-string v0, "CREATE TABLE calls (token TEXT PRIMARY KEY, app TEXT, person TEXT, number TEXT, stamp INTEGER, kind INTEGER, seconds INTEGER)"

    invoke-virtual {p1, v0}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V

    .line 17
    return-void
.end method

.method public onUpgrade(Landroid/database/sqlite/SQLiteDatabase;II)V
    .locals 0

    .line 19
    return-void
.end method
