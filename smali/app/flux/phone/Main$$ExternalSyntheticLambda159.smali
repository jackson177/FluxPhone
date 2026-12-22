.class public final synthetic Lapp/flux/phone/Main$$ExternalSyntheticLambda159;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/animation/ValueAnimator$AnimatorUpdateListener;


# instance fields
.field public final synthetic f$0:Lapp/flux/phone/Main;

.field public final synthetic f$1:Landroid/widget/TextView;

.field public final synthetic f$2:I

.field public final synthetic f$3:J

.field public final synthetic f$4:Ljava/util/List;

.field public final synthetic f$5:I


# direct methods
.method public synthetic constructor <init>(Lapp/flux/phone/Main;Landroid/widget/TextView;IJLjava/util/List;I)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lapp/flux/phone/Main$$ExternalSyntheticLambda159;->f$0:Lapp/flux/phone/Main;

    iput-object p2, p0, Lapp/flux/phone/Main$$ExternalSyntheticLambda159;->f$1:Landroid/widget/TextView;

    iput p3, p0, Lapp/flux/phone/Main$$ExternalSyntheticLambda159;->f$2:I

    iput-wide p4, p0, Lapp/flux/phone/Main$$ExternalSyntheticLambda159;->f$3:J

    iput-object p6, p0, Lapp/flux/phone/Main$$ExternalSyntheticLambda159;->f$4:Ljava/util/List;

    iput p7, p0, Lapp/flux/phone/Main$$ExternalSyntheticLambda159;->f$5:I

    return-void
.end method


# virtual methods
.method public final onAnimationUpdate(Landroid/animation/ValueAnimator;)V
    .locals 8

    .line 0
    iget-object v0, p0, Lapp/flux/phone/Main$$ExternalSyntheticLambda159;->f$0:Lapp/flux/phone/Main;

    iget-object v1, p0, Lapp/flux/phone/Main$$ExternalSyntheticLambda159;->f$1:Landroid/widget/TextView;

    iget v2, p0, Lapp/flux/phone/Main$$ExternalSyntheticLambda159;->f$2:I

    iget-wide v3, p0, Lapp/flux/phone/Main$$ExternalSyntheticLambda159;->f$3:J

    iget-object v5, p0, Lapp/flux/phone/Main$$ExternalSyntheticLambda159;->f$4:Ljava/util/List;

    iget v6, p0, Lapp/flux/phone/Main$$ExternalSyntheticLambda159;->f$5:I

    move-object v7, p1

    invoke-virtual/range {v0 .. v7}, Lapp/flux/phone/Main;->lambda$189$app-flux-phone-Main(Landroid/widget/TextView;IJLjava/util/List;ILandroid/animation/ValueAnimator;)V

    return-void
.end method
