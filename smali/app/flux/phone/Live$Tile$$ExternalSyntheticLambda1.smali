.class public final synthetic Lapp/flux/phone/Live$Tile$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnTouchListener;


# instance fields
.field public final synthetic f$0:Lapp/flux/phone/Live$Tile;


# direct methods
.method public synthetic constructor <init>(Lapp/flux/phone/Live$Tile;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lapp/flux/phone/Live$Tile$$ExternalSyntheticLambda1;->f$0:Lapp/flux/phone/Live$Tile;

    return-void
.end method


# virtual methods
.method public final onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .locals 1

    .line 0
    iget-object v0, p0, Lapp/flux/phone/Live$Tile$$ExternalSyntheticLambda1;->f$0:Lapp/flux/phone/Live$Tile;

    invoke-virtual {v0, p1, p2}, Lapp/flux/phone/Live$Tile;->lambda$1$app-flux-phone-Live$Tile(Landroid/view/View;Landroid/view/MotionEvent;)Z

    move-result p1

    return p1
.end method
