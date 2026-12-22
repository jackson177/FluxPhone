.class public final synthetic Lapp/flux/phone/AppAlerts$$ExternalSyntheticLambda2;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Predicate;


# instance fields
.field public final synthetic f$0:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/String;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lapp/flux/phone/AppAlerts$$ExternalSyntheticLambda2;->f$0:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final test(Ljava/lang/Object;)Z
    .locals 1

    .line 0
    iget-object v0, p0, Lapp/flux/phone/AppAlerts$$ExternalSyntheticLambda2;->f$0:Ljava/lang/String;

    check-cast p1, Lapp/flux/phone/AppAlerts$Entry;

    invoke-static {v0, p1}, Lapp/flux/phone/AppAlerts;->lambda$0(Ljava/lang/String;Lapp/flux/phone/AppAlerts$Entry;)Z

    move-result p1

    return p1
.end method
