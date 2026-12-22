.class public final synthetic Lapp/flux/phone/Line$$ExternalSyntheticLambda4;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lapp/flux/phone/Line;

.field public final synthetic f$1:Landroid/app/NotificationManager;

.field public final synthetic f$2:Landroid/telecom/Call;

.field public final synthetic f$3:I

.field public final synthetic f$4:Z


# direct methods
.method public synthetic constructor <init>(Lapp/flux/phone/Line;Landroid/app/NotificationManager;Landroid/telecom/Call;IZ)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lapp/flux/phone/Line$$ExternalSyntheticLambda4;->f$0:Lapp/flux/phone/Line;

    iput-object p2, p0, Lapp/flux/phone/Line$$ExternalSyntheticLambda4;->f$1:Landroid/app/NotificationManager;

    iput-object p3, p0, Lapp/flux/phone/Line$$ExternalSyntheticLambda4;->f$2:Landroid/telecom/Call;

    iput p4, p0, Lapp/flux/phone/Line$$ExternalSyntheticLambda4;->f$3:I

    iput-boolean p5, p0, Lapp/flux/phone/Line$$ExternalSyntheticLambda4;->f$4:Z

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 5

    .line 0
    iget-object v0, p0, Lapp/flux/phone/Line$$ExternalSyntheticLambda4;->f$0:Lapp/flux/phone/Line;

    iget-object v1, p0, Lapp/flux/phone/Line$$ExternalSyntheticLambda4;->f$1:Landroid/app/NotificationManager;

    iget-object v2, p0, Lapp/flux/phone/Line$$ExternalSyntheticLambda4;->f$2:Landroid/telecom/Call;

    iget v3, p0, Lapp/flux/phone/Line$$ExternalSyntheticLambda4;->f$3:I

    iget-boolean v4, p0, Lapp/flux/phone/Line$$ExternalSyntheticLambda4;->f$4:Z

    invoke-virtual {v0, v1, v2, v3, v4}, Lapp/flux/phone/Line;->lambda$2$app-flux-phone-Line(Landroid/app/NotificationManager;Landroid/telecom/Call;IZ)V

    return-void
.end method
