.class public final synthetic Lapp/flux/phone/Main$RowHolder$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lapp/flux/phone/Main$RowHolder;

.field public final synthetic f$1:Lapp/flux/phone/Monogram;


# direct methods
.method public synthetic constructor <init>(Lapp/flux/phone/Main$RowHolder;Lapp/flux/phone/Monogram;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lapp/flux/phone/Main$RowHolder$$ExternalSyntheticLambda0;->f$0:Lapp/flux/phone/Main$RowHolder;

    iput-object p2, p0, Lapp/flux/phone/Main$RowHolder$$ExternalSyntheticLambda0;->f$1:Lapp/flux/phone/Monogram;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 2

    .line 0
    iget-object v0, p0, Lapp/flux/phone/Main$RowHolder$$ExternalSyntheticLambda0;->f$0:Lapp/flux/phone/Main$RowHolder;

    iget-object v1, p0, Lapp/flux/phone/Main$RowHolder$$ExternalSyntheticLambda0;->f$1:Lapp/flux/phone/Monogram;

    invoke-virtual {v0, v1}, Lapp/flux/phone/Main$RowHolder;->lambda$10$app-flux-phone-Main$RowHolder(Lapp/flux/phone/Monogram;)V

    return-void
.end method
