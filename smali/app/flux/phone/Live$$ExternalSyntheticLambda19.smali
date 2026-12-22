.class public final synthetic Lapp/flux/phone/Live$$ExternalSyntheticLambda19;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lapp/flux/phone/Live;

.field public final synthetic f$1:Ljava/lang/String;

.field public final synthetic f$2:Z

.field public final synthetic f$3:Ljava/lang/String;

.field public final synthetic f$4:Landroid/telecom/Call;

.field public final synthetic f$5:Ljava/lang/String;

.field public final synthetic f$6:Ljava/lang/Runnable;


# direct methods
.method public synthetic constructor <init>(Lapp/flux/phone/Live;Ljava/lang/String;ZLjava/lang/String;Landroid/telecom/Call;Ljava/lang/String;Ljava/lang/Runnable;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lapp/flux/phone/Live$$ExternalSyntheticLambda19;->f$0:Lapp/flux/phone/Live;

    iput-object p2, p0, Lapp/flux/phone/Live$$ExternalSyntheticLambda19;->f$1:Ljava/lang/String;

    iput-boolean p3, p0, Lapp/flux/phone/Live$$ExternalSyntheticLambda19;->f$2:Z

    iput-object p4, p0, Lapp/flux/phone/Live$$ExternalSyntheticLambda19;->f$3:Ljava/lang/String;

    iput-object p5, p0, Lapp/flux/phone/Live$$ExternalSyntheticLambda19;->f$4:Landroid/telecom/Call;

    iput-object p6, p0, Lapp/flux/phone/Live$$ExternalSyntheticLambda19;->f$5:Ljava/lang/String;

    iput-object p7, p0, Lapp/flux/phone/Live$$ExternalSyntheticLambda19;->f$6:Ljava/lang/Runnable;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 7

    .line 0
    iget-object v0, p0, Lapp/flux/phone/Live$$ExternalSyntheticLambda19;->f$0:Lapp/flux/phone/Live;

    iget-object v1, p0, Lapp/flux/phone/Live$$ExternalSyntheticLambda19;->f$1:Ljava/lang/String;

    iget-boolean v2, p0, Lapp/flux/phone/Live$$ExternalSyntheticLambda19;->f$2:Z

    iget-object v3, p0, Lapp/flux/phone/Live$$ExternalSyntheticLambda19;->f$3:Ljava/lang/String;

    iget-object v4, p0, Lapp/flux/phone/Live$$ExternalSyntheticLambda19;->f$4:Landroid/telecom/Call;

    iget-object v5, p0, Lapp/flux/phone/Live$$ExternalSyntheticLambda19;->f$5:Ljava/lang/String;

    iget-object v6, p0, Lapp/flux/phone/Live$$ExternalSyntheticLambda19;->f$6:Ljava/lang/Runnable;

    invoke-virtual/range {v0 .. v6}, Lapp/flux/phone/Live;->lambda$16$app-flux-phone-Live(Ljava/lang/String;ZLjava/lang/String;Landroid/telecom/Call;Ljava/lang/String;Ljava/lang/Runnable;)V

    return-void
.end method
