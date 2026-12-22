.class final Lapp/flux/phone/AudioTools;
.super Ljava/lang/Object;
.source "AudioTools.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lapp/flux/phone/AudioTools$Transcript;,
        Lapp/flux/phone/AudioTools$Wave;
    }
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .line 13
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static decode(Ljava/io/File;Ljava/io/OutputStream;Landroid/view/View;)[F
    .locals 20
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 39
    move-object/from16 v0, p1

    new-instance v1, Landroid/media/MediaExtractor;

    invoke-direct {v1}, Landroid/media/MediaExtractor;-><init>()V

    .line 40
    nop

    .line 42
    const/4 v2, 0x0

    :try_start_0
    invoke-virtual/range {p0 .. p0}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Landroid/media/MediaExtractor;->setDataSource(Ljava/lang/String;)V

    .line 43
    const/4 v3, 0x0

    invoke-virtual {v1, v3}, Landroid/media/MediaExtractor;->selectTrack(I)V

    .line 44
    invoke-virtual {v1, v3}, Landroid/media/MediaExtractor;->getTrackFormat(I)Landroid/media/MediaFormat;

    move-result-object v4

    .line 45
    const-string v5, "durationUs"

    invoke-virtual {v4, v5}, Landroid/media/MediaFormat;->getLong(Ljava/lang/String;)J

    move-result-wide v5

    const-wide/16 v7, 0x1

    invoke-static {v7, v8, v5, v6}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v5

    .line 46
    const-string v7, "sample-rate"

    invoke-virtual {v4, v7}, Landroid/media/MediaFormat;->getInteger(Ljava/lang/String;)I

    .line 47
    const-string v7, "mime"

    invoke-virtual {v4, v7}, Landroid/media/MediaFormat;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-static {v7}, Landroid/media/MediaCodec;->createDecoderByType(Ljava/lang/String;)Landroid/media/MediaCodec;

    move-result-object v7
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 48
    :try_start_1
    invoke-virtual {v7, v4, v2, v2, v3}, Landroid/media/MediaCodec;->configure(Landroid/media/MediaFormat;Landroid/view/Surface;Landroid/media/MediaCrypto;I)V

    .line 49
    invoke-virtual {v7}, Landroid/media/MediaCodec;->start()V

    .line 50
    new-instance v2, Landroid/media/MediaCodec$BufferInfo;

    invoke-direct {v2}, Landroid/media/MediaCodec$BufferInfo;-><init>()V

    .line 51
    nop

    .line 52
    const/16 v4, 0x54

    new-array v15, v4, [F

    .line 53
    nop

    .line 54
    move v8, v3

    move/from16 v16, v8

    :goto_0
    add-int/lit8 v17, v8, 0x1

    const/16 v9, 0x1f4

    if-ge v8, v9, :cond_c

    .line 55
    if-eqz p2, :cond_1

    invoke-virtual/range {p2 .. p2}, Landroid/view/View;->isAttachedToWindow()Z

    move-result v8

    if-eqz v8, :cond_0

    goto :goto_1

    :cond_0
    new-instance v0, Ljava/lang/InterruptedException;

    invoke-direct {v0}, Ljava/lang/InterruptedException;-><init>()V

    throw v0

    .line 56
    :cond_1
    :goto_1
    const-wide/16 v12, 0x1388

    if-nez v16, :cond_4

    .line 57
    invoke-virtual {v7, v12, v13}, Landroid/media/MediaCodec;->dequeueInputBuffer(J)I

    move-result v9

    .line 58
    if-ltz v9, :cond_3

    .line 59
    invoke-virtual {v7, v9}, Landroid/media/MediaCodec;->getInputBuffer(I)Ljava/nio/ByteBuffer;

    move-result-object v8

    .line 60
    invoke-virtual {v8}, Ljava/nio/ByteBuffer;->clear()Ljava/nio/Buffer;

    .line 61
    invoke-virtual {v1, v8, v3}, Landroid/media/MediaExtractor;->readSampleData(Ljava/nio/ByteBuffer;I)I

    move-result v11

    .line 62
    if-gez v11, :cond_2

    .line 63
    const-wide/16 v18, 0x0

    const/4 v14, 0x4

    const/4 v10, 0x0

    const/4 v11, 0x0

    move-object v8, v7

    move-wide v3, v12

    move-wide/from16 v12, v18

    invoke-virtual/range {v8 .. v14}, Landroid/media/MediaCodec;->queueInputBuffer(IIIJI)V

    .line 64
    nop

    .line 65
    const/16 v16, 0x1

    goto :goto_2

    .line 66
    :cond_2
    move-wide v3, v12

    invoke-virtual {v1}, Landroid/media/MediaExtractor;->getSampleTime()J

    move-result-wide v12

    const/4 v14, 0x0

    const/4 v10, 0x0

    move-object v8, v7

    invoke-virtual/range {v8 .. v14}, Landroid/media/MediaCodec;->queueInputBuffer(IIIJI)V

    .line 67
    invoke-virtual {v1}, Landroid/media/MediaExtractor;->advance()Z

    goto :goto_2

    .line 58
    :cond_3
    move-wide v3, v12

    goto :goto_2

    .line 56
    :cond_4
    move-wide v3, v12

    .line 71
    :goto_2
    invoke-virtual {v7, v2, v3, v4}, Landroid/media/MediaCodec;->dequeueOutputBuffer(Landroid/media/MediaCodec$BufferInfo;J)I

    move-result v3

    .line 72
    if-gez v3, :cond_5

    move/from16 v8, v17

    const/4 v3, 0x0

    const/16 v4, 0x54

    goto :goto_0

    .line 73
    :cond_5
    nop

    .line 74
    iget v4, v2, Landroid/media/MediaCodec$BufferInfo;->size:I

    if-lez v4, :cond_8

    .line 75
    invoke-virtual {v7, v3}, Landroid/media/MediaCodec;->getOutputBuffer(I)Ljava/nio/ByteBuffer;

    move-result-object v4

    sget-object v8, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    invoke-virtual {v4, v8}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    move-result-object v4

    .line 76
    iget v8, v2, Landroid/media/MediaCodec$BufferInfo;->offset:I

    invoke-virtual {v4, v8}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    .line 77
    iget v8, v2, Landroid/media/MediaCodec$BufferInfo;->offset:I

    iget v9, v2, Landroid/media/MediaCodec$BufferInfo;->size:I

    add-int/2addr v8, v9

    invoke-virtual {v4, v8}, Ljava/nio/ByteBuffer;->limit(I)Ljava/nio/Buffer;

    .line 78
    if-eqz v0, :cond_6

    .line 79
    iget v8, v2, Landroid/media/MediaCodec$BufferInfo;->size:I

    new-array v8, v8, [B

    .line 80
    invoke-virtual {v4, v8}, Ljava/nio/ByteBuffer;->get([B)Ljava/nio/ByteBuffer;

    .line 81
    invoke-virtual {v0, v8}, Ljava/io/OutputStream;->write([B)V

    .line 82
    goto :goto_4

    .line 86
    :cond_6
    const/16 v8, 0x53

    int-to-long v8, v8

    .line 87
    iget-wide v10, v2, Landroid/media/MediaCodec$BufferInfo;->presentationTimeUs:J

    const/16 v12, 0x54

    int-to-long v13, v12

    mul-long/2addr v10, v13

    div-long/2addr v10, v5

    const-wide/16 v12, 0x0

    invoke-static {v12, v13, v10, v11}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v10

    .line 85
    invoke-static {v8, v9, v10, v11}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v8

    long-to-int v8, v8

    .line 83
    nop

    .line 88
    nop

    :goto_3
    invoke-virtual {v4}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v9

    const/4 v10, 0x2

    if-ge v9, v10, :cond_7

    goto :goto_4

    .line 89
    :cond_7
    aget v9, v15, v8

    invoke-virtual {v4}, Ljava/nio/ByteBuffer;->getShort()S

    move-result v10

    invoke-static {v10}, Ljava/lang/Math;->abs(I)I

    move-result v10

    int-to-float v10, v10

    invoke-static {v9, v10}, Ljava/lang/Math;->max(FF)F

    move-result v9

    aput v9, v15, v8

    goto :goto_3

    .line 92
    :cond_8
    :goto_4
    const/4 v4, 0x0

    invoke-virtual {v7, v3, v4}, Landroid/media/MediaCodec;->releaseOutputBuffer(IZ)V

    .line 93
    iget v3, v2, Landroid/media/MediaCodec$BufferInfo;->flags:I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    and-int/lit8 v3, v3, 0x4

    if-eqz v3, :cond_b

    .line 94
    move v3, v4

    :goto_5
    const/16 v8, 0x54

    if-lt v3, v8, :cond_a

    .line 95
    nop

    .line 100
    invoke-virtual {v1}, Landroid/media/MediaExtractor;->release()V

    .line 101
    if-eqz v7, :cond_9

    invoke-virtual {v7}, Landroid/media/MediaCodec;->release()V

    .line 95
    :cond_9
    return-object v15

    .line 94
    :cond_a
    :try_start_2
    aget v0, v15, v3

    const/high16 v2, 0x47000000    # 32768.0f

    div-float/2addr v0, v2

    float-to-double v4, v0

    invoke-static {v4, v5}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v4

    double-to-float v0, v4

    aput v0, v15, v3

    add-int/lit8 v3, v3, 0x1

    goto :goto_5

    .line 93
    :cond_b
    const/16 v8, 0x54

    move v3, v4

    move v4, v8

    move v8, v3

    goto/16 :goto_0

    .line 98
    :cond_c
    new-instance v0, Ljava/io/IOException;

    invoke-direct {v0}, Ljava/io/IOException;-><init>()V

    throw v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 99
    :catchall_0
    move-exception v0

    move-object v2, v7

    goto :goto_6

    :catchall_1
    move-exception v0

    .line 100
    :goto_6
    invoke-virtual {v1}, Landroid/media/MediaExtractor;->release()V

    .line 101
    if-eqz v2, :cond_d

    invoke-virtual {v2}, Landroid/media/MediaCodec;->release()V

    .line 102
    :cond_d
    throw v0
.end method

.method static inspect(Landroid/content/Context;Ljava/io/File;)V
    .locals 2

    .line 106
    sget-object v0, Lapp/flux/phone/Base;->pool:Ljava/util/concurrent/ExecutorService;

    .line 107
    new-instance v1, Lapp/flux/phone/AudioTools$$ExternalSyntheticLambda0;

    invoke-direct {v1, p1, p0}, Lapp/flux/phone/AudioTools$$ExternalSyntheticLambda0;-><init>(Ljava/io/File;Landroid/content/Context;)V

    .line 106
    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 120
    return-void
.end method

.method static synthetic lambda$0(Ljava/io/File;Landroid/content/Context;)V
    .locals 5

    .line 108
    nop

    .line 110
    nop

    .line 111
    const/4 v0, 0x0

    const/4 v1, 0x0

    :try_start_0
    invoke-static {p0, v1, v1}, Lapp/flux/phone/AudioTools;->decode(Ljava/io/File;Ljava/io/OutputStream;Landroid/view/View;)[F

    move-result-object p0

    array-length v1, p0

    const/4 v2, 0x0

    move v3, v0

    :goto_0
    if-lt v3, v1, :cond_1

    .line 113
    const p0, 0x3d23d70a    # 0.04f

    cmpg-float p0, v2, p0

    if-gez p0, :cond_0

    .line 114
    const-string p0, "Very low signal. Check the recording source."

    goto :goto_1

    .line 115
    :cond_0
    const-string p0, "Audio signal detected. Check both voices on playback."

    .line 112
    :goto_1
    nop

    .line 116
    goto :goto_2

    .line 111
    :cond_1
    aget v4, p0, v3

    invoke-static {v2, v4}, Ljava/lang/Math;->max(FF)F

    move-result v2
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 116
    :catch_0
    move-exception p0

    const-string p0, "Recording could not be decoded"

    .line 118
    :goto_2
    const-string v1, "phone"

    invoke-virtual {p1, v1, v0}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    const-string v0, "lastCapture"

    invoke-interface {p1, v0, p0}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 119
    return-void
.end method
