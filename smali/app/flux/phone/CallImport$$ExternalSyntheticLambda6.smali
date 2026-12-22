.class public final synthetic Lapp/flux/phone/CallImport$$ExternalSyntheticLambda6;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lapp/flux/phone/CallImport;

.field public final synthetic f$1:Ljava/lang/String;

.field public final synthetic f$2:Ljava/util/List;


# direct methods
.method public synthetic constructor <init>(Lapp/flux/phone/CallImport;Ljava/lang/String;Ljava/util/List;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lapp/flux/phone/CallImport$$ExternalSyntheticLambda6;->f$0:Lapp/flux/phone/CallImport;

    iput-object p2, p0, Lapp/flux/phone/CallImport$$ExternalSyntheticLambda6;->f$1:Ljava/lang/String;

    iput-object p3, p0, Lapp/flux/phone/CallImport$$ExternalSyntheticLambda6;->f$2:Ljava/util/List;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 3

    .line 0
    iget-object v0, p0, Lapp/flux/phone/CallImport$$ExternalSyntheticLambda6;->f$0:Lapp/flux/phone/CallImport;

    iget-object v1, p0, Lapp/flux/phone/CallImport$$ExternalSyntheticLambda6;->f$1:Ljava/lang/String;

    iget-object v2, p0, Lapp/flux/phone/CallImport$$ExternalSyntheticLambda6;->f$2:Ljava/util/List;

    invoke-virtual {v0, v1, v2}, Lapp/flux/phone/CallImport;->lambda$19$app-flux-phone-CallImport(Ljava/lang/String;Ljava/util/List;)V

    return-void
.end method
