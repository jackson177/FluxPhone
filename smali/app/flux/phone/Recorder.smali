.class final Lapp/flux/phone/Recorder;
.super Ljava/lang/Object;
.source "Recorder.java"


# static fields
.field static final CAPTURE:Ljava/lang/String; = "android.permission.CAPTURE_AUDIO_OUTPUT"


# instance fields
.field private key:Ljava/lang/String;

.field private label:Ljava/lang/String;

.field private marks:Ljava/lang/String;

.field private owner:Landroid/telecom/Call;

.field startTime:J

.field private temp:Ljava/io/File;

.field private writer:Landroid/media/MediaRecorder;


# direct methods
.method constructor <init>()V
    .locals 0

    .line 10
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static library(Landroid/content/Context;)Ljava/io/File;
    .locals 2

    .line 23
    new-instance v0, Ljava/io/File;

    invoke-virtual {p0}, Landroid/content/Context;->getNoBackupFilesDir()Ljava/io/File;

    move-result-object p0

    const-string v1, "calls"

    invoke-direct {v0, p0, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    return-object v0
.end method


# virtual methods
.method active()Z
    .locals 1

    .line 27
    iget-object v0, p0, Lapp/flux/phone/Recorder;->writer:Landroid/media/MediaRecorder;

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method synthetic lambda$0$app-flux-phone-Recorder(Lapp/flux/phone/Live;Landroid/media/MediaRecorder;II)V
    .locals 0

    .line 62
    iget-object p3, p0, Lapp/flux/phone/Recorder;->writer:Landroid/media/MediaRecorder;

    if-ne p3, p2, :cond_0

    .line 63
    invoke-virtual {p0, p1}, Lapp/flux/phone/Recorder;->stop(Landroid/content/Context;)V

    .line 64
    sget-object p1, Lapp/flux/phone/Line;->ui:Lapp/flux/phone/Live;

    if-eqz p1, :cond_0

    sget-object p1, Lapp/flux/phone/Line;->ui:Lapp/flux/phone/Live;

    invoke-virtual {p1}, Lapp/flux/phone/Live;->recordChanged()V

    .line 66
    :cond_0
    return-void
.end method

.method mark()V
    .locals 6

    .line 19
    iget-object v0, p0, Lapp/flux/phone/Recorder;->marks:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v2

    iget-wide v4, p0, Lapp/flux/phone/Recorder;->startTime:J

    sub-long/2addr v2, v4

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ","

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lapp/flux/phone/Recorder;->marks:Ljava/lang/String;

    .line 20
    return-void
.end method

.method owns(Landroid/telecom/Call;)Z
    .locals 1

    .line 31
    invoke-virtual {p0}, Lapp/flux/phone/Recorder;->active()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lapp/flux/phone/Recorder;->owner:Landroid/telecom/Call;

    if-ne p1, v0, :cond_0

    const/4 p1, 0x1

    return p1

    :cond_0
    const/4 p1, 0x0

    return p1
.end method

.method start(Lapp/flux/phone/Live;Landroid/telecom/Call;)Z
    .locals 8

    .line 35
    invoke-virtual {p0}, Lapp/flux/phone/Recorder;->active()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_b

    .line 36
    invoke-static {}, Lapp/flux/phone/Line;->main()Landroid/telecom/Call;

    move-result-object v0

    if-ne v0, p2, :cond_b

    .line 37
    invoke-static {p2}, Lapp/flux/phone/Line;->state(Landroid/telecom/Call;)I

    move-result v0

    const/4 v2, 0x4

    if-ne v0, v2, :cond_b

    .line 38
    sget-object v0, Lapp/flux/phone/Line;->lines:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    const/4 v3, 0x1

    if-eq v0, v3, :cond_0

    goto/16 :goto_7

    .line 39
    :cond_0
    const-string v0, "android.permission.CAPTURE_AUDIO_OUTPUT"

    invoke-virtual {p1, v0}, Lapp/flux/phone/Live;->ok(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_a

    const-string v0, "android.permission.RECORD_AUDIO"

    invoke-virtual {p1, v0}, Lapp/flux/phone/Live;->ok(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_1

    goto/16 :goto_6

    .line 40
    :cond_1
    invoke-static {p1}, Lapp/flux/phone/Recorder;->library(Landroid/content/Context;)Ljava/io/File;

    move-result-object v0

    .line 41
    invoke-virtual {v0}, Ljava/io/File;->isDirectory()Z

    move-result v4

    if-nez v4, :cond_2

    invoke-virtual {v0}, Ljava/io/File;->mkdirs()Z

    move-result v4

    if-nez v4, :cond_2

    return v1

    .line 42
    :cond_2
    nop

    .line 44
    const/4 v4, 0x0

    :try_start_0
    const-string v5, "pending-"

    const-string v6, ".part"

    invoke-static {v5, v6, v0}, Ljava/io/File;->createTempFile(Ljava/lang/String;Ljava/lang/String;Ljava/io/File;)Ljava/io/File;

    move-result-object v0

    iput-object v0, p0, Lapp/flux/phone/Recorder;->temp:Ljava/io/File;

    .line 45
    new-instance v0, Landroid/media/MediaRecorder;

    invoke-virtual {p1}, Lapp/flux/phone/Live;->getApplicationContext()Landroid/content/Context;

    move-result-object v5

    invoke-direct {v0, v5}, Landroid/media/MediaRecorder;-><init>(Landroid/content/Context;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_1

    .line 46
    :try_start_1
    iget-object v5, p1, Lapp/flux/phone/Live;->prefs:Landroid/content/SharedPreferences;

    const-string v6, "captureSource"

    invoke-interface {v5, v6, v1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v5

    .line 47
    nop

    .line 48
    const/4 v6, 0x3

    const/4 v7, 0x2

    if-ne v5, v3, :cond_3

    .line 49
    move v2, v7

    goto :goto_0

    .line 50
    :cond_3
    if-ne v5, v7, :cond_4

    .line 51
    move v2, v6

    goto :goto_0

    .line 52
    :cond_4
    nop

    .line 47
    :goto_0
    invoke-virtual {v0, v2}, Landroid/media/MediaRecorder;->setAudioSource(I)V

    .line 53
    invoke-virtual {v0, v7}, Landroid/media/MediaRecorder;->setOutputFormat(I)V

    .line 54
    invoke-virtual {v0, v6}, Landroid/media/MediaRecorder;->setAudioEncoder(I)V

    .line 55
    invoke-virtual {v0, v3}, Landroid/media/MediaRecorder;->setAudioChannels(I)V

    .line 56
    iget-object v2, p1, Lapp/flux/phone/Live;->prefs:Landroid/content/SharedPreferences;

    const-string v5, "quality"

    invoke-interface {v2, v5, v1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v2

    .line 57
    const/16 v5, 0x7d00

    if-ne v2, v7, :cond_5

    move v6, v5

    goto :goto_1

    :cond_5
    const/16 v6, 0x3e80

    :goto_1
    invoke-virtual {v0, v6}, Landroid/media/MediaRecorder;->setAudioSamplingRate(I)V

    .line 58
    if-ne v2, v3, :cond_6

    goto :goto_2

    :cond_6
    if-ne v2, v7, :cond_7

    const v5, 0x17700

    goto :goto_2

    :cond_7
    const v5, 0xfa00

    :goto_2
    invoke-virtual {v0, v5}, Landroid/media/MediaRecorder;->setAudioEncodingBitRate(I)V

    .line 59
    iget-object v2, p0, Lapp/flux/phone/Recorder;->temp:Ljava/io/File;

    invoke-virtual {v0, v2}, Landroid/media/MediaRecorder;->setOutputFile(Ljava/io/File;)V

    .line 60
    nop

    .line 61
    new-instance v2, Lapp/flux/phone/Recorder$$ExternalSyntheticLambda0;

    invoke-direct {v2, p0, p1}, Lapp/flux/phone/Recorder$$ExternalSyntheticLambda0;-><init>(Lapp/flux/phone/Recorder;Lapp/flux/phone/Live;)V

    .line 60
    invoke-virtual {v0, v2}, Landroid/media/MediaRecorder;->setOnErrorListener(Landroid/media/MediaRecorder$OnErrorListener;)V

    .line 67
    invoke-static {p2}, Lapp/flux/phone/Line;->name(Landroid/telecom/Call;)Ljava/lang/String;

    move-result-object v2

    iput-object v2, p0, Lapp/flux/phone/Recorder;->label:Ljava/lang/String;

    .line 68
    invoke-static {p2}, Lapp/flux/phone/Line;->number(Landroid/telecom/Call;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1, v2}, Lapp/flux/phone/Live;->phoneKey(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lapp/flux/phone/Recorder;->key:Ljava/lang/String;

    .line 69
    const-string p1, ""

    iput-object p1, p0, Lapp/flux/phone/Recorder;->marks:Ljava/lang/String;

    .line 70
    invoke-virtual {v0}, Landroid/media/MediaRecorder;->prepare()V

    .line 71
    invoke-virtual {v0}, Landroid/media/MediaRecorder;->start()V

    .line 72
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v5

    iput-wide v5, p0, Lapp/flux/phone/Recorder;->startTime:J

    .line 73
    iput-object v0, p0, Lapp/flux/phone/Recorder;->writer:Landroid/media/MediaRecorder;

    .line 74
    iput-object p2, p0, Lapp/flux/phone/Recorder;->owner:Landroid/telecom/Call;
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_0
    .catch Ljava/lang/RuntimeException; {:try_start_1 .. :try_end_1} :catch_0

    .line 76
    return v3

    .line 77
    :catch_0
    move-exception p1

    goto :goto_3

    :catch_1
    move-exception p1

    move-object v0, v4

    .line 78
    :goto_3
    if-eqz v0, :cond_8

    .line 80
    :try_start_2
    invoke-virtual {v0}, Landroid/media/MediaRecorder;->release()V
    :try_end_2
    .catch Ljava/lang/RuntimeException; {:try_start_2 .. :try_end_2} :catch_2

    .line 81
    :goto_4
    goto :goto_5

    :catch_2
    move-exception p1

    goto :goto_4

    .line 83
    :cond_8
    :goto_5
    iget-object p1, p0, Lapp/flux/phone/Recorder;->temp:Ljava/io/File;

    if-eqz p1, :cond_9

    iget-object p1, p0, Lapp/flux/phone/Recorder;->temp:Ljava/io/File;

    invoke-virtual {p1}, Ljava/io/File;->delete()Z

    .line 84
    :cond_9
    iput-object v4, p0, Lapp/flux/phone/Recorder;->temp:Ljava/io/File;

    .line 85
    return v1

    .line 39
    :cond_a
    :goto_6
    return v1

    .line 38
    :cond_b
    :goto_7
    return v1
.end method

.method stop(Landroid/content/Context;)V
    .locals 11

    .line 90
    invoke-virtual {p0}, Lapp/flux/phone/Recorder;->active()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 91
    :cond_0
    iget-object v0, p0, Lapp/flux/phone/Recorder;->writer:Landroid/media/MediaRecorder;

    .line 92
    iget-object v1, p0, Lapp/flux/phone/Recorder;->temp:Ljava/io/File;

    .line 93
    const/4 v2, 0x0

    iput-object v2, p0, Lapp/flux/phone/Recorder;->writer:Landroid/media/MediaRecorder;

    .line 94
    iput-object v2, p0, Lapp/flux/phone/Recorder;->owner:Landroid/telecom/Call;

    .line 95
    iput-object v2, p0, Lapp/flux/phone/Recorder;->temp:Ljava/io/File;

    .line 96
    nop

    .line 98
    const/4 v3, 0x1

    const/4 v4, 0x0

    :try_start_0
    invoke-virtual {v0}, Landroid/media/MediaRecorder;->stop()V

    .line 99
    invoke-virtual {v1}, Ljava/io/File;->length()J

    move-result-wide v5
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_2
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const-wide/16 v7, 0x0

    cmp-long v5, v5, v7

    if-lez v5, :cond_1

    move v5, v3

    goto :goto_0

    :cond_1
    move v5, v4

    .line 100
    :goto_0
    nop

    .line 103
    :try_start_1
    invoke-virtual {v0}, Landroid/media/MediaRecorder;->release()V
    :try_end_1
    .catch Ljava/lang/RuntimeException; {:try_start_1 .. :try_end_1} :catch_0

    .line 104
    :goto_1
    goto :goto_6

    :catch_0
    move-exception v0

    goto :goto_1

    .line 101
    :catchall_0
    move-exception p1

    .line 103
    :try_start_2
    invoke-virtual {v0}, Landroid/media/MediaRecorder;->release()V
    :try_end_2
    .catch Ljava/lang/RuntimeException; {:try_start_2 .. :try_end_2} :catch_1

    .line 104
    :goto_2
    goto :goto_3

    :catch_1
    move-exception v0

    goto :goto_2

    .line 106
    :goto_3
    throw p1

    .line 100
    :catch_2
    move-exception v5

    .line 103
    :try_start_3
    invoke-virtual {v0}, Landroid/media/MediaRecorder;->release()V
    :try_end_3
    .catch Ljava/lang/RuntimeException; {:try_start_3 .. :try_end_3} :catch_3

    .line 104
    :goto_4
    goto :goto_5

    :catch_3
    move-exception v0

    goto :goto_4

    .line 108
    :goto_5
    move v5, v4

    :goto_6
    new-instance v0, Ljava/io/File;

    .line 109
    invoke-static {p1}, Lapp/flux/phone/Recorder;->library(Landroid/content/Context;)Ljava/io/File;

    move-result-object v6

    .line 110
    new-instance v7, Ljava/lang/StringBuilder;

    new-instance v8, Ljava/text/SimpleDateFormat;

    const-string v9, "yyyy-MM-dd HH-mm-ss-SSS"

    sget-object v10, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-direct {v8, v9, v10}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    new-instance v9, Ljava/util/Date;

    invoke-direct {v9}, Ljava/util/Date;-><init>()V

    invoke-virtual {v8, v9}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v8

    invoke-static {v8}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v8

    invoke-direct {v7, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v8, ".m4a"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    .line 108
    invoke-direct {v0, v6, v7}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 107
    nop

    .line 111
    if-eqz v5, :cond_2

    invoke-virtual {v1, v0}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    move-result v5

    if-eqz v5, :cond_2

    goto :goto_7

    :cond_2
    move v3, v4

    .line 112
    :goto_7
    const-string v5, "phone"

    if-eqz v3, :cond_3

    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v6

    invoke-static {v6, v0}, Lapp/flux/phone/AudioTools;->inspect(Landroid/content/Context;Ljava/io/File;)V

    goto :goto_8

    .line 114
    :cond_3
    nop

    .line 115
    invoke-virtual {p1, v5, v4}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v6

    .line 116
    invoke-interface {v6}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v6

    .line 117
    const-string v7, "lastCapture"

    const-string v8, "Could not save the recording"

    invoke-interface {v6, v7, v8}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v6

    .line 118
    invoke-interface {v6}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 119
    :goto_8
    if-nez v3, :cond_4

    invoke-virtual {v1}, Ljava/io/File;->delete()Z

    goto :goto_9

    .line 121
    :cond_4
    nop

    .line 122
    invoke-virtual {p1, v5, v4}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v1

    .line 123
    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    .line 124
    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "marks."

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    iget-object v6, p0, Lapp/flux/phone/Recorder;->marks:Ljava/lang/String;

    invoke-interface {v1, v5, v6}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    .line 125
    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "sourceName."

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    iget-object v6, p0, Lapp/flux/phone/Recorder;->label:Ljava/lang/String;

    invoke-interface {v1, v5, v6}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    .line 126
    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "clipKey."

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    iget-object v6, p0, Lapp/flux/phone/Recorder;->key:Ljava/lang/String;

    invoke-interface {v1, v5, v6}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    .line 127
    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "clipLabel."

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iget-object v5, p0, Lapp/flux/phone/Recorder;->label:Ljava/lang/String;

    invoke-interface {v1, v0, v5}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    .line 128
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 129
    :goto_9
    iput-object v2, p0, Lapp/flux/phone/Recorder;->label:Ljava/lang/String;

    .line 131
    nop

    .line 132
    if-eqz v3, :cond_5

    const-string v0, "Saved in Call recordings"

    goto :goto_a

    :cond_5
    const-string v0, "Recording stopped without a usable file"

    .line 133
    :goto_a
    nop

    .line 130
    invoke-static {p1, v0, v4}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    .line 134
    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 135
    return-void
.end method
