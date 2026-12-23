.class final Lapp/flux/phone/SquishPad$1;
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

    iput-object p1, p0, Lapp/flux/phone/SquishPad$1;->pad:Lapp/flux/phone/SquishPad;

    return-void
.end method


# virtual methods
.method public onAnimationUpdate(Landroid/animation/ValueAnimator;)V
    .locals 7

    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->getAnimatedValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Float;

    invoke-virtual {p1}, Ljava/lang/Float;->floatValue()F

    move-result p1

    iget-object v0, p0, Lapp/flux/phone/SquishPad$1;->pad:Lapp/flux/phone/SquishPad;

    iget-object v1, v0, Lapp/flux/phone/SquishPad;->now:[F

    iget-object v2, v0, Lapp/flux/phone/SquishPad;->from:[F

    iget-object v3, v0, Lapp/flux/phone/SquishPad;->to:[F

    const/4 v4, 0x0

    :goto_0
    array-length v5, v1

    if-ge v4, v5, :cond_0

    aget v5, v2, v4

    aget v6, v3, v4

    sub-float/2addr v6, v5

    mul-float/2addr v6, p1

    add-float/2addr v5, v6

    aput v5, v1, v4

    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    :cond_0
    invoke-virtual {v0}, Lapp/flux/phone/SquishPad;->invalidate()V

    return-void
.end method
