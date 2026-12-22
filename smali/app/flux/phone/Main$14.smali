.class Lapp/flux/phone/Main$14;
.super Landroid/hardware/biometrics/BiometricPrompt$AuthenticationCallback;
.source "Main.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lapp/flux/phone/Main;->authenticate(Ljava/lang/Runnable;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lapp/flux/phone/Main;

.field private final synthetic val$next:Ljava/lang/Runnable;


# direct methods
.method constructor <init>(Lapp/flux/phone/Main;Ljava/lang/Runnable;)V
    .locals 0

    .line 5220
    iput-object p1, p0, Lapp/flux/phone/Main$14;->this$0:Lapp/flux/phone/Main;

    iput-object p2, p0, Lapp/flux/phone/Main$14;->val$next:Ljava/lang/Runnable;

    invoke-direct {p0}, Landroid/hardware/biometrics/BiometricPrompt$AuthenticationCallback;-><init>()V

    return-void
.end method


# virtual methods
.method public onAuthenticationError(ILjava/lang/CharSequence;)V
    .locals 0

    .line 5222
    iget-object p1, p0, Lapp/flux/phone/Main$14;->this$0:Lapp/flux/phone/Main;

    const/4 p2, 0x0

    iput-boolean p2, p1, Lapp/flux/phone/Main;->checking:Z

    .line 5223
    return-void
.end method

.method public onAuthenticationSucceeded(Landroid/hardware/biometrics/BiometricPrompt$AuthenticationResult;)V
    .locals 1

    .line 5227
    iget-object p1, p0, Lapp/flux/phone/Main$14;->this$0:Lapp/flux/phone/Main;

    const/4 v0, 0x0

    iput-boolean v0, p1, Lapp/flux/phone/Main;->checking:Z

    .line 5228
    iget-object p1, p0, Lapp/flux/phone/Main$14;->this$0:Lapp/flux/phone/Main;

    invoke-virtual {p1}, Lapp/flux/phone/Main;->isDestroyed()Z

    move-result p1

    if-nez p1, :cond_0

    iget-object p1, p0, Lapp/flux/phone/Main$14;->this$0:Lapp/flux/phone/Main;

    invoke-virtual {p1}, Lapp/flux/phone/Main;->isFinishing()Z

    move-result p1

    if-nez p1, :cond_0

    .line 5229
    iget-object p1, p0, Lapp/flux/phone/Main$14;->this$0:Lapp/flux/phone/Main;

    const/4 v0, 0x1

    iput-boolean v0, p1, Lapp/flux/phone/Main;->unlocked:Z

    .line 5230
    iget-object p1, p0, Lapp/flux/phone/Main$14;->val$next:Ljava/lang/Runnable;

    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    .line 5232
    :cond_0
    return-void
.end method
