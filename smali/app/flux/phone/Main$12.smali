.class Lapp/flux/phone/Main$12;
.super Landroid/telephony/ims/RegistrationManager$RegistrationCallback;
.source "Main.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lapp/flux/phone/Main;->diagnostics()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lapp/flux/phone/Main;

.field private final synthetic val$ims:Landroid/widget/TextView;

.field private final synthetic val$m:Landroid/telephony/ims/ImsMmTelManager;


# direct methods
.method constructor <init>(Lapp/flux/phone/Main;Landroid/telephony/ims/ImsMmTelManager;Landroid/widget/TextView;)V
    .locals 0

    .line 3171
    iput-object p1, p0, Lapp/flux/phone/Main$12;->this$0:Lapp/flux/phone/Main;

    iput-object p2, p0, Lapp/flux/phone/Main$12;->val$m:Landroid/telephony/ims/ImsMmTelManager;

    iput-object p3, p0, Lapp/flux/phone/Main$12;->val$ims:Landroid/widget/TextView;

    invoke-direct {p0}, Landroid/telephony/ims/RegistrationManager$RegistrationCallback;-><init>()V

    return-void
.end method


# virtual methods
.method public onRegistered(I)V
    .locals 3

    .line 3173
    const/4 v0, 0x2

    if-ne p1, v0, :cond_0

    const-string p1, "Wi-Fi"

    goto :goto_0

    :cond_0
    const-string p1, "Cellular"

    .line 3175
    :goto_0
    :try_start_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 3176
    const-string v1, "\nVoLTE setting  \u00b7  "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 3177
    iget-object v1, p0, Lapp/flux/phone/Main$12;->val$m:Landroid/telephony/ims/ImsMmTelManager;

    invoke-virtual {v1}, Landroid/telephony/ims/ImsMmTelManager;->isAdvancedCallingSettingEnabled()Z

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 3178
    const-string v1, "\nWi-Fi calling setting  \u00b7  "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 3179
    iget-object v1, p0, Lapp/flux/phone/Main$12;->val$m:Landroid/telephony/ims/ImsMmTelManager;

    invoke-virtual {v1}, Landroid/telephony/ims/ImsMmTelManager;->isVoWiFiSettingEnabled()Z

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 3175
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    .line 3180
    :catch_0
    move-exception v0

    :goto_1
    nop

    .line 3182
    iget-object v0, p0, Lapp/flux/phone/Main$12;->val$ims:Landroid/widget/TextView;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "IMS registered  \u00b7  "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 3183
    return-void
.end method

.method public onUnregistered(Landroid/telephony/ims/ImsReasonInfo;)V
    .locals 1

    .line 3186
    iget-object p1, p0, Lapp/flux/phone/Main$12;->val$ims:Landroid/widget/TextView;

    const-string v0, "IMS not registered"

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 3187
    return-void
.end method
