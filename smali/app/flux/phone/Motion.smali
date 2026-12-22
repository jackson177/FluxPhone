.class final Lapp/flux/phone/Motion;
.super Ljava/lang/Object;
.source "Motion.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lapp/flux/phone/Motion$Aurora;,
        Lapp/flux/phone/Motion$ClockRing;,
        Lapp/flux/phone/Motion$Edge;,
        Lapp/flux/phone/Motion$Key;,
        Lapp/flux/phone/Motion$Signal;
    }
.end annotation


# static fields
.field static final fast:Landroid/view/animation/Interpolator;

.field static final spring:Landroid/view/animation/Interpolator;


# direct methods
.method static constructor <clinit>()V
    .locals 5

    .line 10
    new-instance v0, Lapp/flux/phone/Motion$$ExternalSyntheticLambda0;

    invoke-direct {v0}, Lapp/flux/phone/Motion$$ExternalSyntheticLambda0;-><init>()V

    sput-object v0, Lapp/flux/phone/Motion;->spring:Landroid/view/animation/Interpolator;

    .line 12
    new-instance v0, Landroid/view/animation/PathInterpolator;

    const v1, 0x3e75c28f    # 0.24f

    const/high16 v2, 0x3f800000    # 1.0f

    const v3, 0x3e23d70a    # 0.16f

    const v4, 0x3f47ae14    # 0.78f

    invoke-direct {v0, v3, v4, v1, v2}, Landroid/view/animation/PathInterpolator;-><init>(FFFF)V

    .line 11
    sput-object v0, Lapp/flux/phone/Motion;->fast:Landroid/view/animation/Interpolator;

    .line 12
    return-void
.end method

.method constructor <init>()V
    .locals 0

    .line 9
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
