.class Lapp/flux/phone/Main$15;
.super Ljava/lang/Object;
.source "Main.java"

# interfaces
.implements Ljava/lang/Runnable;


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

.field private final synthetic val$elapsed:Landroid/widget/TextView;

.field private final synthetic val$player:Landroid/media/MediaPlayer;

.field private final synthetic val$s:Lapp/flux/phone/Main$Sheet;

.field private final synthetic val$seek:Landroid/widget/SeekBar;


# direct methods
.method constructor <init>(Lapp/flux/phone/Main;Lapp/flux/phone/Main$Sheet;Landroid/media/MediaPlayer;Landroid/widget/SeekBar;Landroid/widget/TextView;)V
    .locals 0

    .line 5495
    iput-object p1, p0, Lapp/flux/phone/Main$15;->this$0:Lapp/flux/phone/Main;

    iput-object p2, p0, Lapp/flux/phone/Main$15;->val$s:Lapp/flux/phone/Main$Sheet;

    iput-object p3, p0, Lapp/flux/phone/Main$15;->val$player:Landroid/media/MediaPlayer;

    iput-object p4, p0, Lapp/flux/phone/Main$15;->val$seek:Landroid/widget/SeekBar;

    iput-object p5, p0, Lapp/flux/phone/Main$15;->val$elapsed:Landroid/widget/TextView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 5

    .line 5497
    iget-object v0, p0, Lapp/flux/phone/Main$15;->val$s:Lapp/flux/phone/Main$Sheet;

    invoke-virtual {v0}, Lapp/flux/phone/Main$Sheet;->isShowing()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 5499
    :cond_0
    :try_start_0
    iget-object v0, p0, Lapp/flux/phone/Main$15;->val$player:Landroid/media/MediaPlayer;

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->getCurrentPosition()I

    move-result v0

    .line 5500
    iget-object v1, p0, Lapp/flux/phone/Main$15;->val$seek:Landroid/widget/SeekBar;

    invoke-virtual {v1}, Landroid/widget/SeekBar;->isPressed()Z

    move-result v1

    if-nez v1, :cond_1

    iget-object v1, p0, Lapp/flux/phone/Main$15;->val$seek:Landroid/widget/SeekBar;

    invoke-virtual {v1, v0}, Landroid/widget/SeekBar;->setProgress(I)V

    .line 5501
    :cond_1
    iget-object v1, p0, Lapp/flux/phone/Main$15;->val$elapsed:Landroid/widget/TextView;

    .line 5502
    new-instance v2, Ljava/lang/StringBuilder;

    div-int/lit16 v0, v0, 0x3e8

    int-to-long v3, v0

    invoke-static {v3, v4}, Landroid/text/format/DateUtils;->formatElapsedTime(J)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 5503
    const-string v0, "   /   "

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 5505
    iget-object v2, p0, Lapp/flux/phone/Main$15;->val$player:Landroid/media/MediaPlayer;

    invoke-virtual {v2}, Landroid/media/MediaPlayer;->getDuration()I

    move-result v2

    div-int/lit16 v2, v2, 0x3e8

    int-to-long v2, v2

    .line 5504
    invoke-static {v2, v3}, Landroid/text/format/DateUtils;->formatElapsedTime(J)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 5502
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 5501
    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 5506
    iget-object v0, p0, Lapp/flux/phone/Main$15;->val$player:Landroid/media/MediaPlayer;

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->isPlaying()Z

    move-result v0

    if-eqz v0, :cond_2

    iget-object v0, p0, Lapp/flux/phone/Main$15;->val$seek:Landroid/widget/SeekBar;

    const-wide/16 v1, 0xfa

    invoke-virtual {v0, p0, v1, v2}, Landroid/widget/SeekBar;->postDelayed(Ljava/lang/Runnable;J)Z
    :try_end_0
    .catch Ljava/lang/IllegalStateException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 5507
    :catch_0
    move-exception v0

    :goto_0
    nop

    .line 5509
    :cond_2
    return-void
.end method
