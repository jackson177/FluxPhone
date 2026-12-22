.class public final synthetic Lapp/flux/phone/Main$$ExternalSyntheticLambda196;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lapp/flux/phone/Main;

.field public final synthetic f$1:Ljava/io/File;

.field public final synthetic f$2:Lapp/flux/phone/AudioTools$Wave;


# direct methods
.method public synthetic constructor <init>(Lapp/flux/phone/Main;Ljava/io/File;Lapp/flux/phone/AudioTools$Wave;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lapp/flux/phone/Main$$ExternalSyntheticLambda196;->f$0:Lapp/flux/phone/Main;

    iput-object p2, p0, Lapp/flux/phone/Main$$ExternalSyntheticLambda196;->f$1:Ljava/io/File;

    iput-object p3, p0, Lapp/flux/phone/Main$$ExternalSyntheticLambda196;->f$2:Lapp/flux/phone/AudioTools$Wave;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 3

    .line 0
    iget-object v0, p0, Lapp/flux/phone/Main$$ExternalSyntheticLambda196;->f$0:Lapp/flux/phone/Main;

    iget-object v1, p0, Lapp/flux/phone/Main$$ExternalSyntheticLambda196;->f$1:Ljava/io/File;

    iget-object v2, p0, Lapp/flux/phone/Main$$ExternalSyntheticLambda196;->f$2:Lapp/flux/phone/AudioTools$Wave;

    invoke-virtual {v0, v1, v2}, Lapp/flux/phone/Main;->lambda$266$app-flux-phone-Main(Ljava/io/File;Lapp/flux/phone/AudioTools$Wave;)V

    return-void
.end method
