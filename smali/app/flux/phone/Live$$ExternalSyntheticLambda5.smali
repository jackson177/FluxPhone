.class public final synthetic Lapp/flux/phone/Live$$ExternalSyntheticLambda5;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lapp/flux/phone/Live;

.field public final synthetic f$1:Landroid/media/ToneGenerator;


# direct methods
.method public synthetic constructor <init>(Lapp/flux/phone/Live;Landroid/media/ToneGenerator;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lapp/flux/phone/Live$$ExternalSyntheticLambda5;->f$0:Lapp/flux/phone/Live;

    iput-object p2, p0, Lapp/flux/phone/Live$$ExternalSyntheticLambda5;->f$1:Landroid/media/ToneGenerator;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 2

    .line 0
    iget-object v0, p0, Lapp/flux/phone/Live$$ExternalSyntheticLambda5;->f$0:Lapp/flux/phone/Live;

    iget-object v1, p0, Lapp/flux/phone/Live$$ExternalSyntheticLambda5;->f$1:Landroid/media/ToneGenerator;

    invoke-virtual {v0, v1}, Lapp/flux/phone/Live;->lambda$9$app-flux-phone-Live(Landroid/media/ToneGenerator;)V

    return-void
.end method
