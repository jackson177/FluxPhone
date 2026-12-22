.class public final synthetic Lapp/flux/phone/CallImport$$ExternalSyntheticLambda20;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/content/DialogInterface$OnDismissListener;


# instance fields
.field public final synthetic f$0:Ljava/util/concurrent/Future;


# direct methods
.method public synthetic constructor <init>(Ljava/util/concurrent/Future;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lapp/flux/phone/CallImport$$ExternalSyntheticLambda20;->f$0:Ljava/util/concurrent/Future;

    return-void
.end method


# virtual methods
.method public final onDismiss(Landroid/content/DialogInterface;)V
    .locals 1

    .line 0
    iget-object v0, p0, Lapp/flux/phone/CallImport$$ExternalSyntheticLambda20;->f$0:Ljava/util/concurrent/Future;

    invoke-static {v0, p1}, Lapp/flux/phone/CallImport;->lambda$16(Ljava/util/concurrent/Future;Landroid/content/DialogInterface;)V

    return-void
.end method
