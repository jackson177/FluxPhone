.class public final synthetic Lapp/flux/phone/Main$$ExternalSyntheticLambda184;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lapp/flux/phone/Main;

.field public final synthetic f$1:Lapp/flux/phone/Main$Sheet;

.field public final synthetic f$2:Ljava/util/Map;


# direct methods
.method public synthetic constructor <init>(Lapp/flux/phone/Main;Lapp/flux/phone/Main$Sheet;Ljava/util/Map;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lapp/flux/phone/Main$$ExternalSyntheticLambda184;->f$0:Lapp/flux/phone/Main;

    iput-object p2, p0, Lapp/flux/phone/Main$$ExternalSyntheticLambda184;->f$1:Lapp/flux/phone/Main$Sheet;

    iput-object p3, p0, Lapp/flux/phone/Main$$ExternalSyntheticLambda184;->f$2:Ljava/util/Map;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 3

    .line 0
    iget-object v0, p0, Lapp/flux/phone/Main$$ExternalSyntheticLambda184;->f$0:Lapp/flux/phone/Main;

    iget-object v1, p0, Lapp/flux/phone/Main$$ExternalSyntheticLambda184;->f$1:Lapp/flux/phone/Main$Sheet;

    iget-object v2, p0, Lapp/flux/phone/Main$$ExternalSyntheticLambda184;->f$2:Ljava/util/Map;

    invoke-virtual {v0, v1, v2}, Lapp/flux/phone/Main;->lambda$193$app-flux-phone-Main(Lapp/flux/phone/Main$Sheet;Ljava/util/Map;)V

    return-void
.end method
