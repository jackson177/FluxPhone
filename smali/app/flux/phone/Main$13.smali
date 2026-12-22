.class Lapp/flux/phone/Main$13;
.super Ljava/lang/Object;
.source "Main.java"

# interfaces
.implements Landroid/widget/SeekBar$OnSeekBarChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lapp/flux/phone/Main;->slider(Lapp/flux/phone/Main$Sheet;Ljava/lang/String;Ljava/lang/String;IIIILjava/lang/String;Ljava/lang/Runnable;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lapp/flux/phone/Main;

.field private final synthetic val$change:Ljava/lang/Runnable;

.field private final synthetic val$key:Ljava/lang/String;

.field private final synthetic val$low:I

.field private final synthetic val$step:I

.field private final synthetic val$unit:Ljava/lang/String;

.field private final synthetic val$value:Landroid/widget/TextView;


# direct methods
.method constructor <init>(Lapp/flux/phone/Main;IILandroid/widget/TextView;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)V
    .locals 0

    .line 4456
    iput-object p1, p0, Lapp/flux/phone/Main$13;->this$0:Lapp/flux/phone/Main;

    iput p2, p0, Lapp/flux/phone/Main$13;->val$low:I

    iput p3, p0, Lapp/flux/phone/Main$13;->val$step:I

    iput-object p4, p0, Lapp/flux/phone/Main$13;->val$value:Landroid/widget/TextView;

    iput-object p5, p0, Lapp/flux/phone/Main$13;->val$key:Ljava/lang/String;

    iput-object p6, p0, Lapp/flux/phone/Main$13;->val$unit:Ljava/lang/String;

    iput-object p7, p0, Lapp/flux/phone/Main$13;->val$change:Ljava/lang/Runnable;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onProgressChanged(Landroid/widget/SeekBar;IZ)V
    .locals 2

    .line 4458
    if-nez p3, :cond_0

    return-void

    .line 4459
    :cond_0
    iget p1, p0, Lapp/flux/phone/Main$13;->val$low:I

    iget p3, p0, Lapp/flux/phone/Main$13;->val$step:I

    mul-int/2addr p2, p3

    add-int/2addr p1, p2

    .line 4460
    iget-object p2, p0, Lapp/flux/phone/Main$13;->val$value:Landroid/widget/TextView;

    iget-object p3, p0, Lapp/flux/phone/Main$13;->val$key:Ljava/lang/String;

    const-string v0, "stroke"

    invoke-virtual {p3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p3

    if-eqz p3, :cond_1

    new-instance p3, Ljava/lang/StringBuilder;

    int-to-float v0, p1

    const/high16 v1, 0x41200000    # 10.0f

    div-float/2addr v0, v1

    invoke-static {v0}, Ljava/lang/String;->valueOf(F)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v0, " dp"

    goto :goto_0

    :cond_1
    new-instance p3, Ljava/lang/StringBuilder;

    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v0, p0, Lapp/flux/phone/Main$13;->val$unit:Ljava/lang/String;

    :goto_0
    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p2, p3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 4461
    iget-object p2, p0, Lapp/flux/phone/Main$13;->this$0:Lapp/flux/phone/Main;

    iget-object p2, p2, Lapp/flux/phone/Main;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {p2}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p2

    iget-object p3, p0, Lapp/flux/phone/Main$13;->val$key:Ljava/lang/String;

    invoke-interface {p2, p3, p1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 4462
    iget-object p1, p0, Lapp/flux/phone/Main$13;->val$change:Ljava/lang/Runnable;

    if-eqz p1, :cond_2

    iget-object p1, p0, Lapp/flux/phone/Main$13;->val$change:Ljava/lang/Runnable;

    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    .line 4463
    :cond_2
    return-void
.end method

.method public onStartTrackingTouch(Landroid/widget/SeekBar;)V
    .locals 0

    .line 4465
    return-void
.end method

.method public onStopTrackingTouch(Landroid/widget/SeekBar;)V
    .locals 0

    .line 4467
    return-void
.end method
