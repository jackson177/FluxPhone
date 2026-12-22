.class public final synthetic Lapp/flux/phone/FluxAI$$ExternalSyntheticLambda23;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lapp/flux/phone/FluxAI;

.field public final synthetic f$1:Ljava/lang/String;

.field public final synthetic f$2:Z


# direct methods
.method public synthetic constructor <init>(Lapp/flux/phone/FluxAI;Ljava/lang/String;Z)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lapp/flux/phone/FluxAI$$ExternalSyntheticLambda23;->f$0:Lapp/flux/phone/FluxAI;

    iput-object p2, p0, Lapp/flux/phone/FluxAI$$ExternalSyntheticLambda23;->f$1:Ljava/lang/String;

    iput-boolean p3, p0, Lapp/flux/phone/FluxAI$$ExternalSyntheticLambda23;->f$2:Z

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 3

    .line 0
    iget-object v0, p0, Lapp/flux/phone/FluxAI$$ExternalSyntheticLambda23;->f$0:Lapp/flux/phone/FluxAI;

    iget-object v1, p0, Lapp/flux/phone/FluxAI$$ExternalSyntheticLambda23;->f$1:Ljava/lang/String;

    iget-boolean v2, p0, Lapp/flux/phone/FluxAI$$ExternalSyntheticLambda23;->f$2:Z

    invoke-virtual {v0, v1, v2}, Lapp/flux/phone/FluxAI;->lambda$6$app-flux-phone-FluxAI(Ljava/lang/String;Z)V

    return-void
.end method
