.class final Lapp/flux/phone/StatsOpenRun;
.super Ljava/lang/Object;
.source "StatsOpenRun.java"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field final main:Lapp/flux/phone/Main;


# direct methods
.method constructor <init>(Lapp/flux/phone/Main;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lapp/flux/phone/StatsOpenRun;->main:Lapp/flux/phone/Main;

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    iget-object v0, p0, Lapp/flux/phone/StatsOpenRun;->main:Lapp/flux/phone/Main;

    invoke-virtual {v0}, Lapp/flux/phone/Main;->stats()V

    return-void
.end method
