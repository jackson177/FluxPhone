.class public final synthetic Lapp/flux/phone/Main$$ExternalSyntheticLambda108;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lapp/flux/phone/Main;

.field public final synthetic f$1:Ljava/lang/String;

.field public final synthetic f$2:Z

.field public final synthetic f$3:Ljava/io/File;

.field public final synthetic f$4:Lapp/flux/phone/Main$Sheet;


# direct methods
.method public synthetic constructor <init>(Lapp/flux/phone/Main;Ljava/lang/String;ZLjava/io/File;Lapp/flux/phone/Main$Sheet;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lapp/flux/phone/Main$$ExternalSyntheticLambda108;->f$0:Lapp/flux/phone/Main;

    iput-object p2, p0, Lapp/flux/phone/Main$$ExternalSyntheticLambda108;->f$1:Ljava/lang/String;

    iput-boolean p3, p0, Lapp/flux/phone/Main$$ExternalSyntheticLambda108;->f$2:Z

    iput-object p4, p0, Lapp/flux/phone/Main$$ExternalSyntheticLambda108;->f$3:Ljava/io/File;

    iput-object p5, p0, Lapp/flux/phone/Main$$ExternalSyntheticLambda108;->f$4:Lapp/flux/phone/Main$Sheet;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 5

    .line 0
    iget-object v0, p0, Lapp/flux/phone/Main$$ExternalSyntheticLambda108;->f$0:Lapp/flux/phone/Main;

    iget-object v1, p0, Lapp/flux/phone/Main$$ExternalSyntheticLambda108;->f$1:Ljava/lang/String;

    iget-boolean v2, p0, Lapp/flux/phone/Main$$ExternalSyntheticLambda108;->f$2:Z

    iget-object v3, p0, Lapp/flux/phone/Main$$ExternalSyntheticLambda108;->f$3:Ljava/io/File;

    iget-object v4, p0, Lapp/flux/phone/Main$$ExternalSyntheticLambda108;->f$4:Lapp/flux/phone/Main$Sheet;

    invoke-virtual {v0, v1, v2, v3, v4}, Lapp/flux/phone/Main;->lambda$253$app-flux-phone-Main(Ljava/lang/String;ZLjava/io/File;Lapp/flux/phone/Main$Sheet;)V

    return-void
.end method
