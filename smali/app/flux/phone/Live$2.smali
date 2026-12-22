.class Lapp/flux/phone/Live$2;
.super Landroid/widget/ScrollView;
.source "Live.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lapp/flux/phone/Live;->render()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lapp/flux/phone/Live;


# direct methods
.method constructor <init>(Lapp/flux/phone/Live;Landroid/content/Context;)V
    .locals 0

    .line 875
    iput-object p1, p0, Lapp/flux/phone/Live$2;->this$0:Lapp/flux/phone/Live;

    invoke-direct {p0, p2}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    return-void
.end method


# virtual methods
.method public shouldDelayChildPressedState()Z
    .locals 1

    .line 877
    const/4 v0, 0x0

    return v0
.end method
