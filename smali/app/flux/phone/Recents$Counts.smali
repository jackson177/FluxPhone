.class final Lapp/flux/phone/Recents$Counts;
.super Ljava/lang/Object;
.source "Recents.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lapp/flux/phone/Recents;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Counts"
.end annotation


# instance fields
.field byType:[I

.field total:I


# direct methods
.method constructor <init>()V
    .locals 1

    .line 21
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 22
    const/16 v0, 0x8

    new-array v0, v0, [I

    iput-object v0, p0, Lapp/flux/phone/Recents$Counts;->byType:[I

    .line 21
    return-void
.end method


# virtual methods
.method add(I)V
    .locals 2

    .line 26
    iget-object v0, p0, Lapp/flux/phone/Recents$Counts;->byType:[I

    if-lez p1, :cond_0

    const/16 v1, 0x8

    if-ge p1, v1, :cond_0

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    aget v1, v0, p1

    add-int/lit8 v1, v1, 0x1

    aput v1, v0, p1

    .line 27
    iget p1, p0, Lapp/flux/phone/Recents$Counts;->total:I

    add-int/lit8 p1, p1, 0x1

    iput p1, p0, Lapp/flux/phone/Recents$Counts;->total:I

    .line 28
    return-void
.end method
