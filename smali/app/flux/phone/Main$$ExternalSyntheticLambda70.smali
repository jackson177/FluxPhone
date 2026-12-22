.class public final synthetic Lapp/flux/phone/Main$$ExternalSyntheticLambda70;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lapp/flux/phone/Main;

.field public final synthetic f$1:Landroid/net/Uri;

.field public final synthetic f$2:Lapp/flux/phone/Main$Sheet;


# direct methods
.method public synthetic constructor <init>(Lapp/flux/phone/Main;Landroid/net/Uri;Lapp/flux/phone/Main$Sheet;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lapp/flux/phone/Main$$ExternalSyntheticLambda70;->f$0:Lapp/flux/phone/Main;

    iput-object p2, p0, Lapp/flux/phone/Main$$ExternalSyntheticLambda70;->f$1:Landroid/net/Uri;

    iput-object p3, p0, Lapp/flux/phone/Main$$ExternalSyntheticLambda70;->f$2:Lapp/flux/phone/Main$Sheet;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 3

    .line 0
    iget-object v0, p0, Lapp/flux/phone/Main$$ExternalSyntheticLambda70;->f$0:Lapp/flux/phone/Main;

    iget-object v1, p0, Lapp/flux/phone/Main$$ExternalSyntheticLambda70;->f$1:Landroid/net/Uri;

    iget-object v2, p0, Lapp/flux/phone/Main$$ExternalSyntheticLambda70;->f$2:Lapp/flux/phone/Main$Sheet;

    invoke-virtual {v0, v1, v2}, Lapp/flux/phone/Main;->lambda$9$app-flux-phone-Main(Landroid/net/Uri;Lapp/flux/phone/Main$Sheet;)V

    return-void
.end method
