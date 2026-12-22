.class Lapp/flux/phone/Main$1;
.super Ljava/lang/Object;
.source "Main.java"

# interfaces
.implements Landroid/text/TextWatcher;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lapp/flux/phone/Main;->profile()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lapp/flux/phone/Main;


# direct methods
.method constructor <init>(Lapp/flux/phone/Main;)V
    .locals 0

    .line 175
    iput-object p1, p0, Lapp/flux/phone/Main$1;->this$0:Lapp/flux/phone/Main;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public afterTextChanged(Landroid/text/Editable;)V
    .locals 4

    .line 181
    iget-object v0, p0, Lapp/flux/phone/Main$1;->this$0:Lapp/flux/phone/Main;

    iget-object v0, v0, Lapp/flux/phone/Main;->draftFace:Landroid/graphics/Bitmap;

    if-nez v0, :cond_0

    iget-object v0, p0, Lapp/flux/phone/Main$1;->this$0:Lapp/flux/phone/Main;

    iget-object v1, p0, Lapp/flux/phone/Main$1;->this$0:Lapp/flux/phone/Main;

    iget-object v1, v1, Lapp/flux/phone/Main;->preview:Landroid/widget/FrameLayout;

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 v2, 0x0

    const/16 v3, 0x54

    invoke-virtual {v0, v1, v3, p1, v2}, Lapp/flux/phone/Main;->paintMe(Landroid/widget/FrameLayout;ILjava/lang/String;Landroid/graphics/Bitmap;)V

    .line 182
    :cond_0
    return-void
.end method

.method public beforeTextChanged(Ljava/lang/CharSequence;III)V
    .locals 0

    .line 176
    return-void
.end method

.method public onTextChanged(Ljava/lang/CharSequence;III)V
    .locals 0

    .line 178
    return-void
.end method
