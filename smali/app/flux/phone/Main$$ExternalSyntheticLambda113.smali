.class public final synthetic Lapp/flux/phone/Main$$ExternalSyntheticLambda113;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/content/DialogInterface$OnDismissListener;


# instance fields
.field public final synthetic f$0:Lapp/flux/phone/Main;

.field public final synthetic f$1:Lapp/flux/phone/Main$PadWindow;


# direct methods
.method public synthetic constructor <init>(Lapp/flux/phone/Main;Lapp/flux/phone/Main$PadWindow;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lapp/flux/phone/Main$$ExternalSyntheticLambda113;->f$0:Lapp/flux/phone/Main;

    iput-object p2, p0, Lapp/flux/phone/Main$$ExternalSyntheticLambda113;->f$1:Lapp/flux/phone/Main$PadWindow;

    return-void
.end method


# virtual methods
.method public final onDismiss(Landroid/content/DialogInterface;)V
    .locals 2

    .line 0
    iget-object v0, p0, Lapp/flux/phone/Main$$ExternalSyntheticLambda113;->f$0:Lapp/flux/phone/Main;

    iget-object v1, p0, Lapp/flux/phone/Main$$ExternalSyntheticLambda113;->f$1:Lapp/flux/phone/Main$PadWindow;

    invoke-virtual {v0, v1, p1}, Lapp/flux/phone/Main;->lambda$144$app-flux-phone-Main(Lapp/flux/phone/Main$PadWindow;Landroid/content/DialogInterface;)V

    return-void
.end method
