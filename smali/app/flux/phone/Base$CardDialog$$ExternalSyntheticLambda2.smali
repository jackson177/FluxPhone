.class public final synthetic Lapp/flux/phone/Base$CardDialog$$ExternalSyntheticLambda2;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnApplyWindowInsetsListener;


# instance fields
.field public final synthetic f$0:Lapp/flux/phone/Base$CardDialog;

.field public final synthetic f$1:Landroid/widget/FrameLayout;


# direct methods
.method public synthetic constructor <init>(Lapp/flux/phone/Base$CardDialog;Landroid/widget/FrameLayout;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lapp/flux/phone/Base$CardDialog$$ExternalSyntheticLambda2;->f$0:Lapp/flux/phone/Base$CardDialog;

    iput-object p2, p0, Lapp/flux/phone/Base$CardDialog$$ExternalSyntheticLambda2;->f$1:Landroid/widget/FrameLayout;

    return-void
.end method


# virtual methods
.method public final onApplyWindowInsets(Landroid/view/View;Landroid/view/WindowInsets;)Landroid/view/WindowInsets;
    .locals 2

    .line 0
    iget-object v0, p0, Lapp/flux/phone/Base$CardDialog$$ExternalSyntheticLambda2;->f$0:Lapp/flux/phone/Base$CardDialog;

    iget-object v1, p0, Lapp/flux/phone/Base$CardDialog$$ExternalSyntheticLambda2;->f$1:Landroid/widget/FrameLayout;

    invoke-virtual {v0, v1, p1, p2}, Lapp/flux/phone/Base$CardDialog;->lambda$1$app-flux-phone-Base$CardDialog(Landroid/widget/FrameLayout;Landroid/view/View;Landroid/view/WindowInsets;)Landroid/view/WindowInsets;

    move-result-object p1

    return-object p1
.end method
