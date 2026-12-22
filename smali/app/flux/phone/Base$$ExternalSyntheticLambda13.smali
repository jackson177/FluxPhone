.class public final synthetic Lapp/flux/phone/Base$$ExternalSyntheticLambda13;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lapp/flux/phone/Base;

.field public final synthetic f$1:Lapp/flux/phone/Base$CardDialog;

.field public final synthetic f$2:Landroid/widget/EditText;


# direct methods
.method public synthetic constructor <init>(Lapp/flux/phone/Base;Lapp/flux/phone/Base$CardDialog;Landroid/widget/EditText;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lapp/flux/phone/Base$$ExternalSyntheticLambda13;->f$0:Lapp/flux/phone/Base;

    iput-object p2, p0, Lapp/flux/phone/Base$$ExternalSyntheticLambda13;->f$1:Lapp/flux/phone/Base$CardDialog;

    iput-object p3, p0, Lapp/flux/phone/Base$$ExternalSyntheticLambda13;->f$2:Landroid/widget/EditText;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 3

    .line 0
    iget-object v0, p0, Lapp/flux/phone/Base$$ExternalSyntheticLambda13;->f$0:Lapp/flux/phone/Base;

    iget-object v1, p0, Lapp/flux/phone/Base$$ExternalSyntheticLambda13;->f$1:Lapp/flux/phone/Base$CardDialog;

    iget-object v2, p0, Lapp/flux/phone/Base$$ExternalSyntheticLambda13;->f$2:Landroid/widget/EditText;

    invoke-virtual {v0, v1, v2}, Lapp/flux/phone/Base;->lambda$16$app-flux-phone-Base(Lapp/flux/phone/Base$CardDialog;Landroid/widget/EditText;)V

    return-void
.end method
