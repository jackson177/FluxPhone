.class public final synthetic Lapp/flux/phone/Main$$ExternalSyntheticLambda240;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lapp/flux/phone/Main;

.field public final synthetic f$1:Lapp/flux/phone/Main$Sheet;

.field public final synthetic f$2:Landroid/widget/TextView;

.field public final synthetic f$3:I


# direct methods
.method public synthetic constructor <init>(Lapp/flux/phone/Main;Lapp/flux/phone/Main$Sheet;Landroid/widget/TextView;I)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lapp/flux/phone/Main$$ExternalSyntheticLambda240;->f$0:Lapp/flux/phone/Main;

    iput-object p2, p0, Lapp/flux/phone/Main$$ExternalSyntheticLambda240;->f$1:Lapp/flux/phone/Main$Sheet;

    iput-object p3, p0, Lapp/flux/phone/Main$$ExternalSyntheticLambda240;->f$2:Landroid/widget/TextView;

    iput p4, p0, Lapp/flux/phone/Main$$ExternalSyntheticLambda240;->f$3:I

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 4

    .line 0
    iget-object v0, p0, Lapp/flux/phone/Main$$ExternalSyntheticLambda240;->f$0:Lapp/flux/phone/Main;

    iget-object v1, p0, Lapp/flux/phone/Main$$ExternalSyntheticLambda240;->f$1:Lapp/flux/phone/Main$Sheet;

    iget-object v2, p0, Lapp/flux/phone/Main$$ExternalSyntheticLambda240;->f$2:Landroid/widget/TextView;

    iget v3, p0, Lapp/flux/phone/Main$$ExternalSyntheticLambda240;->f$3:I

    invoke-virtual {v0, v1, v2, v3}, Lapp/flux/phone/Main;->lambda$96$app-flux-phone-Main(Lapp/flux/phone/Main$Sheet;Landroid/widget/TextView;I)V

    return-void
.end method
