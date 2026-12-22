.class public final synthetic Lapp/flux/phone/Base$$ExternalSyntheticLambda6;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lapp/flux/phone/Base;

.field public final synthetic f$1:Ljava/lang/String;

.field public final synthetic f$2:Landroid/graphics/Bitmap;

.field public final synthetic f$3:Ljava/util/List;


# direct methods
.method public synthetic constructor <init>(Lapp/flux/phone/Base;Ljava/lang/String;Landroid/graphics/Bitmap;Ljava/util/List;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lapp/flux/phone/Base$$ExternalSyntheticLambda6;->f$0:Lapp/flux/phone/Base;

    iput-object p2, p0, Lapp/flux/phone/Base$$ExternalSyntheticLambda6;->f$1:Ljava/lang/String;

    iput-object p3, p0, Lapp/flux/phone/Base$$ExternalSyntheticLambda6;->f$2:Landroid/graphics/Bitmap;

    iput-object p4, p0, Lapp/flux/phone/Base$$ExternalSyntheticLambda6;->f$3:Ljava/util/List;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 4

    .line 0
    iget-object v0, p0, Lapp/flux/phone/Base$$ExternalSyntheticLambda6;->f$0:Lapp/flux/phone/Base;

    iget-object v1, p0, Lapp/flux/phone/Base$$ExternalSyntheticLambda6;->f$1:Ljava/lang/String;

    iget-object v2, p0, Lapp/flux/phone/Base$$ExternalSyntheticLambda6;->f$2:Landroid/graphics/Bitmap;

    iget-object v3, p0, Lapp/flux/phone/Base$$ExternalSyntheticLambda6;->f$3:Ljava/util/List;

    invoke-virtual {v0, v1, v2, v3}, Lapp/flux/phone/Base;->lambda$8$app-flux-phone-Base(Ljava/lang/String;Landroid/graphics/Bitmap;Ljava/util/List;)V

    return-void
.end method
