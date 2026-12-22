.class public final synthetic Lapp/flux/phone/CallbackAlarm$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/ToLongFunction;


# instance fields
.field public final synthetic f$0:Landroid/content/SharedPreferences;


# direct methods
.method public synthetic constructor <init>(Landroid/content/SharedPreferences;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lapp/flux/phone/CallbackAlarm$$ExternalSyntheticLambda0;->f$0:Landroid/content/SharedPreferences;

    return-void
.end method


# virtual methods
.method public final applyAsLong(Ljava/lang/Object;)J
    .locals 2

    .line 0
    iget-object v0, p0, Lapp/flux/phone/CallbackAlarm$$ExternalSyntheticLambda0;->f$0:Landroid/content/SharedPreferences;

    check-cast p1, Ljava/lang/Integer;

    invoke-static {v0, p1}, Lapp/flux/phone/CallbackAlarm;->lambda$0(Landroid/content/SharedPreferences;Ljava/lang/Integer;)J

    move-result-wide v0

    return-wide v0
.end method
