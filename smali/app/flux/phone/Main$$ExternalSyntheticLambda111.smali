.class public final synthetic Lapp/flux/phone/Main$$ExternalSyntheticLambda111;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lapp/flux/phone/Main;

.field public final synthetic f$1:I

.field public final synthetic f$2:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Lapp/flux/phone/Main;ILjava/lang/String;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lapp/flux/phone/Main$$ExternalSyntheticLambda111;->f$0:Lapp/flux/phone/Main;

    iput p2, p0, Lapp/flux/phone/Main$$ExternalSyntheticLambda111;->f$1:I

    iput-object p3, p0, Lapp/flux/phone/Main$$ExternalSyntheticLambda111;->f$2:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 3

    .line 0
    iget-object v0, p0, Lapp/flux/phone/Main$$ExternalSyntheticLambda111;->f$0:Lapp/flux/phone/Main;

    iget v1, p0, Lapp/flux/phone/Main$$ExternalSyntheticLambda111;->f$1:I

    iget-object v2, p0, Lapp/flux/phone/Main$$ExternalSyntheticLambda111;->f$2:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lapp/flux/phone/Main;->lambda$180$app-flux-phone-Main(ILjava/lang/String;)V

    return-void
.end method
