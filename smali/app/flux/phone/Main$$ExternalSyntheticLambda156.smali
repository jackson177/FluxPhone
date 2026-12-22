.class public final synthetic Lapp/flux/phone/Main$$ExternalSyntheticLambda156;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnTouchListener;


# instance fields
.field public final synthetic f$0:Lapp/flux/phone/Main;

.field public final synthetic f$1:Ljava/util/ArrayList;

.field public final synthetic f$2:Ljava/util/LinkedHashMap;


# direct methods
.method public synthetic constructor <init>(Lapp/flux/phone/Main;Ljava/util/ArrayList;Ljava/util/LinkedHashMap;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lapp/flux/phone/Main$$ExternalSyntheticLambda156;->f$0:Lapp/flux/phone/Main;

    iput-object p2, p0, Lapp/flux/phone/Main$$ExternalSyntheticLambda156;->f$1:Ljava/util/ArrayList;

    iput-object p3, p0, Lapp/flux/phone/Main$$ExternalSyntheticLambda156;->f$2:Ljava/util/LinkedHashMap;

    return-void
.end method


# virtual methods
.method public final onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .locals 3

    .line 0
    iget-object v0, p0, Lapp/flux/phone/Main$$ExternalSyntheticLambda156;->f$0:Lapp/flux/phone/Main;

    iget-object v1, p0, Lapp/flux/phone/Main$$ExternalSyntheticLambda156;->f$1:Ljava/util/ArrayList;

    iget-object v2, p0, Lapp/flux/phone/Main$$ExternalSyntheticLambda156;->f$2:Ljava/util/LinkedHashMap;

    invoke-virtual {v0, v1, v2, p1, p2}, Lapp/flux/phone/Main;->lambda$188$app-flux-phone-Main(Ljava/util/ArrayList;Ljava/util/LinkedHashMap;Landroid/view/View;Landroid/view/MotionEvent;)Z

    move-result p1

    return p1
.end method
