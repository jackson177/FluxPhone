.class public final synthetic Lapp/flux/phone/Main$$ExternalSyntheticLambda135;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/content/DialogInterface$OnDismissListener;


# instance fields
.field public final synthetic f$0:Landroid/telephony/ims/ImsMmTelManager;

.field public final synthetic f$1:Landroid/telephony/ims/RegistrationManager$RegistrationCallback;


# direct methods
.method public synthetic constructor <init>(Landroid/telephony/ims/ImsMmTelManager;Landroid/telephony/ims/RegistrationManager$RegistrationCallback;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lapp/flux/phone/Main$$ExternalSyntheticLambda135;->f$0:Landroid/telephony/ims/ImsMmTelManager;

    iput-object p2, p0, Lapp/flux/phone/Main$$ExternalSyntheticLambda135;->f$1:Landroid/telephony/ims/RegistrationManager$RegistrationCallback;

    return-void
.end method


# virtual methods
.method public final onDismiss(Landroid/content/DialogInterface;)V
    .locals 2

    .line 0
    iget-object v0, p0, Lapp/flux/phone/Main$$ExternalSyntheticLambda135;->f$0:Landroid/telephony/ims/ImsMmTelManager;

    iget-object v1, p0, Lapp/flux/phone/Main$$ExternalSyntheticLambda135;->f$1:Landroid/telephony/ims/RegistrationManager$RegistrationCallback;

    invoke-static {v0, v1, p1}, Lapp/flux/phone/Main;->lambda$107(Landroid/telephony/ims/ImsMmTelManager;Landroid/telephony/ims/RegistrationManager$RegistrationCallback;Landroid/content/DialogInterface;)V

    return-void
.end method
