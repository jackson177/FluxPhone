.class public final synthetic Lapp/flux/phone/Main$$ExternalSyntheticLambda33;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lapp/flux/phone/Main;

.field public final synthetic f$1:Z


# direct methods
.method public synthetic constructor <init>(Lapp/flux/phone/Main;Z)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lapp/flux/phone/Main$$ExternalSyntheticLambda33;->f$0:Lapp/flux/phone/Main;

    iput-boolean p2, p0, Lapp/flux/phone/Main$$ExternalSyntheticLambda33;->f$1:Z

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 2

    .line 0
    iget-object v0, p0, Lapp/flux/phone/Main$$ExternalSyntheticLambda33;->f$0:Lapp/flux/phone/Main;

    iget-boolean v1, p0, Lapp/flux/phone/Main$$ExternalSyntheticLambda33;->f$1:Z

    invoke-virtual {v0, v1}, Lapp/flux/phone/Main;->lambda$239$app-flux-phone-Main(Z)V

    return-void
.end method
