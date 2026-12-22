.class public final synthetic Lapp/flux/phone/Base$$ExternalSyntheticLambda8;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lapp/flux/phone/Base;

.field public final synthetic f$1:Ljava/lang/String;

.field public final synthetic f$2:I

.field public final synthetic f$3:Ljava/lang/String;

.field public final synthetic f$4:Ljava/util/List;


# direct methods
.method public synthetic constructor <init>(Lapp/flux/phone/Base;Ljava/lang/String;ILjava/lang/String;Ljava/util/List;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lapp/flux/phone/Base$$ExternalSyntheticLambda8;->f$0:Lapp/flux/phone/Base;

    iput-object p2, p0, Lapp/flux/phone/Base$$ExternalSyntheticLambda8;->f$1:Ljava/lang/String;

    iput p3, p0, Lapp/flux/phone/Base$$ExternalSyntheticLambda8;->f$2:I

    iput-object p4, p0, Lapp/flux/phone/Base$$ExternalSyntheticLambda8;->f$3:Ljava/lang/String;

    iput-object p5, p0, Lapp/flux/phone/Base$$ExternalSyntheticLambda8;->f$4:Ljava/util/List;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 5

    .line 0
    iget-object v0, p0, Lapp/flux/phone/Base$$ExternalSyntheticLambda8;->f$0:Lapp/flux/phone/Base;

    iget-object v1, p0, Lapp/flux/phone/Base$$ExternalSyntheticLambda8;->f$1:Ljava/lang/String;

    iget v2, p0, Lapp/flux/phone/Base$$ExternalSyntheticLambda8;->f$2:I

    iget-object v3, p0, Lapp/flux/phone/Base$$ExternalSyntheticLambda8;->f$3:Ljava/lang/String;

    iget-object v4, p0, Lapp/flux/phone/Base$$ExternalSyntheticLambda8;->f$4:Ljava/util/List;

    invoke-virtual {v0, v1, v2, v3, v4}, Lapp/flux/phone/Base;->lambda$7$app-flux-phone-Base(Ljava/lang/String;ILjava/lang/String;Ljava/util/List;)V

    return-void
.end method
