.class public final synthetic Lapp/flux/phone/Main$$ExternalSyntheticLambda153;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/io/FilenameFilter;


# instance fields
.field public final synthetic f$0:Lapp/flux/phone/Main;

.field public final synthetic f$1:Lapp/flux/phone/Main$P;


# direct methods
.method public synthetic constructor <init>(Lapp/flux/phone/Main;Lapp/flux/phone/Main$P;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lapp/flux/phone/Main$$ExternalSyntheticLambda153;->f$0:Lapp/flux/phone/Main;

    iput-object p2, p0, Lapp/flux/phone/Main$$ExternalSyntheticLambda153;->f$1:Lapp/flux/phone/Main$P;

    return-void
.end method


# virtual methods
.method public final accept(Ljava/io/File;Ljava/lang/String;)Z
    .locals 2

    .line 0
    iget-object v0, p0, Lapp/flux/phone/Main$$ExternalSyntheticLambda153;->f$0:Lapp/flux/phone/Main;

    iget-object v1, p0, Lapp/flux/phone/Main$$ExternalSyntheticLambda153;->f$1:Lapp/flux/phone/Main$P;

    invoke-virtual {v0, v1, p1, p2}, Lapp/flux/phone/Main;->lambda$251$app-flux-phone-Main(Lapp/flux/phone/Main$P;Ljava/io/File;Ljava/lang/String;)Z

    move-result p1

    return p1
.end method
