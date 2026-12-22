.class public final synthetic Lapp/flux/phone/Main$$ExternalSyntheticLambda106;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lapp/flux/phone/Main;

.field public final synthetic f$1:Landroid/view/View;

.field public final synthetic f$2:Landroid/widget/TextView;


# direct methods
.method public synthetic constructor <init>(Lapp/flux/phone/Main;Landroid/view/View;Landroid/widget/TextView;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lapp/flux/phone/Main$$ExternalSyntheticLambda106;->f$0:Lapp/flux/phone/Main;

    iput-object p2, p0, Lapp/flux/phone/Main$$ExternalSyntheticLambda106;->f$1:Landroid/view/View;

    iput-object p3, p0, Lapp/flux/phone/Main$$ExternalSyntheticLambda106;->f$2:Landroid/widget/TextView;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 3

    .line 0
    iget-object v0, p0, Lapp/flux/phone/Main$$ExternalSyntheticLambda106;->f$0:Lapp/flux/phone/Main;

    iget-object v1, p0, Lapp/flux/phone/Main$$ExternalSyntheticLambda106;->f$1:Landroid/view/View;

    iget-object v2, p0, Lapp/flux/phone/Main$$ExternalSyntheticLambda106;->f$2:Landroid/widget/TextView;

    invoke-virtual {v0, v1, v2}, Lapp/flux/phone/Main;->lambda$217$app-flux-phone-Main(Landroid/view/View;Landroid/widget/TextView;)V

    return-void
.end method
