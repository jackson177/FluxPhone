.class Lapp/flux/phone/Main$6;
.super Ljava/lang/Object;
.source "Main.java"

# interfaces
.implements Landroid/text/TextWatcher;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lapp/flux/phone/Main;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lapp/flux/phone/Main;

.field private final synthetic val$voice:Landroid/widget/TextView;


# direct methods
.method constructor <init>(Lapp/flux/phone/Main;Landroid/widget/TextView;)V
    .locals 0

    .line 641
    iput-object p1, p0, Lapp/flux/phone/Main$6;->this$0:Lapp/flux/phone/Main;

    iput-object p2, p0, Lapp/flux/phone/Main$6;->val$voice:Landroid/widget/TextView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public afterTextChanged(Landroid/text/Editable;)V
    .locals 4

    invoke-interface {p1}, Landroid/text/Editable;->length()I

    move-result p1

    iget-object v0, p0, Lapp/flux/phone/Main$6;->val$voice:Landroid/widget/TextView;

    if-nez p1, :cond_clear

    const-string v1, "\ue029"

    const-string v2, "Voice search"

    goto :goto_icon

    :cond_clear
    const-string v1, "\ue5cd"

    const-string v2, "Clear"

    :goto_icon
    invoke-virtual {v0}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v3

    invoke-static {v3, v1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_skip_icon

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setContentDescription(Ljava/lang/CharSequence;)V

    :cond_skip_icon
    new-instance v0, Lapp/flux/phone/SearchRefreshRun;

    iget-object v1, p0, Lapp/flux/phone/Main$6;->this$0:Lapp/flux/phone/Main;

    invoke-direct {v0, v1}, Lapp/flux/phone/SearchRefreshRun;-><init>(Lapp/flux/phone/Main;)V

    if-nez p1, :cond_debounce

    const/4 v1, 0x1

    goto :goto_sched

    :cond_debounce
    const/4 v1, 0x0

    :goto_sched
    invoke-static {v0, v1}, Lapp/flux/phone/FluxCards;->scheduleSearch(Ljava/lang/Runnable;Z)V

    return-void
.end method

.method public beforeTextChanged(Ljava/lang/CharSequence;III)V
    .locals 0

    .line 642
    return-void
.end method

.method public onTextChanged(Ljava/lang/CharSequence;III)V
    .locals 0

    .line 644
    return-void
.end method
