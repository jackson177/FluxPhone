.class public final synthetic Lapp/flux/phone/Main$$ExternalSyntheticLambda150;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lapp/flux/phone/Main;

.field public final synthetic f$1:Ljava/lang/String;

.field public final synthetic f$2:I

.field public final synthetic f$3:Lapp/flux/phone/Main$P;


# direct methods
.method public synthetic constructor <init>(Lapp/flux/phone/Main;Ljava/lang/String;ILapp/flux/phone/Main$P;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lapp/flux/phone/Main$$ExternalSyntheticLambda150;->f$0:Lapp/flux/phone/Main;

    iput-object p2, p0, Lapp/flux/phone/Main$$ExternalSyntheticLambda150;->f$1:Ljava/lang/String;

    iput p3, p0, Lapp/flux/phone/Main$$ExternalSyntheticLambda150;->f$2:I

    iput-object p4, p0, Lapp/flux/phone/Main$$ExternalSyntheticLambda150;->f$3:Lapp/flux/phone/Main$P;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 4

    .line 0
    iget-object v0, p0, Lapp/flux/phone/Main$$ExternalSyntheticLambda150;->f$0:Lapp/flux/phone/Main;

    iget-object v1, p0, Lapp/flux/phone/Main$$ExternalSyntheticLambda150;->f$1:Ljava/lang/String;

    iget v2, p0, Lapp/flux/phone/Main$$ExternalSyntheticLambda150;->f$2:I

    iget-object v3, p0, Lapp/flux/phone/Main$$ExternalSyntheticLambda150;->f$3:Lapp/flux/phone/Main$P;

    invoke-virtual {v0, v1, v2, v3}, Lapp/flux/phone/Main;->lambda$223$app-flux-phone-Main(Ljava/lang/String;ILapp/flux/phone/Main$P;)V

    return-void
.end method
