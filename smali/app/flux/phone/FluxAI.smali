.class final Lapp/flux/phone/FluxAI;
.super Ljava/lang/Object;
.source "FluxAI.java"


# static fields
.field static final STAR:I = 0xe838


# instance fields
.field body:Landroid/widget/LinearLayout;

.field dialog:Lapp/flux/phone/Base$CardDialog;

.field final p:Lapp/flux/phone/Base;

.field session:Lapp/flux/phone/CaptionSession;


# direct methods
.method constructor <init>(Lapp/flux/phone/Base;)V
    .locals 0

    .line 22
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 23
    iput-object p1, p0, Lapp/flux/phone/FluxAI;->p:Lapp/flux/phone/Base;

    .line 24
    return-void
.end method

.method static synthetic lambda$14(Ljava/lang/String;Lapp/flux/phone/Main;Ljava/io/File;Ljava/lang/String;)Z
    .locals 1

    .line 241
    const-string p2, ".m4a"

    invoke-virtual {p3, p2}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result p2

    if-eqz p2, :cond_0

    iget-object p1, p1, Lapp/flux/phone/Main;->prefs:Landroid/content/SharedPreferences;

    new-instance p2, Ljava/lang/StringBuilder;

    const-string v0, "clipKey."

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    const-string p3, ""

    invoke-interface {p1, p2, p3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method static synthetic lambda$15(Ljava/io/File;Ljava/io/File;)I
    .locals 2

    .line 243
    invoke-virtual {p1}, Ljava/io/File;->lastModified()J

    move-result-wide v0

    invoke-virtual {p0}, Ljava/io/File;->lastModified()J

    move-result-wide p0

    invoke-static {v0, v1, p0, p1}, Ljava/lang/Long;->compare(JJ)I

    move-result p0

    return p0
.end method

.method static synthetic lambda$51(Ljava/util/function/Consumer;Ljava/lang/String;)V
    .locals 0

    .line 550
    invoke-interface {p0, p1}, Ljava/util/function/Consumer;->accept(Ljava/lang/Object;)V

    return-void
.end method

.method static synthetic lambda$55(Ljava/util/function/Consumer;Ljava/lang/String;)V
    .locals 0

    .line 574
    invoke-interface {p0, p1}, Ljava/util/function/Consumer;->accept(Ljava/lang/Object;)V

    return-void
.end method

.method static synthetic lambda$56(Landroid/widget/TextView;)V
    .locals 1

    .line 578
    const-string v0, "Couldn\u2019t rewrite. Use the original reply."

    invoke-virtual {p0, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method


# virtual methods
.method action(Ljava/lang/String;Ljava/lang/Runnable;)Landroid/widget/TextView;
    .locals 5

    .line 68
    iget-object v0, p0, Lapp/flux/phone/FluxAI;->p:Lapp/flux/phone/Base;

    iget-object v1, p0, Lapp/flux/phone/FluxAI;->body:Landroid/widget/LinearLayout;

    iget-object v2, p0, Lapp/flux/phone/FluxAI;->p:Lapp/flux/phone/Base;

    iget-object v3, p0, Lapp/flux/phone/FluxAI;->p:Lapp/flux/phone/Base;

    iget v3, v3, Lapp/flux/phone/Base;->FG:I

    const/16 v4, 0x10

    invoke-virtual {v2, p1, v4, v3}, Lapp/flux/phone/Base;->left(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object p1

    const/4 v2, -0x1

    const/4 v3, -0x2

    invoke-virtual {v0, v1, p1, v2, v3}, Lapp/flux/phone/Base;->put(Landroid/widget/LinearLayout;Landroid/view/View;II)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    .line 69
    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 70
    iget-object v0, p0, Lapp/flux/phone/FluxAI;->p:Lapp/flux/phone/Base;

    const/high16 v1, 0x42540000    # 53.0f

    invoke-virtual {v0, v1}, Lapp/flux/phone/Base;->d(F)I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setMinimumHeight(I)V

    .line 71
    iget-object v0, p0, Lapp/flux/phone/FluxAI;->p:Lapp/flux/phone/Base;

    const/16 v1, 0x11

    const/16 v2, 0xc

    invoke-virtual {v0, p1, v1, v2}, Lapp/flux/phone/Base;->pad(Landroid/view/View;II)V

    .line 72
    iget-object v0, p0, Lapp/flux/phone/FluxAI;->p:Lapp/flux/phone/Base;

    iget-object v1, p0, Lapp/flux/phone/FluxAI;->p:Lapp/flux/phone/Base;

    iget v1, v1, Lapp/flux/phone/Base;->SOFT:I

    const/16 v2, 0x13

    invoke-virtual {v0, p1, v1, v2}, Lapp/flux/phone/Base;->bg(Landroid/view/View;II)V

    .line 73
    iget-object v0, p0, Lapp/flux/phone/FluxAI;->p:Lapp/flux/phone/Base;

    invoke-virtual {v0, p1, p2}, Lapp/flux/phone/Base;->click(Landroid/view/View;Ljava/lang/Runnable;)V

    .line 74
    iget-object p2, p0, Lapp/flux/phone/FluxAI;->p:Lapp/flux/phone/Base;

    iget-object v0, p0, Lapp/flux/phone/FluxAI;->body:Landroid/widget/LinearLayout;

    const/4 v1, 0x5

    invoke-virtual {p2, v0, v1}, Lapp/flux/phone/Base;->gap(Landroid/widget/LinearLayout;I)V

    .line 75
    return-object p1
.end method

.method ar()Z
    .locals 3

    .line 105
    iget-object v0, p0, Lapp/flux/phone/FluxAI;->p:Lapp/flux/phone/Base;

    iget-object v0, v0, Lapp/flux/phone/Base;->prefs:Landroid/content/SharedPreferences;

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/Locale;->getLanguage()Ljava/lang/String;

    move-result-object v1

    const-string v2, "ar"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    const-string v2, "aiArabic"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    return v0
.end method

.method calendar(Ljava/lang/String;)V
    .locals 4

    .line 452
    :try_start_0
    iget-object v0, p0, Lapp/flux/phone/FluxAI;->p:Lapp/flux/phone/Base;

    .line 453
    new-instance v1, Landroid/content/Intent;

    const-string v2, "android.intent.action.INSERT"

    sget-object v3, Landroid/provider/CalendarContract$Events;->CONTENT_URI:Landroid/net/Uri;

    invoke-direct {v1, v2, v3}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    .line 454
    const-string v2, "title"

    invoke-virtual {v1, v2, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object p1

    .line 452
    invoke-virtual {v0, p1}, Lapp/flux/phone/Base;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 455
    goto :goto_0

    :catch_0
    move-exception p1

    .line 456
    iget-object p1, p0, Lapp/flux/phone/FluxAI;->p:Lapp/flux/phone/Base;

    const-string v0, "No calendar available"

    invoke-virtual {p1, v0}, Lapp/flux/phone/Base;->toast(Ljava/lang/String;)V

    .line 458
    :goto_0
    return-void
.end method

.method close()V
    .locals 2

    .line 31
    iget-object v0, p0, Lapp/flux/phone/FluxAI;->session:Lapp/flux/phone/CaptionSession;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 32
    iget-object v0, p0, Lapp/flux/phone/FluxAI;->session:Lapp/flux/phone/CaptionSession;

    invoke-virtual {v0}, Lapp/flux/phone/CaptionSession;->stop()V

    .line 33
    iput-object v1, p0, Lapp/flux/phone/FluxAI;->session:Lapp/flux/phone/CaptionSession;

    .line 35
    :cond_0
    iget-object v0, p0, Lapp/flux/phone/FluxAI;->dialog:Lapp/flux/phone/Base$CardDialog;

    if-eqz v0, :cond_1

    .line 36
    iget-object v0, p0, Lapp/flux/phone/FluxAI;->dialog:Lapp/flux/phone/Base$CardDialog;

    invoke-virtual {v0}, Lapp/flux/phone/Base$CardDialog;->dismiss()V

    .line 37
    iput-object v1, p0, Lapp/flux/phone/FluxAI;->dialog:Lapp/flux/phone/Base$CardDialog;

    .line 39
    :cond_1
    return-void
.end method

.method cloud(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/widget/TextView;)V
    .locals 7

    .line 192
    invoke-static {}, Lapp/flux/phone/Brain;->enabled()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 193
    :cond_0
    iget-object v6, p0, Lapp/flux/phone/FluxAI;->dialog:Lapp/flux/phone/Base$CardDialog;

    .line 194
    nop

    .line 195
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string p1, "  \u00b7  OpenAI"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 196
    new-instance v0, Lapp/flux/phone/FluxAI$$ExternalSyntheticLambda18;

    move-object v1, v0

    move-object v2, p0

    move-object v3, p4

    move-object v4, p2

    move-object v5, p3

    invoke-direct/range {v1 .. v6}, Lapp/flux/phone/FluxAI$$ExternalSyntheticLambda18;-><init>(Lapp/flux/phone/FluxAI;Landroid/widget/TextView;Ljava/lang/String;Ljava/lang/String;Lapp/flux/phone/Base$CardDialog;)V

    .line 194
    invoke-virtual {p0, p1, v0}, Lapp/flux/phone/FluxAI;->action(Ljava/lang/String;Ljava/lang/Runnable;)Landroid/widget/TextView;

    .line 215
    return-void
.end method

.method connect()V
    .locals 2

    .line 169
    const-string v0, "Connected tools"

    const-string v1, "Optional OpenAI API"

    invoke-virtual {p0, v0, v1}, Lapp/flux/phone/FluxAI;->sheet(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 170
    :cond_0
    nop

    .line 171
    nop

    .line 170
    const-string v0, "Use your own API key. Usage may cost money. Flux holds the key in memory for up to 30 minutes. Only actions marked OpenAI send text, including the selected transcript or live speech segments. Audio stays on this device. Get everyone\u2019s permission first."

    invoke-virtual {p0, v0}, Lapp/flux/phone/FluxAI;->text(Ljava/lang/String;)Landroid/widget/TextView;

    .line 175
    const-string v0, "API key"

    const/4 v1, 0x1

    invoke-virtual {p0, v0, v1}, Lapp/flux/phone/FluxAI;->field(Ljava/lang/String;Z)Landroid/widget/EditText;

    move-result-object v0

    .line 176
    nop

    .line 177
    nop

    .line 178
    new-instance v1, Lapp/flux/phone/FluxAI$$ExternalSyntheticLambda14;

    invoke-direct {v1, p0, v0}, Lapp/flux/phone/FluxAI$$ExternalSyntheticLambda14;-><init>(Lapp/flux/phone/FluxAI;Landroid/widget/EditText;)V

    .line 176
    const-string v0, "Enable connected tools"

    invoke-virtual {p0, v0, v1}, Lapp/flux/phone/FluxAI;->primary(Ljava/lang/String;Ljava/lang/Runnable;)V

    .line 188
    new-instance v0, Lapp/flux/phone/FluxAI$$ExternalSyntheticLambda15;

    invoke-direct {v0, p0}, Lapp/flux/phone/FluxAI$$ExternalSyntheticLambda15;-><init>(Lapp/flux/phone/FluxAI;)V

    const-string v1, "Stay offline"

    invoke-virtual {p0, v1, v0}, Lapp/flux/phone/FluxAI;->action(Ljava/lang/String;Ljava/lang/Runnable;)Landroid/widget/TextView;

    .line 189
    return-void
.end method

.method field(Ljava/lang/String;Z)Landroid/widget/EditText;
    .locals 4

    .line 86
    new-instance v0, Landroid/widget/EditText;

    iget-object v1, p0, Lapp/flux/phone/FluxAI;->p:Lapp/flux/phone/Base;

    invoke-direct {v0, v1}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    .line 87
    iget-object v1, p0, Lapp/flux/phone/FluxAI;->p:Lapp/flux/phone/Base;

    iget v1, v1, Lapp/flux/phone/Base;->FG:I

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setTextColor(I)V

    .line 88
    iget-object v1, p0, Lapp/flux/phone/FluxAI;->p:Lapp/flux/phone/Base;

    iget v1, v1, Lapp/flux/phone/Base;->DIM:I

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setHintTextColor(I)V

    .line 89
    const/high16 v1, 0x41800000    # 16.0f

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setTextSize(F)V

    .line 90
    invoke-virtual {v0, p1}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    .line 91
    const/4 p1, 0x1

    invoke-virtual {v0, p1}, Landroid/widget/EditText;->setSingleLine(Z)V

    .line 92
    iget-object p1, p0, Lapp/flux/phone/FluxAI;->p:Lapp/flux/phone/Base;

    iget-object v1, p0, Lapp/flux/phone/FluxAI;->p:Lapp/flux/phone/Base;

    iget v1, v1, Lapp/flux/phone/Base;->CARD:I

    const/16 v2, 0x14

    invoke-virtual {p1, v0, v1, v2}, Lapp/flux/phone/Base;->bg(Landroid/view/View;II)V

    .line 93
    iget-object p1, p0, Lapp/flux/phone/FluxAI;->p:Lapp/flux/phone/Base;

    const/16 v1, 0x10

    const/16 v2, 0xa

    invoke-virtual {p1, v0, v1, v2}, Lapp/flux/phone/Base;->pad(Landroid/view/View;II)V

    .line 94
    const/16 p1, 0x8

    if-eqz p2, :cond_0

    .line 95
    const/16 p2, 0x81

    invoke-virtual {v0, p2}, Landroid/widget/EditText;->setInputType(I)V

    .line 96
    invoke-virtual {v0, p1}, Landroid/widget/EditText;->setImportantForAutofill(I)V

    .line 97
    const/high16 p2, 0x1000000

    invoke-virtual {v0, p2}, Landroid/widget/EditText;->setImeOptions(I)V

    .line 99
    :cond_0
    iget-object p2, p0, Lapp/flux/phone/FluxAI;->p:Lapp/flux/phone/Base;

    iget-object v1, p0, Lapp/flux/phone/FluxAI;->body:Landroid/widget/LinearLayout;

    const/4 v2, -0x1

    const/16 v3, 0x38

    invoke-virtual {p2, v1, v0, v2, v3}, Lapp/flux/phone/Base;->put(Landroid/widget/LinearLayout;Landroid/view/View;II)Landroid/view/View;

    .line 100
    iget-object p2, p0, Lapp/flux/phone/FluxAI;->p:Lapp/flux/phone/Base;

    iget-object v1, p0, Lapp/flux/phone/FluxAI;->body:Landroid/widget/LinearLayout;

    invoke-virtual {p2, v1, p1}, Lapp/flux/phone/Base;->gap(Landroid/widget/LinearLayout;I)V

    .line 101
    return-object v0
.end method

.method home()V
    .locals 3

    .line 117
    iget-object v0, p0, Lapp/flux/phone/FluxAI;->p:Lapp/flux/phone/Base;

    check-cast v0, Lapp/flux/phone/Main;

    .line 118
    invoke-static {}, Lapp/flux/phone/Brain;->enabled()Z

    move-result v1

    if-eqz v1, :cond_0

    const-string v1, "Connected tools available"

    goto :goto_0

    :cond_0
    const-string v1, "On device"

    :goto_0
    const-string v2, "Flux AI"

    invoke-virtual {p0, v2, v1}, Lapp/flux/phone/FluxAI;->sheet(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_1

    return-void

    .line 119
    :cond_1
    nop

    .line 120
    nop

    .line 121
    new-instance v1, Lapp/flux/phone/FluxAI$$ExternalSyntheticLambda6;

    invoke-direct {v1, p0, v0}, Lapp/flux/phone/FluxAI$$ExternalSyntheticLambda6;-><init>(Lapp/flux/phone/FluxAI;Lapp/flux/phone/Main;)V

    .line 119
    const-string v2, "Explore call recordings"

    invoke-virtual {p0, v2, v1}, Lapp/flux/phone/FluxAI;->primary(Ljava/lang/String;Ljava/lang/Runnable;)V

    .line 125
    nop

    .line 126
    nop

    .line 127
    new-instance v1, Lapp/flux/phone/FluxAI$$ExternalSyntheticLambda7;

    invoke-direct {v1, p0, v0}, Lapp/flux/phone/FluxAI$$ExternalSyntheticLambda7;-><init>(Lapp/flux/phone/FluxAI;Lapp/flux/phone/Main;)V

    .line 125
    const-string v2, "Search by voice"

    invoke-virtual {p0, v2, v1}, Lapp/flux/phone/FluxAI;->action(Ljava/lang/String;Ljava/lang/Runnable;)Landroid/widget/TextView;

    .line 131
    nop

    .line 132
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Speech and replies  \u00b7  "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Lapp/flux/phone/FluxAI;->language()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 133
    new-instance v2, Lapp/flux/phone/FluxAI$$ExternalSyntheticLambda8;

    invoke-direct {v2, p0}, Lapp/flux/phone/FluxAI$$ExternalSyntheticLambda8;-><init>(Lapp/flux/phone/FluxAI;)V

    .line 131
    invoke-virtual {p0, v1, v2}, Lapp/flux/phone/FluxAI;->action(Ljava/lang/String;Ljava/lang/Runnable;)Landroid/widget/TextView;

    .line 137
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v1, Lapp/flux/phone/FluxAI$$ExternalSyntheticLambda9;

    invoke-direct {v1, v0}, Lapp/flux/phone/FluxAI$$ExternalSyntheticLambda9;-><init>(Lapp/flux/phone/Main;)V

    const-string v0, "Download speech models"

    invoke-virtual {p0, v0, v1}, Lapp/flux/phone/FluxAI;->action(Ljava/lang/String;Ljava/lang/Runnable;)Landroid/widget/TextView;

    .line 138
    const-string v0, "Smart replies"

    const-string v1, "aiReplies"

    const/4 v2, 0x1

    invoke-virtual {p0, v0, v1, v2}, Lapp/flux/phone/FluxAI;->toggle(Ljava/lang/String;Ljava/lang/String;Z)V

    .line 139
    const-string v0, "Scam cues in captions"

    const-string v1, "aiRisk"

    invoke-virtual {p0, v0, v1, v2}, Lapp/flux/phone/FluxAI;->toggle(Ljava/lang/String;Ljava/lang/String;Z)V

    .line 140
    const-string v0, "Auto-title after transcription"

    const-string v1, "aiTitles"

    invoke-virtual {p0, v0, v1, v2}, Lapp/flux/phone/FluxAI;->toggle(Ljava/lang/String;Ljava/lang/String;Z)V

    .line 141
    nop

    .line 142
    invoke-static {}, Lapp/flux/phone/Brain;->enabled()Z

    move-result v0

    if-eqz v0, :cond_2

    const-string v0, "Disconnect OpenAI"

    goto :goto_1

    :cond_2
    const-string v0, "Connect OpenAI for 30 minutes"

    .line 143
    :goto_1
    new-instance v1, Lapp/flux/phone/FluxAI$$ExternalSyntheticLambda10;

    invoke-direct {v1, p0}, Lapp/flux/phone/FluxAI$$ExternalSyntheticLambda10;-><init>(Lapp/flux/phone/FluxAI;)V

    .line 141
    invoke-virtual {p0, v0, v1}, Lapp/flux/phone/FluxAI;->action(Ljava/lang/String;Ljava/lang/Runnable;)Landroid/widget/TextView;

    .line 149
    nop

    .line 150
    nop

    .line 149
    const-string v0, "Open a recording for highlights, questions and reminders. Open contact details for a call brief. During a call, choose More \u2192 Flux AI for captions and translation."

    invoke-virtual {p0, v0}, Lapp/flux/phone/FluxAI;->text(Ljava/lang/String;)Landroid/widget/TextView;

    .line 152
    nop

    .line 153
    nop

    .line 152
    const-string v0, "Offline tools use Android speech and translation models, sentence ranking and keyword rules. Check important details. Speech services and language availability vary by device."

    invoke-virtual {p0, v0}, Lapp/flux/phone/FluxAI;->text(Ljava/lang/String;)Landroid/widget/TextView;

    .line 156
    return-void
.end method

.method synthetic lambda$0$app-flux-phone-FluxAI(Lapp/flux/phone/Base$CardDialog;Landroid/content/DialogInterface;)V
    .locals 0

    .line 51
    iget-object p2, p0, Lapp/flux/phone/FluxAI;->dialog:Lapp/flux/phone/Base$CardDialog;

    if-ne p2, p1, :cond_0

    invoke-virtual {p0}, Lapp/flux/phone/FluxAI;->close()V

    .line 52
    :cond_0
    return-void
.end method

.method synthetic lambda$1$app-flux-phone-FluxAI(Lapp/flux/phone/Main;)V
    .locals 0

    .line 122
    invoke-virtual {p0}, Lapp/flux/phone/FluxAI;->close()V

    .line 123
    invoke-virtual {p1}, Lapp/flux/phone/Main;->recordings()V

    .line 124
    return-void
.end method

.method synthetic lambda$10$app-flux-phone-FluxAI(Ljava/lang/String;Ljava/lang/String;Lapp/flux/phone/Base$CardDialog;Landroid/widget/TextView;)V
    .locals 1

    .line 204
    :try_start_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string p1, " Reply in "

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p0}, Lapp/flux/phone/FluxAI;->language()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, "."

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1, p2}, Lapp/flux/phone/Brain;->ask(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 205
    goto :goto_0

    :catch_0
    move-exception p1

    .line 206
    const-string p1, "Couldn\u2019t complete request. Check connection, key and API access."

    .line 208
    :goto_0
    nop

    .line 209
    iget-object p2, p0, Lapp/flux/phone/FluxAI;->p:Lapp/flux/phone/Base;

    .line 210
    new-instance v0, Lapp/flux/phone/FluxAI$$ExternalSyntheticLambda17;

    invoke-direct {v0, p0, p3, p4, p1}, Lapp/flux/phone/FluxAI$$ExternalSyntheticLambda17;-><init>(Lapp/flux/phone/FluxAI;Lapp/flux/phone/Base$CardDialog;Landroid/widget/TextView;Ljava/lang/String;)V

    .line 209
    invoke-virtual {p2, v0}, Lapp/flux/phone/Base;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 213
    return-void
.end method

.method synthetic lambda$11$app-flux-phone-FluxAI(Lapp/flux/phone/Base$CardDialog;Landroid/widget/TextView;Ljava/lang/String;)V
    .locals 1

    .line 211
    iget-object v0, p0, Lapp/flux/phone/FluxAI;->dialog:Lapp/flux/phone/Base$CardDialog;

    if-ne v0, p1, :cond_0

    invoke-virtual {p0}, Lapp/flux/phone/FluxAI;->locked()Z

    move-result p1

    if-nez p1, :cond_0

    invoke-virtual {p2, p3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 212
    :cond_0
    return-void
.end method

.method synthetic lambda$12$app-flux-phone-FluxAI(Lapp/flux/phone/Main$P;)V
    .locals 0

    .line 220
    invoke-virtual {p0, p1}, Lapp/flux/phone/FluxAI;->prepare(Lapp/flux/phone/Main$P;)V

    return-void
.end method

.method synthetic lambda$13$app-flux-phone-FluxAI(Ljava/lang/String;Lapp/flux/phone/Main;Lapp/flux/phone/Base$CardDialog;Landroid/widget/TextView;Lapp/flux/phone/Main$P;)V
    .locals 10

    .line 233
    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    .line 234
    iget-object v0, p0, Lapp/flux/phone/FluxAI;->p:Lapp/flux/phone/Base;

    iget-object v0, v0, Lapp/flux/phone/Base;->prefs:Landroid/content/SharedPreferences;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "note."

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, ""

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 235
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 236
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v3, "Notes\n"

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-interface {v5, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 238
    :cond_0
    invoke-static {p2}, Lapp/flux/phone/Recorder;->library(Landroid/content/Context;)Ljava/io/File;

    move-result-object v0

    .line 240
    new-instance v1, Lapp/flux/phone/FluxAI$$ExternalSyntheticLambda40;

    invoke-direct {v1, p1, p2}, Lapp/flux/phone/FluxAI$$ExternalSyntheticLambda40;-><init>(Ljava/lang/String;Lapp/flux/phone/Main;)V

    .line 239
    invoke-virtual {v0, v1}, Ljava/io/File;->listFiles(Ljava/io/FilenameFilter;)[Ljava/io/File;

    move-result-object p1

    .line 237
    nop

    .line 242
    if-eqz p1, :cond_4

    .line 243
    new-instance v0, Lapp/flux/phone/FluxAI$$ExternalSyntheticLambda41;

    invoke-direct {v0}, Lapp/flux/phone/FluxAI$$ExternalSyntheticLambda41;-><init>()V

    invoke-static {p1, v0}, Ljava/util/Arrays;->sort([Ljava/lang/Object;Ljava/util/Comparator;)V

    .line 244
    nop

    .line 245
    array-length v0, p1

    const/4 v1, 0x0

    move v3, v1

    :goto_0
    if-lt v1, v0, :cond_1

    goto :goto_2

    :cond_1
    aget-object v4, p1, v1

    .line 246
    iget-object v7, p2, Lapp/flux/phone/Main;->prefs:Landroid/content/SharedPreferences;

    new-instance v8, Ljava/lang/StringBuilder;

    const-string v9, "text."

    invoke-direct {v8, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-interface {v7, v8, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v7

    .line 247
    invoke-virtual {v7}, Ljava/lang/String;->isEmpty()Z

    move-result v8

    if-eqz v8, :cond_2

    goto :goto_1

    .line 248
    :cond_2
    const/4 v8, 0x2

    invoke-static {v7, v2, v8}, Lapp/flux/phone/Insights;->ranked(Ljava/lang/String;Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v7

    .line 249
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-virtual {p2, v4}, Lapp/flux/phone/Main;->clipDate(Ljava/io/File;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    invoke-direct {v8, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v4, "\n"

    invoke-virtual {v8, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-interface {v5, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 250
    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 251
    add-int/lit8 v3, v3, 0x1

    const/4 v4, 0x3

    if-ne v3, v4, :cond_3

    goto :goto_2

    .line 245
    :cond_3
    :goto_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 254
    :cond_4
    :goto_2
    iget-object p1, p0, Lapp/flux/phone/FluxAI;->p:Lapp/flux/phone/Base;

    .line 255
    new-instance v8, Lapp/flux/phone/FluxAI$$ExternalSyntheticLambda42;

    move-object v0, v8

    move-object v1, p0

    move-object v2, p3

    move-object v3, p2

    move-object v4, p4

    move-object v7, p5

    invoke-direct/range {v0 .. v7}, Lapp/flux/phone/FluxAI$$ExternalSyntheticLambda42;-><init>(Lapp/flux/phone/FluxAI;Lapp/flux/phone/Base$CardDialog;Lapp/flux/phone/Main;Landroid/widget/TextView;Ljava/util/List;Ljava/lang/StringBuilder;Lapp/flux/phone/Main$P;)V

    .line 254
    invoke-virtual {p1, v8}, Lapp/flux/phone/Base;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 279
    return-void
.end method

.method synthetic lambda$16$app-flux-phone-FluxAI(Lapp/flux/phone/Base$CardDialog;Lapp/flux/phone/Main;Landroid/widget/TextView;Ljava/util/List;Ljava/lang/StringBuilder;Lapp/flux/phone/Main$P;)V
    .locals 1

    .line 256
    iget-object v0, p0, Lapp/flux/phone/FluxAI;->dialog:Lapp/flux/phone/Base$CardDialog;

    if-ne p1, v0, :cond_3

    invoke-virtual {p0}, Lapp/flux/phone/FluxAI;->locked()Z

    move-result p1

    if-nez p1, :cond_3

    invoke-virtual {p2}, Lapp/flux/phone/Main;->locked()Z

    move-result p1

    if-eqz p1, :cond_0

    goto :goto_2

    .line 257
    :cond_0
    const/16 p1, 0x8

    invoke-virtual {p3, p1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 258
    invoke-interface {p4}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p3

    if-nez p3, :cond_2

    .line 259
    invoke-virtual {p5}, Ljava/lang/StringBuilder;->length()I

    move-result p1

    if-nez p1, :cond_1

    .line 260
    nop

    .line 261
    nop

    .line 260
    const-string p1, "No notes or transcripts for this number yet. Transcribe a previous recording to see highlights here."

    invoke-virtual {p0, p1}, Lapp/flux/phone/FluxAI;->text(Ljava/lang/String;)Landroid/widget/TextView;

    .line 262
    goto :goto_1

    .line 264
    :cond_1
    const-string p1, ""

    invoke-virtual {p0, p1}, Lapp/flux/phone/FluxAI;->text(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object p1

    .line 265
    nop

    .line 266
    nop

    .line 267
    nop

    .line 269
    invoke-virtual {p5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    .line 270
    nop

    .line 265
    const-string p4, "Prepare talking points"

    const-string p5, "Make a short call brief with unresolved tasks from the notes and highlights."

    invoke-virtual {p0, p4, p5, p3, p1}, Lapp/flux/phone/FluxAI;->cloud(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/widget/TextView;)V

    .line 272
    :goto_1
    nop

    .line 273
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p3, "Call "

    invoke-direct {p1, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p3, p6, Lapp/flux/phone/Main$P;->name:Ljava/lang/String;

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 274
    new-instance p3, Lapp/flux/phone/FluxAI$$ExternalSyntheticLambda51;

    invoke-direct {p3, p0, p2, p6}, Lapp/flux/phone/FluxAI$$ExternalSyntheticLambda51;-><init>(Lapp/flux/phone/FluxAI;Lapp/flux/phone/Main;Lapp/flux/phone/Main$P;)V

    .line 272
    invoke-virtual {p0, p1, p3}, Lapp/flux/phone/FluxAI;->primary(Ljava/lang/String;Ljava/lang/Runnable;)V

    .line 278
    return-void

    .line 258
    :cond_2
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Ljava/lang/String;

    invoke-virtual {p0, p3}, Lapp/flux/phone/FluxAI;->text(Ljava/lang/String;)Landroid/widget/TextView;

    goto :goto_0

    .line 256
    :cond_3
    :goto_2
    return-void
.end method

.method synthetic lambda$17$app-flux-phone-FluxAI(Lapp/flux/phone/Main;Lapp/flux/phone/Main$P;)V
    .locals 0

    .line 275
    invoke-virtual {p0}, Lapp/flux/phone/FluxAI;->close()V

    .line 276
    iget-object p2, p2, Lapp/flux/phone/Main$P;->num:Ljava/lang/String;

    invoke-virtual {p1, p2}, Lapp/flux/phone/Main;->dial(Ljava/lang/String;)V

    .line 277
    return-void
.end method

.method synthetic lambda$18$app-flux-phone-FluxAI(Lapp/flux/phone/Main;Ljava/io/File;Ljava/lang/String;)V
    .locals 1

    .line 294
    invoke-virtual {p0}, Lapp/flux/phone/FluxAI;->close()V

    .line 295
    invoke-virtual {p1}, Lapp/flux/phone/Main;->locked()Z

    move-result v0

    if-nez v0, :cond_0

    invoke-virtual {p2}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_0

    new-instance v0, Lapp/flux/phone/AudioTools$Transcript;

    invoke-direct {v0, p1, p2, p3}, Lapp/flux/phone/AudioTools$Transcript;-><init>(Lapp/flux/phone/Main;Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v0}, Lapp/flux/phone/AudioTools$Transcript;->start()V

    .line 296
    :cond_0
    return-void
.end method

.method synthetic lambda$19$app-flux-phone-FluxAI(Ljava/io/File;)V
    .locals 0

    .line 302
    invoke-virtual {p0, p1}, Lapp/flux/phone/FluxAI;->recording(Ljava/io/File;)V

    return-void
.end method

.method synthetic lambda$2$app-flux-phone-FluxAI(Lapp/flux/phone/Main;)V
    .locals 0

    .line 128
    invoke-virtual {p0}, Lapp/flux/phone/FluxAI;->close()V

    .line 129
    invoke-virtual {p1}, Lapp/flux/phone/Main;->voiceQuery()V

    .line 130
    return-void
.end method

.method synthetic lambda$20$app-flux-phone-FluxAI(Ljava/io/File;)V
    .locals 0

    .line 312
    invoke-virtual {p0, p1}, Lapp/flux/phone/FluxAI;->transcribe(Ljava/io/File;)V

    return-void
.end method

.method synthetic lambda$21$app-flux-phone-FluxAI(Ljava/lang/String;Lapp/flux/phone/Base$CardDialog;Ljava/io/File;Landroid/widget/TextView;Ljava/lang/String;Lapp/flux/phone/Main;)V
    .locals 13

    .line 320
    const-string v0, ""

    const/4 v1, 0x3

    move-object v8, p1

    invoke-static {p1, v0, v1}, Lapp/flux/phone/Insights;->ranked(Ljava/lang/String;Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v7

    invoke-static {p1}, Lapp/flux/phone/Insights;->title(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    .line 321
    move-object v0, p0

    iget-object v1, v0, Lapp/flux/phone/FluxAI;->p:Lapp/flux/phone/Base;

    .line 322
    new-instance v12, Lapp/flux/phone/FluxAI$$ExternalSyntheticLambda27;

    move-object v2, v12

    move-object v3, p0

    move-object v4, p2

    move-object/from16 v5, p3

    move-object/from16 v6, p4

    move-object/from16 v10, p5

    move-object/from16 v11, p6

    invoke-direct/range {v2 .. v11}, Lapp/flux/phone/FluxAI$$ExternalSyntheticLambda27;-><init>(Lapp/flux/phone/FluxAI;Lapp/flux/phone/Base$CardDialog;Ljava/io/File;Landroid/widget/TextView;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lapp/flux/phone/Main;)V

    .line 321
    invoke-virtual {v1, v12}, Lapp/flux/phone/Base;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 353
    return-void
.end method

.method synthetic lambda$22$app-flux-phone-FluxAI(Lapp/flux/phone/Base$CardDialog;Ljava/io/File;Landroid/widget/TextView;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lapp/flux/phone/Main;)V
    .locals 6

    .line 323
    iget-object v0, p0, Lapp/flux/phone/FluxAI;->dialog:Lapp/flux/phone/Base$CardDialog;

    if-ne p1, v0, :cond_1

    invoke-virtual {p0}, Lapp/flux/phone/FluxAI;->locked()Z

    move-result p1

    if-nez p1, :cond_1

    invoke-virtual {p2}, Ljava/io/File;->exists()Z

    move-result p1

    if-nez p1, :cond_0

    goto :goto_0

    .line 324
    :cond_0
    invoke-virtual {p3, p4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 325
    nop

    .line 326
    nop

    .line 327
    nop

    .line 328
    nop

    .line 329
    nop

    .line 325
    const-string p1, "Summarize transcript"

    const-string p4, "Give a short summary with decisions, commitments and next steps."

    invoke-virtual {p0, p1, p4, p5, p3}, Lapp/flux/phone/FluxAI;->cloud(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/widget/TextView;)V

    .line 330
    new-instance p1, Lapp/flux/phone/FluxAI$$ExternalSyntheticLambda0;

    invoke-direct {p1, p0, p2, p5}, Lapp/flux/phone/FluxAI$$ExternalSyntheticLambda0;-><init>(Lapp/flux/phone/FluxAI;Ljava/io/File;Ljava/lang/String;)V

    const-string p3, "Ask Flux"

    invoke-virtual {p0, p3, p1}, Lapp/flux/phone/FluxAI;->primary(Ljava/lang/String;Ljava/lang/Runnable;)V

    .line 331
    new-instance p1, Lapp/flux/phone/FluxAI$$ExternalSyntheticLambda1;

    invoke-direct {p1, p0, p2, p5}, Lapp/flux/phone/FluxAI$$ExternalSyntheticLambda1;-><init>(Lapp/flux/phone/FluxAI;Ljava/io/File;Ljava/lang/String;)V

    const-string p3, "Suggested reminders"

    invoke-virtual {p0, p3, p1}, Lapp/flux/phone/FluxAI;->action(Ljava/lang/String;Ljava/lang/Runnable;)Landroid/widget/TextView;

    .line 332
    new-instance p1, Lapp/flux/phone/FluxAI$$ExternalSyntheticLambda2;

    invoke-direct {p1, p0, p2, p5}, Lapp/flux/phone/FluxAI$$ExternalSyntheticLambda2;-><init>(Lapp/flux/phone/FluxAI;Ljava/io/File;Ljava/lang/String;)V

    const-string p3, "Translate transcript"

    invoke-virtual {p0, p3, p1}, Lapp/flux/phone/FluxAI;->action(Ljava/lang/String;Ljava/lang/Runnable;)Landroid/widget/TextView;

    .line 334
    nop

    .line 335
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p3, "Rename to \u201c"

    invoke-direct {p1, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p3, "\u201d"

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 336
    new-instance p3, Lapp/flux/phone/FluxAI$$ExternalSyntheticLambda3;

    move-object v0, p3

    move-object v1, p0

    move-object v2, p2

    move-object v3, p7

    move-object v4, p6

    move-object v5, p8

    invoke-direct/range {v0 .. v5}, Lapp/flux/phone/FluxAI$$ExternalSyntheticLambda3;-><init>(Lapp/flux/phone/FluxAI;Ljava/io/File;Ljava/lang/String;Ljava/lang/String;Lapp/flux/phone/Main;)V

    .line 334
    invoke-virtual {p0, p1, p3}, Lapp/flux/phone/FluxAI;->action(Ljava/lang/String;Ljava/lang/Runnable;)Landroid/widget/TextView;

    .line 343
    nop

    .line 344
    nop

    .line 345
    new-instance p1, Lapp/flux/phone/FluxAI$$ExternalSyntheticLambda4;

    invoke-direct {p1, p0, p8, p2, p5}, Lapp/flux/phone/FluxAI$$ExternalSyntheticLambda4;-><init>(Lapp/flux/phone/FluxAI;Lapp/flux/phone/Main;Ljava/io/File;Ljava/lang/String;)V

    .line 343
    const-string p3, "Read transcript"

    invoke-virtual {p0, p3, p1}, Lapp/flux/phone/FluxAI;->action(Ljava/lang/String;Ljava/lang/Runnable;)Landroid/widget/TextView;

    .line 351
    new-instance p1, Lapp/flux/phone/FluxAI$$ExternalSyntheticLambda5;

    invoke-direct {p1, p0, p2}, Lapp/flux/phone/FluxAI$$ExternalSyntheticLambda5;-><init>(Lapp/flux/phone/FluxAI;Ljava/io/File;)V

    const-string p2, "Transcribe again"

    invoke-virtual {p0, p2, p1}, Lapp/flux/phone/FluxAI;->action(Ljava/lang/String;Ljava/lang/Runnable;)Landroid/widget/TextView;

    .line 352
    return-void

    .line 323
    :cond_1
    :goto_0
    return-void
.end method

.method synthetic lambda$23$app-flux-phone-FluxAI(Ljava/io/File;Ljava/lang/String;)V
    .locals 0

    .line 330
    invoke-virtual {p0, p1, p2}, Lapp/flux/phone/FluxAI;->question(Ljava/io/File;Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$24$app-flux-phone-FluxAI(Ljava/io/File;Ljava/lang/String;)V
    .locals 0

    .line 331
    invoke-virtual {p0, p1, p2}, Lapp/flux/phone/FluxAI;->tasks(Ljava/io/File;Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$25$app-flux-phone-FluxAI(Ljava/io/File;Ljava/lang/String;)V
    .locals 0

    .line 332
    invoke-virtual {p0, p1, p2}, Lapp/flux/phone/FluxAI;->translate(Ljava/io/File;Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$26$app-flux-phone-FluxAI(Ljava/io/File;Ljava/lang/String;Ljava/lang/String;Lapp/flux/phone/Main;)V
    .locals 3

    .line 337
    invoke-virtual {p1}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 338
    iget-object v0, p0, Lapp/flux/phone/FluxAI;->p:Lapp/flux/phone/Base;

    iget-object v0, v0, Lapp/flux/phone/Base;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "clipLabel."

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-interface {v0, p2, p3}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p2

    invoke-interface {p2}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 339
    invoke-virtual {p4}, Lapp/flux/phone/Main;->loadClips()V

    .line 340
    invoke-virtual {p0, p1}, Lapp/flux/phone/FluxAI;->recording(Ljava/io/File;)V

    .line 342
    :cond_0
    return-void
.end method

.method synthetic lambda$27$app-flux-phone-FluxAI(Lapp/flux/phone/Main;Ljava/io/File;Ljava/lang/String;)V
    .locals 1

    .line 346
    const-string v0, "Transcript"

    invoke-virtual {p1, p2}, Lapp/flux/phone/Main;->clipTitle(Ljava/io/File;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, v0, p1}, Lapp/flux/phone/FluxAI;->sheet(Ljava/lang/String;Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 347
    new-instance p1, Lapp/flux/phone/FluxAI$$ExternalSyntheticLambda38;

    invoke-direct {p1, p0, p2}, Lapp/flux/phone/FluxAI$$ExternalSyntheticLambda38;-><init>(Lapp/flux/phone/FluxAI;Ljava/io/File;)V

    const-string p2, "Back to insights"

    invoke-virtual {p0, p2, p1}, Lapp/flux/phone/FluxAI;->action(Ljava/lang/String;Ljava/lang/Runnable;)Landroid/widget/TextView;

    .line 348
    invoke-virtual {p0, p3}, Lapp/flux/phone/FluxAI;->text(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object p1

    const/4 p2, 0x1

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setTextIsSelectable(Z)V

    .line 350
    :cond_0
    return-void
.end method

.method synthetic lambda$28$app-flux-phone-FluxAI(Ljava/io/File;)V
    .locals 0

    .line 347
    invoke-virtual {p0, p1}, Lapp/flux/phone/FluxAI;->recording(Ljava/io/File;)V

    return-void
.end method

.method synthetic lambda$29$app-flux-phone-FluxAI(Ljava/io/File;)V
    .locals 0

    .line 351
    invoke-virtual {p0, p1}, Lapp/flux/phone/FluxAI;->transcribe(Ljava/io/File;)V

    return-void
.end method

.method synthetic lambda$3$app-flux-phone-FluxAI()V
    .locals 3

    .line 134
    iget-object v0, p0, Lapp/flux/phone/FluxAI;->p:Lapp/flux/phone/Base;

    iget-object v0, v0, Lapp/flux/phone/Base;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-virtual {p0}, Lapp/flux/phone/FluxAI;->ar()Z

    move-result v1

    xor-int/lit8 v1, v1, 0x1

    const-string v2, "aiArabic"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 135
    invoke-virtual {p0}, Lapp/flux/phone/FluxAI;->home()V

    .line 136
    return-void
.end method

.method synthetic lambda$30$app-flux-phone-FluxAI(Landroid/widget/EditText;Landroid/widget/TextView;Ljava/lang/String;)V
    .locals 2

    .line 363
    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    .line 364
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    .line 365
    const-string v0, "Finding passages\u2026"

    invoke-virtual {p2, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 366
    sget-object v0, Lapp/flux/phone/Base;->pool:Ljava/util/concurrent/ExecutorService;

    .line 367
    new-instance v1, Lapp/flux/phone/FluxAI$$ExternalSyntheticLambda16;

    invoke-direct {v1, p0, p3, p1, p2}, Lapp/flux/phone/FluxAI$$ExternalSyntheticLambda16;-><init>(Lapp/flux/phone/FluxAI;Ljava/lang/String;Ljava/lang/String;Landroid/widget/TextView;)V

    .line 366
    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 377
    :cond_0
    return-void
.end method

.method synthetic lambda$31$app-flux-phone-FluxAI(Ljava/lang/String;Ljava/lang/String;Landroid/widget/TextView;)V
    .locals 1

    .line 368
    const/4 v0, 0x3

    invoke-static {p1, p2, v0}, Lapp/flux/phone/Insights;->ranked(Ljava/lang/String;Ljava/lang/String;I)Ljava/lang/String;

    move-result-object p1

    .line 369
    iget-object p2, p0, Lapp/flux/phone/FluxAI;->p:Lapp/flux/phone/Base;

    .line 370
    new-instance v0, Lapp/flux/phone/FluxAI$$ExternalSyntheticLambda43;

    invoke-direct {v0, p0, p3, p1}, Lapp/flux/phone/FluxAI$$ExternalSyntheticLambda43;-><init>(Lapp/flux/phone/FluxAI;Landroid/widget/TextView;Ljava/lang/String;)V

    .line 369
    invoke-virtual {p2, v0}, Lapp/flux/phone/Base;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 375
    return-void
.end method

.method synthetic lambda$32$app-flux-phone-FluxAI(Landroid/widget/TextView;Ljava/lang/String;)V
    .locals 2

    .line 371
    invoke-virtual {p1}, Landroid/widget/TextView;->isAttachedToWindow()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 372
    invoke-virtual {p0}, Lapp/flux/phone/FluxAI;->locked()Z

    move-result v0

    if-nez v0, :cond_0

    .line 373
    invoke-virtual {p1}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v0

    invoke-interface {v0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "Finding passages\u2026"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 374
    :cond_0
    return-void
.end method

.method synthetic lambda$33$app-flux-phone-FluxAI(Landroid/widget/EditText;Landroid/widget/TextView;Ljava/lang/String;)V
    .locals 2

    .line 382
    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    .line 383
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    .line 384
    nop

    .line 385
    nop

    .line 386
    nop

    .line 388
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Question\n"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, "\nTranscript\n"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 384
    const-string p3, "Answer the question from the provided transcript only. Cite one short excerpt. If unknown say so."

    invoke-virtual {p0, p2, p3, p1}, Lapp/flux/phone/FluxAI;->request(Landroid/widget/TextView;Ljava/lang/String;Ljava/lang/String;)V

    .line 389
    :cond_0
    return-void
.end method

.method synthetic lambda$34$app-flux-phone-FluxAI(Ljava/io/File;)V
    .locals 0

    .line 390
    invoke-virtual {p0, p1}, Lapp/flux/phone/FluxAI;->recording(Ljava/io/File;)V

    return-void
.end method

.method synthetic lambda$35$app-flux-phone-FluxAI(Ljava/lang/String;Ljava/lang/String;Lapp/flux/phone/Base$CardDialog;Landroid/widget/TextView;)V
    .locals 1

    .line 401
    :try_start_0
    invoke-static {p1, p2}, Lapp/flux/phone/Brain;->ask(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 402
    goto :goto_0

    :catch_0
    move-exception p1

    .line 403
    const-string p1, "Request failed. Check your connection and API access."

    .line 405
    :goto_0
    nop

    .line 406
    iget-object p2, p0, Lapp/flux/phone/FluxAI;->p:Lapp/flux/phone/Base;

    .line 407
    new-instance v0, Lapp/flux/phone/FluxAI$$ExternalSyntheticLambda44;

    invoke-direct {v0, p0, p3, p4, p1}, Lapp/flux/phone/FluxAI$$ExternalSyntheticLambda44;-><init>(Lapp/flux/phone/FluxAI;Lapp/flux/phone/Base$CardDialog;Landroid/widget/TextView;Ljava/lang/String;)V

    .line 406
    invoke-virtual {p2, v0}, Lapp/flux/phone/Base;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 410
    return-void
.end method

.method synthetic lambda$36$app-flux-phone-FluxAI(Lapp/flux/phone/Base$CardDialog;Landroid/widget/TextView;Ljava/lang/String;)V
    .locals 1

    .line 408
    iget-object v0, p0, Lapp/flux/phone/FluxAI;->dialog:Lapp/flux/phone/Base$CardDialog;

    if-ne v0, p1, :cond_0

    invoke-virtual {p0}, Lapp/flux/phone/FluxAI;->locked()Z

    move-result p1

    if-nez p1, :cond_0

    invoke-virtual {p2, p3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 409
    :cond_0
    return-void
.end method

.method synthetic lambda$37$app-flux-phone-FluxAI(Landroid/widget/EditText;Ljava/lang/String;)V
    .locals 2

    .line 420
    nop

    .line 421
    nop

    .line 422
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Find the most important agreed action. Return just a short calendar title including any date mentioned, in "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 424
    invoke-virtual {p0}, Lapp/flux/phone/FluxAI;->language()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 425
    const-string v1, ". Return an empty string if none."

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 422
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 426
    nop

    .line 420
    invoke-virtual {p0, p1, v0, p2}, Lapp/flux/phone/FluxAI;->request(Landroid/widget/TextView;Ljava/lang/String;Ljava/lang/String;)V

    .line 426
    return-void
.end method

.method synthetic lambda$38$app-flux-phone-FluxAI(Landroid/widget/EditText;)V
    .locals 1

    .line 430
    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    .line 431
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    const-string v0, "Working\u2026"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    const-string v0, "Request failed"

    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 432
    invoke-virtual {p0, p1}, Lapp/flux/phone/FluxAI;->calendar(Ljava/lang/String;)V

    .line 433
    :cond_0
    return-void
.end method

.method synthetic lambda$39$app-flux-phone-FluxAI(Ljava/lang/String;)V
    .locals 0

    .line 440
    invoke-virtual {p0, p1}, Lapp/flux/phone/FluxAI;->calendar(Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$40$app-flux-phone-FluxAI(Landroid/widget/EditText;)V
    .locals 1

    .line 445
    invoke-virtual {p1}, Landroid/widget/EditText;->length()I

    move-result v0

    if-lez v0, :cond_0

    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lapp/flux/phone/FluxAI;->calendar(Ljava/lang/String;)V

    .line 446
    :cond_0
    return-void
.end method

.method synthetic lambda$41$app-flux-phone-FluxAI(Ljava/io/File;)V
    .locals 0

    .line 447
    invoke-virtual {p0, p1}, Lapp/flux/phone/FluxAI;->recording(Ljava/io/File;)V

    return-void
.end method

.method synthetic lambda$42$app-flux-phone-FluxAI(Landroid/widget/TextView;Ljava/lang/String;)V
    .locals 1

    .line 463
    const/4 v0, 0x0

    invoke-virtual {p0, p1, p2, v0}, Lapp/flux/phone/FluxAI;->local(Landroid/widget/TextView;Ljava/lang/String;Z)V

    return-void
.end method

.method synthetic lambda$43$app-flux-phone-FluxAI(Landroid/widget/TextView;Ljava/lang/String;)V
    .locals 1

    .line 464
    const/4 v0, 0x1

    invoke-virtual {p0, p1, p2, v0}, Lapp/flux/phone/FluxAI;->local(Landroid/widget/TextView;Ljava/lang/String;Z)V

    return-void
.end method

.method synthetic lambda$44$app-flux-phone-FluxAI(Ljava/io/File;)V
    .locals 0

    .line 466
    invoke-virtual {p0, p1}, Lapp/flux/phone/FluxAI;->recording(Ljava/io/File;)V

    return-void
.end method

.method synthetic lambda$45$app-flux-phone-FluxAI(Lapp/flux/phone/Base$CardDialog;Landroid/widget/TextView;Ljava/lang/String;)V
    .locals 1

    .line 477
    iget-object v0, p0, Lapp/flux/phone/FluxAI;->dialog:Lapp/flux/phone/Base$CardDialog;

    if-ne v0, p1, :cond_0

    invoke-virtual {p2, p3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 478
    :cond_0
    return-void
.end method

.method synthetic lambda$46$app-flux-phone-FluxAI(Landroid/telecom/Call;)V
    .locals 3

    .line 489
    iget-object v0, p0, Lapp/flux/phone/FluxAI;->p:Lapp/flux/phone/Base;

    iget-object v0, v0, Lapp/flux/phone/Base;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-virtual {p0}, Lapp/flux/phone/FluxAI;->ar()Z

    move-result v1

    xor-int/lit8 v1, v1, 0x1

    const-string v2, "aiArabic"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 490
    invoke-virtual {p0, p1}, Lapp/flux/phone/FluxAI;->live(Landroid/telecom/Call;)V

    .line 491
    return-void
.end method

.method synthetic lambda$47$app-flux-phone-FluxAI(Landroid/telecom/Call;)V
    .locals 1

    .line 492
    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Lapp/flux/phone/FluxAI;->start(Landroid/telecom/Call;I)V

    return-void
.end method

.method synthetic lambda$48$app-flux-phone-FluxAI(Landroid/telecom/Call;)V
    .locals 1

    .line 494
    const/4 v0, 0x1

    invoke-virtual {p0, p1, v0}, Lapp/flux/phone/FluxAI;->start(Landroid/telecom/Call;I)V

    return-void
.end method

.method synthetic lambda$49$app-flux-phone-FluxAI(Landroid/telecom/Call;)V
    .locals 1

    .line 497
    const/4 v0, 0x2

    invoke-virtual {p0, p1, v0}, Lapp/flux/phone/FluxAI;->start(Landroid/telecom/Call;I)V

    return-void
.end method

.method synthetic lambda$5$app-flux-phone-FluxAI()V
    .locals 1

    .line 144
    invoke-static {}, Lapp/flux/phone/Brain;->enabled()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 145
    const-string v0, ""

    invoke-static {v0}, Lapp/flux/phone/Brain;->connect(Ljava/lang/String;)V

    .line 146
    invoke-virtual {p0}, Lapp/flux/phone/FluxAI;->home()V

    .line 147
    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Lapp/flux/phone/FluxAI;->connect()V

    .line 148
    :goto_0
    return-void
.end method

.method synthetic lambda$52$app-flux-phone-FluxAI(Landroid/widget/TextView;Ljava/lang/String;Lapp/flux/phone/Base$CardDialog;Landroid/widget/TextView;Ljava/util/function/Consumer;)V
    .locals 9

    .line 557
    invoke-virtual {p0}, Lapp/flux/phone/FluxAI;->locked()Z

    move-result v0

    if-nez v0, :cond_1

    invoke-static {}, Lapp/flux/phone/Brain;->enabled()Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 558
    :cond_0
    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setEnabled(Z)V

    .line 559
    const-string v0, "Writing\u2026"

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 560
    sget-object v0, Lapp/flux/phone/Brain;->jobs:Ljava/util/concurrent/ExecutorService;

    .line 561
    new-instance v8, Lapp/flux/phone/FluxAI$$ExternalSyntheticLambda11;

    move-object v1, v8

    move-object v2, p0

    move-object v3, p2

    move-object v4, p3

    move-object v5, p1

    move-object v6, p4

    move-object v7, p5

    invoke-direct/range {v1 .. v7}, Lapp/flux/phone/FluxAI$$ExternalSyntheticLambda11;-><init>(Lapp/flux/phone/FluxAI;Ljava/lang/String;Lapp/flux/phone/Base$CardDialog;Landroid/widget/TextView;Landroid/widget/TextView;Ljava/util/function/Consumer;)V

    .line 560
    invoke-interface {v0, v8}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 581
    return-void

    .line 557
    :cond_1
    :goto_0
    return-void
.end method

.method synthetic lambda$53$app-flux-phone-FluxAI(Ljava/lang/String;Lapp/flux/phone/Base$CardDialog;Landroid/widget/TextView;Landroid/widget/TextView;Ljava/util/function/Consumer;)V
    .locals 8

    .line 565
    :try_start_0
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Rewrite this unavailable reply in friendly "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 566
    invoke-virtual {p0}, Lapp/flux/phone/FluxAI;->language()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 567
    const-string v1, " in under 25 words. Output only SMS text."

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 565
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 568
    nop

    .line 564
    invoke-static {v0, p1}, Lapp/flux/phone/Brain;->ask(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 563
    nop

    .line 569
    iget-object p1, p0, Lapp/flux/phone/FluxAI;->p:Lapp/flux/phone/Base;

    .line 570
    new-instance v0, Lapp/flux/phone/FluxAI$$ExternalSyntheticLambda31;

    move-object v1, v0

    move-object v2, p0

    move-object v3, p2

    move-object v5, p3

    move-object v6, p4

    move-object v7, p5

    invoke-direct/range {v1 .. v7}, Lapp/flux/phone/FluxAI$$ExternalSyntheticLambda31;-><init>(Lapp/flux/phone/FluxAI;Lapp/flux/phone/Base$CardDialog;Ljava/lang/String;Landroid/widget/TextView;Landroid/widget/TextView;Ljava/util/function/Consumer;)V

    .line 569
    invoke-virtual {p1, v0}, Lapp/flux/phone/Base;->runOnUiThread(Ljava/lang/Runnable;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 577
    goto :goto_0

    :catch_0
    move-exception p1

    .line 578
    iget-object p1, p0, Lapp/flux/phone/FluxAI;->p:Lapp/flux/phone/Base;

    new-instance p2, Lapp/flux/phone/FluxAI$$ExternalSyntheticLambda32;

    invoke-direct {p2, p3}, Lapp/flux/phone/FluxAI$$ExternalSyntheticLambda32;-><init>(Landroid/widget/TextView;)V

    invoke-virtual {p1, p2}, Lapp/flux/phone/Base;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 580
    :goto_0
    return-void
.end method

.method synthetic lambda$54$app-flux-phone-FluxAI(Lapp/flux/phone/Base$CardDialog;Ljava/lang/String;Landroid/widget/TextView;Landroid/widget/TextView;Ljava/util/function/Consumer;)V
    .locals 0

    .line 571
    invoke-virtual {p1}, Lapp/flux/phone/Base$CardDialog;->isShowing()Z

    move-result p1

    if-eqz p1, :cond_0

    invoke-virtual {p0}, Lapp/flux/phone/FluxAI;->locked()Z

    move-result p1

    if-nez p1, :cond_0

    invoke-virtual {p2}, Ljava/lang/String;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_0

    .line 572
    const-string p1, "Tap the suggestion to review in Messages"

    invoke-virtual {p3, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 573
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p3, "\u2726  "

    invoke-direct {p1, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p4, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 574
    iget-object p1, p0, Lapp/flux/phone/FluxAI;->p:Lapp/flux/phone/Base;

    new-instance p3, Lapp/flux/phone/FluxAI$$ExternalSyntheticLambda19;

    invoke-direct {p3, p5, p2}, Lapp/flux/phone/FluxAI$$ExternalSyntheticLambda19;-><init>(Ljava/util/function/Consumer;Ljava/lang/String;)V

    invoke-virtual {p1, p4, p3}, Lapp/flux/phone/Base;->click(Landroid/view/View;Ljava/lang/Runnable;)V

    .line 576
    :cond_0
    return-void
.end method

.method synthetic lambda$6$app-flux-phone-FluxAI(Ljava/lang/String;Z)V
    .locals 1

    .line 163
    iget-object v0, p0, Lapp/flux/phone/FluxAI;->p:Lapp/flux/phone/Base;

    iget-object v0, v0, Lapp/flux/phone/Base;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    xor-int/lit8 p2, p2, 0x1

    invoke-interface {v0, p1, p2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 164
    invoke-virtual {p0}, Lapp/flux/phone/FluxAI;->home()V

    .line 165
    return-void
.end method

.method synthetic lambda$7$app-flux-phone-FluxAI(Landroid/widget/EditText;)V
    .locals 3

    .line 179
    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    .line 180
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    const/16 v2, 0xc

    if-ge v1, v2, :cond_0

    .line 181
    iget-object p1, p0, Lapp/flux/phone/FluxAI;->p:Lapp/flux/phone/Base;

    const-string v0, "Enter a valid API key"

    invoke-virtual {p1, v0}, Lapp/flux/phone/Base;->toast(Ljava/lang/String;)V

    .line 182
    return-void

    .line 184
    :cond_0
    invoke-static {v0}, Lapp/flux/phone/Brain;->connect(Ljava/lang/String;)V

    .line 185
    const-string v0, ""

    invoke-virtual {p1, v0}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 186
    invoke-virtual {p0}, Lapp/flux/phone/FluxAI;->home()V

    .line 187
    return-void
.end method

.method synthetic lambda$9$app-flux-phone-FluxAI(Landroid/widget/TextView;Ljava/lang/String;Ljava/lang/String;Lapp/flux/phone/Base$CardDialog;)V
    .locals 8

    .line 197
    invoke-static {}, Lapp/flux/phone/Brain;->enabled()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-virtual {p0}, Lapp/flux/phone/FluxAI;->locked()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 198
    :cond_0
    const-string v0, "Working\u2026"

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 199
    iget-object v0, p0, Lapp/flux/phone/FluxAI;->dialog:Lapp/flux/phone/Base$CardDialog;

    iget-object v0, v0, Lapp/flux/phone/Base$CardDialog;->surface:Landroid/widget/ScrollView;

    const/4 v1, 0x0

    invoke-virtual {v0, v1, v1}, Landroid/widget/ScrollView;->smoothScrollTo(II)V

    .line 200
    sget-object v0, Lapp/flux/phone/Brain;->jobs:Ljava/util/concurrent/ExecutorService;

    .line 201
    new-instance v7, Lapp/flux/phone/FluxAI$$ExternalSyntheticLambda30;

    move-object v1, v7

    move-object v2, p0

    move-object v3, p2

    move-object v4, p3

    move-object v5, p4

    move-object v6, p1

    invoke-direct/range {v1 .. v6}, Lapp/flux/phone/FluxAI$$ExternalSyntheticLambda30;-><init>(Lapp/flux/phone/FluxAI;Ljava/lang/String;Ljava/lang/String;Lapp/flux/phone/Base$CardDialog;Landroid/widget/TextView;)V

    .line 200
    invoke-interface {v0, v7}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 214
    return-void

    .line 197
    :cond_1
    :goto_0
    return-void
.end method

.method lang()Ljava/lang/String;
    .locals 1

    .line 109
    invoke-virtual {p0}, Lapp/flux/phone/FluxAI;->ar()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "ar-IQ"

    goto :goto_0

    :cond_0
    const-string v0, "en-US"

    :goto_0
    return-object v0
.end method

.method language()Ljava/lang/String;
    .locals 1

    .line 113
    invoke-virtual {p0}, Lapp/flux/phone/FluxAI;->ar()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "Arabic"

    goto :goto_0

    :cond_0
    const-string v0, "English"

    :goto_0
    return-object v0
.end method

.method live(Landroid/telecom/Call;)V
    .locals 3

    .line 482
    const-string v0, "Flux AI"

    const-string v1, "Live call assistance"

    invoke-virtual {p0, v0, v1}, Lapp/flux/phone/FluxAI;->sheet(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 483
    :cond_0
    nop

    .line 484
    nop

    .line 483
    const-string v0, "Use only with everyone\u2019s permission. Captions use the call audio channel while this panel stays open. Stop recording first. Live text isn\u2019t saved."

    invoke-virtual {p0, v0}, Lapp/flux/phone/FluxAI;->text(Ljava/lang/String;)Landroid/widget/TextView;

    .line 486
    nop

    .line 487
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Speech  \u00b7  "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Lapp/flux/phone/FluxAI;->language()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 488
    new-instance v1, Lapp/flux/phone/FluxAI$$ExternalSyntheticLambda34;

    invoke-direct {v1, p0, p1}, Lapp/flux/phone/FluxAI$$ExternalSyntheticLambda34;-><init>(Lapp/flux/phone/FluxAI;Landroid/telecom/Call;)V

    .line 486
    invoke-virtual {p0, v0, v1}, Lapp/flux/phone/FluxAI;->action(Ljava/lang/String;Ljava/lang/Runnable;)Landroid/widget/TextView;

    .line 492
    new-instance v0, Lapp/flux/phone/FluxAI$$ExternalSyntheticLambda35;

    invoke-direct {v0, p0, p1}, Lapp/flux/phone/FluxAI$$ExternalSyntheticLambda35;-><init>(Lapp/flux/phone/FluxAI;Landroid/telecom/Call;)V

    const-string v1, "Start live captions"

    invoke-virtual {p0, v1, v0}, Lapp/flux/phone/FluxAI;->primary(Ljava/lang/String;Ljava/lang/Runnable;)V

    .line 493
    invoke-virtual {p0}, Lapp/flux/phone/FluxAI;->ar()Z

    move-result v0

    if-eqz v0, :cond_1

    const-string v0, "\u0627\u0644\u0639\u0631\u0628\u064a\u0629 \u2192 English"

    goto :goto_0

    :cond_1
    const-string v0, "English \u2192 \u0627\u0644\u0639\u0631\u0628\u064a\u0629"

    .line 494
    :goto_0
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Translate locally  \u00b7  "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Lapp/flux/phone/FluxAI$$ExternalSyntheticLambda36;

    invoke-direct {v1, p0, p1}, Lapp/flux/phone/FluxAI$$ExternalSyntheticLambda36;-><init>(Lapp/flux/phone/FluxAI;Landroid/telecom/Call;)V

    invoke-virtual {p0, v0, v1}, Lapp/flux/phone/FluxAI;->action(Ljava/lang/String;Ljava/lang/Runnable;)Landroid/widget/TextView;

    .line 495
    invoke-static {}, Lapp/flux/phone/Brain;->enabled()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 496
    const-string v0, "OpenAI translation sends each finalized caption to OpenAI and may incur charges."

    invoke-virtual {p0, v0}, Lapp/flux/phone/FluxAI;->text(Ljava/lang/String;)Landroid/widget/TextView;

    .line 497
    new-instance v0, Lapp/flux/phone/FluxAI$$ExternalSyntheticLambda37;

    invoke-direct {v0, p0, p1}, Lapp/flux/phone/FluxAI$$ExternalSyntheticLambda37;-><init>(Lapp/flux/phone/FluxAI;Landroid/telecom/Call;)V

    const-string p1, "Translate  \u00b7  OpenAI"

    invoke-virtual {p0, p1, v0}, Lapp/flux/phone/FluxAI;->action(Ljava/lang/String;Ljava/lang/Runnable;)Landroid/widget/TextView;

    .line 499
    :cond_2
    nop

    .line 500
    iget-object p1, p0, Lapp/flux/phone/FluxAI;->p:Lapp/flux/phone/Base;

    iget-object p1, p1, Lapp/flux/phone/Base;->prefs:Landroid/content/SharedPreferences;

    const-string v0, "aiRisk"

    const/4 v1, 0x1

    invoke-interface {p1, v0, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p1

    if-eqz p1, :cond_3

    .line 501
    const-string p1, "Scam cues are on. Keyword warnings may miss scams or flag harmless speech."

    goto :goto_1

    .line 502
    :cond_3
    const-string p1, "Scam cues are off."

    .line 499
    :goto_1
    invoke-virtual {p0, p1}, Lapp/flux/phone/FluxAI;->text(Ljava/lang/String;)Landroid/widget/TextView;

    .line 503
    return-void
.end method

.method local(Landroid/widget/TextView;Ljava/lang/String;Z)V
    .locals 3

    .line 470
    iget-object v0, p0, Lapp/flux/phone/FluxAI;->dialog:Lapp/flux/phone/Base$CardDialog;

    .line 471
    const-string v1, "Translating\u2026"

    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 473
    iget-object v1, p0, Lapp/flux/phone/FluxAI;->p:Lapp/flux/phone/Base;

    .line 474
    nop

    .line 475
    nop

    .line 476
    new-instance v2, Lapp/flux/phone/FluxAI$$ExternalSyntheticLambda33;

    invoke-direct {v2, p0, v0, p1}, Lapp/flux/phone/FluxAI$$ExternalSyntheticLambda33;-><init>(Lapp/flux/phone/FluxAI;Lapp/flux/phone/Base$CardDialog;Landroid/widget/TextView;)V

    .line 472
    invoke-static {v1, p2, p3, v2}, Lapp/flux/phone/DeviceTranslation;->run(Lapp/flux/phone/Base;Ljava/lang/String;ZLjava/util/function/Consumer;)V

    .line 479
    return-void
.end method

.method locked()Z
    .locals 2

    .line 27
    iget-object v0, p0, Lapp/flux/phone/FluxAI;->p:Lapp/flux/phone/Base;

    const-class v1, Landroid/app/KeyguardManager;

    invoke-virtual {v0, v1}, Lapp/flux/phone/Base;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/KeyguardManager;

    invoke-virtual {v0}, Landroid/app/KeyguardManager;->isKeyguardLocked()Z

    move-result v0

    return v0
.end method

.method prepare(Lapp/flux/phone/Main$P;)V
    .locals 9

    .line 218
    iget-object v0, p0, Lapp/flux/phone/FluxAI;->p:Lapp/flux/phone/Base;

    move-object v4, v0

    check-cast v4, Lapp/flux/phone/Main;

    .line 219
    invoke-virtual {v4}, Lapp/flux/phone/Main;->locked()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 220
    new-instance v0, Lapp/flux/phone/FluxAI$$ExternalSyntheticLambda21;

    invoke-direct {v0, p0, p1}, Lapp/flux/phone/FluxAI$$ExternalSyntheticLambda21;-><init>(Lapp/flux/phone/FluxAI;Lapp/flux/phone/Main$P;)V

    invoke-virtual {v4, v0}, Lapp/flux/phone/Main;->authenticate(Ljava/lang/Runnable;)V

    .line 221
    return-void

    .line 223
    :cond_0
    const-string v0, "Call brief"

    iget-object v1, p1, Lapp/flux/phone/Main$P;->name:Ljava/lang/String;

    invoke-virtual {p0, v0, v1}, Lapp/flux/phone/FluxAI;->sheet(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_1

    return-void

    .line 224
    :cond_1
    iget-object v0, p1, Lapp/flux/phone/Main$P;->num:Ljava/lang/String;

    invoke-virtual {v4, v0}, Lapp/flux/phone/Main;->phoneKey(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 225
    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 226
    invoke-virtual {p0}, Lapp/flux/phone/FluxAI;->close()V

    .line 227
    return-void

    .line 229
    :cond_2
    const-string v0, "Reviewing previous calls\u2026"

    invoke-virtual {p0, v0}, Lapp/flux/phone/FluxAI;->text(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v6

    .line 230
    iget-object v5, p0, Lapp/flux/phone/FluxAI;->dialog:Lapp/flux/phone/Base$CardDialog;

    .line 231
    sget-object v0, Lapp/flux/phone/Base;->pool:Ljava/util/concurrent/ExecutorService;

    .line 232
    new-instance v8, Lapp/flux/phone/FluxAI$$ExternalSyntheticLambda22;

    move-object v1, v8

    move-object v2, p0

    move-object v7, p1

    invoke-direct/range {v1 .. v7}, Lapp/flux/phone/FluxAI$$ExternalSyntheticLambda22;-><init>(Lapp/flux/phone/FluxAI;Ljava/lang/String;Lapp/flux/phone/Main;Lapp/flux/phone/Base$CardDialog;Landroid/widget/TextView;Lapp/flux/phone/Main$P;)V

    .line 231
    invoke-interface {v0, v8}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 280
    return-void
.end method

.method primary(Ljava/lang/String;Ljava/lang/Runnable;)V
    .locals 2

    .line 79
    invoke-virtual {p0, p1, p2}, Lapp/flux/phone/FluxAI;->action(Ljava/lang/String;Ljava/lang/Runnable;)Landroid/widget/TextView;

    move-result-object p1

    .line 80
    iget-object p2, p0, Lapp/flux/phone/FluxAI;->p:Lapp/flux/phone/Base;

    iget-object v0, p0, Lapp/flux/phone/FluxAI;->p:Lapp/flux/phone/Base;

    iget v0, v0, Lapp/flux/phone/Base;->accent:I

    const/16 v1, 0x1a

    invoke-virtual {p2, p1, v0, v1}, Lapp/flux/phone/Base;->bg(Landroid/view/View;II)V

    .line 81
    iget-object p2, p0, Lapp/flux/phone/FluxAI;->p:Lapp/flux/phone/Base;

    iget p2, p2, Lapp/flux/phone/Base;->onAccent:I

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 82
    const/16 p2, 0x11

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setGravity(I)V

    .line 83
    return-void
.end method

.method question(Ljava/io/File;Ljava/lang/String;)V
    .locals 4

    .line 357
    const-string v0, "Ask Flux"

    const-string v1, "Search this transcript"

    invoke-virtual {p0, v0, v1}, Lapp/flux/phone/FluxAI;->sheet(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 358
    :cond_0
    const-string v0, "What did we agree on?"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Lapp/flux/phone/FluxAI;->field(Ljava/lang/String;Z)Landroid/widget/EditText;

    move-result-object v0

    .line 359
    const-string v1, "Offline answers show matching passages."

    invoke-virtual {p0, v1}, Lapp/flux/phone/FluxAI;->text(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v1

    .line 360
    nop

    .line 361
    nop

    .line 362
    new-instance v2, Lapp/flux/phone/FluxAI$$ExternalSyntheticLambda24;

    invoke-direct {v2, p0, v0, v1, p2}, Lapp/flux/phone/FluxAI$$ExternalSyntheticLambda24;-><init>(Lapp/flux/phone/FluxAI;Landroid/widget/EditText;Landroid/widget/TextView;Ljava/lang/String;)V

    .line 360
    const-string v3, "Find passages"

    invoke-virtual {p0, v3, v2}, Lapp/flux/phone/FluxAI;->primary(Ljava/lang/String;Ljava/lang/Runnable;)V

    .line 378
    invoke-static {}, Lapp/flux/phone/Brain;->enabled()Z

    move-result v2

    if-eqz v2, :cond_1

    .line 379
    nop

    .line 380
    nop

    .line 381
    new-instance v2, Lapp/flux/phone/FluxAI$$ExternalSyntheticLambda25;

    invoke-direct {v2, p0, v0, v1, p2}, Lapp/flux/phone/FluxAI$$ExternalSyntheticLambda25;-><init>(Lapp/flux/phone/FluxAI;Landroid/widget/EditText;Landroid/widget/TextView;Ljava/lang/String;)V

    .line 379
    const-string p2, "Ask about transcript  \u00b7  OpenAI"

    invoke-virtual {p0, p2, v2}, Lapp/flux/phone/FluxAI;->action(Ljava/lang/String;Ljava/lang/Runnable;)Landroid/widget/TextView;

    .line 390
    :cond_1
    new-instance p2, Lapp/flux/phone/FluxAI$$ExternalSyntheticLambda26;

    invoke-direct {p2, p0, p1}, Lapp/flux/phone/FluxAI$$ExternalSyntheticLambda26;-><init>(Lapp/flux/phone/FluxAI;Ljava/io/File;)V

    const-string p1, "Back to insights"

    invoke-virtual {p0, p1, p2}, Lapp/flux/phone/FluxAI;->action(Ljava/lang/String;Ljava/lang/Runnable;)Landroid/widget/TextView;

    .line 391
    return-void
.end method

.method recording(Ljava/io/File;)V
    .locals 10

    .line 300
    iget-object v0, p0, Lapp/flux/phone/FluxAI;->p:Lapp/flux/phone/Base;

    move-object v8, v0

    check-cast v8, Lapp/flux/phone/Main;

    .line 301
    invoke-virtual {v8}, Lapp/flux/phone/Main;->locked()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 302
    new-instance v0, Lapp/flux/phone/FluxAI$$ExternalSyntheticLambda45;

    invoke-direct {v0, p0, p1}, Lapp/flux/phone/FluxAI$$ExternalSyntheticLambda45;-><init>(Lapp/flux/phone/FluxAI;Ljava/io/File;)V

    invoke-virtual {v8, v0}, Lapp/flux/phone/Main;->authenticate(Ljava/lang/Runnable;)V

    .line 303
    return-void

    .line 305
    :cond_0
    invoke-virtual {p1}, Ljava/io/File;->exists()Z

    move-result v0

    if-nez v0, :cond_1

    return-void

    .line 306
    :cond_1
    invoke-virtual {p1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v7

    iget-object v0, p0, Lapp/flux/phone/FluxAI;->p:Lapp/flux/phone/Base;

    iget-object v0, v0, Lapp/flux/phone/Base;->prefs:Landroid/content/SharedPreferences;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "text."

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, ""

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v3

    .line 307
    const-string v0, "Flux AI"

    invoke-virtual {v8, p1}, Lapp/flux/phone/Main;->clipTitle(Ljava/io/File;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v0, v1}, Lapp/flux/phone/FluxAI;->sheet(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_2

    return-void

    .line 308
    :cond_2
    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_3

    .line 309
    nop

    .line 310
    nop

    .line 309
    const-string v0, "Create a transcript first to unlock summaries, titles, Ask Flux and suggested reminders."

    invoke-virtual {p0, v0}, Lapp/flux/phone/FluxAI;->text(Ljava/lang/String;)Landroid/widget/TextView;

    .line 312
    new-instance v0, Lapp/flux/phone/FluxAI$$ExternalSyntheticLambda46;

    invoke-direct {v0, p0, p1}, Lapp/flux/phone/FluxAI$$ExternalSyntheticLambda46;-><init>(Lapp/flux/phone/FluxAI;Ljava/io/File;)V

    const-string p1, "Transcribe on device"

    invoke-virtual {p0, p1, v0}, Lapp/flux/phone/FluxAI;->primary(Ljava/lang/String;Ljava/lang/Runnable;)V

    .line 313
    return-void

    .line 315
    :cond_3
    const-string v0, "Finding highlights\u2026"

    invoke-virtual {p0, v0}, Lapp/flux/phone/FluxAI;->text(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v6

    .line 316
    const/4 v0, 0x1

    invoke-virtual {v6, v0}, Landroid/widget/TextView;->setTextIsSelectable(Z)V

    .line 317
    iget-object v4, p0, Lapp/flux/phone/FluxAI;->dialog:Lapp/flux/phone/Base$CardDialog;

    .line 318
    sget-object v0, Lapp/flux/phone/Base;->pool:Ljava/util/concurrent/ExecutorService;

    .line 319
    new-instance v9, Lapp/flux/phone/FluxAI$$ExternalSyntheticLambda47;

    move-object v1, v9

    move-object v2, p0

    move-object v5, p1

    invoke-direct/range {v1 .. v8}, Lapp/flux/phone/FluxAI$$ExternalSyntheticLambda47;-><init>(Lapp/flux/phone/FluxAI;Ljava/lang/String;Lapp/flux/phone/Base$CardDialog;Ljava/io/File;Landroid/widget/TextView;Ljava/lang/String;Lapp/flux/phone/Main;)V

    .line 318
    invoke-interface {v0, v9}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 354
    return-void
.end method

.method request(Landroid/widget/TextView;Ljava/lang/String;Ljava/lang/String;)V
    .locals 8

    .line 394
    iget-object v4, p0, Lapp/flux/phone/FluxAI;->dialog:Lapp/flux/phone/Base$CardDialog;

    .line 395
    invoke-virtual {p0}, Lapp/flux/phone/FluxAI;->locked()Z

    move-result v0

    if-nez v0, :cond_1

    invoke-static {}, Lapp/flux/phone/Brain;->enabled()Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 396
    :cond_0
    const-string v0, "Working\u2026"

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 397
    sget-object v6, Lapp/flux/phone/Brain;->jobs:Ljava/util/concurrent/ExecutorService;

    .line 398
    new-instance v7, Lapp/flux/phone/FluxAI$$ExternalSyntheticLambda39;

    move-object v0, v7

    move-object v1, p0

    move-object v2, p2

    move-object v3, p3

    move-object v5, p1

    invoke-direct/range {v0 .. v5}, Lapp/flux/phone/FluxAI$$ExternalSyntheticLambda39;-><init>(Lapp/flux/phone/FluxAI;Ljava/lang/String;Ljava/lang/String;Lapp/flux/phone/Base$CardDialog;Landroid/widget/TextView;)V

    .line 397
    invoke-interface {v6, v7}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 411
    return-void

    .line 395
    :cond_1
    :goto_0
    return-void
.end method

.method sheet(Ljava/lang/String;Ljava/lang/String;)Z
    .locals 3

    .line 42
    invoke-virtual {p0}, Lapp/flux/phone/FluxAI;->close()V

    .line 43
    invoke-virtual {p0}, Lapp/flux/phone/FluxAI;->locked()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 44
    iget-object p1, p0, Lapp/flux/phone/FluxAI;->p:Lapp/flux/phone/Base;

    const-string p2, "Unlock to use Flux AI"

    invoke-virtual {p1, p2}, Lapp/flux/phone/Base;->toast(Ljava/lang/String;)V

    .line 45
    const/4 p1, 0x0

    return p1

    .line 47
    :cond_0
    new-instance v0, Lapp/flux/phone/Base$CardDialog;

    iget-object v1, p0, Lapp/flux/phone/FluxAI;->p:Lapp/flux/phone/Base;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const v2, 0xe838

    invoke-direct {v0, v1, v2, p1, p2}, Lapp/flux/phone/Base$CardDialog;-><init>(Lapp/flux/phone/Base;ILjava/lang/String;Ljava/lang/String;)V

    iput-object v0, p0, Lapp/flux/phone/FluxAI;->dialog:Lapp/flux/phone/Base$CardDialog;

    .line 48
    iget-object p1, v0, Lapp/flux/phone/Base$CardDialog;->body:Landroid/widget/LinearLayout;

    iput-object p1, p0, Lapp/flux/phone/FluxAI;->body:Landroid/widget/LinearLayout;

    .line 49
    nop

    .line 50
    new-instance p1, Lapp/flux/phone/FluxAI$$ExternalSyntheticLambda20;

    invoke-direct {p1, p0, v0}, Lapp/flux/phone/FluxAI$$ExternalSyntheticLambda20;-><init>(Lapp/flux/phone/FluxAI;Lapp/flux/phone/Base$CardDialog;)V

    .line 49
    invoke-virtual {v0, p1}, Lapp/flux/phone/Base$CardDialog;->setOnDismissListener(Landroid/content/DialogInterface$OnDismissListener;)V

    .line 53
    invoke-virtual {v0}, Lapp/flux/phone/Base$CardDialog;->show()V

    .line 54
    const/4 p1, 0x1

    return p1
.end method

.method smartReply(Landroid/telecom/Call;Lapp/flux/phone/Base$CardDialog;Ljava/util/function/Consumer;)V
    .locals 11
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/telecom/Call;",
            "Lapp/flux/phone/Base$CardDialog;",
            "Ljava/util/function/Consumer<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 543
    invoke-virtual {p0}, Lapp/flux/phone/FluxAI;->locked()Z

    move-result v0

    if-nez v0, :cond_3

    iget-object v0, p0, Lapp/flux/phone/FluxAI;->p:Lapp/flux/phone/Base;

    iget-object v0, v0, Lapp/flux/phone/Base;->prefs:Landroid/content/SharedPreferences;

    const-string v1, "aiReplies"

    const/4 v2, 0x1

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    if-nez v0, :cond_0

    goto/16 :goto_1

    .line 544
    :cond_0
    iget-object v0, p0, Lapp/flux/phone/FluxAI;->p:Lapp/flux/phone/Base;

    iget-object v0, v0, Lapp/flux/phone/Base;->prefs:Landroid/content/SharedPreferences;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v3, "note."

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v3, p0, Lapp/flux/phone/FluxAI;->p:Lapp/flux/phone/Base;

    invoke-static {p1}, Lapp/flux/phone/Line;->number(Landroid/telecom/Call;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v3, p1}, Lapp/flux/phone/Base;->phoneKey(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v1, ""

    invoke-interface {v0, p1, v1}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 545
    invoke-virtual {p0}, Lapp/flux/phone/FluxAI;->ar()Z

    move-result v0

    sget-object v1, Lapp/flux/phone/Line;->lines:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    const/4 v3, 0x0

    if-le v1, v2, :cond_1

    goto :goto_0

    :cond_1
    move v2, v3

    :goto_0
    invoke-static {p1, v0, v2}, Lapp/flux/phone/Insights;->reply(Ljava/lang/String;ZZ)Ljava/lang/String;

    move-result-object v7

    .line 546
    iget-object p1, p0, Lapp/flux/phone/FluxAI;->p:Lapp/flux/phone/Base;

    iget-object v0, p2, Lapp/flux/phone/Base$CardDialog;->body:Landroid/widget/LinearLayout;

    iget-object v1, p0, Lapp/flux/phone/FluxAI;->p:Lapp/flux/phone/Base;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v4, "\u2726  "

    invoke-direct {v2, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    iget-object v4, p0, Lapp/flux/phone/FluxAI;->p:Lapp/flux/phone/Base;

    iget v4, v4, Lapp/flux/phone/Base;->accent:I

    const/16 v5, 0xf

    invoke-virtual {v1, v2, v5, v4}, Lapp/flux/phone/Base;->left(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v1

    const/4 v2, -0x2

    const/4 v4, -0x1

    invoke-virtual {p1, v0, v1, v4, v2}, Lapp/flux/phone/Base;->put(Landroid/widget/LinearLayout;Landroid/view/View;II)Landroid/view/View;

    move-result-object p1

    move-object v9, p1

    check-cast v9, Landroid/widget/TextView;

    .line 547
    invoke-virtual {v9, v3}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 548
    iget-object p1, p0, Lapp/flux/phone/FluxAI;->p:Lapp/flux/phone/Base;

    const/16 v0, 0x10

    const/16 v1, 0xe

    invoke-virtual {p1, v9, v0, v1}, Lapp/flux/phone/Base;->pad(Landroid/view/View;II)V

    .line 549
    iget-object p1, p0, Lapp/flux/phone/FluxAI;->p:Lapp/flux/phone/Base;

    iget-object v0, p0, Lapp/flux/phone/FluxAI;->p:Lapp/flux/phone/Base;

    iget v0, v0, Lapp/flux/phone/Base;->CARD:I

    const/16 v1, 0x12

    invoke-virtual {p1, v9, v0, v1}, Lapp/flux/phone/Base;->bg(Landroid/view/View;II)V

    .line 550
    iget-object p1, p0, Lapp/flux/phone/FluxAI;->p:Lapp/flux/phone/Base;

    new-instance v0, Lapp/flux/phone/FluxAI$$ExternalSyntheticLambda28;

    invoke-direct {v0, p3, v7}, Lapp/flux/phone/FluxAI$$ExternalSyntheticLambda28;-><init>(Ljava/util/function/Consumer;Ljava/lang/String;)V

    invoke-virtual {p1, v9, v0}, Lapp/flux/phone/Base;->click(Landroid/view/View;Ljava/lang/Runnable;)V

    .line 551
    iget-object p1, p0, Lapp/flux/phone/FluxAI;->p:Lapp/flux/phone/Base;

    iget-object v0, p2, Lapp/flux/phone/Base$CardDialog;->body:Landroid/widget/LinearLayout;

    const/4 v1, 0x6

    invoke-virtual {p1, v0, v1}, Lapp/flux/phone/Base;->gap(Landroid/widget/LinearLayout;I)V

    .line 552
    invoke-static {}, Lapp/flux/phone/Brain;->enabled()Z

    move-result p1

    if-eqz p1, :cond_2

    .line 553
    iget-object p1, p0, Lapp/flux/phone/FluxAI;->p:Lapp/flux/phone/Base;

    iget-object v0, p2, Lapp/flux/phone/Base$CardDialog;->body:Landroid/widget/LinearLayout;

    iget-object v1, p0, Lapp/flux/phone/FluxAI;->p:Lapp/flux/phone/Base;

    iget-object v2, p0, Lapp/flux/phone/FluxAI;->p:Lapp/flux/phone/Base;

    iget v2, v2, Lapp/flux/phone/Base;->accent:I

    const-string v3, "Rewrite suggestion  \u00b7  OpenAI"

    invoke-virtual {v1, v3, v5, v2}, Lapp/flux/phone/Base;->left(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v1

    const/16 v2, 0x30

    invoke-virtual {p1, v0, v1, v4, v2}, Lapp/flux/phone/Base;->put(Landroid/widget/LinearLayout;Landroid/view/View;II)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    .line 554
    iget-object v0, p0, Lapp/flux/phone/FluxAI;->p:Lapp/flux/phone/Base;

    .line 555
    nop

    .line 556
    new-instance v1, Lapp/flux/phone/FluxAI$$ExternalSyntheticLambda29;

    move-object v4, v1

    move-object v5, p0

    move-object v6, p1

    move-object v8, p2

    move-object v10, p3

    invoke-direct/range {v4 .. v10}, Lapp/flux/phone/FluxAI$$ExternalSyntheticLambda29;-><init>(Lapp/flux/phone/FluxAI;Landroid/widget/TextView;Ljava/lang/String;Lapp/flux/phone/Base$CardDialog;Landroid/widget/TextView;Ljava/util/function/Consumer;)V

    .line 554
    invoke-virtual {v0, p1, v1}, Lapp/flux/phone/Base;->click(Landroid/view/View;Ljava/lang/Runnable;)V

    .line 583
    :cond_2
    return-void

    .line 543
    :cond_3
    :goto_1
    return-void
.end method

.method start(Landroid/telecom/Call;I)V
    .locals 3

    .line 506
    invoke-static {}, Lapp/flux/phone/Line;->main()Landroid/telecom/Call;

    move-result-object v0

    if-ne v0, p1, :cond_a

    .line 507
    invoke-static {p1}, Lapp/flux/phone/Line;->state(Landroid/telecom/Call;)I

    move-result v0

    const/4 v1, 0x4

    if-ne v0, v1, :cond_a

    .line 508
    sget-object v0, Lapp/flux/phone/Line;->service:Lapp/flux/phone/Line;

    if-eqz v0, :cond_a

    .line 509
    sget-object v0, Lapp/flux/phone/Line;->lines:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_a

    .line 510
    sget-object v0, Lapp/flux/phone/Line;->service:Lapp/flux/phone/Line;

    iget-object v0, v0, Lapp/flux/phone/Line;->recorder:Lapp/flux/phone/Recorder;

    invoke-virtual {v0}, Lapp/flux/phone/Recorder;->active()Z

    move-result v0

    if-eqz v0, :cond_0

    goto/16 :goto_5

    .line 514
    :cond_0
    iget-object v0, p0, Lapp/flux/phone/FluxAI;->p:Lapp/flux/phone/Base;

    const-string v1, "android.permission.CAPTURE_AUDIO_OUTPUT"

    invoke-virtual {v0, v1}, Lapp/flux/phone/Base;->ok(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_9

    iget-object v0, p0, Lapp/flux/phone/FluxAI;->p:Lapp/flux/phone/Base;

    const-string v1, "android.permission.RECORD_AUDIO"

    invoke-virtual {v0, v1}, Lapp/flux/phone/Base;->ok(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_1

    goto/16 :goto_4

    .line 519
    :cond_1
    :try_start_0
    invoke-virtual {p1}, Landroid/telecom/Call;->getDetails()Landroid/telecom/Call$Details;

    move-result-object v0

    const/16 v1, 0x800

    invoke-virtual {v0, v1}, Landroid/telecom/Call$Details;->hasProperty(I)Z

    move-result v0

    if-nez v0, :cond_8

    .line 520
    iget-object v0, p0, Lapp/flux/phone/FluxAI;->p:Lapp/flux/phone/Base;

    const-class v1, Landroid/telephony/TelephonyManager;

    invoke-virtual {v0, v1}, Lapp/flux/phone/Base;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/telephony/TelephonyManager;

    .line 521
    invoke-static {p1}, Lapp/flux/phone/Line;->number(Landroid/telecom/Call;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/telephony/TelephonyManager;->isEmergencyNumber(Ljava/lang/String;)Z

    move-result v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    if-eqz v0, :cond_2

    goto :goto_3

    .line 529
    :cond_2
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x21

    if-lt v0, v1, :cond_7

    .line 530
    iget-object v0, p0, Lapp/flux/phone/FluxAI;->p:Lapp/flux/phone/Base;

    invoke-static {v0}, Landroid/speech/SpeechRecognizer;->isOnDeviceRecognitionAvailable(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_3

    goto :goto_2

    .line 534
    :cond_3
    nop

    .line 535
    if-nez p2, :cond_4

    const-string v0, "Live captions"

    goto :goto_0

    :cond_4
    const-string v0, "Live translation"

    .line 536
    :goto_0
    const/4 v1, 0x2

    if-ne p2, v1, :cond_5

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "OpenAI  \u00b7  "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    goto :goto_1

    :cond_5
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "On device  \u00b7  "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    :goto_1
    invoke-virtual {p0}, Lapp/flux/phone/FluxAI;->language()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 534
    invoke-virtual {p0, v0, v1}, Lapp/flux/phone/FluxAI;->sheet(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0

    .line 536
    if-nez v0, :cond_6

    return-void

    .line 537
    :cond_6
    new-instance v0, Lapp/flux/phone/FluxAI$$ExternalSyntheticLambda13;

    invoke-direct {v0, p0}, Lapp/flux/phone/FluxAI$$ExternalSyntheticLambda13;-><init>(Lapp/flux/phone/FluxAI;)V

    const-string v1, "Stop and return to call"

    invoke-virtual {p0, v1, v0}, Lapp/flux/phone/FluxAI;->primary(Ljava/lang/String;Ljava/lang/Runnable;)V

    .line 538
    new-instance v0, Lapp/flux/phone/CaptionSession;

    invoke-direct {v0, p0, p1, p2}, Lapp/flux/phone/CaptionSession;-><init>(Lapp/flux/phone/FluxAI;Landroid/telecom/Call;I)V

    iput-object v0, p0, Lapp/flux/phone/FluxAI;->session:Lapp/flux/phone/CaptionSession;

    .line 539
    iget-object p1, p0, Lapp/flux/phone/FluxAI;->session:Lapp/flux/phone/CaptionSession;

    invoke-virtual {p1}, Lapp/flux/phone/CaptionSession;->begin()V

    .line 540
    return-void

    .line 531
    :cond_7
    :goto_2
    iget-object p1, p0, Lapp/flux/phone/FluxAI;->p:Lapp/flux/phone/Base;

    const-string p2, "Requires Android 13+ with on-device speech"

    invoke-virtual {p1, p2}, Lapp/flux/phone/Base;->toast(Ljava/lang/String;)V

    .line 532
    return-void

    .line 522
    :cond_8
    :goto_3
    :try_start_1
    iget-object p1, p0, Lapp/flux/phone/FluxAI;->p:Lapp/flux/phone/Base;

    const-string p2, "Unavailable for emergency calls"

    invoke-virtual {p1, p2}, Lapp/flux/phone/Base;->toast(Ljava/lang/String;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    .line 523
    return-void

    .line 525
    :catch_0
    move-exception p1

    .line 526
    iget-object p1, p0, Lapp/flux/phone/FluxAI;->p:Lapp/flux/phone/Base;

    const-string p2, "Unable to verify call type"

    invoke-virtual {p1, p2}, Lapp/flux/phone/Base;->toast(Ljava/lang/String;)V

    .line 527
    return-void

    .line 515
    :cond_9
    :goto_4
    iget-object p1, p0, Lapp/flux/phone/FluxAI;->p:Lapp/flux/phone/Base;

    const-string p2, "Grant microphone and privileged call audio access first"

    invoke-virtual {p1, p2}, Lapp/flux/phone/Base;->toast(Ljava/lang/String;)V

    .line 516
    return-void

    .line 511
    :cond_a
    :goto_5
    iget-object p1, p0, Lapp/flux/phone/FluxAI;->p:Lapp/flux/phone/Base;

    const-string p2, "Use one active call with recording stopped"

    invoke-virtual {p1, p2}, Lapp/flux/phone/Base;->toast(Ljava/lang/String;)V

    .line 512
    return-void
.end method

.method tasks(Ljava/io/File;Ljava/lang/String;)V
    .locals 4

    .line 414
    const-string v0, "Suggested reminders"

    const-string v1, "Review dates before saving"

    invoke-virtual {p0, v0, v1}, Lapp/flux/phone/FluxAI;->sheet(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 415
    :cond_0
    invoke-static {}, Lapp/flux/phone/Brain;->enabled()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    .line 416
    const-string v0, "Action to review"

    invoke-virtual {p0, v0, v1}, Lapp/flux/phone/FluxAI;->field(Ljava/lang/String;Z)Landroid/widget/EditText;

    move-result-object v0

    .line 417
    nop

    .line 418
    nop

    .line 419
    new-instance v2, Lapp/flux/phone/FluxAI$$ExternalSyntheticLambda52;

    invoke-direct {v2, p0, v0, p2}, Lapp/flux/phone/FluxAI$$ExternalSyntheticLambda52;-><init>(Lapp/flux/phone/FluxAI;Landroid/widget/EditText;Ljava/lang/String;)V

    .line 417
    const-string v3, "Extract a commitment  \u00b7  OpenAI"

    invoke-virtual {p0, v3, v2}, Lapp/flux/phone/FluxAI;->action(Ljava/lang/String;Ljava/lang/Runnable;)Landroid/widget/TextView;

    .line 427
    nop

    .line 428
    nop

    .line 429
    new-instance v2, Lapp/flux/phone/FluxAI$$ExternalSyntheticLambda53;

    invoke-direct {v2, p0, v0}, Lapp/flux/phone/FluxAI$$ExternalSyntheticLambda53;-><init>(Lapp/flux/phone/FluxAI;Landroid/widget/EditText;)V

    .line 427
    const-string v0, "Review in calendar"

    invoke-virtual {p0, v0, v2}, Lapp/flux/phone/FluxAI;->action(Ljava/lang/String;Ljava/lang/Runnable;)Landroid/widget/TextView;

    .line 435
    :cond_1
    invoke-static {p2}, Lapp/flux/phone/Insights;->tasks(Ljava/lang/String;)Ljava/util/List;

    move-result-object p2

    .line 436
    nop

    .line 437
    invoke-interface {p2}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 438
    const-string v0, "No clear commitment found. You can add a reminder below."

    goto :goto_0

    .line 439
    :cond_2
    const-string v0, "Tap a passage to open your calendar and choose the date and alert."

    .line 436
    :goto_0
    invoke-virtual {p0, v0}, Lapp/flux/phone/FluxAI;->text(Ljava/lang/String;)Landroid/widget/TextView;

    .line 440
    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :goto_1
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-nez v0, :cond_3

    .line 441
    const-string p2, "Reminder"

    invoke-virtual {p0, p2, v1}, Lapp/flux/phone/FluxAI;->field(Ljava/lang/String;Z)Landroid/widget/EditText;

    move-result-object p2

    .line 442
    nop

    .line 443
    nop

    .line 444
    new-instance v0, Lapp/flux/phone/FluxAI$$ExternalSyntheticLambda55;

    invoke-direct {v0, p0, p2}, Lapp/flux/phone/FluxAI$$ExternalSyntheticLambda55;-><init>(Lapp/flux/phone/FluxAI;Landroid/widget/EditText;)V

    .line 442
    const-string p2, "Open calendar"

    invoke-virtual {p0, p2, v0}, Lapp/flux/phone/FluxAI;->primary(Ljava/lang/String;Ljava/lang/Runnable;)V

    .line 447
    new-instance p2, Lapp/flux/phone/FluxAI$$ExternalSyntheticLambda56;

    invoke-direct {p2, p0, p1}, Lapp/flux/phone/FluxAI$$ExternalSyntheticLambda56;-><init>(Lapp/flux/phone/FluxAI;Ljava/io/File;)V

    const-string p1, "Back to insights"

    invoke-virtual {p0, p1, p2}, Lapp/flux/phone/FluxAI;->action(Ljava/lang/String;Ljava/lang/Runnable;)Landroid/widget/TextView;

    .line 448
    return-void

    .line 440
    :cond_3
    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    new-instance v2, Lapp/flux/phone/FluxAI$$ExternalSyntheticLambda54;

    invoke-direct {v2, p0, v0}, Lapp/flux/phone/FluxAI$$ExternalSyntheticLambda54;-><init>(Lapp/flux/phone/FluxAI;Ljava/lang/String;)V

    invoke-virtual {p0, v0, v2}, Lapp/flux/phone/FluxAI;->action(Ljava/lang/String;Ljava/lang/Runnable;)Landroid/widget/TextView;

    goto :goto_1
.end method

.method text(Ljava/lang/String;)Landroid/widget/TextView;
    .locals 5

    .line 58
    iget-object v0, p0, Lapp/flux/phone/FluxAI;->p:Lapp/flux/phone/Base;

    iget-object v1, p0, Lapp/flux/phone/FluxAI;->body:Landroid/widget/LinearLayout;

    iget-object v2, p0, Lapp/flux/phone/FluxAI;->p:Lapp/flux/phone/Base;

    iget-object v3, p0, Lapp/flux/phone/FluxAI;->p:Lapp/flux/phone/Base;

    iget v3, v3, Lapp/flux/phone/Base;->DIM:I

    const/16 v4, 0xf

    invoke-virtual {v2, p1, v4, v3}, Lapp/flux/phone/Base;->left(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object p1

    const/4 v2, -0x1

    const/4 v3, -0x2

    invoke-virtual {v0, v1, p1, v2, v3}, Lapp/flux/phone/Base;->put(Landroid/widget/LinearLayout;Landroid/view/View;II)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    .line 59
    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 60
    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 61
    iget-object v0, p0, Lapp/flux/phone/FluxAI;->p:Lapp/flux/phone/Base;

    iget-object v0, v0, Lapp/flux/phone/Base;->regular:Landroid/graphics/Typeface;

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 62
    iget-object v0, p0, Lapp/flux/phone/FluxAI;->p:Lapp/flux/phone/Base;

    const/high16 v1, 0x40400000    # 3.0f

    invoke-virtual {v0, v1}, Lapp/flux/phone/Base;->d(F)I

    move-result v0

    int-to-float v0, v0

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-virtual {p1, v0, v1}, Landroid/widget/TextView;->setLineSpacing(FF)V

    .line 63
    iget-object v0, p0, Lapp/flux/phone/FluxAI;->p:Lapp/flux/phone/Base;

    const/16 v1, 0xa

    invoke-virtual {v0, p1, v1, v1}, Lapp/flux/phone/Base;->pad(Landroid/view/View;II)V

    .line 64
    return-object p1
.end method

.method toggle(Ljava/lang/String;Ljava/lang/String;Z)V
    .locals 1

    .line 159
    iget-object v0, p0, Lapp/flux/phone/FluxAI;->p:Lapp/flux/phone/Base;

    iget-object v0, v0, Lapp/flux/phone/Base;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v0, p2, p3}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p3

    .line 160
    nop

    .line 161
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string p1, "   \u00b7   "

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    if-eqz p3, :cond_0

    const-string v0, "On"

    goto :goto_0

    :cond_0
    const-string v0, "Off"

    :goto_0
    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 162
    new-instance v0, Lapp/flux/phone/FluxAI$$ExternalSyntheticLambda23;

    invoke-direct {v0, p0, p2, p3}, Lapp/flux/phone/FluxAI$$ExternalSyntheticLambda23;-><init>(Lapp/flux/phone/FluxAI;Ljava/lang/String;Z)V

    .line 160
    invoke-virtual {p0, p1, v0}, Lapp/flux/phone/FluxAI;->action(Ljava/lang/String;Ljava/lang/Runnable;)Landroid/widget/TextView;

    .line 166
    return-void
.end method

.method transcribe(Ljava/io/File;)V
    .locals 8

    .line 283
    iget-object v0, p0, Lapp/flux/phone/FluxAI;->p:Lapp/flux/phone/Base;

    check-cast v0, Lapp/flux/phone/Main;

    .line 284
    const-string v1, "Transcribe"

    const-string v2, "On-device speech"

    invoke-virtual {p0, v1, v2}, Lapp/flux/phone/FluxAI;->sheet(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_0

    return-void

    .line 285
    :cond_0
    nop

    .line 286
    nop

    .line 285
    const-string v1, "Choose the language spoken in this call. A new transcript will replace the existing one. Keep Flux open during recognition."

    invoke-virtual {p0, v1}, Lapp/flux/phone/FluxAI;->text(Ljava/lang/String;)Landroid/widget/TextView;

    .line 288
    const-string v1, "en-US"

    const-string v2, "ar-IQ"

    const-string v3, "ar-SA"

    filled-new-array {v2, v3, v1}, [Ljava/lang/String;

    move-result-object v1

    const/4 v4, 0x0

    :goto_0
    const/4 v5, 0x3

    if-lt v4, v5, :cond_1

    .line 297
    return-void

    .line 288
    :cond_1
    aget-object v5, v1, v4

    .line 289
    nop

    .line 290
    invoke-virtual {v5, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_2

    .line 291
    const-string v6, "\u0627\u0644\u0639\u0631\u0628\u064a\u0629  \u00b7  \u0627\u0644\u0639\u0631\u0627\u0642"

    goto :goto_1

    .line 292
    :cond_2
    invoke-virtual {v5, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_3

    const-string v6, "\u0627\u0644\u0639\u0631\u0628\u064a\u0629  \u00b7  \u0627\u0644\u0633\u0639\u0648\u062f\u064a\u0629"

    goto :goto_1

    :cond_3
    const-string v6, "English  \u00b7  US"

    .line 293
    :goto_1
    new-instance v7, Lapp/flux/phone/FluxAI$$ExternalSyntheticLambda12;

    invoke-direct {v7, p0, v0, p1, v5}, Lapp/flux/phone/FluxAI$$ExternalSyntheticLambda12;-><init>(Lapp/flux/phone/FluxAI;Lapp/flux/phone/Main;Ljava/io/File;Ljava/lang/String;)V

    .line 289
    invoke-virtual {p0, v6, v7}, Lapp/flux/phone/FluxAI;->action(Ljava/lang/String;Ljava/lang/Runnable;)Landroid/widget/TextView;

    .line 288
    add-int/lit8 v4, v4, 0x1

    goto :goto_0
.end method

.method translate(Ljava/io/File;Ljava/lang/String;)V
    .locals 3

    .line 461
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Lapp/flux/phone/FluxAI;->language()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v1, " speech"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "Translation"

    invoke-virtual {p0, v1, v0}, Lapp/flux/phone/FluxAI;->sheet(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 462
    :cond_0
    const-string v0, "Choose the translation direction."

    invoke-virtual {p0, v0}, Lapp/flux/phone/FluxAI;->text(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v0

    .line 463
    new-instance v1, Lapp/flux/phone/FluxAI$$ExternalSyntheticLambda48;

    invoke-direct {v1, p0, v0, p2}, Lapp/flux/phone/FluxAI$$ExternalSyntheticLambda48;-><init>(Lapp/flux/phone/FluxAI;Landroid/widget/TextView;Ljava/lang/String;)V

    const-string v2, "English \u2192 \u0627\u0644\u0639\u0631\u0628\u064a\u0629"

    invoke-virtual {p0, v2, v1}, Lapp/flux/phone/FluxAI;->action(Ljava/lang/String;Ljava/lang/Runnable;)Landroid/widget/TextView;

    .line 464
    new-instance v1, Lapp/flux/phone/FluxAI$$ExternalSyntheticLambda49;

    invoke-direct {v1, p0, v0, p2}, Lapp/flux/phone/FluxAI$$ExternalSyntheticLambda49;-><init>(Lapp/flux/phone/FluxAI;Landroid/widget/TextView;Ljava/lang/String;)V

    const-string v2, "\u0627\u0644\u0639\u0631\u0628\u064a\u0629 \u2192 English"

    invoke-virtual {p0, v2, v1}, Lapp/flux/phone/FluxAI;->action(Ljava/lang/String;Ljava/lang/Runnable;)Landroid/widget/TextView;

    .line 465
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Translate to "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Lapp/flux/phone/FluxAI;->language()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "Translate the full text."

    invoke-virtual {p0, v1, v2, p2, v0}, Lapp/flux/phone/FluxAI;->cloud(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/widget/TextView;)V

    .line 466
    new-instance p2, Lapp/flux/phone/FluxAI$$ExternalSyntheticLambda50;

    invoke-direct {p2, p0, p1}, Lapp/flux/phone/FluxAI$$ExternalSyntheticLambda50;-><init>(Lapp/flux/phone/FluxAI;Ljava/io/File;)V

    const-string p1, "Back to insights"

    invoke-virtual {p0, p1, p2}, Lapp/flux/phone/FluxAI;->action(Ljava/lang/String;Ljava/lang/Runnable;)Landroid/widget/TextView;

    .line 467
    return-void
.end method
