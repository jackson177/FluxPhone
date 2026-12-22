.class public final synthetic Lapp/flux/phone/Main$$ExternalSyntheticLambda10;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/app/DatePickerDialog$OnDateSetListener;


# instance fields
.field public final synthetic f$0:Lapp/flux/phone/Main;

.field public final synthetic f$1:Ljava/util/Calendar;

.field public final synthetic f$2:Lapp/flux/phone/Main$P;


# direct methods
.method public synthetic constructor <init>(Lapp/flux/phone/Main;Ljava/util/Calendar;Lapp/flux/phone/Main$P;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lapp/flux/phone/Main$$ExternalSyntheticLambda10;->f$0:Lapp/flux/phone/Main;

    iput-object p2, p0, Lapp/flux/phone/Main$$ExternalSyntheticLambda10;->f$1:Ljava/util/Calendar;

    iput-object p3, p0, Lapp/flux/phone/Main$$ExternalSyntheticLambda10;->f$2:Lapp/flux/phone/Main$P;

    return-void
.end method


# virtual methods
.method public final onDateSet(Landroid/widget/DatePicker;III)V
    .locals 7

    .line 0
    iget-object v0, p0, Lapp/flux/phone/Main$$ExternalSyntheticLambda10;->f$0:Lapp/flux/phone/Main;

    iget-object v1, p0, Lapp/flux/phone/Main$$ExternalSyntheticLambda10;->f$1:Ljava/util/Calendar;

    iget-object v2, p0, Lapp/flux/phone/Main$$ExternalSyntheticLambda10;->f$2:Lapp/flux/phone/Main$P;

    move-object v3, p1

    move v4, p2

    move v5, p3

    move v6, p4

    invoke-virtual/range {v0 .. v6}, Lapp/flux/phone/Main;->lambda$33$app-flux-phone-Main(Ljava/util/Calendar;Lapp/flux/phone/Main$P;Landroid/widget/DatePicker;III)V

    return-void
.end method
