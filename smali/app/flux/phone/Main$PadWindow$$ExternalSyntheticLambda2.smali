.class public final synthetic Lapp/flux/phone/Main$PadWindow$$ExternalSyntheticLambda2;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnApplyWindowInsetsListener;


# instance fields
.field public final synthetic f$0:Lapp/flux/phone/Main$PadWindow;


# direct methods
.method public synthetic constructor <init>(Lapp/flux/phone/Main$PadWindow;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lapp/flux/phone/Main$PadWindow$$ExternalSyntheticLambda2;->f$0:Lapp/flux/phone/Main$PadWindow;

    return-void
.end method


# virtual methods
.method public final onApplyWindowInsets(Landroid/view/View;Landroid/view/WindowInsets;)Landroid/view/WindowInsets;
    .locals 1

    .line 0
    iget-object v0, p0, Lapp/flux/phone/Main$PadWindow$$ExternalSyntheticLambda2;->f$0:Lapp/flux/phone/Main$PadWindow;

    invoke-virtual {v0, p1, p2}, Lapp/flux/phone/Main$PadWindow;->lambda$1$app-flux-phone-Main$PadWindow(Landroid/view/View;Landroid/view/WindowInsets;)Landroid/view/WindowInsets;

    move-result-object p1

    return-object p1
.end method
