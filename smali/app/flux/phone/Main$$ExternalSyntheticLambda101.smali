.class public final synthetic Lapp/flux/phone/Main$$ExternalSyntheticLambda101;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/animation/ValueAnimator$AnimatorUpdateListener;


# instance fields
.field public final synthetic f$0:Lapp/flux/phone/Main;

.field public final synthetic f$1:F


# direct methods
.method public synthetic constructor <init>(Lapp/flux/phone/Main;F)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lapp/flux/phone/Main$$ExternalSyntheticLambda101;->f$0:Lapp/flux/phone/Main;

    iput p2, p0, Lapp/flux/phone/Main$$ExternalSyntheticLambda101;->f$1:F

    return-void
.end method


# virtual methods
.method public final onAnimationUpdate(Landroid/animation/ValueAnimator;)V
    .locals 2

    .line 0
    iget-object v0, p0, Lapp/flux/phone/Main$$ExternalSyntheticLambda101;->f$0:Lapp/flux/phone/Main;

    iget v1, p0, Lapp/flux/phone/Main$$ExternalSyntheticLambda101;->f$1:F

    invoke-virtual {v0, v1, p1}, Lapp/flux/phone/Main;->lambda$24$app-flux-phone-Main(FLandroid/animation/ValueAnimator;)V

    return-void
.end method
