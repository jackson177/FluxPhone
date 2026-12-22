.class final Lapp/flux/phone/CaptionSession;
.super Ljava/lang/Object;
.source "CaptionSession.java"

# interfaces
.implements Landroid/speech/RecognitionListener;


# instance fields
.field final alert:Landroid/widget/TextView;

.field final ar:Z

.field final call:Landroid/telecom/Call;

.field engine:Landroid/speech/SpeechRecognizer;

.field mic:Landroid/media/AudioRecord;

.field final mode:I

.field n:I

.field final p:Lapp/flux/phone/Base;

.field final panel:Lapp/flux/phone/FluxAI;

.field final partial:Landroid/widget/TextView;

.field read:Landroid/os/ParcelFileDescriptor;

.field recent:Ljava/lang/String;

.field rows:Ljava/util/ArrayDeque;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayDeque<",
            "Landroid/widget/TextView;",
            ">;"
        }
    .end annotation
.end field

.field final status:Landroid/widget/TextView;

.field volatile stopped:Z

.field write:Landroid/os/ParcelFileDescriptor;


# direct methods
.method constructor <init>(Lapp/flux/phone/FluxAI;Landroid/telecom/Call;I)V
    .locals 2

    .line 27
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 23
    const-string v0, ""

    iput-object v0, p0, Lapp/flux/phone/CaptionSession;->recent:Ljava/lang/String;

    .line 25
    new-instance v1, Ljava/util/ArrayDeque;

    invoke-direct {v1}, Ljava/util/ArrayDeque;-><init>()V

    iput-object v1, p0, Lapp/flux/phone/CaptionSession;->rows:Ljava/util/ArrayDeque;

    .line 28
    iput-object p1, p0, Lapp/flux/phone/CaptionSession;->panel:Lapp/flux/phone/FluxAI;

    .line 29
    iget-object v1, p1, Lapp/flux/phone/FluxAI;->p:Lapp/flux/phone/Base;

    iput-object v1, p0, Lapp/flux/phone/CaptionSession;->p:Lapp/flux/phone/Base;

    .line 30
    iput-object p2, p0, Lapp/flux/phone/CaptionSession;->call:Landroid/telecom/Call;

    .line 31
    iput p3, p0, Lapp/flux/phone/CaptionSession;->mode:I

    .line 32
    invoke-virtual {p1}, Lapp/flux/phone/FluxAI;->ar()Z

    move-result p1

    iput-boolean p1, p0, Lapp/flux/phone/CaptionSession;->ar:Z

    .line 33
    iget-object p1, p0, Lapp/flux/phone/CaptionSession;->panel:Lapp/flux/phone/FluxAI;

    const-string p2, "Starting speech engine\u2026"

    invoke-virtual {p1, p2}, Lapp/flux/phone/FluxAI;->text(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object p1

    iput-object p1, p0, Lapp/flux/phone/CaptionSession;->status:Landroid/widget/TextView;

    .line 34
    iget-object p1, p0, Lapp/flux/phone/CaptionSession;->panel:Lapp/flux/phone/FluxAI;

    invoke-virtual {p1, v0}, Lapp/flux/phone/FluxAI;->text(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object p1

    iput-object p1, p0, Lapp/flux/phone/CaptionSession;->alert:Landroid/widget/TextView;

    .line 35
    iget-object p1, p0, Lapp/flux/phone/CaptionSession;->alert:Landroid/widget/TextView;

    iget-object p2, p0, Lapp/flux/phone/CaptionSession;->p:Lapp/flux/phone/Base;

    iget p2, p2, Lapp/flux/phone/Base;->RED:I

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 36
    iget-object p1, p0, Lapp/flux/phone/CaptionSession;->alert:Landroid/widget/TextView;

    const/16 p2, 0x8

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setVisibility(I)V

    .line 37
    iget-object p1, p0, Lapp/flux/phone/CaptionSession;->panel:Lapp/flux/phone/FluxAI;

    invoke-virtual {p1, v0}, Lapp/flux/phone/FluxAI;->text(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object p1

    iput-object p1, p0, Lapp/flux/phone/CaptionSession;->partial:Landroid/widget/TextView;

    .line 38
    iget-object p1, p0, Lapp/flux/phone/CaptionSession;->partial:Landroid/widget/TextView;

    iget-object p2, p0, Lapp/flux/phone/CaptionSession;->p:Lapp/flux/phone/Base;

    iget p2, p2, Lapp/flux/phone/Base;->FG:I

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 39
    return-void
.end method


# virtual methods
.method accept(Landroid/os/Bundle;Z)V
    .locals 4

    .line 153
    invoke-virtual {p0}, Lapp/flux/phone/CaptionSession;->valid()Z

    move-result v0

    if-nez v0, :cond_0

    .line 154
    invoke-virtual {p0}, Lapp/flux/phone/CaptionSession;->stop()V

    .line 155
    return-void

    .line 157
    :cond_0
    const-string v0, "results_recognition"

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getStringArrayList(Ljava/lang/String;)Ljava/util/ArrayList;

    move-result-object p1

    .line 158
    if-eqz p1, :cond_b

    invoke-virtual {p1}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_1

    goto/16 :goto_2

    .line 159
    :cond_1
    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    .line 160
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_2

    return-void

    .line 161
    :cond_2
    iget-object v1, p0, Lapp/flux/phone/CaptionSession;->status:Landroid/widget/TextView;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Listening  \u00b7  "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v3, p0, Lapp/flux/phone/CaptionSession;->panel:Lapp/flux/phone/FluxAI;

    invoke-virtual {v3}, Lapp/flux/phone/FluxAI;->language()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 162
    iget-object v1, p0, Lapp/flux/phone/CaptionSession;->p:Lapp/flux/phone/Base;

    iget-object v1, v1, Lapp/flux/phone/Base;->prefs:Landroid/content/SharedPreferences;

    const-string v2, "aiRisk"

    const/4 v3, 0x1

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    if-eqz v1, :cond_4

    new-instance v1, Ljava/lang/StringBuilder;

    iget-object v2, p0, Lapp/flux/phone/CaptionSession;->recent:Ljava/lang/String;

    invoke-static {v2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v2, " "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lapp/flux/phone/Insights;->risk(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_4

    .line 163
    iget-object v1, p0, Lapp/flux/phone/CaptionSession;->alert:Landroid/widget/TextView;

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setVisibility(I)V

    .line 164
    iget-object v1, p0, Lapp/flux/phone/CaptionSession;->alert:Landroid/widget/TextView;

    .line 165
    iget-boolean v2, p0, Lapp/flux/phone/CaptionSession;->ar:Z

    if-eqz v2, :cond_3

    .line 166
    const-string v2, "\u062a\u0646\u0628\u064a\u0647 \u0645\u062d\u062a\u0645\u0644. \u0644\u0627 \u062a\u0634\u0627\u0631\u0643 \u0631\u0645\u0632 \u0627\u0644\u062a\u062d\u0642\u0642 \u0623\u0648 \u0643\u0644\u0645\u0629 \u0627\u0644\u0645\u0631\u0648\u0631."

    goto :goto_0

    .line 167
    :cond_3
    const-string v2, "Possible scam cue. Keep passwords and verification codes private."

    .line 164
    :goto_0
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 169
    :cond_4
    iget-object v1, p0, Lapp/flux/phone/CaptionSession;->partial:Landroid/widget/TextView;

    if-eqz p2, :cond_5

    const-string v2, ""

    goto :goto_1

    :cond_5
    move-object v2, p1

    :goto_1
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 170
    if-nez p2, :cond_6

    return-void

    .line 171
    :cond_6
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p2

    add-int/lit8 p2, p2, -0x46

    invoke-static {v0, p2}, Ljava/lang/Math;->max(II)I

    move-result p2

    invoke-virtual {p1, p2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p2

    iput-object p2, p0, Lapp/flux/phone/CaptionSession;->recent:Ljava/lang/String;

    .line 172
    iget-object p2, p0, Lapp/flux/phone/CaptionSession;->panel:Lapp/flux/phone/FluxAI;

    invoke-virtual {p2, p1}, Lapp/flux/phone/FluxAI;->text(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object p2

    .line 173
    iget-object v0, p0, Lapp/flux/phone/CaptionSession;->panel:Lapp/flux/phone/FluxAI;

    iget-object v0, v0, Lapp/flux/phone/FluxAI;->body:Landroid/widget/LinearLayout;

    invoke-virtual {v0, p2}, Landroid/widget/LinearLayout;->removeView(Landroid/view/View;)V

    .line 174
    iget-object v0, p0, Lapp/flux/phone/CaptionSession;->panel:Lapp/flux/phone/FluxAI;

    iget-object v0, v0, Lapp/flux/phone/FluxAI;->body:Landroid/widget/LinearLayout;

    iget-object v1, p0, Lapp/flux/phone/CaptionSession;->panel:Lapp/flux/phone/FluxAI;

    iget-object v1, v1, Lapp/flux/phone/FluxAI;->body:Landroid/widget/LinearLayout;

    iget-object v2, p0, Lapp/flux/phone/CaptionSession;->partial:Landroid/widget/TextView;

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->indexOfChild(Landroid/view/View;)I

    move-result v1

    add-int/2addr v1, v3

    invoke-virtual {v0, p2, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;I)V

    .line 175
    iget-object v0, p0, Lapp/flux/phone/CaptionSession;->rows:Ljava/util/ArrayDeque;

    invoke-virtual {v0, p2}, Ljava/util/ArrayDeque;->addLast(Ljava/lang/Object;)V

    .line 176
    iget-object v0, p0, Lapp/flux/phone/CaptionSession;->rows:Ljava/util/ArrayDeque;

    invoke-virtual {v0}, Ljava/util/ArrayDeque;->size()I

    move-result v0

    const/16 v1, 0x8

    if-le v0, v1, :cond_7

    iget-object v0, p0, Lapp/flux/phone/CaptionSession;->panel:Lapp/flux/phone/FluxAI;

    iget-object v0, v0, Lapp/flux/phone/FluxAI;->body:Landroid/widget/LinearLayout;

    iget-object v1, p0, Lapp/flux/phone/CaptionSession;->rows:Ljava/util/ArrayDeque;

    invoke-virtual {v1}, Ljava/util/ArrayDeque;->removeFirst()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/view/View;

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->removeView(Landroid/view/View;)V

    .line 177
    :cond_7
    iget v0, p0, Lapp/flux/phone/CaptionSession;->mode:I

    if-ne v0, v3, :cond_8

    .line 179
    iget-object v0, p0, Lapp/flux/phone/CaptionSession;->p:Lapp/flux/phone/Base;

    .line 180
    nop

    .line 181
    iget-boolean v1, p0, Lapp/flux/phone/CaptionSession;->ar:Z

    .line 182
    new-instance v2, Lapp/flux/phone/CaptionSession$$ExternalSyntheticLambda1;

    invoke-direct {v2, p0, p2, p1}, Lapp/flux/phone/CaptionSession$$ExternalSyntheticLambda1;-><init>(Lapp/flux/phone/CaptionSession;Landroid/widget/TextView;Ljava/lang/String;)V

    .line 178
    invoke-static {v0, p1, v1, v2}, Lapp/flux/phone/DeviceTranslation;->run(Lapp/flux/phone/Base;Ljava/lang/String;ZLjava/util/function/Consumer;)V

    .line 185
    :cond_8
    iget v0, p0, Lapp/flux/phone/CaptionSession;->mode:I

    const/4 v1, 0x2

    if-ne v0, v1, :cond_a

    .line 186
    iget v0, p0, Lapp/flux/phone/CaptionSession;->n:I

    const/4 v1, 0x3

    if-lt v0, v1, :cond_9

    .line 187
    const-string p1, "\nTranslation busy"

    invoke-virtual {p2, p1}, Landroid/widget/TextView;->append(Ljava/lang/CharSequence;)V

    .line 188
    return-void

    .line 190
    :cond_9
    iget v0, p0, Lapp/flux/phone/CaptionSession;->n:I

    add-int/2addr v0, v3

    iput v0, p0, Lapp/flux/phone/CaptionSession;->n:I

    .line 191
    sget-object v0, Lapp/flux/phone/Brain;->jobs:Ljava/util/concurrent/ExecutorService;

    .line 192
    new-instance v1, Lapp/flux/phone/CaptionSession$$ExternalSyntheticLambda2;

    invoke-direct {v1, p0, p1, p2}, Lapp/flux/phone/CaptionSession$$ExternalSyntheticLambda2;-><init>(Lapp/flux/phone/CaptionSession;Ljava/lang/String;Landroid/widget/TextView;)V

    .line 191
    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 211
    :cond_a
    return-void

    .line 158
    :cond_b
    :goto_2
    return-void
.end method

.method begin()V
    .locals 11

    .line 54
    const-string v0, "android.speech.extra.AUDIO_SOURCE"

    .line 53
    const/16 v1, 0x3e80

    const/4 v2, 0x2

    const/16 v3, 0x10

    :try_start_0
    invoke-static {v1, v3, v2}, Landroid/media/AudioRecord;->getMinBufferSize(III)I

    move-result v3

    .line 52
    nop

    .line 55
    nop

    .line 56
    new-instance v10, Landroid/media/AudioRecord;

    .line 57
    nop

    .line 58
    nop

    .line 59
    nop

    .line 60
    nop

    .line 61
    mul-int/2addr v3, v2

    const/16 v4, 0x7d00

    invoke-static {v3, v4}, Ljava/lang/Math;->max(II)I

    move-result v9

    .line 56
    const/4 v5, 0x4

    const/16 v6, 0x3e80

    const/16 v7, 0x10

    const/4 v8, 0x2

    move-object v4, v10

    invoke-direct/range {v4 .. v9}, Landroid/media/AudioRecord;-><init>(IIIII)V

    .line 55
    iput-object v10, p0, Lapp/flux/phone/CaptionSession;->mic:Landroid/media/AudioRecord;

    .line 62
    iget-object v3, p0, Lapp/flux/phone/CaptionSession;->mic:Landroid/media/AudioRecord;

    invoke-virtual {v3}, Landroid/media/AudioRecord;->startRecording()V

    .line 63
    iget-object v3, p0, Lapp/flux/phone/CaptionSession;->mic:Landroid/media/AudioRecord;

    invoke-virtual {v3}, Landroid/media/AudioRecord;->getRecordingState()I

    move-result v3

    const/4 v4, 0x3

    if-ne v3, v4, :cond_0

    .line 64
    invoke-static {}, Landroid/os/ParcelFileDescriptor;->createPipe()[Landroid/os/ParcelFileDescriptor;

    move-result-object v3

    .line 65
    const/4 v4, 0x0

    aget-object v4, v3, v4

    iput-object v4, p0, Lapp/flux/phone/CaptionSession;->read:Landroid/os/ParcelFileDescriptor;

    .line 66
    const/4 v4, 0x1

    aget-object v3, v3, v4

    iput-object v3, p0, Lapp/flux/phone/CaptionSession;->write:Landroid/os/ParcelFileDescriptor;

    .line 67
    iget-object v3, p0, Lapp/flux/phone/CaptionSession;->p:Lapp/flux/phone/Base;

    invoke-static {v3}, Landroid/speech/SpeechRecognizer;->createOnDeviceSpeechRecognizer(Landroid/content/Context;)Landroid/speech/SpeechRecognizer;

    move-result-object v3

    iput-object v3, p0, Lapp/flux/phone/CaptionSession;->engine:Landroid/speech/SpeechRecognizer;

    .line 68
    iget-object v3, p0, Lapp/flux/phone/CaptionSession;->engine:Landroid/speech/SpeechRecognizer;

    invoke-virtual {v3, p0}, Landroid/speech/SpeechRecognizer;->setRecognitionListener(Landroid/speech/RecognitionListener;)V

    .line 69
    iget-object v3, p0, Lapp/flux/phone/CaptionSession;->engine:Landroid/speech/SpeechRecognizer;

    .line 70
    new-instance v5, Landroid/content/Intent;

    const-string v6, "android.speech.action.RECOGNIZE_SPEECH"

    invoke-direct {v5, v6}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 72
    const-string v6, "android.speech.extra.LANGUAGE_MODEL"

    const-string v7, "free_form"

    .line 71
    invoke-virtual {v5, v6, v7}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v5

    .line 73
    const-string v6, "android.speech.extra.LANGUAGE"

    iget-object v7, p0, Lapp/flux/phone/CaptionSession;->panel:Lapp/flux/phone/FluxAI;

    invoke-virtual {v7}, Lapp/flux/phone/FluxAI;->lang()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v5, v6, v7}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v5

    .line 74
    const-string v6, "android.speech.extra.PARTIAL_RESULTS"

    invoke-virtual {v5, v6, v4}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    move-result-object v5

    .line 75
    const-string v6, "android.speech.extra.PREFER_OFFLINE"

    invoke-virtual {v5, v6, v4}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    move-result-object v5

    .line 76
    iget-object v6, p0, Lapp/flux/phone/CaptionSession;->read:Landroid/os/ParcelFileDescriptor;

    invoke-virtual {v5, v0, v6}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Landroid/os/Parcelable;)Landroid/content/Intent;

    move-result-object v5

    .line 77
    const-string v6, "android.speech.extra.AUDIO_SOURCE_SAMPLING_RATE"

    invoke-virtual {v5, v6, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    move-result-object v1

    .line 78
    const-string v5, "android.speech.extra.AUDIO_SOURCE_CHANNEL_COUNT"

    invoke-virtual {v1, v5, v4}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    move-result-object v1

    .line 80
    const-string v4, "android.speech.extra.AUDIO_SOURCE_ENCODING"

    .line 79
    invoke-virtual {v1, v4, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    move-result-object v1

    .line 82
    const-string v2, "android.speech.extra.SEGMENTED_SESSION"

    .line 81
    invoke-virtual {v1, v2, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    .line 69
    invoke-virtual {v3, v0}, Landroid/speech/SpeechRecognizer;->startListening(Landroid/content/Intent;)V

    .line 83
    iget-object v0, p0, Lapp/flux/phone/CaptionSession;->status:Landroid/widget/TextView;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Listening  \u00b7  "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lapp/flux/phone/CaptionSession;->panel:Lapp/flux/phone/FluxAI;

    invoke-virtual {v2}, Lapp/flux/phone/FluxAI;->language()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 84
    new-instance v0, Ljava/lang/Thread;

    .line 85
    new-instance v1, Lapp/flux/phone/CaptionSession$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0}, Lapp/flux/phone/CaptionSession$$ExternalSyntheticLambda0;-><init>(Lapp/flux/phone/CaptionSession;)V

    .line 111
    const-string v2, "Flux speech"

    .line 84
    invoke-direct {v0, v1, v2}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 112
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    .line 113
    goto :goto_0

    .line 63
    :cond_0
    new-instance v0, Ljava/io/IOException;

    invoke-direct {v0}, Ljava/io/IOException;-><init>()V

    throw v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 113
    :catch_0
    move-exception v0

    .line 114
    const-string v0, "Call audio unavailable on this device"

    invoke-virtual {p0, v0}, Lapp/flux/phone/CaptionSession;->fail(Ljava/lang/String;)V

    .line 116
    :goto_0
    return-void
.end method

.method fail(Ljava/lang/String;)V
    .locals 1

    .line 146
    iget-boolean v0, p0, Lapp/flux/phone/CaptionSession;->stopped:Z

    if-nez v0, :cond_0

    .line 147
    invoke-virtual {p0}, Lapp/flux/phone/CaptionSession;->stop()V

    .line 148
    iget-object v0, p0, Lapp/flux/phone/CaptionSession;->status:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 150
    :cond_0
    return-void
.end method

.method synthetic lambda$0$app-flux-phone-CaptionSession()V
    .locals 11

    .line 86
    const/4 v0, 0x0

    :try_start_0
    new-instance v1, Landroid/os/ParcelFileDescriptor$AutoCloseOutputStream;

    iget-object v2, p0, Lapp/flux/phone/CaptionSession;->write:Landroid/os/ParcelFileDescriptor;

    invoke-direct {v1, v2}, Landroid/os/ParcelFileDescriptor$AutoCloseOutputStream;-><init>(Landroid/os/ParcelFileDescriptor;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 87
    const/16 v2, 0xc80

    :try_start_1
    new-array v3, v2, [B

    .line 88
    nop

    .line 89
    const/4 v4, 0x0

    move v5, v4

    :cond_0
    :goto_0
    iget-boolean v6, p0, Lapp/flux/phone/CaptionSession;->stopped:Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-eqz v6, :cond_1

    .line 107
    :try_start_2
    invoke-virtual {v1}, Ljava/io/OutputStream;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    goto :goto_5

    .line 90
    :cond_1
    :try_start_3
    iget-object v6, p0, Lapp/flux/phone/CaptionSession;->mic:Landroid/media/AudioRecord;

    invoke-virtual {v6, v3, v4, v2}, Landroid/media/AudioRecord;->read([BII)I

    move-result v6

    .line 91
    if-lez v6, :cond_6

    .line 92
    nop

    .line 93
    const/4 v7, 0x1

    move v8, v7

    :goto_1
    if-lt v8, v6, :cond_2

    move v7, v4

    goto :goto_2

    .line 94
    :cond_2
    aget-byte v9, v3, v8

    if-eqz v9, :cond_5

    aget-byte v9, v3, v8

    const/4 v10, -0x1

    if-eq v9, v10, :cond_5

    .line 95
    nop

    .line 96
    nop

    .line 98
    :goto_2
    if-eqz v7, :cond_3

    move v5, v4

    goto :goto_3

    .line 99
    :cond_3
    add-int/2addr v5, v6

    .line 100
    :goto_3
    const v7, 0x4e200

    if-ne v5, v7, :cond_4

    .line 101
    iget-object v7, p0, Lapp/flux/phone/CaptionSession;->p:Lapp/flux/phone/Base;

    .line 102
    new-instance v8, Lapp/flux/phone/CaptionSession$$ExternalSyntheticLambda4;

    invoke-direct {v8, p0}, Lapp/flux/phone/CaptionSession$$ExternalSyntheticLambda4;-><init>(Lapp/flux/phone/CaptionSession;)V

    .line 101
    invoke-virtual {v7, v8}, Lapp/flux/phone/Base;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 105
    :cond_4
    iget-boolean v7, p0, Lapp/flux/phone/CaptionSession;->stopped:Z

    if-nez v7, :cond_0

    invoke-virtual {v1, v3, v4, v6}, Ljava/io/OutputStream;->write([BII)V

    goto :goto_0

    .line 93
    :cond_5
    add-int/lit8 v8, v8, 0x2

    goto :goto_1

    .line 91
    :cond_6
    new-instance v0, Ljava/io/IOException;

    invoke-direct {v0}, Ljava/io/IOException;-><init>()V

    throw v0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 107
    :catchall_0
    move-exception v0

    :try_start_4
    invoke-virtual {v1}, Ljava/io/OutputStream;->close()V

    throw v0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    :catchall_1
    move-exception v1

    if-eqz v0, :cond_7

    if-eq v0, v1, :cond_8

    :try_start_5
    invoke-virtual {v0, v1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    goto :goto_4

    :cond_7
    move-object v0, v1

    :cond_8
    :goto_4
    throw v0
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_0

    :catch_0
    move-exception v0

    .line 108
    iget-object v0, p0, Lapp/flux/phone/CaptionSession;->p:Lapp/flux/phone/Base;

    new-instance v1, Lapp/flux/phone/CaptionSession$$ExternalSyntheticLambda5;

    invoke-direct {v1, p0}, Lapp/flux/phone/CaptionSession$$ExternalSyntheticLambda5;-><init>(Lapp/flux/phone/CaptionSession;)V

    invoke-virtual {v0, v1}, Lapp/flux/phone/Base;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 110
    :goto_5
    return-void
.end method

.method synthetic lambda$1$app-flux-phone-CaptionSession()V
    .locals 2

    .line 103
    invoke-virtual {p0}, Lapp/flux/phone/CaptionSession;->valid()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lapp/flux/phone/CaptionSession;->status:Landroid/widget/TextView;

    const-string v1, "No signal yet. Check call audio access."

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 104
    :cond_0
    return-void
.end method

.method synthetic lambda$2$app-flux-phone-CaptionSession()V
    .locals 1

    .line 108
    const-string v0, "Call audio stream stopped"

    invoke-virtual {p0, v0}, Lapp/flux/phone/CaptionSession;->fail(Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$3$app-flux-phone-CaptionSession(Landroid/widget/TextView;Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    .line 183
    invoke-virtual {p0}, Lapp/flux/phone/CaptionSession;->valid()Z

    move-result v0

    if-eqz v0, :cond_0

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-static {p2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    invoke-direct {v0, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string p2, "\n"

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 184
    :cond_0
    return-void
.end method

.method synthetic lambda$4$app-flux-phone-CaptionSession(Ljava/lang/String;Landroid/widget/TextView;)V
    .locals 3

    .line 193
    iget-boolean v0, p0, Lapp/flux/phone/CaptionSession;->stopped:Z

    if-eqz v0, :cond_0

    return-void

    .line 198
    :cond_0
    :try_start_0
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Only translate the following speech to "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-boolean v1, p0, Lapp/flux/phone/CaptionSession;->ar:Z

    if-eqz v1, :cond_1

    const-string v1, "English"

    goto :goto_0

    :cond_1
    const-string v1, "Arabic"

    :goto_0
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "."

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 199
    nop

    .line 197
    invoke-static {v0, p1}, Lapp/flux/phone/Brain;->ask(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 196
    nop

    .line 200
    goto :goto_1

    :catch_0
    move-exception v0

    .line 201
    const-string v0, "Translation unavailable"

    .line 203
    :goto_1
    nop

    .line 204
    iget-object v1, p0, Lapp/flux/phone/CaptionSession;->p:Lapp/flux/phone/Base;

    .line 205
    new-instance v2, Lapp/flux/phone/CaptionSession$$ExternalSyntheticLambda3;

    invoke-direct {v2, p0, p2, p1, v0}, Lapp/flux/phone/CaptionSession$$ExternalSyntheticLambda3;-><init>(Lapp/flux/phone/CaptionSession;Landroid/widget/TextView;Ljava/lang/String;Ljava/lang/String;)V

    .line 204
    invoke-virtual {v1, v2}, Lapp/flux/phone/Base;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 209
    return-void
.end method

.method synthetic lambda$5$app-flux-phone-CaptionSession(Landroid/widget/TextView;Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    .line 206
    iget v0, p0, Lapp/flux/phone/CaptionSession;->n:I

    add-int/lit8 v0, v0, -0x1

    iput v0, p0, Lapp/flux/phone/CaptionSession;->n:I

    .line 207
    invoke-virtual {p0}, Lapp/flux/phone/CaptionSession;->valid()Z

    move-result v0

    if-eqz v0, :cond_0

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-static {p2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    invoke-direct {v0, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string p2, "\n"

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 208
    :cond_0
    return-void
.end method

.method public onBeginningOfSpeech()V
    .locals 0

    .line 236
    return-void
.end method

.method public onBufferReceived([B)V
    .locals 0

    .line 242
    return-void
.end method

.method public onEndOfSegmentedSession()V
    .locals 1

    .line 227
    const-string v0, "Speech session ended"

    invoke-virtual {p0, v0}, Lapp/flux/phone/CaptionSession;->fail(Ljava/lang/String;)V

    .line 228
    return-void
.end method

.method public onEndOfSpeech()V
    .locals 0

    .line 238
    return-void
.end method

.method public onError(I)V
    .locals 2

    .line 231
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Speech unavailable ("

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, "). Check the offline language pack."

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lapp/flux/phone/CaptionSession;->fail(Ljava/lang/String;)V

    .line 232
    return-void
.end method

.method public onEvent(ILandroid/os/Bundle;)V
    .locals 0

    .line 244
    return-void
.end method

.method public onPartialResults(Landroid/os/Bundle;)V
    .locals 1

    .line 214
    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Lapp/flux/phone/CaptionSession;->accept(Landroid/os/Bundle;Z)V

    .line 215
    return-void
.end method

.method public onReadyForSpeech(Landroid/os/Bundle;)V
    .locals 0

    .line 234
    return-void
.end method

.method public onResults(Landroid/os/Bundle;)V
    .locals 1

    .line 222
    const/4 v0, 0x1

    invoke-virtual {p0, p1, v0}, Lapp/flux/phone/CaptionSession;->accept(Landroid/os/Bundle;Z)V

    .line 223
    const-string p1, "Speech session ended. Reopen to resume."

    invoke-virtual {p0, p1}, Lapp/flux/phone/CaptionSession;->fail(Ljava/lang/String;)V

    .line 224
    return-void
.end method

.method public onRmsChanged(F)V
    .locals 0

    .line 240
    return-void
.end method

.method public onSegmentResults(Landroid/os/Bundle;)V
    .locals 1

    .line 218
    const/4 v0, 0x1

    invoke-virtual {p0, p1, v0}, Lapp/flux/phone/CaptionSession;->accept(Landroid/os/Bundle;Z)V

    .line 219
    return-void
.end method

.method stop()V
    .locals 1

    .line 119
    iget-boolean v0, p0, Lapp/flux/phone/CaptionSession;->stopped:Z

    if-eqz v0, :cond_0

    return-void

    .line 120
    :cond_0
    const/4 v0, 0x1

    iput-boolean v0, p0, Lapp/flux/phone/CaptionSession;->stopped:Z

    .line 121
    iget-object v0, p0, Lapp/flux/phone/CaptionSession;->engine:Landroid/speech/SpeechRecognizer;

    if-eqz v0, :cond_1

    .line 123
    :try_start_0
    iget-object v0, p0, Lapp/flux/phone/CaptionSession;->engine:Landroid/speech/SpeechRecognizer;

    invoke-virtual {v0}, Landroid/speech/SpeechRecognizer;->cancel()V

    .line 124
    iget-object v0, p0, Lapp/flux/phone/CaptionSession;->engine:Landroid/speech/SpeechRecognizer;

    invoke-virtual {v0}, Landroid/speech/SpeechRecognizer;->destroy()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 125
    :catch_0
    move-exception v0

    :goto_0
    nop

    .line 128
    :cond_1
    iget-object v0, p0, Lapp/flux/phone/CaptionSession;->mic:Landroid/media/AudioRecord;

    if-eqz v0, :cond_2

    .line 130
    :try_start_1
    iget-object v0, p0, Lapp/flux/phone/CaptionSession;->mic:Landroid/media/AudioRecord;

    invoke-virtual {v0}, Landroid/media/AudioRecord;->stop()V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_1

    .line 131
    :catch_1
    move-exception v0

    :goto_1
    nop

    .line 133
    iget-object v0, p0, Lapp/flux/phone/CaptionSession;->mic:Landroid/media/AudioRecord;

    invoke-virtual {v0}, Landroid/media/AudioRecord;->release()V

    .line 136
    :cond_2
    :try_start_2
    iget-object v0, p0, Lapp/flux/phone/CaptionSession;->read:Landroid/os/ParcelFileDescriptor;

    if-eqz v0, :cond_3

    iget-object v0, p0, Lapp/flux/phone/CaptionSession;->read:Landroid/os/ParcelFileDescriptor;

    invoke-virtual {v0}, Landroid/os/ParcelFileDescriptor;->close()V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_2

    goto :goto_2

    .line 137
    :catch_2
    move-exception v0

    :goto_2
    nop

    .line 140
    :cond_3
    :try_start_3
    iget-object v0, p0, Lapp/flux/phone/CaptionSession;->write:Landroid/os/ParcelFileDescriptor;

    if-eqz v0, :cond_4

    iget-object v0, p0, Lapp/flux/phone/CaptionSession;->write:Landroid/os/ParcelFileDescriptor;

    invoke-virtual {v0}, Landroid/os/ParcelFileDescriptor;->close()V
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_3

    goto :goto_3

    .line 141
    :catch_3
    move-exception v0

    :goto_3
    nop

    .line 143
    :cond_4
    return-void
.end method

.method valid()Z
    .locals 3

    .line 42
    iget-boolean v0, p0, Lapp/flux/phone/CaptionSession;->stopped:Z

    if-nez v0, :cond_0

    .line 43
    iget-object v0, p0, Lapp/flux/phone/CaptionSession;->panel:Lapp/flux/phone/FluxAI;

    iget-object v0, v0, Lapp/flux/phone/FluxAI;->session:Lapp/flux/phone/CaptionSession;

    if-ne v0, p0, :cond_0

    .line 44
    invoke-static {}, Lapp/flux/phone/Line;->main()Landroid/telecom/Call;

    move-result-object v0

    iget-object v1, p0, Lapp/flux/phone/CaptionSession;->call:Landroid/telecom/Call;

    if-ne v0, v1, :cond_0

    .line 45
    sget-object v0, Lapp/flux/phone/Line;->lines:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    .line 46
    iget-object v0, p0, Lapp/flux/phone/CaptionSession;->call:Landroid/telecom/Call;

    invoke-static {v0}, Lapp/flux/phone/Line;->state(Landroid/telecom/Call;)I

    move-result v0

    const/4 v2, 0x4

    if-ne v0, v2, :cond_0

    .line 47
    iget-object v0, p0, Lapp/flux/phone/CaptionSession;->panel:Lapp/flux/phone/FluxAI;

    invoke-virtual {v0}, Lapp/flux/phone/FluxAI;->locked()Z

    move-result v0

    if-nez v0, :cond_0

    .line 42
    return v1

    :cond_0
    const/4 v0, 0x0

    return v0
.end method
