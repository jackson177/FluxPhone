.class public final synthetic Lapp/flux/phone/Main$$ExternalSyntheticLambda199;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:[Z

.field public final synthetic f$1:Landroid/widget/TextView;

.field public final synthetic f$2:Landroid/media/MediaPlayer;

.field public final synthetic f$3:I


# direct methods
.method public synthetic constructor <init>([ZLandroid/widget/TextView;Landroid/media/MediaPlayer;I)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lapp/flux/phone/Main$$ExternalSyntheticLambda199;->f$0:[Z

    iput-object p2, p0, Lapp/flux/phone/Main$$ExternalSyntheticLambda199;->f$1:Landroid/widget/TextView;

    iput-object p3, p0, Lapp/flux/phone/Main$$ExternalSyntheticLambda199;->f$2:Landroid/media/MediaPlayer;

    iput p4, p0, Lapp/flux/phone/Main$$ExternalSyntheticLambda199;->f$3:I

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 4

    .line 0
    iget-object v0, p0, Lapp/flux/phone/Main$$ExternalSyntheticLambda199;->f$0:[Z

    iget-object v1, p0, Lapp/flux/phone/Main$$ExternalSyntheticLambda199;->f$1:Landroid/widget/TextView;

    iget-object v2, p0, Lapp/flux/phone/Main$$ExternalSyntheticLambda199;->f$2:Landroid/media/MediaPlayer;

    iget v3, p0, Lapp/flux/phone/Main$$ExternalSyntheticLambda199;->f$3:I

    invoke-static {v0, v1, v2, v3}, Lapp/flux/phone/Main;->lambda$271([ZLandroid/widget/TextView;Landroid/media/MediaPlayer;I)V

    return-void
.end method
