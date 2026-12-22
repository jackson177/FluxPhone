.class public final synthetic Lapp/flux/phone/CaptionSession$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Consumer;


# instance fields
.field public final synthetic f$0:Lapp/flux/phone/CaptionSession;

.field public final synthetic f$1:Landroid/widget/TextView;

.field public final synthetic f$2:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Lapp/flux/phone/CaptionSession;Landroid/widget/TextView;Ljava/lang/String;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lapp/flux/phone/CaptionSession$$ExternalSyntheticLambda1;->f$0:Lapp/flux/phone/CaptionSession;

    iput-object p2, p0, Lapp/flux/phone/CaptionSession$$ExternalSyntheticLambda1;->f$1:Landroid/widget/TextView;

    iput-object p3, p0, Lapp/flux/phone/CaptionSession$$ExternalSyntheticLambda1;->f$2:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .locals 3

    .line 0
    iget-object v0, p0, Lapp/flux/phone/CaptionSession$$ExternalSyntheticLambda1;->f$0:Lapp/flux/phone/CaptionSession;

    iget-object v1, p0, Lapp/flux/phone/CaptionSession$$ExternalSyntheticLambda1;->f$1:Landroid/widget/TextView;

    iget-object v2, p0, Lapp/flux/phone/CaptionSession$$ExternalSyntheticLambda1;->f$2:Ljava/lang/String;

    check-cast p1, Ljava/lang/String;

    invoke-virtual {v0, v1, v2, p1}, Lapp/flux/phone/CaptionSession;->lambda$3$app-flux-phone-CaptionSession(Landroid/widget/TextView;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method
