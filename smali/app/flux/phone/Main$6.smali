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
    .locals 2

    .line 647
    iget-object v0, p0, Lapp/flux/phone/Main$6;->val$voice:Landroid/widget/TextView;

    invoke-interface {p1}, Landroid/text/Editable;->length()I

    move-result v1

    if-nez v1, :cond_0

    const-string v1, "\ue029"

    goto :goto_0

    :cond_0
    const-string v1, "\ue5cd"

    :goto_0
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 648
    iget-object v0, p0, Lapp/flux/phone/Main$6;->val$voice:Landroid/widget/TextView;

    invoke-interface {p1}, Landroid/text/Editable;->length()I

    move-result p1

    if-nez p1, :cond_1

    const-string p1, "Voice search"

    goto :goto_1

    :cond_1
    const-string p1, "Clear"

    :goto_1
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 649
    iget-object p1, p0, Lapp/flux/phone/Main$6;->this$0:Lapp/flux/phone/Main;

    invoke-virtual {p1}, Lapp/flux/phone/Main;->refresh()V

    .line 650
    iget-object p1, p0, Lapp/flux/phone/Main$6;->this$0:Lapp/flux/phone/Main;

    iget-object p1, p1, Lapp/flux/phone/Main;->list:Landroid/widget/ListView;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/widget/ListView;->setSelection(I)V

    .line 651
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
