.class final Lapp/flux/phone/DeviceTranslation;
.super Ljava/lang/Object;
.source "DeviceTranslation.java"


# direct methods
.method constructor <init>()V
    .locals 0

    .line 10
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic lambda$0(Ljava/util/concurrent/atomic/AtomicBoolean;[Landroid/view/translation/Translator;Ljava/util/function/Consumer;Ljava/lang/String;)V
    .locals 2

    .line 20
    const/4 v0, 0x1

    const/4 v1, 0x0

    invoke-virtual {p0, v1, v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->compareAndSet(ZZ)Z

    move-result p0

    if-eqz p0, :cond_1

    .line 21
    aget-object p0, p1, v1

    if-eqz p0, :cond_0

    aget-object p0, p1, v1

    invoke-virtual {p0}, Landroid/view/translation/Translator;->destroy()V

    .line 22
    :cond_0
    invoke-interface {p2, p3}, Ljava/util/function/Consumer;->accept(Ljava/lang/Object;)V

    .line 24
    :cond_1
    return-void
.end method

.method static synthetic lambda$1(Ljava/util/concurrent/atomic/AtomicBoolean;Landroid/os/CancellationSignal;Ljava/util/function/Consumer;Ljava/lang/String;)V
    .locals 0

    .line 28
    invoke-virtual {p0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result p0

    if-nez p0, :cond_0

    .line 29
    invoke-virtual {p1}, Landroid/os/CancellationSignal;->cancel()V

    .line 30
    invoke-interface {p2, p3}, Ljava/util/function/Consumer;->accept(Ljava/lang/Object;)V

    .line 32
    :cond_0
    return-void
.end method

.method static synthetic lambda$2(Ljava/util/function/Consumer;Ljava/lang/String;Ljava/util/concurrent/atomic/AtomicBoolean;[Landroid/view/translation/Translator;Ljava/lang/String;Landroid/os/CancellationSignal;Lapp/flux/phone/Base;Landroid/view/translation/Translator;)V
    .locals 0

    .line 44
    if-nez p7, :cond_0

    .line 45
    invoke-interface {p0, p1}, Ljava/util/function/Consumer;->accept(Ljava/lang/Object;)V

    .line 46
    return-void

    .line 48
    :cond_0
    invoke-virtual {p2}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result p2

    if-eqz p2, :cond_1

    .line 49
    invoke-virtual {p7}, Landroid/view/translation/Translator;->destroy()V

    .line 50
    return-void

    .line 52
    :cond_1
    const/4 p2, 0x0

    aput-object p7, p3, p2

    .line 55
    :try_start_0
    new-instance p2, Landroid/view/translation/TranslationRequest$Builder;

    invoke-direct {p2}, Landroid/view/translation/TranslationRequest$Builder;-><init>()V

    .line 57
    invoke-static {p4}, Landroid/view/translation/TranslationRequestValue;->forText(Ljava/lang/CharSequence;)Landroid/view/translation/TranslationRequestValue;

    move-result-object p3

    invoke-static {p3}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object p3

    .line 56
    invoke-virtual {p2, p3}, Landroid/view/translation/TranslationRequest$Builder;->setTranslationRequestValues(Ljava/util/List;)Landroid/view/translation/TranslationRequest$Builder;

    move-result-object p2

    .line 58
    invoke-virtual {p2}, Landroid/view/translation/TranslationRequest$Builder;->build()Landroid/view/translation/TranslationRequest;

    move-result-object p2

    .line 54
    nop

    .line 59
    nop

    .line 60
    nop

    .line 61
    nop

    .line 62
    invoke-virtual {p6}, Lapp/flux/phone/Base;->getMainExecutor()Ljava/util/concurrent/Executor;

    move-result-object p3

    .line 63
    new-instance p4, Lapp/flux/phone/DeviceTranslation$$ExternalSyntheticLambda0;

    invoke-direct {p4, p0, p1}, Lapp/flux/phone/DeviceTranslation$$ExternalSyntheticLambda0;-><init>(Ljava/util/function/Consumer;Ljava/lang/String;)V

    .line 59
    invoke-virtual {p7, p2, p5, p3, p4}, Landroid/view/translation/Translator;->translate(Landroid/view/translation/TranslationRequest;Landroid/os/CancellationSignal;Ljava/util/concurrent/Executor;Ljava/util/function/Consumer;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 70
    goto :goto_0

    :catch_0
    move-exception p2

    .line 71
    invoke-interface {p0, p1}, Ljava/util/function/Consumer;->accept(Ljava/lang/Object;)V

    .line 73
    :goto_0
    return-void
.end method

.method static synthetic lambda$3(Ljava/util/function/Consumer;Ljava/lang/String;Landroid/view/translation/TranslationResponse;)V
    .locals 1

    .line 64
    invoke-virtual {p2}, Landroid/view/translation/TranslationResponse;->getTranslationResponseValues()Landroid/util/SparseArray;

    move-result-object p2

    const/4 v0, 0x0

    invoke-virtual {p2, v0}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Landroid/view/translation/TranslationResponseValue;

    .line 65
    nop

    .line 66
    if-eqz p2, :cond_1

    invoke-virtual {p2}, Landroid/view/translation/TranslationResponseValue;->getText()Ljava/lang/CharSequence;

    move-result-object v0

    if-eqz v0, :cond_1

    invoke-virtual {p2}, Landroid/view/translation/TranslationResponseValue;->getText()Ljava/lang/CharSequence;

    move-result-object v0

    invoke-interface {v0}, Ljava/lang/CharSequence;->length()I

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 68
    :cond_0
    invoke-virtual {p2}, Landroid/view/translation/TranslationResponseValue;->getText()Ljava/lang/CharSequence;

    move-result-object p1

    invoke-interface {p1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p1

    goto :goto_1

    .line 67
    :cond_1
    :goto_0
    nop

    .line 65
    :goto_1
    invoke-interface {p0, p1}, Ljava/util/function/Consumer;->accept(Ljava/lang/Object;)V

    .line 69
    return-void
.end method

.method static run(Lapp/flux/phone/Base;Ljava/lang/String;ZLjava/util/function/Consumer;)V
    .locals 12
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lapp/flux/phone/Base;",
            "Ljava/lang/String;",
            "Z",
            "Ljava/util/function/Consumer<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 13
    nop

    .line 12
    nop

    .line 15
    new-instance v3, Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-direct {v3}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>()V

    .line 16
    new-instance v6, Landroid/os/CancellationSignal;

    invoke-direct {v6}, Landroid/os/CancellationSignal;-><init>()V

    .line 17
    const/4 v0, 0x1

    new-array v4, v0, [Landroid/view/translation/Translator;

    .line 19
    new-instance v8, Lapp/flux/phone/DeviceTranslation$$ExternalSyntheticLambda1;

    invoke-direct {v8, v3, v4, p3}, Lapp/flux/phone/DeviceTranslation$$ExternalSyntheticLambda1;-><init>(Ljava/util/concurrent/atomic/AtomicBoolean;[Landroid/view/translation/Translator;Ljava/util/function/Consumer;)V

    .line 18
    nop

    .line 25
    new-instance p3, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {p3, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    .line 27
    new-instance v1, Lapp/flux/phone/DeviceTranslation$$ExternalSyntheticLambda2;

    const-string v9, "On-device translation unavailable for this pair. Check installed language models or use connected translation."

    invoke-direct {v1, v3, v6, v8, v9}, Lapp/flux/phone/DeviceTranslation$$ExternalSyntheticLambda2;-><init>(Ljava/util/concurrent/atomic/AtomicBoolean;Landroid/os/CancellationSignal;Ljava/util/function/Consumer;Ljava/lang/String;)V

    .line 33
    nop

    .line 26
    const-wide/16 v10, 0x3a98

    invoke-virtual {p3, v1, v10, v11}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 35
    :try_start_0
    const-class p3, Landroid/view/translation/TranslationManager;

    invoke-virtual {p0, p3}, Lapp/flux/phone/Base;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Landroid/view/translation/TranslationManager;

    .line 37
    new-instance v1, Landroid/view/translation/TranslationSpec;

    new-instance v2, Landroid/icu/util/ULocale;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    const-string v5, "ar"

    const-string v7, "en"

    if-eqz p2, :cond_0

    move-object v10, v5

    goto :goto_0

    :cond_0
    move-object v10, v7

    :goto_0
    :try_start_1
    invoke-direct {v2, v10}, Landroid/icu/util/ULocale;-><init>(Ljava/lang/String;)V

    invoke-direct {v1, v2, v0}, Landroid/view/translation/TranslationSpec;-><init>(Landroid/icu/util/ULocale;I)V

    .line 36
    nop

    .line 39
    new-instance v2, Landroid/view/translation/TranslationSpec;

    new-instance v10, Landroid/icu/util/ULocale;

    if-eqz p2, :cond_1

    move-object v5, v7

    :cond_1
    invoke-direct {v10, v5}, Landroid/icu/util/ULocale;-><init>(Ljava/lang/String;)V

    invoke-direct {v2, v10, v0}, Landroid/view/translation/TranslationSpec;-><init>(Landroid/icu/util/ULocale;I)V

    .line 38
    nop

    .line 40
    nop

    .line 41
    new-instance p2, Landroid/view/translation/TranslationContext$Builder;

    invoke-direct {p2, v1, v2}, Landroid/view/translation/TranslationContext$Builder;-><init>(Landroid/view/translation/TranslationSpec;Landroid/view/translation/TranslationSpec;)V

    invoke-virtual {p2}, Landroid/view/translation/TranslationContext$Builder;->build()Landroid/view/translation/TranslationContext;

    move-result-object p2

    .line 42
    invoke-virtual {p0}, Lapp/flux/phone/Base;->getMainExecutor()Ljava/util/concurrent/Executor;

    move-result-object v10

    .line 43
    new-instance v11, Lapp/flux/phone/DeviceTranslation$$ExternalSyntheticLambda3;

    move-object v0, v11

    move-object v1, v8

    move-object v2, v9

    move-object v5, p1

    move-object v7, p0

    invoke-direct/range {v0 .. v7}, Lapp/flux/phone/DeviceTranslation$$ExternalSyntheticLambda3;-><init>(Ljava/util/function/Consumer;Ljava/lang/String;Ljava/util/concurrent/atomic/AtomicBoolean;[Landroid/view/translation/Translator;Ljava/lang/String;Landroid/os/CancellationSignal;Lapp/flux/phone/Base;)V

    .line 40
    invoke-virtual {p3, p2, v10, v11}, Landroid/view/translation/TranslationManager;->createOnDeviceTranslator(Landroid/view/translation/TranslationContext;Ljava/util/concurrent/Executor;Ljava/util/function/Consumer;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    .line 74
    goto :goto_1

    :catch_0
    move-exception p0

    .line 75
    invoke-interface {v8, v9}, Ljava/util/function/Consumer;->accept(Ljava/lang/Object;)V

    .line 77
    :goto_1
    return-void
.end method
