.class public final synthetic Lapp/flux/phone/FluxAI$$ExternalSyntheticLambda12;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lapp/flux/phone/FluxAI;

.field public final synthetic f$1:Lapp/flux/phone/Main;

.field public final synthetic f$2:Ljava/io/File;

.field public final synthetic f$3:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Lapp/flux/phone/FluxAI;Lapp/flux/phone/Main;Ljava/io/File;Ljava/lang/String;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lapp/flux/phone/FluxAI$$ExternalSyntheticLambda12;->f$0:Lapp/flux/phone/FluxAI;

    iput-object p2, p0, Lapp/flux/phone/FluxAI$$ExternalSyntheticLambda12;->f$1:Lapp/flux/phone/Main;

    iput-object p3, p0, Lapp/flux/phone/FluxAI$$ExternalSyntheticLambda12;->f$2:Ljava/io/File;

    iput-object p4, p0, Lapp/flux/phone/FluxAI$$ExternalSyntheticLambda12;->f$3:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 4

    .line 0
    iget-object v0, p0, Lapp/flux/phone/FluxAI$$ExternalSyntheticLambda12;->f$0:Lapp/flux/phone/FluxAI;

    iget-object v1, p0, Lapp/flux/phone/FluxAI$$ExternalSyntheticLambda12;->f$1:Lapp/flux/phone/Main;

    iget-object v2, p0, Lapp/flux/phone/FluxAI$$ExternalSyntheticLambda12;->f$2:Ljava/io/File;

    iget-object v3, p0, Lapp/flux/phone/FluxAI$$ExternalSyntheticLambda12;->f$3:Ljava/lang/String;

    invoke-virtual {v0, v1, v2, v3}, Lapp/flux/phone/FluxAI;->lambda$18$app-flux-phone-FluxAI(Lapp/flux/phone/Main;Ljava/io/File;Ljava/lang/String;)V

    return-void
.end method
