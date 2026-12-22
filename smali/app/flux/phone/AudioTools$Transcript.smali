.class Lapp/flux/phone/AudioTools$Transcript;
.super Ljava/lang/Object;
.source "AudioTools.java"

# interfaces
.implements Landroid/speech/RecognitionListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lapp/flux/phone/AudioTools;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "Transcript"
.end annotation


# instance fields
.field dialog:Landroid/app/AlertDialog;

.field file:Ljava/io/File;

.field finished:Z

.field language:Ljava/lang/String;

.field page:Lapp/flux/phone/Main;

.field read:Landroid/os/ParcelFileDescriptor;

.field recognizer:Landroid/speech/SpeechRecognizer;

.field result:Ljava/lang/StringBuilder;

.field write:Landroid/os/ParcelFileDescriptor;


# direct methods
.method constructor <init>(Lapp/flux/phone/Main;Ljava/io/File;Ljava/lang/String;)V
    .locals 1

    .line 132
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 127
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iput-object v0, p0, Lapp/flux/phone/AudioTools$Transcript;->result:Ljava/lang/StringBuilder;

    .line 133
    iput-object p1, p0, Lapp/flux/phone/AudioTools$Transcript;->page:Lapp/flux/phone/Main;

    .line 134
    iput-object p2, p0, Lapp/flux/phone/AudioTools$Transcript;->file:Ljava/io/File;

    .line 135
    iput-object p3, p0, Lapp/flux/phone/AudioTools$Transcript;->language:Ljava/lang/String;

    .line 136
    return-void
.end method


# virtual methods
.method finish(Z)V
    .locals 4

    .line 204
    iget-boolean v0, p0, Lapp/flux/phone/AudioTools$Transcript;->finished:Z

    if-eqz v0, :cond_0

    return-void

    .line 205
    :cond_0
    const/4 v0, 0x1

    iput-boolean v0, p0, Lapp/flux/phone/AudioTools$Transcript;->finished:Z

    .line 206
    iget-object v1, p0, Lapp/flux/phone/AudioTools$Transcript;->page:Lapp/flux/phone/Main;

    iget-object v1, v1, Lapp/flux/phone/Main;->activeTranscript:Lapp/flux/phone/AudioTools$Transcript;

    if-ne v1, p0, :cond_1

    iget-object v1, p0, Lapp/flux/phone/AudioTools$Transcript;->page:Lapp/flux/phone/Main;

    const/4 v2, 0x0

    iput-object v2, v1, Lapp/flux/phone/Main;->activeTranscript:Lapp/flux/phone/AudioTools$Transcript;

    .line 207
    :cond_1
    iget-object v1, p0, Lapp/flux/phone/AudioTools$Transcript;->recognizer:Landroid/speech/SpeechRecognizer;

    if-eqz v1, :cond_2

    iget-object v1, p0, Lapp/flux/phone/AudioTools$Transcript;->recognizer:Landroid/speech/SpeechRecognizer;

    invoke-virtual {v1}, Landroid/speech/SpeechRecognizer;->destroy()V

    .line 209
    :cond_2
    :try_start_0
    iget-object v1, p0, Lapp/flux/phone/AudioTools$Transcript;->read:Landroid/os/ParcelFileDescriptor;

    if-eqz v1, :cond_3

    iget-object v1, p0, Lapp/flux/phone/AudioTools$Transcript;->read:Landroid/os/ParcelFileDescriptor;

    invoke-virtual {v1}, Landroid/os/ParcelFileDescriptor;->close()V

    .line 210
    :cond_3
    iget-object v1, p0, Lapp/flux/phone/AudioTools$Transcript;->write:Landroid/os/ParcelFileDescriptor;

    if-eqz v1, :cond_4

    iget-object v1, p0, Lapp/flux/phone/AudioTools$Transcript;->write:Landroid/os/ParcelFileDescriptor;

    invoke-virtual {v1}, Landroid/os/ParcelFileDescriptor;->close()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 211
    :catch_0
    move-exception v1

    :goto_0
    nop

    .line 213
    :cond_4
    iget-object v1, p0, Lapp/flux/phone/AudioTools$Transcript;->dialog:Landroid/app/AlertDialog;

    if-eqz v1, :cond_5

    iget-object v1, p0, Lapp/flux/phone/AudioTools$Transcript;->dialog:Landroid/app/AlertDialog;

    invoke-virtual {v1}, Landroid/app/AlertDialog;->dismiss()V

    .line 214
    :cond_5
    if-eqz p1, :cond_7

    iget-object v1, p0, Lapp/flux/phone/AudioTools$Transcript;->result:Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->length()I

    move-result v1

    if-lez v1, :cond_7

    iget-object v1, p0, Lapp/flux/phone/AudioTools$Transcript;->file:Ljava/io/File;

    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v1

    if-eqz v1, :cond_7

    .line 215
    iget-object p1, p0, Lapp/flux/phone/AudioTools$Transcript;->file:Ljava/io/File;

    invoke-virtual {p1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object p1

    .line 217
    iget-object v1, p0, Lapp/flux/phone/AudioTools$Transcript;->page:Lapp/flux/phone/Main;

    iget-object v1, v1, Lapp/flux/phone/Main;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "text."

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    iget-object v3, p0, Lapp/flux/phone/AudioTools$Transcript;->result:Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    .line 216
    nop

    .line 218
    iget-object v2, p0, Lapp/flux/phone/AudioTools$Transcript;->page:Lapp/flux/phone/Main;

    iget-object v2, v2, Lapp/flux/phone/Main;->prefs:Landroid/content/SharedPreferences;

    const-string v3, "aiTitles"

    invoke-interface {v2, v3, v0}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_6

    iget-object v0, p0, Lapp/flux/phone/AudioTools$Transcript;->result:Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_6

    .line 219
    iget-object v0, p0, Lapp/flux/phone/AudioTools$Transcript;->result:Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 220
    sget-object v2, Lapp/flux/phone/Base;->pool:Ljava/util/concurrent/ExecutorService;

    .line 221
    new-instance v3, Lapp/flux/phone/AudioTools$Transcript$$ExternalSyntheticLambda4;

    invoke-direct {v3, p0, v0, p1}, Lapp/flux/phone/AudioTools$Transcript$$ExternalSyntheticLambda4;-><init>(Lapp/flux/phone/AudioTools$Transcript;Ljava/lang/String;Ljava/lang/String;)V

    .line 220
    invoke-interface {v2, v3}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 235
    :cond_6
    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 236
    iget-object p1, p0, Lapp/flux/phone/AudioTools$Transcript;->page:Lapp/flux/phone/Main;

    invoke-virtual {p1}, Lapp/flux/phone/Main;->loadClips()V

    .line 237
    iget-object p1, p0, Lapp/flux/phone/AudioTools$Transcript;->page:Lapp/flux/phone/Main;

    const-string v0, "Transcript saved"

    invoke-virtual {p1, v0}, Lapp/flux/phone/Main;->toast(Ljava/lang/String;)V

    .line 238
    iget-object p1, p0, Lapp/flux/phone/AudioTools$Transcript;->page:Lapp/flux/phone/Main;

    invoke-virtual {p1}, Lapp/flux/phone/Main;->isFinishing()Z

    move-result p1

    if-nez p1, :cond_8

    iget-object p1, p0, Lapp/flux/phone/AudioTools$Transcript;->page:Lapp/flux/phone/Main;

    invoke-virtual {p1}, Lapp/flux/phone/Main;->locked()Z

    move-result p1

    if-nez p1, :cond_8

    iget-object p1, p0, Lapp/flux/phone/AudioTools$Transcript;->page:Lapp/flux/phone/Main;

    iget-object p1, p1, Lapp/flux/phone/Main;->ai:Lapp/flux/phone/FluxAI;

    iget-object v0, p0, Lapp/flux/phone/AudioTools$Transcript;->file:Ljava/io/File;

    invoke-virtual {p1, v0}, Lapp/flux/phone/FluxAI;->recording(Ljava/io/File;)V

    .line 239
    goto :goto_1

    :cond_7
    if-eqz p1, :cond_8

    iget-object p1, p0, Lapp/flux/phone/AudioTools$Transcript;->page:Lapp/flux/phone/Main;

    const-string v0, "No words recognized"

    invoke-virtual {p1, v0}, Lapp/flux/phone/Main;->toast(Ljava/lang/String;)V

    .line 240
    :cond_8
    :goto_1
    return-void
.end method

.method synthetic lambda$0$app-flux-phone-AudioTools$Transcript(Landroid/content/DialogInterface;)V
    .locals 0

    .line 178
    const/4 p1, 0x0

    invoke-virtual {p0, p1}, Lapp/flux/phone/AudioTools$Transcript;->finish(Z)V

    return-void
.end method

.method synthetic lambda$1$app-flux-phone-AudioTools$Transcript()V
    .locals 3

    .line 185
    const/4 v0, 0x0

    :try_start_0
    new-instance v1, Landroid/os/ParcelFileDescriptor$AutoCloseOutputStream;

    iget-object v2, p0, Lapp/flux/phone/AudioTools$Transcript;->write:Landroid/os/ParcelFileDescriptor;

    invoke-direct {v1, v2}, Landroid/os/ParcelFileDescriptor$AutoCloseOutputStream;-><init>(Landroid/os/ParcelFileDescriptor;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 186
    :try_start_1
    iget-object v2, p0, Lapp/flux/phone/AudioTools$Transcript;->file:Ljava/io/File;

    invoke-static {v2, v1, v0}, Lapp/flux/phone/AudioTools;->decode(Ljava/io/File;Ljava/io/OutputStream;Landroid/view/View;)[F
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 187
    :try_start_2
    invoke-virtual {v1}, Ljava/io/OutputStream;->close()V

    goto :goto_1

    :catchall_0
    move-exception v0

    invoke-virtual {v1}, Ljava/io/OutputStream;->close()V

    throw v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    :catchall_1
    move-exception v1

    if-eqz v0, :cond_0

    if-eq v0, v1, :cond_1

    :try_start_3
    invoke-virtual {v0, v1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    goto :goto_0

    :cond_0
    move-object v0, v1

    :cond_1
    :goto_0
    throw v0
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_0

    :catch_0
    move-exception v0

    .line 188
    iget-object v0, p0, Lapp/flux/phone/AudioTools$Transcript;->page:Lapp/flux/phone/Main;

    .line 189
    new-instance v1, Lapp/flux/phone/AudioTools$Transcript$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0}, Lapp/flux/phone/AudioTools$Transcript$$ExternalSyntheticLambda0;-><init>(Lapp/flux/phone/AudioTools$Transcript;)V

    .line 188
    invoke-virtual {v0, v1}, Lapp/flux/phone/Main;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 196
    :goto_1
    return-void
.end method

.method synthetic lambda$2$app-flux-phone-AudioTools$Transcript()V
    .locals 2

    .line 190
    iget-boolean v0, p0, Lapp/flux/phone/AudioTools$Transcript;->finished:Z

    if-nez v0, :cond_0

    .line 191
    iget-object v0, p0, Lapp/flux/phone/AudioTools$Transcript;->page:Lapp/flux/phone/Main;

    const-string v1, "Engine could not read the entire recording"

    invoke-virtual {v0, v1}, Lapp/flux/phone/Main;->toast(Ljava/lang/String;)V

    .line 192
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lapp/flux/phone/AudioTools$Transcript;->finish(Z)V

    .line 194
    :cond_0
    return-void
.end method

.method synthetic lambda$3$app-flux-phone-AudioTools$Transcript(Ljava/lang/String;Ljava/lang/String;)V
    .locals 3

    .line 222
    invoke-static {p1}, Lapp/flux/phone/Insights;->title(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 223
    iget-object v1, p0, Lapp/flux/phone/AudioTools$Transcript;->page:Lapp/flux/phone/Main;

    .line 224
    new-instance v2, Lapp/flux/phone/AudioTools$Transcript$$ExternalSyntheticLambda3;

    invoke-direct {v2, p0, p2, p1, v0}, Lapp/flux/phone/AudioTools$Transcript$$ExternalSyntheticLambda3;-><init>(Lapp/flux/phone/AudioTools$Transcript;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 223
    invoke-virtual {v1, v2}, Lapp/flux/phone/Main;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 233
    return-void
.end method

.method synthetic lambda$4$app-flux-phone-AudioTools$Transcript(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 4

    .line 225
    iget-object v0, p0, Lapp/flux/phone/AudioTools$Transcript;->file:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 226
    iget-object v0, p0, Lapp/flux/phone/AudioTools$Transcript;->page:Lapp/flux/phone/Main;

    iget-object v1, p0, Lapp/flux/phone/AudioTools$Transcript;->file:Ljava/io/File;

    invoke-virtual {v0, v1}, Lapp/flux/phone/Main;->clipTitle(Ljava/io/File;)Ljava/lang/String;

    move-result-object v0

    .line 227
    iget-object v1, p0, Lapp/flux/phone/AudioTools$Transcript;->page:Lapp/flux/phone/Main;

    iget-object v1, v1, Lapp/flux/phone/Main;->prefs:Landroid/content/SharedPreferences;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "sourceName."

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, ""

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 228
    iget-object v0, p0, Lapp/flux/phone/AudioTools$Transcript;->page:Lapp/flux/phone/Main;

    iget-object v0, v0, Lapp/flux/phone/Main;->prefs:Landroid/content/SharedPreferences;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "text."

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_0

    .line 229
    iget-object p2, p0, Lapp/flux/phone/AudioTools$Transcript;->page:Lapp/flux/phone/Main;

    iget-object p2, p2, Lapp/flux/phone/Main;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {p2}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p2

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "clipLabel."

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-interface {p2, p1, p3}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 230
    iget-object p1, p0, Lapp/flux/phone/AudioTools$Transcript;->page:Lapp/flux/phone/Main;

    invoke-virtual {p1}, Lapp/flux/phone/Main;->isDestroyed()Z

    move-result p1

    if-nez p1, :cond_0

    iget-object p1, p0, Lapp/flux/phone/AudioTools$Transcript;->page:Lapp/flux/phone/Main;

    invoke-virtual {p1}, Lapp/flux/phone/Main;->locked()Z

    move-result p1

    if-nez p1, :cond_0

    iget-object p1, p0, Lapp/flux/phone/AudioTools$Transcript;->page:Lapp/flux/phone/Main;

    invoke-virtual {p1}, Lapp/flux/phone/Main;->loadClips()V

    .line 232
    :cond_0
    return-void
.end method

.method public onBeginningOfSpeech()V
    .locals 0

    .line 244
    return-void
.end method

.method public onBufferReceived([B)V
    .locals 0

    .line 248
    return-void
.end method

.method public onEndOfSegmentedSession()V
    .locals 1

    .line 273
    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lapp/flux/phone/AudioTools$Transcript;->finish(Z)V

    .line 274
    return-void
.end method

.method public onEndOfSpeech()V
    .locals 0

    .line 250
    return-void
.end method

.method public onError(I)V
    .locals 3

    .line 257
    iget-boolean v0, p0, Lapp/flux/phone/AudioTools$Transcript;->finished:Z

    if-nez v0, :cond_0

    .line 258
    iget-object v0, p0, Lapp/flux/phone/AudioTools$Transcript;->page:Lapp/flux/phone/Main;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Offline recognition failed ("

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v1, "). Check your language model."

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Lapp/flux/phone/Main;->toast(Ljava/lang/String;)V

    .line 259
    const/4 p1, 0x0

    invoke-virtual {p0, p1}, Lapp/flux/phone/AudioTools$Transcript;->finish(Z)V

    .line 261
    :cond_0
    return-void
.end method

.method public onEvent(ILandroid/os/Bundle;)V
    .locals 0

    .line 254
    return-void
.end method

.method public onPartialResults(Landroid/os/Bundle;)V
    .locals 0

    .line 252
    return-void
.end method

.method public onReadyForSpeech(Landroid/os/Bundle;)V
    .locals 0

    .line 242
    return-void
.end method

.method public onResults(Landroid/os/Bundle;)V
    .locals 0

    .line 277
    invoke-virtual {p0, p1}, Lapp/flux/phone/AudioTools$Transcript;->onSegmentResults(Landroid/os/Bundle;)V

    .line 278
    const/4 p1, 0x1

    invoke-virtual {p0, p1}, Lapp/flux/phone/AudioTools$Transcript;->finish(Z)V

    .line 279
    return-void
.end method

.method public onRmsChanged(F)V
    .locals 0

    .line 246
    return-void
.end method

.method public onSegmentResults(Landroid/os/Bundle;)V
    .locals 2

    .line 264
    iget-boolean v0, p0, Lapp/flux/phone/AudioTools$Transcript;->finished:Z

    if-eqz v0, :cond_0

    return-void

    .line 265
    :cond_0
    const-string v0, "results_recognition"

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getStringArrayList(Ljava/lang/String;)Ljava/util/ArrayList;

    move-result-object p1

    .line 266
    if-eqz p1, :cond_1

    invoke-virtual {p1}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_1

    .line 267
    iget-object v0, p0, Lapp/flux/phone/AudioTools$Transcript;->result:Ljava/lang/StringBuilder;

    const/4 v1, 0x0

    invoke-virtual {p1, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, " "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 268
    iget-object p1, p0, Lapp/flux/phone/AudioTools$Transcript;->dialog:Landroid/app/AlertDialog;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Transcribed "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lapp/flux/phone/AudioTools$Transcript;->result:Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->length()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " characters"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/app/AlertDialog;->setMessage(Ljava/lang/CharSequence;)V

    .line 270
    :cond_1
    return-void
.end method

.method start()V
    .locals 7

    .line 139
    const-string v0, "android.speech.extra.AUDIO_SOURCE"

    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x21

    if-lt v1, v2, :cond_1

    iget-object v1, p0, Lapp/flux/phone/AudioTools$Transcript;->page:Lapp/flux/phone/Main;

    invoke-static {v1}, Landroid/speech/SpeechRecognizer;->isOnDeviceRecognitionAvailable(Landroid/content/Context;)Z

    move-result v1

    if-nez v1, :cond_0

    goto/16 :goto_1

    .line 144
    :cond_0
    const/4 v1, 0x0

    :try_start_0
    new-instance v2, Landroid/media/MediaMetadataRetriever;

    invoke-direct {v2}, Landroid/media/MediaMetadataRetriever;-><init>()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 147
    :try_start_1
    iget-object v3, p0, Lapp/flux/phone/AudioTools$Transcript;->file:Ljava/io/File;

    invoke-virtual {v3}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/media/MediaMetadataRetriever;->setDataSource(Ljava/lang/String;)V

    .line 149
    const/16 v3, 0x26

    invoke-virtual {v2, v3}, Landroid/media/MediaMetadataRetriever;->extractMetadata(I)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v3
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 148
    nop

    .line 150
    nop

    .line 151
    :try_start_2
    invoke-virtual {v2}, Landroid/media/MediaMetadataRetriever;->release()V

    .line 153
    invoke-static {}, Landroid/os/ParcelFileDescriptor;->createPipe()[Landroid/os/ParcelFileDescriptor;

    move-result-object v2

    .line 154
    aget-object v4, v2, v1

    iput-object v4, p0, Lapp/flux/phone/AudioTools$Transcript;->read:Landroid/os/ParcelFileDescriptor;

    .line 155
    const/4 v4, 0x1

    aget-object v2, v2, v4

    iput-object v2, p0, Lapp/flux/phone/AudioTools$Transcript;->write:Landroid/os/ParcelFileDescriptor;

    .line 156
    iget-object v2, p0, Lapp/flux/phone/AudioTools$Transcript;->page:Lapp/flux/phone/Main;

    invoke-static {v2}, Landroid/speech/SpeechRecognizer;->createOnDeviceSpeechRecognizer(Landroid/content/Context;)Landroid/speech/SpeechRecognizer;

    move-result-object v2

    iput-object v2, p0, Lapp/flux/phone/AudioTools$Transcript;->recognizer:Landroid/speech/SpeechRecognizer;

    .line 157
    iget-object v2, p0, Lapp/flux/phone/AudioTools$Transcript;->recognizer:Landroid/speech/SpeechRecognizer;

    invoke-virtual {v2, p0}, Landroid/speech/SpeechRecognizer;->setRecognitionListener(Landroid/speech/RecognitionListener;)V

    .line 159
    new-instance v2, Landroid/content/Intent;

    const-string v5, "android.speech.action.RECOGNIZE_SPEECH"

    invoke-direct {v2, v5}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 161
    const-string v5, "android.speech.extra.LANGUAGE_MODEL"

    .line 162
    const-string v6, "free_form"

    .line 160
    invoke-virtual {v2, v5, v6}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v2

    .line 163
    const-string v5, "android.speech.extra.LANGUAGE"

    iget-object v6, p0, Lapp/flux/phone/AudioTools$Transcript;->language:Ljava/lang/String;

    invoke-virtual {v2, v5, v6}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v2

    .line 164
    const-string v5, "android.speech.extra.PREFER_OFFLINE"

    invoke-virtual {v2, v5, v4}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    move-result-object v2

    .line 165
    iget-object v5, p0, Lapp/flux/phone/AudioTools$Transcript;->read:Landroid/os/ParcelFileDescriptor;

    invoke-virtual {v2, v0, v5}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Landroid/os/Parcelable;)Landroid/content/Intent;

    move-result-object v2

    .line 166
    const-string v5, "android.speech.extra.AUDIO_SOURCE_SAMPLING_RATE"

    invoke-virtual {v2, v5, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    move-result-object v2

    .line 167
    const-string v3, "android.speech.extra.AUDIO_SOURCE_CHANNEL_COUNT"

    invoke-virtual {v2, v3, v4}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    move-result-object v2

    .line 169
    const-string v3, "android.speech.extra.AUDIO_SOURCE_ENCODING"

    .line 168
    const/4 v4, 0x2

    invoke-virtual {v2, v3, v4}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    move-result-object v2

    .line 171
    const-string v3, "android.speech.extra.SEGMENTED_SESSION"

    .line 170
    invoke-virtual {v2, v3, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    .line 158
    nop

    .line 172
    nop

    .line 173
    new-instance v2, Landroid/app/AlertDialog$Builder;

    iget-object v3, p0, Lapp/flux/phone/AudioTools$Transcript;->page:Lapp/flux/phone/Main;

    invoke-direct {v2, v3}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 174
    const-string v3, "Offline transcription"

    invoke-virtual {v2, v3}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v2

    .line 175
    const-string v3, "Reading audio\u2026"

    invoke-virtual {v2, v3}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v2

    .line 176
    const-string v3, "Cancel"

    const/4 v4, 0x0

    invoke-virtual {v2, v3, v4}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v2

    .line 177
    invoke-virtual {v2}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object v2

    .line 172
    iput-object v2, p0, Lapp/flux/phone/AudioTools$Transcript;->dialog:Landroid/app/AlertDialog;

    .line 178
    iget-object v2, p0, Lapp/flux/phone/AudioTools$Transcript;->dialog:Landroid/app/AlertDialog;

    new-instance v3, Lapp/flux/phone/AudioTools$Transcript$$ExternalSyntheticLambda1;

    invoke-direct {v3, p0}, Lapp/flux/phone/AudioTools$Transcript$$ExternalSyntheticLambda1;-><init>(Lapp/flux/phone/AudioTools$Transcript;)V

    invoke-virtual {v2, v3}, Landroid/app/AlertDialog;->setOnDismissListener(Landroid/content/DialogInterface$OnDismissListener;)V

    .line 179
    iget-object v2, p0, Lapp/flux/phone/AudioTools$Transcript;->dialog:Landroid/app/AlertDialog;

    invoke-virtual {v2}, Landroid/app/AlertDialog;->getWindow()Landroid/view/Window;

    move-result-object v2

    const/16 v3, 0x2000

    invoke-virtual {v2, v3}, Landroid/view/Window;->addFlags(I)V

    .line 180
    iget-object v2, p0, Lapp/flux/phone/AudioTools$Transcript;->dialog:Landroid/app/AlertDialog;

    invoke-virtual {v2}, Landroid/app/AlertDialog;->show()V

    .line 181
    iget-object v2, p0, Lapp/flux/phone/AudioTools$Transcript;->page:Lapp/flux/phone/Main;

    iput-object p0, v2, Lapp/flux/phone/Main;->activeTranscript:Lapp/flux/phone/AudioTools$Transcript;

    .line 182
    iget-object v2, p0, Lapp/flux/phone/AudioTools$Transcript;->recognizer:Landroid/speech/SpeechRecognizer;

    invoke-virtual {v2, v0}, Landroid/speech/SpeechRecognizer;->startListening(Landroid/content/Intent;)V

    .line 183
    sget-object v0, Lapp/flux/phone/Base;->pool:Ljava/util/concurrent/ExecutorService;

    .line 184
    new-instance v2, Lapp/flux/phone/AudioTools$Transcript$$ExternalSyntheticLambda2;

    invoke-direct {v2, p0}, Lapp/flux/phone/AudioTools$Transcript$$ExternalSyntheticLambda2;-><init>(Lapp/flux/phone/AudioTools$Transcript;)V

    .line 183
    invoke-interface {v0, v2}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 197
    goto :goto_0

    .line 150
    :catchall_0
    move-exception v0

    .line 151
    invoke-virtual {v2}, Landroid/media/MediaMetadataRetriever;->release()V

    .line 152
    throw v0
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    .line 197
    :catch_0
    move-exception v0

    .line 198
    iget-object v0, p0, Lapp/flux/phone/AudioTools$Transcript;->page:Lapp/flux/phone/Main;

    const-string v2, "This device cannot transcribe the file"

    invoke-virtual {v0, v2}, Lapp/flux/phone/Main;->toast(Ljava/lang/String;)V

    .line 199
    invoke-virtual {p0, v1}, Lapp/flux/phone/AudioTools$Transcript;->finish(Z)V

    .line 201
    :goto_0
    return-void

    .line 140
    :cond_1
    :goto_1
    iget-object v0, p0, Lapp/flux/phone/AudioTools$Transcript;->page:Lapp/flux/phone/Main;

    const-string v1, "On-device speech recognition unavailable"

    invoke-virtual {v0, v1}, Lapp/flux/phone/Main;->toast(Ljava/lang/String;)V

    .line 141
    return-void
.end method
