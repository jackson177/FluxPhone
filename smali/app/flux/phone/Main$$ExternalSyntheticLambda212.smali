.class public final synthetic Lapp/flux/phone/Main$$ExternalSyntheticLambda212;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# instance fields
.field public final synthetic f$0:Lapp/flux/phone/Main;

.field public final synthetic f$1:Ljava/lang/String;

.field public final synthetic f$2:Z


# direct methods
.method public synthetic constructor <init>(Lapp/flux/phone/Main;Ljava/lang/String;Z)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lapp/flux/phone/Main$$ExternalSyntheticLambda212;->f$0:Lapp/flux/phone/Main;

    iput-object p2, p0, Lapp/flux/phone/Main$$ExternalSyntheticLambda212;->f$1:Ljava/lang/String;

    iput-boolean p3, p0, Lapp/flux/phone/Main$$ExternalSyntheticLambda212;->f$2:Z

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/content/DialogInterface;I)V
    .locals 3

    .line 0
    iget-object v0, p0, Lapp/flux/phone/Main$$ExternalSyntheticLambda212;->f$0:Lapp/flux/phone/Main;

    iget-object v1, p0, Lapp/flux/phone/Main$$ExternalSyntheticLambda212;->f$1:Ljava/lang/String;

    iget-boolean v2, p0, Lapp/flux/phone/Main$$ExternalSyntheticLambda212;->f$2:Z

    invoke-virtual {v0, v1, v2, p1, p2}, Lapp/flux/phone/Main;->lambda$248$app-flux-phone-Main(Ljava/lang/String;ZLandroid/content/DialogInterface;I)V

    return-void
.end method
