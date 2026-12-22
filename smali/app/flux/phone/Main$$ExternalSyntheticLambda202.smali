.class public final synthetic Lapp/flux/phone/Main$$ExternalSyntheticLambda202;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/content/DialogInterface$OnDismissListener;


# instance fields
.field public final synthetic f$0:Lapp/flux/phone/Main;

.field public final synthetic f$1:Landroid/widget/SeekBar;

.field public final synthetic f$2:Ljava/lang/Runnable;

.field public final synthetic f$3:Landroid/media/MediaPlayer;

.field public final synthetic f$4:Lapp/flux/phone/Main$Sheet;


# direct methods
.method public synthetic constructor <init>(Lapp/flux/phone/Main;Landroid/widget/SeekBar;Ljava/lang/Runnable;Landroid/media/MediaPlayer;Lapp/flux/phone/Main$Sheet;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lapp/flux/phone/Main$$ExternalSyntheticLambda202;->f$0:Lapp/flux/phone/Main;

    iput-object p2, p0, Lapp/flux/phone/Main$$ExternalSyntheticLambda202;->f$1:Landroid/widget/SeekBar;

    iput-object p3, p0, Lapp/flux/phone/Main$$ExternalSyntheticLambda202;->f$2:Ljava/lang/Runnable;

    iput-object p4, p0, Lapp/flux/phone/Main$$ExternalSyntheticLambda202;->f$3:Landroid/media/MediaPlayer;

    iput-object p5, p0, Lapp/flux/phone/Main$$ExternalSyntheticLambda202;->f$4:Lapp/flux/phone/Main$Sheet;

    return-void
.end method


# virtual methods
.method public final onDismiss(Landroid/content/DialogInterface;)V
    .locals 6

    .line 0
    iget-object v0, p0, Lapp/flux/phone/Main$$ExternalSyntheticLambda202;->f$0:Lapp/flux/phone/Main;

    iget-object v1, p0, Lapp/flux/phone/Main$$ExternalSyntheticLambda202;->f$1:Landroid/widget/SeekBar;

    iget-object v2, p0, Lapp/flux/phone/Main$$ExternalSyntheticLambda202;->f$2:Ljava/lang/Runnable;

    iget-object v3, p0, Lapp/flux/phone/Main$$ExternalSyntheticLambda202;->f$3:Landroid/media/MediaPlayer;

    iget-object v4, p0, Lapp/flux/phone/Main$$ExternalSyntheticLambda202;->f$4:Lapp/flux/phone/Main$Sheet;

    move-object v5, p1

    invoke-virtual/range {v0 .. v5}, Lapp/flux/phone/Main;->lambda$274$app-flux-phone-Main(Landroid/widget/SeekBar;Ljava/lang/Runnable;Landroid/media/MediaPlayer;Lapp/flux/phone/Main$Sheet;Landroid/content/DialogInterface;)V

    return-void
.end method
