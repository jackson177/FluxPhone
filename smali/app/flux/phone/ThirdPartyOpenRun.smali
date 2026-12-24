.class final Lapp/flux/phone/ThirdPartyOpenRun;
.super Ljava/lang/Object;
.source "ThirdPartyOpenRun.java"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field private final main:Lapp/flux/phone/Main;


# direct methods
.method constructor <init>(Lapp/flux/phone/Main;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lapp/flux/phone/ThirdPartyOpenRun;->main:Lapp/flux/phone/Main;

    return-void
.end method


# virtual methods
.method public run()V
    .locals 9

    iget-object v0, p0, Lapp/flux/phone/ThirdPartyOpenRun;->main:Lapp/flux/phone/Main;

    iget v1, v0, Lapp/flux/phone/Main;->BG:I

    iget v2, v0, Lapp/flux/phone/Main;->CARD:I

    iget v3, v0, Lapp/flux/phone/Main;->FG:I

    iget v4, v0, Lapp/flux/phone/Main;->DIM:I

    iget v5, v0, Lapp/flux/phone/Main;->accent:I

    iget v6, v0, Lapp/flux/phone/Main;->onAccent:I

    iget-object v7, v0, Lapp/flux/phone/Main;->bold:Landroid/graphics/Typeface;

    iget-object v8, v0, Lapp/flux/phone/Main;->regular:Landroid/graphics/Typeface;

    invoke-static/range {v0 .. v8}, Lapp/flux/phone/FluxCards;->openThirdPartyCallsSheet(Landroid/app/Activity;IIIIIILandroid/graphics/Typeface;Landroid/graphics/Typeface;)V

    return-void
.end method
