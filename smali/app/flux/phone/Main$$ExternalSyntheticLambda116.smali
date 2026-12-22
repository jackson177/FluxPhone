.class public final synthetic Lapp/flux/phone/Main$$ExternalSyntheticLambda116;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnLongClickListener;


# instance fields
.field public final synthetic f$0:Lapp/flux/phone/Main;

.field public final synthetic f$1:Landroid/widget/TextView;

.field public final synthetic f$2:Landroid/widget/EditText;


# direct methods
.method public synthetic constructor <init>(Lapp/flux/phone/Main;Landroid/widget/TextView;Landroid/widget/EditText;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lapp/flux/phone/Main$$ExternalSyntheticLambda116;->f$0:Lapp/flux/phone/Main;

    iput-object p2, p0, Lapp/flux/phone/Main$$ExternalSyntheticLambda116;->f$1:Landroid/widget/TextView;

    iput-object p3, p0, Lapp/flux/phone/Main$$ExternalSyntheticLambda116;->f$2:Landroid/widget/EditText;

    return-void
.end method


# virtual methods
.method public final onLongClick(Landroid/view/View;)Z
    .locals 3

    .line 0
    iget-object v0, p0, Lapp/flux/phone/Main$$ExternalSyntheticLambda116;->f$0:Lapp/flux/phone/Main;

    iget-object v1, p0, Lapp/flux/phone/Main$$ExternalSyntheticLambda116;->f$1:Landroid/widget/TextView;

    iget-object v2, p0, Lapp/flux/phone/Main$$ExternalSyntheticLambda116;->f$2:Landroid/widget/EditText;

    invoke-virtual {v0, v1, v2, p1}, Lapp/flux/phone/Main;->lambda$147$app-flux-phone-Main(Landroid/widget/TextView;Landroid/widget/EditText;Landroid/view/View;)Z

    move-result p1

    return p1
.end method
