.class Lapp/flux/phone/AppAlerts$Entry;
.super Ljava/lang/Object;
.source "AppAlerts.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lapp/flux/phone/AppAlerts;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "Entry"
.end annotation


# instance fields
.field answer:Landroid/app/PendingIntent;

.field connected:J

.field date:J

.field declined:Z

.field end:Landroid/app/PendingIntent;

.field incoming:Z

.field key:Ljava/lang/String;

.field mic:Landroid/app/PendingIntent;

.field micLabel:Ljava/lang/String;

.field name:Ljava/lang/String;

.field pkg:Ljava/lang/String;

.field session:Ljava/lang/String;


# direct methods
.method constructor <init>()V
    .locals 0

    .line 16
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
