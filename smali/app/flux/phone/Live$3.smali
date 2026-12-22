.class Lapp/flux/phone/Live$3;
.super Landroid/animation/AnimatorListenerAdapter;
.source "Live.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lapp/flux/phone/Live;->syncControls(Landroid/telecom/Call;Landroid/telecom/CallAudioState;Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field stopped:Z

.field final synthetic this$0:Lapp/flux/phone/Live;

.field private final synthetic val$goal:I

.field private final synthetic val$height:I


# direct methods
.method constructor <init>(Lapp/flux/phone/Live;II)V
    .locals 0

    .line 1235
    iput-object p1, p0, Lapp/flux/phone/Live$3;->this$0:Lapp/flux/phone/Live;

    iput p2, p0, Lapp/flux/phone/Live$3;->val$goal:I

    iput p3, p0, Lapp/flux/phone/Live$3;->val$height:I

    invoke-direct {p0}, Landroid/animation/AnimatorListenerAdapter;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationCancel(Landroid/animation/Animator;)V
    .locals 0

    .line 1239
    const/4 p1, 0x1

    iput-boolean p1, p0, Lapp/flux/phone/Live$3;->stopped:Z

    .line 1240
    return-void
.end method

.method public onAnimationEnd(Landroid/animation/Animator;)V
    .locals 2

    .line 1243
    iget-boolean p1, p0, Lapp/flux/phone/Live$3;->stopped:Z

    if-eqz p1, :cond_0

    return-void

    .line 1244
    :cond_0
    iget p1, p0, Lapp/flux/phone/Live$3;->val$goal:I

    if-nez p1, :cond_1

    iget-object p1, p0, Lapp/flux/phone/Live$3;->this$0:Lapp/flux/phone/Live;

    invoke-virtual {p1}, Lapp/flux/phone/Live;->closed()V

    goto :goto_0

    .line 1245
    :cond_1
    iget p1, p0, Lapp/flux/phone/Live$3;->val$height:I

    iget v0, p0, Lapp/flux/phone/Live$3;->val$goal:I

    if-eq p1, v0, :cond_2

    .line 1246
    iget-object p1, p0, Lapp/flux/phone/Live$3;->this$0:Lapp/flux/phone/Live;

    iget-object p1, p1, Lapp/flux/phone/Live;->drawer:Landroid/widget/ScrollView;

    invoke-virtual {p1}, Landroid/widget/ScrollView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p1

    iget v0, p0, Lapp/flux/phone/Live$3;->val$goal:I

    iput v0, p1, Landroid/view/ViewGroup$LayoutParams;->height:I

    .line 1247
    iget-object p1, p0, Lapp/flux/phone/Live$3;->this$0:Lapp/flux/phone/Live;

    iget-object p1, p1, Lapp/flux/phone/Live;->drawer:Landroid/widget/ScrollView;

    invoke-virtual {p1}, Landroid/widget/ScrollView;->requestLayout()V

    .line 1248
    iget-object p1, p0, Lapp/flux/phone/Live$3;->this$0:Lapp/flux/phone/Live;

    iget v0, p0, Lapp/flux/phone/Live$3;->val$goal:I

    iget v1, p0, Lapp/flux/phone/Live$3;->val$goal:I

    invoke-virtual {p1, v0, v1}, Lapp/flux/phone/Live;->position(II)V

    .line 1250
    :cond_2
    :goto_0
    return-void
.end method
