.class public Lapp/flux/phone/Filter;
.super Landroid/telecom/CallScreeningService;
.source "Filter.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 7
    invoke-direct {p0}, Landroid/telecom/CallScreeningService;-><init>()V

    return-void
.end method


# virtual methods
.method synthetic lambda$0$app-flux-phone-Filter(Ljava/util/concurrent/atomic/AtomicBoolean;Landroid/telecom/Call$Details;)V
    .locals 2

    .line 15
    const/4 v0, 0x0

    const/4 v1, 0x1

    invoke-virtual {p1, v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->compareAndSet(ZZ)Z

    move-result p1

    if-eqz p1, :cond_0

    new-instance p1, Landroid/telecom/CallScreeningService$CallResponse$Builder;

    invoke-direct {p1}, Landroid/telecom/CallScreeningService$CallResponse$Builder;-><init>()V

    invoke-virtual {p1}, Landroid/telecom/CallScreeningService$CallResponse$Builder;->build()Landroid/telecom/CallScreeningService$CallResponse;

    move-result-object p1

    invoke-virtual {p0, p2, p1}, Lapp/flux/phone/Filter;->respondToCall(Landroid/telecom/Call$Details;Landroid/telecom/CallScreeningService$CallResponse;)V

    .line 16
    :cond_0
    return-void
.end method

.method synthetic lambda$1$app-flux-phone-Filter(Landroid/telecom/Call$Details;Landroid/os/Handler;Ljava/util/concurrent/atomic/AtomicBoolean;)V
    .locals 16

    .line 20
    move-object/from16 v1, p0

    move-object/from16 v2, p1

    .line 22
    const/4 v3, 0x0

    :try_start_0
    const-string v0, "phone"

    invoke-virtual {v1, v0, v3}, Lapp/flux/phone/Filter;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    .line 23
    invoke-virtual/range {p1 .. p1}, Landroid/telecom/Call$Details;->getHandle()Landroid/net/Uri;

    move-result-object v4

    invoke-virtual {v4}, Landroid/net/Uri;->getSchemeSpecificPart()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Landroid/telephony/PhoneNumberUtils;->normalizeNumber(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 24
    const-class v5, Landroid/telephony/TelephonyManager;

    invoke-virtual {v1, v5}, Lapp/flux/phone/Filter;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroid/telephony/TelephonyManager;

    .line 25
    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v6

    const/4 v7, 0x5

    if-lt v6, v7, :cond_f

    .line 26
    invoke-virtual {v5, v4}, Landroid/telephony/TelephonyManager;->isEmergencyNumber(Ljava/lang/String;)Z

    move-result v6

    if-nez v6, :cond_f

    .line 27
    const/16 v6, 0x800

    invoke-virtual {v2, v6}, Landroid/telecom/Call$Details;->hasProperty(I)Z

    move-result v6

    if-nez v6, :cond_f

    .line 28
    const/4 v6, 0x4

    invoke-virtual {v2, v6}, Landroid/telecom/Call$Details;->hasProperty(I)Z

    move-result v6

    if-nez v6, :cond_f

    .line 29
    invoke-virtual {v5}, Landroid/telephony/TelephonyManager;->getNetworkCountryIso()Ljava/lang/String;

    move-result-object v5

    .line 32
    invoke-virtual {v5}, Ljava/lang/String;->isEmpty()Z

    move-result v6

    if-eqz v6, :cond_0

    const-string v5, "IQ"

    goto :goto_0

    :cond_0
    sget-object v6, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v5, v6}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v5

    .line 31
    :goto_0
    invoke-static {v4, v5}, Landroid/telephony/PhoneNumberUtils;->formatNumberToE164(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 30
    nop

    .line 33
    const-string v6, "unknownMode"

    invoke-interface {v0, v6, v3}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v6

    .line 34
    invoke-virtual/range {p1 .. p1}, Landroid/telecom/Call$Details;->getContactDisplayName()Ljava/lang/String;

    move-result-object v7

    const/4 v8, 0x1

    if-nez v7, :cond_1

    invoke-virtual/range {p1 .. p1}, Landroid/telecom/Call$Details;->getContactPhotoUri()Landroid/net/Uri;

    move-result-object v7

    if-nez v7, :cond_1

    move v7, v8

    goto :goto_1

    :cond_1
    move v7, v3

    .line 35
    :goto_1
    if-eqz v7, :cond_7

    .line 36
    if-eqz v6, :cond_7

    .line 37
    const-string v9, "android.permission.READ_CONTACTS"

    invoke-virtual {v1, v9}, Lapp/flux/phone/Filter;->checkSelfPermission(Ljava/lang/String;)I

    move-result v9

    if-nez v9, :cond_7

    .line 40
    sget-object v7, Landroid/provider/ContactsContract$PhoneLookup;->CONTENT_FILTER_URI:Landroid/net/Uri;

    .line 41
    invoke-static {v4}, Landroid/net/Uri;->encode(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    .line 39
    invoke-static {v7, v9}, Landroid/net/Uri;->withAppendedPath(Landroid/net/Uri;Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v11
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 38
    nop

    .line 42
    nop

    .line 43
    const/4 v7, 0x0

    :try_start_1
    invoke-virtual/range {p0 .. p0}, Lapp/flux/phone/Filter;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v10

    const-string v9, "_id"

    filled-new-array {v9}, [Ljava/lang/String;

    move-result-object v12

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/4 v13, 0x0

    invoke-virtual/range {v10 .. v15}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v9
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 42
    nop

    .line 44
    if-eqz v9, :cond_3

    :try_start_2
    invoke-interface {v9}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v10
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    if-nez v10, :cond_3

    move v10, v8

    goto :goto_2

    .line 45
    :catchall_0
    move-exception v0

    move-object v7, v0

    if-eqz v9, :cond_2

    :try_start_3
    invoke-interface {v9}, Landroid/database/Cursor;->close()V

    :cond_2
    throw v7

    .line 44
    :cond_3
    move v10, v3

    .line 45
    :goto_2
    if-eqz v9, :cond_4

    invoke-interface {v9}, Landroid/database/Cursor;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .line 48
    :cond_4
    move v7, v10

    goto :goto_4

    .line 45
    :catchall_1
    move-exception v0

    if-eqz v7, :cond_5

    if-eq v7, v0, :cond_6

    :try_start_4
    invoke-virtual {v7, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    goto :goto_3

    :cond_5
    move-object v7, v0

    :cond_6
    :goto_3
    throw v7

    .line 48
    :cond_7
    :goto_4
    invoke-virtual/range {p1 .. p1}, Landroid/telecom/Call$Details;->getCallerNumberVerificationStatus()I

    move-result v9

    .line 49
    nop

    .line 48
    const/4 v10, 0x2

    if-ne v9, v10, :cond_8

    move v9, v8

    goto :goto_5

    :cond_8
    move v9, v3

    .line 47
    :goto_5
    nop

    .line 50
    if-nez v5, :cond_9

    move-object v5, v4

    :cond_9
    const-string v11, "prefix"

    const-string v12, ""

    invoke-interface {v0, v11, v12}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    invoke-static {v4, v5, v11}, Lapp/flux/phone/Rules;->matches(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z

    move-result v4

    .line 51
    if-nez v4, :cond_b

    if-eqz v7, :cond_a

    if-eq v6, v10, :cond_b

    :cond_a
    move v4, v3

    goto :goto_6

    :cond_b
    move v4, v8

    .line 53
    :goto_6
    if-nez v4, :cond_e

    if-eqz v7, :cond_c

    if-eq v6, v8, :cond_d

    :cond_c
    if-eqz v9, :cond_e

    const-string v5, "spamSilent"

    invoke-interface {v0, v5, v3}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_0

    if-eqz v0, :cond_e

    .line 52
    :cond_d
    move v3, v8

    goto :goto_7

    :cond_e
    nop

    .line 55
    :goto_7
    move v0, v3

    move v3, v4

    goto :goto_8

    .line 59
    :cond_f
    move v0, v3

    goto :goto_8

    .line 55
    :catch_0
    move-exception v0

    .line 56
    move v0, v3

    .line 59
    :goto_8
    new-instance v4, Landroid/telecom/CallScreeningService$CallResponse$Builder;

    invoke-direct {v4}, Landroid/telecom/CallScreeningService$CallResponse$Builder;-><init>()V

    .line 60
    invoke-virtual {v4, v3}, Landroid/telecom/CallScreeningService$CallResponse$Builder;->setDisallowCall(Z)Landroid/telecom/CallScreeningService$CallResponse$Builder;

    move-result-object v4

    .line 61
    invoke-virtual {v4, v3}, Landroid/telecom/CallScreeningService$CallResponse$Builder;->setRejectCall(Z)Landroid/telecom/CallScreeningService$CallResponse$Builder;

    move-result-object v3

    .line 62
    invoke-virtual {v3, v0}, Landroid/telecom/CallScreeningService$CallResponse$Builder;->setSilenceCall(Z)Landroid/telecom/CallScreeningService$CallResponse$Builder;

    move-result-object v0

    .line 63
    invoke-virtual {v0}, Landroid/telecom/CallScreeningService$CallResponse$Builder;->build()Landroid/telecom/CallScreeningService$CallResponse;

    move-result-object v0

    .line 58
    nop

    .line 64
    nop

    .line 65
    new-instance v3, Lapp/flux/phone/Filter$$ExternalSyntheticLambda0;

    move-object/from16 v4, p3

    invoke-direct {v3, v1, v4, v2, v0}, Lapp/flux/phone/Filter$$ExternalSyntheticLambda0;-><init>(Lapp/flux/phone/Filter;Ljava/util/concurrent/atomic/AtomicBoolean;Landroid/telecom/Call$Details;Landroid/telecom/CallScreeningService$CallResponse;)V

    .line 64
    move-object/from16 v1, p2

    invoke-virtual {v1, v3}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 68
    return-void
.end method

.method synthetic lambda$2$app-flux-phone-Filter(Ljava/util/concurrent/atomic/AtomicBoolean;Landroid/telecom/Call$Details;Landroid/telecom/CallScreeningService$CallResponse;)V
    .locals 2

    .line 66
    const/4 v0, 0x0

    const/4 v1, 0x1

    invoke-virtual {p1, v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->compareAndSet(ZZ)Z

    move-result p1

    if-eqz p1, :cond_0

    invoke-virtual {p0, p2, p3}, Lapp/flux/phone/Filter;->respondToCall(Landroid/telecom/Call$Details;Landroid/telecom/CallScreeningService$CallResponse;)V

    .line 67
    :cond_0
    return-void
.end method

.method public onScreenCall(Landroid/telecom/Call$Details;)V
    .locals 5

    .line 9
    invoke-virtual {p1}, Landroid/telecom/Call$Details;->getCallDirection()I

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 11
    :cond_0
    new-instance v0, Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-direct {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>()V

    .line 10
    nop

    .line 12
    new-instance v1, Landroid/os/Handler;

    invoke-virtual {p0}, Lapp/flux/phone/Filter;->getMainLooper()Landroid/os/Looper;

    move-result-object v2

    invoke-direct {v1, v2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    .line 13
    nop

    .line 14
    new-instance v2, Lapp/flux/phone/Filter$$ExternalSyntheticLambda1;

    invoke-direct {v2, p0, v0, p1}, Lapp/flux/phone/Filter$$ExternalSyntheticLambda1;-><init>(Lapp/flux/phone/Filter;Ljava/util/concurrent/atomic/AtomicBoolean;Landroid/telecom/Call$Details;)V

    .line 17
    nop

    .line 13
    const-wide/16 v3, 0xa28

    invoke-virtual {v1, v2, v3, v4}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 18
    sget-object v2, Lapp/flux/phone/Base;->pool:Ljava/util/concurrent/ExecutorService;

    .line 19
    new-instance v3, Lapp/flux/phone/Filter$$ExternalSyntheticLambda2;

    invoke-direct {v3, p0, p1, v1, v0}, Lapp/flux/phone/Filter$$ExternalSyntheticLambda2;-><init>(Lapp/flux/phone/Filter;Landroid/telecom/Call$Details;Landroid/os/Handler;Ljava/util/concurrent/atomic/AtomicBoolean;)V

    .line 18
    invoke-interface {v2, v3}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 69
    return-void
.end method
