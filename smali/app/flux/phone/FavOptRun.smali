.class final Lapp/flux/phone/FavOptRun;
.super Ljava/lang/Object;
.source "FavOptRun.java"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field final main:Lapp/flux/phone/Main;

.field final person:Lapp/flux/phone/Main$P;


# direct methods
.method constructor <init>(Lapp/flux/phone/Main;Lapp/flux/phone/Main$P;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lapp/flux/phone/FavOptRun;->main:Lapp/flux/phone/Main;

    iput-object p2, p0, Lapp/flux/phone/FavOptRun;->person:Lapp/flux/phone/Main$P;

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    iget-object v0, p0, Lapp/flux/phone/FavOptRun;->main:Lapp/flux/phone/Main;

    iget-object v1, p0, Lapp/flux/phone/FavOptRun;->person:Lapp/flux/phone/Main$P;

    invoke-virtual {v0, v1}, Lapp/flux/phone/Main;->details(Lapp/flux/phone/Main$P;)V

    return-void
.end method
