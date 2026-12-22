.class public final synthetic Lapp/flux/phone/Live$$ExternalSyntheticLambda35;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lapp/flux/phone/Live;

.field public final synthetic f$1:Landroid/telecom/Call;

.field public final synthetic f$2:Landroid/widget/LinearLayout;

.field public final synthetic f$3:Z

.field public final synthetic f$4:I

.field public final synthetic f$5:Ljava/util/ArrayList;

.field public final synthetic f$6:I


# direct methods
.method public synthetic constructor <init>(Lapp/flux/phone/Live;Landroid/telecom/Call;Landroid/widget/LinearLayout;ZILjava/util/ArrayList;I)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lapp/flux/phone/Live$$ExternalSyntheticLambda35;->f$0:Lapp/flux/phone/Live;

    iput-object p2, p0, Lapp/flux/phone/Live$$ExternalSyntheticLambda35;->f$1:Landroid/telecom/Call;

    iput-object p3, p0, Lapp/flux/phone/Live$$ExternalSyntheticLambda35;->f$2:Landroid/widget/LinearLayout;

    iput-boolean p4, p0, Lapp/flux/phone/Live$$ExternalSyntheticLambda35;->f$3:Z

    iput p5, p0, Lapp/flux/phone/Live$$ExternalSyntheticLambda35;->f$4:I

    iput-object p6, p0, Lapp/flux/phone/Live$$ExternalSyntheticLambda35;->f$5:Ljava/util/ArrayList;

    iput p7, p0, Lapp/flux/phone/Live$$ExternalSyntheticLambda35;->f$6:I

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 7

    .line 0
    iget-object v0, p0, Lapp/flux/phone/Live$$ExternalSyntheticLambda35;->f$0:Lapp/flux/phone/Live;

    iget-object v1, p0, Lapp/flux/phone/Live$$ExternalSyntheticLambda35;->f$1:Landroid/telecom/Call;

    iget-object v2, p0, Lapp/flux/phone/Live$$ExternalSyntheticLambda35;->f$2:Landroid/widget/LinearLayout;

    iget-boolean v3, p0, Lapp/flux/phone/Live$$ExternalSyntheticLambda35;->f$3:Z

    iget v4, p0, Lapp/flux/phone/Live$$ExternalSyntheticLambda35;->f$4:I

    iget-object v5, p0, Lapp/flux/phone/Live$$ExternalSyntheticLambda35;->f$5:Ljava/util/ArrayList;

    iget v6, p0, Lapp/flux/phone/Live$$ExternalSyntheticLambda35;->f$6:I

    invoke-virtual/range {v0 .. v6}, Lapp/flux/phone/Live;->lambda$42$app-flux-phone-Live(Landroid/telecom/Call;Landroid/widget/LinearLayout;ZILjava/util/ArrayList;I)V

    return-void
.end method
