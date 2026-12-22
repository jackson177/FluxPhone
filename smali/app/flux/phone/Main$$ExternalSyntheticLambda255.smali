.class public final synthetic Lapp/flux/phone/Main$$ExternalSyntheticLambda255;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/Comparator;


# instance fields
.field public final synthetic f$0:Lapp/flux/phone/Main;

.field public final synthetic f$1:Z


# direct methods
.method public synthetic constructor <init>(Lapp/flux/phone/Main;Z)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lapp/flux/phone/Main$$ExternalSyntheticLambda255;->f$0:Lapp/flux/phone/Main;

    iput-boolean p2, p0, Lapp/flux/phone/Main$$ExternalSyntheticLambda255;->f$1:Z

    return-void
.end method


# virtual methods
.method public final compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .locals 2

    .line 0
    iget-object v0, p0, Lapp/flux/phone/Main$$ExternalSyntheticLambda255;->f$0:Lapp/flux/phone/Main;

    iget-boolean v1, p0, Lapp/flux/phone/Main$$ExternalSyntheticLambda255;->f$1:Z

    check-cast p1, Lapp/flux/phone/Main$P;

    check-cast p2, Lapp/flux/phone/Main$P;

    invoke-virtual {v0, v1, p1, p2}, Lapp/flux/phone/Main;->lambda$244$app-flux-phone-Main(ZLapp/flux/phone/Main$P;Lapp/flux/phone/Main$P;)I

    move-result p1

    return p1
.end method
