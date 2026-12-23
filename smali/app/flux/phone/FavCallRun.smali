.class final Lapp/flux/phone/FavCallRun;
.super Ljava/lang/Object;
.source "FavCallRun.java"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field final main:Lapp/flux/phone/Main;

.field final num:Ljava/lang/String;


# direct methods
.method constructor <init>(Lapp/flux/phone/Main;Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lapp/flux/phone/FavCallRun;->main:Lapp/flux/phone/Main;

    iput-object p2, p0, Lapp/flux/phone/FavCallRun;->num:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    iget-object v0, p0, Lapp/flux/phone/FavCallRun;->main:Lapp/flux/phone/Main;

    iget-object v1, p0, Lapp/flux/phone/FavCallRun;->num:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lapp/flux/phone/Main;->dial(Ljava/lang/String;)V

    return-void
.end method
