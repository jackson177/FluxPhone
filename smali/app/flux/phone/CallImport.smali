.class final Lapp/flux/phone/CallImport;
.super Ljava/lang/Object;
.source "CallImport.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lapp/flux/phone/CallImport$Limited;
    }
.end annotation


# static fields
.field static final APPS:[Ljava/lang/String;

.field static final FIRST:I = 0x262


# instance fields
.field final m:Lapp/flux/phone/Main;


# direct methods
.method static constructor <clinit>()V
    .locals 4

    .line 18
    nop

    .line 19
    const-string v0, "com.exteragram.messenger"

    const-string v1, "org.telegram.messenger"

    const-string v2, "com.wupp.app"

    const-string v3, "com.whatsapp"

    filled-new-array {v2, v3, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    .line 18
    sput-object v0, Lapp/flux/phone/CallImport;->APPS:[Ljava/lang/String;

    .line 20
    return-void
.end method

.method constructor <init>(Lapp/flux/phone/Main;)V
    .locals 0

    .line 22
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 23
    iput-object p1, p0, Lapp/flux/phone/CallImport;->m:Lapp/flux/phone/Main;

    .line 24
    return-void
.end method

.method static synthetic lambda$13(Lapp/flux/phone/OldCalls$Row;Lapp/flux/phone/OldCalls$Row;)I
    .locals 2

    .line 251
    iget-wide v0, p1, Lapp/flux/phone/OldCalls$Row;->at:J

    iget-wide p0, p0, Lapp/flux/phone/OldCalls$Row;->at:J

    invoke-static {v0, v1, p0, p1}, Ljava/lang/Long;->compare(JJ)I

    move-result p0

    return p0
.end method

.method static synthetic lambda$16(Ljava/util/concurrent/Future;Landroid/content/DialogInterface;)V
    .locals 0

    .line 277
    const/4 p1, 0x1

    invoke-interface {p0, p1}, Ljava/util/concurrent/Future;->cancel(Z)Z

    return-void
.end method


# virtual methods
.method database(Ljava/io/InputStream;Lapp/flux/phone/OldCalls;)V
    .locals 12
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 281
    const-string v0, "jid_row_id"

    iget-object v1, p0, Lapp/flux/phone/CallImport;->m:Lapp/flux/phone/Main;

    invoke-virtual {v1}, Lapp/flux/phone/Main;->getCacheDir()Ljava/io/File;

    move-result-object v1

    const-string v2, "calls-"

    const-string v3, ".db"

    invoke-static {v2, v3, v1}, Ljava/io/File;->createTempFile(Ljava/lang/String;Ljava/lang/String;Ljava/io/File;)Ljava/io/File;

    move-result-object v1

    .line 283
    const/4 v2, 0x0

    :try_start_0
    new-instance v3, Ljava/io/FileOutputStream;

    invoke-direct {v3, v1}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_7

    .line 284
    :try_start_1
    new-instance v4, Lapp/flux/phone/CallImport$Limited;

    const-wide/32 v5, 0x20000000

    invoke-direct {v4, p1, v5, v6}, Lapp/flux/phone/CallImport$Limited;-><init>(Ljava/io/InputStream;J)V

    .line 285
    const/high16 p1, 0x10000

    new-array p1, p1, [B

    .line 287
    :goto_0
    invoke-virtual {v4, p1}, Ljava/io/InputStream;->read([B)I

    move-result v5
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_6

    const/4 v6, -0x1

    const/4 v7, 0x0

    if-ne v5, v6, :cond_15

    .line 288
    :try_start_2
    invoke-virtual {v3}, Ljava/io/OutputStream;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_7

    .line 289
    nop

    .line 291
    :try_start_3
    invoke-virtual {v1}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object p1

    .line 292
    nop

    .line 293
    nop

    .line 290
    const/16 v3, 0x11

    invoke-static {p1, v2, v3}, Landroid/database/sqlite/SQLiteDatabase;->openDatabase(Ljava/lang/String;Landroid/database/sqlite/SQLiteDatabase$CursorFactory;I)Landroid/database/sqlite/SQLiteDatabase;

    move-result-object p1
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_5

    .line 289
    nop

    .line 294
    :try_start_4
    new-instance v3, Ljava/util/HashSet;

    invoke-direct {v3}, Ljava/util/HashSet;-><init>()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_4

    .line 295
    :try_start_5
    const-string v4, "PRAGMA table_info(call_log)"

    invoke-virtual {p1, v4, v2}, Landroid/database/sqlite/SQLiteDatabase;->rawQuery(Ljava/lang/String;[Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v4
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_3

    .line 296
    :goto_1
    :try_start_6
    invoke-interface {v4}, Landroid/database/Cursor;->moveToNext()Z

    move-result v5
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_2

    const/4 v6, 0x1

    if-nez v5, :cond_e

    .line 297
    if-eqz v4, :cond_0

    :try_start_7
    invoke-interface {v4}, Landroid/database/Cursor;->close()V
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_3

    .line 298
    :cond_0
    :try_start_8
    invoke-interface {v3, v0}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_1

    goto :goto_2

    :cond_1
    const-string v0, "peer_jid_row_id"

    .line 300
    :goto_2
    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "SELECT c.timestamp,c.duration,c.from_me,j.user,"

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 301
    const-string v5, "call_result"

    invoke-interface {v3, v5}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_2

    const-string v3, "c.call_result"

    goto :goto_3

    :cond_2
    const-string v3, "NULL"

    :goto_3
    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    .line 302
    const-string v4, " FROM call_log c JOIN jid j ON j._id=c."

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    .line 303
    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 304
    const-string v3, " WHERE j.server IN (\'s.whatsapp.net\',\'c.us\') ORDER BY c.timestamp DESC LIMIT"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 305
    const-string v3, " 30001"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 300
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_4

    .line 299
    nop

    .line 306
    :try_start_9
    invoke-virtual {p1, v0, v2}, Landroid/database/sqlite/SQLiteDatabase;->rawQuery(Ljava/lang/String;[Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v0
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_1

    .line 307
    nop

    :cond_3
    :goto_4
    :try_start_a
    invoke-interface {v0}, Landroid/database/Cursor;->moveToNext()Z

    move-result v3
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_0

    if-nez v3, :cond_6

    .line 318
    if-eqz v0, :cond_4

    :try_start_b
    invoke-interface {v0}, Landroid/database/Cursor;->close()V
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_1

    .line 319
    :cond_4
    if-eqz p1, :cond_5

    :try_start_c
    invoke-virtual {p1}, Landroid/database/sqlite/SQLiteDatabase;->close()V
    :try_end_c
    .catchall {:try_start_c .. :try_end_c} :catchall_5

    .line 321
    :cond_5
    invoke-static {v1}, Landroid/database/sqlite/SQLiteDatabase;->deleteDatabase(Ljava/io/File;)Z

    .line 323
    return-void

    .line 308
    :cond_6
    :try_start_d
    new-instance v3, Lapp/flux/phone/OldCalls$Row;

    invoke-direct {v3}, Lapp/flux/phone/OldCalls$Row;-><init>()V

    .line 309
    const/4 v4, 0x3

    invoke-interface {v0, v4}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v5

    iput-object v5, v3, Lapp/flux/phone/OldCalls$Row;->num:Ljava/lang/String;

    .line 310
    iget-object v5, v3, Lapp/flux/phone/OldCalls$Row;->num:Ljava/lang/String;

    if-eqz v5, :cond_3

    iget-object v5, v3, Lapp/flux/phone/OldCalls$Row;->num:Ljava/lang/String;

    const-string v8, "[0-9]{5,16}"

    invoke-virtual {v5, v8}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v5

    if-nez v5, :cond_7

    goto :goto_4

    .line 311
    :cond_7
    new-instance v5, Ljava/lang/StringBuilder;

    const-string v8, "+"

    invoke-direct {v5, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v8, v3, Lapp/flux/phone/OldCalls$Row;->num:Ljava/lang/String;

    invoke-virtual {v5, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    iput-object v5, v3, Lapp/flux/phone/OldCalls$Row;->num:Ljava/lang/String;

    .line 312
    iget-object v5, v3, Lapp/flux/phone/OldCalls$Row;->num:Ljava/lang/String;

    iput-object v5, v3, Lapp/flux/phone/OldCalls$Row;->name:Ljava/lang/String;

    .line 313
    invoke-interface {v0, v7}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v8

    invoke-static {v8, v9}, Lapp/flux/phone/OldCalls;->timestamp(J)J

    move-result-wide v8

    iput-wide v8, v3, Lapp/flux/phone/OldCalls$Row;->at:J

    .line 314
    invoke-interface {v0, v6}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v8

    iput-wide v8, v3, Lapp/flux/phone/OldCalls$Row;->seconds:J

    .line 315
    const/4 v5, 0x2

    invoke-interface {v0, v5}, Landroid/database/Cursor;->getInt(I)I

    move-result v8

    if-ne v8, v6, :cond_8

    move v4, v5

    goto :goto_5

    :cond_8
    iget-wide v8, v3, Lapp/flux/phone/OldCalls$Row;->seconds:J

    const-wide/16 v10, 0x0

    cmp-long v5, v8, v10

    if-lez v5, :cond_9

    move v4, v6

    goto :goto_5

    :cond_9
    const/4 v5, 0x4

    invoke-interface {v0, v5}, Landroid/database/Cursor;->getInt(I)I

    move-result v8

    if-ne v8, v5, :cond_a

    goto :goto_5

    :cond_a
    move v4, v7

    :goto_5
    iput v4, v3, Lapp/flux/phone/OldCalls$Row;->type:I

    .line 316
    invoke-virtual {p2, v3}, Lapp/flux/phone/OldCalls;->add(Lapp/flux/phone/OldCalls$Row;)V
    :try_end_d
    .catchall {:try_start_d .. :try_end_d} :catchall_0

    goto :goto_4

    .line 318
    :catchall_0
    move-exception p2

    move-object v2, p2

    if-eqz v0, :cond_b

    :try_start_e
    invoke-interface {v0}, Landroid/database/Cursor;->close()V

    :cond_b
    throw v2
    :try_end_e
    .catchall {:try_start_e .. :try_end_e} :catchall_1

    :catchall_1
    move-exception p2

    if-eqz v2, :cond_d

    if-eq v2, p2, :cond_c

    :try_start_f
    invoke-virtual {v2, p2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_c
    move-object p2, v2

    :cond_d
    throw p2
    :try_end_f
    .catchall {:try_start_f .. :try_end_f} :catchall_4

    .line 296
    :cond_e
    :try_start_10
    invoke-interface {v4, v6}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v5

    invoke-interface {v3, v5}, Ljava/util/Set;->add(Ljava/lang/Object;)Z
    :try_end_10
    .catchall {:try_start_10 .. :try_end_10} :catchall_2

    goto/16 :goto_1

    .line 297
    :catchall_2
    move-exception p2

    move-object v2, p2

    if-eqz v4, :cond_f

    :try_start_11
    invoke-interface {v4}, Landroid/database/Cursor;->close()V

    :cond_f
    throw v2
    :try_end_11
    .catchall {:try_start_11 .. :try_end_11} :catchall_3

    :catchall_3
    move-exception p2

    if-eqz v2, :cond_11

    if-eq v2, p2, :cond_10

    :try_start_12
    invoke-virtual {v2, p2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_10
    move-object p2, v2

    :cond_11
    throw p2
    :try_end_12
    .catchall {:try_start_12 .. :try_end_12} :catchall_4

    .line 319
    :catchall_4
    move-exception p2

    move-object v2, p2

    if-eqz p1, :cond_12

    :try_start_13
    invoke-virtual {p1}, Landroid/database/sqlite/SQLiteDatabase;->close()V

    :cond_12
    throw v2
    :try_end_13
    .catchall {:try_start_13 .. :try_end_13} :catchall_5

    :catchall_5
    move-exception p1

    if-eqz v2, :cond_14

    if-eq v2, p1, :cond_13

    :try_start_14
    invoke-virtual {v2, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_13
    move-object p1, v2

    :cond_14
    throw p1
    :try_end_14
    .catchall {:try_start_14 .. :try_end_14} :catchall_8

    .line 287
    :cond_15
    :try_start_15
    invoke-virtual {v3, p1, v7, v5}, Ljava/io/OutputStream;->write([BII)V
    :try_end_15
    .catchall {:try_start_15 .. :try_end_15} :catchall_6

    goto/16 :goto_0

    .line 288
    :catchall_6
    move-exception p1

    move-object v2, p1

    :try_start_16
    invoke-virtual {v3}, Ljava/io/OutputStream;->close()V

    throw v2
    :try_end_16
    .catchall {:try_start_16 .. :try_end_16} :catchall_7

    :catchall_7
    move-exception p1

    if-eqz v2, :cond_17

    if-eq v2, p1, :cond_16

    :try_start_17
    invoke-virtual {v2, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_16
    move-object p1, v2

    :cond_17
    throw p1
    :try_end_17
    .catchall {:try_start_17 .. :try_end_17} :catchall_8

    .line 320
    :catchall_8
    move-exception p1

    .line 321
    invoke-static {v1}, Landroid/database/sqlite/SQLiteDatabase;->deleteDatabase(Ljava/io/File;)Z

    .line 322
    throw p1
.end method

.method synthetic lambda$0$app-flux-phone-CallImport(Lapp/flux/phone/Main$Sheet;)V
    .locals 1

    .line 38
    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Lapp/flux/phone/CallImport;->pick(Lapp/flux/phone/Main$Sheet;I)V

    return-void
.end method

.method synthetic lambda$1$app-flux-phone-CallImport(Lapp/flux/phone/Main$Sheet;)V
    .locals 1

    .line 39
    const/4 v0, 0x1

    invoke-virtual {p0, p1, v0}, Lapp/flux/phone/CallImport;->pick(Lapp/flux/phone/Main$Sheet;I)V

    return-void
.end method

.method synthetic lambda$10$app-flux-phone-CallImport(Lapp/flux/phone/Main$Sheet;ILandroid/net/Uri;Landroid/widget/EditText;)V
    .locals 0

    .line 136
    invoke-virtual {p1}, Lapp/flux/phone/Main$Sheet;->dismiss()V

    .line 137
    invoke-virtual {p4}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 p4, 0x1

    invoke-virtual {p0, p2, p3, p1, p4}, Lapp/flux/phone/CallImport;->read(ILandroid/net/Uri;Ljava/lang/String;Z)V

    .line 138
    return-void
.end method

.method synthetic lambda$11$app-flux-phone-CallImport(Lapp/flux/phone/Main$Sheet;ILandroid/net/Uri;)V
    .locals 1

    .line 143
    invoke-virtual {p1}, Lapp/flux/phone/Main$Sheet;->dismiss()V

    .line 144
    const-string p1, ""

    const/4 v0, 0x0

    invoke-virtual {p0, p2, p3, p1, v0}, Lapp/flux/phone/CallImport;->read(ILandroid/net/Uri;Ljava/lang/String;Z)V

    .line 145
    return-void
.end method

.method synthetic lambda$12$app-flux-phone-CallImport(Landroid/net/Uri;ZILjava/lang/String;Ljava/util/List;Ljava/util/List;Ljava/lang/String;Landroid/app/AlertDialog;)V
    .locals 16

    .line 188
    move-object/from16 v1, p0

    move/from16 v0, p3

    const/4 v2, 0x0

    :try_start_0
    iget-object v3, v1, Lapp/flux/phone/CallImport;->m:Lapp/flux/phone/Main;

    invoke-virtual {v3}, Lapp/flux/phone/Main;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v3

    move-object/from16 v4, p1

    invoke-virtual {v3, v4}, Landroid/content/ContentResolver;->openInputStream(Landroid/net/Uri;)Ljava/io/InputStream;

    move-result-object v3
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_5

    .line 189
    :try_start_1
    new-instance v4, Ljava/io/BufferedInputStream;

    invoke-direct {v4, v3}, Ljava/io/BufferedInputStream;-><init>(Ljava/io/InputStream;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_4

    .line 190
    :try_start_2
    new-instance v5, Lapp/flux/phone/OldCalls;

    move/from16 v6, p2

    invoke-direct {v5, v6}, Lapp/flux/phone/OldCalls;-><init>(Z)V

    .line 191
    const/16 v6, 0x20

    invoke-virtual {v4, v6}, Ljava/io/BufferedInputStream;->mark(I)V

    .line 192
    const/16 v6, 0x10

    new-array v6, v6, [B

    .line 193
    invoke-virtual {v4, v6}, Ljava/io/BufferedInputStream;->read([B)I

    move-result v7

    .line 194
    invoke-virtual {v4}, Ljava/io/BufferedInputStream;->reset()V

    .line 195
    const/4 v8, 0x2

    if-lt v7, v8, :cond_1b

    .line 196
    nop

    .line 197
    const/4 v7, 0x0

    aget-byte v9, v6, v7

    const/16 v10, 0x50

    if-ne v9, v10, :cond_9

    const/4 v9, 0x1

    aget-byte v10, v6, v9

    const/16 v11, 0x4b

    if-ne v10, v11, :cond_9

    .line 198
    new-instance v10, Ljava/util/zip/ZipInputStream;

    invoke-direct {v10, v4}, Ljava/util/zip/ZipInputStream;-><init>(Ljava/io/InputStream;)V

    .line 200
    nop

    .line 201
    nop

    .line 202
    const/16 v11, 0x4000

    new-array v11, v11, [B

    .line 203
    const-wide/32 v12, 0x4000000

    :goto_0
    invoke-virtual {v10}, Ljava/util/zip/ZipInputStream;->getNextEntry()Ljava/util/zip/ZipEntry;

    move-result-object v14

    if-nez v14, :cond_0

    move v9, v7

    goto :goto_2

    .line 204
    :cond_0
    invoke-virtual {v14}, Ljava/util/zip/ZipEntry;->getName()Ljava/lang/String;

    move-result-object v15

    sget-object v9, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v15, v9}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v9

    .line 205
    invoke-virtual {v14}, Ljava/util/zip/ZipEntry;->isDirectory()Z

    move-result v15

    if-nez v15, :cond_4

    .line 206
    if-lt v0, v8, :cond_1

    .line 207
    const-string v15, "result.json"

    invoke-virtual {v9, v15}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v15

    if-nez v15, :cond_2

    const-string v15, "/result.json"

    invoke-virtual {v9, v15}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v9

    if-eqz v9, :cond_4

    goto :goto_1

    .line 208
    :cond_1
    const-string v15, ".txt"

    invoke-virtual {v9, v15}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v15

    if-eqz v15, :cond_4

    const-string v15, "__macosx"

    invoke-virtual {v9, v15}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v9

    if-nez v9, :cond_4

    .line 209
    :cond_2
    :goto_1
    nop

    .line 210
    const/4 v9, 0x1

    .line 221
    :goto_2
    if-eqz v9, :cond_3

    .line 222
    goto :goto_4

    .line 221
    :cond_3
    new-instance v0, Ljava/io/IOException;

    const-string v2, "No matching export found"

    invoke-direct {v0, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 212
    :cond_4
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/Thread;->isInterrupted()Z

    move-result v9

    if-nez v9, :cond_8

    .line 213
    invoke-virtual {v14}, Ljava/util/zip/ZipEntry;->getSize()J

    move-result-wide v14

    cmp-long v9, v14, v12

    if-gtz v9, :cond_7

    .line 215
    :goto_3
    invoke-virtual {v10, v11}, Ljava/util/zip/ZipInputStream;->read([B)I

    move-result v9

    const/4 v14, -0x1

    if-ne v9, v14, :cond_5

    const/4 v9, 0x1

    goto :goto_0

    .line 216
    :cond_5
    int-to-long v14, v9

    sub-long/2addr v12, v14

    .line 217
    const-wide/16 v14, 0x0

    cmp-long v9, v12, v14

    if-ltz v9, :cond_6

    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/Thread;->isInterrupted()Z

    move-result v9

    if-nez v9, :cond_6

    goto :goto_3

    .line 218
    :cond_6
    new-instance v0, Ljava/io/IOException;

    const-string v2, "Choose an export without media"

    invoke-direct {v0, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 213
    :cond_7
    new-instance v0, Ljava/io/IOException;

    const-string v2, "Choose a ZIP without media"

    invoke-direct {v0, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 212
    :cond_8
    new-instance v0, Ljava/io/InterruptedIOException;

    invoke-direct {v0}, Ljava/io/InterruptedIOException;-><init>()V

    throw v0

    .line 224
    :cond_9
    move-object v10, v4

    :goto_4
    if-ge v0, v8, :cond_a

    new-instance v9, Ljava/lang/String;

    const-string v11, "US-ASCII"

    invoke-direct {v9, v6, v11}, Ljava/lang/String;-><init>([BLjava/lang/String;)V

    const-string v6, "SQLite format 3"

    invoke-virtual {v9, v6}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_a

    .line 225
    invoke-virtual {v1, v10, v5}, Lapp/flux/phone/CallImport;->database(Ljava/io/InputStream;Lapp/flux/phone/OldCalls;)V

    goto :goto_6

    .line 227
    :cond_a
    if-ge v0, v8, :cond_c

    invoke-virtual/range {p4 .. p4}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/String;->isEmpty()Z

    move-result v6

    if-nez v6, :cond_b

    goto :goto_5

    .line 228
    :cond_b
    new-instance v0, Ljava/io/IOException;

    const-string v2, "Choose a text file and enter a contact name"

    invoke-direct {v0, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 229
    :cond_c
    :goto_5
    new-instance v6, Ljava/io/InputStreamReader;

    new-instance v9, Lapp/flux/phone/CallImport$Limited;

    const-wide/32 v11, 0x10000000

    invoke-direct {v9, v10, v11, v12}, Lapp/flux/phone/CallImport$Limited;-><init>(Ljava/io/InputStream;J)V

    const-string v10, "UTF-8"

    invoke-direct {v6, v9, v10}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;Ljava/lang/String;)V

    .line 230
    if-lt v0, v8, :cond_d

    invoke-virtual {v5, v6}, Lapp/flux/phone/OldCalls;->telegram(Ljava/io/Reader;)V

    goto :goto_6

    .line 231
    :cond_d
    move-object/from16 v9, p4

    invoke-virtual {v5, v6, v9}, Lapp/flux/phone/OldCalls;->whatsapp(Ljava/io/Reader;Ljava/lang/String;)V

    .line 233
    :goto_6
    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    .line 234
    invoke-static/range {p5 .. p5}, Lapp/flux/phone/ImportStore;->keys(Ljava/util/List;)Ljava/util/Set;

    move-result-object v9
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_3

    .line 235
    :try_start_3
    new-instance v10, Lapp/flux/phone/ImportStore;

    iget-object v11, v1, Lapp/flux/phone/CallImport;->m:Lapp/flux/phone/Main;

    invoke-direct {v10, v11}, Lapp/flux/phone/ImportStore;-><init>(Landroid/content/Context;)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    .line 237
    :try_start_4
    invoke-virtual {v10}, Lapp/flux/phone/ImportStore;->getReadableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v11

    const-string v12, "SELECT token FROM calls"

    invoke-virtual {v11, v12, v2}, Landroid/database/sqlite/SQLiteDatabase;->rawQuery(Ljava/lang/String;[Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v11
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    .line 236
    nop

    .line 238
    :goto_7
    :try_start_5
    invoke-interface {v11}, Landroid/database/Cursor;->moveToNext()Z

    move-result v12
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    if-nez v12, :cond_15

    .line 239
    if-eqz v11, :cond_e

    :try_start_6
    invoke-interface {v11}, Landroid/database/Cursor;->close()V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_1

    :cond_e
    :try_start_7
    invoke-virtual {v10}, Lapp/flux/phone/ImportStore;->close()V
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_2

    .line 240
    :try_start_8
    new-instance v7, Ljava/util/HashMap;

    invoke-direct {v7}, Ljava/util/HashMap;-><init>()V

    .line 241
    if-ge v0, v8, :cond_11

    .line 242
    invoke-interface/range {p6 .. p6}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_f
    :goto_8
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-nez v8, :cond_10

    goto :goto_9

    :cond_10
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lapp/flux/phone/Main$P;

    .line 243
    iget-object v10, v8, Lapp/flux/phone/Main$P;->matchKey:Ljava/lang/String;

    invoke-virtual {v10}, Ljava/lang/String;->isEmpty()Z

    move-result v10

    if-nez v10, :cond_f

    iget-object v10, v8, Lapp/flux/phone/Main$P;->matchKey:Ljava/lang/String;

    iget-object v8, v8, Lapp/flux/phone/Main$P;->name:Ljava/lang/String;

    invoke-interface {v7, v10, v8}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_8

    .line 244
    :cond_11
    :goto_9
    iget-object v0, v5, Lapp/flux/phone/OldCalls;->data:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_12
    :goto_a
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-nez v8, :cond_13

    .line 251
    new-instance v0, Lapp/flux/phone/CallImport$$ExternalSyntheticLambda12;

    invoke-direct {v0}, Lapp/flux/phone/CallImport$$ExternalSyntheticLambda12;-><init>()V

    invoke-interface {v6, v0}, Ljava/util/List;->sort(Ljava/util/Comparator;)V

    .line 252
    iget-object v0, v1, Lapp/flux/phone/CallImport;->m:Lapp/flux/phone/Main;

    .line 253
    new-instance v7, Lapp/flux/phone/CallImport$$ExternalSyntheticLambda13;

    move-object/from16 p1, v7

    move-object/from16 p2, p0

    move-object/from16 p3, p8

    move-object/from16 p4, p7

    move-object/from16 p5, v6

    move-object/from16 p6, v5

    invoke-direct/range {p1 .. p6}, Lapp/flux/phone/CallImport$$ExternalSyntheticLambda13;-><init>(Lapp/flux/phone/CallImport;Landroid/app/AlertDialog;Ljava/lang/String;Ljava/util/List;Lapp/flux/phone/OldCalls;)V

    .line 252
    invoke-virtual {v0, v7}, Lapp/flux/phone/Main;->runOnUiThread(Ljava/lang/Runnable;)V
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_3

    .line 259
    :try_start_9
    invoke-virtual {v4}, Ljava/io/BufferedInputStream;->close()V
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_4

    if-eqz v3, :cond_21

    :try_start_a
    invoke-virtual {v3}, Ljava/io/InputStream;->close()V
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_5

    goto/16 :goto_f

    .line 244
    :cond_13
    :try_start_b
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lapp/flux/phone/OldCalls$Row;

    .line 245
    iget-object v10, v8, Lapp/flux/phone/OldCalls$Row;->num:Ljava/lang/String;

    invoke-virtual {v10}, Ljava/lang/String;->isEmpty()Z

    move-result v10

    if-nez v10, :cond_14

    .line 246
    iget-object v10, v1, Lapp/flux/phone/CallImport;->m:Lapp/flux/phone/Main;

    iget-object v11, v8, Lapp/flux/phone/OldCalls$Row;->num:Ljava/lang/String;

    invoke-virtual {v10, v11}, Lapp/flux/phone/Main;->phoneKey(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    invoke-interface {v7, v10}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ljava/lang/String;

    .line 247
    if-eqz v10, :cond_14

    iput-object v10, v8, Lapp/flux/phone/OldCalls$Row;->name:Ljava/lang/String;

    .line 249
    :cond_14
    move-object/from16 v12, p7

    invoke-static {v12, v8}, Lapp/flux/phone/ImportStore;->token(Ljava/lang/String;Lapp/flux/phone/OldCalls$Row;)Ljava/lang/String;

    move-result-object v10

    invoke-interface {v9, v10}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_12

    invoke-interface {v6, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_3

    goto :goto_a

    .line 238
    :cond_15
    move-object/from16 v12, p7

    :try_start_c
    invoke-interface {v11, v7}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v13

    invoke-interface {v9, v13}, Ljava/util/Set;->add(Ljava/lang/Object;)Z
    :try_end_c
    .catchall {:try_start_c .. :try_end_c} :catchall_0

    goto/16 :goto_7

    .line 239
    :catchall_0
    move-exception v0

    move-object v2, v0

    if-eqz v11, :cond_16

    :try_start_d
    invoke-interface {v11}, Landroid/database/Cursor;->close()V

    :cond_16
    throw v2
    :try_end_d
    .catchall {:try_start_d .. :try_end_d} :catchall_1

    :catchall_1
    move-exception v0

    if-eqz v2, :cond_17

    if-eq v2, v0, :cond_18

    :try_start_e
    invoke-virtual {v2, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    goto :goto_b

    :cond_17
    move-object v2, v0

    :cond_18
    :goto_b
    invoke-virtual {v10}, Lapp/flux/phone/ImportStore;->close()V

    throw v2
    :try_end_e
    .catchall {:try_start_e .. :try_end_e} :catchall_2

    :catchall_2
    move-exception v0

    if-eqz v2, :cond_19

    if-eq v2, v0, :cond_1a

    :try_start_f
    invoke-virtual {v2, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    goto :goto_c

    :cond_19
    move-object v2, v0

    :cond_1a
    :goto_c
    throw v2

    .line 195
    :cond_1b
    new-instance v0, Ljava/io/IOException;

    const-string v2, "Empty file"

    invoke-direct {v0, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_f
    .catchall {:try_start_f .. :try_end_f} :catchall_3

    .line 259
    :catchall_3
    move-exception v0

    move-object v2, v0

    :try_start_10
    invoke-virtual {v4}, Ljava/io/BufferedInputStream;->close()V

    throw v2
    :try_end_10
    .catchall {:try_start_10 .. :try_end_10} :catchall_4

    :catchall_4
    move-exception v0

    if-nez v2, :cond_1c

    move-object v2, v0

    goto :goto_d

    :cond_1c
    if-eq v2, v0, :cond_1d

    :try_start_11
    invoke-virtual {v2, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_1d
    :goto_d
    if-eqz v3, :cond_1e

    invoke-virtual {v3}, Ljava/io/InputStream;->close()V

    :cond_1e
    throw v2
    :try_end_11
    .catchall {:try_start_11 .. :try_end_11} :catchall_5

    :catchall_5
    move-exception v0

    if-eqz v2, :cond_1f

    if-eq v2, v0, :cond_20

    :try_start_12
    invoke-virtual {v2, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    goto :goto_e

    :cond_1f
    move-object v2, v0

    :cond_20
    :goto_e
    throw v2
    :try_end_12
    .catch Ljava/lang/Exception; {:try_start_12 .. :try_end_12} :catch_0

    :catch_0
    move-exception v0

    .line 260
    iget-object v0, v1, Lapp/flux/phone/CallImport;->m:Lapp/flux/phone/Main;

    .line 261
    new-instance v2, Lapp/flux/phone/CallImport$$ExternalSyntheticLambda14;

    move-object/from16 v3, p8

    invoke-direct {v2, v1, v3}, Lapp/flux/phone/CallImport$$ExternalSyntheticLambda14;-><init>(Lapp/flux/phone/CallImport;Landroid/app/AlertDialog;)V

    .line 260
    invoke-virtual {v0, v2}, Lapp/flux/phone/Main;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 276
    :cond_21
    :goto_f
    return-void
.end method

.method synthetic lambda$14$app-flux-phone-CallImport(Landroid/app/AlertDialog;Ljava/lang/String;Ljava/util/List;Lapp/flux/phone/OldCalls;)V
    .locals 1

    .line 254
    invoke-virtual {p1}, Landroid/app/AlertDialog;->isShowing()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lapp/flux/phone/CallImport;->m:Lapp/flux/phone/Main;

    invoke-virtual {v0}, Lapp/flux/phone/Main;->isDestroyed()Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lapp/flux/phone/CallImport;->m:Lapp/flux/phone/Main;

    invoke-virtual {v0}, Lapp/flux/phone/Main;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_0

    .line 255
    invoke-virtual {p1}, Landroid/app/AlertDialog;->dismiss()V

    .line 256
    iget-object p1, p4, Lapp/flux/phone/OldCalls;->data:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    invoke-interface {p3}, Ljava/util/List;->size()I

    move-result v0

    sub-int/2addr p1, v0

    iget p4, p4, Lapp/flux/phone/OldCalls;->skipped:I

    invoke-virtual {p0, p2, p3, p1, p4}, Lapp/flux/phone/CallImport;->review(Ljava/lang/String;Ljava/util/List;II)V

    .line 258
    :cond_0
    return-void
.end method

.method synthetic lambda$15$app-flux-phone-CallImport(Landroid/app/AlertDialog;)V
    .locals 2

    .line 262
    invoke-virtual {p1}, Landroid/app/AlertDialog;->isShowing()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lapp/flux/phone/CallImport;->m:Lapp/flux/phone/Main;

    invoke-virtual {v0}, Lapp/flux/phone/Main;->isDestroyed()Z

    move-result v0

    if-nez v0, :cond_0

    .line 263
    invoke-virtual {p1}, Landroid/app/AlertDialog;->dismiss()V

    .line 264
    new-instance p1, Landroid/app/AlertDialog$Builder;

    iget-object v0, p0, Lapp/flux/phone/CallImport;->m:Lapp/flux/phone/Main;

    invoke-direct {p1, v0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 265
    const-string v0, "Unable to read history"

    invoke-virtual {p1, v0}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 267
    nop

    .line 266
    const-string v0, "Check the file format. Choose Telegram result.json, an unencrypted WhatsApp call database or a WhatsApp chat text export. Use exports under 256 MB without media and up to 30,000 calls. Nothing was saved."

    invoke-virtual {p1, v0}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 271
    const-string v0, "OK"

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 272
    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    .line 274
    :cond_0
    return-void
.end method

.method synthetic lambda$17$app-flux-phone-CallImport(Lapp/flux/phone/Main$Sheet;)V
    .locals 0

    .line 349
    invoke-virtual {p1}, Lapp/flux/phone/Main$Sheet;->dismiss()V

    .line 350
    invoke-virtual {p0}, Lapp/flux/phone/CallImport;->menu()V

    .line 351
    return-void
.end method

.method synthetic lambda$18$app-flux-phone-CallImport(Lapp/flux/phone/Main$Sheet;Ljava/lang/String;Ljava/util/List;)V
    .locals 1

    .line 361
    invoke-virtual {p1}, Lapp/flux/phone/Main$Sheet;->dismiss()V

    .line 362
    sget-object p1, Lapp/flux/phone/Base;->pool:Ljava/util/concurrent/ExecutorService;

    .line 363
    new-instance v0, Lapp/flux/phone/CallImport$$ExternalSyntheticLambda6;

    invoke-direct {v0, p0, p2, p3}, Lapp/flux/phone/CallImport$$ExternalSyntheticLambda6;-><init>(Lapp/flux/phone/CallImport;Ljava/lang/String;Ljava/util/List;)V

    .line 362
    invoke-interface {p1, v0}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 383
    return-void
.end method

.method synthetic lambda$19$app-flux-phone-CallImport(Ljava/lang/String;Ljava/util/List;)V
    .locals 3

    .line 365
    :try_start_0
    iget-object v0, p0, Lapp/flux/phone/CallImport;->m:Lapp/flux/phone/Main;

    invoke-static {v0, p1, p2}, Lapp/flux/phone/ImportStore;->save(Lapp/flux/phone/Main;Ljava/lang/String;Ljava/util/List;)I

    move-result p2

    .line 366
    iget-object v0, p0, Lapp/flux/phone/CallImport;->m:Lapp/flux/phone/Main;

    iget-object v0, v0, Lapp/flux/phone/Main;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "connect."

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {p1}, Lapp/flux/phone/AppSource;->label(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 v1, 0x1

    invoke-interface {v0, p1, v1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 367
    iget-object p1, p0, Lapp/flux/phone/CallImport;->m:Lapp/flux/phone/Main;

    .line 368
    new-instance v0, Lapp/flux/phone/CallImport$$ExternalSyntheticLambda10;

    invoke-direct {v0, p0, p2}, Lapp/flux/phone/CallImport$$ExternalSyntheticLambda10;-><init>(Lapp/flux/phone/CallImport;I)V

    .line 367
    invoke-virtual {p1, v0}, Lapp/flux/phone/Main;->runOnUiThread(Ljava/lang/Runnable;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 379
    goto :goto_0

    :catch_0
    move-exception p1

    .line 380
    iget-object p1, p0, Lapp/flux/phone/CallImport;->m:Lapp/flux/phone/Main;

    new-instance p2, Lapp/flux/phone/CallImport$$ExternalSyntheticLambda11;

    invoke-direct {p2, p0}, Lapp/flux/phone/CallImport$$ExternalSyntheticLambda11;-><init>(Lapp/flux/phone/CallImport;)V

    invoke-virtual {p1, p2}, Lapp/flux/phone/Main;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 382
    :goto_0
    return-void
.end method

.method synthetic lambda$2$app-flux-phone-CallImport(Lapp/flux/phone/Main$Sheet;)V
    .locals 1

    .line 46
    const/4 v0, 0x2

    invoke-virtual {p0, p1, v0}, Lapp/flux/phone/CallImport;->pick(Lapp/flux/phone/Main$Sheet;I)V

    return-void
.end method

.method synthetic lambda$20$app-flux-phone-CallImport(I)V
    .locals 3

    .line 369
    iget-object v0, p0, Lapp/flux/phone/CallImport;->m:Lapp/flux/phone/Main;

    invoke-virtual {v0}, Lapp/flux/phone/Main;->isDestroyed()Z

    move-result v0

    if-nez v0, :cond_0

    .line 370
    iget-object v0, p0, Lapp/flux/phone/CallImport;->m:Lapp/flux/phone/Main;

    const/4 v1, 0x0

    iput v1, v0, Lapp/flux/phone/Main;->tab:I

    .line 371
    iget-object v0, p0, Lapp/flux/phone/CallImport;->m:Lapp/flux/phone/Main;

    iput-boolean v1, v0, Lapp/flux/phone/Main;->missed:Z

    .line 372
    iget-object v0, p0, Lapp/flux/phone/CallImport;->m:Lapp/flux/phone/Main;

    iget-object v0, v0, Lapp/flux/phone/Main;->query:Landroid/widget/EditText;

    const-string v2, ""

    invoke-virtual {v0, v2}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 373
    iget-object v0, p0, Lapp/flux/phone/CallImport;->m:Lapp/flux/phone/Main;

    invoke-virtual {v0, v1}, Lapp/flux/phone/Main;->searchMode(Z)V

    .line 374
    iget-object v0, p0, Lapp/flux/phone/CallImport;->m:Lapp/flux/phone/Main;

    invoke-virtual {v0, v1}, Lapp/flux/phone/Main;->navbar(I)V

    .line 375
    iget-object v0, p0, Lapp/flux/phone/CallImport;->m:Lapp/flux/phone/Main;

    invoke-virtual {v0}, Lapp/flux/phone/Main;->load()V

    .line 376
    iget-object v0, p0, Lapp/flux/phone/CallImport;->m:Lapp/flux/phone/Main;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p1

    invoke-direct {v1, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string p1, " calls imported"

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Lapp/flux/phone/Main;->toast(Ljava/lang/String;)V

    .line 378
    :cond_0
    return-void
.end method

.method synthetic lambda$21$app-flux-phone-CallImport()V
    .locals 2

    .line 380
    iget-object v0, p0, Lapp/flux/phone/CallImport;->m:Lapp/flux/phone/Main;

    const-string v1, "Import failed. No calls saved."

    invoke-virtual {v0, v1}, Lapp/flux/phone/Main;->toast(Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$3$app-flux-phone-CallImport(Lapp/flux/phone/Main$Sheet;)V
    .locals 1

    .line 47
    const/4 v0, 0x3

    invoke-virtual {p0, p1, v0}, Lapp/flux/phone/CallImport;->pick(Lapp/flux/phone/Main$Sheet;I)V

    return-void
.end method

.method synthetic lambda$4$app-flux-phone-CallImport(Lapp/flux/phone/Main$Sheet;)V
    .locals 3

    .line 57
    new-instance v0, Landroid/app/AlertDialog$Builder;

    iget-object v1, p0, Lapp/flux/phone/CallImport;->m:Lapp/flux/phone/Main;

    invoke-direct {v0, v1}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 58
    const-string v1, "Remove imported history?"

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 60
    nop

    .line 59
    const-string v1, "Only imported records in Flux are removed. Live calls and the original files are kept."

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 62
    const-string v1, "Cancel"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 64
    nop

    .line 65
    new-instance v1, Lapp/flux/phone/CallImport$$ExternalSyntheticLambda21;

    invoke-direct {v1, p0, p1}, Lapp/flux/phone/CallImport$$ExternalSyntheticLambda21;-><init>(Lapp/flux/phone/CallImport;Lapp/flux/phone/Main$Sheet;)V

    .line 63
    const-string p1, "Remove"

    invoke-virtual {v0, p1, v1}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 81
    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void
.end method

.method synthetic lambda$5$app-flux-phone-CallImport(Lapp/flux/phone/Main$Sheet;Landroid/content/DialogInterface;I)V
    .locals 0

    .line 66
    invoke-virtual {p1}, Lapp/flux/phone/Main$Sheet;->dismiss()V

    .line 67
    sget-object p1, Lapp/flux/phone/Base;->pool:Ljava/util/concurrent/ExecutorService;

    .line 68
    new-instance p2, Lapp/flux/phone/CallImport$$ExternalSyntheticLambda0;

    invoke-direct {p2, p0}, Lapp/flux/phone/CallImport$$ExternalSyntheticLambda0;-><init>(Lapp/flux/phone/CallImport;)V

    .line 67
    invoke-interface {p1, p2}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 80
    return-void
.end method

.method synthetic lambda$6$app-flux-phone-CallImport()V
    .locals 2

    .line 70
    :try_start_0
    iget-object v0, p0, Lapp/flux/phone/CallImport;->m:Lapp/flux/phone/Main;

    invoke-static {v0}, Lapp/flux/phone/ImportStore;->clear(Lapp/flux/phone/Main;)V

    .line 71
    iget-object v0, p0, Lapp/flux/phone/CallImport;->m:Lapp/flux/phone/Main;

    .line 72
    new-instance v1, Lapp/flux/phone/CallImport$$ExternalSyntheticLambda15;

    invoke-direct {v1, p0}, Lapp/flux/phone/CallImport$$ExternalSyntheticLambda15;-><init>(Lapp/flux/phone/CallImport;)V

    .line 71
    invoke-virtual {v0, v1}, Lapp/flux/phone/Main;->runOnUiThread(Ljava/lang/Runnable;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 76
    goto :goto_0

    :catch_0
    move-exception v0

    .line 77
    iget-object v0, p0, Lapp/flux/phone/CallImport;->m:Lapp/flux/phone/Main;

    new-instance v1, Lapp/flux/phone/CallImport$$ExternalSyntheticLambda16;

    invoke-direct {v1, p0}, Lapp/flux/phone/CallImport$$ExternalSyntheticLambda16;-><init>(Lapp/flux/phone/CallImport;)V

    invoke-virtual {v0, v1}, Lapp/flux/phone/Main;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 79
    :goto_0
    return-void
.end method

.method synthetic lambda$7$app-flux-phone-CallImport()V
    .locals 2

    .line 73
    iget-object v0, p0, Lapp/flux/phone/CallImport;->m:Lapp/flux/phone/Main;

    invoke-virtual {v0}, Lapp/flux/phone/Main;->load()V

    .line 74
    iget-object v0, p0, Lapp/flux/phone/CallImport;->m:Lapp/flux/phone/Main;

    const-string v1, "Imported calls removed"

    invoke-virtual {v0, v1}, Lapp/flux/phone/Main;->toast(Ljava/lang/String;)V

    .line 75
    return-void
.end method

.method synthetic lambda$8$app-flux-phone-CallImport()V
    .locals 2

    .line 77
    iget-object v0, p0, Lapp/flux/phone/CallImport;->m:Lapp/flux/phone/Main;

    const-string v1, "Couldn\u2019t clear imports"

    invoke-virtual {v0, v1}, Lapp/flux/phone/Main;->toast(Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$9$app-flux-phone-CallImport(Lapp/flux/phone/Main$Sheet;ILandroid/net/Uri;Landroid/widget/EditText;)V
    .locals 0

    .line 129
    invoke-virtual {p1}, Lapp/flux/phone/Main$Sheet;->dismiss()V

    .line 130
    invoke-virtual {p4}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 p4, 0x0

    invoke-virtual {p0, p2, p3, p1, p4}, Lapp/flux/phone/CallImport;->read(ILandroid/net/Uri;Ljava/lang/String;Z)V

    .line 131
    return-void
.end method

.method menu()V
    .locals 5

    .line 27
    new-instance v0, Lapp/flux/phone/Main$Sheet;

    iget-object v1, p0, Lapp/flux/phone/CallImport;->m:Lapp/flux/phone/Main;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const-string v2, ""

    const/4 v3, 0x1

    const-string v4, "Import previous calls"

    invoke-direct {v0, v1, v4, v2, v3}, Lapp/flux/phone/Main$Sheet;-><init>(Lapp/flux/phone/Main;Ljava/lang/String;Ljava/lang/String;Z)V

    .line 28
    iget-object v1, p0, Lapp/flux/phone/CallImport;->m:Lapp/flux/phone/Main;

    .line 29
    nop

    .line 30
    nop

    .line 28
    const-string v2, "Files are read on this phone. Choose only your own trusted export. Review the calls first. Only call details are saved, never messages or media."

    invoke-virtual {v1, v0, v2}, Lapp/flux/phone/Main;->description(Lapp/flux/phone/Main$Sheet;Ljava/lang/String;)V

    .line 32
    const-string v1, "WhatsApp"

    invoke-virtual {v0, v1}, Lapp/flux/phone/Main$Sheet;->section(Ljava/lang/String;)V

    .line 33
    iget-object v2, p0, Lapp/flux/phone/CallImport;->m:Lapp/flux/phone/Main;

    .line 34
    nop

    .line 35
    nop

    .line 33
    const-string v3, "Choose a chat TXT or ZIP exported without media (day or month first), or a compatible unencrypted SQLite file with a call_log table. Encrypted backups cannot be opened."

    invoke-virtual {v2, v0, v3}, Lapp/flux/phone/Main;->description(Lapp/flux/phone/Main$Sheet;Ljava/lang/String;)V

    .line 38
    new-instance v2, Lapp/flux/phone/CallImport$$ExternalSyntheticLambda1;

    invoke-direct {v2, p0, v0}, Lapp/flux/phone/CallImport$$ExternalSyntheticLambda1;-><init>(Lapp/flux/phone/CallImport;Lapp/flux/phone/Main$Sheet;)V

    const v3, 0xe0b0

    const-string v4, "WhatsApp  \u00b7  Wupp"

    invoke-virtual {v0, v3, v4, v2}, Lapp/flux/phone/Main$Sheet;->item(ILjava/lang/String;Ljava/lang/Runnable;)V

    .line 39
    new-instance v2, Lapp/flux/phone/CallImport$$ExternalSyntheticLambda2;

    invoke-direct {v2, p0, v0}, Lapp/flux/phone/CallImport$$ExternalSyntheticLambda2;-><init>(Lapp/flux/phone/CallImport;Lapp/flux/phone/Main$Sheet;)V

    invoke-virtual {v0, v3, v1, v2}, Lapp/flux/phone/Main$Sheet;->item(ILjava/lang/String;Ljava/lang/Runnable;)V

    .line 40
    const-string v1, "Telegram"

    invoke-virtual {v0, v1}, Lapp/flux/phone/Main$Sheet;->section(Ljava/lang/String;)V

    .line 41
    iget-object v2, p0, Lapp/flux/phone/CallImport;->m:Lapp/flux/phone/Main;

    .line 42
    nop

    .line 43
    nop

    .line 41
    const-string v4, "In Telegram Desktop, export personal chats as machine-readable JSON without media. Choose result.json or a ZIP containing that file. Use Exteragram for your Telegram account there."

    invoke-virtual {v2, v0, v4}, Lapp/flux/phone/Main;->description(Lapp/flux/phone/Main$Sheet;Ljava/lang/String;)V

    .line 46
    new-instance v2, Lapp/flux/phone/CallImport$$ExternalSyntheticLambda3;

    invoke-direct {v2, p0, v0}, Lapp/flux/phone/CallImport$$ExternalSyntheticLambda3;-><init>(Lapp/flux/phone/CallImport;Lapp/flux/phone/Main$Sheet;)V

    const-string v4, "Exteragram"

    invoke-virtual {v0, v3, v4, v2}, Lapp/flux/phone/Main$Sheet;->item(ILjava/lang/String;Ljava/lang/Runnable;)V

    .line 47
    new-instance v2, Lapp/flux/phone/CallImport$$ExternalSyntheticLambda4;

    invoke-direct {v2, p0, v0}, Lapp/flux/phone/CallImport$$ExternalSyntheticLambda4;-><init>(Lapp/flux/phone/CallImport;Lapp/flux/phone/Main$Sheet;)V

    invoke-virtual {v0, v3, v1, v2}, Lapp/flux/phone/Main$Sheet;->item(ILjava/lang/String;Ljava/lang/Runnable;)V

    .line 48
    const-string v1, "Manage imports"

    invoke-virtual {v0, v1}, Lapp/flux/phone/Main$Sheet;->section(Ljava/lang/String;)V

    .line 49
    iget-object v1, p0, Lapp/flux/phone/CallImport;->m:Lapp/flux/phone/Main;

    .line 50
    nop

    .line 51
    nop

    .line 49
    const-string v2, "Only calls present in the file can be imported. App calls with unknown direction stay unclassified. Importing again skips matching records."

    invoke-virtual {v1, v0, v2}, Lapp/flux/phone/Main;->description(Lapp/flux/phone/Main$Sheet;Ljava/lang/String;)V

    .line 53
    nop

    .line 54
    nop

    .line 55
    nop

    .line 56
    new-instance v1, Lapp/flux/phone/CallImport$$ExternalSyntheticLambda5;

    invoke-direct {v1, p0, v0}, Lapp/flux/phone/CallImport$$ExternalSyntheticLambda5;-><init>(Lapp/flux/phone/CallImport;Lapp/flux/phone/Main$Sheet;)V

    .line 53
    const v2, 0xe872

    const-string v3, "Remove imported calls"

    invoke-virtual {v0, v2, v3, v1}, Lapp/flux/phone/Main$Sheet;->item(ILjava/lang/String;Ljava/lang/Runnable;)V

    .line 82
    invoke-virtual {v0}, Lapp/flux/phone/Main$Sheet;->show()V

    .line 83
    return-void
.end method

.method pick(Lapp/flux/phone/Main$Sheet;I)V
    .locals 3

    .line 87
    :try_start_0
    iget-object v0, p0, Lapp/flux/phone/CallImport;->m:Lapp/flux/phone/Main;

    .line 88
    new-instance v1, Landroid/content/Intent;

    const-string v2, "android.intent.action.OPEN_DOCUMENT"

    invoke-direct {v1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 89
    const-string v2, "*/*"

    invoke-virtual {v1, v2}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v1

    .line 90
    const-string v2, "android.intent.category.OPENABLE"

    invoke-virtual {v1, v2}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v1

    .line 91
    add-int/lit16 p2, p2, 0x262

    .line 87
    invoke-virtual {v0, v1, p2}, Lapp/flux/phone/Main;->startActivityForResult(Landroid/content/Intent;I)V

    .line 92
    invoke-virtual {p1}, Lapp/flux/phone/Main$Sheet;->dismiss()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 93
    goto :goto_0

    :catch_0
    move-exception p1

    .line 94
    iget-object p1, p0, Lapp/flux/phone/CallImport;->m:Lapp/flux/phone/Main;

    const-string p2, "No file picker available"

    invoke-virtual {p1, p2}, Lapp/flux/phone/Main;->toast(Ljava/lang/String;)V

    .line 96
    :goto_0
    return-void
.end method

.method read(ILandroid/net/Uri;Ljava/lang/String;Z)V
    .locals 13

    .line 177
    move-object v1, p0

    sget-object v0, Lapp/flux/phone/CallImport;->APPS:[Ljava/lang/String;

    aget-object v8, v0, p1

    .line 178
    iget-object v0, v1, Lapp/flux/phone/CallImport;->m:Lapp/flux/phone/Main;

    iget-object v6, v0, Lapp/flux/phone/Main;->history:Ljava/util/List;

    iget-object v0, v1, Lapp/flux/phone/CallImport;->m:Lapp/flux/phone/Main;

    iget-object v7, v0, Lapp/flux/phone/Main;->contacts:Ljava/util/List;

    .line 180
    new-instance v0, Landroid/app/AlertDialog$Builder;

    iget-object v2, v1, Lapp/flux/phone/CallImport;->m:Lapp/flux/phone/Main;

    invoke-direct {v0, v2}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 181
    const-string v2, "Reading call history"

    invoke-virtual {v0, v2}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 182
    const-string v2, "Looking for call events\u2026"

    invoke-virtual {v0, v2}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 183
    const-string v2, "Cancel"

    const/4 v3, 0x0

    invoke-virtual {v0, v2, v3}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 184
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    move-result-object v10

    .line 179
    nop

    .line 186
    sget-object v11, Lapp/flux/phone/Base;->pool:Ljava/util/concurrent/ExecutorService;

    .line 187
    new-instance v12, Lapp/flux/phone/CallImport$$ExternalSyntheticLambda19;

    move-object v0, v12

    move-object v2, p2

    move/from16 v3, p4

    move v4, p1

    move-object/from16 v5, p3

    move-object v9, v10

    invoke-direct/range {v0 .. v9}, Lapp/flux/phone/CallImport$$ExternalSyntheticLambda19;-><init>(Lapp/flux/phone/CallImport;Landroid/net/Uri;ZILjava/lang/String;Ljava/util/List;Ljava/util/List;Ljava/lang/String;Landroid/app/AlertDialog;)V

    .line 186
    invoke-interface {v11, v12}, Ljava/util/concurrent/ExecutorService;->submit(Ljava/lang/Runnable;)Ljava/util/concurrent/Future;

    move-result-object v0

    .line 185
    nop

    .line 277
    new-instance v1, Lapp/flux/phone/CallImport$$ExternalSyntheticLambda20;

    invoke-direct {v1, v0}, Lapp/flux/phone/CallImport$$ExternalSyntheticLambda20;-><init>(Ljava/util/concurrent/Future;)V

    invoke-virtual {v10, v1}, Landroid/app/AlertDialog;->setOnDismissListener(Landroid/content/DialogInterface$OnDismissListener;)V

    .line 278
    return-void
.end method

.method review(Ljava/lang/String;Ljava/util/List;II)V
    .locals 18
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Lapp/flux/phone/OldCalls$Row;",
            ">;II)V"
        }
    .end annotation

    .line 326
    move-object/from16 v0, p0

    move-object/from16 v1, p2

    move/from16 v2, p3

    new-instance v3, Lapp/flux/phone/Main$Sheet;

    iget-object v4, v0, Lapp/flux/phone/CallImport;->m:Lapp/flux/phone/Main;

    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const/4 v5, 0x1

    const-string v6, "Review calls"

    const-string v7, ""

    invoke-direct {v3, v4, v6, v7, v5}, Lapp/flux/phone/Main$Sheet;-><init>(Lapp/flux/phone/Main;Ljava/lang/String;Ljava/lang/String;Z)V

    .line 327
    invoke-virtual {v0, v3}, Lapp/flux/phone/CallImport;->secure(Landroid/app/Dialog;)V

    .line 328
    iget-object v4, v0, Lapp/flux/phone/CallImport;->m:Lapp/flux/phone/Main;

    .line 329
    nop

    .line 330
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-static/range {p1 .. p1}, Lapp/flux/phone/AppSource;->label(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-static {v6}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v6

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 331
    const-string v6, "  \u00b7  "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    .line 332
    invoke-interface/range {p2 .. p2}, Ljava/util/List;->size()I

    move-result v8

    invoke-virtual {v5, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    .line 333
    const-string v8, " new  \u00b7  "

    invoke-virtual {v5, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    .line 334
    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    .line 335
    const-string v8, " duplicates  \u00b7  "

    invoke-virtual {v5, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    .line 336
    move/from16 v8, p4

    invoke-virtual {v5, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    .line 337
    const-string v8, " skipped"

    invoke-virtual {v5, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    .line 330
    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    .line 328
    invoke-virtual {v4, v3, v5}, Lapp/flux/phone/Main;->description(Lapp/flux/phone/Main$Sheet;Ljava/lang/String;)V

    .line 338
    invoke-interface/range {p2 .. p2}, Ljava/util/List;->isEmpty()Z

    move-result v4

    const v5, 0xe2c6

    if-eqz v4, :cond_1

    .line 339
    iget-object v1, v0, Lapp/flux/phone/CallImport;->m:Lapp/flux/phone/Main;

    .line 340
    nop

    .line 341
    if-lez v2, :cond_0

    .line 342
    const-string v2, "These calls are already in Flux."

    goto :goto_0

    .line 343
    :cond_0
    const-string v2, "No recognizable calls found. Some WhatsApp exports omit calls. Check the source file and date order, or select a different export."

    .line 339
    :goto_0
    invoke-virtual {v1, v3, v2}, Lapp/flux/phone/Main;->description(Lapp/flux/phone/Main$Sheet;Ljava/lang/String;)V

    .line 345
    nop

    .line 346
    nop

    .line 347
    nop

    .line 348
    new-instance v1, Lapp/flux/phone/CallImport$$ExternalSyntheticLambda17;

    invoke-direct {v1, v0, v3}, Lapp/flux/phone/CallImport$$ExternalSyntheticLambda17;-><init>(Lapp/flux/phone/CallImport;Lapp/flux/phone/Main$Sheet;)V

    .line 345
    const-string v0, "Choose another file"

    invoke-virtual {v3, v5, v0, v1}, Lapp/flux/phone/Main$Sheet;->item(ILjava/lang/String;Ljava/lang/Runnable;)V

    .line 352
    goto :goto_2

    .line 353
    :cond_1
    iget-object v2, v0, Lapp/flux/phone/CallImport;->m:Lapp/flux/phone/Main;

    .line 354
    nop

    .line 355
    nop

    .line 353
    const-string v4, "Importing enables this app in Flux Connect. Times are shown in your local time zone. Only calls in the export are included."

    invoke-virtual {v2, v3, v4}, Lapp/flux/phone/Main;->description(Lapp/flux/phone/Main$Sheet;Ljava/lang/String;)V

    .line 357
    nop

    .line 358
    nop

    .line 359
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v4, "Import "

    invoke-direct {v2, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-interface/range {p2 .. p2}, Ljava/util/List;->size()I

    move-result v4

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v4, " calls"

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 360
    new-instance v8, Lapp/flux/phone/CallImport$$ExternalSyntheticLambda18;

    move-object/from16 v9, p1

    invoke-direct {v8, v0, v3, v9, v1}, Lapp/flux/phone/CallImport$$ExternalSyntheticLambda18;-><init>(Lapp/flux/phone/CallImport;Lapp/flux/phone/Main$Sheet;Ljava/lang/String;Ljava/util/List;)V

    .line 357
    invoke-virtual {v3, v5, v2, v8}, Lapp/flux/phone/Main$Sheet;->item(ILjava/lang/String;Ljava/lang/Runnable;)V

    .line 384
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v5, "Latest "

    invoke-direct {v2, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-interface/range {p2 .. p2}, Ljava/util/List;->size()I

    move-result v5

    const/16 v8, 0xc

    invoke-static {v8, v5}, Ljava/lang/Math;->min(II)I

    move-result v5

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v3, v2}, Lapp/flux/phone/Main$Sheet;->section(Ljava/lang/String;)V

    .line 387
    nop

    .line 386
    const/4 v2, 0x2

    const/4 v4, 0x3

    invoke-static {v2, v4}, Ljava/text/DateFormat;->getDateTimeInstance(II)Ljava/text/DateFormat;

    move-result-object v2

    .line 385
    nop

    .line 388
    const/4 v9, 0x0

    :goto_1
    invoke-interface/range {p2 .. p2}, Ljava/util/List;->size()I

    move-result v10

    invoke-static {v10, v8}, Ljava/lang/Math;->min(II)I

    move-result v10

    if-lt v9, v10, :cond_2

    .line 412
    :goto_2
    invoke-virtual {v3}, Lapp/flux/phone/Main$Sheet;->show()V

    .line 413
    return-void

    .line 389
    :cond_2
    invoke-interface {v1, v9}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Lapp/flux/phone/OldCalls$Row;

    .line 390
    iget-object v11, v0, Lapp/flux/phone/CallImport;->m:Lapp/flux/phone/Main;

    iget-object v12, v3, Lapp/flux/phone/Main$Sheet;->body:Landroid/widget/LinearLayout;

    iget-object v13, v0, Lapp/flux/phone/CallImport;->m:Lapp/flux/phone/Main;

    invoke-virtual {v13}, Lapp/flux/phone/Main;->col()Landroid/widget/LinearLayout;

    move-result-object v13

    const/4 v14, -0x1

    const/4 v15, -0x2

    invoke-virtual {v11, v12, v13, v14, v15}, Lapp/flux/phone/Main;->put(Landroid/widget/LinearLayout;Landroid/view/View;II)Landroid/view/View;

    move-result-object v11

    check-cast v11, Landroid/widget/LinearLayout;

    .line 391
    iget-object v12, v0, Lapp/flux/phone/CallImport;->m:Lapp/flux/phone/Main;

    iget-object v13, v0, Lapp/flux/phone/CallImport;->m:Lapp/flux/phone/Main;

    iget v13, v13, Lapp/flux/phone/Main;->SOFT:I

    const/16 v8, 0x14

    invoke-virtual {v12, v11, v13, v8}, Lapp/flux/phone/Main;->bg(Landroid/view/View;II)V

    .line 392
    iget-object v8, v0, Lapp/flux/phone/CallImport;->m:Lapp/flux/phone/Main;

    const/16 v12, 0xa

    const/16 v13, 0x10

    invoke-virtual {v8, v11, v13, v12}, Lapp/flux/phone/Main;->pad(Landroid/view/View;II)V

    .line 393
    iget-object v8, v0, Lapp/flux/phone/CallImport;->m:Lapp/flux/phone/Main;

    iget-object v12, v0, Lapp/flux/phone/CallImport;->m:Lapp/flux/phone/Main;

    iget-object v5, v10, Lapp/flux/phone/OldCalls$Row;->name:Ljava/lang/String;

    iget-object v15, v0, Lapp/flux/phone/CallImport;->m:Lapp/flux/phone/Main;

    iget v15, v15, Lapp/flux/phone/Main;->FG:I

    invoke-virtual {v12, v5, v13, v15}, Lapp/flux/phone/Main;->left(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v5

    const/16 v12, 0x19

    invoke-virtual {v8, v11, v5, v14, v12}, Lapp/flux/phone/Main;->put(Landroid/widget/LinearLayout;Landroid/view/View;II)Landroid/view/View;

    .line 395
    iget-object v5, v0, Lapp/flux/phone/CallImport;->m:Lapp/flux/phone/Main;

    .line 396
    nop

    .line 397
    iget-object v8, v0, Lapp/flux/phone/CallImport;->m:Lapp/flux/phone/Main;

    .line 398
    new-instance v12, Ljava/lang/StringBuilder;

    iget v13, v10, Lapp/flux/phone/OldCalls$Row;->type:I

    invoke-static {v13}, Lapp/flux/phone/OldCalls;->label(I)Ljava/lang/String;

    move-result-object v13

    invoke-static {v13}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v13

    invoke-direct {v12, v13}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 399
    invoke-virtual {v12, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    .line 400
    new-instance v13, Ljava/util/Date;

    iget-wide v14, v10, Lapp/flux/phone/OldCalls$Row;->at:J

    invoke-direct {v13, v14, v15}, Ljava/util/Date;-><init>(J)V

    invoke-virtual {v2, v13}, Ljava/text/DateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    .line 401
    iget-wide v13, v10, Lapp/flux/phone/OldCalls$Row;->seconds:J

    const-wide/16 v16, 0x0

    cmp-long v13, v13, v16

    if-lez v13, :cond_3

    .line 402
    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-wide v14, v10, Lapp/flux/phone/OldCalls$Row;->seconds:J

    invoke-static {v14, v15}, Landroid/text/format/DateUtils;->formatElapsedTime(J)Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v13

    goto :goto_3

    .line 403
    :cond_3
    move-object v13, v7

    .line 401
    :goto_3
    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    .line 398
    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    .line 404
    nop

    .line 405
    iget v10, v10, Lapp/flux/phone/OldCalls$Row;->type:I

    if-ne v10, v4, :cond_4

    iget-object v10, v0, Lapp/flux/phone/CallImport;->m:Lapp/flux/phone/Main;

    iget v10, v10, Lapp/flux/phone/Main;->RED:I

    goto :goto_4

    :cond_4
    iget-object v10, v0, Lapp/flux/phone/CallImport;->m:Lapp/flux/phone/Main;

    iget v10, v10, Lapp/flux/phone/Main;->DIM:I

    .line 397
    :goto_4
    const/16 v13, 0xd

    invoke-virtual {v8, v12, v13, v10}, Lapp/flux/phone/Main;->left(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v8

    .line 406
    nop

    .line 407
    nop

    .line 395
    const/4 v10, -0x2

    const/4 v12, -0x1

    invoke-virtual {v5, v11, v8, v12, v10}, Lapp/flux/phone/Main;->put(Landroid/widget/LinearLayout;Landroid/view/View;II)Landroid/view/View;

    move-result-object v5

    check-cast v5, Landroid/widget/TextView;

    .line 394
    nop

    .line 408
    const/4 v8, 0x0

    invoke-virtual {v5, v8}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 409
    iget-object v5, v0, Lapp/flux/phone/CallImport;->m:Lapp/flux/phone/Main;

    iget-object v10, v3, Lapp/flux/phone/Main$Sheet;->body:Landroid/widget/LinearLayout;

    const/4 v11, 0x4

    invoke-virtual {v5, v10, v11}, Lapp/flux/phone/Main;->gap(Landroid/widget/LinearLayout;I)V

    .line 388
    add-int/lit8 v9, v9, 0x1

    const/16 v8, 0xc

    goto/16 :goto_1
.end method

.method secure(Landroid/app/Dialog;)V
    .locals 1

    .line 151
    invoke-virtual {p1}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object p1

    const/16 v0, 0x2000

    invoke-virtual {p1, v0}, Landroid/view/Window;->addFlags(I)V

    .line 152
    return-void
.end method

.method selected(ILandroid/net/Uri;)V
    .locals 11

    .line 99
    const-string v0, "content"

    invoke-virtual {p2}, Landroid/net/Uri;->getScheme()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 100
    :cond_0
    const/4 v0, 0x2

    const/4 v1, 0x0

    const-string v2, ""

    if-lt p1, v0, :cond_1

    .line 101
    invoke-virtual {p0, p1, p2, v2, v1}, Lapp/flux/phone/CallImport;->read(ILandroid/net/Uri;Ljava/lang/String;Z)V

    .line 102
    return-void

    .line 104
    :cond_1
    nop

    .line 105
    nop

    .line 106
    const/4 v0, 0x0

    :try_start_0
    iget-object v3, p0, Lapp/flux/phone/CallImport;->m:Lapp/flux/phone/Main;

    invoke-virtual {v3}, Lapp/flux/phone/Main;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v4

    .line 107
    const-string v3, "_display_name"

    filled-new-array {v3}, [Ljava/lang/String;

    move-result-object v6

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v7, 0x0

    move-object v5, p2

    invoke-virtual/range {v4 .. v9}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v3
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    .line 105
    nop

    .line 108
    if-eqz v3, :cond_3

    :try_start_1
    invoke-interface {v3}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v4

    if-eqz v4, :cond_3

    .line 110
    invoke-interface {v3, v1}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v1

    .line 111
    const-string v4, "(?i)\\.(txt|zip|db|sqlite)$"

    invoke-virtual {v1, v4, v2}, Ljava/lang/String;->replaceFirst(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 112
    const-string v4, "(?i)^(WhatsApp Chat with |WhatsApp Chat - |\u0645\u062d\u0627\u062f\u062b\u0629 \u0648\u0627\u062a\u0633\u0627\u0628 \u0645\u0639 )"

    invoke-virtual {v1, v4, v2}, Ljava/lang/String;->replaceFirst(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 109
    goto :goto_0

    .line 113
    :catchall_0
    move-exception v0

    if-eqz v3, :cond_2

    :try_start_2
    invoke-interface {v3}, Landroid/database/Cursor;->close()V

    :cond_2
    throw v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    :cond_3
    move-object v1, v2

    :goto_0
    if-eqz v3, :cond_6

    :try_start_3
    invoke-interface {v3}, Landroid/database/Cursor;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_3

    :catchall_1
    move-exception v3

    move-object v10, v3

    move-object v3, v1

    move-object v1, v10

    goto :goto_1

    :catchall_2
    move-exception v1

    move-object v3, v2

    :goto_1
    if-eqz v0, :cond_4

    if-eq v0, v1, :cond_5

    :try_start_4
    invoke-virtual {v0, v1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    goto :goto_2

    :cond_4
    move-object v0, v1

    :cond_5
    :goto_2
    throw v0
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_0

    :catch_0
    move-exception v0

    move-object v1, v3

    .line 115
    :cond_6
    :goto_3
    new-instance v0, Lapp/flux/phone/Main$Sheet;

    iget-object v3, p0, Lapp/flux/phone/CallImport;->m:Lapp/flux/phone/Main;

    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const-string v4, "WhatsApp import"

    const/4 v5, 0x1

    invoke-direct {v0, v3, v4, v2, v5}, Lapp/flux/phone/Main$Sheet;-><init>(Lapp/flux/phone/Main;Ljava/lang/String;Ljava/lang/String;Z)V

    .line 116
    iget-object v2, p0, Lapp/flux/phone/CallImport;->m:Lapp/flux/phone/Main;

    .line 117
    nop

    .line 118
    nop

    .line 116
    const-string v3, "For a text export, confirm the other person\u2019s name and date order. A database uses its own phone numbers and timestamps."

    invoke-virtual {v2, v0, v3}, Lapp/flux/phone/Main;->description(Lapp/flux/phone/Main$Sheet;Ljava/lang/String;)V

    .line 120
    iget-object v2, p0, Lapp/flux/phone/CallImport;->m:Lapp/flux/phone/Main;

    iget-object v3, v0, Lapp/flux/phone/Main$Sheet;->body:Landroid/widget/LinearLayout;

    new-instance v4, Landroid/widget/EditText;

    iget-object v6, p0, Lapp/flux/phone/CallImport;->m:Lapp/flux/phone/Main;

    invoke-direct {v4, v6}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    const/4 v6, -0x1

    const/16 v7, 0x3c

    invoke-virtual {v2, v3, v4, v6, v7}, Lapp/flux/phone/Main;->put(Landroid/widget/LinearLayout;Landroid/view/View;II)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/EditText;

    .line 121
    invoke-virtual {v2, v5}, Landroid/widget/EditText;->setSingleLine(Z)V

    .line 122
    const-string v3, "Contact name"

    invoke-virtual {v2, v3}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    .line 123
    invoke-virtual {v2, v1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 124
    iget-object v1, p0, Lapp/flux/phone/CallImport;->m:Lapp/flux/phone/Main;

    iget v1, v1, Lapp/flux/phone/Main;->FG:I

    invoke-virtual {v2, v1}, Landroid/widget/EditText;->setTextColor(I)V

    .line 125
    nop

    .line 126
    nop

    .line 127
    nop

    .line 128
    new-instance v1, Lapp/flux/phone/CallImport$$ExternalSyntheticLambda7;

    move-object v3, v1

    move-object v4, p0

    move-object v5, v0

    move v6, p1

    move-object v7, p2

    move-object v8, v2

    invoke-direct/range {v3 .. v8}, Lapp/flux/phone/CallImport$$ExternalSyntheticLambda7;-><init>(Lapp/flux/phone/CallImport;Lapp/flux/phone/Main$Sheet;ILandroid/net/Uri;Landroid/widget/EditText;)V

    .line 125
    const v9, 0xe889

    const-string v3, "Day / month / year"

    invoke-virtual {v0, v9, v3, v1}, Lapp/flux/phone/Main$Sheet;->item(ILjava/lang/String;Ljava/lang/Runnable;)V

    .line 132
    nop

    .line 133
    nop

    .line 134
    nop

    .line 135
    new-instance v1, Lapp/flux/phone/CallImport$$ExternalSyntheticLambda8;

    move-object v3, v1

    invoke-direct/range {v3 .. v8}, Lapp/flux/phone/CallImport$$ExternalSyntheticLambda8;-><init>(Lapp/flux/phone/CallImport;Lapp/flux/phone/Main$Sheet;ILandroid/net/Uri;Landroid/widget/EditText;)V

    .line 132
    const-string v2, "Month / day / year"

    invoke-virtual {v0, v9, v2, v1}, Lapp/flux/phone/Main$Sheet;->item(ILjava/lang/String;Ljava/lang/Runnable;)V

    .line 139
    nop

    .line 140
    nop

    .line 141
    nop

    .line 142
    new-instance v1, Lapp/flux/phone/CallImport$$ExternalSyntheticLambda9;

    invoke-direct {v1, p0, v0, p1, p2}, Lapp/flux/phone/CallImport$$ExternalSyntheticLambda9;-><init>(Lapp/flux/phone/CallImport;Lapp/flux/phone/Main$Sheet;ILandroid/net/Uri;)V

    .line 139
    const-string p1, "Read database"

    invoke-virtual {v0, v9, p1, v1}, Lapp/flux/phone/Main$Sheet;->item(ILjava/lang/String;Ljava/lang/Runnable;)V

    .line 146
    invoke-virtual {p0, v0}, Lapp/flux/phone/CallImport;->secure(Landroid/app/Dialog;)V

    .line 147
    invoke-virtual {v0}, Lapp/flux/phone/Main$Sheet;->show()V

    .line 148
    return-void
.end method
