.class public final synthetic Lapp/flux/phone/Base$$ExternalSyntheticLambda15;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnLongClickListener;


# instance fields
.field public final synthetic f$0:Lapp/flux/phone/Base;

.field public final synthetic f$1:C


# direct methods
.method public synthetic constructor <init>(Lapp/flux/phone/Base;C)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lapp/flux/phone/Base$$ExternalSyntheticLambda15;->f$0:Lapp/flux/phone/Base;

    iput-char p2, p0, Lapp/flux/phone/Base$$ExternalSyntheticLambda15;->f$1:C

    return-void
.end method


# virtual methods
.method public final onLongClick(Landroid/view/View;)Z
    .locals 2

    .line 0
    iget-object v0, p0, Lapp/flux/phone/Base$$ExternalSyntheticLambda15;->f$0:Lapp/flux/phone/Base;

    iget-char v1, p0, Lapp/flux/phone/Base$$ExternalSyntheticLambda15;->f$1:C

    invoke-virtual {v0, v1, p1}, Lapp/flux/phone/Base;->lambda$11$app-flux-phone-Base(CLandroid/view/View;)Z

    move-result p1

    return p1
.end method
