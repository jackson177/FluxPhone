.class public final synthetic Lapp/flux/phone/Base$3$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/animation/ValueAnimator$AnimatorUpdateListener;


# instance fields
.field public final synthetic f$0:Lapp/flux/phone/Base$3;

.field public final synthetic f$1:[F

.field public final synthetic f$2:[F

.field public final synthetic f$3:F

.field public final synthetic f$4:Landroid/graphics/drawable/GradientDrawable;

.field public final synthetic f$5:I

.field public final synthetic f$6:Landroid/widget/LinearLayout;

.field public final synthetic f$7:Landroid/widget/LinearLayout;

.field public final synthetic f$8:Landroid/widget/TextView;


# direct methods
.method public synthetic constructor <init>(Lapp/flux/phone/Base$3;[F[FFLandroid/graphics/drawable/GradientDrawable;ILandroid/widget/LinearLayout;Landroid/widget/LinearLayout;Landroid/widget/TextView;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lapp/flux/phone/Base$3$$ExternalSyntheticLambda0;->f$0:Lapp/flux/phone/Base$3;

    iput-object p2, p0, Lapp/flux/phone/Base$3$$ExternalSyntheticLambda0;->f$1:[F

    iput-object p3, p0, Lapp/flux/phone/Base$3$$ExternalSyntheticLambda0;->f$2:[F

    iput p4, p0, Lapp/flux/phone/Base$3$$ExternalSyntheticLambda0;->f$3:F

    iput-object p5, p0, Lapp/flux/phone/Base$3$$ExternalSyntheticLambda0;->f$4:Landroid/graphics/drawable/GradientDrawable;

    iput p6, p0, Lapp/flux/phone/Base$3$$ExternalSyntheticLambda0;->f$5:I

    iput-object p7, p0, Lapp/flux/phone/Base$3$$ExternalSyntheticLambda0;->f$6:Landroid/widget/LinearLayout;

    iput-object p8, p0, Lapp/flux/phone/Base$3$$ExternalSyntheticLambda0;->f$7:Landroid/widget/LinearLayout;

    iput-object p9, p0, Lapp/flux/phone/Base$3$$ExternalSyntheticLambda0;->f$8:Landroid/widget/TextView;

    return-void
.end method


# virtual methods
.method public final onAnimationUpdate(Landroid/animation/ValueAnimator;)V
    .locals 10

    .line 0
    iget-object v0, p0, Lapp/flux/phone/Base$3$$ExternalSyntheticLambda0;->f$0:Lapp/flux/phone/Base$3;

    iget-object v1, p0, Lapp/flux/phone/Base$3$$ExternalSyntheticLambda0;->f$1:[F

    iget-object v2, p0, Lapp/flux/phone/Base$3$$ExternalSyntheticLambda0;->f$2:[F

    iget v3, p0, Lapp/flux/phone/Base$3$$ExternalSyntheticLambda0;->f$3:F

    iget-object v4, p0, Lapp/flux/phone/Base$3$$ExternalSyntheticLambda0;->f$4:Landroid/graphics/drawable/GradientDrawable;

    iget v5, p0, Lapp/flux/phone/Base$3$$ExternalSyntheticLambda0;->f$5:I

    iget-object v6, p0, Lapp/flux/phone/Base$3$$ExternalSyntheticLambda0;->f$6:Landroid/widget/LinearLayout;

    iget-object v7, p0, Lapp/flux/phone/Base$3$$ExternalSyntheticLambda0;->f$7:Landroid/widget/LinearLayout;

    iget-object v8, p0, Lapp/flux/phone/Base$3$$ExternalSyntheticLambda0;->f$8:Landroid/widget/TextView;

    move-object v9, p1

    invoke-virtual/range {v0 .. v9}, Lapp/flux/phone/Base$3;->lambda$1$app-flux-phone-Base$3([F[FFLandroid/graphics/drawable/GradientDrawable;ILandroid/widget/LinearLayout;Landroid/widget/LinearLayout;Landroid/widget/TextView;Landroid/animation/ValueAnimator;)V

    return-void
.end method
