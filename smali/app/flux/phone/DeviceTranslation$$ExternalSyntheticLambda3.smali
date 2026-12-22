.class public final synthetic Lapp/flux/phone/DeviceTranslation$$ExternalSyntheticLambda3;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Consumer;


# instance fields
.field public final synthetic f$0:Ljava/util/function/Consumer;

.field public final synthetic f$1:Ljava/lang/String;

.field public final synthetic f$2:Ljava/util/concurrent/atomic/AtomicBoolean;

.field public final synthetic f$3:[Landroid/view/translation/Translator;

.field public final synthetic f$4:Ljava/lang/String;

.field public final synthetic f$5:Landroid/os/CancellationSignal;

.field public final synthetic f$6:Lapp/flux/phone/Base;


# direct methods
.method public synthetic constructor <init>(Ljava/util/function/Consumer;Ljava/lang/String;Ljava/util/concurrent/atomic/AtomicBoolean;[Landroid/view/translation/Translator;Ljava/lang/String;Landroid/os/CancellationSignal;Lapp/flux/phone/Base;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lapp/flux/phone/DeviceTranslation$$ExternalSyntheticLambda3;->f$0:Ljava/util/function/Consumer;

    iput-object p2, p0, Lapp/flux/phone/DeviceTranslation$$ExternalSyntheticLambda3;->f$1:Ljava/lang/String;

    iput-object p3, p0, Lapp/flux/phone/DeviceTranslation$$ExternalSyntheticLambda3;->f$2:Ljava/util/concurrent/atomic/AtomicBoolean;

    iput-object p4, p0, Lapp/flux/phone/DeviceTranslation$$ExternalSyntheticLambda3;->f$3:[Landroid/view/translation/Translator;

    iput-object p5, p0, Lapp/flux/phone/DeviceTranslation$$ExternalSyntheticLambda3;->f$4:Ljava/lang/String;

    iput-object p6, p0, Lapp/flux/phone/DeviceTranslation$$ExternalSyntheticLambda3;->f$5:Landroid/os/CancellationSignal;

    iput-object p7, p0, Lapp/flux/phone/DeviceTranslation$$ExternalSyntheticLambda3;->f$6:Lapp/flux/phone/Base;

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .locals 8

    .line 0
    iget-object v0, p0, Lapp/flux/phone/DeviceTranslation$$ExternalSyntheticLambda3;->f$0:Ljava/util/function/Consumer;

    iget-object v1, p0, Lapp/flux/phone/DeviceTranslation$$ExternalSyntheticLambda3;->f$1:Ljava/lang/String;

    iget-object v2, p0, Lapp/flux/phone/DeviceTranslation$$ExternalSyntheticLambda3;->f$2:Ljava/util/concurrent/atomic/AtomicBoolean;

    iget-object v3, p0, Lapp/flux/phone/DeviceTranslation$$ExternalSyntheticLambda3;->f$3:[Landroid/view/translation/Translator;

    iget-object v4, p0, Lapp/flux/phone/DeviceTranslation$$ExternalSyntheticLambda3;->f$4:Ljava/lang/String;

    iget-object v5, p0, Lapp/flux/phone/DeviceTranslation$$ExternalSyntheticLambda3;->f$5:Landroid/os/CancellationSignal;

    iget-object v6, p0, Lapp/flux/phone/DeviceTranslation$$ExternalSyntheticLambda3;->f$6:Lapp/flux/phone/Base;

    move-object v7, p1

    check-cast v7, Landroid/view/translation/Translator;

    invoke-static/range {v0 .. v7}, Lapp/flux/phone/DeviceTranslation;->lambda$2(Ljava/util/function/Consumer;Ljava/lang/String;Ljava/util/concurrent/atomic/AtomicBoolean;[Landroid/view/translation/Translator;Ljava/lang/String;Landroid/os/CancellationSignal;Lapp/flux/phone/Base;Landroid/view/translation/Translator;)V

    return-void
.end method
