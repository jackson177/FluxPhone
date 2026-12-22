.class public final synthetic Lapp/flux/phone/CallImport$$ExternalSyntheticLambda13;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lapp/flux/phone/CallImport;

.field public final synthetic f$1:Landroid/app/AlertDialog;

.field public final synthetic f$2:Ljava/lang/String;

.field public final synthetic f$3:Ljava/util/List;

.field public final synthetic f$4:Lapp/flux/phone/OldCalls;


# direct methods
.method public synthetic constructor <init>(Lapp/flux/phone/CallImport;Landroid/app/AlertDialog;Ljava/lang/String;Ljava/util/List;Lapp/flux/phone/OldCalls;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lapp/flux/phone/CallImport$$ExternalSyntheticLambda13;->f$0:Lapp/flux/phone/CallImport;

    iput-object p2, p0, Lapp/flux/phone/CallImport$$ExternalSyntheticLambda13;->f$1:Landroid/app/AlertDialog;

    iput-object p3, p0, Lapp/flux/phone/CallImport$$ExternalSyntheticLambda13;->f$2:Ljava/lang/String;

    iput-object p4, p0, Lapp/flux/phone/CallImport$$ExternalSyntheticLambda13;->f$3:Ljava/util/List;

    iput-object p5, p0, Lapp/flux/phone/CallImport$$ExternalSyntheticLambda13;->f$4:Lapp/flux/phone/OldCalls;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 5

    .line 0
    iget-object v0, p0, Lapp/flux/phone/CallImport$$ExternalSyntheticLambda13;->f$0:Lapp/flux/phone/CallImport;

    iget-object v1, p0, Lapp/flux/phone/CallImport$$ExternalSyntheticLambda13;->f$1:Landroid/app/AlertDialog;

    iget-object v2, p0, Lapp/flux/phone/CallImport$$ExternalSyntheticLambda13;->f$2:Ljava/lang/String;

    iget-object v3, p0, Lapp/flux/phone/CallImport$$ExternalSyntheticLambda13;->f$3:Ljava/util/List;

    iget-object v4, p0, Lapp/flux/phone/CallImport$$ExternalSyntheticLambda13;->f$4:Lapp/flux/phone/OldCalls;

    invoke-virtual {v0, v1, v2, v3, v4}, Lapp/flux/phone/CallImport;->lambda$14$app-flux-phone-CallImport(Landroid/app/AlertDialog;Ljava/lang/String;Ljava/util/List;Lapp/flux/phone/OldCalls;)V

    return-void
.end method
