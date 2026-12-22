.class public final synthetic Lapp/flux/phone/Recorder$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/media/MediaRecorder$OnErrorListener;


# instance fields
.field public final synthetic f$0:Lapp/flux/phone/Recorder;

.field public final synthetic f$1:Lapp/flux/phone/Live;


# direct methods
.method public synthetic constructor <init>(Lapp/flux/phone/Recorder;Lapp/flux/phone/Live;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lapp/flux/phone/Recorder$$ExternalSyntheticLambda0;->f$0:Lapp/flux/phone/Recorder;

    iput-object p2, p0, Lapp/flux/phone/Recorder$$ExternalSyntheticLambda0;->f$1:Lapp/flux/phone/Live;

    return-void
.end method


# virtual methods
.method public final onError(Landroid/media/MediaRecorder;II)V
    .locals 2

    .line 0
    iget-object v0, p0, Lapp/flux/phone/Recorder$$ExternalSyntheticLambda0;->f$0:Lapp/flux/phone/Recorder;

    iget-object v1, p0, Lapp/flux/phone/Recorder$$ExternalSyntheticLambda0;->f$1:Lapp/flux/phone/Live;

    invoke-virtual {v0, v1, p1, p2, p3}, Lapp/flux/phone/Recorder;->lambda$0$app-flux-phone-Recorder(Lapp/flux/phone/Live;Landroid/media/MediaRecorder;II)V

    return-void
.end method
