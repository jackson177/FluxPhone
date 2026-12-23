.class final Lapp/flux/phone/SearchRefreshRun;
.super Ljava/lang/Object;
.source "SearchRefreshRun.java"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field private final main:Lapp/flux/phone/Main;


# direct methods
.method constructor <init>(Lapp/flux/phone/Main;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lapp/flux/phone/SearchRefreshRun;->main:Lapp/flux/phone/Main;

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    iget-object v0, p0, Lapp/flux/phone/SearchRefreshRun;->main:Lapp/flux/phone/Main;

    invoke-virtual {v0}, Lapp/flux/phone/Main;->isFinishing()Z

    move-result v1

    if-eqz v1, :cond_go

    return-void

    :cond_go
    invoke-virtual {v0}, Lapp/flux/phone/Main;->refresh()V

    iget-object v0, v0, Lapp/flux/phone/Main;->list:Landroid/widget/ListView;

    if-eqz v0, :cond_done

    invoke-virtual {v0}, Landroid/widget/ListView;->getFirstVisiblePosition()I

    move-result v1

    if-eqz v1, :cond_done

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/ListView;->setSelection(I)V

    :cond_done
    return-void
.end method
