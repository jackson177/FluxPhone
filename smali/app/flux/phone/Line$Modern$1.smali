.class Lapp/flux/phone/Line$Modern$1;
.super Ljava/lang/Object;
.source "Line.java"

# interfaces
.implements Landroid/os/OutcomeReceiver;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lapp/flux/phone/Line$Modern;->options(Lapp/flux/phone/Line;Ljava/util/List;Ljava/util/List;Ljava/util/List;Ljava/util/List;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Landroid/os/OutcomeReceiver<",
        "Ljava/lang/Void;",
        "Landroid/telecom/CallEndpointException;",
        ">;"
    }
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .line 117
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onError(Landroid/telecom/CallEndpointException;)V
    .locals 1

    .line 121
    sget-object p1, Lapp/flux/phone/Line;->ui:Lapp/flux/phone/Live;

    if-eqz p1, :cond_0

    sget-object p1, Lapp/flux/phone/Line;->ui:Lapp/flux/phone/Live;

    const-string v0, "Couldn\u2019t connect audio device"

    invoke-virtual {p1, v0}, Lapp/flux/phone/Live;->toast(Ljava/lang/String;)V

    .line 122
    :cond_0
    return-void
.end method

.method public bridge synthetic onError(Ljava/lang/Throwable;)V
    .locals 0

    .line 1
    check-cast p1, Landroid/telecom/CallEndpointException;

    invoke-virtual {p0, p1}, Lapp/flux/phone/Line$Modern$1;->onError(Landroid/telecom/CallEndpointException;)V

    return-void
.end method

.method public bridge synthetic onResult(Ljava/lang/Object;)V
    .locals 0

    .line 1
    check-cast p1, Ljava/lang/Void;

    invoke-virtual {p0, p1}, Lapp/flux/phone/Line$Modern$1;->onResult(Ljava/lang/Void;)V

    return-void
.end method

.method public onResult(Ljava/lang/Void;)V
    .locals 0

    .line 118
    return-void
.end method
