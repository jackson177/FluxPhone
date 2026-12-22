.class public final synthetic Lapp/flux/phone/Live$$ExternalSyntheticLambda29;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lapp/flux/phone/Live;

.field public final synthetic f$1:I

.field public final synthetic f$2:Landroid/telecom/Call;


# direct methods
.method public synthetic constructor <init>(Lapp/flux/phone/Live;ILandroid/telecom/Call;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lapp/flux/phone/Live$$ExternalSyntheticLambda29;->f$0:Lapp/flux/phone/Live;

    iput p2, p0, Lapp/flux/phone/Live$$ExternalSyntheticLambda29;->f$1:I

    iput-object p3, p0, Lapp/flux/phone/Live$$ExternalSyntheticLambda29;->f$2:Landroid/telecom/Call;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 3

    .line 0
    iget-object v0, p0, Lapp/flux/phone/Live$$ExternalSyntheticLambda29;->f$0:Lapp/flux/phone/Live;

    iget v1, p0, Lapp/flux/phone/Live$$ExternalSyntheticLambda29;->f$1:I

    iget-object v2, p0, Lapp/flux/phone/Live$$ExternalSyntheticLambda29;->f$2:Landroid/telecom/Call;

    invoke-virtual {v0, v1, v2}, Lapp/flux/phone/Live;->lambda$32$app-flux-phone-Live(ILandroid/telecom/Call;)V

    return-void
.end method
