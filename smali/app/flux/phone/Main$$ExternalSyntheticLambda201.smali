.class public final synthetic Lapp/flux/phone/Main$$ExternalSyntheticLambda201;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/media/MediaPlayer$OnCompletionListener;


# instance fields
.field public final synthetic f$0:Landroid/widget/SeekBar;

.field public final synthetic f$1:Ljava/lang/Runnable;

.field public final synthetic f$2:Landroid/widget/TextView;

.field public final synthetic f$3:Landroid/widget/TextView;


# direct methods
.method public synthetic constructor <init>(Landroid/widget/SeekBar;Ljava/lang/Runnable;Landroid/widget/TextView;Landroid/widget/TextView;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lapp/flux/phone/Main$$ExternalSyntheticLambda201;->f$0:Landroid/widget/SeekBar;

    iput-object p2, p0, Lapp/flux/phone/Main$$ExternalSyntheticLambda201;->f$1:Ljava/lang/Runnable;

    iput-object p3, p0, Lapp/flux/phone/Main$$ExternalSyntheticLambda201;->f$2:Landroid/widget/TextView;

    iput-object p4, p0, Lapp/flux/phone/Main$$ExternalSyntheticLambda201;->f$3:Landroid/widget/TextView;

    return-void
.end method


# virtual methods
.method public final onCompletion(Landroid/media/MediaPlayer;)V
    .locals 4

    .line 0
    iget-object v0, p0, Lapp/flux/phone/Main$$ExternalSyntheticLambda201;->f$0:Landroid/widget/SeekBar;

    iget-object v1, p0, Lapp/flux/phone/Main$$ExternalSyntheticLambda201;->f$1:Ljava/lang/Runnable;

    iget-object v2, p0, Lapp/flux/phone/Main$$ExternalSyntheticLambda201;->f$2:Landroid/widget/TextView;

    iget-object v3, p0, Lapp/flux/phone/Main$$ExternalSyntheticLambda201;->f$3:Landroid/widget/TextView;

    invoke-static {v0, v1, v2, v3, p1}, Lapp/flux/phone/Main;->lambda$273(Landroid/widget/SeekBar;Ljava/lang/Runnable;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/media/MediaPlayer;)V

    return-void
.end method
