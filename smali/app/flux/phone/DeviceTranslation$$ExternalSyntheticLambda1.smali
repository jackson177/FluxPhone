.class public final synthetic Lapp/flux/phone/DeviceTranslation$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Consumer;


# instance fields
.field public final synthetic f$0:Ljava/util/concurrent/atomic/AtomicBoolean;

.field public final synthetic f$1:[Landroid/view/translation/Translator;

.field public final synthetic f$2:Ljava/util/function/Consumer;


# direct methods
.method public synthetic constructor <init>(Ljava/util/concurrent/atomic/AtomicBoolean;[Landroid/view/translation/Translator;Ljava/util/function/Consumer;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lapp/flux/phone/DeviceTranslation$$ExternalSyntheticLambda1;->f$0:Ljava/util/concurrent/atomic/AtomicBoolean;

    iput-object p2, p0, Lapp/flux/phone/DeviceTranslation$$ExternalSyntheticLambda1;->f$1:[Landroid/view/translation/Translator;

    iput-object p3, p0, Lapp/flux/phone/DeviceTranslation$$ExternalSyntheticLambda1;->f$2:Ljava/util/function/Consumer;

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .locals 3

    .line 0
    iget-object v0, p0, Lapp/flux/phone/DeviceTranslation$$ExternalSyntheticLambda1;->f$0:Ljava/util/concurrent/atomic/AtomicBoolean;

    iget-object v1, p0, Lapp/flux/phone/DeviceTranslation$$ExternalSyntheticLambda1;->f$1:[Landroid/view/translation/Translator;

    iget-object v2, p0, Lapp/flux/phone/DeviceTranslation$$ExternalSyntheticLambda1;->f$2:Ljava/util/function/Consumer;

    check-cast p1, Ljava/lang/String;

    invoke-static {v0, v1, v2, p1}, Lapp/flux/phone/DeviceTranslation;->lambda$0(Ljava/util/concurrent/atomic/AtomicBoolean;[Landroid/view/translation/Translator;Ljava/util/function/Consumer;Ljava/lang/String;)V

    return-void
.end method
