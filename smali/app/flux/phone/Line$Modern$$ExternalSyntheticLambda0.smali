.class public final synthetic Lapp/flux/phone/Line$Modern$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lapp/flux/phone/Line;

.field public final synthetic f$1:Landroid/telecom/CallEndpoint;


# direct methods
.method public synthetic constructor <init>(Lapp/flux/phone/Line;Landroid/telecom/CallEndpoint;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lapp/flux/phone/Line$Modern$$ExternalSyntheticLambda0;->f$0:Lapp/flux/phone/Line;

    iput-object p2, p0, Lapp/flux/phone/Line$Modern$$ExternalSyntheticLambda0;->f$1:Landroid/telecom/CallEndpoint;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 2

    .line 0
    iget-object v0, p0, Lapp/flux/phone/Line$Modern$$ExternalSyntheticLambda0;->f$0:Lapp/flux/phone/Line;

    iget-object v1, p0, Lapp/flux/phone/Line$Modern$$ExternalSyntheticLambda0;->f$1:Landroid/telecom/CallEndpoint;

    invoke-static {v0, v1}, Lapp/flux/phone/Line$Modern;->lambda$0(Lapp/flux/phone/Line;Landroid/telecom/CallEndpoint;)V

    return-void
.end method
