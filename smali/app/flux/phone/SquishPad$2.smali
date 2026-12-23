.class final Lapp/flux/phone/SquishPad$2;
.super Ljava/lang/Object;
.source "SquishPad.java"

# interfaces
.implements Landroid/animation/ValueAnimator$AnimatorUpdateListener;


# instance fields
.field final pad:Lapp/flux/phone/SquishPad;


# direct methods
.method constructor <init>(Lapp/flux/phone/SquishPad;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lapp/flux/phone/SquishPad$2;->pad:Lapp/flux/phone/SquishPad;

    return-void
.end method


# virtual methods
.method public onAnimationUpdate(Landroid/animation/ValueAnimator;)V
    .locals 1

    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->getAnimatedValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Float;

    invoke-virtual {p1}, Ljava/lang/Float;->floatValue()F

    move-result p1

    iget-object v0, p0, Lapp/flux/phone/SquishPad$2;->pad:Lapp/flux/phone/SquishPad;

    iput p1, v0, Lapp/flux/phone/SquishPad;->glow:F

    invoke-virtual {v0}, Lapp/flux/phone/SquishPad;->invalidate()V

    return-void
.end method
