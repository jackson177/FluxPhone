.class public final synthetic Lapp/flux/phone/Main$$ExternalSyntheticLambda266;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Ljava/lang/Runnable;

.field public final synthetic f$1:Ljava/lang/Runnable;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/Runnable;Ljava/lang/Runnable;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lapp/flux/phone/Main$$ExternalSyntheticLambda266;->f$0:Ljava/lang/Runnable;

    iput-object p2, p0, Lapp/flux/phone/Main$$ExternalSyntheticLambda266;->f$1:Ljava/lang/Runnable;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 2

    .line 0
    iget-object v0, p0, Lapp/flux/phone/Main$$ExternalSyntheticLambda266;->f$0:Ljava/lang/Runnable;

    iget-object v1, p0, Lapp/flux/phone/Main$$ExternalSyntheticLambda266;->f$1:Ljava/lang/Runnable;

    invoke-static {v0, v1}, Lapp/flux/phone/Main;->lambda$205(Ljava/lang/Runnable;Ljava/lang/Runnable;)V

    return-void
.end method
