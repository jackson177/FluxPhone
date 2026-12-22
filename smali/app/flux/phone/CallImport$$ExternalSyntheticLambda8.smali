.class public final synthetic Lapp/flux/phone/CallImport$$ExternalSyntheticLambda8;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lapp/flux/phone/CallImport;

.field public final synthetic f$1:Lapp/flux/phone/Main$Sheet;

.field public final synthetic f$2:I

.field public final synthetic f$3:Landroid/net/Uri;

.field public final synthetic f$4:Landroid/widget/EditText;


# direct methods
.method public synthetic constructor <init>(Lapp/flux/phone/CallImport;Lapp/flux/phone/Main$Sheet;ILandroid/net/Uri;Landroid/widget/EditText;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lapp/flux/phone/CallImport$$ExternalSyntheticLambda8;->f$0:Lapp/flux/phone/CallImport;

    iput-object p2, p0, Lapp/flux/phone/CallImport$$ExternalSyntheticLambda8;->f$1:Lapp/flux/phone/Main$Sheet;

    iput p3, p0, Lapp/flux/phone/CallImport$$ExternalSyntheticLambda8;->f$2:I

    iput-object p4, p0, Lapp/flux/phone/CallImport$$ExternalSyntheticLambda8;->f$3:Landroid/net/Uri;

    iput-object p5, p0, Lapp/flux/phone/CallImport$$ExternalSyntheticLambda8;->f$4:Landroid/widget/EditText;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 5

    .line 0
    iget-object v0, p0, Lapp/flux/phone/CallImport$$ExternalSyntheticLambda8;->f$0:Lapp/flux/phone/CallImport;

    iget-object v1, p0, Lapp/flux/phone/CallImport$$ExternalSyntheticLambda8;->f$1:Lapp/flux/phone/Main$Sheet;

    iget v2, p0, Lapp/flux/phone/CallImport$$ExternalSyntheticLambda8;->f$2:I

    iget-object v3, p0, Lapp/flux/phone/CallImport$$ExternalSyntheticLambda8;->f$3:Landroid/net/Uri;

    iget-object v4, p0, Lapp/flux/phone/CallImport$$ExternalSyntheticLambda8;->f$4:Landroid/widget/EditText;

    invoke-virtual {v0, v1, v2, v3, v4}, Lapp/flux/phone/CallImport;->lambda$10$app-flux-phone-CallImport(Lapp/flux/phone/Main$Sheet;ILandroid/net/Uri;Landroid/widget/EditText;)V

    return-void
.end method
