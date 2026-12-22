.class public final synthetic Lapp/flux/phone/Live$$ExternalSyntheticLambda17;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Landroid/telecom/Call;

.field public final synthetic f$1:Landroid/telecom/PhoneAccountHandle;


# direct methods
.method public synthetic constructor <init>(Landroid/telecom/Call;Landroid/telecom/PhoneAccountHandle;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lapp/flux/phone/Live$$ExternalSyntheticLambda17;->f$0:Landroid/telecom/Call;

    iput-object p2, p0, Lapp/flux/phone/Live$$ExternalSyntheticLambda17;->f$1:Landroid/telecom/PhoneAccountHandle;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 2

    .line 0
    iget-object v0, p0, Lapp/flux/phone/Live$$ExternalSyntheticLambda17;->f$0:Landroid/telecom/Call;

    iget-object v1, p0, Lapp/flux/phone/Live$$ExternalSyntheticLambda17;->f$1:Landroid/telecom/PhoneAccountHandle;

    invoke-static {v0, v1}, Lapp/flux/phone/Live;->lambda$14(Landroid/telecom/Call;Landroid/telecom/PhoneAccountHandle;)V

    return-void
.end method
