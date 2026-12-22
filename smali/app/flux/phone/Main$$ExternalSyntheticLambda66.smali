.class public final synthetic Lapp/flux/phone/Main$$ExternalSyntheticLambda66;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnDragListener;


# instance fields
.field public final synthetic f$0:Lapp/flux/phone/Main;

.field public final synthetic f$1:Landroid/widget/HorizontalScrollView;

.field public final synthetic f$2:Lapp/flux/phone/Main$P;


# direct methods
.method public synthetic constructor <init>(Lapp/flux/phone/Main;Landroid/widget/HorizontalScrollView;Lapp/flux/phone/Main$P;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lapp/flux/phone/Main$$ExternalSyntheticLambda66;->f$0:Lapp/flux/phone/Main;

    iput-object p2, p0, Lapp/flux/phone/Main$$ExternalSyntheticLambda66;->f$1:Landroid/widget/HorizontalScrollView;

    iput-object p3, p0, Lapp/flux/phone/Main$$ExternalSyntheticLambda66;->f$2:Lapp/flux/phone/Main$P;

    return-void
.end method


# virtual methods
.method public final onDrag(Landroid/view/View;Landroid/view/DragEvent;)Z
    .locals 3

    .line 0
    iget-object v0, p0, Lapp/flux/phone/Main$$ExternalSyntheticLambda66;->f$0:Lapp/flux/phone/Main;

    iget-object v1, p0, Lapp/flux/phone/Main$$ExternalSyntheticLambda66;->f$1:Landroid/widget/HorizontalScrollView;

    iget-object v2, p0, Lapp/flux/phone/Main$$ExternalSyntheticLambda66;->f$2:Lapp/flux/phone/Main$P;

    invoke-virtual {v0, v1, v2, p1, p2}, Lapp/flux/phone/Main;->lambda$185$app-flux-phone-Main(Landroid/widget/HorizontalScrollView;Lapp/flux/phone/Main$P;Landroid/view/View;Landroid/view/DragEvent;)Z

    move-result p1

    return p1
.end method
