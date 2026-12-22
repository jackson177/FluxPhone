.class public final synthetic Lapp/flux/phone/Line$$ExternalSyntheticLambda3;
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

.field public final synthetic f$5:Z


# direct methods
.method public synthetic constructor <init>(Lapp/flux/phone/Line;Landroid/app/NotificationManager;Landroid/telecom/Call;IZZ)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lapp/flux/phone/Line$$ExternalSyntheticLambda3;->f$0:Lapp/flux/phone/Line;

    iput-object p2, p0, Lapp/flux/phone/Line$$ExternalSyntheticLambda3;->f$1:Landroid/app/NotificationManager;

    iput-object p3, p0, Lapp/flux/phone/Line$$ExternalSyntheticLambda3;->f$2:Landroid/telecom/Call;

    iput p4, p0, Lapp/flux/phone/Line$$ExternalSyntheticLambda3;->f$3:I

    iput-boolean p5, p0, Lapp/flux/phone/Line$$ExternalSyntheticLambda3;->f$4:Z

    iput-boolean p6, p0, Lapp/flux/phone/Line$$ExternalSyntheticLambda3;->f$5:Z

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 6

    .line 0
    iget-object v0, p0, Lapp/flux/phone/Line$$ExternalSyntheticLambda3;->f$0:Lapp/flux/phone/Line;

    iget-object v1, p0, Lapp/flux/phone/Line$$ExternalSyntheticLambda3;->f$1:Landroid/app/NotificationManager;

    iget-object v2, p0, Lapp/flux/phone/Line$$ExternalSyntheticLambda3;->f$2:Landroid/telecom/Call;

    iget v3, p0, Lapp/flux/phone/Line$$ExternalSyntheticLambda3;->f$3:I

    iget-boolean v4, p0, Lapp/flux/phone/Line$$ExternalSyntheticLambda3;->f$4:Z

    iget-boolean v5, p0, Lapp/flux/phone/Line$$ExternalSyntheticLambda3;->f$5:Z

    invoke-virtual/range {v0 .. v5}, Lapp/flux/phone/Line;->lambda$1$app-flux-phone-Line(Landroid/app/NotificationManager;Landroid/telecom/Call;IZZ)V

    return-void
.end method
