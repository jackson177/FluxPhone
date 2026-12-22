.class public final synthetic Lapp/flux/phone/FluxAI$$ExternalSyntheticLambda3;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lapp/flux/phone/FluxAI;

.field public final synthetic f$1:Ljava/io/File;

.field public final synthetic f$2:Ljava/lang/String;

.field public final synthetic f$3:Ljava/lang/String;

.field public final synthetic f$4:Lapp/flux/phone/Main;


# direct methods
.method public synthetic constructor <init>(Lapp/flux/phone/FluxAI;Ljava/io/File;Ljava/lang/String;Ljava/lang/String;Lapp/flux/phone/Main;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lapp/flux/phone/FluxAI$$ExternalSyntheticLambda3;->f$0:Lapp/flux/phone/FluxAI;

    iput-object p2, p0, Lapp/flux/phone/FluxAI$$ExternalSyntheticLambda3;->f$1:Ljava/io/File;

    iput-object p3, p0, Lapp/flux/phone/FluxAI$$ExternalSyntheticLambda3;->f$2:Ljava/lang/String;

    iput-object p4, p0, Lapp/flux/phone/FluxAI$$ExternalSyntheticLambda3;->f$3:Ljava/lang/String;

    iput-object p5, p0, Lapp/flux/phone/FluxAI$$ExternalSyntheticLambda3;->f$4:Lapp/flux/phone/Main;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 5

    .line 0
    iget-object v0, p0, Lapp/flux/phone/FluxAI$$ExternalSyntheticLambda3;->f$0:Lapp/flux/phone/FluxAI;

    iget-object v1, p0, Lapp/flux/phone/FluxAI$$ExternalSyntheticLambda3;->f$1:Ljava/io/File;

    iget-object v2, p0, Lapp/flux/phone/FluxAI$$ExternalSyntheticLambda3;->f$2:Ljava/lang/String;

    iget-object v3, p0, Lapp/flux/phone/FluxAI$$ExternalSyntheticLambda3;->f$3:Ljava/lang/String;

    iget-object v4, p0, Lapp/flux/phone/FluxAI$$ExternalSyntheticLambda3;->f$4:Lapp/flux/phone/Main;

    invoke-virtual {v0, v1, v2, v3, v4}, Lapp/flux/phone/FluxAI;->lambda$26$app-flux-phone-FluxAI(Ljava/io/File;Ljava/lang/String;Ljava/lang/String;Lapp/flux/phone/Main;)V

    return-void
.end method
