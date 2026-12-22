.class public final synthetic Lapp/flux/phone/Filter$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lapp/flux/phone/Filter;

.field public final synthetic f$1:Ljava/util/concurrent/atomic/AtomicBoolean;

.field public final synthetic f$2:Landroid/telecom/Call$Details;

.field public final synthetic f$3:Landroid/telecom/CallScreeningService$CallResponse;


# direct methods
.method public synthetic constructor <init>(Lapp/flux/phone/Filter;Ljava/util/concurrent/atomic/AtomicBoolean;Landroid/telecom/Call$Details;Landroid/telecom/CallScreeningService$CallResponse;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lapp/flux/phone/Filter$$ExternalSyntheticLambda0;->f$0:Lapp/flux/phone/Filter;

    iput-object p2, p0, Lapp/flux/phone/Filter$$ExternalSyntheticLambda0;->f$1:Ljava/util/concurrent/atomic/AtomicBoolean;

    iput-object p3, p0, Lapp/flux/phone/Filter$$ExternalSyntheticLambda0;->f$2:Landroid/telecom/Call$Details;

    iput-object p4, p0, Lapp/flux/phone/Filter$$ExternalSyntheticLambda0;->f$3:Landroid/telecom/CallScreeningService$CallResponse;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 4

    .line 0
    iget-object v0, p0, Lapp/flux/phone/Filter$$ExternalSyntheticLambda0;->f$0:Lapp/flux/phone/Filter;

    iget-object v1, p0, Lapp/flux/phone/Filter$$ExternalSyntheticLambda0;->f$1:Ljava/util/concurrent/atomic/AtomicBoolean;

    iget-object v2, p0, Lapp/flux/phone/Filter$$ExternalSyntheticLambda0;->f$2:Landroid/telecom/Call$Details;

    iget-object v3, p0, Lapp/flux/phone/Filter$$ExternalSyntheticLambda0;->f$3:Landroid/telecom/CallScreeningService$CallResponse;

    invoke-virtual {v0, v1, v2, v3}, Lapp/flux/phone/Filter;->lambda$2$app-flux-phone-Filter(Ljava/util/concurrent/atomic/AtomicBoolean;Landroid/telecom/Call$Details;Landroid/telecom/CallScreeningService$CallResponse;)V

    return-void
.end method
