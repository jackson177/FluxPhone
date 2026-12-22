.class public final synthetic Lapp/flux/phone/Main$Sheet$$ExternalSyntheticLambda4;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lapp/flux/phone/Main$Sheet;

.field public final synthetic f$1:Ljava/lang/Runnable;


# direct methods
.method public synthetic constructor <init>(Lapp/flux/phone/Main$Sheet;Ljava/lang/Runnable;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lapp/flux/phone/Main$Sheet$$ExternalSyntheticLambda4;->f$0:Lapp/flux/phone/Main$Sheet;

    iput-object p2, p0, Lapp/flux/phone/Main$Sheet$$ExternalSyntheticLambda4;->f$1:Ljava/lang/Runnable;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 2

    .line 0
    iget-object v0, p0, Lapp/flux/phone/Main$Sheet$$ExternalSyntheticLambda4;->f$0:Lapp/flux/phone/Main$Sheet;

    iget-object v1, p0, Lapp/flux/phone/Main$Sheet$$ExternalSyntheticLambda4;->f$1:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Lapp/flux/phone/Main$Sheet;->lambda$4$app-flux-phone-Main$Sheet(Ljava/lang/Runnable;)V

    return-void
.end method
