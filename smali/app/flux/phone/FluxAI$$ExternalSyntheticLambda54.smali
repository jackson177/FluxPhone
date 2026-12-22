.class public final synthetic Lapp/flux/phone/FluxAI$$ExternalSyntheticLambda54;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lapp/flux/phone/FluxAI;

.field public final synthetic f$1:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Lapp/flux/phone/FluxAI;Ljava/lang/String;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lapp/flux/phone/FluxAI$$ExternalSyntheticLambda54;->f$0:Lapp/flux/phone/FluxAI;

    iput-object p2, p0, Lapp/flux/phone/FluxAI$$ExternalSyntheticLambda54;->f$1:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 2

    .line 0
    iget-object v0, p0, Lapp/flux/phone/FluxAI$$ExternalSyntheticLambda54;->f$0:Lapp/flux/phone/FluxAI;

    iget-object v1, p0, Lapp/flux/phone/FluxAI$$ExternalSyntheticLambda54;->f$1:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lapp/flux/phone/FluxAI;->lambda$39$app-flux-phone-FluxAI(Ljava/lang/String;)V

    return-void
.end method
