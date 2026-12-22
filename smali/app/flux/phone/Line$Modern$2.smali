.class Lapp/flux/phone/Line$Modern$2;
.super Ljava/lang/Object;
.source "Line.java"

# interfaces
.implements Landroid/os/OutcomeReceiver;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lapp/flux/phone/Line$Modern;->request(Lapp/flux/phone/Line;II)Z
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


# instance fields
.field private final synthetic val$call:Landroid/telecom/Call;

.field private final synthetic val$line:Lapp/flux/phone/Line;

.field private final synthetic val$target:I

.field private final synthetic val$token:I


# direct methods
.method constructor <init>(Lapp/flux/phone/Line;ILandroid/telecom/Call;I)V
    .locals 0

    .line 150
    iput-object p1, p0, Lapp/flux/phone/Line$Modern$2;->val$line:Lapp/flux/phone/Line;

    iput p2, p0, Lapp/flux/phone/Line$Modern$2;->val$token:I

    iput-object p3, p0, Lapp/flux/phone/Line$Modern$2;->val$call:Landroid/telecom/Call;

    iput p4, p0, Lapp/flux/phone/Line$Modern$2;->val$target:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onError(Landroid/telecom/CallEndpointException;)V
    .locals 1

    .line 154
    sget-object p1, Lapp/flux/phone/Line;->service:Lapp/flux/phone/Line;

    iget-object v0, p0, Lapp/flux/phone/Line$Modern$2;->val$line:Lapp/flux/phone/Line;

    if-ne p1, v0, :cond_0

    iget p1, p0, Lapp/flux/phone/Line$Modern$2;->val$token:I

    iget-object v0, p0, Lapp/flux/phone/Line$Modern$2;->val$line:Lapp/flux/phone/Line;

    iget v0, v0, Lapp/flux/phone/Line;->generation:I

    if-ne p1, v0, :cond_0

    invoke-static {}, Lapp/flux/phone/Line;->main()Landroid/telecom/Call;

    move-result-object p1

    iget-object v0, p0, Lapp/flux/phone/Line$Modern$2;->val$call:Landroid/telecom/Call;

    if-ne p1, v0, :cond_0

    iget-object p1, p0, Lapp/flux/phone/Line$Modern$2;->val$call:Landroid/telecom/Call;

    if-eqz p1, :cond_0

    .line 155
    iget-object p1, p0, Lapp/flux/phone/Line$Modern$2;->val$line:Lapp/flux/phone/Line;

    iget v0, p0, Lapp/flux/phone/Line$Modern$2;->val$target:I

    invoke-virtual {p1, v0}, Lapp/flux/phone/Line;->legacy(I)V

    .line 156
    :cond_0
    return-void
.end method

.method public bridge synthetic onError(Ljava/lang/Throwable;)V
    .locals 0

    .line 1
    check-cast p1, Landroid/telecom/CallEndpointException;

    invoke-virtual {p0, p1}, Lapp/flux/phone/Line$Modern$2;->onError(Landroid/telecom/CallEndpointException;)V

    return-void
.end method

.method public bridge synthetic onResult(Ljava/lang/Object;)V
    .locals 0

    .line 1
    check-cast p1, Ljava/lang/Void;

    invoke-virtual {p0, p1}, Lapp/flux/phone/Line$Modern$2;->onResult(Ljava/lang/Void;)V

    return-void
.end method

.method public onResult(Ljava/lang/Void;)V
    .locals 0

    .line 151
    return-void
.end method
