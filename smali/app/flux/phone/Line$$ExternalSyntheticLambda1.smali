.class public final synthetic Lapp/flux/phone/Line$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lapp/flux/phone/Line;

.field public final synthetic f$1:Landroid/bluetooth/BluetoothDevice;


# direct methods
.method public synthetic constructor <init>(Lapp/flux/phone/Line;Landroid/bluetooth/BluetoothDevice;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lapp/flux/phone/Line$$ExternalSyntheticLambda1;->f$0:Lapp/flux/phone/Line;

    iput-object p2, p0, Lapp/flux/phone/Line$$ExternalSyntheticLambda1;->f$1:Landroid/bluetooth/BluetoothDevice;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 2

    .line 0
    iget-object v0, p0, Lapp/flux/phone/Line$$ExternalSyntheticLambda1;->f$0:Lapp/flux/phone/Line;

    iget-object v1, p0, Lapp/flux/phone/Line$$ExternalSyntheticLambda1;->f$1:Landroid/bluetooth/BluetoothDevice;

    invoke-virtual {v0, v1}, Lapp/flux/phone/Line;->lambda$4$app-flux-phone-Line(Landroid/bluetooth/BluetoothDevice;)V

    return-void
.end method
