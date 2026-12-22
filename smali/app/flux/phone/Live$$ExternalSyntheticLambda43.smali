.class public final synthetic Lapp/flux/phone/Live$$ExternalSyntheticLambda43;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/content/DialogInterface$OnDismissListener;


# instance fields
.field public final synthetic f$0:Lapp/flux/phone/Live;

.field public final synthetic f$1:Lapp/flux/phone/Base$CardDialog;


# direct methods
.method public synthetic constructor <init>(Lapp/flux/phone/Live;Lapp/flux/phone/Base$CardDialog;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lapp/flux/phone/Live$$ExternalSyntheticLambda43;->f$0:Lapp/flux/phone/Live;

    iput-object p2, p0, Lapp/flux/phone/Live$$ExternalSyntheticLambda43;->f$1:Lapp/flux/phone/Base$CardDialog;

    return-void
.end method


# virtual methods
.method public final onDismiss(Landroid/content/DialogInterface;)V
    .locals 2

    .line 0
    iget-object v0, p0, Lapp/flux/phone/Live$$ExternalSyntheticLambda43;->f$0:Lapp/flux/phone/Live;

    iget-object v1, p0, Lapp/flux/phone/Live$$ExternalSyntheticLambda43;->f$1:Lapp/flux/phone/Base$CardDialog;

    invoke-virtual {v0, v1, p1}, Lapp/flux/phone/Live;->lambda$40$app-flux-phone-Live(Lapp/flux/phone/Base$CardDialog;Landroid/content/DialogInterface;)V

    return-void
.end method
