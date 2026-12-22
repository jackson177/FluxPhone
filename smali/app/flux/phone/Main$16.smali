.class Lapp/flux/phone/Main$16;
.super Ljava/lang/Object;
.source "Main.java"

# interfaces
.implements Landroid/widget/SeekBar$OnSeekBarChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lapp/flux/phone/Main;->playRecording(Ljava/io/File;Lapp/flux/phone/Main$Sheet;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lapp/flux/phone/Main;

.field private final synthetic val$player:Landroid/media/MediaPlayer;

.field private final synthetic val$seek:Landroid/widget/SeekBar;

.field private final synthetic val$tick:Ljava/lang/Runnable;

.field private final synthetic val$wave:Lapp/flux/phone/AudioTools$Wave;


# direct methods
.method constructor <init>(Lapp/flux/phone/Main;Lapp/flux/phone/AudioTools$Wave;Landroid/media/MediaPlayer;Landroid/widget/SeekBar;Ljava/lang/Runnable;)V
    .locals 0

    .line 5512
    iput-object p1, p0, Lapp/flux/phone/Main$16;->this$0:Lapp/flux/phone/Main;

    iput-object p2, p0, Lapp/flux/phone/Main$16;->val$wave:Lapp/flux/phone/AudioTools$Wave;

    iput-object p3, p0, Lapp/flux/phone/Main$16;->val$player:Landroid/media/MediaPlayer;

    iput-object p4, p0, Lapp/flux/phone/Main$16;->val$seek:Landroid/widget/SeekBar;

    iput-object p5, p0, Lapp/flux/phone/Main$16;->val$tick:Ljava/lang/Runnable;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onProgressChanged(Landroid/widget/SeekBar;IZ)V
    .locals 3

    .line 5514
    iget-object v0, p0, Lapp/flux/phone/Main$16;->val$wave:Lapp/flux/phone/AudioTools$Wave;

    int-to-float v1, p2

    const/4 v2, 0x1

    invoke-virtual {p1}, Landroid/widget/SeekBar;->getMax()I

    move-result p1

    invoke-static {v2, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    int-to-float p1, p1

    div-float/2addr v1, p1

    iput v1, v0, Lapp/flux/phone/AudioTools$Wave;->progress:F

    .line 5515
    iget-object p1, p0, Lapp/flux/phone/Main$16;->val$wave:Lapp/flux/phone/AudioTools$Wave;

    invoke-virtual {p1}, Lapp/flux/phone/AudioTools$Wave;->invalidate()V

    .line 5516
    if-eqz p3, :cond_0

    iget-object p1, p0, Lapp/flux/phone/Main$16;->val$player:Landroid/media/MediaPlayer;

    invoke-virtual {p1, p2}, Landroid/media/MediaPlayer;->seekTo(I)V

    .line 5517
    :cond_0
    return-void
.end method

.method public onStartTrackingTouch(Landroid/widget/SeekBar;)V
    .locals 0

    .line 5519
    return-void
.end method

.method public onStopTrackingTouch(Landroid/widget/SeekBar;)V
    .locals 3

    .line 5522
    iget-object p1, p0, Lapp/flux/phone/Main$16;->val$seek:Landroid/widget/SeekBar;

    iget-object v0, p0, Lapp/flux/phone/Main$16;->val$tick:Ljava/lang/Runnable;

    invoke-virtual {p1, v0}, Landroid/widget/SeekBar;->removeCallbacks(Ljava/lang/Runnable;)Z

    .line 5523
    iget-object p1, p0, Lapp/flux/phone/Main$16;->val$seek:Landroid/widget/SeekBar;

    iget-object v0, p0, Lapp/flux/phone/Main$16;->val$tick:Ljava/lang/Runnable;

    const-wide/16 v1, 0x96

    invoke-virtual {p1, v0, v1, v2}, Landroid/widget/SeekBar;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 5524
    return-void
.end method
