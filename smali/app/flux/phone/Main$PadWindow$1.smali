.class Lapp/flux/phone/Main$PadWindow$1;
.super Landroid/widget/ScrollView;
.source "Main.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lapp/flux/phone/Main$PadWindow;->present(Landroid/widget/LinearLayout;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lapp/flux/phone/Main$PadWindow;


# direct methods
.method constructor <init>(Lapp/flux/phone/Main$PadWindow;Landroid/content/Context;)V
    .locals 0

    .line 3437
    iput-object p1, p0, Lapp/flux/phone/Main$PadWindow$1;->this$1:Lapp/flux/phone/Main$PadWindow;

    invoke-direct {p0, p2}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    return-void
.end method


# virtual methods
.method public shouldDelayChildPressedState()Z
    .locals 1

    .line 3440
    const/4 v0, 0x0

    return v0
.end method
