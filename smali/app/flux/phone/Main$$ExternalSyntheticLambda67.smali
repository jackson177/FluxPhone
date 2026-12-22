.class public final synthetic Lapp/flux/phone/Main$$ExternalSyntheticLambda67;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/ToIntFunction;


# instance fields
.field public final synthetic f$0:Ljava/util/List;


# direct methods
.method public synthetic constructor <init>(Ljava/util/List;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lapp/flux/phone/Main$$ExternalSyntheticLambda67;->f$0:Ljava/util/List;

    return-void
.end method


# virtual methods
.method public final applyAsInt(Ljava/lang/Object;)I
    .locals 1

    .line 0
    iget-object v0, p0, Lapp/flux/phone/Main$$ExternalSyntheticLambda67;->f$0:Ljava/util/List;

    check-cast p1, Lapp/flux/phone/Main$P;

    invoke-static {v0, p1}, Lapp/flux/phone/Main;->lambda$183(Ljava/util/List;Lapp/flux/phone/Main$P;)I

    move-result p1

    return p1
.end method
