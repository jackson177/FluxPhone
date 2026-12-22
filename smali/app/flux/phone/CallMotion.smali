.class Lapp/flux/phone/CallMotion;
.super Ljava/lang/Object;
.source "CallMotion.java"

# interfaces
.implements Landroid/hardware/SensorEventListener;


# instance fields
.field flat:Z

.field lifted:J

.field final manager:Landroid/hardware/SensorManager;

.field near:Z

.field ringing:Landroid/telecom/Call;

.field final service:Lapp/flux/phone/Line;

.field upright:Z


# direct methods
.method constructor <init>(Lapp/flux/phone/Line;)V
    .locals 1

    .line 15
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 16
    iput-object p1, p0, Lapp/flux/phone/CallMotion;->service:Lapp/flux/phone/Line;

    .line 17
    const-class v0, Landroid/hardware/SensorManager;

    invoke-virtual {p1, v0}, Lapp/flux/phone/Line;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/hardware/SensorManager;

    iput-object p1, p0, Lapp/flux/phone/CallMotion;->manager:Landroid/hardware/SensorManager;

    .line 18
    return-void
.end method


# virtual methods
.method public onAccuracyChanged(Landroid/hardware/Sensor;I)V
    .locals 0

    .line 35
    return-void
.end method

.method public onSensorChanged(Landroid/hardware/SensorEvent;)V
    .locals 10

    .line 38
    iget-object v0, p0, Lapp/flux/phone/CallMotion;->ringing:Landroid/telecom/Call;

    .line 39
    if-eqz v0, :cond_7

    invoke-static {}, Lapp/flux/phone/Line;->main()Landroid/telecom/Call;

    move-result-object v1

    if-ne v0, v1, :cond_7

    invoke-static {v0}, Lapp/flux/phone/Line;->state(Landroid/telecom/Call;)I

    move-result v1

    const/4 v2, 0x2

    if-eq v1, v2, :cond_0

    goto/16 :goto_4

    .line 40
    :cond_0
    iget-object v1, p0, Lapp/flux/phone/CallMotion;->service:Lapp/flux/phone/Line;

    const-string v3, "phone"

    const/4 v4, 0x0

    invoke-virtual {v1, v3, v4}, Lapp/flux/phone/Line;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v1

    .line 41
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v5

    .line 42
    iget-object v3, p1, Landroid/hardware/SensorEvent;->sensor:Landroid/hardware/Sensor;

    invoke-virtual {v3}, Landroid/hardware/Sensor;->getType()I

    move-result v3

    const-wide/16 v7, 0x0

    const/4 v9, 0x1

    if-ne v3, v9, :cond_4

    .line 43
    iget-object v0, p1, Landroid/hardware/SensorEvent;->values:[F

    aget v0, v0, v9

    iget-object p1, p1, Landroid/hardware/SensorEvent;->values:[F

    aget p1, p1, v2

    .line 44
    const/high16 v2, 0x40e00000    # 7.0f

    cmpl-float v2, p1, v2

    if-lez v2, :cond_1

    .line 45
    iput-boolean v9, p0, Lapp/flux/phone/CallMotion;->flat:Z

    .line 46
    iput-wide v7, p0, Lapp/flux/phone/CallMotion;->lifted:J

    .line 48
    :cond_1
    const/high16 v2, -0x3f000000    # -8.0f

    cmpg-float v2, p1, v2

    if-gez v2, :cond_2

    iget-boolean v2, p0, Lapp/flux/phone/CallMotion;->flat:Z

    if-eqz v2, :cond_2

    const-string v2, "flip"

    invoke-interface {v1, v2, v4}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    if-eqz v1, :cond_2

    .line 50
    :try_start_0
    iget-object p1, p0, Lapp/flux/phone/CallMotion;->service:Lapp/flux/phone/Line;

    const-class v0, Landroid/telecom/TelecomManager;

    invoke-virtual {p1, v0}, Lapp/flux/phone/Line;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/telecom/TelecomManager;

    invoke-virtual {p1}, Landroid/telecom/TelecomManager;->silenceRinger()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 51
    :catch_0
    move-exception p1

    :goto_0
    nop

    .line 53
    iput-boolean v4, p0, Lapp/flux/phone/CallMotion;->flat:Z

    .line 54
    iput-wide v7, p0, Lapp/flux/phone/CallMotion;->lifted:J

    .line 55
    return-void

    .line 57
    :cond_2
    const/high16 v1, 0x40c00000    # 6.0f

    cmpl-float v0, v0, v1

    if-lez v0, :cond_3

    invoke-static {p1}, Ljava/lang/Math;->abs(F)F

    move-result p1

    cmpg-float p1, p1, v1

    if-gez p1, :cond_3

    goto :goto_1

    :cond_3
    move v9, v4

    :goto_1
    iput-boolean v9, p0, Lapp/flux/phone/CallMotion;->upright:Z

    .line 58
    iget-boolean p1, p0, Lapp/flux/phone/CallMotion;->flat:Z

    if-eqz p1, :cond_6

    iget-boolean p1, p0, Lapp/flux/phone/CallMotion;->upright:Z

    if-eqz p1, :cond_6

    iget-boolean p1, p0, Lapp/flux/phone/CallMotion;->near:Z

    if-nez p1, :cond_6

    .line 59
    iput-wide v5, p0, Lapp/flux/phone/CallMotion;->lifted:J

    .line 60
    iput-boolean v4, p0, Lapp/flux/phone/CallMotion;->flat:Z

    .line 62
    goto :goto_3

    .line 63
    :cond_4
    iget-object v2, p1, Landroid/hardware/SensorEvent;->values:[F

    aget v2, v2, v4

    iget-object p1, p1, Landroid/hardware/SensorEvent;->sensor:Landroid/hardware/Sensor;

    invoke-virtual {p1}, Landroid/hardware/Sensor;->getMaximumRange()F

    move-result p1

    const/high16 v3, 0x40a00000    # 5.0f

    invoke-static {v3, p1}, Ljava/lang/Math;->min(FF)F

    move-result p1

    cmpg-float p1, v2, p1

    if-gez p1, :cond_5

    move p1, v9

    goto :goto_2

    :cond_5
    move p1, v4

    :goto_2
    iput-boolean p1, p0, Lapp/flux/phone/CallMotion;->near:Z

    .line 64
    iget-boolean p1, p0, Lapp/flux/phone/CallMotion;->near:Z

    if-eqz p1, :cond_6

    .line 65
    iget-boolean p1, p0, Lapp/flux/phone/CallMotion;->upright:Z

    if-eqz p1, :cond_6

    .line 66
    iget-wide v2, p0, Lapp/flux/phone/CallMotion;->lifted:J

    cmp-long p1, v2, v7

    if-lez p1, :cond_6

    .line 67
    iget-wide v2, p0, Lapp/flux/phone/CallMotion;->lifted:J

    sub-long/2addr v5, v2

    const-wide/16 v2, 0xa28

    cmp-long p1, v5, v2

    if-gez p1, :cond_6

    .line 68
    const-string p1, "lift"

    invoke-interface {v1, p1, v4}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p1

    if-eqz p1, :cond_6

    .line 69
    sget-object p1, Lapp/flux/phone/Line;->lines:Ljava/util/ArrayList;

    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result p1

    if-ne p1, v9, :cond_6

    .line 70
    iput-wide v7, p0, Lapp/flux/phone/CallMotion;->lifted:J

    .line 71
    invoke-virtual {v0, v4}, Landroid/telecom/Call;->answer(I)V

    .line 74
    :cond_6
    :goto_3
    return-void

    .line 39
    :cond_7
    :goto_4
    return-void
.end method

.method watch(Landroid/telecom/Call;)V
    .locals 4

    .line 21
    iget-object v0, p0, Lapp/flux/phone/CallMotion;->ringing:Landroid/telecom/Call;

    if-ne v0, p1, :cond_0

    return-void

    .line 22
    :cond_0
    iget-object v0, p0, Lapp/flux/phone/CallMotion;->manager:Landroid/hardware/SensorManager;

    invoke-virtual {v0, p0}, Landroid/hardware/SensorManager;->unregisterListener(Landroid/hardware/SensorEventListener;)V

    .line 23
    iput-object p1, p0, Lapp/flux/phone/CallMotion;->ringing:Landroid/telecom/Call;

    .line 24
    const/4 v0, 0x0

    iput-boolean v0, p0, Lapp/flux/phone/CallMotion;->near:Z

    iput-boolean v0, p0, Lapp/flux/phone/CallMotion;->flat:Z

    iput-boolean v0, p0, Lapp/flux/phone/CallMotion;->upright:Z

    .line 25
    const-wide/16 v1, 0x0

    iput-wide v1, p0, Lapp/flux/phone/CallMotion;->lifted:J

    .line 26
    if-nez p1, :cond_1

    return-void

    .line 27
    :cond_1
    iget-object p1, p0, Lapp/flux/phone/CallMotion;->service:Lapp/flux/phone/Line;

    const-string v1, "phone"

    invoke-virtual {p1, v1, v0}, Lapp/flux/phone/Line;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p1

    .line 28
    const-string v1, "flip"

    invoke-interface {p1, v1, v0}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    if-nez v1, :cond_2

    const-string v1, "lift"

    invoke-interface {p1, v1, v0}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p1

    if-nez p1, :cond_2

    return-void

    .line 29
    :cond_2
    const/16 p1, 0x8

    const/4 v1, 0x1

    filled-new-array {v1, p1}, [I

    move-result-object p1

    :goto_0
    const/4 v1, 0x2

    if-lt v0, v1, :cond_3

    .line 33
    return-void

    .line 29
    :cond_3
    aget v2, p1, v0

    .line 30
    iget-object v3, p0, Lapp/flux/phone/CallMotion;->manager:Landroid/hardware/SensorManager;

    invoke-virtual {v3, v2}, Landroid/hardware/SensorManager;->getDefaultSensor(I)Landroid/hardware/Sensor;

    move-result-object v2

    .line 31
    if-eqz v2, :cond_4

    iget-object v3, p0, Lapp/flux/phone/CallMotion;->manager:Landroid/hardware/SensorManager;

    invoke-virtual {v3, p0, v2, v1}, Landroid/hardware/SensorManager;->registerListener(Landroid/hardware/SensorEventListener;Landroid/hardware/Sensor;I)Z

    .line 29
    :cond_4
    add-int/lit8 v0, v0, 0x1

    goto :goto_0
.end method
