.class public final synthetic Lapp/flux/phone/Main$$ExternalSyntheticLambda186;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lapp/flux/phone/Main;

.field public final synthetic f$1:I


# direct methods
.method public synthetic constructor <init>(Lapp/flux/phone/Main;I)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lapp/flux/phone/Main$$ExternalSyntheticLambda186;->f$0:Lapp/flux/phone/Main;

    iput p2, p0, Lapp/flux/phone/Main$$ExternalSyntheticLambda186;->f$1:I

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 2

    .line 0
    iget-object v0, p0, Lapp/flux/phone/Main$$ExternalSyntheticLambda186;->f$0:Lapp/flux/phone/Main;

    iget v1, p0, Lapp/flux/phone/Main$$ExternalSyntheticLambda186;->f$1:I

    invoke-virtual {v0, v1}, Lapp/flux/phone/Main;->lambda$186$app-flux-phone-Main(I)V

    return-void
.end method
