.class public final synthetic Lapp/flux/phone/AppPanel$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lapp/flux/phone/AppPanel;

.field public final synthetic f$1:Lapp/flux/phone/AppAlerts$Entry;


# direct methods
.method public synthetic constructor <init>(Lapp/flux/phone/AppPanel;Lapp/flux/phone/AppAlerts$Entry;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lapp/flux/phone/AppPanel$$ExternalSyntheticLambda0;->f$0:Lapp/flux/phone/AppPanel;

    iput-object p2, p0, Lapp/flux/phone/AppPanel$$ExternalSyntheticLambda0;->f$1:Lapp/flux/phone/AppAlerts$Entry;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 2

    .line 0
    iget-object v0, p0, Lapp/flux/phone/AppPanel$$ExternalSyntheticLambda0;->f$0:Lapp/flux/phone/AppPanel;

    iget-object v1, p0, Lapp/flux/phone/AppPanel$$ExternalSyntheticLambda0;->f$1:Lapp/flux/phone/AppAlerts$Entry;

    invoke-virtual {v0, v1}, Lapp/flux/phone/AppPanel;->lambda$0$app-flux-phone-AppPanel(Lapp/flux/phone/AppAlerts$Entry;)V

    return-void
.end method
