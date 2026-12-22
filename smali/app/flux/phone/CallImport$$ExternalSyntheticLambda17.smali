.class public final synthetic Lapp/flux/phone/CallImport$$ExternalSyntheticLambda17;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lapp/flux/phone/CallImport;

.field public final synthetic f$1:Lapp/flux/phone/Main$Sheet;


# direct methods
.method public synthetic constructor <init>(Lapp/flux/phone/CallImport;Lapp/flux/phone/Main$Sheet;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lapp/flux/phone/CallImport$$ExternalSyntheticLambda17;->f$0:Lapp/flux/phone/CallImport;

    iput-object p2, p0, Lapp/flux/phone/CallImport$$ExternalSyntheticLambda17;->f$1:Lapp/flux/phone/Main$Sheet;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 2

    .line 0
    iget-object v0, p0, Lapp/flux/phone/CallImport$$ExternalSyntheticLambda17;->f$0:Lapp/flux/phone/CallImport;

    iget-object v1, p0, Lapp/flux/phone/CallImport$$ExternalSyntheticLambda17;->f$1:Lapp/flux/phone/Main$Sheet;

    invoke-virtual {v0, v1}, Lapp/flux/phone/CallImport;->lambda$17$app-flux-phone-CallImport(Lapp/flux/phone/Main$Sheet;)V

    return-void
.end method
