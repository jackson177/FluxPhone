.class public final synthetic Lapp/flux/phone/Filter$$ExternalSyntheticLambda2;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lapp/flux/phone/Filter;

.field public final synthetic f$1:Landroid/telecom/Call$Details;

.field public final synthetic f$2:Landroid/os/Handler;

.field public final synthetic f$3:Ljava/util/concurrent/atomic/AtomicBoolean;


# direct methods
.method public synthetic constructor <init>(Lapp/flux/phone/Filter;Landroid/telecom/Call$Details;Landroid/os/Handler;Ljava/util/concurrent/atomic/AtomicBoolean;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lapp/flux/phone/Filter$$ExternalSyntheticLambda2;->f$0:Lapp/flux/phone/Filter;

    iput-object p2, p0, Lapp/flux/phone/Filter$$ExternalSyntheticLambda2;->f$1:Landroid/telecom/Call$Details;

    iput-object p3, p0, Lapp/flux/phone/Filter$$ExternalSyntheticLambda2;->f$2:Landroid/os/Handler;

    iput-object p4, p0, Lapp/flux/phone/Filter$$ExternalSyntheticLambda2;->f$3:Ljava/util/concurrent/atomic/AtomicBoolean;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 4

    .line 0
    iget-object v0, p0, Lapp/flux/phone/Filter$$ExternalSyntheticLambda2;->f$0:Lapp/flux/phone/Filter;

    iget-object v1, p0, Lapp/flux/phone/Filter$$ExternalSyntheticLambda2;->f$1:Landroid/telecom/Call$Details;

    iget-object v2, p0, Lapp/flux/phone/Filter$$ExternalSyntheticLambda2;->f$2:Landroid/os/Handler;

    iget-object v3, p0, Lapp/flux/phone/Filter$$ExternalSyntheticLambda2;->f$3:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0, v1, v2, v3}, Lapp/flux/phone/Filter;->lambda$1$app-flux-phone-Filter(Landroid/telecom/Call$Details;Landroid/os/Handler;Ljava/util/concurrent/atomic/AtomicBoolean;)V

    return-void
.end method
