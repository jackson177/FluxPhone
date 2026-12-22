.class public final synthetic Lapp/flux/phone/ImportStore$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Function;


# instance fields
.field public final synthetic f$0:Lapp/flux/phone/Main;


# direct methods
.method public synthetic constructor <init>(Lapp/flux/phone/Main;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lapp/flux/phone/ImportStore$$ExternalSyntheticLambda0;->f$0:Lapp/flux/phone/Main;

    return-void
.end method


# virtual methods
.method public final apply(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    .line 0
    iget-object v0, p0, Lapp/flux/phone/ImportStore$$ExternalSyntheticLambda0;->f$0:Lapp/flux/phone/Main;

    check-cast p1, Ljava/lang/String;

    invoke-static {v0, p1}, Lapp/flux/phone/ImportStore;->lambda$0(Lapp/flux/phone/Main;Ljava/lang/String;)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1
.end method
