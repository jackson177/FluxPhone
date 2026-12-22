.class public final synthetic Lapp/flux/phone/Main$$ExternalSyntheticLambda20;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# instance fields
.field public final synthetic f$0:Lapp/flux/phone/Main;

.field public final synthetic f$1:Ljava/lang/String;

.field public final synthetic f$2:Landroid/widget/TextView;

.field public final synthetic f$3:[Ljava/lang/String;

.field public final synthetic f$4:Lapp/flux/phone/Main$Sheet;


# direct methods
.method public synthetic constructor <init>(Lapp/flux/phone/Main;Ljava/lang/String;Landroid/widget/TextView;[Ljava/lang/String;Lapp/flux/phone/Main$Sheet;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lapp/flux/phone/Main$$ExternalSyntheticLambda20;->f$0:Lapp/flux/phone/Main;

    iput-object p2, p0, Lapp/flux/phone/Main$$ExternalSyntheticLambda20;->f$1:Ljava/lang/String;

    iput-object p3, p0, Lapp/flux/phone/Main$$ExternalSyntheticLambda20;->f$2:Landroid/widget/TextView;

    iput-object p4, p0, Lapp/flux/phone/Main$$ExternalSyntheticLambda20;->f$3:[Ljava/lang/String;

    iput-object p5, p0, Lapp/flux/phone/Main$$ExternalSyntheticLambda20;->f$4:Lapp/flux/phone/Main$Sheet;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/content/DialogInterface;I)V
    .locals 7

    .line 0
    iget-object v0, p0, Lapp/flux/phone/Main$$ExternalSyntheticLambda20;->f$0:Lapp/flux/phone/Main;

    iget-object v1, p0, Lapp/flux/phone/Main$$ExternalSyntheticLambda20;->f$1:Ljava/lang/String;

    iget-object v2, p0, Lapp/flux/phone/Main$$ExternalSyntheticLambda20;->f$2:Landroid/widget/TextView;

    iget-object v3, p0, Lapp/flux/phone/Main$$ExternalSyntheticLambda20;->f$3:[Ljava/lang/String;

    iget-object v4, p0, Lapp/flux/phone/Main$$ExternalSyntheticLambda20;->f$4:Lapp/flux/phone/Main$Sheet;

    move-object v5, p1

    move v6, p2

    invoke-virtual/range {v0 .. v6}, Lapp/flux/phone/Main;->lambda$196$app-flux-phone-Main(Ljava/lang/String;Landroid/widget/TextView;[Ljava/lang/String;Lapp/flux/phone/Main$Sheet;Landroid/content/DialogInterface;I)V

    return-void
.end method
