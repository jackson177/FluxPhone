.class final Lapp/flux/phone/OldCalls$Row;
.super Ljava/lang/Object;
.source "OldCalls.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lapp/flux/phone/OldCalls;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Row"
.end annotation


# instance fields
.field actor:Ljava/lang/String;

.field at:J

.field name:Ljava/lang/String;

.field num:Ljava/lang/String;

.field reason:Ljava/lang/String;

.field seconds:J

.field type:I


# direct methods
.method constructor <init>()V
    .locals 1

    .line 16
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 17
    const-string v0, ""

    iput-object v0, p0, Lapp/flux/phone/OldCalls$Row;->name:Ljava/lang/String;

    iput-object v0, p0, Lapp/flux/phone/OldCalls$Row;->num:Ljava/lang/String;

    iput-object v0, p0, Lapp/flux/phone/OldCalls$Row;->actor:Ljava/lang/String;

    iput-object v0, p0, Lapp/flux/phone/OldCalls$Row;->reason:Ljava/lang/String;

    .line 16
    return-void
.end method
