.class public final synthetic Lapp/flux/phone/Live$$ExternalSyntheticLambda31;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Landroid/telecom/Call;


# direct methods
.method public synthetic constructor <init>(Landroid/telecom/Call;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lapp/flux/phone/Live$$ExternalSyntheticLambda31;->f$0:Landroid/telecom/Call;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 1

    .line 0
    iget-object v0, p0, Lapp/flux/phone/Live$$ExternalSyntheticLambda31;->f$0:Landroid/telecom/Call;

    invoke-static {v0}, Lapp/flux/phone/Live;->lambda$34(Landroid/telecom/Call;)V

    return-void
.end method
