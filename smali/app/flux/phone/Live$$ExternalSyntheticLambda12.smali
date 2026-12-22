.class public final synthetic Lapp/flux/phone/Live$$ExternalSyntheticLambda12;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Consumer;


# instance fields
.field public final synthetic f$0:Lapp/flux/phone/Live;

.field public final synthetic f$1:Landroid/telecom/Call;

.field public final synthetic f$2:Landroid/widget/TextView;


# direct methods
.method public synthetic constructor <init>(Lapp/flux/phone/Live;Landroid/telecom/Call;Landroid/widget/TextView;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lapp/flux/phone/Live$$ExternalSyntheticLambda12;->f$0:Lapp/flux/phone/Live;

    iput-object p2, p0, Lapp/flux/phone/Live$$ExternalSyntheticLambda12;->f$1:Landroid/telecom/Call;

    iput-object p3, p0, Lapp/flux/phone/Live$$ExternalSyntheticLambda12;->f$2:Landroid/widget/TextView;

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .locals 3

    .line 0
    iget-object v0, p0, Lapp/flux/phone/Live$$ExternalSyntheticLambda12;->f$0:Lapp/flux/phone/Live;

    iget-object v1, p0, Lapp/flux/phone/Live$$ExternalSyntheticLambda12;->f$1:Landroid/telecom/Call;

    iget-object v2, p0, Lapp/flux/phone/Live$$ExternalSyntheticLambda12;->f$2:Landroid/widget/TextView;

    check-cast p1, Ljava/lang/String;

    invoke-virtual {v0, v1, v2, p1}, Lapp/flux/phone/Live;->lambda$25$app-flux-phone-Live(Landroid/telecom/Call;Landroid/widget/TextView;Ljava/lang/String;)V

    return-void
.end method
