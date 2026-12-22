.class public final synthetic Lapp/flux/phone/DeviceTranslation$$ExternalSyntheticLambda2;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Ljava/util/concurrent/atomic/AtomicBoolean;

.field public final synthetic f$1:Landroid/os/CancellationSignal;

.field public final synthetic f$2:Ljava/util/function/Consumer;

.field public final synthetic f$3:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Ljava/util/concurrent/atomic/AtomicBoolean;Landroid/os/CancellationSignal;Ljava/util/function/Consumer;Ljava/lang/String;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lapp/flux/phone/DeviceTranslation$$ExternalSyntheticLambda2;->f$0:Ljava/util/concurrent/atomic/AtomicBoolean;

    iput-object p2, p0, Lapp/flux/phone/DeviceTranslation$$ExternalSyntheticLambda2;->f$1:Landroid/os/CancellationSignal;

    iput-object p3, p0, Lapp/flux/phone/DeviceTranslation$$ExternalSyntheticLambda2;->f$2:Ljava/util/function/Consumer;

    iput-object p4, p0, Lapp/flux/phone/DeviceTranslation$$ExternalSyntheticLambda2;->f$3:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 4

    .line 0
    iget-object v0, p0, Lapp/flux/phone/DeviceTranslation$$ExternalSyntheticLambda2;->f$0:Ljava/util/concurrent/atomic/AtomicBoolean;

    iget-object v1, p0, Lapp/flux/phone/DeviceTranslation$$ExternalSyntheticLambda2;->f$1:Landroid/os/CancellationSignal;

    iget-object v2, p0, Lapp/flux/phone/DeviceTranslation$$ExternalSyntheticLambda2;->f$2:Ljava/util/function/Consumer;

    iget-object v3, p0, Lapp/flux/phone/DeviceTranslation$$ExternalSyntheticLambda2;->f$3:Ljava/lang/String;

    invoke-static {v0, v1, v2, v3}, Lapp/flux/phone/DeviceTranslation;->lambda$1(Ljava/util/concurrent/atomic/AtomicBoolean;Landroid/os/CancellationSignal;Ljava/util/function/Consumer;Ljava/lang/String;)V

    return-void
.end method
