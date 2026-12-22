.class public final synthetic Lapp/flux/phone/FluxAI$$ExternalSyntheticLambda33;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Consumer;


# instance fields
.field public final synthetic f$0:Lapp/flux/phone/FluxAI;

.field public final synthetic f$1:Lapp/flux/phone/Base$CardDialog;

.field public final synthetic f$2:Landroid/widget/TextView;


# direct methods
.method public synthetic constructor <init>(Lapp/flux/phone/FluxAI;Lapp/flux/phone/Base$CardDialog;Landroid/widget/TextView;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lapp/flux/phone/FluxAI$$ExternalSyntheticLambda33;->f$0:Lapp/flux/phone/FluxAI;

    iput-object p2, p0, Lapp/flux/phone/FluxAI$$ExternalSyntheticLambda33;->f$1:Lapp/flux/phone/Base$CardDialog;

    iput-object p3, p0, Lapp/flux/phone/FluxAI$$ExternalSyntheticLambda33;->f$2:Landroid/widget/TextView;

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .locals 3

    .line 0
    iget-object v0, p0, Lapp/flux/phone/FluxAI$$ExternalSyntheticLambda33;->f$0:Lapp/flux/phone/FluxAI;

    iget-object v1, p0, Lapp/flux/phone/FluxAI$$ExternalSyntheticLambda33;->f$1:Lapp/flux/phone/Base$CardDialog;

    iget-object v2, p0, Lapp/flux/phone/FluxAI$$ExternalSyntheticLambda33;->f$2:Landroid/widget/TextView;

    check-cast p1, Ljava/lang/String;

    invoke-virtual {v0, v1, v2, p1}, Lapp/flux/phone/FluxAI;->lambda$45$app-flux-phone-FluxAI(Lapp/flux/phone/Base$CardDialog;Landroid/widget/TextView;Ljava/lang/String;)V

    return-void
.end method
