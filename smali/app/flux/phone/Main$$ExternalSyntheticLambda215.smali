.class public final synthetic Lapp/flux/phone/Main$$ExternalSyntheticLambda215;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:[I

.field public final synthetic f$1:I

.field public final synthetic f$2:Ljava/lang/Runnable;


# direct methods
.method public synthetic constructor <init>([IILjava/lang/Runnable;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lapp/flux/phone/Main$$ExternalSyntheticLambda215;->f$0:[I

    iput p2, p0, Lapp/flux/phone/Main$$ExternalSyntheticLambda215;->f$1:I

    iput-object p3, p0, Lapp/flux/phone/Main$$ExternalSyntheticLambda215;->f$2:Ljava/lang/Runnable;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 3

    .line 0
    iget-object v0, p0, Lapp/flux/phone/Main$$ExternalSyntheticLambda215;->f$0:[I

    iget v1, p0, Lapp/flux/phone/Main$$ExternalSyntheticLambda215;->f$1:I

    iget-object v2, p0, Lapp/flux/phone/Main$$ExternalSyntheticLambda215;->f$2:Ljava/lang/Runnable;

    invoke-static {v0, v1, v2}, Lapp/flux/phone/Main;->lambda$54([IILjava/lang/Runnable;)V

    return-void
.end method
