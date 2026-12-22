.class public final synthetic Lapp/flux/phone/Filter$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lapp/flux/phone/Filter;

.field public final synthetic f$1:Ljava/util/concurrent/atomic/AtomicBoolean;

.field public final synthetic f$2:Landroid/telecom/Call$Details;


# direct methods
.method public synthetic constructor <init>(Lapp/flux/phone/Filter;Ljava/util/concurrent/atomic/AtomicBoolean;Landroid/telecom/Call$Details;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lapp/flux/phone/Filter$$ExternalSyntheticLambda1;->f$0:Lapp/flux/phone/Filter;

    iput-object p2, p0, Lapp/flux/phone/Filter$$ExternalSyntheticLambda1;->f$1:Ljava/util/concurrent/atomic/AtomicBoolean;

    iput-object p3, p0, Lapp/flux/phone/Filter$$ExternalSyntheticLambda1;->f$2:Landroid/telecom/Call$Details;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 3

    .line 0
    iget-object v0, p0, Lapp/flux/phone/Filter$$ExternalSyntheticLambda1;->f$0:Lapp/flux/phone/Filter;

    iget-object v1, p0, Lapp/flux/phone/Filter$$ExternalSyntheticLambda1;->f$1:Ljava/util/concurrent/atomic/AtomicBoolean;

    iget-object v2, p0, Lapp/flux/phone/Filter$$ExternalSyntheticLambda1;->f$2:Landroid/telecom/Call$Details;

    invoke-virtual {v0, v1, v2}, Lapp/flux/phone/Filter;->lambda$0$app-flux-phone-Filter(Ljava/util/concurrent/atomic/AtomicBoolean;Landroid/telecom/Call$Details;)V

    return-void
.end method
