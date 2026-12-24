.class Lapp/flux/phone/Line$1;
.super Landroid/telecom/Call$Callback;
.source "Line.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lapp/flux/phone/Line;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lapp/flux/phone/Line;


# direct methods
.method constructor <init>(Lapp/flux/phone/Line;)V
    .locals 0

    .line 204
    iput-object p1, p0, Lapp/flux/phone/Line$1;->this$0:Lapp/flux/phone/Line;

    invoke-direct {p0}, Landroid/telecom/Call$Callback;-><init>()V

    return-void
.end method


# virtual methods
.method public onChildrenChanged(Landroid/telecom/Call;Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/telecom/Call;",
            "Ljava/util/List<",
            "Landroid/telecom/Call;",
            ">;)V"
        }
    .end annotation

    .line 218
    iget-object p1, p0, Lapp/flux/phone/Line$1;->this$0:Lapp/flux/phone/Line;

    const/4 p2, 0x0

    invoke-virtual {p1, p2}, Lapp/flux/phone/Line;->update(Z)V

    .line 219
    return-void
.end method

.method public onConferenceableCallsChanged(Landroid/telecom/Call;Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/telecom/Call;",
            "Ljava/util/List<",
            "Landroid/telecom/Call;",
            ">;)V"
        }
    .end annotation

    .line 222
    iget-object p1, p0, Lapp/flux/phone/Line$1;->this$0:Lapp/flux/phone/Line;

    const/4 p2, 0x0

    invoke-virtual {p1, p2}, Lapp/flux/phone/Line;->update(Z)V

    .line 223
    return-void
.end method

.method public onDetailsChanged(Landroid/telecom/Call;Landroid/telecom/Call$Details;)V
    .locals 0

    .line 210
    iget-object p1, p0, Lapp/flux/phone/Line$1;->this$0:Lapp/flux/phone/Line;

    const/4 p2, 0x0

    invoke-virtual {p1, p2}, Lapp/flux/phone/Line;->update(Z)V

    .line 211
    return-void
.end method

.method public onParentChanged(Landroid/telecom/Call;Landroid/telecom/Call;)V
    .locals 0

    .line 214
    iget-object p1, p0, Lapp/flux/phone/Line$1;->this$0:Lapp/flux/phone/Line;

    const/4 p2, 0x0

    invoke-virtual {p1, p2}, Lapp/flux/phone/Line;->update(Z)V

    .line 215
    return-void
.end method

.method public onStateChanged(Landroid/telecom/Call;I)V
    .locals 2

    const/4 v0, 0x4

    if-ne p2, v0, :cond_not_active

    iget-object v0, p0, Lapp/flux/phone/Line$1;->this$0:Lapp/flux/phone/Line;

    invoke-static {v0, p1}, Lapp/flux/phone/CallFocus;->holdIfCellular(Landroid/content/Context;Landroid/telecom/Call;)V

    :cond_not_active
    .line 206
    iget-object p1, p0, Lapp/flux/phone/Line$1;->this$0:Lapp/flux/phone/Line;

    const/4 p2, 0x0

    invoke-virtual {p1, p2}, Lapp/flux/phone/Line;->update(Z)V

    .line 207
    return-void
.end method
