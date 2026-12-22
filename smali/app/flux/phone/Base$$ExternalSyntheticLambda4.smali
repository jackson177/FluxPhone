.class public final synthetic Lapp/flux/phone/Base$$ExternalSyntheticLambda4;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/animation/ValueAnimator$AnimatorUpdateListener;


# instance fields
.field public final synthetic f$0:Lapp/flux/phone/Base;

.field public final synthetic f$1:Landroid/widget/TextView;


# direct methods
.method public synthetic constructor <init>(Lapp/flux/phone/Base;Landroid/widget/TextView;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lapp/flux/phone/Base$$ExternalSyntheticLambda4;->f$0:Lapp/flux/phone/Base;

    iput-object p2, p0, Lapp/flux/phone/Base$$ExternalSyntheticLambda4;->f$1:Landroid/widget/TextView;

    return-void
.end method


# virtual methods
.method public final onAnimationUpdate(Landroid/animation/ValueAnimator;)V
    .locals 2

    .line 0
    iget-object v0, p0, Lapp/flux/phone/Base$$ExternalSyntheticLambda4;->f$0:Lapp/flux/phone/Base;

    iget-object v1, p0, Lapp/flux/phone/Base$$ExternalSyntheticLambda4;->f$1:Landroid/widget/TextView;

    invoke-virtual {v0, v1, p1}, Lapp/flux/phone/Base;->lambda$0$app-flux-phone-Base(Landroid/widget/TextView;Landroid/animation/ValueAnimator;)V

    return-void
.end method
