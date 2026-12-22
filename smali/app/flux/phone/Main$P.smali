.class Lapp/flux/phone/Main$P;
.super Ljava/lang/Object;
.source "Main.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lapp/flux/phone/Main;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "P"
.end annotation


# instance fields
.field app:Ljava/lang/String;

.field clip:Ljava/io/File;

.field counts:Lapp/flux/phone/Recents$Counts;

.field date:J

.field digits:Ljava/lang/String;

.field duration:J

.field first:Z

.field group:Ljava/lang/String;

.field id:J

.field info:Ljava/lang/String;

.field last:Z

.field logId:J

.field matchKey:Ljava/lang/String;

.field name:Ljava/lang/String;

.field num:Ljava/lang/String;

.field photo:Ljava/lang/String;

.field star:Z

.field t9:Ljava/lang/String;

.field type:I


# direct methods
.method constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    .line 37
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 32
    const-string v0, ""

    iput-object v0, p0, Lapp/flux/phone/Main$P;->app:Ljava/lang/String;

    .line 33
    iput-object v0, p0, Lapp/flux/phone/Main$P;->matchKey:Ljava/lang/String;

    .line 38
    if-eqz p1, :cond_1

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    goto :goto_1

    :cond_1
    :goto_0
    move-object p1, p2

    :goto_1
    iput-object p1, p0, Lapp/flux/phone/Main$P;->name:Ljava/lang/String;

    .line 39
    iput-object p2, p0, Lapp/flux/phone/Main$P;->num:Ljava/lang/String;

    .line 40
    iput-object p3, p0, Lapp/flux/phone/Main$P;->photo:Ljava/lang/String;

    .line 41
    return-void
.end method
