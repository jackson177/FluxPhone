.class public final synthetic Lapp/flux/phone/Live$$ExternalSyntheticLambda42;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lapp/flux/phone/Live;

.field public final synthetic f$1:Landroid/telecom/Call;

.field public final synthetic f$2:Lapp/flux/phone/Base$CardDialog;

.field public final synthetic f$3:I

.field public final synthetic f$4:[Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Lapp/flux/phone/Live;Landroid/telecom/Call;Lapp/flux/phone/Base$CardDialog;I[Ljava/lang/String;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lapp/flux/phone/Live$$ExternalSyntheticLambda42;->f$0:Lapp/flux/phone/Live;

    iput-object p2, p0, Lapp/flux/phone/Live$$ExternalSyntheticLambda42;->f$1:Landroid/telecom/Call;

    iput-object p3, p0, Lapp/flux/phone/Live$$ExternalSyntheticLambda42;->f$2:Lapp/flux/phone/Base$CardDialog;

    iput p4, p0, Lapp/flux/phone/Live$$ExternalSyntheticLambda42;->f$3:I

    iput-object p5, p0, Lapp/flux/phone/Live$$ExternalSyntheticLambda42;->f$4:[Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 5

    .line 0
    iget-object v0, p0, Lapp/flux/phone/Live$$ExternalSyntheticLambda42;->f$0:Lapp/flux/phone/Live;

    iget-object v1, p0, Lapp/flux/phone/Live$$ExternalSyntheticLambda42;->f$1:Landroid/telecom/Call;

    iget-object v2, p0, Lapp/flux/phone/Live$$ExternalSyntheticLambda42;->f$2:Lapp/flux/phone/Base$CardDialog;

    iget v3, p0, Lapp/flux/phone/Live$$ExternalSyntheticLambda42;->f$3:I

    iget-object v4, p0, Lapp/flux/phone/Live$$ExternalSyntheticLambda42;->f$4:[Ljava/lang/String;

    invoke-virtual {v0, v1, v2, v3, v4}, Lapp/flux/phone/Live;->lambda$39$app-flux-phone-Live(Landroid/telecom/Call;Lapp/flux/phone/Base$CardDialog;I[Ljava/lang/String;)V

    return-void
.end method
