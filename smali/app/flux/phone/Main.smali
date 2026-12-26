.class public Lapp/flux/phone/Main;
.super Lapp/flux/phone/Base;
.source "Main.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lapp/flux/phone/Main$P;,
        Lapp/flux/phone/Main$PadWindow;,
        Lapp/flux/phone/Main$RowHolder;,
        Lapp/flux/phone/Main$Sheet;,
        Lapp/flux/phone/Main$Swipe;
    }
.end annotation


# static fields
.field static final boolPrefs:Ljava/lang/String; = "headerIconThemed snap sticky compactNav photoTone kinetic showRecordings dynamic black firstOnly slowPill collapse favBox expandRows floating blur cover swipe slide t9 compact denseList edge cropCover floatCall minimize wave index twoRows stats"

.field static final destinations:[Ljava/lang/String;

.field static foreground:Lapp/flux/phone/Main; = null

.field static final intPrefs:Ljava/lang/String; = "padSquish:0:150 padGlow:0:100 profileRing:0:6 motionStyle:0:2 rowStyle:0:2 keyStyle:0:2 hand:0:2 keySize:48:76 keyGap:3:12 tileStyle:0:2 timerStyle:0:2 posterZoom:100:160 posterX:-25:25 posterY:-25:25 theme:0:2 weight:500:900 round:40:140 motion:50:160 shape:0:7 favoriteShape:0:7 incomingShape:0:7 height:62:98 avatar:36:60 space:0:12 callShape:0:2 ringMode:0:3 buzz:0:2 callBuzz:0:2 keyBuzz:0:2 gestureBuzz:0:2 outLook:0:3 inLook:0:3 tileSize:56:84 nameSize:24:48 nameOffset:0:80 blurRadius:2:48 brightness:20:100 rings:1:5 stroke:6:36 period:900:4000"

.field static reminderTarget:Lapp/flux/phone/Main$P;

.field static final saveExecutor:Ljava/util/concurrent/ExecutorService;


# instance fields
.field activeTranscript:Lapp/flux/phone/AudioTools$Transcript;

.field adapter:Landroid/widget/BaseAdapter;

.field anim:Landroid/animation/ValueAnimator;

.field animateFilter:Z

.field audioPlayback:Lapp/flux/phone/Main$Sheet;

.field banner:Landroid/widget/LinearLayout;

.field changedPhoto:Z

.field checking:Z

.field clips:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lapp/flux/phone/Main$P;",
            ">;"
        }
    .end annotation
.end field

.field collapsed:Z

.field compact:Z

.field contacts:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lapp/flux/phone/Main$P;",
            ">;"
        }
    .end annotation
.end field

.field contentFrame:Landroid/widget/FrameLayout;

.field cut:F

.field dayHeader:Landroid/widget/TextView;

.field downY:F

.field draftFace:Landroid/graphics/Bitmap;

.field expanded:Lapp/flux/phone/Main$P;

.field exportFile:Ljava/io/File;

.field fab:Landroid/widget/LinearLayout;

.field fabLabel:Landroid/widget/TextView;

.field favor:Lapp/flux/phone/Main$P;

.field fields:[Landroid/widget/EditText;

.field filters:Landroid/widget/LinearLayout;

.field floatRow:Landroid/widget/LinearLayout;

.field floating:Z

.field floatingCall:Landroid/widget/LinearLayout;

.field fold:F

.field folding:Landroid/animation/ValueAnimator;

.field generation:I

.field head:Landroid/widget/LinearLayout;

.field history:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lapp/flux/phone/Main$P;",
            ">;"
        }
    .end annotation
.end field

.field keypadNumber:Landroid/widget/EditText;

.field final keys:[Ljava/lang/String;

.field final labels:[Ljava/lang/String;

.field letters:Landroid/widget/TextView;

.field list:Landroid/widget/ListView;

.field loadingClips:Z

.field me:Landroid/widget/FrameLayout;

.field missed:Z

.field nav:Landroid/widget/LinearLayout;

.field padDialog:Landroid/app/Dialog;

.field pending:Ljava/lang/String;

.field posterKey:Ljava/lang/String;

.field posterRevision:I

.field preview:Landroid/widget/FrameLayout;

.field profileSheet:Lapp/flux/phone/Main$Sheet;

.field query:Landroid/widget/EditText;

.field recordedNumbers:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field roles:Landroid/app/role/RoleManager;

.field savedFace:Landroid/graphics/Bitmap;

.field scan:I

.field search:Landroid/widget/LinearLayout;

.field searchGlyph:Landroid/widget/TextView;

.field searching:Z

.field shown:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lapp/flux/phone/Main$P;",
            ">;"
        }
    .end annotation
.end field

.field suggestions:Landroid/widget/LinearLayout;

.field systemBottom:I

.field tab:I

.field phoneUi:Lapp/flux/phone/PhoneUi;

.field top:Landroid/widget/LinearLayout;

.field unlocked:Z

.field vault:Lapp/flux/phone/Main$Sheet;

.field final visibleSheets:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Lapp/flux/phone/Main$Sheet;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 10

    .line 245
    invoke-static {}, Ljava/util/concurrent/Executors;->newSingleThreadExecutor()Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    .line 244
    sput-object v0, Lapp/flux/phone/Main;->saveExecutor:Ljava/util/concurrent/ExecutorService;

    .line 4115
    nop

    .line 4116
    nop

    .line 4117
    nop

    .line 4118
    nop

    .line 4119
    nop

    .line 4120
    nop

    .line 4121
    nop

    .line 4122
    nop

    .line 4123
    nop

    .line 4124
    const-string v9, "Recordings"

    const-string v1, "Recents"

    const-string v2, "Favorites"

    const-string v3, "Contacts"

    const-string v4, "Menu"

    const-string v5, "Keypad"

    const-string v6, "Statistics"

    const-string v7, "Reminders"

    const-string v8, "Search"

    filled-new-array/range {v1 .. v9}, [Ljava/lang/String;

    move-result-object v0

    .line 4115
    sput-object v0, Lapp/flux/phone/Main;->destinations:[Ljava/lang/String;

    .line 4955
    return-void
.end method

.method public constructor <init>()V
    .locals 7

    .line 26
    invoke-direct {p0}, Lapp/flux/phone/Base;-><init>()V

    .line 44
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lapp/flux/phone/Main;->contacts:Ljava/util/List;

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lapp/flux/phone/Main;->history:Ljava/util/List;

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lapp/flux/phone/Main;->shown:Ljava/util/List;

    .line 60
    const-string v5, "work"

    const-string v6, "notes"

    const-string v1, "name"

    const-string v2, "phone"

    const-string v3, "email"

    const-string v4, "home"

    filled-new-array/range {v1 .. v6}, [Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lapp/flux/phone/Main;->keys:[Ljava/lang/String;

    .line 61
    const-string v5, "Work"

    const-string v6, "About me"

    const-string v1, "Name"

    const-string v2, "Mobile"

    const-string v3, "Email"

    const-string v4, "Home address"

    filled-new-array/range {v1 .. v6}, [Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lapp/flux/phone/Main;->labels:[Ljava/lang/String;

    .line 1822
    invoke-static {}, Ljava/util/Collections;->emptySet()Ljava/util/Set;

    move-result-object v0

    iput-object v0, p0, Lapp/flux/phone/Main;->recordedNumbers:Ljava/util/Set;

    .line 2611
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    iput-object v0, p0, Lapp/flux/phone/Main;->visibleSheets:Ljava/util/Set;

    .line 5061
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lapp/flux/phone/Main;->clips:Ljava/util/List;

    .line 26
    return-void
.end method

.method static synthetic lambda$107(Landroid/telephony/ims/ImsMmTelManager;Landroid/telephony/ims/RegistrationManager$RegistrationCallback;Landroid/content/DialogInterface;)V
    .locals 0

    .line 3193
    :try_start_0
    invoke-virtual {p0, p1}, Landroid/telephony/ims/ImsMmTelManager;->unregisterImsRegistrationCallback(Landroid/telephony/ims/RegistrationManager$RegistrationCallback;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 3194
    :goto_0
    goto :goto_1

    :catch_0
    move-exception p0

    goto :goto_0

    .line 3196
    :goto_1
    return-void
.end method

.method static synthetic lambda$168([ZILjava/lang/Runnable;)V
    .locals 2

    .line 3968
    const/4 v0, 0x0

    const/4 v1, 0x1

    if-ne p1, v1, :cond_0

    goto :goto_0

    :cond_0
    move v1, v0

    :goto_0
    aput-boolean v1, p0, v0

    .line 3969
    invoke-interface {p2}, Ljava/lang/Runnable;->run()V

    .line 3970
    return-void
.end method

.method static synthetic lambda$169([II[ZLjava/lang/Runnable;)V
    .locals 1

    .line 3988
    const/4 v0, 0x0

    aput p1, p0, v0

    .line 3989
    aput-boolean v0, p2, v0

    .line 3990
    invoke-interface {p3}, Ljava/lang/Runnable;->run()V

    .line 3991
    return-void
.end method

.method static synthetic lambda$171(Landroid/widget/TextView;)V
    .locals 1

    .line 4024
    const-string v0, "Preview \u00b7 Declined"

    invoke-virtual {p0, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method static synthetic lambda$172(Landroid/widget/TextView;)V
    .locals 1

    .line 4025
    const-string v0, "Preview \u00b7 Answered"

    invoke-virtual {p0, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method static synthetic lambda$173([IILjava/lang/Runnable;)V
    .locals 1

    .line 4036
    const/4 v0, 0x0

    aput p1, p0, v0

    .line 4037
    invoke-interface {p2}, Ljava/lang/Runnable;->run()V

    .line 4038
    return-void
.end method

.method static synthetic lambda$183(Ljava/util/List;Lapp/flux/phone/Main$P;)I
    .locals 2

    .line 4190
    iget-wide v0, p1, Lapp/flux/phone/Main$P;->id:J

    invoke-static {v0, v1}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object p1

    invoke-interface {p0, p1}, Ljava/util/List;->indexOf(Ljava/lang/Object;)I

    move-result p0

    .line 4191
    if-gez p0, :cond_0

    const p0, 0x7fffffff

    :cond_0
    return p0
.end method

.method static synthetic lambda$184(Lapp/flux/phone/Main$P;Landroid/view/View;)Z
    .locals 3

    .line 4199
    nop

    .line 4200
    const-string v0, "Favorite"

    const-string v1, ""

    invoke-static {v0, v1}, Landroid/content/ClipData;->newPlainText(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Landroid/content/ClipData;

    move-result-object v0

    new-instance v1, Landroid/view/View$DragShadowBuilder;

    invoke-direct {v1, p1}, Landroid/view/View$DragShadowBuilder;-><init>(Landroid/view/View;)V

    .line 4199
    const/4 v2, 0x0

    invoke-virtual {p1, v0, v1, p0, v2}, Landroid/view/View;->startDragAndDrop(Landroid/content/ClipData;Landroid/view/View$DragShadowBuilder;Ljava/lang/Object;I)Z

    move-result p0

    .line 4200
    return p0
.end method

.method static synthetic lambda$187(Landroid/view/View;I)V
    .locals 1

    .line 4232
    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Landroid/view/View;->scrollTo(II)V

    return-void
.end method

.method static synthetic lambda$190(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;)I
    .locals 2

    .line 4350
    invoke-interface {p0, p2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/lang/Long;

    invoke-virtual {p2}, Ljava/lang/Long;->longValue()J

    move-result-wide v0

    invoke-interface {p0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Long;

    invoke-virtual {p0}, Ljava/lang/Long;->longValue()J

    move-result-wide p0

    invoke-static {v0, v1, p0, p1}, Ljava/lang/Long;->compare(JJ)I

    move-result p0

    return p0
.end method

.method static synthetic lambda$192(Ljava/lang/String;)Ljava/util/Map;
    .locals 0

    .line 4363
    new-instance p0, Ljava/util/LinkedHashMap;

    invoke-direct {p0}, Ljava/util/LinkedHashMap;-><init>()V

    return-object p0
.end method

.method static synthetic lambda$205(Ljava/lang/Runnable;Ljava/lang/Runnable;)V
    .locals 0

    .line 4563
    invoke-interface {p0}, Ljava/lang/Runnable;->run()V

    .line 4564
    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    .line 4565
    return-void
.end method

.method static synthetic lambda$229(Ljava/io/File;Ljava/lang/String;)Z
    .locals 0

    .line 4895
    const-string p0, ".m4a"

    invoke-virtual {p1, p0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method static synthetic lambda$241(Ljava/io/File;Ljava/lang/String;)Z
    .locals 0

    .line 5087
    const-string p0, ".m4a"

    invoke-virtual {p1, p0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method static synthetic lambda$242(Ljava/io/File;Ljava/io/File;)I
    .locals 2

    .line 5089
    invoke-virtual {p1}, Ljava/io/File;->lastModified()J

    move-result-wide v0

    invoke-virtual {p0}, Ljava/io/File;->lastModified()J

    move-result-wide p0

    invoke-static {v0, v1, p0, p1}, Ljava/lang/Long;->compare(JJ)I

    move-result p0

    return p0
.end method

.method static synthetic lambda$249(Ljava/io/File;Ljava/lang/String;)Z
    .locals 0

    .line 5282
    const-string p0, ".m4a"

    invoke-virtual {p1, p0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method static synthetic lambda$263(Ljava/io/File;Ljava/lang/String;)Z
    .locals 0

    .line 5451
    const-string p0, ".m4a"

    invoke-virtual {p1, p0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method static synthetic lambda$268(Lapp/flux/phone/AudioTools$Wave;[F)V
    .locals 0

    .line 5483
    iput-object p1, p0, Lapp/flux/phone/AudioTools$Wave;->peaks:[F

    .line 5484
    invoke-virtual {p0}, Lapp/flux/phone/AudioTools$Wave;->invalidate()V

    .line 5485
    return-void
.end method

.method static synthetic lambda$27(Landroid/graphics/ImageDecoder;Landroid/graphics/ImageDecoder$ImageInfo;Landroid/graphics/ImageDecoder$Source;)V
    .locals 0

    .line 970
    const/16 p1, 0x20

    invoke-virtual {p0, p1, p1}, Landroid/graphics/ImageDecoder;->setTargetSize(II)V

    return-void
.end method

.method static synthetic lambda$271([ZLandroid/widget/TextView;Landroid/media/MediaPlayer;I)V
    .locals 2

    .line 5586
    const/4 v0, 0x0

    aget-boolean v1, p0, v0

    if-nez v1, :cond_0

    invoke-virtual {p1}, Landroid/widget/TextView;->performClick()Z

    .line 5587
    :cond_0
    aget-boolean p0, p0, v0

    if-eqz p0, :cond_1

    invoke-virtual {p2, p3}, Landroid/media/MediaPlayer;->seekTo(I)V

    .line 5588
    :cond_1
    return-void
.end method

.method static synthetic lambda$273(Landroid/widget/SeekBar;Ljava/lang/Runnable;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/media/MediaPlayer;)V
    .locals 1

    .line 5594
    const/4 v0, 0x0

    invoke-virtual {p4, v0}, Landroid/media/MediaPlayer;->seekTo(I)V

    .line 5595
    invoke-virtual {p0, p1}, Landroid/widget/SeekBar;->removeCallbacks(Ljava/lang/Runnable;)Z

    .line 5596
    invoke-virtual {p0, v0}, Landroid/widget/SeekBar;->setProgress(I)V

    .line 5597
    const-string p0, "0:00"

    invoke-virtual {p2, p0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 5598
    const-string p0, "Play"

    invoke-virtual {p3, p0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 5599
    return-void
.end method

.method static synthetic lambda$43(Ljava/lang/Integer;)Ljava/util/List;
    .locals 0

    .line 1284
    new-instance p0, Ljava/util/ArrayList;

    invoke-direct {p0}, Ljava/util/ArrayList;-><init>()V

    return-object p0
.end method

.method static synthetic lambda$49([II[ILjava/lang/Runnable;)V
    .locals 2

    .line 1396
    aget p2, p2, p1

    aget v0, p0, p1

    const/4 v1, 0x2

    if-ne p1, v1, :cond_0

    const/4 v1, 0x1

    :cond_0
    sub-int/2addr v0, v1

    invoke-static {p2, v0}, Ljava/lang/Math;->max(II)I

    move-result p2

    aput p2, p0, p1

    .line 1397
    invoke-interface {p3}, Ljava/lang/Runnable;->run()V

    .line 1398
    return-void
.end method

.method static synthetic lambda$50([II[ILjava/lang/Runnable;)V
    .locals 2

    .line 1409
    aget p2, p2, p1

    aget v0, p0, p1

    const/4 v1, 0x2

    if-ne p1, v1, :cond_0

    const/4 v1, 0x1

    :cond_0
    add-int/2addr v0, v1

    invoke-static {p2, v0}, Ljava/lang/Math;->min(II)I

    move-result p2

    aput p2, p0, p1

    .line 1410
    invoke-interface {p3}, Ljava/lang/Runnable;->run()V

    .line 1411
    return-void
.end method

.method static synthetic lambda$51([ZZ[ILjava/lang/Runnable;)V
    .locals 1

    .line 1425
    const/4 v0, 0x0

    aput-boolean p1, p0, v0

    .line 1426
    if-eqz p1, :cond_0

    const/16 p0, 0x40

    goto :goto_0

    :cond_0
    const/16 p0, 0x4c

    :goto_0
    aput p0, p2, v0

    .line 1427
    if-eqz p1, :cond_1

    const/16 p0, 0x2a

    goto :goto_1

    :cond_1
    const/16 p0, 0x36

    :goto_1
    const/4 v0, 0x1

    aput p0, p2, v0

    .line 1428
    const/4 p0, 0x2

    if-eqz p1, :cond_2

    goto :goto_2

    :cond_2
    move v0, p0

    :goto_2
    aput v0, p2, p0

    .line 1429
    invoke-interface {p3}, Ljava/lang/Runnable;->run()V

    .line 1430
    return-void
.end method

.method static synthetic lambda$54([IILjava/lang/Runnable;)V
    .locals 1

    .line 1538
    const/4 v0, 0x0

    aput p1, p0, v0

    .line 1539
    invoke-interface {p2}, Ljava/lang/Runnable;->run()V

    .line 1540
    return-void
.end method

.method static synthetic lambda$55([ZLjava/lang/Runnable;)V
    .locals 2

    .line 1549
    const/4 v0, 0x0

    aget-boolean v1, p0, v0

    xor-int/lit8 v1, v1, 0x1

    aput-boolean v1, p0, v0

    .line 1550
    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    .line 1551
    return-void
.end method

.method static synthetic lambda$61(Landroid/telecom/Call;Z)V
    .locals 2

    .line 1792
    invoke-static {}, Lapp/flux/phone/Line;->main()Landroid/telecom/Call;

    move-result-object v0

    if-eq v0, p0, :cond_0

    return-void

    .line 1793
    :cond_0
    if-eqz p1, :cond_1

    invoke-static {p0}, Lapp/flux/phone/Line;->state(Landroid/telecom/Call;)I

    move-result v0

    const/4 v1, 0x2

    if-ne v0, v1, :cond_1

    .line 1794
    const/4 p1, 0x0

    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Landroid/telecom/Call;->reject(ZLjava/lang/String;)V

    goto :goto_0

    .line 1795
    :cond_1
    if-nez p1, :cond_2

    invoke-virtual {p0}, Landroid/telecom/Call;->disconnect()V

    .line 1796
    :cond_2
    :goto_0
    return-void
.end method

.method static synthetic lambda$69(Landroid/widget/HorizontalScrollView;Landroid/widget/LinearLayout;)V
    .locals 3

    .line 2059
    invoke-virtual {p0}, Landroid/widget/HorizontalScrollView;->isPressed()Z

    move-result v0

    if-nez v0, :cond_0

    invoke-virtual {p1}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v0

    if-lez v0, :cond_0

    .line 2060
    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/View;->getWidth()I

    move-result p1

    .line 2061
    if-lez p1, :cond_0

    .line 2062
    invoke-virtual {p0}, Landroid/widget/HorizontalScrollView;->getScrollX()I

    move-result v1

    int-to-float v1, v1

    int-to-float v2, p1

    div-float/2addr v1, v2

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    mul-int/2addr v1, p1

    invoke-virtual {p0, v1, v0}, Landroid/widget/HorizontalScrollView;->smoothScrollTo(II)V

    .line 2064
    :cond_0
    return-void
.end method

.method static synthetic lambda$70(Ljava/lang/Runnable;Landroid/view/View;IIII)V
    .locals 0

    .line 2067
    invoke-virtual {p1, p0}, Landroid/view/View;->removeCallbacks(Ljava/lang/Runnable;)Z

    .line 2068
    const-wide/16 p2, 0xaa

    invoke-virtual {p1, p0, p2, p3}, Landroid/view/View;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 2069
    return-void
.end method

.method static synthetic lambda$97(Ljava/lang/Runnable;Landroid/view/View;)V
    .locals 0

    .line 2976
    invoke-interface {p0}, Ljava/lang/Runnable;->run()V

    return-void
.end method


# virtual methods
.method addRecentRows(Ljava/lang/String;Z)V
    .locals 6

    .line 1976
    new-instance v0, Lapp/flux/phone/Recents;

    invoke-direct {v0}, Lapp/flux/phone/Recents;-><init>()V

    .line 1977
    iget-object v1, p0, Lapp/flux/phone/Main;->history:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_0
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-nez v2, :cond_2

    .line 1982
    iget-object p1, p0, Lapp/flux/phone/Main;->expanded:Lapp/flux/phone/Main$P;

    if-eqz p1, :cond_1

    iget-object p1, p0, Lapp/flux/phone/Main;->shown:Ljava/util/List;

    iget-object p2, p0, Lapp/flux/phone/Main;->expanded:Lapp/flux/phone/Main$P;

    invoke-interface {p1, p2}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_1

    const/4 p1, 0x0

    iput-object p1, p0, Lapp/flux/phone/Main;->expanded:Lapp/flux/phone/Main$P;

    .line 1983
    :cond_1
    return-void

    .line 1977
    :cond_2
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lapp/flux/phone/Main$P;

    .line 1978
    if-eqz p2, :cond_3

    iget v3, v2, Lapp/flux/phone/Main$P;->type:I

    const/4 v4, 0x3

    if-ne v3, v4, :cond_0

    :cond_3
    invoke-virtual {p0, v2, p1}, Lapp/flux/phone/Main;->matches(Lapp/flux/phone/Main$P;Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_4

    goto :goto_0

    .line 1979
    :cond_4
    iget-object v3, v2, Lapp/flux/phone/Main$P;->group:Ljava/lang/String;

    iget-object v4, v2, Lapp/flux/phone/Main$P;->matchKey:Ljava/lang/String;

    iget v5, v2, Lapp/flux/phone/Main$P;->type:I

    invoke-virtual {v0, v3, v4, v5}, Lapp/flux/phone/Recents;->take(Ljava/lang/String;Ljava/lang/String;I)Lapp/flux/phone/Recents$Counts;

    move-result-object v3

    iput-object v3, v2, Lapp/flux/phone/Main$P;->counts:Lapp/flux/phone/Recents$Counts;

    .line 1980
    iget-object v3, v2, Lapp/flux/phone/Main$P;->counts:Lapp/flux/phone/Recents$Counts;

    iget v3, v3, Lapp/flux/phone/Recents$Counts;->total:I

    const/4 v4, 0x1

    if-ne v3, v4, :cond_0

    iget-object v3, p0, Lapp/flux/phone/Main;->shown:Ljava/util/List;

    invoke-interface {v3, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0
.end method

.method alertPermission()V
    .locals 4

    .line 3722
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x21

    if-lt v0, v1, :cond_1

    .line 3723
    const-string v0, "android.permission.POST_NOTIFICATIONS"

    invoke-virtual {p0, v0}, Lapp/flux/phone/Main;->ok(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_1

    .line 3724
    iget-object v1, p0, Lapp/flux/phone/Main;->prefs:Landroid/content/SharedPreferences;

    const/4 v2, 0x0

    const-string v3, "askedAlerts"

    invoke-interface {v1, v3, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 3725
    invoke-virtual {p0, v0}, Lapp/flux/phone/Main;->shouldShowRequestPermissionRationale(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 3726
    :cond_0
    iget-object v1, p0, Lapp/flux/phone/Main;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    const/4 v2, 0x1

    invoke-interface {v1, v3, v2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 3727
    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    const/16 v1, 0xe2

    invoke-virtual {p0, v0, v1}, Lapp/flux/phone/Main;->requestPermissions([Ljava/lang/String;I)V

    .line 3728
    goto :goto_0

    .line 3729
    :cond_1
    nop

    .line 3730
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.settings.APP_NOTIFICATION_SETTINGS"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 3731
    const-string v1, "android.provider.extra.APP_PACKAGE"

    invoke-virtual {p0}, Lapp/flux/phone/Main;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    .line 3729
    invoke-virtual {p0, v0}, Lapp/flux/phone/Main;->open(Landroid/content/Intent;)V

    .line 3732
    :goto_0
    return-void
.end method

.method alphabet()V
    .locals 12

    .line 4249
    iget-object v0, p0, Lapp/flux/phone/Main;->letters:Landroid/widget/TextView;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lapp/flux/phone/Main;->contentFrame:Landroid/widget/FrameLayout;

    iget-object v1, p0, Lapp/flux/phone/Main;->letters:Landroid/widget/TextView;

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->removeView(Landroid/view/View;)V

    .line 4250
    :cond_0
    const/4 v0, 0x0

    iput-object v0, p0, Lapp/flux/phone/Main;->letters:Landroid/widget/TextView;

    .line 4252
    iget v0, p0, Lapp/flux/phone/Main;->tab:I

    const/4 v1, 0x2

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-ne v0, v1, :cond_1

    iget-boolean v0, p0, Lapp/flux/phone/Main;->searching:Z

    if-nez v0, :cond_1

    iget-object v0, p0, Lapp/flux/phone/Main;->prefs:Landroid/content/SharedPreferences;

    const-string v4, "index"

    invoke-interface {v0, v4, v3}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lapp/flux/phone/Main;->shown:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_1

    .line 4251
    move v0, v3

    goto :goto_0

    :cond_1
    move v0, v2

    .line 4253
    :goto_0
    if-eqz v0, :cond_2

    const/16 v4, 0x20

    goto :goto_1

    :cond_2
    const/16 v4, 0xe

    :goto_1
    int-to-float v4, v4

    invoke-virtual {p0, v4}, Lapp/flux/phone/Main;->d(F)I

    move-result v4

    .line 4254
    iget-object v5, p0, Lapp/flux/phone/Main;->list:Landroid/widget/ListView;

    invoke-virtual {v5}, Landroid/widget/ListView;->getPaddingRight()I

    move-result v5

    if-eq v5, v4, :cond_3

    iget-object v5, p0, Lapp/flux/phone/Main;->list:Landroid/widget/ListView;

    const/high16 v6, 0x41600000    # 14.0f

    invoke-virtual {p0, v6}, Lapp/flux/phone/Main;->d(F)I

    move-result v6

    iget-object v7, p0, Lapp/flux/phone/Main;->list:Landroid/widget/ListView;

    invoke-virtual {v7}, Landroid/widget/ListView;->getPaddingBottom()I

    move-result v7

    invoke-virtual {v5, v6, v2, v4, v7}, Landroid/widget/ListView;->setPadding(IIII)V

    .line 4255
    :cond_3
    if-nez v0, :cond_4

    return-void

    .line 4256
    :cond_4
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    .line 4257
    move v4, v2

    :goto_2
    iget-object v5, p0, Lapp/flux/phone/Main;->shown:Ljava/util/List;

    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v5

    if-lt v4, v5, :cond_6

    .line 4258
    new-instance v5, Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/LinkedHashMap;->keySet()Ljava/util/Set;

    move-result-object v4

    invoke-direct {v5, v4}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 4259
    const/16 v4, 0xb

    iget v6, p0, Lapp/flux/phone/Main;->accent:I

    const-string v7, ""

    invoke-virtual {p0, v7, v4, v6}, Lapp/flux/phone/Main;->txt(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v6

    iput-object v6, p0, Lapp/flux/phone/Main;->letters:Landroid/widget/TextView;

    .line 4260
    invoke-virtual {v6, v2}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 4261
    const/16 v4, 0x1e

    invoke-virtual {v6, v4}, Landroid/widget/TextView;->setMaxLines(I)V

    .line 4262
    iget v4, p0, Lapp/flux/phone/Main;->CARD:I

    const/16 v7, 0x10

    invoke-virtual {p0, v6, v4, v7}, Lapp/flux/phone/Main;->bg(Landroid/view/View;II)V

    .line 4263
    const-string v4, "Slide to jump by letter"

    invoke-virtual {v6, v4}, Landroid/widget/TextView;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 4265
    invoke-virtual {p0}, Lapp/flux/phone/Main;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    invoke-virtual {v4}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v4

    iget v4, v4, Landroid/content/res/Configuration;->screenHeightDp:I

    add-int/lit16 v4, v4, -0x1c7

    div-int/lit8 v4, v4, 0x11

    const/16 v8, 0x18

    invoke-static {v8, v4}, Ljava/lang/Math;->min(II)I

    move-result v4

    const/4 v8, 0x3

    invoke-static {v8, v4}, Ljava/lang/Math;->max(II)I

    move-result v4

    .line 4264
    nop

    .line 4266
    new-instance v8, Ljava/util/ArrayList;

    invoke-direct {v8}, Ljava/util/ArrayList;-><init>()V

    .line 4267
    invoke-virtual {v5}, Ljava/util/ArrayList;->size()I

    move-result v9

    invoke-static {v4, v9}, Ljava/lang/Math;->min(II)I

    move-result v9

    .line 4268
    nop

    :goto_3
    if-lt v2, v9, :cond_5

    .line 4270
    const-string v2, "\n"

    invoke-static {v2, v8}, Ljava/lang/String;->join(Ljava/lang/CharSequence;Ljava/lang/Iterable;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v6, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 4271
    const/16 v2, 0x8

    const/16 v4, 0xc

    invoke-virtual {v6, v2, v4, v3, v1}, Landroid/widget/TextView;->setAutoSizeTextTypeUniformWithConfiguration(IIII)V

    .line 4273
    new-instance v1, Landroid/widget/FrameLayout$LayoutParams;

    .line 4274
    const/high16 v2, 0x41d00000    # 26.0f

    invoke-virtual {p0, v2}, Lapp/flux/phone/Main;->d(F)I

    move-result v2

    mul-int/lit8 v9, v9, 0x11

    add-int/2addr v9, v7

    int-to-float v3, v9

    invoke-virtual {p0, v3}, Lapp/flux/phone/Main;->d(F)I

    move-result v3

    .line 4273
    const/16 v4, 0x15

    invoke-direct {v1, v2, v3, v4}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    .line 4272
    nop

    .line 4275
    iget-object v2, p0, Lapp/flux/phone/Main;->contentFrame:Landroid/widget/FrameLayout;

    invoke-virtual {v2, v6, v1}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 4276
    const/high16 v1, 0x40800000    # 4.0f

    invoke-virtual {p0, v1}, Lapp/flux/phone/Main;->d(F)I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {v6, v1}, Landroid/widget/TextView;->setElevation(F)V

    .line 4277
    nop

    .line 4278
    new-instance v1, Lapp/flux/phone/Main$$ExternalSyntheticLambda156;

    invoke-direct {v1, p0, v5, v0}, Lapp/flux/phone/Main$$ExternalSyntheticLambda156;-><init>(Lapp/flux/phone/Main;Ljava/util/ArrayList;Ljava/util/LinkedHashMap;)V

    .line 4277
    invoke-virtual {v6, v1}, Landroid/widget/TextView;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    .line 4294
    return-void

    .line 4269
    :cond_5
    int-to-float v4, v2

    invoke-virtual {v5}, Ljava/util/ArrayList;->size()I

    move-result v10

    int-to-float v10, v10

    const/high16 v11, 0x3f800000    # 1.0f

    sub-float/2addr v10, v11

    mul-float/2addr v4, v10

    add-int/lit8 v10, v9, -0x1

    invoke-static {v3, v10}, Ljava/lang/Math;->max(II)I

    move-result v10

    int-to-float v10, v10

    div-float/2addr v4, v10

    invoke-static {v4}, Ljava/lang/Math;->round(F)I

    move-result v4

    invoke-virtual {v5, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    invoke-interface {v8, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 4268
    add-int/lit8 v2, v2, 0x1

    goto :goto_3

    .line 4257
    :cond_6
    iget-object v5, p0, Lapp/flux/phone/Main;->shown:Ljava/util/List;

    invoke-interface {v5, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lapp/flux/phone/Main$P;

    iget-object v5, v5, Lapp/flux/phone/Main$P;->group:Ljava/lang/String;

    add-int/lit8 v4, v4, 0x1

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-virtual {v0, v5, v6}, Ljava/util/LinkedHashMap;->putIfAbsent(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto/16 :goto_2
.end method

.method appDetails(Lapp/flux/phone/Main$P;)V
    .locals 5

    .line 3735
    new-instance v0, Lapp/flux/phone/Main$Sheet;

    iget-object v1, p1, Lapp/flux/phone/Main$P;->name:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    iget-object v3, p1, Lapp/flux/phone/Main$P;->app:Ljava/lang/String;

    invoke-static {v3}, Lapp/flux/phone/AppSource;->label(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v3, "  \u00b7  "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v3, p1, Lapp/flux/phone/Main$P;->info:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, p0, v1, v2}, Lapp/flux/phone/Main$Sheet;-><init>(Lapp/flux/phone/Main;Ljava/lang/String;Ljava/lang/String;)V

    .line 3736
    iget-wide v1, p1, Lapp/flux/phone/Main$P;->logId:J

    const-wide/16 v3, 0x0

    cmp-long v1, v1, v3

    if-lez v1, :cond_0

    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x24

    if-lt v1, v2, :cond_0

    .line 3737
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Call via "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p1, Lapp/flux/phone/Main$P;->app:Ljava/lang/String;

    invoke-static {v2}, Lapp/flux/phone/AppSource;->label(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Lapp/flux/phone/Main$$ExternalSyntheticLambda218;

    invoke-direct {v2, p0, p1}, Lapp/flux/phone/Main$$ExternalSyntheticLambda218;-><init>(Lapp/flux/phone/Main;Lapp/flux/phone/Main$P;)V

    const v3, 0xe0b0

    invoke-virtual {v0, v3, v1, v2}, Lapp/flux/phone/Main$Sheet;->item(ILjava/lang/String;Ljava/lang/Runnable;)V

    .line 3738
    nop

    .line 3739
    nop

    .line 3738
    const-string v1, "Android sends this callback to the original app. It may show its own screen."

    invoke-virtual {p0, v0, v1}, Lapp/flux/phone/Main;->description(Lapp/flux/phone/Main$Sheet;Ljava/lang/String;)V

    .line 3741
    :cond_0
    new-instance v1, Lapp/flux/phone/Main$$ExternalSyntheticLambda219;

    invoke-direct {v1, p0, p1}, Lapp/flux/phone/Main$$ExternalSyntheticLambda219;-><init>(Lapp/flux/phone/Main;Lapp/flux/phone/Main$P;)V

    const p1, 0xe889

    const-string v2, "Call history"

    invoke-virtual {v0, p1, v2, v1}, Lapp/flux/phone/Main$Sheet;->item(ILjava/lang/String;Ljava/lang/Runnable;)V

    .line 3742
    invoke-virtual {v0}, Lapp/flux/phone/Main$Sheet;->show()V

    .line 3743
    return-void
.end method

.method appearance()V
    .locals 29

    .line 1449
    move-object/from16 v14, p0

    new-instance v15, Lapp/flux/phone/Main$Sheet;

    const-string v0, "Appearance"

    const-string v1, "Preview before applying"

    invoke-direct {v15, v14, v0, v1}, Lapp/flux/phone/Main$Sheet;-><init>(Lapp/flux/phone/Main;Ljava/lang/String;Ljava/lang/String;)V

    .line 1450
    const/4 v13, 0x7

    new-array v12, v13, [I

    const v0, -0x3e362f

    const/4 v1, 0x1

    aput v0, v12, v1

    const/4 v0, 0x2

    const v2, -0x5e3501

    aput v2, v12, v0

    const/4 v0, 0x3

    const v2, -0x6a2042

    aput v2, v12, v0

    const/4 v0, 0x4

    const v2, -0x344706

    aput v2, v12, v0

    const/16 v0, -0x426e

    const/4 v11, 0x5

    aput v0, v12, v11

    const/4 v0, 0x6

    const/16 v2, -0x5742

    aput v2, v12, v0

    .line 1451
    const-string v8, "Apricot"

    const-string v9, "Rose"

    const-string v3, "Wallpaper"

    const-string v4, "Silver"

    const-string v5, "Sky"

    const-string v6, "Mint"

    const-string v7, "Lilac"

    filled-new-array/range {v3 .. v9}, [Ljava/lang/String;

    move-result-object v16

    .line 1452
    new-array v10, v1, [I

    .line 1453
    iget-object v0, v14, Lapp/flux/phone/Main;->prefs:Landroid/content/SharedPreferences;

    const-string v2, "dynamic"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    const/4 v9, 0x0

    if-nez v0, :cond_2

    .line 1454
    move v0, v1

    :goto_0
    if-lt v0, v13, :cond_0

    goto :goto_1

    :cond_0
    iget v2, v14, Lapp/flux/phone/Main;->accent:I

    aget v3, v12, v0

    if-ne v2, v3, :cond_1

    aput v0, v10, v9

    :cond_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 1455
    :cond_2
    :goto_1
    iget-object v0, v14, Lapp/flux/phone/Main;->prefs:Landroid/content/SharedPreferences;

    const-string v2, "black"

    invoke-interface {v0, v2, v9}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    new-array v8, v1, [Z

    aput-boolean v0, v8, v9

    .line 1456
    iget-object v0, v15, Lapp/flux/phone/Main$Sheet;->body:Landroid/widget/LinearLayout;

    invoke-virtual/range {p0 .. p0}, Lapp/flux/phone/Main;->col()Landroid/widget/LinearLayout;

    move-result-object v1

    const/4 v2, -0x2

    const/4 v7, -0x1

    invoke-virtual {v14, v0, v1, v7, v2}, Lapp/flux/phone/Main;->put(Landroid/widget/LinearLayout;Landroid/view/View;II)Landroid/view/View;

    move-result-object v0

    move-object v5, v0

    check-cast v5, Landroid/widget/LinearLayout;

    .line 1457
    const/16 v0, 0xc

    invoke-virtual {v14, v5, v0, v0}, Lapp/flux/phone/Main;->pad(Landroid/view/View;II)V

    .line 1458
    invoke-virtual/range {p0 .. p0}, Lapp/flux/phone/Main;->row()Landroid/widget/LinearLayout;

    move-result-object v1

    const/16 v2, 0x3e

    invoke-virtual {v14, v5, v1, v7, v2}, Lapp/flux/phone/Main;->put(Landroid/widget/LinearLayout;Landroid/view/View;II)Landroid/view/View;

    move-result-object v1

    move-object v6, v1

    check-cast v6, Landroid/widget/LinearLayout;

    .line 1459
    const/16 v1, 0xa

    invoke-virtual {v14, v6, v1, v9}, Lapp/flux/phone/Main;->pad(Landroid/view/View;II)V

    .line 1460
    const-string v1, "A"

    iget v2, v14, Lapp/flux/phone/Main;->FG:I

    const/16 v4, 0x11

    invoke-virtual {v14, v1, v4, v2}, Lapp/flux/phone/Main;->txt(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v1

    const/16 v2, 0x28

    invoke-virtual {v14, v6, v1, v2, v2}, Lapp/flux/phone/Main;->put(Landroid/widget/LinearLayout;Landroid/view/View;II)Landroid/view/View;

    move-result-object v1

    move-object/from16 v17, v1

    check-cast v17, Landroid/widget/TextView;

    .line 1461
    invoke-virtual {v14, v6, v0}, Lapp/flux/phone/Main;->gap(Landroid/widget/LinearLayout;I)V

    .line 1462
    const-string v0, "Ali Hassan"

    iget v1, v14, Lapp/flux/phone/Main;->FG:I

    invoke-virtual {v14, v0, v4, v1}, Lapp/flux/phone/Main;->left(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {v14, v6, v0, v9, v7}, Lapp/flux/phone/Main;->put(Landroid/widget/LinearLayout;Landroid/view/View;II)Landroid/view/View;

    .line 1463
    const/16 v0, 0x17

    iget v1, v14, Lapp/flux/phone/Main;->accent:I

    const v3, 0xe0b0

    invoke-virtual {v14, v3, v0, v1}, Lapp/flux/phone/Main;->icon(III)Landroid/widget/TextView;

    move-result-object v0

    const/16 v1, 0x26

    invoke-virtual {v14, v6, v0, v1, v1}, Lapp/flux/phone/Main;->put(Landroid/widget/LinearLayout;Landroid/view/View;II)Landroid/view/View;

    move-result-object v0

    move-object/from16 v18, v0

    check-cast v18, Landroid/widget/TextView;

    .line 1464
    const/16 v0, 0x8

    invoke-virtual {v14, v5, v0}, Lapp/flux/phone/Main;->gap(Landroid/widget/LinearLayout;I)V

    .line 1465
    invoke-virtual/range {p0 .. p0}, Lapp/flux/phone/Main;->row()Landroid/widget/LinearLayout;

    move-result-object v0

    const/16 v3, 0x32

    invoke-virtual {v14, v5, v0, v7, v3}, Lapp/flux/phone/Main;->put(Landroid/widget/LinearLayout;Landroid/view/View;II)Landroid/view/View;

    move-result-object v0

    move-object v1, v0

    check-cast v1, Landroid/widget/LinearLayout;

    .line 1466
    iget v0, v14, Lapp/flux/phone/Main;->FG:I

    const v13, 0xe924

    const/16 v7, 0x16

    invoke-virtual {v14, v13, v7, v0}, Lapp/flux/phone/Main;->icon(III)Landroid/widget/TextView;

    move-result-object v0

    const/16 v3, 0x38

    const/16 v4, 0x20

    invoke-virtual {v14, v1, v0, v3, v4}, Lapp/flux/phone/Main;->put(Landroid/widget/LinearLayout;Landroid/view/View;II)Landroid/view/View;

    move-result-object v0

    move-object/from16 v22, v0

    check-cast v22, Landroid/widget/TextView;

    .line 1467
    invoke-virtual {v14, v1, v7}, Lapp/flux/phone/Main;->gap(Landroid/widget/LinearLayout;I)V

    .line 1468
    const v0, 0xe83a

    iget v3, v14, Lapp/flux/phone/Main;->DIM:I

    invoke-virtual {v14, v0, v7, v3}, Lapp/flux/phone/Main;->icon(III)Landroid/widget/TextView;

    move-result-object v0

    const/16 v3, 0x2a

    invoke-virtual {v14, v1, v0, v3, v2}, Lapp/flux/phone/Main;->put(Landroid/widget/LinearLayout;Landroid/view/View;II)Landroid/view/View;

    .line 1469
    invoke-virtual {v14, v1, v7}, Lapp/flux/phone/Main;->gap(Landroid/widget/LinearLayout;I)V

    .line 1470
    const v0, 0xe7fc

    iget v4, v14, Lapp/flux/phone/Main;->DIM:I

    invoke-virtual {v14, v0, v7, v4}, Lapp/flux/phone/Main;->icon(III)Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {v14, v1, v0, v3, v2}, Lapp/flux/phone/Main;->put(Landroid/widget/LinearLayout;Landroid/view/View;II)Landroid/view/View;

    .line 1471
    iget-object v0, v15, Lapp/flux/phone/Main$Sheet;->body:Landroid/widget/LinearLayout;

    const/16 v2, 0xf

    iget v3, v14, Lapp/flux/phone/Main;->FG:I

    const-string v4, ""

    invoke-virtual {v14, v4, v2, v3}, Lapp/flux/phone/Main;->txt(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v2

    const/16 v3, 0x24

    const/4 v4, -0x1

    invoke-virtual {v14, v0, v2, v4, v3}, Lapp/flux/phone/Main;->put(Landroid/widget/LinearLayout;Landroid/view/View;II)Landroid/view/View;

    move-result-object v0

    move-object/from16 v20, v0

    check-cast v20, Landroid/widget/TextView;

    .line 1472
    iget-object v0, v15, Lapp/flux/phone/Main$Sheet;->body:Landroid/widget/LinearLayout;

    invoke-virtual/range {p0 .. p0}, Lapp/flux/phone/Main;->row()Landroid/widget/LinearLayout;

    move-result-object v2

    const/16 v3, 0x30

    invoke-virtual {v14, v0, v2, v4, v3}, Lapp/flux/phone/Main;->put(Landroid/widget/LinearLayout;Landroid/view/View;II)Landroid/view/View;

    move-result-object v0

    move-object v3, v0

    check-cast v3, Landroid/widget/LinearLayout;

    .line 1473
    const/4 v2, 0x7

    new-array v0, v2, [Landroid/view/View;

    .line 1475
    new-instance v14, Lapp/flux/phone/Main$$ExternalSyntheticLambda214;

    move-object/from16 v19, v0

    move-object v0, v14

    move-object/from16 v23, v1

    move-object/from16 v1, p0

    move/from16 v24, v2

    move-object v2, v10

    move-object/from16 v25, v3

    move-object v3, v12

    move/from16 v21, v4

    move-object v4, v8

    move-object/from16 v7, v17

    move-object/from16 v26, v8

    move-object/from16 v8, v18

    move-object/from16 v9, v23

    move-object/from16 v27, v10

    move-object/from16 v10, v22

    move-object/from16 v11, v20

    move-object/from16 v28, v12

    move-object/from16 v12, v16

    move-object/from16 v17, v15

    move/from16 v15, v24

    move-object/from16 v13, v19

    invoke-direct/range {v0 .. v13}, Lapp/flux/phone/Main$$ExternalSyntheticLambda214;-><init>(Lapp/flux/phone/Main;[I[I[ZLandroid/widget/LinearLayout;Landroid/widget/LinearLayout;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/LinearLayout;Landroid/widget/TextView;Landroid/widget/TextView;[Ljava/lang/String;[Landroid/view/View;)V

    .line 1474
    nop

    .line 1528
    const/4 v9, 0x0

    :goto_2
    if-lt v9, v15, :cond_3

    .line 1542
    invoke-interface {v14}, Ljava/lang/Runnable;->run()V

    .line 1543
    move-object/from16 v0, v17

    iget-object v1, v0, Lapp/flux/phone/Main$Sheet;->body:Landroid/widget/LinearLayout;

    const/16 v2, 0x10

    move-object/from16 v3, p0

    iget v4, v3, Lapp/flux/phone/Main;->FG:I

    const-string v5, "Toggle AMOLED preview"

    invoke-virtual {v3, v5, v2, v4}, Lapp/flux/phone/Main;->txt(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v2

    const/16 v4, 0x32

    const/4 v5, -0x1

    invoke-virtual {v3, v1, v2, v5, v4}, Lapp/flux/phone/Main;->put(Landroid/widget/LinearLayout;Landroid/view/View;II)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    .line 1544
    iget v2, v3, Lapp/flux/phone/Main;->SOFT:I

    const/16 v6, 0x16

    invoke-virtual {v3, v1, v2, v6}, Lapp/flux/phone/Main;->bg(Landroid/view/View;II)V

    .line 1545
    iget-object v2, v0, Lapp/flux/phone/Main$Sheet;->body:Landroid/widget/LinearLayout;

    const/4 v7, 0x5

    invoke-virtual {v3, v2, v7}, Lapp/flux/phone/Main;->gap(Landroid/widget/LinearLayout;I)V

    .line 1546
    nop

    .line 1547
    nop

    .line 1548
    new-instance v2, Lapp/flux/phone/Main$$ExternalSyntheticLambda216;

    move-object/from16 v8, v26

    invoke-direct {v2, v8, v14}, Lapp/flux/phone/Main$$ExternalSyntheticLambda216;-><init>([ZLjava/lang/Runnable;)V

    .line 1546
    invoke-virtual {v3, v1, v2}, Lapp/flux/phone/Main;->click(Landroid/view/View;Ljava/lang/Runnable;)V

    .line 1552
    nop

    .line 1553
    nop

    .line 1554
    nop

    .line 1555
    new-instance v1, Lapp/flux/phone/Main$$ExternalSyntheticLambda217;

    move-object/from16 v10, v27

    move-object/from16 v2, v28

    invoke-direct {v1, v3, v10, v2, v8}, Lapp/flux/phone/Main$$ExternalSyntheticLambda217;-><init>(Lapp/flux/phone/Main;[I[I[Z)V

    .line 1552
    const v2, 0xe5ca

    const-string v3, "Apply theme"

    invoke-virtual {v0, v2, v3, v1}, Lapp/flux/phone/Main$Sheet;->item(ILjava/lang/String;Ljava/lang/Runnable;)V

    .line 1565
    const-string v1, "First names only"

    const v2, 0xe7fb

    const-string v3, "firstOnly"

    invoke-virtual {v0, v3, v1, v2}, Lapp/flux/phone/Main$Sheet;->toggle(Ljava/lang/String;Ljava/lang/String;I)V

    .line 1566
    const-string v1, "Slower navigation pill"

    const v2, 0xe8b5

    const-string v3, "slowPill"

    invoke-virtual {v0, v3, v1, v2}, Lapp/flux/phone/Main$Sheet;->toggle(Ljava/lang/String;Ljava/lang/String;I)V

    .line 1567
    const-string v1, "Collapse header on scroll"

    const v2, 0xe5ce

    const-string v3, "collapse"

    invoke-virtual {v0, v3, v1, v2}, Lapp/flux/phone/Main$Sheet;->toggle(Ljava/lang/String;Ljava/lang/String;I)V

    .line 1568
    const-string v1, "Favorites container"

    const v2, 0xe838

    const-string v3, "favBox"

    invoke-virtual {v0, v3, v1, v2}, Lapp/flux/phone/Main$Sheet;->toggle(Ljava/lang/String;Ljava/lang/String;I)V

    .line 1569
    const-string v1, "Expand recent calls"

    const v2, 0xe5cf

    const-string v3, "expandRows"

    invoke-virtual {v0, v3, v1, v2}, Lapp/flux/phone/Main$Sheet;->toggle(Ljava/lang/String;Ljava/lang/String;I)V

    .line 1570
    const-string v1, "floating"

    const-string v2, "Floating navigation"

    const v11, 0xe924

    invoke-virtual {v0, v1, v2, v11}, Lapp/flux/phone/Main$Sheet;->toggle(Ljava/lang/String;Ljava/lang/String;I)V

    .line 1571
    const-string v1, "Blur and tint call photos"

    const v2, 0xe40a

    const-string v3, "blur"

    invoke-virtual {v0, v3, v1, v2}, Lapp/flux/phone/Main$Sheet;->toggle(Ljava/lang/String;Ljava/lang/String;I)V

    move-object/from16 v1, p0

    invoke-static {v1, v0}, Lapp/flux/phone/UiTweaks;->addAppearanceOptions(Lapp/flux/phone/Main;Lapp/flux/phone/Main$Sheet;)V

    .line 1572
    invoke-virtual {v0}, Lapp/flux/phone/Main$Sheet;->show()V

    .line 1573
    return-void

    .line 1529
    :cond_3
    move-object/from16 v3, p0

    move-object/from16 v0, v17

    move-object/from16 v8, v26

    move-object/from16 v10, v27

    move-object/from16 v2, v28

    const/16 v4, 0x32

    const/4 v5, -0x1

    const/16 v6, 0x16

    const/4 v7, 0x5

    const v11, 0xe924

    .line 1530
    new-instance v1, Landroid/widget/FrameLayout;

    invoke-direct {v1, v3}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    move-object/from16 v12, v25

    const/4 v13, 0x0

    invoke-virtual {v3, v12, v1, v13, v5}, Lapp/flux/phone/Main;->put(Landroid/widget/LinearLayout;Landroid/view/View;II)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/FrameLayout;

    .line 1531
    new-instance v4, Landroid/view/View;

    invoke-direct {v4, v3}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    aput-object v4, v19, v9

    .line 1532
    new-instance v5, Landroid/widget/FrameLayout$LayoutParams;

    const/high16 v6, 0x41e00000    # 28.0f

    invoke-virtual {v3, v6}, Lapp/flux/phone/Main;->d(F)I

    move-result v7

    invoke-virtual {v3, v6}, Lapp/flux/phone/Main;->d(F)I

    move-result v6

    const/16 v11, 0x11

    invoke-direct {v5, v7, v6, v11}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    invoke-virtual {v1, v4, v5}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1533
    if-nez v9, :cond_4

    const v5, 0x106003b

    invoke-virtual {v3, v5}, Lapp/flux/phone/Main;->getColor(I)I

    move-result v5

    goto :goto_3

    :cond_4
    aget v5, v2, v9

    :goto_3
    const/16 v6, 0x14

    invoke-virtual {v3, v4, v5, v6}, Lapp/flux/phone/Main;->bg(Landroid/view/View;II)V

    .line 1534
    aget-object v4, v16, v9

    invoke-virtual {v1, v4}, Landroid/widget/FrameLayout;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 1535
    nop

    .line 1536
    nop

    .line 1537
    new-instance v4, Lapp/flux/phone/Main$$ExternalSyntheticLambda215;

    invoke-direct {v4, v10, v9, v14}, Lapp/flux/phone/Main$$ExternalSyntheticLambda215;-><init>([IILjava/lang/Runnable;)V

    .line 1535
    invoke-virtual {v3, v1, v4}, Lapp/flux/phone/Main;->click(Landroid/view/View;Ljava/lang/Runnable;)V

    .line 1528
    add-int/lit8 v9, v9, 0x1

    move-object/from16 v17, v0

    move-object/from16 v28, v2

    move-object/from16 v26, v8

    move-object/from16 v27, v10

    move-object/from16 v25, v12

    goto/16 :goto_2
.end method

.method archive(Landroid/net/Uri;)V
    .locals 2

    .line 4855
    invoke-virtual {p0}, Lapp/flux/phone/Main;->locked()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 4856
    new-instance v0, Lapp/flux/phone/Main$$ExternalSyntheticLambda221;

    invoke-direct {v0, p0, p1}, Lapp/flux/phone/Main$$ExternalSyntheticLambda221;-><init>(Lapp/flux/phone/Main;Landroid/net/Uri;)V

    invoke-virtual {p0, v0}, Lapp/flux/phone/Main;->authenticate(Ljava/lang/Runnable;)V

    .line 4857
    return-void

    .line 4859
    :cond_0
    const-string v0, "Exporting archive\u2026"

    invoke-virtual {p0, v0}, Lapp/flux/phone/Main;->toast(Ljava/lang/String;)V

    .line 4860
    sget-object v0, Lapp/flux/phone/Main;->pool:Ljava/util/concurrent/ExecutorService;

    .line 4861
    new-instance v1, Lapp/flux/phone/Main$$ExternalSyntheticLambda222;

    invoke-direct {v1, p0, p1}, Lapp/flux/phone/Main$$ExternalSyntheticLambda222;-><init>(Lapp/flux/phone/Main;Landroid/net/Uri;)V

    .line 4860
    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 4906
    return-void
.end method

.method assign(Ljava/lang/String;)V
    .locals 9

    .line 1197
    new-instance v6, Lapp/flux/phone/Main$Sheet;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Speed dial "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "Enter a number or choose a contact"

    invoke-direct {v6, p0, v0, v1}, Lapp/flux/phone/Main$Sheet;-><init>(Lapp/flux/phone/Main;Ljava/lang/String;Ljava/lang/String;)V

    .line 1198
    iget-object v0, p0, Lapp/flux/phone/Main;->prefs:Landroid/content/SharedPreferences;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "speed"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 1199
    nop

    .line 1200
    nop

    .line 1201
    nop

    .line 1202
    new-instance v0, Lapp/flux/phone/Main$$ExternalSyntheticLambda157;

    invoke-direct {v0, p0, p1}, Lapp/flux/phone/Main$$ExternalSyntheticLambda157;-><init>(Lapp/flux/phone/Main;Ljava/lang/String;)V

    .line 1199
    const v1, 0xe872

    const-string v2, "Clear assignment"

    invoke-virtual {v6, v1, v2, v0}, Lapp/flux/phone/Main$Sheet;->item(ILjava/lang/String;Ljava/lang/Runnable;)V

    .line 1206
    :cond_0
    iget-object v0, v6, Lapp/flux/phone/Main$Sheet;->body:Landroid/widget/LinearLayout;

    new-instance v1, Landroid/widget/EditText;

    invoke-direct {v1, p0}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    const/16 v2, 0x37

    const/4 v3, -0x1

    invoke-virtual {p0, v0, v1, v3, v2}, Lapp/flux/phone/Main;->put(Landroid/widget/LinearLayout;Landroid/view/View;II)Landroid/view/View;

    move-result-object v0

    move-object v7, v0

    check-cast v7, Landroid/widget/EditText;

    .line 1207
    iget v0, p0, Lapp/flux/phone/Main;->SOFT:I

    const/16 v1, 0x14

    invoke-virtual {p0, v7, v0, v1}, Lapp/flux/phone/Main;->bg(Landroid/view/View;II)V

    .line 1208
    const/16 v0, 0x10

    const/4 v1, 0x0

    invoke-virtual {p0, v7, v0, v1}, Lapp/flux/phone/Main;->pad(Landroid/view/View;II)V

    .line 1209
    const-string v0, "Name or number"

    invoke-virtual {v7, v0}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    .line 1210
    invoke-virtual {v7}, Landroid/widget/EditText;->setSingleLine()V

    .line 1211
    iget v0, p0, Lapp/flux/phone/Main;->FG:I

    invoke-virtual {v7, v0}, Landroid/widget/EditText;->setTextColor(I)V

    .line 1212
    iget-object v0, v6, Lapp/flux/phone/Main$Sheet;->body:Landroid/widget/LinearLayout;

    const/16 v1, 0xa

    invoke-virtual {p0, v0, v1}, Lapp/flux/phone/Main;->gap(Landroid/widget/LinearLayout;I)V

    .line 1213
    iget-object v0, v6, Lapp/flux/phone/Main$Sheet;->body:Landroid/widget/LinearLayout;

    invoke-virtual {p0}, Lapp/flux/phone/Main;->col()Landroid/widget/LinearLayout;

    move-result-object v1

    const/4 v2, -0x2

    invoke-virtual {p0, v0, v1, v3, v2}, Lapp/flux/phone/Main;->put(Landroid/widget/LinearLayout;Landroid/view/View;II)Landroid/view/View;

    move-result-object v0

    move-object v2, v0

    check-cast v2, Landroid/widget/LinearLayout;

    .line 1215
    new-instance v8, Lapp/flux/phone/Main$$ExternalSyntheticLambda158;

    move-object v0, v8

    move-object v1, p0

    move-object v3, v7

    move-object v4, p1

    move-object v5, v6

    invoke-direct/range {v0 .. v5}, Lapp/flux/phone/Main$$ExternalSyntheticLambda158;-><init>(Lapp/flux/phone/Main;Landroid/widget/LinearLayout;Landroid/widget/EditText;Ljava/lang/String;Lapp/flux/phone/Main$Sheet;)V

    .line 1214
    nop

    .line 1248
    invoke-virtual {p0, v7, v8}, Lapp/flux/phone/Main;->watch(Landroid/widget/EditText;Ljava/lang/Runnable;)V

    .line 1249
    invoke-interface {v8}, Ljava/lang/Runnable;->run()V

    .line 1250
    invoke-virtual {v6}, Lapp/flux/phone/Main$Sheet;->show()V

    .line 1251
    return-void
.end method

.method authenticate(Ljava/lang/Runnable;)V
    .locals 4

    .line 5202
    iget-boolean v0, p0, Lapp/flux/phone/Main;->checking:Z

    if-eqz v0, :cond_0

    return-void

    .line 5204
    :cond_0
    nop

    .line 5203
    nop

    .line 5206
    const-class v0, Landroid/hardware/biometrics/BiometricManager;

    invoke-virtual {p0, v0}, Lapp/flux/phone/Main;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/hardware/biometrics/BiometricManager;

    .line 5207
    const v1, 0x800f

    invoke-virtual {v0, v1}, Landroid/hardware/biometrics/BiometricManager;->canAuthenticate(I)I

    move-result v0

    .line 5206
    if-eqz v0, :cond_1

    .line 5209
    const-string p1, "Set up a screen lock or biometric first"

    invoke-virtual {p0, p1}, Lapp/flux/phone/Main;->toast(Ljava/lang/String;)V

    .line 5210
    return-void

    .line 5212
    :cond_1
    const/4 v0, 0x1

    iput-boolean v0, p0, Lapp/flux/phone/Main;->checking:Z

    .line 5213
    new-instance v0, Landroid/hardware/biometrics/BiometricPrompt$Builder;

    invoke-direct {v0, p0}, Landroid/hardware/biometrics/BiometricPrompt$Builder;-><init>(Landroid/content/Context;)V

    .line 5214
    const-string v2, "Unlock call recordings"

    invoke-virtual {v0, v2}, Landroid/hardware/biometrics/BiometricPrompt$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/hardware/biometrics/BiometricPrompt$Builder;

    move-result-object v0

    .line 5215
    invoke-virtual {v0, v1}, Landroid/hardware/biometrics/BiometricPrompt$Builder;->setAllowedAuthenticators(I)Landroid/hardware/biometrics/BiometricPrompt$Builder;

    move-result-object v0

    .line 5216
    invoke-virtual {v0}, Landroid/hardware/biometrics/BiometricPrompt$Builder;->build()Landroid/hardware/biometrics/BiometricPrompt;

    move-result-object v0

    .line 5218
    new-instance v1, Landroid/os/CancellationSignal;

    invoke-direct {v1}, Landroid/os/CancellationSignal;-><init>()V

    .line 5219
    invoke-virtual {p0}, Lapp/flux/phone/Main;->getMainExecutor()Ljava/util/concurrent/Executor;

    move-result-object v2

    .line 5220
    new-instance v3, Lapp/flux/phone/Main$14;

    invoke-direct {v3, p0, p1}, Lapp/flux/phone/Main$14;-><init>(Lapp/flux/phone/Main;Ljava/lang/Runnable;)V

    .line 5217
    invoke-virtual {v0, v1, v2, v3}, Landroid/hardware/biometrics/BiometricPrompt;->authenticate(Landroid/os/CancellationSignal;Ljava/util/concurrent/Executor;Landroid/hardware/biometrics/BiometricPrompt$AuthenticationCallback;)V

    .line 5234
    return-void
.end method

.method backup()V
    .locals 5

    .line 4909
    new-instance v0, Lapp/flux/phone/Main$Sheet;

    const-string v1, "Backup"

    const-string v2, "Appearance, layout and gestures"

    invoke-direct {v0, p0, v1, v2}, Lapp/flux/phone/Main$Sheet;-><init>(Lapp/flux/phone/Main;Ljava/lang/String;Ljava/lang/String;)V

    .line 4910
    new-instance v1, Lapp/flux/phone/Main$$ExternalSyntheticLambda61;

    invoke-direct {v1, p0}, Lapp/flux/phone/Main$$ExternalSyntheticLambda61;-><init>(Lapp/flux/phone/Main;)V

    const v2, 0xe2c6

    const-string v3, "Export personal archive"

    invoke-virtual {v0, v2, v3, v1}, Lapp/flux/phone/Main$Sheet;->item(ILjava/lang/String;Ljava/lang/Runnable;)V

    .line 4911
    nop

    .line 4912
    nop

    .line 4913
    nop

    .line 4914
    new-instance v1, Lapp/flux/phone/Main$$ExternalSyntheticLambda62;

    invoke-direct {v1, p0}, Lapp/flux/phone/Main$$ExternalSyntheticLambda62;-><init>(Lapp/flux/phone/Main;)V

    .line 4911
    const-string v3, "Export settings"

    invoke-virtual {v0, v2, v3, v1}, Lapp/flux/phone/Main$Sheet;->item(ILjava/lang/String;Ljava/lang/Runnable;)V

    .line 4921
    nop

    .line 4922
    nop

    .line 4923
    nop

    .line 4924
    new-instance v1, Lapp/flux/phone/Main$$ExternalSyntheticLambda63;

    invoke-direct {v1, p0}, Lapp/flux/phone/Main$$ExternalSyntheticLambda63;-><init>(Lapp/flux/phone/Main;)V

    .line 4921
    const v2, 0xe2c4

    const-string v3, "Restore settings"

    invoke-virtual {v0, v2, v3, v1}, Lapp/flux/phone/Main$Sheet;->item(ILjava/lang/String;Ljava/lang/Runnable;)V

    .line 4931
    nop

    .line 4932
    iget-object v1, v0, Lapp/flux/phone/Main$Sheet;->body:Landroid/widget/LinearLayout;

    .line 4933
    nop

    .line 4934
    nop

    .line 4936
    nop

    .line 4937
    iget v2, p0, Lapp/flux/phone/Main;->DIM:I

    .line 4933
    const-string v3, "The settings-only export excludes personal data, contact overrides, favorite order, notes, reminders and call history."

    const/16 v4, 0xe

    invoke-virtual {p0, v3, v4, v2}, Lapp/flux/phone/Main;->left(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v2

    .line 4938
    nop

    .line 4939
    nop

    .line 4931
    const/4 v3, -0x1

    const/4 v4, -0x2

    invoke-virtual {p0, v1, v2, v3, v4}, Lapp/flux/phone/Main;->put(Landroid/widget/LinearLayout;Landroid/view/View;II)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    .line 4930
    nop

    .line 4940
    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 4941
    invoke-virtual {v0}, Lapp/flux/phone/Main$Sheet;->show()V

    .line 4942
    return-void
.end method

.method bottomSurface()I
    .locals 1

    .line 310
    iget-boolean v0, p0, Lapp/flux/phone/Main;->floating:Z

    if-nez v0, :cond_1

    iget-boolean v0, p0, Lapp/flux/phone/Main;->searching:Z

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    iget v0, p0, Lapp/flux/phone/Main;->BAR:I

    goto :goto_1

    :cond_1
    :goto_0
    iget v0, p0, Lapp/flux/phone/Main;->BG:I

    :goto_1
    return v0
.end method

.method buttonShape()V
    .locals 9

    .line 1576
    new-instance v0, Lapp/flux/phone/Main$Sheet;

    const-string v1, "Call button"

    const-string v2, "Dial and end call"

    invoke-direct {v0, p0, v1, v2}, Lapp/flux/phone/Main$Sheet;-><init>(Lapp/flux/phone/Main;Ljava/lang/String;Ljava/lang/String;)V

    .line 1577
    const-string v1, "Rounded rectangle"

    const-string v2, "Squircle"

    const-string v3, "Pill"

    filled-new-array {v3, v1, v2}, [Ljava/lang/String;

    move-result-object v1

    .line 1578
    const/4 v2, 0x0

    move v3, v2

    :goto_0
    const/4 v4, 0x3

    if-lt v3, v4, :cond_0

    .line 1592
    invoke-virtual {v0}, Lapp/flux/phone/Main$Sheet;->show()V

    .line 1593
    return-void

    .line 1579
    :cond_0
    nop

    .line 1580
    iget-object v4, v0, Lapp/flux/phone/Main$Sheet;->body:Landroid/widget/LinearLayout;

    invoke-virtual {p0}, Lapp/flux/phone/Main;->row()Landroid/widget/LinearLayout;

    move-result-object v5

    const/16 v6, 0x48

    const/4 v7, -0x1

    invoke-virtual {p0, v4, v5, v7, v6}, Lapp/flux/phone/Main;->put(Landroid/widget/LinearLayout;Landroid/view/View;II)Landroid/view/View;

    move-result-object v4

    check-cast v4, Landroid/widget/LinearLayout;

    .line 1581
    aget-object v5, v1, v3

    const/16 v6, 0x10

    iget v8, p0, Lapp/flux/phone/Main;->FG:I

    invoke-virtual {p0, v5, v6, v8}, Lapp/flux/phone/Main;->left(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v5

    invoke-virtual {p0, v4, v5, v2, v7}, Lapp/flux/phone/Main;->put(Landroid/widget/LinearLayout;Landroid/view/View;II)Landroid/view/View;

    .line 1582
    const/16 v5, 0x18

    iget v6, p0, Lapp/flux/phone/Main;->BG:I

    const v7, 0xe0b0

    invoke-virtual {p0, v7, v5, v6}, Lapp/flux/phone/Main;->icon(III)Landroid/widget/TextView;

    move-result-object v5

    const/4 v6, 0x2

    const/16 v7, 0x34

    if-ne v3, v6, :cond_1

    move v6, v7

    goto :goto_1

    :cond_1
    const/16 v6, 0x5c

    :goto_1
    invoke-virtual {p0, v4, v5, v6, v7}, Lapp/flux/phone/Main;->put(Landroid/widget/LinearLayout;Landroid/view/View;II)Landroid/view/View;

    move-result-object v5

    check-cast v5, Landroid/widget/TextView;

    .line 1583
    iget v6, p0, Lapp/flux/phone/Main;->GREEN:I

    if-nez v3, :cond_2

    const/16 v7, 0x1a

    goto :goto_2

    :cond_2
    const/4 v7, 0x1

    if-ne v3, v7, :cond_3

    const/16 v7, 0xe

    goto :goto_2

    :cond_3
    const/16 v7, 0x12

    :goto_2
    invoke-virtual {p0, v5, v6, v7}, Lapp/flux/phone/Main;->bg(Landroid/view/View;II)V

    .line 1584
    iget-object v5, p0, Lapp/flux/phone/Main;->prefs:Landroid/content/SharedPreferences;

    const-string v6, "callShape"

    invoke-interface {v5, v6, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v5

    if-ne v5, v3, :cond_4

    iget v5, p0, Lapp/flux/phone/Main;->accent:I

    goto :goto_3

    :cond_4
    move v5, v2

    :goto_3
    const v6, 0xe5ca

    const/16 v7, 0x14

    invoke-virtual {p0, v6, v7, v5}, Lapp/flux/phone/Main;->icon(III)Landroid/widget/TextView;

    move-result-object v5

    const/16 v6, 0x22

    const/16 v7, 0x2c

    invoke-virtual {p0, v4, v5, v6, v7}, Lapp/flux/phone/Main;->put(Landroid/widget/LinearLayout;Landroid/view/View;II)Landroid/view/View;

    .line 1585
    nop

    .line 1586
    nop

    .line 1587
    new-instance v5, Lapp/flux/phone/Main$$ExternalSyntheticLambda187;

    invoke-direct {v5, p0, v3, v0}, Lapp/flux/phone/Main$$ExternalSyntheticLambda187;-><init>(Lapp/flux/phone/Main;ILapp/flux/phone/Main$Sheet;)V

    .line 1585
    invoke-virtual {p0, v4, v5}, Lapp/flux/phone/Main;->click(Landroid/view/View;Ljava/lang/Runnable;)V

    .line 1578
    add-int/lit8 v3, v3, 0x1

    goto :goto_0
.end method

.method callChannel(Ljava/lang/String;)V
    .locals 3

    .line 3715
    nop

    .line 3716
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.settings.CHANNEL_NOTIFICATION_SETTINGS"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 3717
    const-string v1, "android.provider.extra.APP_PACKAGE"

    invoke-virtual {p0}, Lapp/flux/phone/Main;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    .line 3718
    const-string v1, "android.provider.extra.CHANNEL_ID"

    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object p1

    .line 3715
    invoke-virtual {p0, p1}, Lapp/flux/phone/Main;->open(Landroid/content/Intent;)V

    .line 3719
    return-void
.end method

.method callStudio()V
    .locals 14

    .line 4591
    new-instance v10, Lapp/flux/phone/Main$Sheet;

    const-string v0, ""

    const/4 v1, 0x1

    const-string v2, "Call screen"

    invoke-direct {v10, p0, v2, v0, v1}, Lapp/flux/phone/Main$Sheet;-><init>(Lapp/flux/phone/Main;Ljava/lang/String;Ljava/lang/String;Z)V

    .line 4592
    const-string v0, "Plain with avatar"

    const-string v1, "Blur with avatar"

    const-string v2, "Follow appearance"

    const-string v3, "Full cover"

    filled-new-array {v2, v3, v0, v1}, [Ljava/lang/String;

    move-result-object v6

    .line 4593
    const-string v3, "inLook"

    const/4 v4, 0x0

    const-string v2, "Answered incoming calls"

    move-object v0, p0

    move-object v1, v10

    move-object v5, v6

    invoke-virtual/range {v0 .. v5}, Lapp/flux/phone/Main;->choice(Lapp/flux/phone/Main$Sheet;Ljava/lang/String;Ljava/lang/String;I[Ljava/lang/String;)V

    .line 4594
    const-string v3, "outLook"

    const-string v2, "Outgoing calls"

    invoke-virtual/range {v0 .. v5}, Lapp/flux/phone/Main;->choice(Lapp/flux/phone/Main$Sheet;Ljava/lang/String;Ljava/lang/String;I[Ljava/lang/String;)V

    .line 4595
    const-string v0, "Floating controls"

    const v1, 0xe5d4

    const-string v2, "floatCall"

    invoke-virtual {v10, v2, v0, v1}, Lapp/flux/phone/Main$Sheet;->toggle(Ljava/lang/String;Ljava/lang/String;I)V

    .line 4596
    const-string v0, "Animated call waveform"

    const v1, 0xe01d

    const-string v2, "wave"

    invoke-virtual {v10, v2, v0, v1}, Lapp/flux/phone/Main$Sheet;->toggle(Ljava/lang/String;Ljava/lang/String;I)V

    .line 4597
    const-string v0, "Swipe down to minimize"

    const v1, 0xe5cf

    const-string v2, "minimize"

    invoke-virtual {v10, v2, v0, v1}, Lapp/flux/phone/Main$Sheet;->toggle(Ljava/lang/String;Ljava/lang/String;I)V

    .line 4598
    iget-object v0, v10, Lapp/flux/phone/Main$Sheet;->body:Landroid/widget/LinearLayout;

    invoke-virtual {p0}, Lapp/flux/phone/Main;->row()Landroid/widget/LinearLayout;

    move-result-object v1

    const/16 v2, 0x66

    const/4 v11, -0x1

    invoke-virtual {p0, v0, v1, v11, v2}, Lapp/flux/phone/Main;->put(Landroid/widget/LinearLayout;Landroid/view/View;II)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    .line 4599
    iget v1, p0, Lapp/flux/phone/Main;->BAR:I

    const/16 v2, 0x1a

    invoke-virtual {p0, v0, v1, v2}, Lapp/flux/phone/Main;->bg(Landroid/view/View;II)V

    .line 4600
    iget-object v1, p0, Lapp/flux/phone/Main;->prefs:Landroid/content/SharedPreferences;

    const-string v2, "controls"

    const-string v3, "0123"

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lapp/flux/phone/Controls;->valid(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 4601
    const/4 v2, 0x0

    move v3, v2

    :goto_0
    const/4 v4, 0x4

    const/16 v12, 0x30

    const/16 v13, 0x12

    if-lt v3, v4, :cond_0

    .line 4611
    new-instance v9, Lapp/flux/phone/Main$$ExternalSyntheticLambda206;

    invoke-direct {v9, p0, v0}, Lapp/flux/phone/Main$$ExternalSyntheticLambda206;-><init>(Lapp/flux/phone/Main;Landroid/widget/LinearLayout;)V

    .line 4610
    nop

    .line 4623
    invoke-interface {v9}, Ljava/lang/Runnable;->run()V

    .line 4624
    const/4 v7, 0x2

    const-string v8, " dp"

    const/16 v4, 0x4e

    const/16 v5, 0x38

    const/16 v6, 0x54

    const-string v2, "Control size"

    const-string v3, "tileSize"

    move-object v0, p0

    move-object v1, v10

    invoke-virtual/range {v0 .. v9}, Lapp/flux/phone/Main;->slider(Lapp/flux/phone/Main$Sheet;Ljava/lang/String;Ljava/lang/String;IIIILjava/lang/String;Ljava/lang/Runnable;)V

    .line 4626
    iget-object v0, v10, Lapp/flux/phone/Main$Sheet;->body:Landroid/widget/LinearLayout;

    const-string v1, "Caller and background"

    iget v2, p0, Lapp/flux/phone/Main;->FG:I

    invoke-virtual {p0, v1, v13, v2}, Lapp/flux/phone/Main;->left(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v1

    const/16 v2, 0x32

    invoke-virtual {p0, v0, v1, v11, v2}, Lapp/flux/phone/Main;->put(Landroid/widget/LinearLayout;Landroid/view/View;II)Landroid/view/View;

    .line 4627
    const-string v8, " sp"

    const/4 v9, 0x0

    const/16 v4, 0x24

    const/16 v5, 0x18

    const/16 v6, 0x30

    const-string v2, "Name size"

    const-string v3, "nameSize"

    move-object v0, p0

    move-object v1, v10

    invoke-virtual/range {v0 .. v9}, Lapp/flux/phone/Main;->slider(Lapp/flux/phone/Main$Sheet;Ljava/lang/String;Ljava/lang/String;IIIILjava/lang/String;Ljava/lang/Runnable;)V

    .line 4628
    const-string v8, " dp"

    const/16 v4, 0xc

    const/4 v5, 0x0

    const/16 v6, 0x50

    const/4 v7, 0x4

    const-string v2, "Name spacing"

    const-string v3, "nameOffset"

    invoke-virtual/range {v0 .. v9}, Lapp/flux/phone/Main;->slider(Lapp/flux/phone/Main$Sheet;Ljava/lang/String;Ljava/lang/String;IIIILjava/lang/String;Ljava/lang/Runnable;)V

    .line 4629
    const-string v0, "Connected"

    const-string v1, "Compact"

    const-string v2, "Classic"

    filled-new-array {v2, v0, v1}, [Ljava/lang/String;

    move-result-object v5

    const/4 v4, 0x0

    const-string v2, "Control layout"

    const-string v3, "tileStyle"

    move-object v0, p0

    move-object v1, v10

    invoke-virtual/range {v0 .. v5}, Lapp/flux/phone/Main;->choice(Lapp/flux/phone/Main$Sheet;Ljava/lang/String;Ljava/lang/String;I[Ljava/lang/String;)V

    .line 4630
    const-string v0, "Waveform"

    const-string v1, "Duration ring"

    const-string v2, "Minimal"

    filled-new-array {v2, v0, v1}, [Ljava/lang/String;

    move-result-object v5

    const/4 v4, 0x1

    const-string v2, "Call timer"

    const-string v3, "timerStyle"

    move-object v0, p0

    move-object v1, v10

    invoke-virtual/range {v0 .. v5}, Lapp/flux/phone/Main;->choice(Lapp/flux/phone/Main$Sheet;Ljava/lang/String;Ljava/lang/String;I[Ljava/lang/String;)V

    .line 4631
    const-string v0, "kinetic"

    const-string v1, "Animated photo colors"

    const v2, 0xe40a

    invoke-virtual {v10, v0, v1, v2}, Lapp/flux/phone/Main$Sheet;->toggle(Ljava/lang/String;Ljava/lang/String;I)V

    .line 4632
    const-string v8, "%"

    const/16 v4, 0x64

    const/16 v5, 0x64

    const/16 v6, 0xa0

    const/4 v7, 0x5

    const-string v2, "Poster zoom"

    const-string v3, "posterZoom"

    move-object v0, p0

    move-object v1, v10

    invoke-virtual/range {v0 .. v9}, Lapp/flux/phone/Main;->slider(Lapp/flux/phone/Main$Sheet;Ljava/lang/String;Ljava/lang/String;IIIILjava/lang/String;Ljava/lang/Runnable;)V

    .line 4633
    const-string v8, "%"

    const/4 v4, 0x0

    const/16 v5, -0x19

    const/16 v6, 0x19

    const/4 v7, 0x1

    const-string v2, "Horizontal position"

    const-string v3, "posterX"

    invoke-virtual/range {v0 .. v9}, Lapp/flux/phone/Main;->slider(Lapp/flux/phone/Main$Sheet;Ljava/lang/String;Ljava/lang/String;IIIILjava/lang/String;Ljava/lang/Runnable;)V

    .line 4634
    const-string v8, "%"

    const-string v2, "Vertical position"

    const-string v3, "posterY"

    invoke-virtual/range {v0 .. v9}, Lapp/flux/phone/Main;->slider(Lapp/flux/phone/Main$Sheet;Ljava/lang/String;Ljava/lang/String;IIIILjava/lang/String;Ljava/lang/Runnable;)V

    .line 4635
    const-string v0, "Crop photo to fill screen"

    const v1, 0xe3be

    const-string v2, "cropCover"

    invoke-virtual {v10, v2, v0, v1}, Lapp/flux/phone/Main$Sheet;->toggle(Ljava/lang/String;Ljava/lang/String;I)V

    .line 4636
    const-string v8, " dp"

    const/16 v4, 0x1a

    const/4 v5, 0x2

    const/16 v6, 0x30

    const/4 v7, 0x2

    const-string v2, "Blur radius"

    const-string v3, "blurRadius"

    move-object v0, p0

    move-object v1, v10

    invoke-virtual/range {v0 .. v9}, Lapp/flux/phone/Main;->slider(Lapp/flux/phone/Main$Sheet;Ljava/lang/String;Ljava/lang/String;IIIILjava/lang/String;Ljava/lang/Runnable;)V

    .line 4637
    const-string v8, "%"

    const/16 v4, 0x64

    const/16 v5, 0x14

    const/16 v6, 0x64

    const/4 v7, 0x5

    const-string v2, "Photo brightness"

    const-string v3, "brightness"

    invoke-virtual/range {v0 .. v9}, Lapp/flux/phone/Main;->slider(Lapp/flux/phone/Main$Sheet;Ljava/lang/String;Ljava/lang/String;IIIILjava/lang/String;Ljava/lang/Runnable;)V

    .line 4638
    iget-object v0, v10, Lapp/flux/phone/Main$Sheet;->body:Landroid/widget/LinearLayout;

    const-string v1, "Incoming calls"

    iget v2, p0, Lapp/flux/phone/Main;->FG:I

    invoke-virtual {p0, v1, v13, v2}, Lapp/flux/phone/Main;->left(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v1

    invoke-virtual {p0, v0, v1, v11, v12}, Lapp/flux/phone/Main;->put(Landroid/widget/LinearLayout;Landroid/view/View;II)Landroid/view/View;

    .line 4639
    const-string v0, "edge"

    const-string v1, "Pulse screen edges"

    const v2, 0xe40a

    invoke-virtual {v10, v0, v1, v2}, Lapp/flux/phone/Main$Sheet;->toggle(Ljava/lang/String;Ljava/lang/String;I)V

    .line 4640
    const-string v8, ""

    const/4 v4, 0x3

    const/4 v5, 0x1

    const/4 v6, 0x5

    const/4 v7, 0x1

    const-string v2, "Ring count"

    const-string v3, "rings"

    move-object v0, p0

    move-object v1, v10

    invoke-virtual/range {v0 .. v9}, Lapp/flux/phone/Main;->slider(Lapp/flux/phone/Main$Sheet;Ljava/lang/String;Ljava/lang/String;IIIILjava/lang/String;Ljava/lang/Runnable;)V

    .line 4641
    const-string v8, " \u00d70.1 dp"

    const/16 v4, 0x10

    const/4 v5, 0x6

    const/16 v6, 0x24

    const/4 v7, 0x2

    const-string v2, "Ring thickness"

    const-string v3, "stroke"

    invoke-virtual/range {v0 .. v9}, Lapp/flux/phone/Main;->slider(Lapp/flux/phone/Main$Sheet;Ljava/lang/String;Ljava/lang/String;IIIILjava/lang/String;Ljava/lang/Runnable;)V

    .line 4642
    const-string v8, " ms"

    const/16 v4, 0x834

    const/16 v5, 0x384

    const/16 v6, 0xfa0

    const/16 v7, 0x64

    const-string v2, "Pulse duration"

    const-string v3, "period"

    invoke-virtual/range {v0 .. v9}, Lapp/flux/phone/Main;->slider(Lapp/flux/phone/Main$Sheet;Ljava/lang/String;Ljava/lang/String;IIIILjava/lang/String;Ljava/lang/Runnable;)V

    .line 4643
    new-instance v0, Lapp/flux/phone/Main$$ExternalSyntheticLambda207;

    invoke-direct {v0, p0}, Lapp/flux/phone/Main$$ExternalSyntheticLambda207;-><init>(Lapp/flux/phone/Main;)V

    const v1, 0xe61d

    const-string v2, "Simulate incoming call"

    invoke-virtual {v10, v1, v2, v0}, Lapp/flux/phone/Main$Sheet;->item(ILjava/lang/String;Ljava/lang/Runnable;)V

    .line 4644
    invoke-virtual {v10}, Lapp/flux/phone/Main$Sheet;->show()V

    .line 4645
    return-void

    .line 4602
    :cond_0
    invoke-virtual {p0}, Lapp/flux/phone/Main;->col()Landroid/widget/LinearLayout;

    move-result-object v4

    invoke-virtual {p0, v0, v4, v2, v11}, Lapp/flux/phone/Main;->put(Landroid/widget/LinearLayout;Landroid/view/View;II)Landroid/view/View;

    move-result-object v4

    check-cast v4, Landroid/widget/LinearLayout;

    .line 4603
    const/16 v5, 0x11

    invoke-virtual {v4, v5}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 4604
    invoke-virtual {v1, v3}, Ljava/lang/String;->charAt(I)C

    move-result v5

    sub-int/2addr v5, v12

    .line 4605
    sget-object v6, Lapp/flux/phone/Controls;->icons:[I

    aget v6, v6, v5

    if-nez v3, :cond_1

    iget v7, p0, Lapp/flux/phone/Main;->onAccent:I

    goto :goto_1

    :cond_1
    iget v7, p0, Lapp/flux/phone/Main;->FG:I

    :goto_1
    const/16 v8, 0x1c

    invoke-virtual {p0, v6, v8, v7}, Lapp/flux/phone/Main;->icon(III)Landroid/widget/TextView;

    move-result-object v6

    const/16 v7, 0x38

    invoke-virtual {p0, v4, v6, v7, v7}, Lapp/flux/phone/Main;->put(Landroid/widget/LinearLayout;Landroid/view/View;II)Landroid/view/View;

    move-result-object v4

    check-cast v4, Landroid/widget/TextView;

    .line 4606
    sget-object v6, Lapp/flux/phone/Controls;->names:[Ljava/lang/String;

    aget-object v5, v6, v5

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 4607
    if-nez v3, :cond_2

    iget v5, p0, Lapp/flux/phone/Main;->accent:I

    goto :goto_2

    :cond_2
    iget v5, p0, Lapp/flux/phone/Main;->SOFT:I

    :goto_2
    if-nez v3, :cond_3

    goto :goto_3

    :cond_3
    const/16 v13, 0x3c

    :goto_3
    invoke-virtual {p0, v4, v5, v13}, Lapp/flux/phone/Main;->bg(Landroid/view/View;II)V

    .line 4608
    new-instance v5, Lapp/flux/phone/Main$$ExternalSyntheticLambda205;

    invoke-direct {v5, p0, v4}, Lapp/flux/phone/Main$$ExternalSyntheticLambda205;-><init>(Lapp/flux/phone/Main;Landroid/widget/TextView;)V

    invoke-virtual {p0, v4, v5}, Lapp/flux/phone/Main;->click(Landroid/view/View;Ljava/lang/Runnable;)V

    .line 4601
    add-int/lit8 v3, v3, 0x1

    goto/16 :goto_0
.end method

.method callingTools()V
    .locals 11

    .line 3016
    new-instance v10, Lapp/flux/phone/Main$Sheet;

    const-string v0, ""

    const/4 v1, 0x1

    const-string v2, "Call behavior"

    invoke-direct {v10, p0, v2, v0, v1}, Lapp/flux/phone/Main$Sheet;-><init>(Lapp/flux/phone/Main;Ljava/lang/String;Ljava/lang/String;Z)V

    .line 3017
    const-string v0, "Three beeps on busy"

    const v1, 0xe050

    const-string v2, "busyTone"

    invoke-virtual {v10, v2, v0, v1}, Lapp/flux/phone/Main$Sheet;->toggle(Ljava/lang/String;Ljava/lang/String;I)V

    .line 3018
    const-string v0, "Carrier busy fallback"

    const v1, 0xe0b1

    const-string v2, "busyFallback"

    invoke-virtual {v10, v2, v0, v1}, Lapp/flux/phone/Main$Sheet;->toggle(Ljava/lang/String;Ljava/lang/String;I)V

    .line 3019
    nop

    .line 3020
    nop

    .line 3021
    nop

    .line 3019
    const-string v0, "Use only if a declined call shows Call ended. This treats remote hang-ups before connection as busy, including some unanswered calls."

    invoke-virtual {p0, v10, v0}, Lapp/flux/phone/Main;->description(Lapp/flux/phone/Main$Sheet;Ljava/lang/String;)V

    .line 3023
    const-string v0, "After-call summary"

    const v1, 0xe889

    const-string v2, "summary"

    invoke-virtual {v10, v2, v0, v1}, Lapp/flux/phone/Main$Sheet;->toggle(Ljava/lang/String;Ljava/lang/String;I)V

    .line 3024
    const-string v8, " s"

    const/4 v9, 0x0

    const-string v2, "Result display time"

    const-string v3, "resultTime"

    const/4 v4, 0x4

    const/4 v5, 0x2

    const/16 v6, 0xa

    const/4 v7, 0x1

    move-object v0, p0

    move-object v1, v10

    invoke-virtual/range {v0 .. v9}, Lapp/flux/phone/Main;->slider(Lapp/flux/phone/Main$Sheet;Ljava/lang/String;Ljava/lang/String;IIIILjava/lang/String;Ljava/lang/Runnable;)V

    .line 3025
    const-string v0, "connectBuzz"

    const-string v1, "Vibrate on answer"

    const v2, 0xe62d

    invoke-virtual {v10, v0, v1, v2}, Lapp/flux/phone/Main$Sheet;->toggle(Ljava/lang/String;Ljava/lang/String;I)V

    .line 3026
    const-string v0, "endBuzz"

    const-string v1, "Vibrate on disconnect"

    invoke-virtual {v10, v0, v1, v2}, Lapp/flux/phone/Main$Sheet;->toggle(Ljava/lang/String;Ljava/lang/String;I)V

    .line 3027
    const-string v0, "Notes when unlocked"

    const v1, 0xe3c9

    const-string v2, "showMemo"

    invoke-virtual {v10, v2, v0, v1}, Lapp/flux/phone/Main$Sheet;->toggle(Ljava/lang/String;Ljava/lang/String;I)V

    .line 3028
    const-string v0, "Flip to silence"

    const v1, 0xe7f6

    const-string v2, "flip"

    invoke-virtual {v10, v2, v0, v1}, Lapp/flux/phone/Main$Sheet;->toggle(Ljava/lang/String;Ljava/lang/String;I)V

    .line 3029
    const-string v0, "Lift to answer"

    const v1, 0xe0b0

    const-string v2, "lift"

    invoke-virtual {v10, v2, v0, v1}, Lapp/flux/phone/Main$Sheet;->toggle(Ljava/lang/String;Ljava/lang/String;I)V

    .line 3030
    nop

    .line 3031
    nop

    .line 3032
    nop

    .line 3030
    const-string v0, "Lift a ringing phone from a face-up surface to your ear to answer. Requires motion and proximity sensors."

    invoke-virtual {p0, v10, v0}, Lapp/flux/phone/Main;->description(Lapp/flux/phone/Main$Sheet;Ljava/lang/String;)V

    .line 3034
    new-instance v0, Lapp/flux/phone/Main$$ExternalSyntheticLambda175;

    invoke-direct {v0, p0}, Lapp/flux/phone/Main$$ExternalSyntheticLambda175;-><init>(Lapp/flux/phone/Main;)V

    const v1, 0xe14b

    const-string v2, "Call screening"

    invoke-virtual {v10, v1, v2, v0}, Lapp/flux/phone/Main$Sheet;->item(ILjava/lang/String;Ljava/lang/Runnable;)V

    .line 3035
    new-instance v0, Lapp/flux/phone/Main$$ExternalSyntheticLambda176;

    invoke-direct {v0, p0}, Lapp/flux/phone/Main$$ExternalSyntheticLambda176;-><init>(Lapp/flux/phone/Main;)V

    const v1, 0xe1b8

    const-string v2, "System diagnostics"

    invoke-virtual {v10, v1, v2, v0}, Lapp/flux/phone/Main$Sheet;->item(ILjava/lang/String;Ljava/lang/Runnable;)V

    .line 3036
    invoke-virtual {v10}, Lapp/flux/phone/Main$Sheet;->show()V

    .line 3037
    return-void
.end method

.method card(Lapp/flux/phone/Main$P;Landroid/view/View;)Landroid/view/View;
    .locals 1

    .line 2578
    if-eqz p2, :cond_1

    invoke-virtual {p2}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v0

    instance-of v0, v0, Lapp/flux/phone/Main$RowHolder;

    if-nez v0, :cond_0

    goto :goto_0

    .line 2580
    :cond_0
    invoke-virtual {p2}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lapp/flux/phone/Main$RowHolder;

    goto :goto_1

    .line 2579
    :cond_1
    :goto_0
    new-instance p2, Lapp/flux/phone/Main$RowHolder;

    invoke-direct {p2, p0}, Lapp/flux/phone/Main$RowHolder;-><init>(Lapp/flux/phone/Main;)V

    .line 2577
    :goto_1
    nop

    .line 2581
    invoke-virtual {p2, p1}, Lapp/flux/phone/Main$RowHolder;->bind(Lapp/flux/phone/Main$P;)V

    .line 2582
    iget-object p1, p2, Lapp/flux/phone/Main$RowHolder;->wrap:Landroid/widget/LinearLayout;

    return-object p1
.end method

.method varargs choice(Lapp/flux/phone/Main$Sheet;Ljava/lang/String;Ljava/lang/String;I[Ljava/lang/String;)V
    .locals 14

    .line 4399
    move-object v8, p0

    move-object v9, p1

    move-object/from16 v3, p5

    iget-object v0, v9, Lapp/flux/phone/Main$Sheet;->body:Landroid/widget/LinearLayout;

    invoke-virtual {p0}, Lapp/flux/phone/Main;->row()Landroid/widget/LinearLayout;

    move-result-object v1

    const/16 v2, 0x44

    const/4 v4, -0x1

    invoke-virtual {p0, v0, v1, v4, v2}, Lapp/flux/phone/Main;->put(Landroid/widget/LinearLayout;Landroid/view/View;II)Landroid/view/View;

    move-result-object v0

    move-object v10, v0

    check-cast v10, Landroid/widget/LinearLayout;

    .line 4400
    iget v0, v8, Lapp/flux/phone/Main;->CARD:I

    const/16 v1, 0x12

    invoke-virtual {p0, v10, v0, v1}, Lapp/flux/phone/Main;->bg(Landroid/view/View;II)V

    .line 4401
    const/16 v0, 0x10

    const/4 v1, 0x0

    invoke-virtual {p0, v10, v0, v1}, Lapp/flux/phone/Main;->pad(Landroid/view/View;II)V

    .line 4402
    invoke-virtual {p0}, Lapp/flux/phone/Main;->col()Landroid/widget/LinearLayout;

    move-result-object v2

    const/4 v5, -0x2

    invoke-virtual {p0, v10, v2, v1, v5}, Lapp/flux/phone/Main;->put(Landroid/widget/LinearLayout;Landroid/view/View;II)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/LinearLayout;

    .line 4403
    iget v5, v8, Lapp/flux/phone/Main;->FG:I

    move-object/from16 v6, p2

    invoke-virtual {p0, v6, v0, v5}, Lapp/flux/phone/Main;->left(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v0

    const/16 v5, 0x18

    invoke-virtual {p0, v2, v0, v4, v5}, Lapp/flux/phone/Main;->put(Landroid/widget/LinearLayout;Landroid/view/View;II)Landroid/view/View;

    .line 4404
    iget-object v0, v8, Lapp/flux/phone/Main;->prefs:Landroid/content/SharedPreferences;

    move-object/from16 v7, p3

    move/from16 v11, p4

    invoke-interface {v0, v7, v11}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    .line 4406
    array-length v12, v3

    add-int/lit8 v12, v12, -0x1

    invoke-static {v0, v12}, Ljava/lang/Math;->min(II)I

    move-result v0

    invoke-static {v1, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    aget-object v0, v3, v0

    const/16 v1, 0xe

    iget v12, v8, Lapp/flux/phone/Main;->accent:I

    invoke-virtual {p0, v0, v1, v12}, Lapp/flux/phone/Main;->left(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v0

    const/16 v1, 0x16

    invoke-virtual {p0, v2, v0, v4, v1}, Lapp/flux/phone/Main;->put(Landroid/widget/LinearLayout;Landroid/view/View;II)Landroid/view/View;

    move-result-object v0

    move-object v12, v0

    check-cast v12, Landroid/widget/TextView;

    .line 4405
    nop

    .line 4407
    const v0, 0xe5cf

    iget v1, v8, Lapp/flux/phone/Main;->accent:I

    invoke-virtual {p0, v0, v5, v1}, Lapp/flux/phone/Main;->icon(III)Landroid/widget/TextView;

    move-result-object v0

    const/16 v1, 0x20

    invoke-virtual {p0, v10, v0, v1, v4}, Lapp/flux/phone/Main;->put(Landroid/widget/LinearLayout;Landroid/view/View;II)Landroid/view/View;

    .line 4408
    nop

    .line 4409
    nop

    .line 4410
    new-instance v13, Lapp/flux/phone/Main$$ExternalSyntheticLambda19;

    move-object v0, v13

    move-object v1, p0

    move-object/from16 v2, p2

    move-object/from16 v4, p3

    move/from16 v5, p4

    move-object v6, v12

    move-object v7, p1

    invoke-direct/range {v0 .. v7}, Lapp/flux/phone/Main$$ExternalSyntheticLambda19;-><init>(Lapp/flux/phone/Main;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;ILandroid/widget/TextView;Lapp/flux/phone/Main$Sheet;)V

    .line 4408
    invoke-virtual {p0, v10, v13}, Lapp/flux/phone/Main;->click(Landroid/view/View;Ljava/lang/Runnable;)V

    .line 4424
    iget-object v0, v9, Lapp/flux/phone/Main$Sheet;->body:Landroid/widget/LinearLayout;

    const/4 v1, 0x5

    invoke-virtual {p0, v0, v1}, Lapp/flux/phone/Main;->gap(Landroid/widget/LinearLayout;I)V

    .line 4425
    return-void
.end method

.method choosePoster(Lapp/flux/phone/Main$P;)V
    .locals 2

    .line 941
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "poster."

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p1, p1, Lapp/flux/phone/Main$P;->num:Ljava/lang/String;

    invoke-virtual {p0, p1}, Lapp/flux/phone/Main;->phoneKey(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lapp/flux/phone/Main;->posterKey:Ljava/lang/String;

    .line 943
    nop

    .line 944
    :try_start_0
    new-instance p1, Landroid/content/Intent;

    const-string v0, "android.intent.action.OPEN_DOCUMENT"

    invoke-direct {p1, v0}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 945
    const-string v0, "android.intent.category.OPENABLE"

    invoke-virtual {p1, v0}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object p1

    .line 946
    const-string v0, "image/*"

    invoke-virtual {p1, v0}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object p1

    .line 948
    nop

    .line 947
    const/16 v0, 0x41

    invoke-virtual {p1, v0}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    move-result-object p1

    .line 950
    nop

    .line 943
    const/16 v0, 0x51

    invoke-virtual {p0, p1, v0}, Lapp/flux/phone/Main;->startActivityForResult(Landroid/content/Intent;I)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 951
    goto :goto_0

    :catch_0
    move-exception p1

    .line 952
    const-string p1, "No image picker available"

    invoke-virtual {p0, p1}, Lapp/flux/phone/Main;->toast(Ljava/lang/String;)V

    .line 954
    :goto_0
    return-void
.end method

.method cleanAudio()V
    .locals 13

    .line 5280
    iget-object v0, p0, Lapp/flux/phone/Main;->prefs:Landroid/content/SharedPreferences;

    const-string v1, "retention"

    const/4 v2, 0x0

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    .line 5281
    if-nez v0, :cond_0

    return-void

    .line 5282
    :cond_0
    invoke-static {p0}, Lapp/flux/phone/Recorder;->library(Landroid/content/Context;)Ljava/io/File;

    move-result-object v1

    new-instance v3, Lapp/flux/phone/Main$$ExternalSyntheticLambda260;

    invoke-direct {v3}, Lapp/flux/phone/Main$$ExternalSyntheticLambda260;-><init>()V

    invoke-virtual {v1, v3}, Ljava/io/File;->listFiles(Ljava/io/FilenameFilter;)[Ljava/io/File;

    move-result-object v1

    .line 5283
    if-eqz v1, :cond_3

    .line 5284
    array-length v9, v1

    move v10, v2

    :goto_0
    if-lt v10, v9, :cond_1

    goto :goto_1

    :cond_1
    aget-object v11, v1, v10

    .line 5286
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    .line 5287
    invoke-virtual {v11}, Ljava/io/File;->lastModified()J

    move-result-wide v5

    .line 5288
    nop

    .line 5289
    iget-object v7, p0, Lapp/flux/phone/Main;->prefs:Landroid/content/SharedPreferences;

    new-instance v8, Ljava/lang/StringBuilder;

    const-string v12, "pin."

    invoke-direct {v8, v12}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v11}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v8, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-interface {v7, v8, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v8

    .line 5285
    move v7, v0

    invoke-static/range {v3 .. v8}, Lapp/flux/phone/Rules;->expire(JJIZ)Z

    move-result v3

    .line 5289
    if-eqz v3, :cond_2

    .line 5290
    invoke-virtual {v11}, Ljava/io/File;->delete()Z

    move-result v3

    if-eqz v3, :cond_2

    invoke-virtual {p0, v11}, Lapp/flux/phone/Main;->clearMeta(Ljava/io/File;)V

    .line 5284
    :cond_2
    add-int/lit8 v10, v10, 0x1

    goto :goto_0

    .line 5291
    :cond_3
    :goto_1
    return-void
.end method

.method clearMeta(Ljava/io/File;)V
    .locals 7

    .line 5272
    iget-object v0, p0, Lapp/flux/phone/Main;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    .line 5274
    const-string v5, "clipKey."

    const-string v6, "pin."

    const-string v1, "text."

    const-string v2, "marks."

    const-string v3, "clipLabel."

    const-string v4, "sourceName."

    filled-new-array/range {v1 .. v6}, [Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    .line 5273
    :goto_0
    const/4 v3, 0x6

    if-lt v2, v3, :cond_0

    .line 5276
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 5277
    return-void

    .line 5274
    :cond_0
    aget-object v3, v1, v2

    .line 5275
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-static {v3}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-direct {v4, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-interface {v0, v3}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 5273
    add-int/lit8 v2, v2, 0x1

    goto :goto_0
.end method

.method clipDate(Ljava/io/File;)Ljava/lang/String;
    .locals 4

    .line 5071
    nop

    .line 5070
    const/4 v0, 0x2

    const/4 v1, 0x3

    invoke-static {v0, v1}, Ljava/text/DateFormat;->getDateTimeInstance(II)Ljava/text/DateFormat;

    move-result-object v0

    .line 5072
    new-instance v1, Ljava/util/Date;

    invoke-virtual {p1}, Ljava/io/File;->lastModified()J

    move-result-wide v2

    invoke-direct {v1, v2, v3}, Ljava/util/Date;-><init>(J)V

    invoke-virtual {v0, v1}, Ljava/text/DateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object p1

    .line 5070
    return-object p1
.end method

.method clipEdit(Ljava/io/File;Lapp/flux/phone/Main$Sheet;)V
    .locals 0

    .line 5314
    invoke-virtual {p0}, Lapp/flux/phone/Main;->loadClips()V

    .line 5315
    if-eqz p2, :cond_0

    .line 5316
    invoke-virtual {p2}, Lapp/flux/phone/Main$Sheet;->dismiss()V

    .line 5317
    invoke-virtual {p0}, Lapp/flux/phone/Main;->recordings()V

    .line 5319
    :cond_0
    return-void
.end method

.method clipTitle(Ljava/io/File;)Ljava/lang/String;
    .locals 3

    .line 5066
    iget-object v0, p0, Lapp/flux/phone/Main;->prefs:Landroid/content/SharedPreferences;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "clipLabel."

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v1, "Call recording"

    invoke-interface {v0, p1, v1}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method clipView(Lapp/flux/phone/Main$P;)Landroid/view/View;
    .locals 13

    .line 5143
    invoke-virtual {p0}, Lapp/flux/phone/Main;->col()Landroid/widget/LinearLayout;

    move-result-object v0

    .line 5144
    iget-boolean v1, p1, Lapp/flux/phone/Main$P;->first:Z

    const/16 v2, 0x2c

    const/4 v3, 0x0

    const/4 v4, -0x1

    if-eqz v1, :cond_0

    .line 5145
    iget-object v1, p1, Lapp/flux/phone/Main$P;->group:Ljava/lang/String;

    const/16 v5, 0x10

    iget v6, p0, Lapp/flux/phone/Main;->DIM:I

    invoke-virtual {p0, v1, v5, v6}, Lapp/flux/phone/Main;->left(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v1

    invoke-virtual {p0, v0, v1, v4, v2}, Lapp/flux/phone/Main;->put(Landroid/widget/LinearLayout;Landroid/view/View;II)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    .line 5146
    const/16 v5, 0xa

    invoke-virtual {p0, v1, v5, v3}, Lapp/flux/phone/Main;->pad(Landroid/view/View;II)V

    .line 5148
    :cond_0
    invoke-virtual {p0}, Lapp/flux/phone/Main;->row()Landroid/widget/LinearLayout;

    move-result-object v1

    const/16 v5, 0x50

    invoke-virtual {p0, v0, v1, v4, v5}, Lapp/flux/phone/Main;->put(Landroid/widget/LinearLayout;Landroid/view/View;II)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/LinearLayout;

    .line 5149
    iget v5, p0, Lapp/flux/phone/Main;->CARD:I

    const/4 v6, 0x0

    invoke-virtual {p0, v5, v6}, Lapp/flux/phone/Main;->shape(IF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v5

    .line 5150
    iget-boolean v6, p1, Lapp/flux/phone/Main$P;->first:Z

    const/4 v7, 0x5

    const/16 v8, 0x1a

    if-eqz v6, :cond_1

    move v6, v8

    goto :goto_0

    :cond_1
    move v6, v7

    :goto_0
    int-to-float v6, v6

    invoke-virtual {p0, v6}, Lapp/flux/phone/Main;->d(F)I

    move-result v6

    int-to-float v6, v6

    iget-boolean v9, p1, Lapp/flux/phone/Main$P;->last:Z

    if-eqz v9, :cond_2

    move v9, v8

    goto :goto_1

    :cond_2
    move v9, v7

    :goto_1
    int-to-float v9, v9

    invoke-virtual {p0, v9}, Lapp/flux/phone/Main;->d(F)I

    move-result v9

    int-to-float v9, v9

    .line 5151
    const/16 v10, 0x8

    new-array v10, v10, [F

    aput v6, v10, v3

    const/4 v11, 0x1

    aput v6, v10, v11

    const/4 v11, 0x2

    aput v6, v10, v11

    const/4 v12, 0x3

    aput v6, v10, v12

    const/4 v6, 0x4

    aput v9, v10, v6

    aput v9, v10, v7

    const/4 v6, 0x6

    aput v9, v10, v6

    const/4 v6, 0x7

    aput v9, v10, v6

    invoke-virtual {v5, v10}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadii([F)V

    .line 5152
    invoke-virtual {v1, v5}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 5153
    const/16 v5, 0xe

    invoke-virtual {p0, v1, v5, v3}, Lapp/flux/phone/Main;->pad(Landroid/view/View;II)V

    .line 5154
    const v6, 0xe1b8

    iget v7, p0, Lapp/flux/phone/Main;->accent:I

    invoke-virtual {p0, v6, v8, v7}, Lapp/flux/phone/Main;->icon(III)Landroid/widget/TextView;

    move-result-object v6

    const/16 v7, 0x24

    invoke-virtual {p0, v1, v6, v7, v4}, Lapp/flux/phone/Main;->put(Landroid/widget/LinearLayout;Landroid/view/View;II)Landroid/view/View;

    .line 5155
    const/16 v6, 0xc

    invoke-virtual {p0, v1, v6}, Lapp/flux/phone/Main;->gap(Landroid/widget/LinearLayout;I)V

    .line 5156
    invoke-virtual {p0}, Lapp/flux/phone/Main;->col()Landroid/widget/LinearLayout;

    move-result-object v6

    const/4 v7, -0x2

    invoke-virtual {p0, v1, v6, v3, v7}, Lapp/flux/phone/Main;->put(Landroid/widget/LinearLayout;Landroid/view/View;II)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/LinearLayout;

    .line 5157
    iget-object v6, p1, Lapp/flux/phone/Main$P;->name:Ljava/lang/String;

    const/16 v7, 0x12

    iget v9, p0, Lapp/flux/phone/Main;->FG:I

    invoke-virtual {p0, v6, v7, v9}, Lapp/flux/phone/Main;->left(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v6

    invoke-virtual {p0, v3, v6, v4, v8}, Lapp/flux/phone/Main;->put(Landroid/widget/LinearLayout;Landroid/view/View;II)Landroid/view/View;

    .line 5158
    iget-object v6, p1, Lapp/flux/phone/Main$P;->info:Ljava/lang/String;

    iget v7, p0, Lapp/flux/phone/Main;->DIM:I

    invoke-virtual {p0, v6, v5, v7}, Lapp/flux/phone/Main;->left(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v5

    const/16 v6, 0x16

    invoke-virtual {p0, v3, v5, v4, v6}, Lapp/flux/phone/Main;->put(Landroid/widget/LinearLayout;Landroid/view/View;II)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/TextView;

    iget-object v4, p0, Lapp/flux/phone/Main;->regular:Landroid/graphics/Typeface;

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 5159
    const v3, 0xe037

    iget v4, p0, Lapp/flux/phone/Main;->BG:I

    invoke-virtual {p0, v3, v8, v4}, Lapp/flux/phone/Main;->icon(III)Landroid/widget/TextView;

    move-result-object v3

    invoke-virtual {p0, v1, v3, v2, v2}, Lapp/flux/phone/Main;->put(Landroid/widget/LinearLayout;Landroid/view/View;II)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/TextView;

    .line 5160
    iget v3, p0, Lapp/flux/phone/Main;->accent:I

    const/16 v4, 0x18

    invoke-virtual {p0, v2, v3, v4}, Lapp/flux/phone/Main;->bg(Landroid/view/View;II)V

    .line 5161
    new-instance v2, Lapp/flux/phone/Main$$ExternalSyntheticLambda138;

    invoke-direct {v2, p0, p1}, Lapp/flux/phone/Main$$ExternalSyntheticLambda138;-><init>(Lapp/flux/phone/Main;Lapp/flux/phone/Main$P;)V

    invoke-virtual {p0, v1, v2}, Lapp/flux/phone/Main;->click(Landroid/view/View;Ljava/lang/Runnable;)V

    .line 5162
    invoke-virtual {p0, v0, v11}, Lapp/flux/phone/Main;->gap(Landroid/widget/LinearLayout;I)V

    .line 5163
    return-object v0
.end method

.method collapseHeader(Z)V
    .locals 4

    .line 352
    iget-boolean v0, p0, Lapp/flux/phone/Main;->searching:Z

    if-nez v0, :cond_2

    iget-boolean v0, p0, Lapp/flux/phone/Main;->collapsed:Z

    if-eq v0, p1, :cond_2

    const/4 v0, 0x1

    if-eqz p1, :cond_0

    iget-object v1, p0, Lapp/flux/phone/Main;->prefs:Landroid/content/SharedPreferences;

    const-string v2, "collapse"

    invoke-interface {v1, v2, v0}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    if-nez v1, :cond_0

    goto :goto_0

    .line 353
    :cond_0
    iput-boolean p1, p0, Lapp/flux/phone/Main;->collapsed:Z

    .line 354
    iget-object v1, p0, Lapp/flux/phone/Main;->folding:Landroid/animation/ValueAnimator;

    if-eqz v1, :cond_1

    iget-object v1, p0, Lapp/flux/phone/Main;->folding:Landroid/animation/ValueAnimator;

    invoke-virtual {v1}, Landroid/animation/ValueAnimator;->cancel()V

    .line 355
    :cond_1
    iget v1, p0, Lapp/flux/phone/Main;->fold:F

    int-to-float p1, p1

    const/4 v2, 0x2

    new-array v2, v2, [F

    const/4 v3, 0x0

    aput v1, v2, v3

    aput p1, v2, v0

    invoke-static {v2}, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;

    move-result-object p1

    iput-object p1, p0, Lapp/flux/phone/Main;->folding:Landroid/animation/ValueAnimator;

    .line 356
    iget-object p1, p0, Lapp/flux/phone/Main;->folding:Landroid/animation/ValueAnimator;

    const/16 v0, 0xdc

    invoke-virtual {p0, v0}, Lapp/flux/phone/Main;->ms(I)I

    move-result v0

    int-to-long v0, v0

    invoke-virtual {p1, v0, v1}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    .line 357
    iget-object p1, p0, Lapp/flux/phone/Main;->folding:Landroid/animation/ValueAnimator;

    sget-object v0, Lapp/flux/phone/Main;->ease:Landroid/view/animation/Interpolator;

    invoke-virtual {p1, v0}, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    .line 358
    iget-object p1, p0, Lapp/flux/phone/Main;->folding:Landroid/animation/ValueAnimator;

    new-instance v0, Lapp/flux/phone/Main$$ExternalSyntheticLambda220;

    invoke-direct {v0, p0}, Lapp/flux/phone/Main$$ExternalSyntheticLambda220;-><init>(Lapp/flux/phone/Main;)V

    invoke-virtual {p1, v0}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    .line 359
    iget-object p1, p0, Lapp/flux/phone/Main;->folding:Landroid/animation/ValueAnimator;

    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->start()V

    .line 360
    return-void

    .line 352
    :cond_2
    :goto_0
    return-void
.end method

.method comparePeriods(Lapp/flux/phone/Main$Sheet;I)V
    .locals 23

    .line 3240
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v2, p2

    .line 3241
    nop

    .line 3242
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    int-to-long v5, v2

    const-wide/32 v7, 0x5265c00

    mul-long/2addr v5, v7

    .line 3243
    iget-object v7, v0, Lapp/flux/phone/Main;->history:Ljava/util/List;

    invoke-interface {v7}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v7

    const-wide/16 v11, 0x0

    const/4 v13, 0x0

    const-wide/16 v14, 0x0

    const/16 v16, 0x0

    :goto_0
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v17

    if-nez v17, :cond_5

    .line 3254
    iget-object v3, v1, Lapp/flux/phone/Main$Sheet;->body:Landroid/widget/LinearLayout;

    invoke-virtual/range {p0 .. p0}, Lapp/flux/phone/Main;->col()Landroid/widget/LinearLayout;

    move-result-object v4

    const/4 v5, -0x2

    const/4 v6, -0x1

    invoke-virtual {v0, v3, v4, v6, v5}, Lapp/flux/phone/Main;->put(Landroid/widget/LinearLayout;Landroid/view/View;II)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/LinearLayout;

    .line 3255
    iget v4, v0, Lapp/flux/phone/Main;->CARD:I

    const/16 v5, 0x17

    invoke-virtual {v0, v3, v4, v5}, Lapp/flux/phone/Main;->bg(Landroid/view/View;II)V

    .line 3256
    const/16 v4, 0x10

    const/16 v5, 0xc

    invoke-virtual {v0, v3, v4, v5}, Lapp/flux/phone/Main;->pad(Landroid/view/View;II)V

    .line 3257
    new-instance v4, Ljava/lang/StringBuilder;

    const-string v7, "Last "

    invoke-direct {v4, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v4, " days"

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const/16 v4, 0x12

    iget v7, v0, Lapp/flux/phone/Main;->FG:I

    invoke-virtual {v0, v2, v4, v7}, Lapp/flux/phone/Main;->left(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v2

    const/16 v4, 0x20

    invoke-virtual {v0, v3, v2, v6, v4}, Lapp/flux/phone/Main;->put(Landroid/widget/LinearLayout;Landroid/view/View;II)Landroid/view/View;

    .line 3258
    const/4 v10, 0x0

    :goto_1
    const/4 v2, 0x2

    if-lt v10, v2, :cond_0

    .line 3277
    iget-object v1, v1, Lapp/flux/phone/Main$Sheet;->body:Landroid/widget/LinearLayout;

    const/16 v2, 0x8

    invoke-virtual {v0, v1, v2}, Lapp/flux/phone/Main;->gap(Landroid/widget/LinearLayout;I)V

    .line 3278
    return-void

    .line 3259
    :cond_0
    if-nez v10, :cond_1

    move-wide v7, v11

    goto :goto_2

    :cond_1
    move-wide v7, v14

    .line 3260
    :goto_2
    nop

    .line 3261
    nop

    .line 3262
    nop

    .line 3263
    new-instance v2, Ljava/lang/StringBuilder;

    if-nez v10, :cond_2

    const-string v4, "Current"

    goto :goto_3

    :cond_2
    const-string v4, "Previous"

    :goto_3
    invoke-static {v4}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    invoke-direct {v2, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 3264
    const-string v4, "  \u00b7  "

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    .line 3265
    if-nez v10, :cond_3

    move v4, v13

    goto :goto_4

    :cond_3
    move/from16 v4, v16

    :goto_4
    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    .line 3266
    const-string v4, " calls  \u00b7  "

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    .line 3267
    invoke-virtual {v0, v7, v8}, Lapp/flux/phone/Main;->elapsed(J)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    .line 3263
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 3268
    nop

    .line 3269
    if-nez v10, :cond_4

    iget v4, v0, Lapp/flux/phone/Main;->accent:I

    goto :goto_5

    :cond_4
    iget v4, v0, Lapp/flux/phone/Main;->DIM:I

    .line 3262
    :goto_5
    const/16 v9, 0xe

    invoke-virtual {v0, v2, v9, v4}, Lapp/flux/phone/Main;->left(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v2

    .line 3270
    nop

    .line 3271
    nop

    .line 3260
    const/16 v4, 0x1c

    invoke-virtual {v0, v3, v2, v6, v4}, Lapp/flux/phone/Main;->put(Landroid/widget/LinearLayout;Landroid/view/View;II)Landroid/view/View;

    .line 3273
    new-instance v2, Landroid/widget/ProgressBar;

    const/4 v4, 0x0

    const v9, 0x1010078

    invoke-direct {v2, v0, v4, v9}, Landroid/widget/ProgressBar;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    invoke-virtual {v0, v3, v2, v6, v5}, Lapp/flux/phone/Main;->put(Landroid/widget/LinearLayout;Landroid/view/View;II)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/ProgressBar;

    .line 3272
    nop

    .line 3274
    const/16 v4, 0x3e8

    invoke-virtual {v2, v4}, Landroid/widget/ProgressBar;->setMax(I)V

    .line 3275
    const-wide/16 v17, 0x3e8

    mul-long v7, v7, v17

    const-wide/16 v5, 0x1

    move/from16 v17, v10

    invoke-static {v11, v12, v14, v15}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v9

    invoke-static {v5, v6, v9, v10}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v5

    div-long/2addr v7, v5

    long-to-int v5, v7

    const/4 v6, 0x1

    invoke-virtual {v2, v5, v6}, Landroid/widget/ProgressBar;->setProgress(IZ)V

    .line 3258
    add-int/lit8 v10, v17, 0x1

    const/16 v5, 0xc

    const/4 v6, -0x1

    goto/16 :goto_1

    .line 3243
    :cond_5
    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v17

    move-object/from16 v10, v17

    check-cast v10, Lapp/flux/phone/Main$P;

    .line 3244
    iget-wide v8, v10, Lapp/flux/phone/Main$P;->date:J

    sub-long v8, v3, v8

    .line 3245
    const-wide/16 v19, 0x0

    cmp-long v17, v8, v19

    if-gez v17, :cond_6

    goto/16 :goto_0

    .line 3246
    :cond_6
    cmp-long v17, v8, v5

    if-gez v17, :cond_8

    .line 3247
    iget-wide v8, v10, Lapp/flux/phone/Main$P;->duration:J

    add-long/2addr v11, v8

    .line 3248
    add-int/lit8 v13, v13, 0x1

    .line 3249
    :cond_7
    goto/16 :goto_0

    :cond_8
    const-wide/16 v21, 0x2

    mul-long v21, v21, v5

    cmp-long v8, v8, v21

    if-gez v8, :cond_7

    .line 3250
    iget-wide v8, v10, Lapp/flux/phone/Main$P;->duration:J

    add-long/2addr v14, v8

    .line 3251
    add-int/lit8 v16, v16, 0x1

    goto/16 :goto_0
.end method

.method connectSettings()V
    .locals 18

    .line 3746
    move-object/from16 v0, p0

    new-instance v1, Lapp/flux/phone/Main$Sheet;

    const-string v2, "App calls in Flux Phone"

    const/4 v3, 0x1

    const-string v4, "Flux Connect"

    invoke-direct {v1, v0, v4, v2, v3}, Lapp/flux/phone/Main$Sheet;-><init>(Lapp/flux/phone/Main;Ljava/lang/String;Ljava/lang/String;Z)V

    .line 3747
    nop

    .line 3748
    nop

    .line 3749
    nop

    .line 3750
    new-instance v2, Lapp/flux/phone/Main$$ExternalSyntheticLambda208;

    invoke-direct {v2, v0, v1}, Lapp/flux/phone/Main$$ExternalSyntheticLambda208;-><init>(Lapp/flux/phone/Main;Lapp/flux/phone/Main$Sheet;)V

    .line 3747
    const v3, 0xe2c6

    const-string v4, "Import previous calls"

    invoke-virtual {v1, v3, v4, v2}, Lapp/flux/phone/Main$Sheet;->item(ILjava/lang/String;Ljava/lang/Runnable;)V

    .line 3754
    nop

    .line 3755
    nop

    .line 3756
    nop

    .line 3754
    const-string v2, "Flux can answer and manage calls shared with Android Telecom. Your calling app still carries the audio and may also show its own screen."

    invoke-virtual {v0, v1, v2}, Lapp/flux/phone/Main;->description(Lapp/flux/phone/Main$Sheet;Ljava/lang/String;)V

    .line 3759
    const-class v2, Landroid/app/NotificationManager;

    invoke-virtual {v0, v2}, Lapp/flux/phone/Main;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/app/NotificationManager;

    .line 3760
    new-instance v3, Landroid/content/ComponentName;

    const-class v4, Lapp/flux/phone/AppAlerts;

    invoke-direct {v3, v0, v4}, Landroid/content/ComponentName;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {v2, v3}, Landroid/app/NotificationManager;->isNotificationListenerAccessGranted(Landroid/content/ComponentName;)Z

    move-result v2

    .line 3758
    nop

    .line 3761
    nop

    .line 3762
    nop

    .line 3763
    if-eqz v2, :cond_0

    const-string v2, "Notification fallback \u00b7 On"

    goto :goto_0

    :cond_0
    const-string v2, "Enable notification fallback"

    .line 3764
    :goto_0
    new-instance v3, Lapp/flux/phone/Main$$ExternalSyntheticLambda209;

    invoke-direct {v3, v0, v1}, Lapp/flux/phone/Main$$ExternalSyntheticLambda209;-><init>(Lapp/flux/phone/Main;Lapp/flux/phone/Main$Sheet;)V

    .line 3761
    const v4, 0xe7f4

    invoke-virtual {v1, v4, v2, v3}, Lapp/flux/phone/Main$Sheet;->item(ILjava/lang/String;Ljava/lang/Runnable;)V

    .line 3775
    nop

    .line 3776
    nop

    .line 3777
    nop

    .line 3775
    const-string v2, "Optional. Android grants broad notification access. Flux checks supported apps for call controls and ignores other notifications. Tap the Flux notification to open available controls. The original app may stay visible."

    invoke-virtual {v0, v1, v2}, Lapp/flux/phone/Main;->description(Lapp/flux/phone/Main$Sheet;Ljava/lang/String;)V

    .line 3780
    const-string v2, "appFull"

    const-string v3, "Full-screen incoming app calls"

    const v4, 0xe0b0

    invoke-virtual {v1, v2, v3, v4}, Lapp/flux/phone/Main$Sheet;->toggle(Ljava/lang/String;Ljava/lang/String;I)V

    .line 3781
    const-string v2, "Remember shared calls"

    const v3, 0xe889

    const-string v5, "connectLocal"

    invoke-virtual {v1, v5, v2, v3}, Lapp/flux/phone/Main$Sheet;->toggle(Ljava/lang/String;Ljava/lang/String;I)V

    .line 3782
    nop

    .line 3783
    nop

    .line 3784
    nop

    .line 3782
    const-string v2, "Keep up to 500 shared app calls locally. Android history is shown separately when available."

    invoke-virtual {v0, v1, v2}, Lapp/flux/phone/Main;->description(Lapp/flux/phone/Main$Sheet;Ljava/lang/String;)V

    .line 3786
    new-instance v2, Ljava/util/HashSet;

    invoke-direct {v2}, Ljava/util/HashSet;-><init>()V

    .line 3787
    sget-object v3, Lapp/flux/phone/AppSource;->packages:[Ljava/lang/String;

    array-length v5, v3

    const/4 v7, 0x0

    :goto_1
    if-lt v7, v5, :cond_1

    .line 3807
    nop

    .line 3808
    nop

    .line 3809
    nop

    .line 3810
    new-instance v2, Lapp/flux/phone/Main$$ExternalSyntheticLambda210;

    invoke-direct {v2, v0, v1}, Lapp/flux/phone/Main$$ExternalSyntheticLambda210;-><init>(Lapp/flux/phone/Main;Lapp/flux/phone/Main$Sheet;)V

    .line 3807
    const v3, 0xe872

    const-string v4, "Clear shared call history"

    invoke-virtual {v1, v3, v4, v2}, Lapp/flux/phone/Main$Sheet;->item(ILjava/lang/String;Ljava/lang/Runnable;)V

    .line 3823
    new-instance v2, Lapp/flux/phone/Main$$ExternalSyntheticLambda211;

    invoke-direct {v2, v0}, Lapp/flux/phone/Main$$ExternalSyntheticLambda211;-><init>(Lapp/flux/phone/Main;)V

    invoke-virtual {v1, v2}, Lapp/flux/phone/Main$Sheet;->setOnDismissListener(Landroid/content/DialogInterface$OnDismissListener;)V

    .line 3824
    invoke-virtual {v1}, Lapp/flux/phone/Main$Sheet;->show()V

    .line 3825
    return-void

    .line 3787
    :cond_1
    aget-object v8, v3, v7

    .line 3788
    invoke-static {v8}, Lapp/flux/phone/AppSource;->label(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    .line 3789
    invoke-interface {v2, v8}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    move-result v9

    if-nez v9, :cond_2

    goto :goto_5

    .line 3790
    :cond_2
    new-instance v9, Ljava/lang/StringBuilder;

    const-string v10, "connect."

    invoke-direct {v9, v10}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v9, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v1, v9, v8, v4}, Lapp/flux/phone/Main$Sheet;->toggle(Ljava/lang/String;Ljava/lang/String;I)V

    .line 3791
    nop

    .line 3792
    nop

    .line 3793
    sget-object v9, Lapp/flux/phone/AppSource;->packages:[Ljava/lang/String;

    array-length v10, v9

    const-wide/16 v11, 0x0

    move-wide v14, v11

    const/4 v13, 0x0

    :goto_2
    if-lt v13, v10, :cond_6

    .line 3796
    iget-object v9, v0, Lapp/flux/phone/Main;->history:Ljava/util/List;

    invoke-interface {v9}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v16

    const/4 v9, 0x0

    :cond_3
    :goto_3
    invoke-interface/range {v16 .. v16}, Ljava/util/Iterator;->hasNext()Z

    move-result v10

    if-nez v10, :cond_5

    .line 3797
    nop

    .line 3798
    nop

    .line 3799
    new-instance v8, Ljava/lang/StringBuilder;

    cmp-long v10, v14, v11

    if-nez v10, :cond_4

    .line 3800
    const-string v10, "No live call shared yet"

    goto :goto_4

    .line 3801
    :cond_4
    new-instance v10, Ljava/lang/StringBuilder;

    const-string v11, "Last shared "

    invoke-direct {v10, v11}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 3802
    invoke-static {v14, v15}, Landroid/text/format/DateUtils;->getRelativeTimeSpanString(J)Ljava/lang/CharSequence;

    move-result-object v11

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v10

    .line 3801
    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    :goto_4
    invoke-static {v10}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v10

    invoke-direct {v8, v10}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 3803
    const-string v10, "  \u00b7  "

    invoke-virtual {v8, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    .line 3804
    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v8

    .line 3805
    const-string v9, " in history"

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    .line 3799
    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    .line 3797
    invoke-virtual {v0, v1, v8}, Lapp/flux/phone/Main;->description(Lapp/flux/phone/Main$Sheet;Ljava/lang/String;)V

    .line 3787
    :goto_5
    add-int/lit8 v7, v7, 0x1

    goto/16 :goto_1

    .line 3796
    :cond_5
    invoke-interface/range {v16 .. v16}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Lapp/flux/phone/Main$P;

    iget-object v13, v10, Lapp/flux/phone/Main$P;->app:Ljava/lang/String;

    invoke-virtual {v13}, Ljava/lang/String;->isEmpty()Z

    move-result v13

    if-nez v13, :cond_3

    iget-object v10, v10, Lapp/flux/phone/Main$P;->app:Ljava/lang/String;

    invoke-static {v10}, Lapp/flux/phone/AppSource;->label(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v8, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_3

    add-int/lit8 v9, v9, 0x1

    goto :goto_3

    .line 3793
    :cond_6
    aget-object v4, v9, v13

    .line 3794
    invoke-static {v4}, Lapp/flux/phone/AppSource;->label(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v8, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_7

    .line 3795
    iget-object v6, v0, Lapp/flux/phone/Main;->prefs:Landroid/content/SharedPreferences;

    new-instance v11, Ljava/lang/StringBuilder;

    const-string v12, "shared."

    invoke-direct {v11, v12}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v11, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    move-object/from16 v17, v1

    const-wide/16 v11, 0x0

    invoke-interface {v6, v4, v11, v12}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J

    move-result-wide v0

    invoke-static {v14, v15, v0, v1}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v14

    goto :goto_6

    .line 3794
    :cond_7
    move-object/from16 v17, v1

    .line 3793
    :goto_6
    add-int/lit8 v13, v13, 0x1

    const v4, 0xe0b0

    move-object/from16 v0, p0

    move-object/from16 v1, v17

    goto/16 :goto_2
.end method

.method consent(Lapp/flux/phone/Main$P;)V
    .locals 5

    .line 5254
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "consent."

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p1, Lapp/flux/phone/Main$P;->num:Ljava/lang/String;

    invoke-virtual {p0, v1}, Lapp/flux/phone/Main;->phoneKey(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 5255
    iget-object v1, p0, Lapp/flux/phone/Main;->prefs:Landroid/content/SharedPreferences;

    const/4 v2, 0x0

    invoke-interface {v1, v0, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    .line 5256
    new-instance v2, Landroid/app/AlertDialog$Builder;

    invoke-direct {v2, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 5257
    if-eqz v1, :cond_0

    const-string p1, "Remove recording rule?"

    goto :goto_0

    :cond_0
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "Record calls with "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p1, p1, Lapp/flux/phone/Main$P;->name:Ljava/lang/String;

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v3, "?"

    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    :goto_0
    invoke-virtual {v2, p1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 5259
    if-eqz v1, :cond_1

    .line 5260
    const-string v2, "Stop automatically recording this number."

    goto :goto_1

    .line 5261
    :cond_1
    const-string v2, "Only enable with everyone\u2019s ongoing permission. The global automatic recording switch must also be on. Recording starts during unlocked, connected calls with a visible indicator."

    .line 5258
    :goto_1
    invoke-virtual {p1, v2}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 5264
    const-string v2, "Cancel"

    const/4 v3, 0x0

    invoke-virtual {p1, v2, v3}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 5266
    if-eqz v1, :cond_2

    const-string v2, "Remove"

    goto :goto_2

    :cond_2
    const-string v2, "Consent confirmed"

    .line 5267
    :goto_2
    new-instance v3, Lapp/flux/phone/Main$$ExternalSyntheticLambda212;

    invoke-direct {v3, p0, v0, v1}, Lapp/flux/phone/Main$$ExternalSyntheticLambda212;-><init>(Lapp/flux/phone/Main;Ljava/lang/String;Z)V

    .line 5265
    invoke-virtual {p1, v2, v3}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 5268
    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    .line 5269
    return-void
.end method

.method controls()V
    .locals 8

    .line 1316
    new-instance v0, Lapp/flux/phone/Main$Sheet;

    const-string v1, "In-call controls"

    const-string v2, "Choose a position to change or swap"

    invoke-direct {v0, p0, v1, v2}, Lapp/flux/phone/Main$Sheet;-><init>(Lapp/flux/phone/Main;Ljava/lang/String;Ljava/lang/String;)V

    .line 1317
    iget-object v1, p0, Lapp/flux/phone/Main;->prefs:Landroid/content/SharedPreferences;

    const-string v2, "controls"

    const-string v3, "0123"

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lapp/flux/phone/Controls;->valid(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 1318
    const/4 v2, 0x0

    :goto_0
    const/4 v3, 0x4

    if-lt v2, v3, :cond_0

    .line 1339
    nop

    .line 1340
    nop

    .line 1341
    nop

    .line 1342
    new-instance v1, Lapp/flux/phone/Main$$ExternalSyntheticLambda257;

    invoke-direct {v1, p0}, Lapp/flux/phone/Main$$ExternalSyntheticLambda257;-><init>(Lapp/flux/phone/Main;)V

    .line 1339
    const v2, 0xe5d5

    const-string v3, "Restore defaults"

    invoke-virtual {v0, v2, v3, v1}, Lapp/flux/phone/Main$Sheet;->item(ILjava/lang/String;Ljava/lang/Runnable;)V

    .line 1346
    invoke-virtual {v0}, Lapp/flux/phone/Main$Sheet;->show()V

    .line 1347
    return-void

    .line 1319
    :cond_0
    nop

    .line 1320
    invoke-virtual {v1, v2}, Ljava/lang/String;->charAt(I)C

    move-result v3

    add-int/lit8 v3, v3, -0x30

    .line 1321
    nop

    .line 1322
    sget-object v4, Lapp/flux/phone/Controls;->icons:[I

    aget v4, v4, v3

    .line 1323
    new-instance v5, Ljava/lang/StringBuilder;

    add-int/lit8 v6, v2, 0x1

    invoke-static {v6}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v7

    invoke-direct {v5, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v7, "    "

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    sget-object v7, Lapp/flux/phone/Controls;->names:[Ljava/lang/String;

    aget-object v7, v7, v3

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    .line 1324
    new-instance v7, Lapp/flux/phone/Main$$ExternalSyntheticLambda256;

    invoke-direct {v7, p0, v2, v3, v1}, Lapp/flux/phone/Main$$ExternalSyntheticLambda256;-><init>(Lapp/flux/phone/Main;IILjava/lang/String;)V

    .line 1321
    invoke-virtual {v0, v4, v5, v7}, Lapp/flux/phone/Main$Sheet;->item(ILjava/lang/String;Ljava/lang/Runnable;)V

    .line 1318
    move v2, v6

    goto :goto_0
.end method

.method create(Ljava/lang/String;)V
    .locals 3

    .line 2608
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.intent.action.INSERT"

    sget-object v2, Landroid/provider/ContactsContract$Contacts;->CONTENT_URI:Landroid/net/Uri;

    invoke-direct {v0, v1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    const-string v1, "phone"

    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object p1

    invoke-virtual {p0, p1}, Lapp/flux/phone/Main;->open(Landroid/content/Intent;)V

    .line 2609
    return-void
.end method

.method description(Lapp/flux/phone/Main$Sheet;Ljava/lang/String;)V
    .locals 2

    .line 2990
    iget-object p1, p1, Lapp/flux/phone/Main$Sheet;->body:Landroid/widget/LinearLayout;

    const/16 v0, 0xf

    iget v1, p0, Lapp/flux/phone/Main;->DIM:I

    invoke-virtual {p0, p2, v0, v1}, Lapp/flux/phone/Main;->left(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object p2

    const/4 v0, -0x1

    const/4 v1, -0x2

    invoke-virtual {p0, p1, p2, v0, v1}, Lapp/flux/phone/Main;->put(Landroid/widget/LinearLayout;Landroid/view/View;II)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    .line 2991
    const/4 p2, 0x0

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 2992
    iget-object p2, p0, Lapp/flux/phone/Main;->regular:Landroid/graphics/Typeface;

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 2993
    const/16 p2, 0xa

    const/16 v0, 0xe

    invoke-virtual {p0, p1, p2, v0}, Lapp/flux/phone/Main;->pad(Landroid/view/View;II)V

    .line 2994
    return-void
.end method

.method destinations()V
    .locals 7

    .line 4142
    new-instance v0, Lapp/flux/phone/Main$Sheet;

    const-string v1, "Navigation destinations"

    const-string v2, "Menu stays in the last position"

    invoke-direct {v0, p0, v1, v2}, Lapp/flux/phone/Main$Sheet;-><init>(Lapp/flux/phone/Main;Ljava/lang/String;Ljava/lang/String;)V

    .line 4143
    invoke-virtual {p0}, Lapp/flux/phone/Main;->navOrder()Ljava/lang/String;

    move-result-object v1

    .line 4144
    const/4 v2, 0x0

    :goto_0
    const/4 v3, 0x3

    if-lt v2, v3, :cond_0

    .line 4172
    nop

    .line 4173
    nop

    .line 4174
    nop

    .line 4175
    new-instance v1, Lapp/flux/phone/Main$$ExternalSyntheticLambda112;

    invoke-direct {v1, p0}, Lapp/flux/phone/Main$$ExternalSyntheticLambda112;-><init>(Lapp/flux/phone/Main;)V

    .line 4172
    const v2, 0xe5d5

    const-string v3, "Reset"

    invoke-virtual {v0, v2, v3, v1}, Lapp/flux/phone/Main$Sheet;->item(ILjava/lang/String;Ljava/lang/Runnable;)V

    .line 4179
    invoke-virtual {v0}, Lapp/flux/phone/Main$Sheet;->show()V

    .line 4180
    return-void

    .line 4145
    :cond_0
    nop

    .line 4146
    nop

    .line 4147
    nop

    .line 4148
    new-instance v3, Ljava/lang/StringBuilder;

    add-int/lit8 v4, v2, 0x1

    invoke-static {v4}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v5

    invoke-direct {v3, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v5, "    "

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    sget-object v5, Lapp/flux/phone/Main;->destinations:[Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/String;->charAt(I)C

    move-result v6

    add-int/lit8 v6, v6, -0x30

    aget-object v5, v5, v6

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 4149
    new-instance v5, Lapp/flux/phone/Main$$ExternalSyntheticLambda111;

    invoke-direct {v5, p0, v2, v1}, Lapp/flux/phone/Main$$ExternalSyntheticLambda111;-><init>(Lapp/flux/phone/Main;ILjava/lang/String;)V

    .line 4146
    const v2, 0xe5d2

    invoke-virtual {v0, v2, v3, v5}, Lapp/flux/phone/Main$Sheet;->item(ILjava/lang/String;Ljava/lang/Runnable;)V

    .line 4144
    move v2, v4

    goto :goto_0
.end method

.method details(Lapp/flux/phone/Main$P;)V
    .locals 13

    .line 2839
    iget-object v0, p1, Lapp/flux/phone/Main$P;->app:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    .line 2840
    invoke-virtual {p0, p1}, Lapp/flux/phone/Main;->appDetails(Lapp/flux/phone/Main$P;)V

    .line 2841
    return-void

    .line 2843
    :cond_0
    iget-object v0, p1, Lapp/flux/phone/Main$P;->num:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 2844
    const-string p1, "No caller number"

    invoke-virtual {p0, p1}, Lapp/flux/phone/Main;->toast(Ljava/lang/String;)V

    .line 2845
    return-void

    .line 2847
    :cond_1
    new-instance v0, Lapp/flux/phone/Main$Sheet;

    iget-object v1, p1, Lapp/flux/phone/Main$P;->name:Ljava/lang/String;

    iget-object v2, p1, Lapp/flux/phone/Main$P;->name:Ljava/lang/String;

    iget-object v3, p1, Lapp/flux/phone/Main$P;->num:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2

    const-string v2, ""

    goto :goto_0

    :cond_2
    iget-object v2, p1, Lapp/flux/phone/Main$P;->num:Ljava/lang/String;

    :goto_0
    invoke-direct {v0, p0, v1, v2}, Lapp/flux/phone/Main$Sheet;-><init>(Lapp/flux/phone/Main;Ljava/lang/String;Ljava/lang/String;)V

    .line 2848
    iget-object v1, p1, Lapp/flux/phone/Main$P;->name:Ljava/lang/String;

    invoke-virtual {p0, p1}, Lapp/flux/phone/Main;->pictureFor(Lapp/flux/phone/Main$P;)Ljava/lang/String;

    move-result-object v2

    const/16 v3, 0x6c

    invoke-virtual {p0, v1, v2, v3}, Lapp/flux/phone/Main;->avatar(Ljava/lang/String;Ljava/lang/String;I)Lapp/flux/phone/Monogram;

    move-result-object v1

    .line 2849
    iget-object v2, v0, Lapp/flux/phone/Main$Sheet;->body:Landroid/widget/LinearLayout;

    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v4, 0x42d80000    # 108.0f

    invoke-virtual {p0, v4}, Lapp/flux/phone/Main;->d(F)I

    move-result v5

    invoke-virtual {p0, v4}, Lapp/flux/phone/Main;->d(F)I

    move-result v4

    invoke-direct {v3, v5, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/4 v4, 0x2

    invoke-virtual {v2, v1, v4, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)V

    .line 2850
    new-instance v2, Landroid/widget/Space;

    invoke-direct {v2, p0}, Landroid/widget/Space;-><init>(Landroid/content/Context;)V

    .line 2851
    iget-object v3, v0, Lapp/flux/phone/Main$Sheet;->body:Landroid/widget/LinearLayout;

    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v5, 0x41600000    # 14.0f

    invoke-virtual {p0, v5}, Lapp/flux/phone/Main;->d(F)I

    move-result v5

    const/4 v6, 0x1

    invoke-direct {v4, v6, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/4 v5, 0x3

    invoke-virtual {v3, v2, v5, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)V

    .line 2852
    iget-object v2, v0, Lapp/flux/phone/Main$Sheet;->body:Landroid/widget/LinearLayout;

    invoke-virtual {p0}, Lapp/flux/phone/Main;->row()Landroid/widget/LinearLayout;

    move-result-object v3

    const/16 v4, 0x36

    const/4 v5, -0x1

    invoke-virtual {p0, v2, v3, v5, v4}, Lapp/flux/phone/Main;->put(Landroid/widget/LinearLayout;Landroid/view/View;II)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/LinearLayout;

    .line 2853
    nop

    .line 2854
    nop

    .line 2855
    nop

    .line 2856
    nop

    .line 2857
    nop

    .line 2858
    iget v3, p0, Lapp/flux/phone/Main;->accent:I

    .line 2859
    new-instance v4, Lapp/flux/phone/Main$$ExternalSyntheticLambda233;

    invoke-direct {v4, p0, v0, p1}, Lapp/flux/phone/Main$$ExternalSyntheticLambda233;-><init>(Lapp/flux/phone/Main;Lapp/flux/phone/Main$Sheet;Lapp/flux/phone/Main$P;)V

    .line 2855
    const-string v6, "Call"

    const v7, 0xe0b0

    invoke-virtual {p0, v6, v7, v3, v4}, Lapp/flux/phone/Main;->pill(Ljava/lang/String;IILjava/lang/Runnable;)Landroid/widget/LinearLayout;

    move-result-object v3

    .line 2863
    nop

    .line 2864
    nop

    .line 2853
    const/4 v4, 0x0

    invoke-virtual {p0, v2, v3, v4, v5}, Lapp/flux/phone/Main;->put(Landroid/widget/LinearLayout;Landroid/view/View;II)Landroid/view/View;

    .line 2865
    const/16 v3, 0x8

    invoke-virtual {p0, v2, v3}, Lapp/flux/phone/Main;->gap(Landroid/widget/LinearLayout;I)V

    .line 2866
    nop

    .line 2867
    nop

    .line 2868
    nop

    .line 2869
    nop

    .line 2870
    nop

    .line 2871
    iget v6, p0, Lapp/flux/phone/Main;->SOFT:I

    .line 2872
    new-instance v8, Lapp/flux/phone/Main$$ExternalSyntheticLambda242;

    invoke-direct {v8, p0, v0, p1}, Lapp/flux/phone/Main$$ExternalSyntheticLambda242;-><init>(Lapp/flux/phone/Main;Lapp/flux/phone/Main$Sheet;Lapp/flux/phone/Main$P;)V

    .line 2868
    const-string v9, "Message"

    const v10, 0xe0c9

    invoke-virtual {p0, v9, v10, v6, v8}, Lapp/flux/phone/Main;->pill(Ljava/lang/String;IILjava/lang/Runnable;)Landroid/widget/LinearLayout;

    move-result-object v6

    .line 2876
    nop

    .line 2877
    nop

    .line 2866
    invoke-virtual {p0, v2, v6, v4, v5}, Lapp/flux/phone/Main;->put(Landroid/widget/LinearLayout;Landroid/view/View;II)Landroid/view/View;

    .line 2878
    iget-object v2, v0, Lapp/flux/phone/Main$Sheet;->body:Landroid/widget/LinearLayout;

    const/16 v4, 0xa

    invoke-virtual {p0, v2, v4}, Lapp/flux/phone/Main;->gap(Landroid/widget/LinearLayout;I)V

    .line 2879
    sget v2, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v4, 0x24

    const-wide/16 v8, 0x0

    if-lt v2, v4, :cond_5

    .line 2880
    new-instance v2, Ljava/util/HashSet;

    invoke-direct {v2}, Ljava/util/HashSet;-><init>()V

    .line 2881
    iget-object v4, p1, Lapp/flux/phone/Main$P;->num:Ljava/lang/String;

    invoke-virtual {p0, v4}, Lapp/flux/phone/Main;->phoneKey(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 2882
    iget-object v6, p0, Lapp/flux/phone/Main;->history:Ljava/util/List;

    invoke-interface {v6}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :cond_3
    :goto_1
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v10

    if-nez v10, :cond_4

    goto :goto_2

    :cond_4
    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Lapp/flux/phone/Main$P;

    .line 2883
    iget-object v11, v10, Lapp/flux/phone/Main$P;->app:Ljava/lang/String;

    invoke-virtual {v11}, Ljava/lang/String;->isEmpty()Z

    move-result v11

    if-nez v11, :cond_3

    .line 2884
    iget-wide v11, v10, Lapp/flux/phone/Main$P;->logId:J

    cmp-long v11, v11, v8

    if-lez v11, :cond_3

    .line 2885
    iget-object v11, v10, Lapp/flux/phone/Main$P;->num:Ljava/lang/String;

    const-string v12, "[+0-9 ()-]{6,}"

    invoke-virtual {v11, v12}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v11

    if-eqz v11, :cond_3

    .line 2886
    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v11

    if-nez v11, :cond_3

    .line 2887
    iget-object v11, v10, Lapp/flux/phone/Main$P;->num:Ljava/lang/String;

    invoke-virtual {p0, v11}, Lapp/flux/phone/Main;->phoneKey(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v4, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_3

    .line 2888
    iget-object v11, v10, Lapp/flux/phone/Main$P;->app:Ljava/lang/String;

    invoke-interface {v2, v11}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_3

    .line 2889
    nop

    .line 2890
    nop

    .line 2891
    new-instance v11, Ljava/lang/StringBuilder;

    const-string v12, "Call via "

    invoke-direct {v11, v12}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v12, v10, Lapp/flux/phone/Main$P;->app:Ljava/lang/String;

    invoke-static {v12}, Lapp/flux/phone/AppSource;->label(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    .line 2892
    new-instance v12, Lapp/flux/phone/Main$$ExternalSyntheticLambda243;

    invoke-direct {v12, p0, v10}, Lapp/flux/phone/Main$$ExternalSyntheticLambda243;-><init>(Lapp/flux/phone/Main;Lapp/flux/phone/Main$P;)V

    .line 2889
    invoke-virtual {v0, v7, v11, v12}, Lapp/flux/phone/Main$Sheet;->item(ILjava/lang/String;Ljava/lang/Runnable;)V

    goto :goto_1

    .line 2894
    :cond_5
    :goto_2
    iget-object v2, v0, Lapp/flux/phone/Main$Sheet;->body:Landroid/widget/LinearLayout;

    const/16 v4, 0x10

    iget v6, p0, Lapp/flux/phone/Main;->accent:I

    const-string v7, "More actions"

    invoke-virtual {p0, v7, v4, v6}, Lapp/flux/phone/Main;->txt(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v4

    const/16 v6, 0x30

    invoke-virtual {p0, v2, v4, v5, v6}, Lapp/flux/phone/Main;->put(Landroid/widget/LinearLayout;Landroid/view/View;II)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/TextView;

    .line 2895
    iget-object v4, v0, Lapp/flux/phone/Main$Sheet;->body:Landroid/widget/LinearLayout;

    invoke-virtual {v4}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v4

    .line 2896
    new-instance v5, Lapp/flux/phone/Main$$ExternalSyntheticLambda244;

    invoke-direct {v5, p0, p1}, Lapp/flux/phone/Main$$ExternalSyntheticLambda244;-><init>(Lapp/flux/phone/Main;Lapp/flux/phone/Main$P;)V

    const v6, 0xe838

    const-string v7, "Prepare for call"

    invoke-virtual {v0, v6, v7, v5}, Lapp/flux/phone/Main$Sheet;->item(ILjava/lang/String;Ljava/lang/Runnable;)V

    .line 2897
    new-instance v5, Lapp/flux/phone/Main$$ExternalSyntheticLambda245;

    invoke-direct {v5, p0, p1}, Lapp/flux/phone/Main$$ExternalSyntheticLambda245;-><init>(Lapp/flux/phone/Main;Lapp/flux/phone/Main$P;)V

    const v7, 0xe889

    const-string v10, "Call history"

    invoke-virtual {v0, v7, v10, v5}, Lapp/flux/phone/Main$Sheet;->item(ILjava/lang/String;Ljava/lang/Runnable;)V

    .line 2898
    new-instance v5, Lapp/flux/phone/Main$$ExternalSyntheticLambda246;

    invoke-direct {v5, p0, p1}, Lapp/flux/phone/Main$$ExternalSyntheticLambda246;-><init>(Lapp/flux/phone/Main;Lapp/flux/phone/Main$P;)V

    const v7, 0xe61d

    const-string v10, "Caller layout and preview"

    invoke-virtual {v0, v7, v10, v5}, Lapp/flux/phone/Main$Sheet;->item(ILjava/lang/String;Ljava/lang/Runnable;)V

    .line 2899
    invoke-virtual {p0}, Lapp/flux/phone/Main;->locked()Z

    move-result v5

    if-nez v5, :cond_6

    iget-object v5, p0, Lapp/flux/phone/Main;->recordedNumbers:Ljava/util/Set;

    iget-object v7, p1, Lapp/flux/phone/Main$P;->num:Ljava/lang/String;

    invoke-virtual {p0, v7}, Lapp/flux/phone/Main;->phoneKey(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-interface {v5, v7}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_6

    .line 2900
    new-instance v5, Lapp/flux/phone/Main$$ExternalSyntheticLambda247;

    invoke-direct {v5, p0, p1}, Lapp/flux/phone/Main$$ExternalSyntheticLambda247;-><init>(Lapp/flux/phone/Main;Lapp/flux/phone/Main$P;)V

    const v7, 0xe1b8

    const-string v10, "Recordings for this number"

    invoke-virtual {v0, v7, v10, v5}, Lapp/flux/phone/Main$Sheet;->item(ILjava/lang/String;Ljava/lang/Runnable;)V

    .line 2901
    :cond_6
    new-instance v5, Lapp/flux/phone/Main$$ExternalSyntheticLambda248;

    invoke-direct {v5, p0, p1}, Lapp/flux/phone/Main$$ExternalSyntheticLambda248;-><init>(Lapp/flux/phone/Main;Lapp/flux/phone/Main$P;)V

    const v7, 0xe3c9

    const-string v10, "Call notes"

    invoke-virtual {v0, v7, v10, v5}, Lapp/flux/phone/Main$Sheet;->item(ILjava/lang/String;Ljava/lang/Runnable;)V

    .line 2902
    new-instance v5, Lapp/flux/phone/Main$$ExternalSyntheticLambda249;

    invoke-direct {v5, p0, p1}, Lapp/flux/phone/Main$$ExternalSyntheticLambda249;-><init>(Lapp/flux/phone/Main;Lapp/flux/phone/Main$P;)V

    const v10, 0xe193

    const-string v11, "Remind me to call"

    invoke-virtual {v0, v10, v11, v5}, Lapp/flux/phone/Main$Sheet;->item(ILjava/lang/String;Ljava/lang/Runnable;)V

    .line 2903
    new-instance v5, Lapp/flux/phone/Main$$ExternalSyntheticLambda250;

    invoke-direct {v5, p0, p1}, Lapp/flux/phone/Main$$ExternalSyntheticLambda250;-><init>(Lapp/flux/phone/Main;Lapp/flux/phone/Main$P;)V

    const v10, 0xe9e4

    const-string v11, "Assign speed dial"

    invoke-virtual {v0, v10, v11, v5}, Lapp/flux/phone/Main$Sheet;->item(ILjava/lang/String;Ljava/lang/Runnable;)V

    .line 2904
    new-instance v5, Ljava/lang/StringBuilder;

    const-string v10, "poster."

    invoke-direct {v5, v10}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v10, p1, Lapp/flux/phone/Main$P;->num:Ljava/lang/String;

    invoke-virtual {p0, v10}, Lapp/flux/phone/Main;->phoneKey(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v5, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    .line 2905
    nop

    .line 2906
    nop

    .line 2907
    iget-object v10, p0, Lapp/flux/phone/Main;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v10, v5}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z

    move-result v10

    if-eqz v10, :cond_7

    const-string v10, "Change call poster"

    goto :goto_3

    :cond_7
    const-string v10, "Set call poster"

    .line 2908
    :goto_3
    new-instance v11, Lapp/flux/phone/Main$$ExternalSyntheticLambda234;

    invoke-direct {v11, p0, p1}, Lapp/flux/phone/Main$$ExternalSyntheticLambda234;-><init>(Lapp/flux/phone/Main;Lapp/flux/phone/Main$P;)V

    .line 2905
    const v12, 0xe75f    # 8.3E-41f

    invoke-virtual {v0, v12, v10, v11}, Lapp/flux/phone/Main$Sheet;->item(ILjava/lang/String;Ljava/lang/Runnable;)V

    .line 2909
    iget-object v10, p0, Lapp/flux/phone/Main;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v10, v5}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z

    move-result v10

    if-eqz v10, :cond_8

    .line 2910
    nop

    .line 2911
    nop

    .line 2912
    nop

    .line 2913
    new-instance v10, Lapp/flux/phone/Main$$ExternalSyntheticLambda235;

    invoke-direct {v10, p0, v5}, Lapp/flux/phone/Main$$ExternalSyntheticLambda235;-><init>(Lapp/flux/phone/Main;Ljava/lang/String;)V

    .line 2910
    const v5, 0xe872

    const-string v11, "Remove call poster"

    invoke-virtual {v0, v5, v11, v10}, Lapp/flux/phone/Main$Sheet;->item(ILjava/lang/String;Ljava/lang/Runnable;)V

    .line 2917
    :cond_8
    iget-wide v10, p1, Lapp/flux/phone/Main$P;->id:J

    cmp-long v5, v10, v8

    if-nez v5, :cond_9

    new-instance v5, Lapp/flux/phone/Main$$ExternalSyntheticLambda236;

    invoke-direct {v5, p0, p1}, Lapp/flux/phone/Main$$ExternalSyntheticLambda236;-><init>(Lapp/flux/phone/Main;Lapp/flux/phone/Main$P;)V

    const v6, 0xe7fe

    const-string v7, "Create contact"

    invoke-virtual {v0, v6, v7, v5}, Lapp/flux/phone/Main$Sheet;->item(ILjava/lang/String;Ljava/lang/Runnable;)V

    goto :goto_6

    .line 2919
    :cond_9
    nop

    .line 2920
    iget-boolean v5, p1, Lapp/flux/phone/Main$P;->star:Z

    if-eqz v5, :cond_a

    goto :goto_4

    :cond_a
    const v6, 0xe83a

    .line 2921
    :goto_4
    iget-boolean v5, p1, Lapp/flux/phone/Main$P;->star:Z

    if-eqz v5, :cond_b

    const-string v5, "Remove from favorites"

    goto :goto_5

    :cond_b
    const-string v5, "Add to favorites"

    .line 2922
    :goto_5
    new-instance v8, Lapp/flux/phone/Main$$ExternalSyntheticLambda237;

    invoke-direct {v8, p0, p1}, Lapp/flux/phone/Main$$ExternalSyntheticLambda237;-><init>(Lapp/flux/phone/Main;Lapp/flux/phone/Main$P;)V

    .line 2919
    invoke-virtual {v0, v6, v5, v8}, Lapp/flux/phone/Main$Sheet;->item(ILjava/lang/String;Ljava/lang/Runnable;)V

    .line 2923
    nop

    .line 2924
    nop

    .line 2925
    nop

    .line 2926
    new-instance v5, Lapp/flux/phone/Main$$ExternalSyntheticLambda238;

    invoke-direct {v5, p0, p1}, Lapp/flux/phone/Main$$ExternalSyntheticLambda238;-><init>(Lapp/flux/phone/Main;Lapp/flux/phone/Main$P;)V

    .line 2923
    const-string v6, "Edit contact"

    invoke-virtual {v0, v7, v6, v5}, Lapp/flux/phone/Main$Sheet;->item(ILjava/lang/String;Ljava/lang/Runnable;)V

    .line 2931
    :goto_6
    nop

    .line 2932
    nop

    .line 2933
    nop

    .line 2934
    new-instance v5, Lapp/flux/phone/Main$$ExternalSyntheticLambda239;

    invoke-direct {v5, p0, p1}, Lapp/flux/phone/Main$$ExternalSyntheticLambda239;-><init>(Lapp/flux/phone/Main;Lapp/flux/phone/Main$P;)V

    .line 2931
    const p1, 0xf08a

    const-string v6, "Copy number"

    invoke-virtual {v0, p1, v6, v5}, Lapp/flux/phone/Main$Sheet;->item(ILjava/lang/String;Ljava/lang/Runnable;)V

    .line 2939
    move p1, v4

    :goto_7
    iget-object v5, v0, Lapp/flux/phone/Main$Sheet;->body:Landroid/widget/LinearLayout;

    invoke-virtual {v5}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v5

    if-lt p1, v5, :cond_c

    .line 2942
    new-instance p1, Lapp/flux/phone/Main$$ExternalSyntheticLambda240;

    invoke-direct {p1, p0, v0, v2, v4}, Lapp/flux/phone/Main$$ExternalSyntheticLambda240;-><init>(Lapp/flux/phone/Main;Lapp/flux/phone/Main$Sheet;Landroid/widget/TextView;I)V

    .line 2941
    nop

    .line 2958
    invoke-virtual {p0, v2, p1}, Lapp/flux/phone/Main;->click(Landroid/view/View;Ljava/lang/Runnable;)V

    .line 2960
    nop

    .line 2961
    new-instance v3, Lapp/flux/phone/Main$11;

    invoke-direct {v3, p0, v2, p1}, Lapp/flux/phone/Main$11;-><init>(Lapp/flux/phone/Main;Landroid/widget/TextView;Ljava/lang/Runnable;)V

    .line 2960
    invoke-virtual {v1, v3}, Landroid/view/View;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    .line 2975
    const-string v2, "Show or hide contact actions"

    invoke-virtual {v1, v2}, Landroid/view/View;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 2976
    new-instance v2, Lapp/flux/phone/Main$$ExternalSyntheticLambda241;

    invoke-direct {v2, p1}, Lapp/flux/phone/Main$$ExternalSyntheticLambda241;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {v1, v2}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 2977
    invoke-virtual {v0}, Lapp/flux/phone/Main$Sheet;->show()V

    .line 2978
    const p1, 0x3f547ae1    # 0.83f

    invoke-virtual {v1, p1}, Landroid/view/View;->setScaleX(F)V

    .line 2979
    invoke-virtual {v1, p1}, Landroid/view/View;->setScaleY(F)V

    .line 2980
    nop

    .line 2981
    invoke-virtual {v1}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    .line 2982
    const/high16 v0, 0x3f800000    # 1.0f

    invoke-virtual {p1, v0}, Landroid/view/ViewPropertyAnimator;->scaleX(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    .line 2983
    invoke-virtual {p1, v0}, Landroid/view/ViewPropertyAnimator;->scaleY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    .line 2984
    const/16 v0, 0xe6

    invoke-virtual {p0, v0}, Lapp/flux/phone/Main;->ms(I)I

    move-result v0

    int-to-long v0, v0

    invoke-virtual {p1, v0, v1}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    .line 2985
    sget-object v0, Lapp/flux/phone/Motion;->spring:Landroid/view/animation/Interpolator;

    invoke-virtual {p1, v0}, Landroid/view/ViewPropertyAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    .line 2986
    invoke-virtual {p1}, Landroid/view/ViewPropertyAnimator;->start()V

    .line 2987
    return-void

    .line 2940
    :cond_c
    iget-object v5, v0, Lapp/flux/phone/Main$Sheet;->body:Landroid/widget/LinearLayout;

    invoke-virtual {v5, p1}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v5

    invoke-virtual {v5, v3}, Landroid/view/View;->setVisibility(I)V

    .line 2939
    add-int/lit8 p1, p1, 0x1

    goto :goto_7
.end method

.method diagnostics()V
    .locals 8

    .line 3119
    new-instance v0, Lapp/flux/phone/Main$Sheet;

    const-string v1, "System diagnostics"

    const-string v2, ""

    const/4 v3, 0x1

    invoke-direct {v0, p0, v1, v2, v3}, Lapp/flux/phone/Main$Sheet;-><init>(Lapp/flux/phone/Main;Ljava/lang/String;Ljava/lang/String;Z)V

    .line 3122
    invoke-virtual {p0}, Lapp/flux/phone/Main;->getApplicationInfo()Landroid/content/pm/ApplicationInfo;

    move-result-object v1

    iget v1, v1, Landroid/content/pm/ApplicationInfo;->flags:I

    and-int/2addr v1, v3

    const/4 v2, 0x0

    if-eqz v1, :cond_0

    goto :goto_0

    :cond_0
    move v3, v2

    .line 3121
    :goto_0
    nop

    .line 3123
    nop

    .line 3124
    nop

    .line 3125
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v4, "Android "

    invoke-direct {v1, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 3126
    sget-object v4, Landroid/os/Build$VERSION;->RELEASE:Ljava/lang/String;

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 3127
    const-string v4, "  \u00b7  Android API "

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 3128
    sget v4, Landroid/os/Build$VERSION;->SDK_INT:I

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 3129
    const-string v4, "\n"

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 3130
    sget-object v5, Landroid/os/Build;->MANUFACTURER:Ljava/lang/String;

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 3131
    const-string v5, " "

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 3132
    sget-object v5, Landroid/os/Build;->MODEL:Ljava/lang/String;

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 3133
    const-string v5, "\nDefault dialer  \u00b7  "

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 3134
    invoke-virtual {p0}, Lapp/flux/phone/Main;->role()Z

    move-result v5

    const-string v6, "Yes"

    const-string v7, "No"

    if-eqz v5, :cond_1

    move-object v5, v6

    goto :goto_1

    :cond_1
    move-object v5, v7

    :goto_1
    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 3135
    const-string v5, "\nSystem install  \u00b7  "

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 3136
    if-eqz v3, :cond_2

    move-object v3, v6

    goto :goto_2

    :cond_2
    move-object v3, v7

    :goto_2
    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 3137
    const-string v3, "\nCall capture  \u00b7  "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 3138
    const-string v3, "android.permission.CAPTURE_AUDIO_OUTPUT"

    invoke-virtual {p0, v3}, Lapp/flux/phone/Main;->ok(Ljava/lang/String;)Z

    move-result v3

    const-string v5, "Granted"

    if-eqz v3, :cond_3

    move-object v3, v5

    goto :goto_3

    :cond_3
    const-string v3, "Unavailable"

    :goto_3
    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 3139
    const-string v3, "\nMicrophone  \u00b7  "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 3140
    const-string v3, "android.permission.RECORD_AUDIO"

    invoke-virtual {p0, v3}, Lapp/flux/phone/Main;->ok(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_4

    goto :goto_4

    :cond_4
    const-string v5, "Not granted"

    :goto_4
    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 3141
    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 3142
    iget-object v3, p0, Lapp/flux/phone/Main;->prefs:Landroid/content/SharedPreferences;

    const-string v4, "lastCapture"

    const-string v5, "No capture results yet"

    invoke-interface {v3, v4, v5}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 3125
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 3123
    invoke-virtual {p0, v0, v1}, Lapp/flux/phone/Main;->description(Lapp/flux/phone/Main$Sheet;Ljava/lang/String;)V

    .line 3143
    new-instance v1, Lapp/flux/phone/Main$$ExternalSyntheticLambda134;

    invoke-direct {v1, p0}, Lapp/flux/phone/Main$$ExternalSyntheticLambda134;-><init>(Lapp/flux/phone/Main;)V

    const v3, 0xe8b8

    const-string v4, "Check Magisk module version"

    invoke-virtual {v0, v3, v4, v1}, Lapp/flux/phone/Main$Sheet;->item(ILjava/lang/String;Ljava/lang/Runnable;)V

    .line 3144
    const-class v1, Landroid/telephony/TelephonyManager;

    invoke-virtual {p0, v1}, Lapp/flux/phone/Main;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/telephony/TelephonyManager;

    .line 3146
    nop

    .line 3147
    nop

    .line 3148
    :try_start_0
    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "Carrier  \u00b7  "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 3149
    invoke-virtual {v1}, Landroid/telephony/TelephonyManager;->getNetworkOperatorName()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    .line 3150
    const-string v5, "\nCountry  \u00b7  "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    .line 3151
    invoke-virtual {v1}, Landroid/telephony/TelephonyManager;->getNetworkCountryIso()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/String;->toUpperCase()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    .line 3152
    const-string v5, "\nSIM slots  \u00b7  "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    .line 3153
    invoke-virtual {v1}, Landroid/telephony/TelephonyManager;->getActiveModemCount()I

    move-result v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    .line 3154
    const-string v5, "\nRoaming  \u00b7  "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    .line 3155
    invoke-virtual {v1}, Landroid/telephony/TelephonyManager;->isNetworkRoaming()Z

    move-result v5

    if-eqz v5, :cond_5

    goto :goto_5

    :cond_5
    move-object v6, v7

    :goto_5
    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    .line 3156
    const-string v5, "\nSignal  \u00b7  "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    .line 3157
    invoke-virtual {v1}, Landroid/telephony/TelephonyManager;->getSignalStrength()Landroid/telephony/SignalStrength;

    move-result-object v5

    if-nez v5, :cond_6

    .line 3158
    const-string v1, "Unknown"

    goto :goto_6

    .line 3159
    :cond_6
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Landroid/telephony/TelephonyManager;->getSignalStrength()Landroid/telephony/SignalStrength;

    move-result-object v1

    invoke-virtual {v1}, Landroid/telephony/SignalStrength;->getLevel()I

    move-result v1

    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v5, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v1, " / 4"

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 3157
    :goto_6
    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 3148
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 3146
    invoke-virtual {p0, v0, v1}, Lapp/flux/phone/Main;->description(Lapp/flux/phone/Main$Sheet;Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_7

    .line 3160
    :catch_0
    move-exception v1

    :goto_7
    nop

    .line 3163
    iget-object v1, v0, Lapp/flux/phone/Main$Sheet;->body:Landroid/widget/LinearLayout;

    const/16 v4, 0xf

    iget v5, p0, Lapp/flux/phone/Main;->DIM:I

    const-string v6, "IMS details require carrier or precise phone access."

    invoke-virtual {p0, v6, v4, v5}, Lapp/flux/phone/Main;->left(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v4

    const/4 v5, -0x1

    const/4 v6, -0x2

    invoke-virtual {p0, v1, v4, v5, v6}, Lapp/flux/phone/Main;->put(Landroid/widget/LinearLayout;Landroid/view/View;II)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    .line 3162
    nop

    .line 3164
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 3165
    const/16 v2, 0xc

    const/16 v4, 0xe

    invoke-virtual {p0, v1, v2, v4}, Lapp/flux/phone/Main;->pad(Landroid/view/View;II)V

    .line 3167
    :try_start_1
    invoke-static {}, Landroid/telephony/SubscriptionManager;->getDefaultVoiceSubscriptionId()I

    move-result v2

    .line 3169
    const-class v4, Landroid/telephony/ims/ImsManager;

    invoke-virtual {p0, v4}, Lapp/flux/phone/Main;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/telephony/ims/ImsManager;

    invoke-virtual {v4, v2}, Landroid/telephony/ims/ImsManager;->getImsMmTelManager(I)Landroid/telephony/ims/ImsMmTelManager;

    move-result-object v2

    .line 3168
    nop

    .line 3171
    new-instance v4, Lapp/flux/phone/Main$12;

    invoke-direct {v4, p0, v2, v1}, Lapp/flux/phone/Main$12;-><init>(Lapp/flux/phone/Main;Landroid/telephony/ims/ImsMmTelManager;Landroid/widget/TextView;)V

    .line 3170
    nop

    .line 3189
    invoke-virtual {p0}, Lapp/flux/phone/Main;->getMainExecutor()Ljava/util/concurrent/Executor;

    move-result-object v1

    invoke-virtual {v2, v1, v4}, Landroid/telephony/ims/ImsMmTelManager;->registerImsRegistrationCallback(Ljava/util/concurrent/Executor;Landroid/telephony/ims/RegistrationManager$RegistrationCallback;)V

    .line 3190
    nop

    .line 3191
    new-instance v1, Lapp/flux/phone/Main$$ExternalSyntheticLambda135;

    invoke-direct {v1, v2, v4}, Lapp/flux/phone/Main$$ExternalSyntheticLambda135;-><init>(Landroid/telephony/ims/ImsMmTelManager;Landroid/telephony/ims/RegistrationManager$RegistrationCallback;)V

    .line 3190
    invoke-virtual {v0, v1}, Lapp/flux/phone/Main$Sheet;->setOnDismissListener(Landroid/content/DialogInterface$OnDismissListener;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_8

    .line 3197
    :catch_1
    move-exception v1

    :goto_8
    nop

    .line 3199
    nop

    .line 3200
    nop

    .line 3201
    nop

    .line 3202
    new-instance v1, Lapp/flux/phone/Main$$ExternalSyntheticLambda136;

    invoke-direct {v1, p0}, Lapp/flux/phone/Main$$ExternalSyntheticLambda136;-><init>(Lapp/flux/phone/Main;)V

    .line 3199
    const-string v2, "Mobile network settings"

    invoke-virtual {v0, v3, v2, v1}, Lapp/flux/phone/Main$Sheet;->item(ILjava/lang/String;Ljava/lang/Runnable;)V

    .line 3203
    nop

    .line 3204
    nop

    .line 3205
    nop

    .line 3206
    new-instance v1, Lapp/flux/phone/Main$$ExternalSyntheticLambda137;

    invoke-direct {v1, p0}, Lapp/flux/phone/Main$$ExternalSyntheticLambda137;-><init>(Lapp/flux/phone/Main;)V

    .line 3203
    const v2, 0xe7f4

    const-string v3, "System call notifications"

    invoke-virtual {v0, v2, v3, v1}, Lapp/flux/phone/Main$Sheet;->item(ILjava/lang/String;Ljava/lang/Runnable;)V

    .line 3210
    invoke-virtual {v0}, Lapp/flux/phone/Main$Sheet;->show()V

    .line 3211
    return-void
.end method

.method dim(Ljava/lang/String;II)I
    .locals 4

    .line 1350
    iget-object v0, p0, Lapp/flux/phone/Main;->prefs:Landroid/content/SharedPreferences;

    iget-object v1, p0, Lapp/flux/phone/Main;->prefs:Landroid/content/SharedPreferences;

    const-string v2, "denseList"

    const/4 v3, 0x0

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    if-eqz v1, :cond_0

    move p2, p3

    :cond_0
    invoke-interface {v0, p1, p2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result p1

    return p1
.end method

.method direction(Z)V
    .locals 1

    .line 363
    iget-boolean v0, p0, Lapp/flux/phone/Main;->searching:Z

    if-eqz v0, :cond_0

    return-void

    .line 364
    :cond_0
    invoke-virtual {p0, p1}, Lapp/flux/phone/Main;->shrink(Z)V

    .line 365
    invoke-virtual {p0, p1}, Lapp/flux/phone/Main;->collapseHeader(Z)V

    .line 366
    return-void
.end method

.method downloadLanguage()V
    .locals 4

    .line 5167
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x21

    if-lt v0, v1, :cond_1

    invoke-static {p0}, Landroid/speech/SpeechRecognizer;->isOnDeviceRecognitionAvailable(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 5171
    :cond_0
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 5172
    const-string v1, "Request speech model"

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 5174
    const-string v1, "English (US)"

    const-string v2, "\u0627\u0644\u0639\u0631\u0628\u064a\u0629 (\u0627\u0644\u0633\u0639\u0648\u062f\u064a\u0629)"

    const-string v3, "\u0627\u0644\u0639\u0631\u0628\u064a\u0629 (\u0627\u0644\u0639\u0631\u0627\u0642)"

    filled-new-array {v3, v1, v2}, [Ljava/lang/String;

    move-result-object v1

    .line 5175
    new-instance v2, Lapp/flux/phone/Main$$ExternalSyntheticLambda130;

    invoke-direct {v2, p0}, Lapp/flux/phone/Main$$ExternalSyntheticLambda130;-><init>(Lapp/flux/phone/Main;)V

    .line 5173
    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setItems([Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 5190
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    .line 5191
    return-void

    .line 5168
    :cond_1
    :goto_0
    const-string v0, "Install an on-device speech service first"

    invoke-virtual {p0, v0}, Lapp/flux/phone/Main;->toast(Ljava/lang/String;)V

    .line 5169
    return-void
.end method

.method dragFavorite(Landroid/view/View;Lapp/flux/phone/Main$P;Landroid/widget/HorizontalScrollView;)V
    .locals 1

    .line 4197
    nop

    .line 4198
    new-instance v0, Lapp/flux/phone/Main$$ExternalSyntheticLambda65;

    invoke-direct {v0, p2}, Lapp/flux/phone/Main$$ExternalSyntheticLambda65;-><init>(Lapp/flux/phone/Main$P;)V

    .line 4197
    invoke-virtual {p1, v0}, Landroid/view/View;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V

    .line 4201
    nop

    .line 4202
    new-instance v0, Lapp/flux/phone/Main$$ExternalSyntheticLambda66;

    invoke-direct {v0, p0, p3, p2}, Lapp/flux/phone/Main$$ExternalSyntheticLambda66;-><init>(Lapp/flux/phone/Main;Landroid/widget/HorizontalScrollView;Lapp/flux/phone/Main$P;)V

    .line 4201
    invoke-virtual {p1, v0}, Landroid/view/View;->setOnDragListener(Landroid/view/View$OnDragListener;)V

    .line 4244
    return-void
.end method

.method duplicates()V
    .locals 10

    .line 4359
    new-instance v0, Lapp/flux/phone/Main$Sheet;

    const-string v1, "Duplicate contacts"

    const-string v2, ""

    const/4 v3, 0x1

    invoke-direct {v0, p0, v1, v2, v3}, Lapp/flux/phone/Main$Sheet;-><init>(Lapp/flux/phone/Main;Ljava/lang/String;Ljava/lang/String;Z)V

    .line 4360
    new-instance v1, Ljava/util/LinkedHashMap;

    invoke-direct {v1}, Ljava/util/LinkedHashMap;-><init>()V

    .line 4361
    iget-object v2, p0, Lapp/flux/phone/Main;->contacts:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_0
    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-nez v4, :cond_6

    .line 4364
    nop

    .line 4365
    invoke-interface {v1}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v4

    const/4 v1, 0x0

    :cond_1
    :goto_1
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    const/4 v5, -0x1

    const/16 v6, 0x10

    if-nez v2, :cond_4

    .line 4386
    if-nez v1, :cond_3

    .line 4387
    nop

    .line 4388
    iget-object v1, v0, Lapp/flux/phone/Main$Sheet;->body:Landroid/widget/LinearLayout;

    .line 4389
    nop

    .line 4390
    const-string v2, "android.permission.READ_CONTACTS"

    invoke-virtual {p0, v2}, Lapp/flux/phone/Main;->ok(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_2

    const-string v2, "No shared numbers found"

    goto :goto_2

    :cond_2
    const-string v2, "Allow contacts access first"

    .line 4391
    :goto_2
    nop

    .line 4392
    iget v3, p0, Lapp/flux/phone/Main;->DIM:I

    .line 4389
    invoke-virtual {p0, v2, v6, v3}, Lapp/flux/phone/Main;->txt(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v2

    .line 4393
    nop

    .line 4394
    nop

    .line 4387
    const/16 v3, 0x48

    invoke-virtual {p0, v1, v2, v5, v3}, Lapp/flux/phone/Main;->put(Landroid/widget/LinearLayout;Landroid/view/View;II)Landroid/view/View;

    .line 4395
    :cond_3
    invoke-virtual {v0}, Lapp/flux/phone/Main$Sheet;->show()V

    .line 4396
    return-void

    .line 4365
    :cond_4
    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map;

    .line 4366
    invoke-interface {v2}, Ljava/util/Map;->size()I

    move-result v7

    if-le v7, v3, :cond_1

    .line 4367
    add-int/lit8 v7, v1, 0x1

    .line 4368
    iget-object v1, v0, Lapp/flux/phone/Main$Sheet;->body:Landroid/widget/LinearLayout;

    invoke-interface {v2}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v8

    invoke-interface {v8}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v8

    invoke-interface {v8}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lapp/flux/phone/Main$P;

    iget-object v8, v8, Lapp/flux/phone/Main$P;->num:Ljava/lang/String;

    iget v9, p0, Lapp/flux/phone/Main;->accent:I

    invoke-virtual {p0, v8, v6, v9}, Lapp/flux/phone/Main;->left(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v6

    const/16 v8, 0x30

    invoke-virtual {p0, v1, v6, v5, v8}, Lapp/flux/phone/Main;->put(Landroid/widget/LinearLayout;Landroid/view/View;II)Landroid/view/View;

    .line 4369
    nop

    .line 4370
    nop

    .line 4371
    nop

    .line 4372
    new-instance v1, Lapp/flux/phone/Main$$ExternalSyntheticLambda184;

    invoke-direct {v1, p0, v0, v2}, Lapp/flux/phone/Main$$ExternalSyntheticLambda184;-><init>(Lapp/flux/phone/Main;Lapp/flux/phone/Main$Sheet;Ljava/util/Map;)V

    .line 4369
    const v5, 0xe157

    const-string v6, "Link these contacts"

    invoke-virtual {v0, v5, v6, v1}, Lapp/flux/phone/Main$Sheet;->item(ILjava/lang/String;Ljava/lang/Runnable;)V

    .line 4376
    invoke-interface {v2}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_3
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-nez v1, :cond_5

    move v1, v7

    goto :goto_1

    :cond_5
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lapp/flux/phone/Main$P;

    .line 4377
    nop

    .line 4378
    nop

    .line 4379
    iget-object v5, v1, Lapp/flux/phone/Main$P;->name:Ljava/lang/String;

    .line 4380
    new-instance v6, Lapp/flux/phone/Main$$ExternalSyntheticLambda185;

    invoke-direct {v6, p0, v1}, Lapp/flux/phone/Main$$ExternalSyntheticLambda185;-><init>(Lapp/flux/phone/Main;Lapp/flux/phone/Main$P;)V

    .line 4377
    const v1, 0xe7fd

    invoke-virtual {v0, v1, v5, v6}, Lapp/flux/phone/Main$Sheet;->item(ILjava/lang/String;Ljava/lang/Runnable;)V

    goto :goto_3

    .line 4361
    :cond_6
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lapp/flux/phone/Main$P;

    .line 4362
    iget-object v5, v4, Lapp/flux/phone/Main$P;->matchKey:Ljava/lang/String;

    invoke-virtual {v5}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    if-nez v5, :cond_0

    .line 4363
    iget-object v5, v4, Lapp/flux/phone/Main$P;->matchKey:Ljava/lang/String;

    new-instance v6, Lapp/flux/phone/Main$$ExternalSyntheticLambda183;

    invoke-direct {v6}, Lapp/flux/phone/Main$$ExternalSyntheticLambda183;-><init>()V

    invoke-interface {v1, v5, v6}, Ljava/util/Map;->computeIfAbsent(Ljava/lang/Object;Ljava/util/function/Function;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/Map;

    iget-wide v6, v4, Lapp/flux/phone/Main$P;->id:J

    invoke-static {v6, v7}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v6

    invoke-interface {v5, v6, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto/16 :goto_0
.end method

.method editValue(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)V
    .locals 2

    .line 2997
    new-instance v0, Landroid/widget/EditText;

    invoke-direct {v0, p0}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    .line 2998
    invoke-virtual {v0}, Landroid/widget/EditText;->setSingleLine()V

    .line 2999
    iget-object v1, p0, Lapp/flux/phone/Main;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v1, p1, p3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p3

    invoke-virtual {v0, p3}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 3000
    const/4 p3, 0x1

    invoke-virtual {v0, p3}, Landroid/widget/EditText;->setSelectAllOnFocus(Z)V

    .line 3001
    new-instance p3, Landroid/app/AlertDialog$Builder;

    invoke-direct {p3, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 3002
    invoke-virtual {p3, p2}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p2

    .line 3003
    invoke-virtual {p2, v0}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    move-result-object p2

    .line 3004
    const-string p3, "Cancel"

    const/4 v1, 0x0

    invoke-virtual {p2, p3, v1}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p2

    .line 3006
    nop

    .line 3007
    new-instance p3, Lapp/flux/phone/Main$$ExternalSyntheticLambda9;

    invoke-direct {p3, p0, v0, p1, p4}, Lapp/flux/phone/Main$$ExternalSyntheticLambda9;-><init>(Lapp/flux/phone/Main;Landroid/widget/EditText;Ljava/lang/String;Ljava/lang/Runnable;)V

    .line 3005
    const-string p1, "Save"

    invoke-virtual {p2, p1, p3}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 3012
    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    .line 3013
    return-void
.end method

.method elapsed(J)Ljava/lang/String;
    .locals 0

    .line 4297
    invoke-static {p1, p2}, Landroid/text/format/DateUtils;->formatElapsedTime(J)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method entry(Ljava/util/zip/ZipOutputStream;Ljava/lang/String;Ljava/io/InputStream;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 4844
    nop

    .line 4845
    if-eqz p3, :cond_2

    .line 4846
    :try_start_0
    new-instance v0, Ljava/util/zip/ZipEntry;

    invoke-direct {v0, p2}, Ljava/util/zip/ZipEntry;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v0}, Ljava/util/zip/ZipOutputStream;->putNextEntry(Ljava/util/zip/ZipEntry;)V

    .line 4847
    const p2, 0x8000

    new-array p2, p2, [B

    .line 4849
    :goto_0
    invoke-virtual {p3, p2}, Ljava/io/InputStream;->read([B)I

    move-result v0

    const/4 v1, -0x1

    if-ne v0, v1, :cond_1

    .line 4850
    invoke-virtual {p1}, Ljava/util/zip/ZipOutputStream;->closeEntry()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 4851
    if-eqz p3, :cond_0

    :try_start_1
    invoke-virtual {p3}, Ljava/io/InputStream;->close()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception p1

    const/4 p2, 0x0

    goto :goto_3

    .line 4852
    :cond_0
    :goto_1
    return-void

    .line 4849
    :cond_1
    const/4 v1, 0x0

    :try_start_2
    invoke-virtual {p1, p2, v1, v0}, Ljava/util/zip/ZipOutputStream;->write([BII)V

    goto :goto_0

    .line 4851
    :catchall_1
    move-exception p1

    move-object p2, p1

    goto :goto_2

    .line 4845
    :cond_2
    new-instance p1, Ljava/io/IOException;

    invoke-direct {p1}, Ljava/io/IOException;-><init>()V

    throw p1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 4851
    :goto_2
    if-eqz p3, :cond_3

    :try_start_3
    invoke-virtual {p3}, Ljava/io/InputStream;->close()V

    :cond_3
    throw p2
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    :catchall_2
    move-exception p1

    :goto_3
    if-eqz p2, :cond_5

    if-eq p2, p1, :cond_4

    invoke-virtual {p2, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_4
    move-object p1, p2

    :cond_5
    throw p1
.end method

.method exportAudio(Ljava/io/File;Landroid/net/Uri;)V
    .locals 2

    .line 5642
    sget-object v0, Lapp/flux/phone/Main;->pool:Ljava/util/concurrent/ExecutorService;

    .line 5643
    new-instance v1, Lapp/flux/phone/Main$$ExternalSyntheticLambda259;

    invoke-direct {v1, p0, p1, p2}, Lapp/flux/phone/Main$$ExternalSyntheticLambda259;-><init>(Lapp/flux/phone/Main;Ljava/io/File;Landroid/net/Uri;)V

    .line 5642
    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 5656
    return-void
.end method

.method fadeList()V
    .locals 3

    .line 717
    iget-object v0, p0, Lapp/flux/phone/Main;->list:Landroid/widget/ListView;

    invoke-virtual {v0}, Landroid/widget/ListView;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->cancel()V

    .line 718
    iget-object v0, p0, Lapp/flux/phone/Main;->list:Landroid/widget/ListView;

    const v1, 0x3f3851ec    # 0.72f

    invoke-virtual {v0, v1}, Landroid/widget/ListView;->setAlpha(F)V

    .line 719
    iget-object v0, p0, Lapp/flux/phone/Main;->list:Landroid/widget/ListView;

    invoke-virtual {v0}, Landroid/widget/ListView;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const/16 v1, 0xa0

    invoke-virtual {p0, v1}, Lapp/flux/phone/Main;->ms(I)I

    move-result v1

    int-to-long v1, v1

    invoke-virtual {v0, v1, v2}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    sget-object v1, Lapp/flux/phone/Main;->ease:Landroid/view/animation/Interpolator;

    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->start()V

    .line 720
    return-void
.end method

.method favorites()Ljava/util/List;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lapp/flux/phone/Main$P;",
            ">;"
        }
    .end annotation

    .line 4183
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 4184
    new-instance v1, Ljava/util/HashSet;

    invoke-direct {v1}, Ljava/util/HashSet;-><init>()V

    .line 4185
    iget-object v2, p0, Lapp/flux/phone/Main;->contacts:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_0
    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-nez v3, :cond_1

    .line 4186
    iget-object v1, p0, Lapp/flux/phone/Main;->prefs:Landroid/content/SharedPreferences;

    const-string v2, "favoriteOrder"

    const-string v3, ""

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, ","

    invoke-virtual {v1, v2}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    .line 4187
    nop

    .line 4189
    new-instance v2, Lapp/flux/phone/Main$$ExternalSyntheticLambda67;

    invoke-direct {v2, v1}, Lapp/flux/phone/Main$$ExternalSyntheticLambda67;-><init>(Ljava/util/List;)V

    .line 4188
    invoke-static {v2}, Ljava/util/Comparator;->comparingInt(Ljava/util/function/ToIntFunction;)Ljava/util/Comparator;

    move-result-object v1

    .line 4187
    invoke-interface {v0, v1}, Ljava/util/List;->sort(Ljava/util/Comparator;)V

    .line 4193
    return-object v0

    .line 4185
    :cond_1
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lapp/flux/phone/Main$P;

    iget-boolean v4, v3, Lapp/flux/phone/Main$P;->star:Z

    if-eqz v4, :cond_0

    iget-wide v4, v3, Lapp/flux/phone/Main$P;->id:J

    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v4

    invoke-interface {v1, v4}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_0

    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0
.end method

.method handle(Landroid/content/Intent;)V
    .locals 2

    .line 822
    const-string v0, "android.intent.action.DIAL"

    invoke-virtual {p1}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    const-string v0, "android.intent.action.VIEW"

    invoke-virtual {p1}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 823
    :cond_0
    invoke-virtual {p1}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object v0

    if-nez v0, :cond_1

    const-string p1, ""

    goto :goto_0

    :cond_1
    invoke-virtual {p1}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object p1

    invoke-virtual {p1}, Landroid/net/Uri;->getSchemeSpecificPart()Ljava/lang/String;

    move-result-object p1

    :goto_0
    iput-object p1, p0, Lapp/flux/phone/Main;->pending:Ljava/lang/String;

    .line 824
    new-instance p1, Landroid/content/Intent;

    invoke-direct {p1}, Landroid/content/Intent;-><init>()V

    invoke-virtual {p0, p1}, Lapp/flux/phone/Main;->setIntent(Landroid/content/Intent;)V

    .line 826
    :cond_2
    return-void
.end method

.method hide()V
    .locals 3

    .line 817
    iget-object v0, p0, Lapp/flux/phone/Main;->query:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->clearFocus()V

    .line 818
    const-class v0, Landroid/view/inputmethod/InputMethodManager;

    invoke-virtual {p0, v0}, Lapp/flux/phone/Main;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/inputmethod/InputMethodManager;

    iget-object v1, p0, Lapp/flux/phone/Main;->query:Landroid/widget/EditText;

    invoke-virtual {v1}, Landroid/widget/EditText;->getWindowToken()Landroid/os/IBinder;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/view/inputmethod/InputMethodManager;->hideSoftInputFromWindow(Landroid/os/IBinder;I)Z

    .line 819
    return-void
.end method

.method homeOptions()V
    .locals 5

    .line 4067
    new-instance v0, Lapp/flux/phone/Main$Sheet;

    const-string v1, ""

    const/4 v2, 0x1

    const-string v3, "Home and navigation"

    invoke-direct {v0, p0, v3, v1, v2}, Lapp/flux/phone/Main$Sheet;-><init>(Lapp/flux/phone/Main;Ljava/lang/String;Ljava/lang/String;Z)V

    .line 4068
    invoke-virtual {p0}, Lapp/flux/phone/Main;->navOrder()Ljava/lang/String;

    move-result-object v1

    const-string v2, "8"

    invoke-virtual {v1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_0

    const-string v1, "Recordings tab"

    const v2, 0xe1b8

    const-string v3, "showRecordings"

    invoke-virtual {v0, v3, v1, v2}, Lapp/flux/phone/Main$Sheet;->toggle(Ljava/lang/String;Ljava/lang/String;I)V

    .line 4069
    :cond_0
    const-string v1, "Two rows of favorites"

    const v2, 0xe838

    const-string v3, "twoRows"

    invoke-virtual {v0, v3, v1, v2}, Lapp/flux/phone/Main$Sheet;->toggle(Ljava/lang/String;Ljava/lang/String;I)V

    .line 4070
    const-string v1, "Call statistics card"

    const v2, 0xe889

    const-string v3, "stats"

    invoke-virtual {v0, v3, v1, v2}, Lapp/flux/phone/Main$Sheet;->toggle(Ljava/lang/String;Ljava/lang/String;I)V

    const-string v1, "Stats above favorites"

    const-string v3, "statsTop"

    invoke-virtual {v0, v3, v1, v2}, Lapp/flux/phone/Main$Sheet;->toggle(Ljava/lang/String;Ljava/lang/String;I)V

    .line 4071
    const-string v1, "Contact alphabet index"

    const v2, 0xe7fb

    const-string v3, "index"

    invoke-virtual {v0, v3, v1, v2}, Lapp/flux/phone/Main$Sheet;->toggle(Ljava/lang/String;Ljava/lang/String;I)V

    .line 4072
    nop

    .line 4073
    nop

    .line 4074
    nop

    .line 4075
    new-instance v1, Lapp/flux/phone/Main$$ExternalSyntheticLambda40;

    invoke-direct {v1, p0}, Lapp/flux/phone/Main$$ExternalSyntheticLambda40;-><init>(Lapp/flux/phone/Main;)V

    .line 4072
    const v2, 0xe574

    const-string v3, "Favorite shapes"

    invoke-virtual {v0, v2, v3, v1}, Lapp/flux/phone/Main$Sheet;->item(ILjava/lang/String;Ljava/lang/Runnable;)V

    .line 4096
    new-instance v1, Lapp/flux/phone/Main$$ExternalSyntheticLambda41;

    invoke-direct {v1, p0}, Lapp/flux/phone/Main$$ExternalSyntheticLambda41;-><init>(Lapp/flux/phone/Main;)V

    const v2, 0xe5d2

    const-string v3, "Navigation destinations"

    invoke-virtual {v0, v2, v3, v1}, Lapp/flux/phone/Main$Sheet;->item(ILjava/lang/String;Ljava/lang/Runnable;)V

    .line 4097
    nop

    .line 4098
    nop

    .line 4099
    nop

    .line 4100
    new-instance v1, Lapp/flux/phone/Main$$ExternalSyntheticLambda42;

    invoke-direct {v1, p0}, Lapp/flux/phone/Main$$ExternalSyntheticLambda42;-><init>(Lapp/flux/phone/Main;)V

    .line 4097
    const v2, 0xe5d5

    const-string v3, "Reset favorite order"

    invoke-virtual {v0, v2, v3, v1}, Lapp/flux/phone/Main$Sheet;->item(ILjava/lang/String;Ljava/lang/Runnable;)V

    .line 4105
    nop

    .line 4106
    iget-object v1, v0, Lapp/flux/phone/Main$Sheet;->body:Landroid/widget/LinearLayout;

    .line 4107
    nop

    .line 4108
    iget v2, p0, Lapp/flux/phone/Main;->DIM:I

    .line 4107
    const-string v3, "Hold and drag a favorite on Recents to move it. Tap a favorite to call."

    const/16 v4, 0xe

    invoke-virtual {p0, v3, v4, v2}, Lapp/flux/phone/Main;->left(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v2

    .line 4109
    nop

    .line 4110
    nop

    .line 4105
    const/4 v3, -0x1

    const/4 v4, -0x2

    invoke-virtual {p0, v1, v2, v3, v4}, Lapp/flux/phone/Main;->put(Landroid/widget/LinearLayout;Landroid/view/View;II)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    .line 4104
    nop

    .line 4111
    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 4112
    invoke-virtual {v0}, Lapp/flux/phone/Main$Sheet;->show()V

    .line 4113
    return-void
.end method

.method incomingSettings()V
    .locals 26

    .line 3894
    move-object/from16 v8, p0

    new-instance v9, Lapp/flux/phone/Main$Sheet;

    const-string v0, "Incoming calls"

    const-string v1, ""

    const/4 v10, 0x1

    invoke-direct {v9, v8, v0, v1, v10}, Lapp/flux/phone/Main$Sheet;-><init>(Lapp/flux/phone/Main;Ljava/lang/String;Ljava/lang/String;Z)V

    .line 3895
    invoke-static/range {p0 .. p0}, Lapp/flux/phone/Line;->channels(Landroid/content/Context;)V

    .line 3896
    const-string v0, "compact"

    const-string v1, "Pop up when unlocked"

    const v2, 0xe7f4

    invoke-virtual {v9, v0, v1, v2}, Lapp/flux/phone/Main$Sheet;->toggle(Ljava/lang/String;Ljava/lang/String;I)V

    .line 3897
    nop

    .line 3898
    nop

    .line 3899
    nop

    .line 3897
    const-string v0, "Turn off for full-screen calls while unlocked. A locked phone uses the full call screen when Android allows it."

    invoke-virtual {v8, v9, v0}, Lapp/flux/phone/Main;->description(Lapp/flux/phone/Main$Sheet;Ljava/lang/String;)V

    .line 3901
    new-instance v0, Lapp/flux/phone/Main$$ExternalSyntheticLambda53;

    invoke-direct {v0, v8}, Lapp/flux/phone/Main$$ExternalSyntheticLambda53;-><init>(Lapp/flux/phone/Main;)V

    const-string v1, "Incoming notification settings"

    invoke-virtual {v9, v2, v1, v0}, Lapp/flux/phone/Main$Sheet;->item(ILjava/lang/String;Ljava/lang/Runnable;)V

    .line 3902
    new-instance v0, Lapp/flux/phone/Main$$ExternalSyntheticLambda54;

    invoke-direct {v0, v8}, Lapp/flux/phone/Main$$ExternalSyntheticLambda54;-><init>(Lapp/flux/phone/Main;)V

    const v1, 0xe0b0

    const-string v2, "Ongoing notification settings"

    invoke-virtual {v9, v1, v2, v0}, Lapp/flux/phone/Main$Sheet;->item(ILjava/lang/String;Ljava/lang/Runnable;)V

    .line 3903
    iget-object v0, v9, Lapp/flux/phone/Main$Sheet;->body:Landroid/widget/LinearLayout;

    const/16 v11, 0xc

    invoke-virtual {v8, v0, v11}, Lapp/flux/phone/Main;->gap(Landroid/widget/LinearLayout;I)V

    .line 3904
    invoke-virtual/range {p0 .. p0}, Lapp/flux/phone/Main;->ringMode()I

    move-result v0

    filled-new-array {v0}, [I

    move-result-object v12

    .line 3905
    iget-object v0, v9, Lapp/flux/phone/Main$Sheet;->body:Landroid/widget/LinearLayout;

    invoke-virtual/range {p0 .. p0}, Lapp/flux/phone/Main;->col()Landroid/widget/LinearLayout;

    move-result-object v1

    const/4 v13, -0x1

    const/4 v14, -0x2

    invoke-virtual {v8, v0, v1, v13, v14}, Lapp/flux/phone/Main;->put(Landroid/widget/LinearLayout;Landroid/view/View;II)Landroid/view/View;

    move-result-object v0

    move-object v15, v0

    check-cast v15, Landroid/widget/LinearLayout;

    .line 3906
    iget v0, v8, Lapp/flux/phone/Main;->CARD:I

    const/16 v7, 0x20

    invoke-virtual {v8, v15, v0, v7}, Lapp/flux/phone/Main;->bg(Landroid/view/View;II)V

    .line 3907
    const/16 v6, 0x8

    invoke-virtual {v8, v15, v6, v11}, Lapp/flux/phone/Main;->pad(Landroid/view/View;II)V

    .line 3908
    new-instance v0, Landroid/widget/FrameLayout;

    invoke-direct {v0, v8}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    const/16 v1, 0x78

    invoke-virtual {v8, v15, v0, v13, v1}, Lapp/flux/phone/Main;->put(Landroid/widget/LinearLayout;Landroid/view/View;II)Landroid/view/View;

    move-result-object v0

    move-object v2, v0

    check-cast v2, Landroid/widget/FrameLayout;

    .line 3909
    iget-object v0, v8, Lapp/flux/phone/Main;->prefs:Landroid/content/SharedPreferences;

    iget-object v1, v8, Lapp/flux/phone/Main;->prefs:Landroid/content/SharedPreferences;

    const-string v3, "shape"

    const/4 v5, 0x0

    invoke-interface {v1, v3, v5}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v1

    const-string v3, "incomingShape"

    invoke-interface {v0, v3, v1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    filled-new-array {v0}, [I

    move-result-object v4

    .line 3910
    filled-new-array {v13}, [I

    move-result-object v16

    .line 3911
    iget-object v0, v8, Lapp/flux/phone/Main;->prefs:Landroid/content/SharedPreferences;

    const-string v1, "cover"

    invoke-interface {v0, v1, v5}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    new-array v3, v10, [Z

    aput-boolean v0, v3, v5

    .line 3912
    new-array v1, v6, [Landroid/widget/LinearLayout;

    .line 3913
    const/4 v0, 0x2

    new-array v11, v0, [Landroid/widget/TextView;

    .line 3915
    new-instance v14, Lapp/flux/phone/Main$$ExternalSyntheticLambda55;

    move-object v0, v14

    move-object/from16 v18, v1

    move-object/from16 v1, p0

    move-object/from16 v19, v3

    move-object/from16 v20, v4

    move-object v4, v11

    move-object/from16 v5, v20

    move-object/from16 v6, v18

    move v10, v7

    move-object/from16 v7, v16

    invoke-direct/range {v0 .. v7}, Lapp/flux/phone/Main$$ExternalSyntheticLambda55;-><init>(Lapp/flux/phone/Main;Landroid/widget/FrameLayout;[Z[Landroid/widget/TextView;[I[Landroid/widget/LinearLayout;[I)V

    .line 3914
    nop

    .line 3953
    const/4 v0, 0x6

    invoke-virtual {v8, v15, v0}, Lapp/flux/phone/Main;->gap(Landroid/widget/LinearLayout;I)V

    .line 3954
    const/16 v1, 0x16

    iget v2, v8, Lapp/flux/phone/Main;->FG:I

    const-string v3, "Ali Hassan"

    invoke-virtual {v8, v3, v1, v2}, Lapp/flux/phone/Main;->txt(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v1

    invoke-virtual {v8, v15, v1, v13, v10}, Lapp/flux/phone/Main;->put(Landroid/widget/LinearLayout;Landroid/view/View;II)Landroid/view/View;

    .line 3955
    iget v1, v8, Lapp/flux/phone/Main;->DIM:I

    const-string v2, "Try the controls below"

    const/16 v6, 0xe

    invoke-virtual {v8, v2, v6, v1}, Lapp/flux/phone/Main;->txt(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v1

    const/16 v2, 0x1a

    invoke-virtual {v8, v15, v1, v13, v2}, Lapp/flux/phone/Main;->put(Landroid/widget/LinearLayout;Landroid/view/View;II)Landroid/view/View;

    move-result-object v1

    move-object v5, v1

    check-cast v5, Landroid/widget/TextView;

    .line 3956
    const/4 v1, 0x1

    invoke-virtual {v5, v1}, Landroid/widget/TextView;->setAccessibilityLiveRegion(I)V

    .line 3957
    const/16 v1, 0xa

    invoke-virtual {v8, v15, v1}, Lapp/flux/phone/Main;->gap(Landroid/widget/LinearLayout;I)V

    .line 3958
    invoke-virtual/range {p0 .. p0}, Lapp/flux/phone/Main;->col()Landroid/widget/LinearLayout;

    move-result-object v2

    const/4 v3, -0x2

    invoke-virtual {v8, v15, v2, v13, v3}, Lapp/flux/phone/Main;->put(Landroid/widget/LinearLayout;Landroid/view/View;II)Landroid/view/View;

    move-result-object v2

    move-object v4, v2

    check-cast v4, Landroid/widget/LinearLayout;

    .line 3959
    iget-object v2, v9, Lapp/flux/phone/Main$Sheet;->body:Landroid/widget/LinearLayout;

    invoke-virtual {v8, v2, v6}, Lapp/flux/phone/Main;->gap(Landroid/widget/LinearLayout;I)V

    .line 3960
    iget-object v2, v9, Lapp/flux/phone/Main$Sheet;->body:Landroid/widget/LinearLayout;

    iget v3, v8, Lapp/flux/phone/Main;->FG:I

    const-string v7, "Caller photo"

    const/16 v10, 0x12

    invoke-virtual {v8, v7, v10, v3}, Lapp/flux/phone/Main;->left(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v3

    const/16 v7, 0x28

    invoke-virtual {v8, v2, v3, v13, v7}, Lapp/flux/phone/Main;->put(Landroid/widget/LinearLayout;Landroid/view/View;II)Landroid/view/View;

    .line 3961
    iget-object v2, v9, Lapp/flux/phone/Main$Sheet;->body:Landroid/widget/LinearLayout;

    invoke-virtual/range {p0 .. p0}, Lapp/flux/phone/Main;->row()Landroid/widget/LinearLayout;

    move-result-object v3

    const/16 v15, 0x34

    invoke-virtual {v8, v2, v3, v13, v15}, Lapp/flux/phone/Main;->put(Landroid/widget/LinearLayout;Landroid/view/View;II)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/LinearLayout;

    .line 3962
    const/4 v3, 0x0

    :goto_0
    const/4 v15, 0x2

    if-lt v3, v15, :cond_8

    .line 3973
    iget-object v2, v9, Lapp/flux/phone/Main$Sheet;->body:Landroid/widget/LinearLayout;

    invoke-virtual {v8, v2, v1}, Lapp/flux/phone/Main;->gap(Landroid/widget/LinearLayout;I)V

    .line 3974
    const/16 v11, 0x8

    new-array v1, v11, [I

    const/4 v2, 0x7

    const/4 v3, 0x1

    aput v2, v1, v3

    aput v3, v1, v15

    const/4 v3, 0x3

    aput v15, v1, v3

    const/4 v15, 0x4

    aput v3, v1, v15

    const/4 v3, 0x5

    aput v15, v1, v3

    aput v3, v1, v0

    aput v0, v1, v2

    .line 3975
    const/4 v2, 0x0

    :goto_1
    if-lt v2, v11, :cond_3

    .line 3995
    invoke-interface {v14}, Ljava/lang/Runnable;->run()V

    .line 3997
    nop

    .line 3998
    iget-object v1, v9, Lapp/flux/phone/Main$Sheet;->body:Landroid/widget/LinearLayout;

    .line 3999
    nop

    .line 4000
    nop

    .line 4002
    nop

    .line 4003
    iget v2, v8, Lapp/flux/phone/Main;->DIM:I

    .line 3999
    const-string v3, "Mix changes shape on each call. Full cover shows the call poster or contact photo without blur, including on the lock screen."

    invoke-virtual {v8, v3, v6, v2}, Lapp/flux/phone/Main;->left(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v2

    .line 4004
    nop

    .line 4005
    nop

    .line 3997
    const/4 v3, -0x2

    invoke-virtual {v8, v1, v2, v13, v3}, Lapp/flux/phone/Main;->put(Landroid/widget/LinearLayout;Landroid/view/View;II)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    .line 3996
    nop

    .line 4006
    const/4 v14, 0x0

    invoke-virtual {v1, v14}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 4007
    invoke-virtual {v8, v1, v0, v11}, Lapp/flux/phone/Main;->pad(Landroid/view/View;II)V

    .line 4008
    iget-object v0, v9, Lapp/flux/phone/Main$Sheet;->body:Landroid/widget/LinearLayout;

    const-string v1, "Answer gesture"

    iget v2, v8, Lapp/flux/phone/Main;->FG:I

    invoke-virtual {v8, v1, v10, v2}, Lapp/flux/phone/Main;->left(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v1

    invoke-virtual {v8, v0, v1, v13, v7}, Lapp/flux/phone/Main;->put(Landroid/widget/LinearLayout;Landroid/view/View;II)Landroid/view/View;

    .line 4009
    new-array v7, v15, [Landroid/widget/TextView;

    .line 4011
    new-instance v3, Lapp/flux/phone/Main$$ExternalSyntheticLambda58;

    move-object v0, v3

    move-object/from16 v1, p0

    move-object v2, v12

    move-object/from16 v17, v3

    move-object v3, v7

    invoke-direct/range {v0 .. v5}, Lapp/flux/phone/Main$$ExternalSyntheticLambda58;-><init>(Lapp/flux/phone/Main;[I[Landroid/widget/TextView;Landroid/widget/LinearLayout;Landroid/widget/TextView;)V

    .line 4010
    nop

    .line 4028
    move v0, v14

    :goto_2
    if-lt v0, v15, :cond_0

    .line 4042
    invoke-interface/range {v17 .. v17}, Ljava/lang/Runnable;->run()V

    .line 4043
    iget-object v0, v9, Lapp/flux/phone/Main$Sheet;->body:Landroid/widget/LinearLayout;

    invoke-virtual {v8, v0, v6}, Lapp/flux/phone/Main;->gap(Landroid/widget/LinearLayout;I)V

    .line 4044
    nop

    .line 4045
    iget-object v6, v9, Lapp/flux/phone/Main$Sheet;->body:Landroid/widget/LinearLayout;

    .line 4046
    nop

    .line 4047
    nop

    .line 4048
    nop

    .line 4049
    iget v7, v8, Lapp/flux/phone/Main;->accent:I

    .line 4050
    new-instance v11, Lapp/flux/phone/Main$$ExternalSyntheticLambda60;

    move-object v0, v11

    move-object/from16 v1, p0

    move-object v2, v12

    move-object/from16 v3, v20

    move-object/from16 v4, v19

    move-object v5, v9

    invoke-direct/range {v0 .. v5}, Lapp/flux/phone/Main$$ExternalSyntheticLambda60;-><init>(Lapp/flux/phone/Main;[I[I[ZLapp/flux/phone/Main$Sheet;)V

    .line 4046
    const-string v0, "Apply layout"

    const v1, 0xe5ca

    invoke-virtual {v8, v0, v1, v7, v11}, Lapp/flux/phone/Main;->pill(Ljava/lang/String;IILjava/lang/Runnable;)Landroid/widget/LinearLayout;

    move-result-object v0

    .line 4060
    nop

    .line 4061
    nop

    .line 4044
    const/16 v1, 0x36

    invoke-virtual {v8, v6, v0, v13, v1}, Lapp/flux/phone/Main;->put(Landroid/widget/LinearLayout;Landroid/view/View;II)Landroid/view/View;

    .line 4062
    iget-object v0, v9, Lapp/flux/phone/Main$Sheet;->body:Landroid/widget/LinearLayout;

    invoke-virtual {v8, v0, v10}, Lapp/flux/phone/Main;->gap(Landroid/widget/LinearLayout;I)V

    .line 4063
    invoke-virtual {v9}, Lapp/flux/phone/Main$Sheet;->show()V

    .line 4064
    return-void

    .line 4029
    :cond_0
    iget-object v1, v9, Lapp/flux/phone/Main$Sheet;->body:Landroid/widget/LinearLayout;

    invoke-virtual/range {p0 .. p0}, Lapp/flux/phone/Main;->row()Landroid/widget/LinearLayout;

    move-result-object v2

    const/16 v3, 0x3a

    invoke-virtual {v8, v1, v2, v13, v3}, Lapp/flux/phone/Main;->put(Landroid/widget/LinearLayout;Landroid/view/View;II)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/LinearLayout;

    .line 4030
    move v2, v0

    :goto_3
    add-int/lit8 v5, v0, 0x2

    if-lt v2, v5, :cond_1

    .line 4028
    move v0, v5

    goto :goto_2

    .line 4031
    :cond_1
    nop

    .line 4032
    sget-object v3, Lapp/flux/phone/Ring;->names:[Ljava/lang/String;

    aget-object v3, v3, v2

    iget v4, v8, Lapp/flux/phone/Main;->FG:I

    const/16 v5, 0xf

    invoke-virtual {v8, v3, v5, v4}, Lapp/flux/phone/Main;->txt(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v3

    const/16 v4, 0x34

    invoke-virtual {v8, v1, v3, v14, v4}, Lapp/flux/phone/Main;->put(Landroid/widget/LinearLayout;Landroid/view/View;II)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/TextView;

    aput-object v3, v7, v2

    .line 4033
    nop

    .line 4034
    aget-object v3, v7, v2

    .line 4035
    new-instance v5, Lapp/flux/phone/Main$$ExternalSyntheticLambda59;

    move-object/from16 v4, v17

    invoke-direct {v5, v12, v2, v4}, Lapp/flux/phone/Main$$ExternalSyntheticLambda59;-><init>([IILjava/lang/Runnable;)V

    .line 4033
    invoke-virtual {v8, v3, v5}, Lapp/flux/phone/Main;->click(Landroid/view/View;Ljava/lang/Runnable;)V

    .line 4039
    if-ne v2, v0, :cond_2

    invoke-virtual {v8, v1, v11}, Lapp/flux/phone/Main;->gap(Landroid/widget/LinearLayout;I)V

    .line 4030
    :cond_2
    add-int/lit8 v2, v2, 0x1

    move-object/from16 v17, v4

    goto :goto_3

    .line 3976
    :cond_3
    move-object/from16 v16, v4

    const/4 v6, 0x0

    const/16 v23, -0x2

    const/16 v24, 0x34

    iget-object v4, v9, Lapp/flux/phone/Main$Sheet;->body:Landroid/widget/LinearLayout;

    invoke-virtual/range {p0 .. p0}, Lapp/flux/phone/Main;->row()Landroid/widget/LinearLayout;

    move-result-object v10

    const/16 v11, 0x56

    invoke-virtual {v8, v4, v10, v13, v11}, Lapp/flux/phone/Main;->put(Landroid/widget/LinearLayout;Landroid/view/View;II)Landroid/view/View;

    move-result-object v4

    check-cast v4, Landroid/widget/LinearLayout;

    .line 3977
    move v10, v2

    :goto_4
    add-int/lit8 v11, v2, 0x4

    if-lt v10, v11, :cond_4

    .line 3975
    move v2, v11

    move-object/from16 v4, v16

    const/16 v6, 0xe

    const/16 v10, 0x12

    const/16 v11, 0x8

    goto/16 :goto_1

    .line 3978
    :cond_4
    aget v11, v1, v10

    .line 3979
    invoke-virtual/range {p0 .. p0}, Lapp/flux/phone/Main;->col()Landroid/widget/LinearLayout;

    move-result-object v15

    const/16 v3, 0x50

    invoke-virtual {v8, v4, v15, v6, v3}, Lapp/flux/phone/Main;->put(Landroid/widget/LinearLayout;Landroid/view/View;II)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/LinearLayout;

    aput-object v3, v18, v11

    .line 3980
    const/16 v15, 0x11

    invoke-virtual {v3, v15}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 3981
    new-instance v15, Lapp/flux/phone/Monogram;

    if-ne v11, v0, :cond_5

    const-string v25, "M"

    goto :goto_5

    :cond_5
    const-string v25, "A"

    :goto_5
    move-object/from16 v0, v25

    invoke-direct {v15, v8, v0, v7, v11}, Lapp/flux/phone/Monogram;-><init>(Lapp/flux/phone/Base;Ljava/lang/String;II)V

    invoke-virtual {v8, v3, v15, v7, v7}, Lapp/flux/phone/Main;->put(Landroid/widget/LinearLayout;Landroid/view/View;II)Landroid/view/View;

    .line 3983
    const/4 v0, 0x1

    if-ne v11, v0, :cond_6

    const-string v0, "Rounded"

    goto :goto_6

    :cond_6
    sget-object v0, Lapp/flux/phone/Monogram;->styles:[Ljava/lang/String;

    aget-object v0, v0, v11

    :goto_6
    iget v15, v8, Lapp/flux/phone/Main;->FG:I

    const/16 v7, 0xc

    invoke-virtual {v8, v0, v7, v15}, Lapp/flux/phone/Main;->txt(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v0

    const/16 v15, 0x18

    invoke-virtual {v8, v3, v0, v13, v15}, Lapp/flux/phone/Main;->put(Landroid/widget/LinearLayout;Landroid/view/View;II)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    .line 3982
    nop

    .line 3984
    const/16 v15, 0x9

    const/4 v6, 0x2

    const/4 v13, 0x1

    invoke-virtual {v0, v15, v7, v13, v6}, Landroid/widget/TextView;->setAutoSizeTextTypeUniformWithConfiguration(IIII)V

    .line 3985
    nop

    .line 3986
    nop

    .line 3987
    new-instance v0, Lapp/flux/phone/Main$$ExternalSyntheticLambda57;

    move-object/from16 v6, v19

    move-object/from16 v15, v20

    invoke-direct {v0, v15, v11, v6, v14}, Lapp/flux/phone/Main$$ExternalSyntheticLambda57;-><init>([II[ZLjava/lang/Runnable;)V

    .line 3985
    invoke-virtual {v8, v3, v0}, Lapp/flux/phone/Main;->click(Landroid/view/View;Ljava/lang/Runnable;)V

    .line 3992
    add-int/lit8 v0, v2, 0x3

    if-ge v10, v0, :cond_7

    const/4 v0, 0x5

    invoke-virtual {v8, v4, v0}, Lapp/flux/phone/Main;->gap(Landroid/widget/LinearLayout;I)V

    goto :goto_7

    :cond_7
    const/4 v0, 0x5

    .line 3977
    :goto_7
    add-int/lit8 v10, v10, 0x1

    move v3, v0

    move-object/from16 v19, v6

    move-object/from16 v20, v15

    const/4 v0, 0x6

    const/4 v6, 0x0

    const/16 v7, 0x28

    const/4 v13, -0x1

    const/4 v15, 0x4

    goto :goto_4

    .line 3963
    :cond_8
    move-object/from16 v16, v4

    move-object/from16 v6, v19

    move-object/from16 v15, v20

    const/16 v1, 0x8

    const/16 v7, 0xc

    const/4 v13, 0x1

    const/16 v23, -0x2

    const/16 v24, 0x34

    .line 3964
    if-nez v3, :cond_9

    const-string v0, "Shaped photo"

    goto :goto_8

    :cond_9
    const-string v0, "Full cover"

    :goto_8
    iget v4, v8, Lapp/flux/phone/Main;->FG:I

    const/16 v10, 0xf

    invoke-virtual {v8, v0, v10, v4}, Lapp/flux/phone/Main;->txt(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v0

    const/16 v4, 0x32

    const/4 v10, 0x0

    invoke-virtual {v8, v2, v0, v10, v4}, Lapp/flux/phone/Main;->put(Landroid/widget/LinearLayout;Landroid/view/View;II)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    aput-object v0, v11, v3

    .line 3965
    nop

    .line 3966
    aget-object v0, v11, v3

    .line 3967
    new-instance v4, Lapp/flux/phone/Main$$ExternalSyntheticLambda56;

    invoke-direct {v4, v6, v3, v14}, Lapp/flux/phone/Main$$ExternalSyntheticLambda56;-><init>([ZILjava/lang/Runnable;)V

    .line 3965
    invoke-virtual {v8, v0, v4}, Lapp/flux/phone/Main;->click(Landroid/view/View;Ljava/lang/Runnable;)V

    .line 3971
    if-nez v3, :cond_a

    invoke-virtual {v8, v2, v1}, Lapp/flux/phone/Main;->gap(Landroid/widget/LinearLayout;I)V

    .line 3962
    :cond_a
    add-int/lit8 v3, v3, 0x1

    move-object/from16 v19, v6

    move-object/from16 v20, v15

    move-object/from16 v4, v16

    move/from16 v15, v24

    const/4 v0, 0x6

    const/16 v1, 0xa

    const/16 v6, 0xe

    const/16 v7, 0x28

    const/16 v10, 0x12

    const/4 v13, -0x1

    goto/16 :goto_0
.end method

.method indexClips()V
    .locals 5

    .line 1704
    invoke-virtual {p0}, Lapp/flux/phone/Main;->locked()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 1705
    invoke-static {}, Ljava/util/Collections;->emptySet()Ljava/util/Set;

    move-result-object v0

    iput-object v0, p0, Lapp/flux/phone/Main;->recordedNumbers:Ljava/util/Set;

    .line 1706
    return-void

    .line 1708
    :cond_0
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    .line 1709
    iget-object v1, p0, Lapp/flux/phone/Main;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v1}, Landroid/content/SharedPreferences;->getAll()Ljava/util/Map;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_1
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-nez v2, :cond_2

    .line 1712
    iput-object v0, p0, Lapp/flux/phone/Main;->recordedNumbers:Ljava/util/Set;

    .line 1713
    return-void

    .line 1709
    :cond_2
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map$Entry;

    .line 1710
    invoke-interface {v2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    const-string v4, "clipKey."

    invoke-virtual {v3, v4}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_1

    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v3

    instance-of v3, v3, Ljava/lang/String;

    if-eqz v3, :cond_1

    .line 1711
    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-interface {v0, v2}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_0
.end method

.method individual(Lapp/flux/phone/Main$P;)V
    .locals 9

    .line 4761
    new-instance v6, Lapp/flux/phone/Main$Sheet;

    const-string v0, "Caller layout"

    iget-object v1, p1, Lapp/flux/phone/Main$P;->name:Ljava/lang/String;

    invoke-direct {v6, p0, v0, v1}, Lapp/flux/phone/Main$Sheet;-><init>(Lapp/flux/phone/Main;Ljava/lang/String;Ljava/lang/String;)V

    .line 4762
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "layout."

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p1, Lapp/flux/phone/Main$P;->num:Ljava/lang/String;

    invoke-virtual {p0, v1}, Lapp/flux/phone/Main;->phoneKey(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    .line 4763
    new-instance v0, Lapp/flux/phone/Main$$ExternalSyntheticLambda146;

    invoke-direct {v0, p0, p1}, Lapp/flux/phone/Main$$ExternalSyntheticLambda146;-><init>(Lapp/flux/phone/Main;Lapp/flux/phone/Main$P;)V

    const v1, 0xe0b0

    const-string v2, "Preferred SIM"

    invoke-virtual {v6, v1, v2, v0}, Lapp/flux/phone/Main$Sheet;->item(ILjava/lang/String;Ljava/lang/Runnable;)V

    .line 4764
    nop

    .line 4765
    nop

    .line 4766
    nop

    .line 4767
    new-instance v0, Lapp/flux/phone/Main$$ExternalSyntheticLambda147;

    invoke-direct {v0, p0, p1}, Lapp/flux/phone/Main$$ExternalSyntheticLambda147;-><init>(Lapp/flux/phone/Main;Lapp/flux/phone/Main$P;)V

    .line 4764
    const v1, 0xe0c9

    const-string v2, "Personal quick reply"

    invoke-virtual {v6, v1, v2, v0}, Lapp/flux/phone/Main$Sheet;->item(ILjava/lang/String;Ljava/lang/Runnable;)V

    .line 4768
    new-instance v0, Lapp/flux/phone/Main$$ExternalSyntheticLambda148;

    invoke-direct {v0, p0, p1}, Lapp/flux/phone/Main$$ExternalSyntheticLambda148;-><init>(Lapp/flux/phone/Main;Lapp/flux/phone/Main$P;)V

    const v1, 0xe061

    const-string v2, "Recording consent"

    invoke-virtual {v6, v1, v2, v0}, Lapp/flux/phone/Main$Sheet;->item(ILjava/lang/String;Ljava/lang/Runnable;)V

    .line 4769
    nop

    .line 4770
    nop

    .line 4771
    nop

    .line 4772
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "faceMode."

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p1, Lapp/flux/phone/Main$P;->num:Ljava/lang/String;

    invoke-virtual {p0, v1}, Lapp/flux/phone/Main;->phoneKey(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 4773
    nop

    .line 4774
    nop

    .line 4775
    nop

    .line 4776
    const-string v0, "Shaped photo"

    const-string v1, "Follow global layout"

    const-string v8, "Full cover"

    filled-new-array {v1, v8, v0}, [Ljava/lang/String;

    move-result-object v5

    .line 4769
    const-string v2, "Incoming picture"

    const/4 v4, 0x0

    move-object v0, p0

    move-object v1, v6

    invoke-virtual/range {v0 .. v5}, Lapp/flux/phone/Main;->choice(Lapp/flux/phone/Main$Sheet;Ljava/lang/String;Ljava/lang/String;I[Ljava/lang/String;)V

    .line 4777
    nop

    .line 4778
    nop

    .line 4779
    nop

    .line 4780
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "during."

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p1, Lapp/flux/phone/Main$P;->num:Ljava/lang/String;

    invoke-virtual {p0, v1}, Lapp/flux/phone/Main;->phoneKey(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 4781
    nop

    .line 4782
    nop

    .line 4783
    nop

    .line 4784
    nop

    .line 4785
    const-string v0, "Blur with avatar"

    const-string v1, "Follow call screen"

    const-string v2, "Plain with avatar"

    filled-new-array {v1, v8, v2, v0}, [Ljava/lang/String;

    move-result-object v5

    .line 4777
    const-string v2, "During calls"

    move-object v0, p0

    move-object v1, v6

    invoke-virtual/range {v0 .. v5}, Lapp/flux/phone/Main;->choice(Lapp/flux/phone/Main$Sheet;Ljava/lang/String;Ljava/lang/String;I[Ljava/lang/String;)V

    .line 4786
    iget-object v0, v6, Lapp/flux/phone/Main$Sheet;->body:Landroid/widget/LinearLayout;

    const/16 v1, 0x10

    iget v2, p0, Lapp/flux/phone/Main;->FG:I

    const-string v3, "Answer gesture"

    invoke-virtual {p0, v3, v1, v2}, Lapp/flux/phone/Main;->left(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v1

    const/16 v2, 0x2c

    const/4 v3, -0x1

    invoke-virtual {p0, v0, v1, v3, v2}, Lapp/flux/phone/Main;->put(Landroid/widget/LinearLayout;Landroid/view/View;II)Landroid/view/View;

    .line 4787
    new-instance v0, Lapp/flux/phone/Main$$ExternalSyntheticLambda149;

    invoke-direct {v0, p0, v7}, Lapp/flux/phone/Main$$ExternalSyntheticLambda149;-><init>(Lapp/flux/phone/Main;Ljava/lang/String;)V

    const v1, 0xe5d5

    const-string v2, "Use global gesture"

    invoke-virtual {v6, v1, v2, v0}, Lapp/flux/phone/Main$Sheet;->item(ILjava/lang/String;Ljava/lang/Runnable;)V

    .line 4788
    const/4 v0, 0x0

    :goto_0
    const/4 v1, 0x4

    if-lt v0, v1, :cond_0

    .line 4798
    new-instance v0, Lapp/flux/phone/Main$$ExternalSyntheticLambda151;

    invoke-direct {v0, p0, p1}, Lapp/flux/phone/Main$$ExternalSyntheticLambda151;-><init>(Lapp/flux/phone/Main;Lapp/flux/phone/Main$P;)V

    const p1, 0xe037

    const-string v1, "Simulate this caller"

    invoke-virtual {v6, p1, v1, v0}, Lapp/flux/phone/Main$Sheet;->item(ILjava/lang/String;Ljava/lang/Runnable;)V

    .line 4799
    invoke-virtual {v6}, Lapp/flux/phone/Main$Sheet;->show()V

    .line 4800
    return-void

    .line 4789
    :cond_0
    nop

    .line 4790
    nop

    .line 4791
    iget-object v1, p0, Lapp/flux/phone/Main;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v1, v7, v3}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v1

    if-ne v1, v0, :cond_1

    const v1, 0xe5ca

    goto :goto_1

    :cond_1
    const v1, 0xe61d

    .line 4792
    :goto_1
    sget-object v2, Lapp/flux/phone/Ring;->names:[Ljava/lang/String;

    aget-object v2, v2, v0

    .line 4793
    new-instance v4, Lapp/flux/phone/Main$$ExternalSyntheticLambda150;

    invoke-direct {v4, p0, v7, v0, p1}, Lapp/flux/phone/Main$$ExternalSyntheticLambda150;-><init>(Lapp/flux/phone/Main;Ljava/lang/String;ILapp/flux/phone/Main$P;)V

    .line 4790
    invoke-virtual {v6, v1, v2, v4}, Lapp/flux/phone/Main$Sheet;->item(ILjava/lang/String;Ljava/lang/Runnable;)V

    .line 4788
    add-int/lit8 v0, v0, 0x1

    goto :goto_0
.end method

.method insetBottom(I)I
    .locals 2

    .line 321
    iget-boolean v0, p0, Lapp/flux/phone/Main;->floating:Z

    if-eqz v0, :cond_2

    iget-object v0, p0, Lapp/flux/phone/Main;->contentFrame:Landroid/widget/FrameLayout;

    if-nez v0, :cond_0

    goto :goto_0

    .line 322
    :cond_0
    iget v0, p0, Lapp/flux/phone/Main;->systemBottom:I

    if-eq v0, p1, :cond_1

    .line 323
    iput p1, p0, Lapp/flux/phone/Main;->systemBottom:I

    .line 324
    iget-object v0, p0, Lapp/flux/phone/Main;->nav:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Landroid/widget/FrameLayout$LayoutParams;

    const/high16 v1, 0x41200000    # 10.0f

    invoke-virtual {p0, v1}, Lapp/flux/phone/Main;->d(F)I

    move-result v1

    add-int/2addr v1, p1

    iput v1, v0, Landroid/widget/FrameLayout$LayoutParams;->bottomMargin:I

    .line 325
    iget-object v0, p0, Lapp/flux/phone/Main;->floatRow:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Landroid/widget/FrameLayout$LayoutParams;

    const/high16 v1, 0x42a80000    # 84.0f

    invoke-virtual {p0, v1}, Lapp/flux/phone/Main;->d(F)I

    move-result v1

    add-int/2addr p1, v1

    iput p1, v0, Landroid/widget/FrameLayout$LayoutParams;->bottomMargin:I

    .line 326
    invoke-virtual {p0}, Lapp/flux/phone/Main;->updatePadding()V

    .line 327
    iget-object p1, p0, Lapp/flux/phone/Main;->contentFrame:Landroid/widget/FrameLayout;

    invoke-virtual {p1}, Landroid/widget/FrameLayout;->requestLayout()V

    .line 329
    :cond_1
    const/4 p1, 0x0

    return p1

    .line 321
    :cond_2
    :goto_0
    return p1
.end method

.method interactions()V
    .locals 6

    .line 1596
    new-instance v0, Lapp/flux/phone/Main$Sheet;

    const-string v1, "Gestures and feedback"

    const-string v2, "Swipe right to call, left to message"

    invoke-direct {v0, p0, v1, v2}, Lapp/flux/phone/Main$Sheet;-><init>(Lapp/flux/phone/Main;Ljava/lang/String;Ljava/lang/String;)V

    .line 1597
    const-string v1, "Swipe contact rows"

    const v2, 0xe155

    const-string v3, "swipe"

    invoke-virtual {v0, v3, v1, v2}, Lapp/flux/phone/Main$Sheet;->toggle(Ljava/lang/String;Ljava/lang/String;I)V

    .line 1598
    new-instance v1, Lapp/flux/phone/Main$$ExternalSyntheticLambda43;

    invoke-direct {v1, p0}, Lapp/flux/phone/Main$$ExternalSyntheticLambda43;-><init>(Lapp/flux/phone/Main;)V

    const v2, 0xe61d

    const-string v3, "Incoming call layout"

    invoke-virtual {v0, v2, v3, v1}, Lapp/flux/phone/Main$Sheet;->item(ILjava/lang/String;Ljava/lang/Runnable;)V

    .line 1599
    const-string v1, "T9 suggestions"

    const v2, 0xe0bc

    const-string v3, "t9"

    invoke-virtual {v0, v3, v1, v2}, Lapp/flux/phone/Main$Sheet;->toggle(Ljava/lang/String;Ljava/lang/String;I)V

    .line 1601
    iget-object v1, v0, Lapp/flux/phone/Main$Sheet;->body:Landroid/widget/LinearLayout;

    const/16 v2, 0xa

    invoke-virtual {p0, v1, v2}, Lapp/flux/phone/Main;->gap(Landroid/widget/LinearLayout;I)V

    .line 1602
    iget-object v1, v0, Lapp/flux/phone/Main$Sheet;->body:Landroid/widget/LinearLayout;

    const/16 v2, 0x12

    iget v3, p0, Lapp/flux/phone/Main;->FG:I

    const-string v4, "Touch feedback"

    invoke-virtual {p0, v4, v2, v3}, Lapp/flux/phone/Main;->left(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v2

    const/4 v3, -0x1

    const/16 v4, 0x28

    invoke-virtual {p0, v1, v2, v3, v4}, Lapp/flux/phone/Main;->put(Landroid/widget/LinearLayout;Landroid/view/View;II)Landroid/view/View;

    .line 1603
    const-string v1, "Light"

    const-string v2, "Firm"

    const-string v3, "Off"

    filled-new-array {v3, v1, v2}, [Ljava/lang/String;

    move-result-object v1

    .line 1604
    const/4 v2, 0x0

    :goto_0
    const/4 v3, 0x3

    if-lt v2, v3, :cond_0

    .line 1614
    invoke-virtual {v0}, Lapp/flux/phone/Main$Sheet;->show()V

    .line 1615
    return-void

    .line 1605
    :cond_0
    nop

    .line 1606
    nop

    .line 1607
    iget-object v3, p0, Lapp/flux/phone/Main;->prefs:Landroid/content/SharedPreferences;

    const-string v4, "buzz"

    const/4 v5, 0x1

    invoke-interface {v3, v4, v5}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v3

    if-ne v3, v2, :cond_1

    const v3, 0xe5ca

    goto :goto_1

    :cond_1
    const v3, 0xe62d

    .line 1608
    :goto_1
    aget-object v4, v1, v2

    .line 1609
    new-instance v5, Lapp/flux/phone/Main$$ExternalSyntheticLambda44;

    invoke-direct {v5, p0, v2}, Lapp/flux/phone/Main$$ExternalSyntheticLambda44;-><init>(Lapp/flux/phone/Main;I)V

    .line 1606
    invoke-virtual {v0, v3, v4, v5}, Lapp/flux/phone/Main$Sheet;->item(ILjava/lang/String;Ljava/lang/Runnable;)V

    .line 1604
    add-int/lit8 v2, v2, 0x1

    goto :goto_0
.end method

.method keypad(Ljava/lang/String;)V
    .locals 10

    .line 3611
    iget-object v0, p0, Lapp/flux/phone/Main;->padDialog:Landroid/app/Dialog;

    instance-of v0, v0, Lapp/flux/phone/Main$PadWindow;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lapp/flux/phone/Main;->padDialog:Landroid/app/Dialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->isShowing()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 3612
    iget-object v0, p0, Lapp/flux/phone/Main;->padDialog:Landroid/app/Dialog;

    check-cast v0, Lapp/flux/phone/Main$PadWindow;

    invoke-virtual {v0}, Lapp/flux/phone/Main$PadWindow;->finishClose()V

    .line 3613
    :cond_0
    invoke-virtual {p0}, Lapp/flux/phone/Main;->hide()V

    .line 3614
    new-instance v0, Lapp/flux/phone/Main$PadWindow;

    invoke-direct {v0, p0}, Lapp/flux/phone/Main$PadWindow;-><init>(Lapp/flux/phone/Main;)V

    .line 3615
    iput-object v0, p0, Lapp/flux/phone/Main;->padDialog:Landroid/app/Dialog;

    .line 3616
    nop

    .line 3617
    new-instance v1, Lapp/flux/phone/Main$$ExternalSyntheticLambda113;

    invoke-direct {v1, p0, v0}, Lapp/flux/phone/Main$$ExternalSyntheticLambda113;-><init>(Lapp/flux/phone/Main;Lapp/flux/phone/Main$PadWindow;)V

    .line 3616
    invoke-virtual {v0, v1}, Lapp/flux/phone/Main$PadWindow;->setOnDismissListener(Landroid/content/DialogInterface$OnDismissListener;)V

    .line 3624
    invoke-virtual {p0}, Lapp/flux/phone/Main;->col()Landroid/widget/LinearLayout;

    move-result-object v1

    .line 3625
    invoke-virtual {p0, v1}, Lapp/flux/phone/Main;->sheetSurface(Landroid/view/View;)V

    .line 3626
    const/16 v2, 0x10

    const/16 v3, 0xe

    invoke-virtual {p0, v1, v2, v3}, Lapp/flux/phone/Main;->pad(Landroid/view/View;II)V

    .line 3627
    new-instance v2, Landroid/view/View;

    invoke-direct {v2, p0}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    const/16 v3, 0x26

    const/4 v4, 0x4

    invoke-virtual {p0, v1, v2, v3, v4}, Lapp/flux/phone/Main;->put(Landroid/widget/LinearLayout;Landroid/view/View;II)Landroid/view/View;

    move-result-object v2

    .line 3628
    iget v3, p0, Lapp/flux/phone/Main;->DIM:I

    const/16 v4, 0x8

    invoke-virtual {p0, v2, v3, v4}, Lapp/flux/phone/Main;->bg(Landroid/view/View;II)V

    .line 3629
    const/4 v2, 0x6

    invoke-virtual {p0, v1, v2}, Lapp/flux/phone/Main;->gap(Landroid/widget/LinearLayout;I)V

    .line 3630
    invoke-virtual {p0}, Lapp/flux/phone/Main;->col()Landroid/widget/LinearLayout;

    move-result-object v2

    const/4 v3, -0x2

    const/4 v4, -0x1

    invoke-virtual {p0, v1, v2, v4, v3}, Lapp/flux/phone/Main;->put(Landroid/widget/LinearLayout;Landroid/view/View;II)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/LinearLayout;

    iput-object v2, p0, Lapp/flux/phone/Main;->suggestions:Landroid/widget/LinearLayout;

    .line 3631
    invoke-virtual {p0}, Lapp/flux/phone/Main;->row()Landroid/widget/LinearLayout;

    move-result-object v2

    const/16 v3, 0x3e

    invoke-virtual {p0, v1, v2, v4, v3}, Lapp/flux/phone/Main;->put(Landroid/widget/LinearLayout;Landroid/view/View;II)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/LinearLayout;

    .line 3632
    new-instance v5, Landroid/widget/EditText;

    invoke-direct {v5, p0}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    const/4 v6, 0x0

    invoke-virtual {p0, v2, v5, v6, v4}, Lapp/flux/phone/Main;->put(Landroid/widget/LinearLayout;Landroid/view/View;II)Landroid/view/View;

    move-result-object v5

    check-cast v5, Landroid/widget/EditText;

    .line 3633
    const/4 v7, 0x3

    invoke-virtual {v5, v7}, Landroid/widget/EditText;->setInputType(I)V

    .line 3634
    invoke-virtual {v5, v7}, Landroid/widget/EditText;->setTextDirection(I)V

    .line 3635
    invoke-virtual {v5, v6}, Landroid/widget/EditText;->setShowSoftInputOnFocus(Z)V

    .line 3636
    const/16 v6, 0x11

    invoke-virtual {v5, v6}, Landroid/widget/EditText;->setGravity(I)V

    .line 3637
    const/high16 v6, 0x41d80000    # 27.0f

    invoke-virtual {v5, v6}, Landroid/widget/EditText;->setTextSize(F)V

    .line 3638
    invoke-virtual {v5}, Landroid/widget/EditText;->setSingleLine()V

    .line 3639
    const/4 v6, 0x0

    invoke-virtual {v5, v6}, Landroid/widget/EditText;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 3640
    iput-object v5, p0, Lapp/flux/phone/Main;->keypadNumber:Landroid/widget/EditText;

    .line 3641
    new-instance v6, Lapp/flux/phone/Main$$ExternalSyntheticLambda114;

    invoke-direct {v6, p0}, Lapp/flux/phone/Main$$ExternalSyntheticLambda114;-><init>(Lapp/flux/phone/Main;)V

    invoke-virtual {p0, v5, v6}, Lapp/flux/phone/Main;->watch(Landroid/widget/EditText;Ljava/lang/Runnable;)V

    .line 3642
    invoke-virtual {v5, p1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 3643
    invoke-virtual {v5}, Landroid/widget/EditText;->length()I

    move-result p1

    invoke-virtual {v5, p1}, Landroid/widget/EditText;->setSelection(I)V

    .line 3645
    nop

    .line 3646
    nop

    .line 3647
    nop

    .line 3648
    nop

    .line 3649
    nop

    .line 3650
    iget p1, p0, Lapp/flux/phone/Main;->FG:I

    .line 3651
    new-instance v6, Lapp/flux/phone/Main$$ExternalSyntheticLambda115;

    invoke-direct {v6, p0, v5}, Lapp/flux/phone/Main$$ExternalSyntheticLambda115;-><init>(Lapp/flux/phone/Main;Landroid/widget/EditText;)V

    .line 3647
    const v7, 0xe14a

    const-string v8, "Delete"

    invoke-virtual {p0, v7, v8, p1, v6}, Lapp/flux/phone/Main;->btn(ILjava/lang/String;ILjava/lang/Runnable;)Landroid/widget/TextView;

    move-result-object p1

    .line 3655
    nop

    .line 3656
    nop

    .line 3645
    const/16 v6, 0x32

    const/16 v7, 0x34

    invoke-virtual {p0, v2, p1, v6, v7}, Lapp/flux/phone/Main;->put(Landroid/widget/LinearLayout;Landroid/view/View;II)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    .line 3644
    nop

    .line 3657
    nop

    .line 3658
    new-instance v2, Lapp/flux/phone/Main$$ExternalSyntheticLambda116;

    invoke-direct {v2, p0, p1, v5}, Lapp/flux/phone/Main$$ExternalSyntheticLambda116;-><init>(Lapp/flux/phone/Main;Landroid/widget/TextView;Landroid/widget/EditText;)V

    .line 3657
    invoke-virtual {p1, v2}, Landroid/widget/TextView;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V

    .line 3664
    nop

    .line 3665
    nop

    .line 3666
    new-instance p1, Lapp/flux/phone/Main$$ExternalSyntheticLambda117;

    invoke-direct {p1, p0, v5}, Lapp/flux/phone/Main$$ExternalSyntheticLambda117;-><init>(Lapp/flux/phone/Main;Landroid/widget/EditText;)V

    .line 3664
    invoke-virtual {p0, v1, p1}, Lapp/flux/phone/Main;->showPad(Landroid/widget/LinearLayout;Ljava/util/function/Consumer;)V

    .line 3673
    invoke-virtual {p0}, Lapp/flux/phone/Main;->row()Landroid/widget/LinearLayout;

    move-result-object p1

    invoke-virtual {p0, v1, p1, v4, v3}, Lapp/flux/phone/Main;->put(Landroid/widget/LinearLayout;Landroid/view/View;II)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/LinearLayout;

    .line 3674
    nop

    .line 3675
    nop

    .line 3676
    iget v2, p0, Lapp/flux/phone/Main;->FG:I

    new-instance v3, Lapp/flux/phone/Main$$ExternalSyntheticLambda118;

    invoke-direct {v3, p0, v5}, Lapp/flux/phone/Main$$ExternalSyntheticLambda118;-><init>(Lapp/flux/phone/Main;Landroid/widget/EditText;)V

    const v6, 0xe7fe

    const-string v7, "Save contact"

    invoke-virtual {p0, v6, v7, v2, v3}, Lapp/flux/phone/Main;->btn(ILjava/lang/String;ILjava/lang/Runnable;)Landroid/widget/TextView;

    move-result-object v2

    .line 3677
    nop

    .line 3678
    nop

    .line 3674
    const/16 v3, 0x3c

    invoke-virtual {p0, p1, v2, v3, v4}, Lapp/flux/phone/Main;->put(Landroid/widget/LinearLayout;Landroid/view/View;II)Landroid/view/View;

    .line 3679
    nop

    .line 3680
    nop

    .line 3681
    nop

    .line 3682
    nop

    .line 3683
    nop

    .line 3684
    iget v2, p0, Lapp/flux/phone/Main;->GREEN:I

    .line 3685
    new-instance v6, Lapp/flux/phone/Main$$ExternalSyntheticLambda119;

    invoke-direct {v6, p0, v5, v0}, Lapp/flux/phone/Main$$ExternalSyntheticLambda119;-><init>(Lapp/flux/phone/Main;Landroid/widget/EditText;Lapp/flux/phone/Main$PadWindow;)V

    .line 3681
    const-string v7, "Call"

    const v8, 0xe0b0

    invoke-virtual {p0, v7, v8, v2, v6}, Lapp/flux/phone/Main;->pill(Ljava/lang/String;IILjava/lang/Runnable;)Landroid/widget/LinearLayout;

    move-result-object v2

    .line 3699
    iget v6, p0, Lapp/flux/phone/Main;->GREEN:I

    .line 3700
    nop

    .line 3679
    const/4 v7, 0x1

    invoke-virtual {p0, p1, v2, v6, v7}, Lapp/flux/phone/Main;->callButton(Landroid/widget/LinearLayout;Landroid/view/View;IZ)V

    .line 3701
    iget v2, p0, Lapp/flux/phone/Main;->FG:I

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v6, Lapp/flux/phone/Main$$ExternalSyntheticLambda120;

    invoke-direct {v6, v0}, Lapp/flux/phone/Main$$ExternalSyntheticLambda120;-><init>(Lapp/flux/phone/Main$PadWindow;)V

    const v8, 0xe5cf

    const-string v9, "Hide keypad"

    invoke-virtual {p0, v8, v9, v2, v6}, Lapp/flux/phone/Main;->btn(ILjava/lang/String;ILjava/lang/Runnable;)Landroid/widget/TextView;

    move-result-object v2

    invoke-virtual {p0, p1, v2, v3, v4}, Lapp/flux/phone/Main;->put(Landroid/widget/LinearLayout;Landroid/view/View;II)Landroid/view/View;

    .line 3702
    invoke-virtual {p1, v7}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object p1

    .line 3703
    nop

    .line 3704
    nop

    .line 3705
    new-instance v2, Lapp/flux/phone/Main$$ExternalSyntheticLambda121;

    invoke-direct {v2, p0, v5, p1}, Lapp/flux/phone/Main$$ExternalSyntheticLambda121;-><init>(Lapp/flux/phone/Main;Landroid/widget/EditText;Landroid/view/View;)V

    .line 3703
    invoke-virtual {p0, v5, v2}, Lapp/flux/phone/Main;->watch(Landroid/widget/EditText;Ljava/lang/Runnable;)V

    .line 3711
    invoke-virtual {v0, v1}, Lapp/flux/phone/Main$PadWindow;->present(Landroid/widget/LinearLayout;)V

    .line 3712
    return-void
.end method

.method synthetic lambda$0$app-flux-phone-Main()V
    .locals 4

    .line 85
    :try_start_0
    invoke-virtual {p0}, Lapp/flux/phone/Main;->myPhoto()Ljava/io/File;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v0

    const/16 v1, 0x200

    if-eqz v0, :cond_0

    .line 86
    invoke-virtual {p0}, Lapp/flux/phone/Main;->myPhoto()Ljava/io/File;

    move-result-object v0

    invoke-static {v0}, Landroid/graphics/ImageDecoder;->createSource(Ljava/io/File;)Landroid/graphics/ImageDecoder$Source;

    move-result-object v0

    invoke-static {v0, v1}, Lapp/flux/phone/Main;->squarePhoto(Landroid/graphics/ImageDecoder$Source;I)Landroid/graphics/Bitmap;

    move-result-object v0

    goto :goto_0

    .line 87
    :cond_0
    iget-object v0, p0, Lapp/flux/phone/Main;->prefs:Landroid/content/SharedPreferences;

    const-string v2, "me.photo"

    invoke-interface {v0, v2}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "android.permission.READ_CONTACTS"

    invoke-virtual {p0, v0}, Lapp/flux/phone/Main;->ok(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 91
    invoke-virtual {p0}, Lapp/flux/phone/Main;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    .line 92
    sget-object v2, Landroid/provider/ContactsContract$Profile;->CONTENT_URI:Landroid/net/Uri;

    const-string v3, "display_photo"

    invoke-static {v2, v3}, Landroid/net/Uri;->withAppendedPath(Landroid/net/Uri;Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v2

    .line 90
    invoke-static {v0, v2}, Landroid/graphics/ImageDecoder;->createSource(Landroid/content/ContentResolver;Landroid/net/Uri;)Landroid/graphics/ImageDecoder$Source;

    move-result-object v0

    .line 93
    nop

    .line 89
    invoke-static {v0, v1}, Lapp/flux/phone/Main;->squarePhoto(Landroid/graphics/ImageDecoder$Source;I)Landroid/graphics/Bitmap;

    move-result-object v0

    .line 88
    nop

    .line 93
    nop

    .line 95
    :goto_0
    nop

    .line 96
    new-instance v1, Lapp/flux/phone/Main$$ExternalSyntheticLambda100;

    invoke-direct {v1, p0, v0}, Lapp/flux/phone/Main$$ExternalSyntheticLambda100;-><init>(Lapp/flux/phone/Main;Landroid/graphics/Bitmap;)V

    .line 95
    invoke-virtual {p0, v1}, Lapp/flux/phone/Main;->runOnUiThread(Ljava/lang/Runnable;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    .line 94
    :cond_1
    return-void

    .line 106
    :catch_0
    move-exception v0

    :goto_1
    nop

    .line 108
    return-void
.end method

.method synthetic lambda$1$app-flux-phone-Main(Landroid/graphics/Bitmap;)V
    .locals 3

    .line 97
    invoke-virtual {p0}, Lapp/flux/phone/Main;->isDestroyed()Z

    move-result v0

    if-nez v0, :cond_0

    iget-boolean v0, p0, Lapp/flux/phone/Main;->changedPhoto:Z

    if-nez v0, :cond_0

    .line 98
    iput-object p1, p0, Lapp/flux/phone/Main;->savedFace:Landroid/graphics/Bitmap;

    .line 99
    invoke-virtual {p0}, Lapp/flux/phone/Main;->updateMe()V

    .line 100
    iget-object v0, p0, Lapp/flux/phone/Main;->profileSheet:Lapp/flux/phone/Main$Sheet;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lapp/flux/phone/Main;->profileSheet:Lapp/flux/phone/Main$Sheet;

    invoke-virtual {v0}, Lapp/flux/phone/Main$Sheet;->isShowing()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 101
    iput-object p1, p0, Lapp/flux/phone/Main;->draftFace:Landroid/graphics/Bitmap;

    .line 102
    iget-object v0, p0, Lapp/flux/phone/Main;->preview:Landroid/widget/FrameLayout;

    const/16 v1, 0x54

    const-string v2, ""

    invoke-virtual {p0, v0, v1, v2, p1}, Lapp/flux/phone/Main;->paintMe(Landroid/widget/FrameLayout;ILjava/lang/String;Landroid/graphics/Bitmap;)V

    .line 105
    :cond_0
    return-void
.end method

.method synthetic lambda$10$app-flux-phone-Main(Lapp/flux/phone/Main$Sheet;Landroid/graphics/Bitmap;)V
    .locals 2

    .line 258
    iget-object v0, p0, Lapp/flux/phone/Main;->profileSheet:Lapp/flux/phone/Main$Sheet;

    if-ne p1, v0, :cond_0

    invoke-virtual {p1}, Lapp/flux/phone/Main$Sheet;->isShowing()Z

    move-result p1

    if-eqz p1, :cond_0

    .line 259
    iput-object p2, p0, Lapp/flux/phone/Main;->draftFace:Landroid/graphics/Bitmap;

    .line 260
    const/4 p1, 0x1

    iput-boolean p1, p0, Lapp/flux/phone/Main;->changedPhoto:Z

    .line 261
    iget-object p1, p0, Lapp/flux/phone/Main;->preview:Landroid/widget/FrameLayout;

    const/16 v0, 0x54

    const-string v1, ""

    invoke-virtual {p0, p1, v0, v1, p2}, Lapp/flux/phone/Main;->paintMe(Landroid/widget/FrameLayout;ILjava/lang/String;Landroid/graphics/Bitmap;)V

    .line 263
    :cond_0
    return-void
.end method

.method synthetic lambda$101$app-flux-phone-Main(ZLjava/lang/String;)V
    .locals 0

    .line 3047
    if-eqz p1, :cond_0

    new-instance p1, Landroid/content/Intent;

    const-string p2, "android.settings.MANAGE_DEFAULT_APPS_SETTINGS"

    invoke-direct {p1, p2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Lapp/flux/phone/Main;->open(Landroid/content/Intent;)V

    goto :goto_0

    .line 3048
    :cond_0
    iget-object p1, p0, Lapp/flux/phone/Main;->roles:Landroid/app/role/RoleManager;

    invoke-virtual {p1, p2}, Landroid/app/role/RoleManager;->isRoleAvailable(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_1

    .line 3049
    iget-object p1, p0, Lapp/flux/phone/Main;->roles:Landroid/app/role/RoleManager;

    invoke-virtual {p1, p2}, Landroid/app/role/RoleManager;->createRequestRoleIntent(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object p1

    const/16 p2, 0xe6

    invoke-virtual {p0, p1, p2}, Lapp/flux/phone/Main;->startActivityForResult(Landroid/content/Intent;I)V

    goto :goto_0

    .line 3050
    :cond_1
    const-string p1, "Unavailable on this device"

    invoke-virtual {p0, p1}, Lapp/flux/phone/Main;->toast(Ljava/lang/String;)V

    .line 3051
    :goto_0
    return-void
.end method

.method synthetic lambda$102$app-flux-phone-Main()V
    .locals 4

    .line 3061
    const-string v0, ""

    const/4 v1, 0x0

    const-string v2, "prefix"

    const-string v3, "Comma-separated prefixes"

    invoke-virtual {p0, v2, v3, v0, v1}, Lapp/flux/phone/Main;->editValue(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)V

    return-void
.end method

.method synthetic lambda$103$app-flux-phone-Main(Landroid/content/DialogInterface;I)V
    .locals 0

    .line 3079
    sget-object p1, Lapp/flux/phone/Main;->pool:Ljava/util/concurrent/ExecutorService;

    .line 3080
    new-instance p2, Lapp/flux/phone/Main$$ExternalSyntheticLambda213;

    invoke-direct {p2, p0}, Lapp/flux/phone/Main$$ExternalSyntheticLambda213;-><init>(Lapp/flux/phone/Main;)V

    .line 3079
    invoke-interface {p1, p2}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 3114
    return-void
.end method

.method synthetic lambda$104$app-flux-phone-Main()V
    .locals 4

    .line 3081
    nop

    .line 3084
    :try_start_0
    new-instance v0, Ljava/lang/ProcessBuilder;

    .line 3085
    const-string v1, "su"

    const-string v2, "-c"

    const-string v3, "cat /data/adb/modules/fluxphone_capture/module.prop"

    .line 3084
    filled-new-array {v1, v2, v3}, [Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/ProcessBuilder;-><init>([Ljava/lang/String;)V

    .line 3083
    nop

    .line 3086
    invoke-virtual {v0}, Ljava/lang/ProcessBuilder;->start()Ljava/lang/Process;

    move-result-object v0

    .line 3087
    sget-object v1, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    const-wide/16 v2, 0x18

    invoke-virtual {v0, v2, v3, v1}, Ljava/lang/Process;->waitFor(JLjava/util/concurrent/TimeUnit;)Z

    move-result v1

    if-eqz v1, :cond_5

    .line 3088
    invoke-virtual {v0}, Ljava/lang/Process;->exitValue()I

    move-result v1

    if-nez v1, :cond_5

    .line 3089
    new-instance v1, Ljava/util/Properties;

    invoke-direct {v1}, Ljava/util/Properties;-><init>()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 3090
    const/4 v2, 0x0

    :try_start_1
    invoke-virtual {v0}, Ljava/lang/Process;->getInputStream()Ljava/io/InputStream;

    move-result-object v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 3091
    :try_start_2
    invoke-virtual {v1, v0}, Ljava/util/Properties;->load(Ljava/io/InputStream;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 3092
    if-eqz v0, :cond_0

    :try_start_3
    invoke-virtual {v0}, Ljava/io/InputStream;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .line 3093
    :cond_0
    :try_start_4
    const-string v0, "fluxphone_capture"

    const-string v2, "id"

    invoke-virtual {v1, v2}, Ljava/util/Properties;->getProperty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_6

    .line 3095
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "Flux Phone audio module "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 3096
    const-string v2, "version"

    const-string v3, "unknown"

    invoke-virtual {v1, v2, v3}, Ljava/util/Properties;->getProperty(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 3097
    const-string v1, "  \u00b7  "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 3098
    const-string v1, "android.permission.CAPTURE_AUDIO_OUTPUT"

    invoke-virtual {p0, v1}, Lapp/flux/phone/Main;->ok(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 3099
    const-string v1, "Permission granted"

    goto :goto_0

    .line 3100
    :cond_1
    const-string v1, "Permission missing"

    .line 3098
    :goto_0
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 3095
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_0

    .line 3094
    nop

    .line 3101
    goto :goto_2

    .line 3092
    :catchall_0
    move-exception v2

    if-eqz v0, :cond_2

    :try_start_5
    invoke-virtual {v0}, Ljava/io/InputStream;->close()V

    :cond_2
    throw v2
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    :catchall_1
    move-exception v0

    if-eqz v2, :cond_4

    if-eq v2, v0, :cond_3

    :try_start_6
    invoke-virtual {v2, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_3
    move-object v0, v2

    :cond_4
    throw v0

    .line 3101
    :cond_5
    invoke-virtual {v0}, Ljava/lang/Process;->destroy()V
    :try_end_6
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_6} :catch_0

    goto :goto_1

    .line 3102
    :catch_0
    move-exception v0

    :goto_1
    nop

    .line 3104
    :cond_6
    const-string v0, "Module metadata unavailable"

    :goto_2
    nop

    .line 3105
    nop

    .line 3106
    new-instance v1, Lapp/flux/phone/Main$$ExternalSyntheticLambda230;

    invoke-direct {v1, p0, v0}, Lapp/flux/phone/Main$$ExternalSyntheticLambda230;-><init>(Lapp/flux/phone/Main;Ljava/lang/String;)V

    .line 3105
    invoke-virtual {p0, v1}, Lapp/flux/phone/Main;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 3114
    return-void
.end method

.method synthetic lambda$105$app-flux-phone-Main(Ljava/lang/String;)V
    .locals 2

    .line 3107
    invoke-virtual {p0}, Lapp/flux/phone/Main;->isDestroyed()Z

    move-result v0

    if-nez v0, :cond_0

    invoke-virtual {p0}, Lapp/flux/phone/Main;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_0

    .line 3108
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 3109
    const-string v1, "Installed module"

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 3110
    invoke-virtual {v0, p1}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 3111
    const-string v0, "Done"

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 3112
    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    .line 3113
    :cond_0
    return-void
.end method

.method synthetic lambda$108$app-flux-phone-Main()V
    .locals 2

    .line 3202
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.settings.NETWORK_OPERATOR_SETTINGS"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Lapp/flux/phone/Main;->open(Landroid/content/Intent;)V

    return-void
.end method

.method synthetic lambda$109$app-flux-phone-Main()V
    .locals 3

    .line 3207
    nop

    .line 3208
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.settings.APP_NOTIFICATION_SETTINGS"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 3209
    const-string v1, "android.provider.extra.APP_PACKAGE"

    invoke-virtual {p0}, Lapp/flux/phone/Main;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    .line 3207
    invoke-virtual {p0, v0}, Lapp/flux/phone/Main;->open(Landroid/content/Intent;)V

    .line 3209
    return-void
.end method

.method synthetic lambda$11$app-flux-phone-Main()V
    .locals 1

    .line 265
    const-string v0, "Could not open image"

    invoke-virtual {p0, v0}, Lapp/flux/phone/Main;->toast(Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$110$app-flux-phone-Main(Ljava/lang/String;)V
    .locals 1

    .line 3219
    iget-object v0, p0, Lapp/flux/phone/Main;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0, p1}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method

.method synthetic lambda$111$app-flux-phone-Main(Ljava/lang/String;Landroid/telecom/PhoneAccountHandle;)V
    .locals 3

    .line 3228
    iget-object v0, p0, Lapp/flux/phone/Main;->prefs:Landroid/content/SharedPreferences;

    .line 3229
    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    .line 3230
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Landroid/telecom/PhoneAccountHandle;->getComponentName()Landroid/content/ComponentName;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/ComponentName;->flattenToString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v2, "/"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {p2}, Landroid/telecom/PhoneAccountHandle;->getId()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-interface {v0, p1, p2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    .line 3231
    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method

.method synthetic lambda$112$app-flux-phone-Main(Ljava/util/Collection;Landroid/content/DialogInterface;I)V
    .locals 0

    .line 3295
    sget-object p2, Lapp/flux/phone/Main;->pool:Ljava/util/concurrent/ExecutorService;

    .line 3296
    new-instance p3, Lapp/flux/phone/Main$$ExternalSyntheticLambda189;

    invoke-direct {p3, p0, p1}, Lapp/flux/phone/Main$$ExternalSyntheticLambda189;-><init>(Lapp/flux/phone/Main;Ljava/util/Collection;)V

    .line 3295
    invoke-interface {p2, p3}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 3330
    return-void
.end method

.method synthetic lambda$113$app-flux-phone-Main(Ljava/util/Collection;)V
    .locals 12

    .line 3298
    :try_start_0
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 3299
    invoke-interface {p1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_0
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    const/4 v3, 0x0

    if-nez v2, :cond_3

    .line 3310
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    invoke-interface {p1}, Ljava/util/Collection;->size()I

    move-result p1

    if-ne v1, p1, :cond_2

    .line 3311
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    .line 3312
    const/4 v1, 0x1

    move v2, v1

    :goto_1
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v4

    if-lt v2, v4, :cond_1

    .line 3321
    invoke-virtual {p0}, Lapp/flux/phone/Main;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    const-string v1, "com.android.contacts"

    invoke-virtual {v0, v1, p1}, Landroid/content/ContentResolver;->applyBatch(Ljava/lang/String;Ljava/util/ArrayList;)[Landroid/content/ContentProviderResult;

    .line 3322
    nop

    .line 3323
    new-instance p1, Lapp/flux/phone/Main$$ExternalSyntheticLambda167;

    invoke-direct {p1, p0}, Lapp/flux/phone/Main$$ExternalSyntheticLambda167;-><init>(Lapp/flux/phone/Main;)V

    .line 3322
    invoke-virtual {p0, p1}, Lapp/flux/phone/Main;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 3327
    goto/16 :goto_3

    .line 3313
    :cond_1
    nop

    .line 3314
    sget-object v4, Landroid/provider/ContactsContract$AggregationExceptions;->CONTENT_URI:Landroid/net/Uri;

    invoke-static {v4}, Landroid/content/ContentProviderOperation;->newUpdate(Landroid/net/Uri;)Landroid/content/ContentProviderOperation$Builder;

    move-result-object v4

    .line 3316
    const-string v5, "type"

    .line 3317
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    .line 3315
    invoke-virtual {v4, v5, v6}, Landroid/content/ContentProviderOperation$Builder;->withValue(Ljava/lang/String;Ljava/lang/Object;)Landroid/content/ContentProviderOperation$Builder;

    move-result-object v4

    .line 3318
    const-string v5, "raw_contact_id1"

    invoke-interface {v0, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    invoke-virtual {v4, v5, v6}, Landroid/content/ContentProviderOperation$Builder;->withValue(Ljava/lang/String;Ljava/lang/Object;)Landroid/content/ContentProviderOperation$Builder;

    move-result-object v4

    .line 3319
    const-string v5, "raw_contact_id2"

    invoke-interface {v0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    invoke-virtual {v4, v5, v6}, Landroid/content/ContentProviderOperation$Builder;->withValue(Ljava/lang/String;Ljava/lang/Object;)Landroid/content/ContentProviderOperation$Builder;

    move-result-object v4

    .line 3320
    invoke-virtual {v4}, Landroid/content/ContentProviderOperation$Builder;->build()Landroid/content/ContentProviderOperation;

    move-result-object v4

    .line 3313
    invoke-virtual {p1, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 3312
    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    .line 3310
    :cond_2
    new-instance p1, Ljava/lang/Exception;

    invoke-direct {p1}, Ljava/lang/Exception;-><init>()V

    throw p1

    .line 3299
    :cond_3
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lapp/flux/phone/Main$P;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 3300
    nop

    .line 3301
    const/4 v4, 0x0

    :try_start_1
    invoke-virtual {p0}, Lapp/flux/phone/Main;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v5

    .line 3303
    sget-object v6, Landroid/provider/ContactsContract$RawContacts;->CONTENT_URI:Landroid/net/Uri;

    .line 3304
    const-string v7, "_id"

    filled-new-array {v7}, [Ljava/lang/String;

    move-result-object v7

    .line 3305
    const-string v8, "contact_id=? AND deleted=0"

    .line 3306
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    iget-wide v10, v2, Lapp/flux/phone/Main$P;->id:J

    invoke-virtual {v9, v10, v11}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    filled-new-array {v2}, [Ljava/lang/String;

    move-result-object v9

    .line 3307
    nop

    .line 3302
    const/4 v10, 0x0

    invoke-virtual/range {v5 .. v10}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 3300
    nop

    .line 3308
    if-eqz v2, :cond_5

    :try_start_2
    invoke-interface {v2}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v5

    if-eqz v5, :cond_5

    invoke-interface {v2, v3}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v5

    invoke-static {v5, v6}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto :goto_2

    .line 3309
    :catchall_0
    move-exception p1

    move-object v4, p1

    if-eqz v2, :cond_4

    :try_start_3
    invoke-interface {v2}, Landroid/database/Cursor;->close()V

    :cond_4
    throw v4

    :cond_5
    :goto_2
    if-eqz v2, :cond_0

    invoke-interface {v2}, Landroid/database/Cursor;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto/16 :goto_0

    :catchall_1
    move-exception p1

    if-eqz v4, :cond_7

    if-eq v4, p1, :cond_6

    :try_start_4
    invoke-virtual {v4, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_6
    move-object p1, v4

    :cond_7
    throw p1
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_0

    .line 3327
    :catch_0
    move-exception p1

    .line 3328
    new-instance p1, Lapp/flux/phone/Main$$ExternalSyntheticLambda168;

    invoke-direct {p1, p0}, Lapp/flux/phone/Main$$ExternalSyntheticLambda168;-><init>(Lapp/flux/phone/Main;)V

    invoke-virtual {p0, p1}, Lapp/flux/phone/Main;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 3330
    :goto_3
    return-void
.end method

.method synthetic lambda$114$app-flux-phone-Main()V
    .locals 1

    .line 3324
    invoke-virtual {p0}, Lapp/flux/phone/Main;->load()V

    .line 3325
    const-string v0, "Contact link requested"

    invoke-virtual {p0, v0}, Lapp/flux/phone/Main;->toast(Ljava/lang/String;)V

    .line 3326
    return-void
.end method

.method synthetic lambda$115$app-flux-phone-Main()V
    .locals 1

    .line 3328
    const-string v0, "Unable to link these contacts"

    invoke-virtual {p0, v0}, Lapp/flux/phone/Main;->toast(Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$12$app-flux-phone-Main(ILapp/flux/phone/Main$Sheet;)V
    .locals 2

    .line 285
    iget-object v0, p0, Lapp/flux/phone/Main;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "shape"

    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 286
    invoke-virtual {p2}, Lapp/flux/phone/Main$Sheet;->dismiss()V

    .line 287
    invoke-virtual {p0}, Lapp/flux/phone/Main;->refresh()V

    .line 288
    invoke-virtual {p0}, Lapp/flux/phone/Main;->fadeList()V

    .line 289
    return-void
.end method

.method synthetic lambda$122$app-flux-phone-Main(Lapp/flux/phone/Main$Sheet;)V
    .locals 0

    .line 3348
    invoke-virtual {p1}, Lapp/flux/phone/Main$Sheet;->dismiss()V

    .line 3349
    iget-object p1, p0, Lapp/flux/phone/Main;->ai:Lapp/flux/phone/FluxAI;

    invoke-virtual {p1}, Lapp/flux/phone/FluxAI;->home()V

    .line 3350
    return-void
.end method

.method synthetic lambda$125$app-flux-phone-Main()V
    .locals 1

    .line 3353
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lapp/flux/phone/Main;->simulate(Lapp/flux/phone/Main$P;)V

    return-void
.end method

.method synthetic lambda$13$app-flux-phone-Main(Landroid/animation/ValueAnimator;)V
    .locals 0

    .line 358
    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->getAnimatedValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Float;

    invoke-virtual {p1}, Ljava/lang/Float;->floatValue()F

    move-result p1

    invoke-virtual {p0, p1}, Lapp/flux/phone/Main;->offsetHeader(F)V

    return-void
.end method

.method synthetic lambda$133$app-flux-phone-Main(Lapp/flux/phone/Main$Sheet;)V
    .locals 0

    .line 3365
    invoke-virtual {p1}, Lapp/flux/phone/Main$Sheet;->dismiss()V

    .line 3366
    invoke-virtual {p0}, Lapp/flux/phone/Main;->connectSettings()V

    .line 3367
    return-void
.end method

.method synthetic lambda$138$app-flux-phone-Main()V
    .locals 1

    .line 3372
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lapp/flux/phone/Main;->speedSettings(Lapp/flux/phone/Main$P;)V

    return-void
.end method

.method synthetic lambda$14$app-flux-phone-Main(Ljava/lang/String;)V
    .locals 0

    .line 387
    invoke-virtual {p0, p1}, Lapp/flux/phone/Main;->voiceResults(Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$140$app-flux-phone-Main()V
    .locals 2

    .line 3378
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.settings.MANAGE_DEFAULT_APPS_SETTINGS"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Lapp/flux/phone/Main;->open(Landroid/content/Intent;)V

    return-void
.end method

.method synthetic lambda$141$app-flux-phone-Main()V
    .locals 3

    .line 3383
    nop

    .line 3384
    new-instance v0, Landroid/content/Intent;

    .line 3385
    nop

    .line 3386
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "package:"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Lapp/flux/phone/Main;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    .line 3384
    const-string v2, "android.settings.APPLICATION_DETAILS_SETTINGS"

    invoke-direct {v0, v2, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    .line 3383
    invoke-virtual {p0, v0}, Lapp/flux/phone/Main;->open(Landroid/content/Intent;)V

    .line 3386
    return-void
.end method

.method synthetic lambda$142$app-flux-phone-Main()V
    .locals 2

    .line 3390
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.telecom.action.SHOW_CALL_SETTINGS"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Lapp/flux/phone/Main;->open(Landroid/content/Intent;)V

    return-void
.end method

.method synthetic lambda$143$app-flux-phone-Main()V
    .locals 1

    .line 3396
    nop

    .line 3397
    :try_start_0
    const-class v0, Landroid/telecom/TelecomManager;

    invoke-virtual {p0, v0}, Lapp/flux/phone/Main;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/telecom/TelecomManager;

    .line 3398
    invoke-virtual {v0}, Landroid/telecom/TelecomManager;->createManageBlockedNumbersIntent()Landroid/content/Intent;

    move-result-object v0

    .line 3396
    invoke-virtual {p0, v0}, Lapp/flux/phone/Main;->open(Landroid/content/Intent;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 3399
    goto :goto_0

    :catch_0
    move-exception v0

    .line 3400
    const-string v0, "Set Flux Phone as your default phone first"

    invoke-virtual {p0, v0}, Lapp/flux/phone/Main;->toast(Ljava/lang/String;)V

    .line 3402
    :goto_0
    return-void
.end method

.method synthetic lambda$144$app-flux-phone-Main(Lapp/flux/phone/Main$PadWindow;Landroid/content/DialogInterface;)V
    .locals 0

    .line 3618
    iget-object p2, p0, Lapp/flux/phone/Main;->padDialog:Landroid/app/Dialog;

    if-ne p2, p1, :cond_0

    .line 3619
    const/4 p1, 0x0

    iput-object p1, p0, Lapp/flux/phone/Main;->padDialog:Landroid/app/Dialog;

    .line 3620
    iput-object p1, p0, Lapp/flux/phone/Main;->keypadNumber:Landroid/widget/EditText;

    .line 3621
    iput-object p1, p0, Lapp/flux/phone/Main;->suggestions:Landroid/widget/LinearLayout;

    .line 3623
    :cond_0
    return-void
.end method

.method synthetic lambda$146$app-flux-phone-Main(Landroid/widget/EditText;)V
    .locals 3

    .line 3652
    new-instance v0, Landroid/view/KeyEvent;

    const/4 v1, 0x0

    const/16 v2, 0x43

    invoke-direct {v0, v1, v2}, Landroid/view/KeyEvent;-><init>(II)V

    invoke-virtual {p1, v0}, Landroid/widget/EditText;->dispatchKeyEvent(Landroid/view/KeyEvent;)Z

    .line 3653
    invoke-virtual {p0, p1}, Lapp/flux/phone/Main;->digitPulse(Landroid/widget/TextView;)V

    .line 3654
    return-void
.end method

.method synthetic lambda$147$app-flux-phone-Main(Landroid/widget/TextView;Landroid/widget/EditText;Landroid/view/View;)Z
    .locals 0

    .line 3659
    invoke-virtual {p0, p1}, Lapp/flux/phone/Main;->bounce(Landroid/view/View;)V

    .line 3660
    const-string p1, ""

    invoke-virtual {p2, p1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 3661
    invoke-virtual {p0, p2}, Lapp/flux/phone/Main;->digitPulse(Landroid/widget/TextView;)V

    .line 3662
    const/4 p1, 0x1

    return p1
.end method

.method synthetic lambda$148$app-flux-phone-Main(Landroid/widget/EditText;Ljava/lang/String;)V
    .locals 5

    .line 3667
    invoke-virtual {p1}, Landroid/widget/EditText;->getSelectionStart()I

    move-result v0

    const/4 v1, 0x0

    invoke-static {v1, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    .line 3668
    invoke-virtual {p1}, Landroid/widget/EditText;->getSelectionEnd()I

    move-result v2

    invoke-static {v1, v2}, Ljava/lang/Math;->max(II)I

    move-result v1

    .line 3669
    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v2

    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result v3

    invoke-static {v0, v1}, Ljava/lang/Math;->max(II)I

    move-result v4

    invoke-interface {v2, v3, v4, p2}, Landroid/text/Editable;->replace(IILjava/lang/CharSequence;)Landroid/text/Editable;

    .line 3670
    invoke-virtual {p1}, Landroid/widget/EditText;->length()I

    move-result p2

    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result v0

    add-int/lit8 v0, v0, 0x1

    invoke-static {p2, v0}, Ljava/lang/Math;->min(II)I

    move-result p2

    invoke-virtual {p1, p2}, Landroid/widget/EditText;->setSelection(I)V

    .line 3671
    invoke-virtual {p0, p1}, Lapp/flux/phone/Main;->digitPulse(Landroid/widget/TextView;)V

    .line 3672
    return-void
.end method

.method synthetic lambda$149$app-flux-phone-Main(Landroid/widget/EditText;)V
    .locals 0

    .line 3676
    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lapp/flux/phone/Main;->create(Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$150$app-flux-phone-Main(Landroid/widget/EditText;Lapp/flux/phone/Main$PadWindow;)V
    .locals 3

    .line 3686
    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    .line 3687
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_2

    .line 3688
    iget-object p2, p0, Lapp/flux/phone/Main;->history:Ljava/util/List;

    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-nez p2, :cond_1

    goto :goto_0

    :cond_1
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lapp/flux/phone/Main$P;

    .line 3689
    iget-object v0, p2, Lapp/flux/phone/Main$P;->app:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    iget v0, p2, Lapp/flux/phone/Main$P;->type:I

    const/4 v2, 0x2

    if-ne v0, v2, :cond_0

    iget-object v0, p2, Lapp/flux/phone/Main$P;->num:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    .line 3690
    iget-object p2, p2, Lapp/flux/phone/Main$P;->num:Ljava/lang/String;

    invoke-virtual {p1, p2}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 3691
    nop

    .line 3693
    :goto_0
    invoke-virtual {p1}, Landroid/widget/EditText;->length()I

    move-result p2

    invoke-virtual {p1, p2}, Landroid/widget/EditText;->setSelection(I)V

    .line 3694
    return-void

    .line 3696
    :cond_2
    invoke-virtual {p2}, Lapp/flux/phone/Main$PadWindow;->dismiss()V

    .line 3697
    invoke-virtual {p0, v0}, Lapp/flux/phone/Main;->dial(Ljava/lang/String;)V

    .line 3698
    return-void
.end method

.method synthetic lambda$152$app-flux-phone-Main(Landroid/widget/EditText;Landroid/view/View;)V
    .locals 2

    .line 3706
    invoke-virtual {p1}, Landroid/widget/EditText;->length()I

    move-result p1

    const/4 v0, 0x1

    if-ne p1, v0, :cond_0

    .line 3707
    const p1, 0x3f47ae14    # 0.78f

    invoke-virtual {p2, p1}, Landroid/view/View;->setScaleX(F)V

    .line 3708
    invoke-virtual {p2}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    const/high16 p2, 0x3f800000    # 1.0f

    invoke-virtual {p1, p2}, Landroid/view/ViewPropertyAnimator;->scaleX(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    const/16 p2, 0x140

    invoke-virtual {p0, p2}, Lapp/flux/phone/Main;->ms(I)I

    move-result p2

    int-to-long v0, p2

    invoke-virtual {p1, v0, v1}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    sget-object p2, Lapp/flux/phone/Motion;->spring:Landroid/view/animation/Interpolator;

    invoke-virtual {p1, p2}, Landroid/view/ViewPropertyAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/ViewPropertyAnimator;->start()V

    .line 3710
    :cond_0
    return-void
.end method

.method synthetic lambda$153$app-flux-phone-Main(Lapp/flux/phone/Main$P;)V
    .locals 0

    .line 3737
    invoke-static {p0, p1}, Lapp/flux/phone/Connect;->callback(Lapp/flux/phone/Main;Lapp/flux/phone/Main$P;)V

    return-void
.end method

.method synthetic lambda$154$app-flux-phone-Main(Lapp/flux/phone/Main$P;)V
    .locals 0

    .line 3741
    invoke-virtual {p0, p1}, Lapp/flux/phone/Main;->timeline(Lapp/flux/phone/Main$P;)V

    return-void
.end method

.method synthetic lambda$155$app-flux-phone-Main(Lapp/flux/phone/Main$Sheet;)V
    .locals 0

    .line 3751
    invoke-virtual {p1}, Lapp/flux/phone/Main$Sheet;->dismiss()V

    .line 3752
    new-instance p1, Lapp/flux/phone/CallImport;

    invoke-direct {p1, p0}, Lapp/flux/phone/CallImport;-><init>(Lapp/flux/phone/Main;)V

    invoke-virtual {p1}, Lapp/flux/phone/CallImport;->menu()V

    .line 3753
    return-void
.end method

.method synthetic lambda$156$app-flux-phone-Main(Lapp/flux/phone/Main$Sheet;)V
    .locals 3

    .line 3766
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.settings.NOTIFICATION_LISTENER_DETAIL_SETTINGS"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 3768
    nop

    .line 3769
    new-instance v1, Landroid/content/ComponentName;

    const-class v2, Lapp/flux/phone/AppAlerts;

    invoke-direct {v1, p0, v2}, Landroid/content/ComponentName;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {v1}, Landroid/content/ComponentName;->flattenToString()Ljava/lang/String;

    move-result-object v1

    .line 3767
    const-string v2, "android.provider.extra.NOTIFICATION_LISTENER_COMPONENT_NAME"

    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    .line 3765
    nop

    .line 3770
    invoke-virtual {p0}, Lapp/flux/phone/Main;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/content/Intent;->resolveActivity(Landroid/content/pm/PackageManager;)Landroid/content/ComponentName;

    move-result-object v1

    if-nez v1, :cond_0

    .line 3771
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.settings.ACTION_NOTIFICATION_LISTENER_SETTINGS"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 3772
    :cond_0
    invoke-virtual {p1}, Lapp/flux/phone/Main$Sheet;->dismiss()V

    .line 3773
    invoke-virtual {p0, v0}, Lapp/flux/phone/Main;->open(Landroid/content/Intent;)V

    .line 3774
    return-void
.end method

.method synthetic lambda$157$app-flux-phone-Main(Lapp/flux/phone/Main$Sheet;)V
    .locals 3

    .line 3811
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 3812
    const-string v1, "Clear shared calls?"

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 3813
    const-string v1, "Imported calls, Android and the original apps keep their history."

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 3814
    const-string v1, "Cancel"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 3816
    nop

    .line 3817
    new-instance v1, Lapp/flux/phone/Main$$ExternalSyntheticLambda194;

    invoke-direct {v1, p0, p1}, Lapp/flux/phone/Main$$ExternalSyntheticLambda194;-><init>(Lapp/flux/phone/Main;Lapp/flux/phone/Main$Sheet;)V

    .line 3815
    const-string p1, "Clear"

    invoke-virtual {v0, p1, v1}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 3822
    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void
.end method

.method synthetic lambda$158$app-flux-phone-Main(Lapp/flux/phone/Main$Sheet;Landroid/content/DialogInterface;I)V
    .locals 0

    .line 3818
    const-string p2, "connected_calls"

    const/4 p3, 0x0

    invoke-virtual {p0, p2, p3}, Lapp/flux/phone/Main;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p2

    invoke-interface {p2}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p2

    invoke-interface {p2}, Landroid/content/SharedPreferences$Editor;->clear()Landroid/content/SharedPreferences$Editor;

    move-result-object p2

    invoke-interface {p2}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 3819
    invoke-virtual {p1}, Lapp/flux/phone/Main$Sheet;->dismiss()V

    .line 3820
    invoke-virtual {p0}, Lapp/flux/phone/Main;->load()V

    .line 3821
    return-void
.end method

.method synthetic lambda$159$app-flux-phone-Main(Landroid/content/DialogInterface;)V
    .locals 0

    .line 3823
    invoke-virtual {p0}, Lapp/flux/phone/Main;->load()V

    return-void
.end method

.method synthetic lambda$16$app-flux-phone-Main(Landroid/view/View;)V
    .locals 2

    .line 480
    iget-boolean p1, p0, Lapp/flux/phone/Main;->searching:Z

    const/4 v0, 0x0

    if-eqz p1, :cond_0

    invoke-virtual {p0, v0}, Lapp/flux/phone/Main;->searchMode(Z)V

    goto :goto_0

    .line 482
    :cond_0
    iget-object p1, p0, Lapp/flux/phone/Main;->query:Landroid/widget/EditText;

    invoke-virtual {p1}, Landroid/widget/EditText;->requestFocus()Z

    .line 483
    const-class p1, Landroid/view/inputmethod/InputMethodManager;

    invoke-virtual {p0, p1}, Lapp/flux/phone/Main;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/view/inputmethod/InputMethodManager;

    iget-object v1, p0, Lapp/flux/phone/Main;->query:Landroid/widget/EditText;

    invoke-virtual {p1, v1, v0}, Landroid/view/inputmethod/InputMethodManager;->showSoftInput(Landroid/view/View;I)Z

    .line 485
    :goto_0
    return-void
.end method

.method synthetic lambda$161$app-flux-phone-Main(Ljava/lang/String;)V
    .locals 0

    .line 3847
    invoke-virtual {p0, p1}, Lapp/flux/phone/Main;->callChannel(Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$162$app-flux-phone-Main()V
    .locals 3

    .line 3854
    nop

    .line 3855
    new-instance v0, Landroid/content/Intent;

    .line 3856
    nop

    .line 3857
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "package:"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Lapp/flux/phone/Main;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    .line 3855
    const-string v2, "android.settings.MANAGE_APP_USE_FULL_SCREEN_INTENT"

    invoke-direct {v0, v2, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    .line 3854
    invoke-virtual {p0, v0}, Lapp/flux/phone/Main;->open(Landroid/content/Intent;)V

    .line 3857
    return-void
.end method

.method synthetic lambda$163$app-flux-phone-Main()V
    .locals 1

    .line 3859
    const-string v0, "incoming"

    invoke-virtual {p0, v0}, Lapp/flux/phone/Main;->testAlert(Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$164$app-flux-phone-Main()V
    .locals 1

    .line 3860
    const-string v0, "active"

    invoke-virtual {p0, v0}, Lapp/flux/phone/Main;->testAlert(Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$165$app-flux-phone-Main()V
    .locals 1

    .line 3901
    const-string v0, "incoming"

    invoke-virtual {p0, v0}, Lapp/flux/phone/Main;->callChannel(Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$166$app-flux-phone-Main()V
    .locals 1

    .line 3902
    const-string v0, "active"

    invoke-virtual {p0, v0}, Lapp/flux/phone/Main;->callChannel(Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$167$app-flux-phone-Main(Landroid/widget/FrameLayout;[Z[Landroid/widget/TextView;[I[Landroid/widget/LinearLayout;[I)V
    .locals 7

    .line 3916
    invoke-virtual {p1}, Landroid/widget/FrameLayout;->removeAllViews()V

    .line 3917
    const/4 v0, 0x0

    move v1, v0

    :goto_0
    const/4 v2, 0x2

    const/16 v3, 0x1c

    const/4 v4, 0x1

    if-lt v1, v2, :cond_8

    .line 3923
    move p3, v0

    :goto_1
    const/16 v1, 0x8

    if-lt p3, v1, :cond_3

    .line 3929
    aget-boolean p2, p2, v0

    if-eqz p2, :cond_0

    .line 3931
    new-instance p2, Landroid/graphics/drawable/GradientDrawable;

    .line 3932
    sget-object p3, Landroid/graphics/drawable/GradientDrawable$Orientation;->TL_BR:Landroid/graphics/drawable/GradientDrawable$Orientation;

    .line 3933
    iget p4, p0, Lapp/flux/phone/Main;->BG:I

    iget p5, p0, Lapp/flux/phone/Main;->accent:I

    const p6, 0x3ec28f5c    # 0.38f

    invoke-static {p4, p5, p6}, Lapp/flux/phone/Main;->tone(IIF)I

    move-result p4

    iget p5, p0, Lapp/flux/phone/Main;->BG:I

    filled-new-array {p4, p5}, [I

    move-result-object p4

    .line 3931
    invoke-direct {p2, p3, p4}, Landroid/graphics/drawable/GradientDrawable;-><init>(Landroid/graphics/drawable/GradientDrawable$Orientation;[I)V

    .line 3930
    nop

    .line 3934
    const/high16 p3, 0x41b00000    # 22.0f

    invoke-virtual {p0, p3}, Lapp/flux/phone/Main;->d(F)I

    move-result p3

    int-to-float p3, p3

    invoke-virtual {p2, p3}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 3935
    invoke-virtual {p1, p2}, Landroid/widget/FrameLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 3936
    const/16 p2, 0xf

    iget p3, p0, Lapp/flux/phone/Main;->FG:I

    const-string p4, "Full photo \u00b7 No center icon"

    invoke-virtual {p0, p4, p2, p3}, Lapp/flux/phone/Main;->txt(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object p2

    .line 3937
    new-instance p3, Landroid/widget/FrameLayout$LayoutParams;

    const/4 p4, -0x1

    invoke-direct {p3, p4, p4}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p1, p2, p3}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 3938
    return-void

    .line 3940
    :cond_0
    const/4 p2, 0x0

    invoke-virtual {p1, p2}, Landroid/widget/FrameLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 3941
    aget p2, p4, v0

    const/4 p3, 0x6

    if-ne p2, p3, :cond_1

    .line 3942
    nop

    .line 3944
    aget p2, p6, v0

    invoke-static {}, Ljava/util/concurrent/ThreadLocalRandom;->current()Ljava/util/concurrent/ThreadLocalRandom;

    move-result-object p5

    const/16 v1, 0x2a

    invoke-virtual {p5, v1}, Ljava/util/concurrent/ThreadLocalRandom;->nextInt(I)I

    move-result p5

    .line 3943
    invoke-static {p2, p5}, Lapp/flux/phone/Ring;->nextShape(II)I

    move-result p2

    .line 3942
    aput p2, p6, v0

    .line 3946
    :cond_1
    new-instance p2, Lapp/flux/phone/Monogram;

    .line 3947
    aget p5, p4, v0

    if-ne p5, p3, :cond_2

    aget p3, p6, v0

    goto :goto_2

    :cond_2
    aget p3, p4, v0

    .line 3946
    :goto_2
    const-string p4, "Ali Hassan"

    const/16 p5, 0x54

    invoke-direct {p2, p0, p4, p5, p3}, Lapp/flux/phone/Monogram;-><init>(Lapp/flux/phone/Base;Ljava/lang/String;II)V

    .line 3945
    nop

    .line 3948
    nop

    .line 3949
    new-instance p3, Lapp/flux/phone/Motion$Signal;

    invoke-direct {p3, p0, p2}, Lapp/flux/phone/Motion$Signal;-><init>(Lapp/flux/phone/Base;Lapp/flux/phone/Monogram;)V

    new-instance p4, Landroid/widget/FrameLayout$LayoutParams;

    const/high16 p5, 0x42ec0000    # 118.0f

    invoke-virtual {p0, p5}, Lapp/flux/phone/Main;->d(F)I

    move-result p6

    invoke-virtual {p0, p5}, Lapp/flux/phone/Main;->d(F)I

    move-result p5

    const/16 v0, 0x11

    invoke-direct {p4, p6, p5, v0}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    .line 3948
    invoke-virtual {p1, p3, p4}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 3950
    new-instance p3, Landroid/widget/FrameLayout$LayoutParams;

    const/high16 p4, 0x42a80000    # 84.0f

    invoke-virtual {p0, p4}, Lapp/flux/phone/Main;->d(F)I

    move-result p5

    invoke-virtual {p0, p4}, Lapp/flux/phone/Main;->d(F)I

    move-result p4

    invoke-direct {p3, p5, p4, v0}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    invoke-virtual {p1, p2, p3}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 3951
    return-void

    .line 3924
    :cond_3
    aget v1, p4, v0

    if-ne v1, p3, :cond_4

    aget-boolean v1, p2, v0

    if-nez v1, :cond_4

    move v1, v4

    goto :goto_3

    :cond_4
    move v1, v0

    .line 3925
    :goto_3
    aget-object v2, p5, p3

    if-eqz v1, :cond_5

    iget v5, p0, Lapp/flux/phone/Main;->navFill:I

    goto :goto_4

    :cond_5
    iget v5, p0, Lapp/flux/phone/Main;->CARD:I

    :goto_4
    if-eqz v1, :cond_6

    move v6, v3

    goto :goto_5

    :cond_6
    const/16 v6, 0x12

    :goto_5
    invoke-virtual {p0, v2, v5, v6}, Lapp/flux/phone/Main;->bg(Landroid/view/View;II)V

    .line 3926
    aget-object v2, p5, p3

    invoke-virtual {v2, v1}, Landroid/widget/LinearLayout;->setSelected(Z)V

    .line 3927
    aget-object v2, p5, p3

    invoke-virtual {v2, v4}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/TextView;

    if-eqz v1, :cond_7

    iget v1, p0, Lapp/flux/phone/Main;->navInk:I

    goto :goto_6

    :cond_7
    iget v1, p0, Lapp/flux/phone/Main;->FG:I

    :goto_6
    invoke-virtual {v2, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 3923
    add-int/lit8 p3, p3, 0x1

    goto/16 :goto_1

    .line 3918
    :cond_8
    aget-boolean v2, p2, v0

    if-ne v1, v4, :cond_9

    move v5, v4

    goto :goto_7

    :cond_9
    move v5, v0

    :goto_7
    if-ne v2, v5, :cond_a

    goto :goto_8

    :cond_a
    move v4, v0

    .line 3919
    :goto_8
    aget-object v2, p3, v1

    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setSelected(Z)V

    .line 3920
    aget-object v2, p3, v1

    if-eqz v4, :cond_b

    iget v5, p0, Lapp/flux/phone/Main;->onAccent:I

    goto :goto_9

    :cond_b
    iget v5, p0, Lapp/flux/phone/Main;->FG:I

    :goto_9
    invoke-virtual {v2, v5}, Landroid/widget/TextView;->setTextColor(I)V

    .line 3921
    aget-object v2, p3, v1

    if-eqz v4, :cond_c

    iget v5, p0, Lapp/flux/phone/Main;->accent:I

    goto :goto_a

    :cond_c
    iget v5, p0, Lapp/flux/phone/Main;->CARD:I

    :goto_a
    if-eqz v4, :cond_d

    goto :goto_b

    :cond_d
    const/16 v3, 0x10

    :goto_b
    invoke-virtual {p0, v2, v5, v3}, Lapp/flux/phone/Main;->bg(Landroid/view/View;II)V

    .line 3917
    add-int/lit8 v1, v1, 0x1

    goto/16 :goto_0
.end method

.method synthetic lambda$17$app-flux-phone-Main()V
    .locals 2

    .line 504
    iget-object v0, p0, Lapp/flux/phone/Main;->query:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->length()I

    move-result v0

    if-lez v0, :cond_0

    .line 505
    iget-object v0, p0, Lapp/flux/phone/Main;->query:Landroid/widget/EditText;

    const-string v1, ""

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 506
    return-void

    .line 508
    :cond_0
    invoke-virtual {p0}, Lapp/flux/phone/Main;->voiceQuery()V

    .line 509
    return-void
.end method

.method synthetic lambda$170$app-flux-phone-Main([I[Landroid/widget/TextView;Landroid/widget/LinearLayout;Landroid/widget/TextView;)V
    .locals 6

    .line 4012
    const/4 v0, 0x0

    move v1, v0

    :goto_0
    const/4 v2, 0x4

    if-lt v1, v2, :cond_0

    .line 4019
    invoke-virtual {p3}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 4020
    const-string p2, "Try the controls below"

    invoke-virtual {p4, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 4021
    nop

    .line 4022
    nop

    .line 4023
    aget p1, p1, v0

    .line 4024
    new-instance p2, Lapp/flux/phone/Main$$ExternalSyntheticLambda51;

    invoke-direct {p2, p4}, Lapp/flux/phone/Main$$ExternalSyntheticLambda51;-><init>(Landroid/widget/TextView;)V

    .line 4025
    new-instance v1, Lapp/flux/phone/Main$$ExternalSyntheticLambda52;

    invoke-direct {v1, p4}, Lapp/flux/phone/Main$$ExternalSyntheticLambda52;-><init>(Landroid/widget/TextView;)V

    .line 4021
    invoke-virtual {p0, p3, p1, p2, v1}, Lapp/flux/phone/Main;->ringActions(Landroid/widget/LinearLayout;ILjava/lang/Runnable;Ljava/lang/Runnable;)V

    .line 4026
    const/16 p1, 0x8

    invoke-virtual {p0, p3, p1, v0}, Lapp/flux/phone/Main;->enter(Landroid/view/View;II)V

    .line 4027
    return-void

    .line 4013
    :cond_0
    aget v2, p1, v0

    if-ne v2, v1, :cond_1

    const/4 v2, 0x1

    goto :goto_1

    :cond_1
    move v2, v0

    .line 4014
    :goto_1
    aget-object v3, p2, v1

    .line 4015
    if-eqz v2, :cond_2

    iget v4, p0, Lapp/flux/phone/Main;->accent:I

    goto :goto_2

    :cond_2
    iget v4, p0, Lapp/flux/phone/Main;->CARD:I

    :goto_2
    if-eqz v2, :cond_3

    const/16 v5, 0x1a

    goto :goto_3

    :cond_3
    const/16 v5, 0x10

    :goto_3
    invoke-virtual {p0, v3, v4, v5}, Lapp/flux/phone/Main;->bg(Landroid/view/View;II)V

    .line 4016
    if-eqz v2, :cond_4

    iget v4, p0, Lapp/flux/phone/Main;->onAccent:I

    goto :goto_4

    :cond_4
    iget v4, p0, Lapp/flux/phone/Main;->FG:I

    :goto_4
    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setTextColor(I)V

    .line 4017
    invoke-virtual {v3, v2}, Landroid/widget/TextView;->setSelected(Z)V

    .line 4012
    add-int/lit8 v1, v1, 0x1

    goto :goto_0
.end method

.method synthetic lambda$174$app-flux-phone-Main([I[I[ZLapp/flux/phone/Main$Sheet;)V
    .locals 4

    .line 4051
    iget-object v0, p0, Lapp/flux/phone/Main;->prefs:Landroid/content/SharedPreferences;

    .line 4052
    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    .line 4053
    const/4 v1, 0x0

    aget v2, p1, v1

    const-string v3, "ringMode"

    invoke-interface {v0, v3, v2}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    .line 4054
    const-string v2, "incomingShape"

    aget p2, p2, v1

    invoke-interface {v0, v2, p2}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p2

    .line 4055
    const-string v0, "cover"

    aget-boolean p3, p3, v1

    invoke-interface {p2, v0, p3}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p2

    .line 4056
    invoke-interface {p2}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 4057
    invoke-virtual {p4}, Lapp/flux/phone/Main$Sheet;->dismiss()V

    .line 4058
    new-instance p2, Ljava/lang/StringBuilder;

    sget-object p3, Lapp/flux/phone/Ring;->names:[Ljava/lang/String;

    aget p1, p1, v1

    aget-object p1, p3, p1

    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p2, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string p1, " selected"

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lapp/flux/phone/Main;->toast(Ljava/lang/String;)V

    .line 4059
    return-void
.end method

.method synthetic lambda$175$app-flux-phone-Main()V
    .locals 5

    .line 4076
    new-instance v0, Lapp/flux/phone/Main$Sheet;

    const-string v1, "Favorite shapes"

    const-string v2, "Home shortcuts"

    invoke-direct {v0, p0, v1, v2}, Lapp/flux/phone/Main$Sheet;-><init>(Lapp/flux/phone/Main;Ljava/lang/String;Ljava/lang/String;)V

    .line 4077
    nop

    .line 4078
    nop

    .line 4079
    nop

    .line 4080
    new-instance v1, Lapp/flux/phone/Main$$ExternalSyntheticLambda49;

    invoke-direct {v1, p0}, Lapp/flux/phone/Main$$ExternalSyntheticLambda49;-><init>(Lapp/flux/phone/Main;)V

    .line 4077
    const v2, 0xe5d5

    const-string v3, "Follow contact shapes"

    invoke-virtual {v0, v2, v3, v1}, Lapp/flux/phone/Main$Sheet;->item(ILjava/lang/String;Ljava/lang/Runnable;)V

    .line 4084
    const/4 v1, 0x0

    :goto_0
    sget-object v2, Lapp/flux/phone/Monogram;->styles:[Ljava/lang/String;

    array-length v2, v2

    if-lt v1, v2, :cond_0

    .line 4094
    invoke-virtual {v0}, Lapp/flux/phone/Main$Sheet;->show()V

    .line 4095
    return-void

    .line 4085
    :cond_0
    nop

    .line 4086
    nop

    .line 4087
    nop

    .line 4088
    sget-object v2, Lapp/flux/phone/Monogram;->styles:[Ljava/lang/String;

    aget-object v2, v2, v1

    .line 4089
    new-instance v3, Lapp/flux/phone/Main$$ExternalSyntheticLambda50;

    invoke-direct {v3, p0, v1}, Lapp/flux/phone/Main$$ExternalSyntheticLambda50;-><init>(Lapp/flux/phone/Main;I)V

    .line 4086
    const v4, 0xe7fd

    invoke-virtual {v0, v4, v2, v3}, Lapp/flux/phone/Main$Sheet;->item(ILjava/lang/String;Ljava/lang/Runnable;)V

    .line 4084
    add-int/lit8 v1, v1, 0x1

    goto :goto_0
.end method

.method synthetic lambda$176$app-flux-phone-Main()V
    .locals 2

    .line 4081
    iget-object v0, p0, Lapp/flux/phone/Main;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "favoriteShape"

    invoke-interface {v0, v1}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 4082
    invoke-virtual {p0}, Lapp/flux/phone/Main;->refresh()V

    .line 4083
    return-void
.end method

.method synthetic lambda$177$app-flux-phone-Main(I)V
    .locals 2

    .line 4090
    iget-object v0, p0, Lapp/flux/phone/Main;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "favoriteShape"

    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 4091
    invoke-virtual {p0}, Lapp/flux/phone/Main;->refresh()V

    .line 4092
    return-void
.end method

.method synthetic lambda$179$app-flux-phone-Main()V
    .locals 2

    .line 4101
    iget-object v0, p0, Lapp/flux/phone/Main;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "favoriteOrder"

    invoke-interface {v0, v1}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 4102
    invoke-virtual {p0}, Lapp/flux/phone/Main;->refresh()V

    .line 4103
    return-void
.end method

.method synthetic lambda$18$app-flux-phone-Main()V
    .locals 1

    .line 596
    const-string v0, ""

    invoke-virtual {p0, v0}, Lapp/flux/phone/Main;->create(Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$180$app-flux-phone-Main(ILjava/lang/String;)V
    .locals 5

    .line 4150
    new-instance v0, Lapp/flux/phone/Main$Sheet;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Position "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    add-int/lit8 v2, p1, 0x1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "Select a destination"

    invoke-direct {v0, p0, v1, v2}, Lapp/flux/phone/Main$Sheet;-><init>(Lapp/flux/phone/Main;Ljava/lang/String;Ljava/lang/String;)V

    .line 4151
    const/4 v1, 0x0

    :goto_0
    sget-object v2, Lapp/flux/phone/Main;->destinations:[Ljava/lang/String;

    array-length v2, v2

    if-lt v1, v2, :cond_0

    .line 4169
    invoke-virtual {v0}, Lapp/flux/phone/Main$Sheet;->show()V

    .line 4170
    return-void

    .line 4152
    :cond_0
    const/4 v2, 0x3

    if-eq v1, v2, :cond_1

    .line 4153
    nop

    .line 4154
    nop

    .line 4155
    nop

    .line 4156
    sget-object v2, Lapp/flux/phone/Main;->destinations:[Ljava/lang/String;

    aget-object v2, v2, v1

    .line 4157
    new-instance v3, Lapp/flux/phone/Main$$ExternalSyntheticLambda48;

    invoke-direct {v3, p0, p2, p1, v1}, Lapp/flux/phone/Main$$ExternalSyntheticLambda48;-><init>(Lapp/flux/phone/Main;Ljava/lang/String;II)V

    .line 4154
    const v4, 0xe5cc

    invoke-virtual {v0, v4, v2, v3}, Lapp/flux/phone/Main$Sheet;->item(ILjava/lang/String;Ljava/lang/Runnable;)V

    .line 4151
    :cond_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0
.end method

.method synthetic lambda$181$app-flux-phone-Main(Ljava/lang/String;II)V
    .locals 0

    .line 4158
    invoke-static {p1, p2, p3}, Lapp/flux/phone/Layouts;->move(Ljava/lang/String;II)Ljava/lang/String;

    move-result-object p1

    .line 4159
    const/16 p2, 0x30

    invoke-virtual {p1, p2}, Ljava/lang/String;->indexOf(I)I

    move-result p2

    if-gez p2, :cond_0

    .line 4160
    const-string p1, "Keep Recents in one position"

    invoke-virtual {p0, p1}, Lapp/flux/phone/Main;->toast(Ljava/lang/String;)V

    .line 4161
    invoke-virtual {p0}, Lapp/flux/phone/Main;->destinations()V

    .line 4162
    return-void

    .line 4164
    :cond_0
    iget-object p2, p0, Lapp/flux/phone/Main;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {p2}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p2

    const-string p3, "navOrder"

    invoke-interface {p2, p3, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 4165
    invoke-virtual {p0}, Lapp/flux/phone/Main;->updateNav()V

    .line 4166
    invoke-virtual {p0}, Lapp/flux/phone/Main;->destinations()V

    .line 4167
    return-void
.end method

.method synthetic lambda$182$app-flux-phone-Main()V
    .locals 2

    .line 4176
    iget-object v0, p0, Lapp/flux/phone/Main;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "navOrder"

    invoke-interface {v0, v1}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "showRecordings"

    invoke-interface {v0, v1}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 4177
    invoke-virtual {p0}, Lapp/flux/phone/Main;->updateNav()V

    .line 4178
    return-void
.end method

.method synthetic lambda$185$app-flux-phone-Main(Landroid/widget/HorizontalScrollView;Lapp/flux/phone/Main$P;Landroid/view/View;Landroid/view/DragEvent;)Z
    .locals 4

    .line 4203
    invoke-virtual {p4}, Landroid/view/DragEvent;->getLocalState()Ljava/lang/Object;

    move-result-object v0

    instance-of v0, v0, Lapp/flux/phone/Main$P;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    .line 4204
    :cond_0
    invoke-virtual {p4}, Landroid/view/DragEvent;->getLocalState()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lapp/flux/phone/Main$P;

    .line 4205
    invoke-virtual {p4}, Landroid/view/DragEvent;->getAction()I

    move-result v2

    packed-switch v2, :pswitch_data_0

    goto/16 :goto_1

    .line 4207
    :pswitch_0
    invoke-virtual {p3}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    const p2, 0x3f6b851f    # 0.92f

    invoke-virtual {p1, p2}, Landroid/view/ViewPropertyAnimator;->scaleX(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    invoke-virtual {p1, p2}, Landroid/view/ViewPropertyAnimator;->scaleY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    const/16 p2, 0x7d

    invoke-virtual {p0, p2}, Lapp/flux/phone/Main;->ms(I)I

    move-result p2

    int-to-long p2, p2

    invoke-virtual {p1, p2, p3}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/ViewPropertyAnimator;->start()V

    .line 4208
    goto/16 :goto_1

    .line 4239
    :pswitch_1
    invoke-virtual {p3}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    const/high16 p2, 0x3f800000    # 1.0f

    invoke-virtual {p1, p2}, Landroid/view/ViewPropertyAnimator;->scaleX(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    invoke-virtual {p1, p2}, Landroid/view/ViewPropertyAnimator;->scaleY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    const/16 p2, 0xb4

    invoke-virtual {p0, p2}, Lapp/flux/phone/Main;->ms(I)I

    move-result p2

    int-to-long p2, p2

    invoke-virtual {p1, p2, p3}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/ViewPropertyAnimator;->start()V

    goto/16 :goto_1

    .line 4219
    :pswitch_2
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 4220
    invoke-virtual {p0}, Lapp/flux/phone/Main;->favorites()Ljava/util/List;

    move-result-object p3

    invoke-interface {p3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_0
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result p3

    if-nez p3, :cond_1

    .line 4221
    iget-wide p3, v0, Lapp/flux/phone/Main$P;->id:J

    invoke-static {p3, p4}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object p3

    .line 4222
    iget-wide v0, p2, Lapp/flux/phone/Main$P;->id:J

    invoke-static {v0, v1}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object p2

    invoke-interface {v2, p2}, Ljava/util/List;->indexOf(Ljava/lang/Object;)I

    move-result p2

    .line 4223
    if-ltz p2, :cond_3

    invoke-interface {v2, p3}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    move-result p4

    if-eqz p4, :cond_3

    .line 4224
    invoke-interface {v2, p2, p3}, Ljava/util/List;->add(ILjava/lang/Object;)V

    .line 4225
    iget-object p2, p0, Lapp/flux/phone/Main;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {p2}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p2

    const-string p3, ","

    invoke-static {p3, v2}, Ljava/lang/String;->join(Ljava/lang/CharSequence;Ljava/lang/Iterable;)Ljava/lang/String;

    move-result-object p3

    const-string p4, "favoriteOrder"

    invoke-interface {p2, p4, p3}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p2

    invoke-interface {p2}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 4226
    invoke-virtual {p1}, Landroid/widget/HorizontalScrollView;->getScrollX()I

    move-result p1

    .line 4227
    iget-object p2, p0, Lapp/flux/phone/Main;->list:Landroid/widget/ListView;

    .line 4228
    new-instance p3, Lapp/flux/phone/Main$$ExternalSyntheticLambda186;

    invoke-direct {p3, p0, p1}, Lapp/flux/phone/Main$$ExternalSyntheticLambda186;-><init>(Lapp/flux/phone/Main;I)V

    .line 4227
    invoke-virtual {p2, p3}, Landroid/widget/ListView;->post(Ljava/lang/Runnable;)Z

    .line 4236
    goto :goto_1

    .line 4220
    :cond_1
    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Lapp/flux/phone/Main$P;

    iget-wide p3, p3, Lapp/flux/phone/Main$P;->id:J

    invoke-static {p3, p4}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object p3

    invoke-interface {v2, p3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 4211
    :pswitch_3
    invoke-virtual {p3}, Landroid/view/View;->getLeft()I

    move-result p2

    .line 4212
    invoke-virtual {p3}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object p3

    check-cast p3, Landroid/view/View;

    invoke-virtual {p3}, Landroid/view/View;->getLeft()I

    move-result p3

    .line 4211
    add-int/2addr p2, p3

    .line 4213
    invoke-virtual {p4}, Landroid/view/DragEvent;->getX()F

    move-result p3

    float-to-int p3, p3

    .line 4211
    add-int/2addr p2, p3

    .line 4214
    invoke-virtual {p1}, Landroid/widget/HorizontalScrollView;->getScrollX()I

    move-result p3

    .line 4211
    sub-int/2addr p2, p3

    .line 4210
    nop

    .line 4215
    const/high16 p3, 0x41c00000    # 24.0f

    invoke-virtual {p0, p3}, Lapp/flux/phone/Main;->d(F)I

    move-result p4

    const/high16 v0, 0x41000000    # 8.0f

    if-ge p2, p4, :cond_2

    invoke-virtual {p0, v0}, Lapp/flux/phone/Main;->d(F)I

    move-result p2

    neg-int p2, p2

    invoke-virtual {p1, p2, v1}, Landroid/widget/HorizontalScrollView;->scrollBy(II)V

    goto :goto_1

    .line 4216
    :cond_2
    invoke-virtual {p1}, Landroid/widget/HorizontalScrollView;->getWidth()I

    move-result p4

    invoke-virtual {p0, p3}, Lapp/flux/phone/Main;->d(F)I

    move-result p3

    sub-int/2addr p4, p3

    if-le p2, p4, :cond_3

    invoke-virtual {p0, v0}, Lapp/flux/phone/Main;->d(F)I

    move-result p2

    invoke-virtual {p1, p2, v1}, Landroid/widget/HorizontalScrollView;->scrollBy(II)V

    .line 4217
    nop

    .line 4242
    :cond_3
    :goto_1
    const/4 p1, 0x1

    return p1

    nop

    :pswitch_data_0
    .packed-switch 0x2
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
        :pswitch_1
    .end packed-switch
.end method

.method synthetic lambda$186$app-flux-phone-Main(I)V
    .locals 2

    .line 4229
    invoke-virtual {p0}, Lapp/flux/phone/Main;->refresh()V

    .line 4230
    iget-object v0, p0, Lapp/flux/phone/Main;->top:Landroid/widget/LinearLayout;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    instance-of v0, v0, Landroid/widget/HorizontalScrollView;

    if-eqz v0, :cond_0

    .line 4231
    iget-object v0, p0, Lapp/flux/phone/Main;->top:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    .line 4232
    new-instance v1, Lapp/flux/phone/Main$$ExternalSyntheticLambda129;

    invoke-direct {v1, v0, p1}, Lapp/flux/phone/Main$$ExternalSyntheticLambda129;-><init>(Landroid/view/View;I)V

    invoke-virtual {v0, v1}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z

    .line 4234
    :cond_0
    return-void
.end method

.method synthetic lambda$188$app-flux-phone-Main(Ljava/util/ArrayList;Ljava/util/LinkedHashMap;Landroid/view/View;Landroid/view/MotionEvent;)Z
    .locals 4

    .line 4279
    invoke-virtual {p4}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    invoke-virtual {p4}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    const/4 v2, 0x2

    if-ne v0, v2, :cond_1

    .line 4282
    :cond_0
    nop

    .line 4284
    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result v0

    sub-int/2addr v0, v1

    .line 4286
    invoke-virtual {p4}, Landroid/view/MotionEvent;->getY()F

    move-result p4

    const/high16 v2, 0x41000000    # 8.0f

    invoke-virtual {p0, v2}, Lapp/flux/phone/Main;->d(F)I

    move-result v2

    int-to-float v2, v2

    sub-float/2addr p4, v2

    .line 4287
    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result v2

    int-to-float v2, v2

    .line 4286
    mul-float/2addr p4, v2

    .line 4288
    invoke-virtual {p3}, Landroid/view/View;->getHeight()I

    move-result v2

    const/high16 v3, 0x41800000    # 16.0f

    invoke-virtual {p0, v3}, Lapp/flux/phone/Main;->d(F)I

    move-result v3

    sub-int/2addr v2, v3

    invoke-static {v1, v2}, Ljava/lang/Math;->max(II)I

    move-result v2

    int-to-float v2, v2

    .line 4286
    div-float/2addr p4, v2

    float-to-int p4, p4

    .line 4283
    invoke-static {v0, p4}, Ljava/lang/Math;->min(II)I

    move-result p4

    .line 4281
    const/4 v0, 0x0

    invoke-static {v0, p4}, Ljava/lang/Math;->max(II)I

    move-result p4

    .line 4280
    nop

    .line 4289
    iget-object v0, p0, Lapp/flux/phone/Main;->list:Landroid/widget/ListView;

    invoke-virtual {p1, p4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {p2, v2}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/lang/Integer;

    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result p2

    invoke-virtual {v0, p2}, Landroid/widget/ListView;->setSelection(I)V

    .line 4290
    invoke-virtual {p1, p4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/CharSequence;

    invoke-virtual {p3, p1}, Landroid/view/View;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 4292
    :cond_1
    return v1
.end method

.method synthetic lambda$189$app-flux-phone-Main(Landroid/widget/TextView;IJLjava/util/List;ILandroid/animation/ValueAnimator;)V
    .locals 1

    .line 4324
    invoke-virtual {p7}, Landroid/animation/ValueAnimator;->getAnimatedValue()Ljava/lang/Object;

    move-result-object p7

    check-cast p7, Ljava/lang/Float;

    invoke-virtual {p7}, Ljava/lang/Float;->floatValue()F

    move-result p7

    .line 4325
    nop

    .line 4326
    const/4 v0, 0x2

    if-ne p2, v0, :cond_0

    .line 4327
    long-to-float p2, p3

    mul-float/2addr p2, p7

    invoke-static {p2}, Ljava/lang/Math;->round(F)I

    move-result p2

    int-to-long p2, p2

    invoke-virtual {p0, p2, p3}, Lapp/flux/phone/Main;->elapsed(J)Ljava/lang/String;

    move-result-object p2

    goto :goto_0

    .line 4328
    :cond_0
    if-nez p2, :cond_1

    invoke-interface {p5}, Ljava/util/List;->size()I

    move-result p6

    :cond_1
    int-to-float p2, p6

    mul-float/2addr p7, p2

    invoke-static {p7}, Ljava/lang/Math;->round(F)I

    move-result p2

    invoke-static {p2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p2

    .line 4325
    :goto_0
    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 4329
    return-void
.end method

.method synthetic lambda$19$app-flux-phone-Main()V
    .locals 1

    .line 627
    const-string v0, ""

    invoke-virtual {p0, v0}, Lapp/flux/phone/Main;->keypad(Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$191$app-flux-phone-Main(Lapp/flux/phone/Main$P;)V
    .locals 0

    .line 4353
    invoke-virtual {p0, p1}, Lapp/flux/phone/Main;->timeline(Lapp/flux/phone/Main$P;)V

    return-void
.end method

.method synthetic lambda$193$app-flux-phone-Main(Lapp/flux/phone/Main$Sheet;Ljava/util/Map;)V
    .locals 0

    .line 4373
    invoke-virtual {p1}, Lapp/flux/phone/Main$Sheet;->dismiss()V

    .line 4374
    invoke-interface {p2}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object p1

    invoke-virtual {p0, p1}, Lapp/flux/phone/Main;->linkContacts(Ljava/util/Collection;)V

    .line 4375
    return-void
.end method

.method synthetic lambda$194$app-flux-phone-Main(Lapp/flux/phone/Main$P;)V
    .locals 4

    .line 4381
    nop

    .line 4382
    new-instance v0, Landroid/content/Intent;

    .line 4383
    nop

    .line 4384
    sget-object v1, Landroid/provider/ContactsContract$Contacts;->CONTENT_URI:Landroid/net/Uri;

    iget-wide v2, p1, Lapp/flux/phone/Main$P;->id:J

    invoke-static {v1, v2, v3}, Landroid/content/ContentUris;->withAppendedId(Landroid/net/Uri;J)Landroid/net/Uri;

    move-result-object p1

    .line 4382
    const-string v1, "android.intent.action.VIEW"

    invoke-direct {v0, v1, p1}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    .line 4381
    invoke-virtual {p0, v0}, Lapp/flux/phone/Main;->open(Landroid/content/Intent;)V

    .line 4384
    return-void
.end method

.method synthetic lambda$195$app-flux-phone-Main(Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;ILandroid/widget/TextView;Lapp/flux/phone/Main$Sheet;)V
    .locals 7

    .line 4411
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 4412
    invoke-virtual {v0, p1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 4414
    nop

    .line 4415
    iget-object v0, p0, Lapp/flux/phone/Main;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v0, p3, p4}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result p4

    .line 4416
    new-instance v6, Lapp/flux/phone/Main$$ExternalSyntheticLambda20;

    move-object v0, v6

    move-object v1, p0

    move-object v2, p3

    move-object v3, p5

    move-object v4, p2

    move-object v5, p6

    invoke-direct/range {v0 .. v5}, Lapp/flux/phone/Main$$ExternalSyntheticLambda20;-><init>(Lapp/flux/phone/Main;Ljava/lang/String;Landroid/widget/TextView;[Ljava/lang/String;Lapp/flux/phone/Main$Sheet;)V

    .line 4413
    invoke-virtual {p1, p2, p4, v6}, Landroid/app/AlertDialog$Builder;->setSingleChoiceItems([Ljava/lang/CharSequence;ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 4423
    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void
.end method

.method synthetic lambda$196$app-flux-phone-Main(Ljava/lang/String;Landroid/widget/TextView;[Ljava/lang/String;Lapp/flux/phone/Main$Sheet;Landroid/content/DialogInterface;I)V
    .locals 1

    .line 4417
    iget-object v0, p0, Lapp/flux/phone/Main;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0, p1, p6}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 4418
    aget-object p3, p3, p6

    invoke-virtual {p2, p3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 4419
    iget-object p3, p4, Lapp/flux/phone/Main$Sheet;->demoUpdate:Ljava/lang/Runnable;

    if-eqz p3, :cond_0

    iget-object p3, p4, Lapp/flux/phone/Main$Sheet;->demoUpdate:Ljava/lang/Runnable;

    invoke-interface {p3}, Ljava/lang/Runnable;->run()V

    .line 4420
    :cond_0
    invoke-interface {p5}, Landroid/content/DialogInterface;->dismiss()V

    .line 4421
    const-string p3, "Buzz"

    invoke-virtual {p1, p3}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result p3

    if-eqz p3, :cond_1

    invoke-virtual {p0, p2, p1}, Lapp/flux/phone/Main;->buzz(Landroid/view/View;Ljava/lang/String;)V

    .line 4422
    :cond_1
    return-void
.end method

.method synthetic lambda$197$app-flux-phone-Main(Landroid/widget/LinearLayout;)V
    .locals 1

    .line 4479
    invoke-virtual {p1}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 4480
    new-instance v0, Lapp/flux/phone/Main$$ExternalSyntheticLambda155;

    invoke-direct {v0, p0, p1}, Lapp/flux/phone/Main$$ExternalSyntheticLambda155;-><init>(Lapp/flux/phone/Main;Landroid/widget/LinearLayout;)V

    invoke-virtual {p0, p1, v0}, Lapp/flux/phone/Main;->showPad(Landroid/widget/LinearLayout;Ljava/util/function/Consumer;)V

    .line 4481
    return-void
.end method

.method synthetic lambda$198$app-flux-phone-Main(Landroid/widget/LinearLayout;Ljava/lang/String;)V
    .locals 0

    .line 4480
    const-string p2, "keyBuzz"

    invoke-virtual {p0, p1, p2}, Lapp/flux/phone/Main;->buzz(Landroid/view/View;Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$199$app-flux-phone-Main(Lapp/flux/phone/Main$Sheet;)V
    .locals 0

    .line 4506
    invoke-virtual {p1}, Lapp/flux/phone/Main$Sheet;->dismiss()V

    .line 4507
    invoke-virtual {p0}, Lapp/flux/phone/Main;->recreate()V

    .line 4508
    return-void
.end method

.method synthetic lambda$2$app-flux-phone-Main()V
    .locals 2

    .line 121
    nop

    .line 122
    :try_start_0
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.intent.action.OPEN_DOCUMENT"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 123
    const-string v1, "android.intent.category.OPENABLE"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    .line 124
    const-string v1, "image/*"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    .line 125
    nop

    .line 121
    const/16 v1, 0x46

    invoke-virtual {p0, v0, v1}, Lapp/flux/phone/Main;->startActivityForResult(Landroid/content/Intent;I)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 126
    goto :goto_0

    :catch_0
    move-exception v0

    .line 127
    const-string v0, "Image picker unavailable"

    invoke-virtual {p0, v0}, Lapp/flux/phone/Main;->toast(Ljava/lang/String;)V

    .line 129
    :goto_0
    return-void
.end method

.method synthetic lambda$20$app-flux-phone-Main(Landroid/widget/TextView;ILandroid/view/KeyEvent;)Z
    .locals 0

    .line 689
    invoke-virtual {p0}, Lapp/flux/phone/Main;->hide()V

    .line 690
    const/4 p1, 0x1

    return p1
.end method

.method synthetic lambda$202$app-flux-phone-Main(Landroid/widget/LinearLayout;Landroid/widget/TextView;Landroid/widget/TextView;)V
    .locals 3

    .line 4525
    iget v0, p0, Lapp/flux/phone/Main;->SOFT:I

    const/16 v1, 0x16

    invoke-virtual {p0, p1, v0, v1}, Lapp/flux/phone/Main;->bg(Landroid/view/View;II)V

    .line 4526
    nop

    .line 4527
    iget-object p1, p0, Lapp/flux/phone/Main;->bold:Landroid/graphics/Typeface;

    iget-object v0, p0, Lapp/flux/phone/Main;->prefs:Landroid/content/SharedPreferences;

    const-string v1, "weight"

    const/16 v2, 0x2d0

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    const/4 v1, 0x0

    invoke-static {p1, v0, v1}, Landroid/graphics/Typeface;->create(Landroid/graphics/Typeface;IZ)Landroid/graphics/Typeface;

    move-result-object p1

    .line 4526
    invoke-virtual {p2, p1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 4528
    invoke-virtual {p0, p3}, Lapp/flux/phone/Main;->bounce(Landroid/view/View;)V

    .line 4529
    return-void
.end method

.method synthetic lambda$203$app-flux-phone-Main([Landroid/widget/TextView;Landroid/widget/LinearLayout;Landroid/widget/TextView;Landroid/widget/TextView;)V
    .locals 7

    .line 4537
    iget-object v0, p0, Lapp/flux/phone/Main;->prefs:Landroid/content/SharedPreferences;

    const-string v1, "black"

    const/4 v2, 0x0

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    const/4 v1, 0x3

    if-eqz v0, :cond_0

    move v0, v1

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lapp/flux/phone/Main;->prefs:Landroid/content/SharedPreferences;

    const-string v3, "theme"

    invoke-interface {v0, v3, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    .line 4539
    :goto_0
    const/4 v3, 0x1

    if-eq v0, v3, :cond_2

    const/4 v4, 0x2

    if-ne v0, v4, :cond_1

    invoke-virtual {p0}, Lapp/flux/phone/Main;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    invoke-virtual {v4}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v4

    iget v4, v4, Landroid/content/res/Configuration;->uiMode:I

    and-int/lit8 v4, v4, 0x30

    const/16 v5, 0x10

    if-eq v4, v5, :cond_2

    .line 4538
    :cond_1
    move v3, v2

    goto :goto_1

    :cond_2
    nop

    .line 4540
    :goto_1
    nop

    :goto_2
    const/4 v4, 0x4

    const/16 v5, 0x16

    if-lt v2, v4, :cond_7

    .line 4544
    if-eqz v3, :cond_3

    const p1, -0x181510

    goto :goto_3

    :cond_3
    if-ne v0, v1, :cond_4

    const/high16 p1, -0x1000000

    goto :goto_3

    :cond_4
    const p1, -0xcfcdca

    :goto_3
    invoke-virtual {p0, p2, p1, v5}, Lapp/flux/phone/Main;->bg(Landroid/view/View;II)V

    .line 4545
    if-eqz v3, :cond_5

    const p1, -0xdfdbd5

    goto :goto_4

    :cond_5
    const p1, -0xa0904

    :goto_4
    invoke-virtual {p3, p1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 4546
    if-eqz v3, :cond_6

    const p1, -0xc2ac99

    goto :goto_5

    :cond_6
    const p1, -0x3e362f

    :goto_5
    invoke-virtual {p4, p1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 4547
    return-void

    .line 4541
    :cond_7
    aget-object v4, p1, v2

    if-ne v2, v0, :cond_8

    iget v6, p0, Lapp/flux/phone/Main;->accent:I

    goto :goto_6

    :cond_8
    iget v6, p0, Lapp/flux/phone/Main;->CARD:I

    :goto_6
    invoke-virtual {p0, v4, v6, v5}, Lapp/flux/phone/Main;->bg(Landroid/view/View;II)V

    .line 4542
    aget-object v4, p1, v2

    if-ne v2, v0, :cond_9

    iget v5, p0, Lapp/flux/phone/Main;->onAccent:I

    goto :goto_7

    :cond_9
    iget v5, p0, Lapp/flux/phone/Main;->FG:I

    :goto_7
    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setTextColor(I)V

    .line 4540
    add-int/lit8 v2, v2, 0x1

    goto :goto_2
.end method

.method synthetic lambda$204$app-flux-phone-Main(ILjava/lang/Runnable;)V
    .locals 5

    .line 4555
    iget-object v0, p0, Lapp/flux/phone/Main;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const/4 v1, 0x0

    const/4 v2, 0x3

    if-ne p1, v2, :cond_0

    move v3, v1

    goto :goto_0

    :cond_0
    move v3, p1

    :goto_0
    const-string v4, "theme"

    invoke-interface {v0, v4, v3}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    if-ne p1, v2, :cond_1

    const/4 v1, 0x1

    :cond_1
    const-string p1, "black"

    invoke-interface {v0, p1, v1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 4556
    invoke-interface {p2}, Ljava/lang/Runnable;->run()V

    .line 4557
    return-void
.end method

.method synthetic lambda$206$app-flux-phone-Main(Lapp/flux/phone/Main$Sheet;)V
    .locals 0

    .line 4576
    invoke-virtual {p1}, Lapp/flux/phone/Main$Sheet;->dismiss()V

    .line 4577
    invoke-virtual {p0}, Lapp/flux/phone/Main;->recreate()V

    .line 4578
    return-void
.end method

.method synthetic lambda$207$app-flux-phone-Main(Landroid/widget/TextView;)V
    .locals 0

    .line 4608
    invoke-virtual {p0, p1}, Lapp/flux/phone/Main;->bounce(Landroid/view/View;)V

    return-void
.end method

.method synthetic lambda$208$app-flux-phone-Main(Landroid/widget/LinearLayout;)V
    .locals 9

    .line 4614
    iget-object v0, p0, Lapp/flux/phone/Main;->prefs:Landroid/content/SharedPreferences;

    const-string v1, "tileSize"

    const/16 v2, 0x4e

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    .line 4615
    invoke-virtual {p0}, Lapp/flux/phone/Main;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v1

    iget v1, v1, Landroid/content/res/Configuration;->screenWidthDp:I

    add-int/lit8 v1, v1, -0x38

    const/4 v2, 0x4

    div-int/2addr v1, v2

    .line 4613
    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result v0

    .line 4612
    nop

    .line 4616
    const/4 v1, 0x0

    move v3, v1

    :goto_0
    if-lt v3, v2, :cond_0

    .line 4622
    return-void

    .line 4617
    :cond_0
    invoke-virtual {p1, v3}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v4

    check-cast v4, Landroid/view/ViewGroup;

    invoke-virtual {v4, v1}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v4

    check-cast v4, Landroid/widget/TextView;

    .line 4618
    invoke-virtual {v4}, Landroid/widget/TextView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v5

    invoke-virtual {v4}, Landroid/widget/TextView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v6

    int-to-float v7, v0

    invoke-virtual {p0, v7}, Lapp/flux/phone/Main;->d(F)I

    move-result v8

    iput v8, v6, Landroid/view/ViewGroup$LayoutParams;->height:I

    iput v8, v5, Landroid/view/ViewGroup$LayoutParams;->width:I

    .line 4619
    const v5, 0x3ed70a3d    # 0.42f

    mul-float/2addr v7, v5

    invoke-virtual {v4, v7}, Landroid/widget/TextView;->setTextSize(F)V

    .line 4620
    invoke-virtual {v4}, Landroid/widget/TextView;->requestLayout()V

    .line 4616
    add-int/lit8 v3, v3, 0x1

    goto :goto_0
.end method

.method synthetic lambda$209$app-flux-phone-Main()V
    .locals 1

    .line 4643
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lapp/flux/phone/Main;->simulate(Lapp/flux/phone/Main$P;)V

    return-void
.end method

.method synthetic lambda$21$app-flux-phone-Main(Landroid/view/View;Z)V
    .locals 0

    .line 694
    if-eqz p2, :cond_0

    const/4 p1, 0x1

    invoke-virtual {p0, p1}, Lapp/flux/phone/Main;->searchMode(Z)V

    .line 695
    :cond_0
    return-void
.end method

.method synthetic lambda$210$app-flux-phone-Main(Landroid/view/View;Landroid/view/WindowInsets;)Landroid/view/WindowInsets;
    .locals 4

    .line 4677
    invoke-static {}, Landroid/view/WindowInsets$Type;->systemBars()I

    move-result v0

    invoke-static {}, Landroid/view/WindowInsets$Type;->displayCutout()I

    move-result v1

    or-int/2addr v0, v1

    invoke-virtual {p2, v0}, Landroid/view/WindowInsets;->getInsets(I)Landroid/graphics/Insets;

    move-result-object p2

    .line 4676
    nop

    .line 4678
    iget v0, p2, Landroid/graphics/Insets;->left:I

    const/high16 v1, 0x41400000    # 12.0f

    invoke-virtual {p0, v1}, Lapp/flux/phone/Main;->d(F)I

    move-result v2

    add-int/2addr v0, v2

    iget v2, p2, Landroid/graphics/Insets;->top:I

    const/high16 v3, 0x41600000    # 14.0f

    invoke-virtual {p0, v3}, Lapp/flux/phone/Main;->d(F)I

    move-result v3

    add-int/2addr v2, v3

    iget v3, p2, Landroid/graphics/Insets;->right:I

    invoke-virtual {p0, v1}, Lapp/flux/phone/Main;->d(F)I

    move-result v1

    add-int/2addr v3, v1

    iget p2, p2, Landroid/graphics/Insets;->bottom:I

    const/high16 v1, 0x41a00000    # 20.0f

    invoke-virtual {p0, v1}, Lapp/flux/phone/Main;->d(F)I

    move-result v1

    add-int/2addr p2, v1

    invoke-virtual {p1, v0, v2, v3, p2}, Landroid/view/View;->setPadding(IIII)V

    .line 4679
    sget-object p1, Landroid/view/WindowInsets;->CONSUMED:Landroid/view/WindowInsets;

    return-object p1
.end method

.method synthetic lambda$212$app-flux-phone-Main()V
    .locals 1

    .line 4698
    const-string v0, "Preview only"

    invoke-virtual {p0, v0}, Lapp/flux/phone/Main;->toast(Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$213$app-flux-phone-Main(Landroid/app/Dialog;)V
    .locals 0

    .line 4704
    invoke-virtual {p1}, Landroid/app/Dialog;->dismiss()V

    .line 4705
    const-string p1, "Preview declined"

    invoke-virtual {p0, p1}, Lapp/flux/phone/Main;->toast(Ljava/lang/String;)V

    .line 4706
    return-void
.end method

.method synthetic lambda$214$app-flux-phone-Main(Landroid/app/Dialog;)V
    .locals 0

    .line 4708
    invoke-virtual {p1}, Landroid/app/Dialog;->dismiss()V

    .line 4709
    const-string p1, "Preview answered"

    invoke-virtual {p0, p1}, Lapp/flux/phone/Main;->toast(Ljava/lang/String;)V

    .line 4710
    return-void
.end method

.method synthetic lambda$215$app-flux-phone-Main(Lapp/flux/phone/Main$P;Ljava/lang/String;ZLandroid/app/Dialog;Landroid/widget/ImageView;[Lapp/flux/phone/Monogram;Landroid/view/View;Landroid/widget/TextView;)V
    .locals 10

    .line 4716
    move-object v9, p0

    if-nez p1, :cond_0

    :try_start_0
    invoke-static {}, Lapp/flux/phone/Sample;->scene()Landroid/graphics/Bitmap;

    move-result-object v0

    move v6, p3

    goto :goto_0

    :cond_0
    move-object v0, p2

    move v6, p3

    invoke-virtual {p0, p2, p3}, Lapp/flux/phone/Main;->readCover(Ljava/lang/String;Z)Landroid/graphics/Bitmap;

    move-result-object v0

    :goto_0
    move-object v5, v0

    .line 4715
    nop

    .line 4717
    nop

    .line 4718
    new-instance v0, Lapp/flux/phone/Main$$ExternalSyntheticLambda105;

    move-object v1, v0

    move-object v2, p0

    move-object v3, p4

    move-object v4, p5

    move v6, p3

    move-object v7, p1

    move-object/from16 v8, p6

    invoke-direct/range {v1 .. v8}, Lapp/flux/phone/Main$$ExternalSyntheticLambda105;-><init>(Lapp/flux/phone/Main;Landroid/app/Dialog;Landroid/widget/ImageView;Landroid/graphics/Bitmap;ZLapp/flux/phone/Main$P;[Lapp/flux/phone/Monogram;)V

    .line 4717
    invoke-virtual {p0, v0}, Lapp/flux/phone/Main;->runOnUiThread(Ljava/lang/Runnable;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 4723
    goto :goto_1

    :catch_0
    move-exception v0

    .line 4724
    nop

    .line 4725
    new-instance v0, Lapp/flux/phone/Main$$ExternalSyntheticLambda106;

    move-object/from16 v1, p7

    move-object/from16 v2, p8

    invoke-direct {v0, p0, v1, v2}, Lapp/flux/phone/Main$$ExternalSyntheticLambda106;-><init>(Lapp/flux/phone/Main;Landroid/view/View;Landroid/widget/TextView;)V

    .line 4724
    invoke-virtual {p0, v0}, Lapp/flux/phone/Main;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 4730
    :goto_1
    return-void
.end method

.method synthetic lambda$216$app-flux-phone-Main(Landroid/app/Dialog;Landroid/widget/ImageView;Landroid/graphics/Bitmap;ZLapp/flux/phone/Main$P;[Lapp/flux/phone/Monogram;)V
    .locals 0

    .line 4719
    invoke-virtual {p1}, Landroid/app/Dialog;->isShowing()Z

    move-result p1

    if-nez p1, :cond_0

    return-void

    .line 4720
    :cond_0
    invoke-virtual {p0, p2, p3, p4}, Lapp/flux/phone/Main;->setCover(Landroid/widget/ImageView;Landroid/graphics/Bitmap;Z)V

    .line 4721
    if-nez p5, :cond_1

    const/4 p1, 0x0

    aget-object p2, p6, p1

    if-eqz p2, :cond_1

    aget-object p1, p6, p1

    invoke-virtual {p1, p3}, Lapp/flux/phone/Monogram;->show(Landroid/graphics/Bitmap;)V

    .line 4722
    :cond_1
    return-void
.end method

.method synthetic lambda$217$app-flux-phone-Main(Landroid/view/View;Landroid/widget/TextView;)V
    .locals 1

    .line 4726
    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/view/View;->setBackgroundColor(I)V

    .line 4727
    iget p1, p0, Lapp/flux/phone/Main;->FG:I

    invoke-virtual {p2, p1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 4728
    return-void
.end method

.method synthetic lambda$218$app-flux-phone-Main([Landroid/widget/EditText;)V
    .locals 5

    .line 4750
    iget-object v0, p0, Lapp/flux/phone/Main;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    .line 4751
    const/4 v1, 0x0

    :goto_0
    const/4 v2, 0x3

    if-lt v1, v2, :cond_0

    .line 4755
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 4756
    return-void

    .line 4752
    :cond_0
    aget-object v2, p1, v1

    invoke-virtual {v2}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    .line 4753
    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_1

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "reply"

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-interface {v0, v3, v2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 4751
    :cond_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0
.end method

.method synthetic lambda$219$app-flux-phone-Main(Lapp/flux/phone/Main$P;)V
    .locals 0

    .line 4763
    invoke-virtual {p0, p1}, Lapp/flux/phone/Main;->preferredSim(Lapp/flux/phone/Main$P;)V

    return-void
.end method

.method synthetic lambda$22$app-flux-phone-Main(Landroid/view/View;)V
    .locals 0

    .line 696
    const/4 p1, 0x1

    invoke-virtual {p0, p1}, Lapp/flux/phone/Main;->searchMode(Z)V

    return-void
.end method

.method synthetic lambda$220$app-flux-phone-Main(Lapp/flux/phone/Main$P;)V
    .locals 3

    .line 4767
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "quick."

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p1, p1, Lapp/flux/phone/Main$P;->num:Ljava/lang/String;

    invoke-virtual {p0, p1}, Lapp/flux/phone/Main;->phoneKey(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, ""

    const/4 v1, 0x0

    const-string v2, "First quick reply"

    invoke-virtual {p0, p1, v2, v0, v1}, Lapp/flux/phone/Main;->editValue(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)V

    return-void
.end method

.method synthetic lambda$221$app-flux-phone-Main(Lapp/flux/phone/Main$P;)V
    .locals 0

    .line 4768
    invoke-virtual {p0, p1}, Lapp/flux/phone/Main;->consent(Lapp/flux/phone/Main$P;)V

    return-void
.end method

.method synthetic lambda$222$app-flux-phone-Main(Ljava/lang/String;)V
    .locals 1

    .line 4787
    iget-object v0, p0, Lapp/flux/phone/Main;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0, p1}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method

.method synthetic lambda$223$app-flux-phone-Main(Ljava/lang/String;ILapp/flux/phone/Main$P;)V
    .locals 1

    .line 4794
    iget-object v0, p0, Lapp/flux/phone/Main;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0, p1, p2}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 4795
    invoke-virtual {p0, p3}, Lapp/flux/phone/Main;->simulate(Lapp/flux/phone/Main$P;)V

    .line 4796
    return-void
.end method

.method synthetic lambda$224$app-flux-phone-Main(Lapp/flux/phone/Main$P;)V
    .locals 0

    .line 4798
    invoke-virtual {p0, p1}, Lapp/flux/phone/Main;->simulate(Lapp/flux/phone/Main$P;)V

    return-void
.end method

.method synthetic lambda$226$app-flux-phone-Main(Landroid/content/DialogInterface;I)V
    .locals 1

    .line 4833
    nop

    .line 4834
    new-instance p1, Landroid/content/Intent;

    const-string p2, "android.intent.action.CREATE_DOCUMENT"

    invoke-direct {p1, p2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 4835
    const-string p2, "application/zip"

    invoke-virtual {p1, p2}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object p1

    .line 4836
    const-string p2, "android.intent.category.OPENABLE"

    invoke-virtual {p1, p2}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object p1

    .line 4837
    const-string p2, "android.intent.extra.TITLE"

    const-string v0, "FluxPhone-archive.zip"

    invoke-virtual {p1, p2, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object p1

    .line 4838
    nop

    .line 4833
    const/16 p2, 0xeb

    invoke-virtual {p0, p1, p2}, Lapp/flux/phone/Main;->startActivityForResult(Landroid/content/Intent;I)V

    .line 4838
    return-void
.end method

.method synthetic lambda$227$app-flux-phone-Main(Landroid/net/Uri;)V
    .locals 0

    .line 4856
    invoke-virtual {p0, p1}, Lapp/flux/phone/Main;->archive(Landroid/net/Uri;)V

    return-void
.end method

.method synthetic lambda$228$app-flux-phone-Main(Landroid/net/Uri;)V
    .locals 13

    .line 4862
    const-string v0, "UTF-8"

    const-string v1, " "

    .line 4863
    const/4 v2, 0x0

    :try_start_0
    new-instance v3, Ljava/util/zip/ZipOutputStream;

    invoke-virtual {p0}, Lapp/flux/phone/Main;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v4

    invoke-virtual {v4, p1}, Landroid/content/ContentResolver;->openOutputStream(Landroid/net/Uri;)Ljava/io/OutputStream;

    move-result-object p1

    invoke-direct {v3, p1}, Ljava/util/zip/ZipOutputStream;-><init>(Ljava/io/OutputStream;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 4862
    nop

    .line 4864
    :try_start_1
    iget-object p1, p0, Lapp/flux/phone/Main;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {p1}, Landroid/content/SharedPreferences;->getAll()Ljava/util/Map;

    move-result-object p1

    .line 4865
    new-instance v4, Lorg/json/JSONObject;

    invoke-direct {v4}, Lorg/json/JSONObject;-><init>()V

    .line 4866
    new-instance v5, Lorg/json/JSONObject;

    invoke-direct {v5}, Lorg/json/JSONObject;-><init>()V

    .line 4867
    const-string v6, "format"

    const-string v7, "FluxPhone1"

    invoke-virtual {v5, v6, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 4869
    new-instance v6, Ljava/util/HashSet;

    const-string v7, "snap sticky compactNav photoTone kinetic showRecordings dynamic black firstOnly slowPill collapse favBox expandRows floating blur cover swipe slide t9 compact denseList edge cropCover floatCall minimize wave index twoRows stats navOrder controls accent"

    invoke-virtual {v7, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v7

    invoke-static {v7}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v7

    invoke-direct {v6, v7}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    .line 4868
    nop

    .line 4870
    const-string v7, "motionStyle:0:2 rowStyle:0:2 keyStyle:0:2 hand:0:2 keySize:48:76 keyGap:3:12 tileStyle:0:2 timerStyle:0:2 posterZoom:100:160 posterX:-25:25 posterY:-25:25 theme:0:2 weight:500:900 round:40:140 motion:50:160 shape:0:7 favoriteShape:0:7 incomingShape:0:7 height:62:98 avatar:36:60 space:0:12 callShape:0:2 ringMode:0:3 buzz:0:2 callBuzz:0:2 keyBuzz:0:2 gestureBuzz:0:2 outLook:0:3 inLook:0:3 tileSize:56:84 nameSize:24:48 nameOffset:0:80 blurRadius:2:48 brightness:20:100 rings:1:5 stroke:6:36 period:900:4000"

    invoke-virtual {v7, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v1

    array-length v7, v1

    const/4 v8, 0x0

    move v9, v8

    :goto_0
    if-lt v9, v7, :cond_8

    .line 4871
    nop

    .line 4872
    invoke-interface {p1}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    move v7, v8

    :cond_0
    :goto_1
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-nez v9, :cond_4

    .line 4885
    nop

    .line 4886
    nop

    .line 4887
    const-string p1, "settings.json"

    .line 4888
    new-instance v1, Ljava/io/ByteArrayInputStream;

    invoke-virtual {v5}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5, v0}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v5

    invoke-direct {v1, v5}, Ljava/io/ByteArrayInputStream;-><init>([B)V

    .line 4885
    invoke-virtual {p0, v3, p1, v1}, Lapp/flux/phone/Main;->entry(Ljava/util/zip/ZipOutputStream;Ljava/lang/String;Ljava/io/InputStream;)V

    .line 4889
    nop

    .line 4890
    nop

    .line 4891
    const-string p1, "personal.json"

    .line 4892
    new-instance v1, Ljava/io/ByteArrayInputStream;

    invoke-virtual {v4}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4, v0}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v0

    invoke-direct {v1, v0}, Ljava/io/ByteArrayInputStream;-><init>([B)V

    .line 4889
    invoke-virtual {p0, v3, p1, v1}, Lapp/flux/phone/Main;->entry(Ljava/util/zip/ZipOutputStream;Ljava/lang/String;Ljava/io/InputStream;)V

    .line 4893
    invoke-virtual {p0}, Lapp/flux/phone/Main;->myPhoto()Ljava/io/File;

    move-result-object p1

    invoke-virtual {p1}, Ljava/io/File;->exists()Z

    move-result p1

    if-eqz p1, :cond_1

    .line 4894
    const-string p1, "profile.jpg"

    new-instance v0, Ljava/io/FileInputStream;

    invoke-virtual {p0}, Lapp/flux/phone/Main;->myPhoto()Ljava/io/File;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    invoke-virtual {p0, v3, p1, v0}, Lapp/flux/phone/Main;->entry(Ljava/util/zip/ZipOutputStream;Ljava/lang/String;Ljava/io/InputStream;)V

    .line 4895
    :cond_1
    invoke-static {p0}, Lapp/flux/phone/Recorder;->library(Landroid/content/Context;)Ljava/io/File;

    move-result-object p1

    new-instance v0, Lapp/flux/phone/Main$$ExternalSyntheticLambda45;

    invoke-direct {v0}, Lapp/flux/phone/Main$$ExternalSyntheticLambda45;-><init>()V

    invoke-virtual {p1, v0}, Ljava/io/File;->listFiles(Ljava/io/FilenameFilter;)[Ljava/io/File;

    move-result-object p1

    .line 4896
    if-eqz p1, :cond_3

    .line 4897
    array-length v0, p1

    :goto_2
    if-lt v8, v0, :cond_2

    goto :goto_3

    :cond_2
    aget-object v1, p1, v8

    .line 4898
    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "recordings/"

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    new-instance v5, Ljava/io/FileInputStream;

    invoke-direct {v5, v1}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    invoke-virtual {p0, v3, v4, v5}, Lapp/flux/phone/Main;->entry(Ljava/util/zip/ZipOutputStream;Ljava/lang/String;Ljava/io/InputStream;)V

    .line 4897
    add-int/lit8 v8, v8, 0x1

    goto :goto_2

    .line 4899
    :cond_3
    :goto_3
    invoke-virtual {v3}, Ljava/util/zip/ZipOutputStream;->finish()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 4900
    :try_start_2
    invoke-virtual {v3}, Ljava/util/zip/ZipOutputStream;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 4904
    new-instance p1, Lapp/flux/phone/Main$$ExternalSyntheticLambda47;

    invoke-direct {p1, p0}, Lapp/flux/phone/Main$$ExternalSyntheticLambda47;-><init>(Lapp/flux/phone/Main;)V

    invoke-virtual {p0, p1}, Lapp/flux/phone/Main;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 4905
    return-void

    .line 4872
    :cond_4
    :try_start_3
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/String;

    .line 4873
    invoke-interface {v6, v9}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_5

    invoke-interface {p1, v9}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v10

    invoke-virtual {v5, v9, v10}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    goto/16 :goto_1

    .line 4874
    :cond_5
    const-string v10, "poster."

    invoke-virtual {v9, v10}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v10

    if-eqz v10, :cond_7

    .line 4875
    new-instance v10, Ljava/lang/StringBuilder;

    const-string v11, "posters/"

    invoke-direct {v10, v11}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    add-int/lit8 v7, v7, 0x1

    invoke-virtual {v10, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v10

    const-string v11, ".image"

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    .line 4876
    nop

    .line 4877
    nop

    .line 4878
    nop

    .line 4879
    invoke-virtual {p0}, Lapp/flux/phone/Main;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v11

    invoke-interface {p1, v9}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Ljava/lang/String;

    invoke-static {v12}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v12

    invoke-virtual {v11, v12}, Landroid/content/ContentResolver;->openInputStream(Landroid/net/Uri;)Ljava/io/InputStream;

    move-result-object v11

    .line 4876
    invoke-virtual {p0, v3, v10, v11}, Lapp/flux/phone/Main;->entry(Ljava/util/zip/ZipOutputStream;Ljava/lang/String;Ljava/io/InputStream;)V

    .line 4880
    invoke-virtual {v4, v9, v10}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 4881
    :cond_6
    goto/16 :goto_1

    :cond_7
    const-string v10, "consent."

    invoke-virtual {v9, v10}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v10

    if-nez v10, :cond_6

    .line 4882
    const-string v10, "sim."

    invoke-virtual {v9, v10}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v10

    if-nez v10, :cond_0

    .line 4883
    const-string v10, "autoCapture"

    invoke-virtual {v9, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-nez v10, :cond_0

    invoke-interface {p1, v9}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v10

    invoke-virtual {v4, v9, v10}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    goto/16 :goto_1

    .line 4870
    :cond_8
    aget-object v10, v1, v9

    const-string v11, ":"

    invoke-virtual {v10, v11}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v10

    aget-object v10, v10, v8

    invoke-interface {v6, v10}, Ljava/util/Set;->add(Ljava/lang/Object;)Z
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    add-int/lit8 v9, v9, 0x1

    goto/16 :goto_0

    .line 4900
    :catchall_0
    move-exception p1

    move-object v2, p1

    :try_start_4
    invoke-virtual {v3}, Ljava/util/zip/ZipOutputStream;->close()V

    throw v2
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    :catchall_1
    move-exception p1

    if-eqz v2, :cond_a

    if-eq v2, p1, :cond_9

    :try_start_5
    invoke-virtual {v2, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_9
    move-object p1, v2

    :cond_a
    throw p1
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_0

    :catch_0
    move-exception p1

    .line 4901
    new-instance p1, Lapp/flux/phone/Main$$ExternalSyntheticLambda46;

    invoke-direct {p1, p0}, Lapp/flux/phone/Main$$ExternalSyntheticLambda46;-><init>(Lapp/flux/phone/Main;)V

    invoke-virtual {p0, p1}, Lapp/flux/phone/Main;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 4902
    return-void
.end method

.method synthetic lambda$23$app-flux-phone-Main(Landroid/view/View;)V
    .locals 2

    .line 699
    iget-object p1, p0, Lapp/flux/phone/Main;->query:Landroid/widget/EditText;

    invoke-virtual {p1}, Landroid/widget/EditText;->requestFocus()Z

    .line 700
    const-class p1, Landroid/view/inputmethod/InputMethodManager;

    invoke-virtual {p0, p1}, Lapp/flux/phone/Main;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/view/inputmethod/InputMethodManager;

    iget-object v0, p0, Lapp/flux/phone/Main;->query:Landroid/widget/EditText;

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/view/inputmethod/InputMethodManager;->showSoftInput(Landroid/view/View;I)Z

    .line 701
    return-void
.end method

.method synthetic lambda$230$app-flux-phone-Main()V
    .locals 1

    .line 4901
    const-string v0, "Incomplete export. Check storage and poster access."

    invoke-virtual {p0, v0}, Lapp/flux/phone/Main;->toast(Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$231$app-flux-phone-Main()V
    .locals 1

    .line 4904
    const-string v0, "Personal archive saved"

    invoke-virtual {p0, v0}, Lapp/flux/phone/Main;->toast(Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$233$app-flux-phone-Main()V
    .locals 3

    .line 4915
    nop

    .line 4916
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.intent.action.CREATE_DOCUMENT"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 4917
    const-string v1, "application/json"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    .line 4918
    const-string v1, "android.intent.category.OPENABLE"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    .line 4919
    const-string v1, "android.intent.extra.TITLE"

    const-string v2, "FluxPhone-settings.json"

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    .line 4920
    nop

    .line 4915
    const/16 v1, 0x5c

    invoke-virtual {p0, v0, v1}, Lapp/flux/phone/Main;->startActivityForResult(Landroid/content/Intent;I)V

    .line 4920
    return-void
.end method

.method synthetic lambda$234$app-flux-phone-Main()V
    .locals 2

    .line 4925
    nop

    .line 4926
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.intent.action.OPEN_DOCUMENT"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 4927
    const-string v1, "application/json"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    .line 4928
    const-string v1, "android.intent.category.OPENABLE"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    .line 4929
    nop

    .line 4925
    const/16 v1, 0x5d

    invoke-virtual {p0, v0, v1}, Lapp/flux/phone/Main;->startActivityForResult(Landroid/content/Intent;I)V

    .line 4929
    return-void
.end method

.method synthetic lambda$235$app-flux-phone-Main(ZLandroid/net/Uri;)V
    .locals 18

    .line 4962
    move-object/from16 v1, p0

    move/from16 v2, p1

    move-object/from16 v0, p2

    const-string v3, "motionStyle:0:2 rowStyle:0:2 keyStyle:0:2 hand:0:2 keySize:48:76 keyGap:3:12 tileStyle:0:2 timerStyle:0:2 posterZoom:100:160 posterX:-25:25 posterY:-25:25 theme:0:2 weight:500:900 round:40:140 motion:50:160 shape:0:7 favoriteShape:0:7 incomingShape:0:7 height:62:98 avatar:36:60 space:0:12 callShape:0:2 ringMode:0:3 buzz:0:2 callBuzz:0:2 keyBuzz:0:2 gestureBuzz:0:2 outLook:0:3 inLook:0:3 tileSize:56:84 nameSize:24:48 nameOffset:0:80 blurRadius:2:48 brightness:20:100 rings:1:5 stroke:6:36 period:900:4000"

    const-string v4, "controls"

    const-string v5, "navOrder"

    const-string v6, "accent"

    const-string v7, " "

    :try_start_0
    new-instance v8, Ljava/util/ArrayList;

    .line 4963
    const-string v9, "snap sticky compactNav photoTone kinetic showRecordings dynamic black firstOnly slowPill collapse favBox expandRows floating blur cover swipe slide t9 compact denseList edge cropCover floatCall minimize wave index twoRows stats accent navOrder controls"

    invoke-virtual {v9, v7}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v9

    invoke-static {v9}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v9

    .line 4962
    invoke-direct {v8, v9}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 4961
    nop

    .line 4964
    invoke-virtual {v3, v7}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v9

    array-length v10, v9
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    const/4 v12, 0x0

    :goto_0
    const-string v13, ":"

    if-lt v12, v10, :cond_17

    .line 4965
    const/4 v9, 0x2

    const-string v10, "UTF-8"

    const-string v12, "FluxPhone1"

    const-string v14, "format"

    if-eqz v2, :cond_6

    .line 4966
    :try_start_1
    new-instance v3, Lorg/json/JSONObject;

    invoke-direct {v3}, Lorg/json/JSONObject;-><init>()V

    .line 4967
    invoke-virtual {v3, v14, v12}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 4968
    iget-object v4, v1, Lapp/flux/phone/Main;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v4}, Landroid/content/SharedPreferences;->getAll()Ljava/util/Map;

    move-result-object v4

    .line 4969
    invoke-interface {v8}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :cond_0
    :goto_1
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    if-nez v6, :cond_5

    .line 4970
    :try_start_2
    invoke-virtual/range {p0 .. p0}, Lapp/flux/phone/Main;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v4

    const-string v5, "wt"

    invoke-virtual {v4, v0, v5}, Landroid/content/ContentResolver;->openOutputStream(Landroid/net/Uri;Ljava/lang/String;)Ljava/io/OutputStream;

    move-result-object v4
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    .line 4971
    :try_start_3
    invoke-virtual {v3, v9}, Lorg/json/JSONObject;->toString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0, v10}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v0

    invoke-virtual {v4, v0}, Ljava/io/OutputStream;->write([B)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 4972
    if-eqz v4, :cond_1

    :try_start_4
    invoke-virtual {v4}, Ljava/io/OutputStream;->close()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    .line 4973
    :cond_1
    :try_start_5
    new-instance v0, Lapp/flux/phone/Main$$ExternalSyntheticLambda31;

    invoke-direct {v0, v1}, Lapp/flux/phone/Main$$ExternalSyntheticLambda31;-><init>(Lapp/flux/phone/Main;)V

    invoke-virtual {v1, v0}, Lapp/flux/phone/Main;->runOnUiThread(Ljava/lang/Runnable;)V
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_0

    .line 4974
    return-void

    .line 4972
    :catchall_0
    move-exception v0

    move-object v15, v0

    if-eqz v4, :cond_2

    :try_start_6
    invoke-virtual {v4}, Ljava/io/OutputStream;->close()V

    :cond_2
    throw v15
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_1

    :catchall_1
    move-exception v0

    goto :goto_2

    :catchall_2
    move-exception v0

    const/4 v15, 0x0

    :goto_2
    if-eqz v15, :cond_3

    if-eq v15, v0, :cond_4

    :try_start_7
    invoke-virtual {v15, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    goto :goto_3

    :cond_3
    move-object v15, v0

    :cond_4
    :goto_3
    throw v15

    .line 4969
    :cond_5
    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    invoke-interface {v4, v6}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_0

    invoke-interface {v4, v6}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    invoke-virtual {v3, v6, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    goto :goto_1

    .line 4976
    :cond_6
    new-instance v15, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v15}, Ljava/io/ByteArrayOutputStream;-><init>()V
    :try_end_7
    .catch Ljava/lang/Exception; {:try_start_7 .. :try_end_7} :catch_0

    .line 4977
    :try_start_8
    invoke-virtual/range {p0 .. p0}, Lapp/flux/phone/Main;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v9

    invoke-virtual {v9, v0}, Landroid/content/ContentResolver;->openInputStream(Landroid/net/Uri;)Ljava/io/InputStream;

    move-result-object v9
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_5

    .line 4978
    const/16 v0, 0x800

    :try_start_9
    new-array v0, v0, [B

    .line 4980
    nop

    :goto_4
    invoke-virtual {v9, v0}, Ljava/io/InputStream;->read([B)I

    move-result v11
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_3

    const/4 v2, -0x1

    if-ne v11, v2, :cond_12

    .line 4984
    if-eqz v9, :cond_7

    :try_start_a
    invoke-virtual {v9}, Ljava/io/InputStream;->close()V
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_5

    .line 4985
    :cond_7
    :try_start_b
    new-instance v0, Lorg/json/JSONObject;

    invoke-virtual {v15, v10}, Ljava/io/ByteArrayOutputStream;->toString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v2}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 4986
    invoke-virtual {v0, v14}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v12, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_11

    .line 4987
    iget-object v2, v1, Lapp/flux/phone/Main;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v2}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    .line 4988
    invoke-interface {v8}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v8

    :goto_5
    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-nez v9, :cond_10

    .line 4989
    const-string v8, "snap sticky compactNav photoTone kinetic showRecordings dynamic black firstOnly slowPill collapse favBox expandRows floating blur cover swipe slide t9 compact denseList edge cropCover floatCall minimize wave index twoRows stats"

    invoke-virtual {v8, v7}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v8

    array-length v9, v8

    const/4 v10, 0x0

    :goto_6
    if-lt v10, v9, :cond_e

    .line 4991
    invoke-virtual {v3, v7}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v3

    array-length v7, v3

    const/4 v8, 0x0

    :goto_7
    if-lt v8, v7, :cond_b

    .line 5000
    invoke-virtual {v0, v6}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_8

    invoke-virtual {v0, v6}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v3

    const/high16 v7, -0x1000000

    or-int/2addr v3, v7

    invoke-interface {v2, v6, v3}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    .line 5001
    :cond_8
    invoke-virtual {v0, v5}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_9

    .line 5002
    invoke-virtual {v0, v5}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lapp/flux/phone/Layouts;->nav(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-interface {v2, v5, v3}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 5003
    :cond_9
    invoke-virtual {v0, v4}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_a

    .line 5004
    invoke-virtual {v0, v4}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lapp/flux/phone/Controls;->valid(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-interface {v2, v4, v0}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 5005
    :cond_a
    nop

    .line 5006
    new-instance v0, Lapp/flux/phone/Main$$ExternalSyntheticLambda32;

    invoke-direct {v0, v1, v2}, Lapp/flux/phone/Main$$ExternalSyntheticLambda32;-><init>(Lapp/flux/phone/Main;Landroid/content/SharedPreferences$Editor;)V

    .line 5005
    invoke-virtual {v1, v0}, Lapp/flux/phone/Main;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 5022
    goto/16 :goto_b

    .line 4991
    :cond_b
    aget-object v9, v3, v8

    .line 4992
    invoke-virtual {v9, v13}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v9

    .line 4993
    const/4 v10, 0x0

    aget-object v11, v9, v10

    .line 4994
    invoke-virtual {v0, v11}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v10

    if-nez v10, :cond_c

    const/16 v16, 0x2

    goto :goto_8

    .line 4995
    :cond_c
    invoke-virtual {v0, v11}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v10

    .line 4996
    const/4 v12, 0x1

    aget-object v12, v9, v12

    invoke-static {v12}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v12

    if-lt v10, v12, :cond_d

    const/16 v16, 0x2

    aget-object v9, v9, v16

    invoke-static {v9}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v9

    if-gt v10, v9, :cond_d

    .line 4998
    invoke-interface {v2, v11, v10}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    .line 4991
    :goto_8
    add-int/lit8 v8, v8, 0x1

    goto :goto_7

    .line 4997
    :cond_d
    new-instance v0, Ljava/lang/IllegalArgumentException;

    invoke-direct {v0}, Ljava/lang/IllegalArgumentException;-><init>()V

    throw v0

    .line 4989
    :cond_e
    const/16 v16, 0x2

    aget-object v11, v8, v10

    .line 4990
    invoke-virtual {v0, v11}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v12

    if-eqz v12, :cond_f

    invoke-virtual {v0, v11}, Lorg/json/JSONObject;->getBoolean(Ljava/lang/String;)Z

    move-result v12

    invoke-interface {v2, v11, v12}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    .line 4989
    :cond_f
    add-int/lit8 v10, v10, 0x1

    goto/16 :goto_6

    .line 4988
    :cond_10
    const/16 v16, 0x2

    invoke-interface {v8}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/String;

    invoke-interface {v2, v9}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    goto/16 :goto_5

    .line 4986
    :cond_11
    new-instance v0, Ljava/lang/IllegalArgumentException;

    invoke-direct {v0}, Ljava/lang/IllegalArgumentException;-><init>()V

    throw v0
    :try_end_b
    .catch Ljava/lang/Exception; {:try_start_b .. :try_end_b} :catch_0

    .line 4981
    :cond_12
    const/16 v16, 0x2

    :try_start_c
    invoke-virtual {v15}, Ljava/io/ByteArrayOutputStream;->size()I

    move-result v2

    add-int/2addr v2, v11

    move-object/from16 v17, v3

    const v3, 0x8000

    if-gt v2, v3, :cond_13

    .line 4982
    const/4 v2, 0x0

    invoke-virtual {v15, v0, v2, v11}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    move/from16 v2, p1

    move-object/from16 v3, v17

    goto/16 :goto_4

    .line 4981
    :cond_13
    new-instance v0, Ljava/io/IOException;

    invoke-direct {v0}, Ljava/io/IOException;-><init>()V

    throw v0
    :try_end_c
    .catchall {:try_start_c .. :try_end_c} :catchall_3

    .line 4984
    :catchall_3
    move-exception v0

    move-object v15, v0

    if-eqz v9, :cond_14

    :try_start_d
    invoke-virtual {v9}, Ljava/io/InputStream;->close()V

    :cond_14
    throw v15
    :try_end_d
    .catchall {:try_start_d .. :try_end_d} :catchall_4

    :catchall_4
    move-exception v0

    goto :goto_9

    :catchall_5
    move-exception v0

    const/4 v15, 0x0

    :goto_9
    if-eqz v15, :cond_15

    if-eq v15, v0, :cond_16

    :try_start_e
    invoke-virtual {v15, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    goto :goto_a

    :cond_15
    move-object v15, v0

    :cond_16
    :goto_a
    throw v15

    .line 4964
    :cond_17
    move-object/from16 v17, v3

    aget-object v2, v9, v12

    invoke-virtual {v2, v13}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x0

    aget-object v2, v2, v3

    invoke-interface {v8, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_e
    .catch Ljava/lang/Exception; {:try_start_e .. :try_end_e} :catch_0

    add-int/lit8 v12, v12, 0x1

    move/from16 v2, p1

    move-object/from16 v3, v17

    goto/16 :goto_0

    .line 5022
    :catch_0
    move-exception v0

    .line 5023
    nop

    .line 5024
    new-instance v0, Lapp/flux/phone/Main$$ExternalSyntheticLambda33;

    move/from16 v2, p1

    invoke-direct {v0, v1, v2}, Lapp/flux/phone/Main$$ExternalSyntheticLambda33;-><init>(Lapp/flux/phone/Main;Z)V

    .line 5023
    invoke-virtual {v1, v0}, Lapp/flux/phone/Main;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 5028
    :goto_b
    return-void
.end method

.method synthetic lambda$236$app-flux-phone-Main()V
    .locals 1

    .line 4973
    const-string v0, "Settings exported"

    invoke-virtual {p0, v0}, Lapp/flux/phone/Main;->toast(Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$237$app-flux-phone-Main(Landroid/content/SharedPreferences$Editor;)V
    .locals 2

    .line 5007
    invoke-virtual {p0}, Lapp/flux/phone/Main;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_0

    invoke-virtual {p0}, Lapp/flux/phone/Main;->isDestroyed()Z

    move-result v0

    if-nez v0, :cond_0

    .line 5008
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 5009
    const-string v1, "Replace current preferences?"

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 5011
    nop

    .line 5010
    const-string v1, "This will restore your layout, colors, gestures and call controls. Personal data stays on this device."

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 5014
    nop

    .line 5015
    new-instance v1, Lapp/flux/phone/Main$$ExternalSyntheticLambda192;

    invoke-direct {v1, p0, p1}, Lapp/flux/phone/Main$$ExternalSyntheticLambda192;-><init>(Lapp/flux/phone/Main;Landroid/content/SharedPreferences$Editor;)V

    .line 5013
    const-string p1, "Restore"

    invoke-virtual {v0, p1, v1}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 5019
    const-string v0, "Cancel"

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 5020
    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    .line 5021
    :cond_0
    return-void
.end method

.method synthetic lambda$238$app-flux-phone-Main(Landroid/content/SharedPreferences$Editor;Landroid/content/DialogInterface;I)V
    .locals 0

    .line 5016
    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 5017
    invoke-virtual {p0}, Lapp/flux/phone/Main;->recreate()V

    .line 5018
    return-void
.end method

.method synthetic lambda$239$app-flux-phone-Main(Z)V
    .locals 0

    .line 5025
    nop

    .line 5026
    if-eqz p1, :cond_0

    const-string p1, "Could not export settings"

    goto :goto_0

    :cond_0
    const-string p1, "Cannot read this Flux Phone backup"

    .line 5025
    :goto_0
    invoke-virtual {p0, p1}, Lapp/flux/phone/Main;->toast(Ljava/lang/String;)V

    .line 5026
    return-void
.end method

.method synthetic lambda$24$app-flux-phone-Main(FLandroid/animation/ValueAnimator;)V
    .locals 3

    .line 732
    invoke-virtual {p2}, Landroid/animation/ValueAnimator;->getAnimatedValue()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/lang/Float;

    invoke-virtual {p2}, Ljava/lang/Float;->floatValue()F

    move-result p2

    iput p2, p0, Lapp/flux/phone/Main;->cut:F

    .line 733
    iget-object p2, p0, Lapp/flux/phone/Main;->fab:Landroid/widget/LinearLayout;

    const/4 v0, 0x0

    invoke-virtual {p2, v0}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object p2

    iget v1, p0, Lapp/flux/phone/Main;->cut:F

    invoke-virtual {p2, v1}, Landroid/view/View;->setTranslationX(F)V

    .line 734
    iget-object p2, p0, Lapp/flux/phone/Main;->fabLabel:Landroid/widget/TextView;

    iget v1, p0, Lapp/flux/phone/Main;->cut:F

    invoke-virtual {p2, v1}, Landroid/widget/TextView;->setTranslationX(F)V

    .line 735
    iget-object p2, p0, Lapp/flux/phone/Main;->fabLabel:Landroid/widget/TextView;

    const v1, 0x3fe66666    # 1.8f

    iget v2, p0, Lapp/flux/phone/Main;->cut:F

    mul-float/2addr v2, v1

    div-float/2addr v2, p1

    const/high16 p1, 0x3f800000    # 1.0f

    sub-float/2addr p1, v2

    const/4 v1, 0x0

    invoke-static {v1, p1}, Ljava/lang/Math;->max(FF)F

    move-result p1

    invoke-virtual {p2, p1}, Landroid/widget/TextView;->setAlpha(F)V

    .line 736
    iget-object p1, p0, Lapp/flux/phone/Main;->floatRow:Landroid/widget/LinearLayout;

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object p1

    iget p2, p0, Lapp/flux/phone/Main;->cut:F

    invoke-virtual {p1, p2}, Landroid/view/View;->setTranslationX(F)V

    .line 737
    iget-object p1, p0, Lapp/flux/phone/Main;->fab:Landroid/widget/LinearLayout;

    invoke-virtual {p1}, Landroid/widget/LinearLayout;->invalidateOutline()V

    .line 738
    return-void
.end method

.method synthetic lambda$240$app-flux-phone-Main(I)V
    .locals 16

    .line 5085
    move-object/from16 v0, p0

    invoke-virtual/range {p0 .. p0}, Lapp/flux/phone/Main;->cleanAudio()V

    .line 5086
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 5087
    invoke-static/range {p0 .. p0}, Lapp/flux/phone/Recorder;->library(Landroid/content/Context;)Ljava/io/File;

    move-result-object v2

    new-instance v3, Lapp/flux/phone/Main$$ExternalSyntheticLambda225;

    invoke-direct {v3}, Lapp/flux/phone/Main$$ExternalSyntheticLambda225;-><init>()V

    invoke-virtual {v2, v3}, Ljava/io/File;->listFiles(Ljava/io/FilenameFilter;)[Ljava/io/File;

    move-result-object v2

    .line 5088
    if-eqz v2, :cond_5

    .line 5089
    new-instance v3, Lapp/flux/phone/Main$$ExternalSyntheticLambda226;

    invoke-direct {v3}, Lapp/flux/phone/Main$$ExternalSyntheticLambda226;-><init>()V

    invoke-static {v2, v3}, Ljava/util/Arrays;->sort([Ljava/lang/Object;Ljava/util/Comparator;)V

    .line 5090
    invoke-static/range {p0 .. p0}, Landroid/text/format/DateFormat;->getTimeFormat(Landroid/content/Context;)Ljava/text/DateFormat;

    move-result-object v3

    .line 5092
    const/4 v4, 0x2

    invoke-static {v4}, Ljava/text/DateFormat;->getDateInstance(I)Ljava/text/DateFormat;

    move-result-object v4

    .line 5091
    nop

    .line 5093
    array-length v5, v2

    const/4 v7, 0x0

    :goto_0
    if-lt v7, v5, :cond_0

    goto/16 :goto_3

    :cond_0
    aget-object v8, v2, v7

    .line 5094
    invoke-virtual {v8}, Ljava/io/File;->isFile()Z

    move-result v9

    if-nez v9, :cond_1

    const/4 v10, 0x0

    goto/16 :goto_2

    .line 5095
    :cond_1
    new-instance v9, Lapp/flux/phone/Main$P;

    invoke-virtual {v0, v8}, Lapp/flux/phone/Main;->clipTitle(Ljava/io/File;)Ljava/lang/String;

    move-result-object v10

    const/4 v11, 0x0

    const-string v12, ""

    invoke-direct {v9, v10, v12, v11}, Lapp/flux/phone/Main$P;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 5096
    iput-object v8, v9, Lapp/flux/phone/Main$P;->clip:Ljava/io/File;

    .line 5097
    nop

    .line 5099
    new-instance v10, Ljava/lang/StringBuilder;

    iget-object v11, v9, Lapp/flux/phone/Main$P;->name:Ljava/lang/String;

    invoke-static {v11}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v11

    invoke-direct {v10, v11}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 5100
    const-string v11, " "

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    .line 5101
    iget-object v13, v0, Lapp/flux/phone/Main;->prefs:Landroid/content/SharedPreferences;

    new-instance v14, Ljava/lang/StringBuilder;

    const-string v15, "sourceName."

    invoke-direct {v14, v15}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v8}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v14, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-interface {v13, v6, v12}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v10, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    .line 5102
    invoke-virtual {v6, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    .line 5103
    iget-object v10, v0, Lapp/flux/phone/Main;->prefs:Landroid/content/SharedPreferences;

    new-instance v11, Ljava/lang/StringBuilder;

    const-string v13, "text."

    invoke-direct {v11, v13}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v8}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v11, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    invoke-interface {v10, v11, v12}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v6, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    .line 5099
    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    .line 5098
    invoke-static {v6}, Lapp/flux/phone/Insights;->norm(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    .line 5097
    iput-object v6, v9, Lapp/flux/phone/Main$P;->matchKey:Ljava/lang/String;

    .line 5104
    invoke-virtual {v8}, Ljava/io/File;->lastModified()J

    move-result-wide v10

    iput-wide v10, v9, Lapp/flux/phone/Main$P;->date:J

    .line 5105
    new-instance v6, Ljava/util/Date;

    iget-wide v10, v9, Lapp/flux/phone/Main$P;->date:J

    invoke-direct {v6, v10, v11}, Ljava/util/Date;-><init>(J)V

    .line 5106
    nop

    .line 5107
    iget-object v10, v0, Lapp/flux/phone/Main;->prefs:Landroid/content/SharedPreferences;

    new-instance v11, Ljava/lang/StringBuilder;

    const-string v12, "pin."

    invoke-direct {v11, v12}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v8}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    const/4 v12, 0x0

    invoke-interface {v10, v11, v12}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v10

    const-string v11, "folder"

    if-eqz v10, :cond_2

    .line 5108
    const-string v10, "Pinned"

    goto :goto_1

    .line 5109
    :cond_2
    iget-object v10, v0, Lapp/flux/phone/Main;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v10, v11, v12}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v10

    if-eqz v10, :cond_3

    .line 5110
    iget-object v10, v0, Lapp/flux/phone/Main;->prefs:Landroid/content/SharedPreferences;

    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12, v15}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v8}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    const-string v13, "Other recordings"

    invoke-interface {v10, v12, v13}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    goto :goto_1

    .line 5111
    :cond_3
    invoke-virtual {v4, v6}, Ljava/text/DateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v10

    .line 5106
    :goto_1
    iput-object v10, v9, Lapp/flux/phone/Main$P;->group:Ljava/lang/String;

    .line 5112
    nop

    .line 5113
    new-instance v10, Ljava/lang/StringBuilder;

    invoke-virtual {v3, v6}, Ljava/text/DateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v12

    invoke-static {v12}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v12

    invoke-direct {v10, v12}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 5114
    const-string v12, "   \u00b7   "

    invoke-virtual {v10, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    .line 5115
    invoke-virtual {v8}, Ljava/io/File;->length()J

    move-result-wide v12

    invoke-static {v0, v12, v13}, Landroid/text/format/Formatter;->formatShortFileSize(Landroid/content/Context;J)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v10, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    .line 5113
    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    .line 5112
    iput-object v8, v9, Lapp/flux/phone/Main$P;->info:Ljava/lang/String;

    .line 5116
    iget-object v8, v0, Lapp/flux/phone/Main;->prefs:Landroid/content/SharedPreferences;

    const/4 v10, 0x0

    invoke-interface {v8, v11, v10}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v8

    if-eqz v8, :cond_4

    .line 5117
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-virtual {v4, v6}, Ljava/text/DateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v11

    invoke-static {v11}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v11

    invoke-direct {v8, v11}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v11, "  \u00b7  "

    invoke-virtual {v8, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v3, v6}, Ljava/text/DateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v8, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    iput-object v6, v9, Lapp/flux/phone/Main$P;->info:Ljava/lang/String;

    .line 5118
    :cond_4
    invoke-interface {v1, v9}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 5093
    :goto_2
    add-int/lit8 v7, v7, 0x1

    goto/16 :goto_0

    .line 5121
    :cond_5
    :goto_3
    nop

    .line 5122
    new-instance v2, Lapp/flux/phone/Main$$ExternalSyntheticLambda227;

    move/from16 v3, p1

    invoke-direct {v2, v0, v3, v1}, Lapp/flux/phone/Main$$ExternalSyntheticLambda227;-><init>(Lapp/flux/phone/Main;ILjava/util/List;)V

    .line 5121
    invoke-virtual {v0, v2}, Lapp/flux/phone/Main;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 5139
    return-void
.end method

.method synthetic lambda$243$app-flux-phone-Main(ILjava/util/List;)V
    .locals 2

    .line 5123
    invoke-virtual {p0}, Lapp/flux/phone/Main;->isDestroyed()Z

    move-result v0

    if-nez v0, :cond_0

    iget v0, p0, Lapp/flux/phone/Main;->scan:I

    if-ne p1, v0, :cond_0

    .line 5124
    iget-object p1, p0, Lapp/flux/phone/Main;->prefs:Landroid/content/SharedPreferences;

    const-string v0, "folder"

    const/4 v1, 0x0

    invoke-interface {p1, v0, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p1

    .line 5125
    nop

    .line 5126
    new-instance v0, Lapp/flux/phone/Main$$ExternalSyntheticLambda255;

    invoke-direct {v0, p0, p1}, Lapp/flux/phone/Main$$ExternalSyntheticLambda255;-><init>(Lapp/flux/phone/Main;Z)V

    .line 5125
    invoke-interface {p2, v0}, Ljava/util/List;->sort(Ljava/util/Comparator;)V

    .line 5133
    invoke-virtual {p0}, Lapp/flux/phone/Main;->indexClips()V

    .line 5134
    iput-object p2, p0, Lapp/flux/phone/Main;->clips:Ljava/util/List;

    .line 5135
    iput-boolean v1, p0, Lapp/flux/phone/Main;->loadingClips:Z

    .line 5136
    iget p1, p0, Lapp/flux/phone/Main;->tab:I

    const/16 p2, 0x8

    if-ne p1, p2, :cond_0

    invoke-virtual {p0}, Lapp/flux/phone/Main;->refresh()V

    .line 5138
    :cond_0
    return-void
.end method

.method synthetic lambda$244$app-flux-phone-Main(ZLapp/flux/phone/Main$P;Lapp/flux/phone/Main$P;)I
    .locals 5

    .line 5127
    iget-object v0, p0, Lapp/flux/phone/Main;->prefs:Landroid/content/SharedPreferences;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "pin."

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v3, p2, Lapp/flux/phone/Main$P;->clip:Ljava/io/File;

    invoke-virtual {v3}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const/4 v3, 0x0

    invoke-interface {v0, v1, v3}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    .line 5128
    iget-object v1, p0, Lapp/flux/phone/Main;->prefs:Landroid/content/SharedPreferences;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p3, Lapp/flux/phone/Main$P;->clip:Ljava/io/File;

    invoke-virtual {v2}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    .line 5129
    if-eq v0, v1, :cond_1

    .line 5130
    if-eqz v0, :cond_0

    const/4 v3, -0x1

    goto :goto_0

    :cond_0
    const/4 v3, 0x1

    goto :goto_0

    .line 5131
    :cond_1
    if-eqz p1, :cond_2

    iget-object p1, p2, Lapp/flux/phone/Main$P;->group:Ljava/lang/String;

    iget-object p2, p3, Lapp/flux/phone/Main$P;->group:Ljava/lang/String;

    invoke-virtual {p1, p2}, Ljava/lang/String;->compareToIgnoreCase(Ljava/lang/String;)I

    move-result v3

    .line 5129
    :cond_2
    :goto_0
    return v3
.end method

.method synthetic lambda$245$app-flux-phone-Main(Lapp/flux/phone/Main$P;)V
    .locals 1

    .line 5161
    iget-object p1, p1, Lapp/flux/phone/Main$P;->clip:Ljava/io/File;

    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Lapp/flux/phone/Main;->playRecording(Ljava/io/File;Lapp/flux/phone/Main$Sheet;)V

    return-void
.end method

.method synthetic lambda$246$app-flux-phone-Main(Landroid/content/DialogInterface;I)V
    .locals 5

    .line 5177
    :try_start_0
    invoke-static {p0}, Landroid/speech/SpeechRecognizer;->createOnDeviceSpeechRecognizer(Landroid/content/Context;)Landroid/speech/SpeechRecognizer;

    move-result-object p1

    .line 5178
    nop

    .line 5179
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.speech.action.RECOGNIZE_SPEECH"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 5181
    const-string v1, "android.speech.extra.LANGUAGE"

    .line 5182
    const-string v2, "ar-IQ"

    const-string v3, "en-US"

    const-string v4, "ar-SA"

    filled-new-array {v2, v3, v4}, [Ljava/lang/String;

    move-result-object v2

    aget-object p2, v2, p2

    .line 5180
    invoke-virtual {v0, v1, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object p2

    .line 5183
    const-string v0, "android.speech.extra.PREFER_OFFLINE"

    const/4 v1, 0x1

    invoke-virtual {p2, v0, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    move-result-object p2

    .line 5178
    invoke-virtual {p1, p2}, Landroid/speech/SpeechRecognizer;->triggerModelDownload(Landroid/content/Intent;)V

    .line 5184
    iget-object p2, p0, Lapp/flux/phone/Main;->root:Landroid/widget/LinearLayout;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v0, Lapp/flux/phone/Main$$ExternalSyntheticLambda193;

    invoke-direct {v0, p1}, Lapp/flux/phone/Main$$ExternalSyntheticLambda193;-><init>(Landroid/speech/SpeechRecognizer;)V

    const-wide/16 v1, 0x3a98

    invoke-virtual {p2, v0, v1, v2}, Landroid/widget/LinearLayout;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 5185
    const-string p1, "Download requested from your speech service"

    invoke-virtual {p0, p1}, Lapp/flux/phone/Main;->toast(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 5186
    goto :goto_0

    :catch_0
    move-exception p1

    .line 5187
    const-string p1, "Model downloads are unavailable"

    invoke-virtual {p0, p1}, Lapp/flux/phone/Main;->toast(Ljava/lang/String;)V

    .line 5189
    :goto_0
    return-void
.end method

.method synthetic lambda$248$app-flux-phone-Main(Ljava/lang/String;ZLandroid/content/DialogInterface;I)V
    .locals 0

    .line 5267
    iget-object p3, p0, Lapp/flux/phone/Main;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {p3}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p3

    xor-int/lit8 p2, p2, 0x1

    invoke-interface {p3, p1, p2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method

.method synthetic lambda$25$app-flux-phone-Main(ILandroid/view/View;)V
    .locals 4

    .line 778
    const/4 p2, 0x4

    const-string v0, ""

    if-ne p1, p2, :cond_0

    .line 779
    invoke-virtual {p0, v0}, Lapp/flux/phone/Main;->keypad(Ljava/lang/String;)V

    .line 780
    return-void

    .line 782
    :cond_0
    const/4 p2, 0x5

    if-ne p1, p2, :cond_1

    .line 783
    invoke-virtual {p0}, Lapp/flux/phone/Main;->stats()V

    .line 784
    return-void

    .line 786
    :cond_1
    const/4 p2, 0x6

    if-ne p1, p2, :cond_2

    .line 787
    invoke-virtual {p0}, Lapp/flux/phone/Main;->reminders()V

    .line 788
    return-void

    .line 790
    :cond_2
    const/4 p2, 0x7

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-ne p1, p2, :cond_3

    .line 791
    invoke-virtual {p0, v1}, Lapp/flux/phone/Main;->searchMode(Z)V

    .line 792
    iget-object p1, p0, Lapp/flux/phone/Main;->query:Landroid/widget/EditText;

    invoke-virtual {p1}, Landroid/widget/EditText;->requestFocus()Z

    .line 793
    const-class p1, Landroid/view/inputmethod/InputMethodManager;

    invoke-virtual {p0, p1}, Lapp/flux/phone/Main;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/view/inputmethod/InputMethodManager;

    iget-object p2, p0, Lapp/flux/phone/Main;->query:Landroid/widget/EditText;

    invoke-virtual {p1, p2, v2}, Landroid/view/inputmethod/InputMethodManager;->showSoftInput(Landroid/view/View;I)Z

    .line 794
    return-void

    .line 796
    :cond_3
    :cond_4
    iget p2, p0, Lapp/flux/phone/Main;->tab:I

    if-eq p2, p1, :cond_5

    goto :goto_0

    :cond_5
    move v1, v2

    .line 801
    :goto_0
    iput p1, p0, Lapp/flux/phone/Main;->tab:I

    .line 802
    iget p2, p0, Lapp/flux/phone/Main;->tab:I

    const/16 v3, 0x8

    if-ne p2, v3, :cond_6

    invoke-virtual {p0}, Lapp/flux/phone/Main;->loadClips()V

    .line 803
    :cond_6
    const/4 p2, 0x0

    iput-object p2, p0, Lapp/flux/phone/Main;->expanded:Lapp/flux/phone/Main$P;

    .line 804
    invoke-virtual {p0, v2}, Lapp/flux/phone/Main;->collapseHeader(Z)V

    .line 805
    invoke-virtual {p0}, Lapp/flux/phone/Main;->hide()V

    .line 806
    iget-object p2, p0, Lapp/flux/phone/Main;->query:Landroid/widget/EditText;

    invoke-virtual {p2}, Landroid/widget/EditText;->length()I

    move-result p2

    if-lez p2, :cond_7

    iget-object p2, p0, Lapp/flux/phone/Main;->query:Landroid/widget/EditText;

    invoke-virtual {p2, v0}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 807
    :cond_7
    invoke-virtual {p0, p1}, Lapp/flux/phone/Main;->navbar(I)V

    .line 808
    invoke-virtual {p0}, Lapp/flux/phone/Main;->refresh()V

    .line 809
    if-eqz v1, :cond_8

    invoke-virtual {p0}, Lapp/flux/phone/Main;->fadeList()V

    .line 810
    :cond_8
    iget-object p1, p0, Lapp/flux/phone/Main;->list:Landroid/widget/ListView;

    invoke-virtual {p1, v2}, Landroid/widget/ListView;->setSelection(I)V

    .line 811
    invoke-virtual {p0, v2}, Lapp/flux/phone/Main;->shrink(Z)V

    .line 812
    return-void
.end method

.method synthetic lambda$250$app-flux-phone-Main(Lapp/flux/phone/Main$P;)V
    .locals 0

    .line 5295
    invoke-virtual {p0, p1}, Lapp/flux/phone/Main;->recordingsFor(Lapp/flux/phone/Main$P;)V

    return-void
.end method

.method synthetic lambda$251$app-flux-phone-Main(Lapp/flux/phone/Main$P;Ljava/io/File;Ljava/lang/String;)Z
    .locals 2

    .line 5304
    const-string p2, ".m4a"

    invoke-virtual {p3, p2}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result p2

    if-eqz p2, :cond_0

    .line 5305
    iget-object p1, p1, Lapp/flux/phone/Main$P;->num:Ljava/lang/String;

    invoke-virtual {p0, p1}, Lapp/flux/phone/Main;->phoneKey(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iget-object p2, p0, Lapp/flux/phone/Main;->prefs:Landroid/content/SharedPreferences;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "clipKey."

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    const/4 v0, 0x0

    invoke-interface {p2, p3, v0}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method synthetic lambda$252$app-flux-phone-Main(Ljava/io/File;)V
    .locals 1

    .line 5308
    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Lapp/flux/phone/Main;->playRecording(Ljava/io/File;Lapp/flux/phone/Main$Sheet;)V

    return-void
.end method

.method synthetic lambda$253$app-flux-phone-Main(Ljava/lang/String;ZLjava/io/File;Lapp/flux/phone/Main$Sheet;)V
    .locals 3

    .line 5328
    iget-object v0, p0, Lapp/flux/phone/Main;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "pin."

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    xor-int/lit8 p2, p2, 0x1

    invoke-interface {v0, p1, p2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 5329
    invoke-virtual {p0, p3, p4}, Lapp/flux/phone/Main;->clipEdit(Ljava/io/File;Lapp/flux/phone/Main$Sheet;)V

    .line 5330
    return-void
.end method

.method synthetic lambda$254$app-flux-phone-Main(Ljava/lang/String;Ljava/io/File;Lapp/flux/phone/Main$Sheet;)V
    .locals 2

    .line 5335
    nop

    .line 5336
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "clipLabel."

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 5337
    nop

    .line 5338
    invoke-virtual {p0, p2}, Lapp/flux/phone/Main;->clipTitle(Ljava/io/File;)Ljava/lang/String;

    move-result-object v0

    .line 5339
    new-instance v1, Lapp/flux/phone/Main$$ExternalSyntheticLambda99;

    invoke-direct {v1, p0, p2, p3}, Lapp/flux/phone/Main$$ExternalSyntheticLambda99;-><init>(Lapp/flux/phone/Main;Ljava/io/File;Lapp/flux/phone/Main$Sheet;)V

    .line 5335
    const-string p2, "Recording title"

    invoke-virtual {p0, p1, p2, v0, v1}, Lapp/flux/phone/Main;->editValue(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)V

    .line 5339
    return-void
.end method

.method synthetic lambda$255$app-flux-phone-Main(Ljava/io/File;Lapp/flux/phone/Main$Sheet;)V
    .locals 0

    .line 5339
    invoke-virtual {p0, p1, p2}, Lapp/flux/phone/Main;->clipEdit(Ljava/io/File;Lapp/flux/phone/Main$Sheet;)V

    return-void
.end method

.method synthetic lambda$256$app-flux-phone-Main(Ljava/io/File;)V
    .locals 4

    .line 5352
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 5353
    const-string v1, "On-device language"

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 5355
    const-string v1, "English (US)"

    const-string v2, "\u0627\u0644\u0639\u0631\u0628\u064a\u0629 (\u0627\u0644\u0633\u0639\u0648\u062f\u064a\u0629)"

    const-string v3, "\u0627\u0644\u0639\u0631\u0628\u064a\u0629 (\u0627\u0644\u0639\u0631\u0627\u0642)"

    filled-new-array {v3, v1, v2}, [Ljava/lang/String;

    move-result-object v1

    .line 5356
    new-instance v2, Lapp/flux/phone/Main$$ExternalSyntheticLambda160;

    invoke-direct {v2, p0, p1}, Lapp/flux/phone/Main$$ExternalSyntheticLambda160;-><init>(Lapp/flux/phone/Main;Ljava/io/File;)V

    .line 5354
    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setItems([Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 5360
    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void
.end method

.method synthetic lambda$257$app-flux-phone-Main(Ljava/io/File;Landroid/content/DialogInterface;I)V
    .locals 3

    .line 5357
    new-instance p2, Lapp/flux/phone/AudioTools$Transcript;

    .line 5358
    const-string v0, "en-US"

    const-string v1, "ar-SA"

    const-string v2, "ar-IQ"

    filled-new-array {v2, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    aget-object p3, v0, p3

    .line 5357
    invoke-direct {p2, p0, p1, p3}, Lapp/flux/phone/AudioTools$Transcript;-><init>(Lapp/flux/phone/Main;Ljava/io/File;Ljava/lang/String;)V

    .line 5359
    invoke-virtual {p2}, Lapp/flux/phone/AudioTools$Transcript;->start()V

    return-void
.end method

.method synthetic lambda$259$app-flux-phone-Main(Lapp/flux/phone/Main$Sheet;)V
    .locals 1

    .line 5375
    nop

    .line 5376
    new-instance v0, Lapp/flux/phone/Main$$ExternalSyntheticLambda34;

    invoke-direct {v0, p0, p1}, Lapp/flux/phone/Main$$ExternalSyntheticLambda34;-><init>(Lapp/flux/phone/Main;Lapp/flux/phone/Main$Sheet;)V

    .line 5375
    invoke-virtual {p0, v0}, Lapp/flux/phone/Main;->authenticate(Ljava/lang/Runnable;)V

    .line 5383
    return-void
.end method

.method synthetic lambda$26$app-flux-phone-Main(Landroid/net/Uri;Ljava/lang/String;)V
    .locals 2

    .line 969
    :try_start_0
    invoke-virtual {p0}, Lapp/flux/phone/Main;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    invoke-static {v0, p1}, Landroid/graphics/ImageDecoder;->createSource(Landroid/content/ContentResolver;Landroid/net/Uri;)Landroid/graphics/ImageDecoder$Source;

    move-result-object v0

    .line 970
    new-instance v1, Lapp/flux/phone/Main$$ExternalSyntheticLambda26;

    invoke-direct {v1}, Lapp/flux/phone/Main$$ExternalSyntheticLambda26;-><init>()V

    .line 968
    invoke-static {v0, v1}, Landroid/graphics/ImageDecoder;->decodeBitmap(Landroid/graphics/ImageDecoder$Source;Landroid/graphics/ImageDecoder$OnHeaderDecodedListener;)Landroid/graphics/Bitmap;

    .line 971
    nop

    .line 972
    new-instance v0, Lapp/flux/phone/Main$$ExternalSyntheticLambda27;

    invoke-direct {v0, p0, p2, p1}, Lapp/flux/phone/Main$$ExternalSyntheticLambda27;-><init>(Lapp/flux/phone/Main;Ljava/lang/String;Landroid/net/Uri;)V

    .line 971
    invoke-virtual {p0, v0}, Lapp/flux/phone/Main;->runOnUiThread(Ljava/lang/Runnable;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 976
    goto :goto_0

    :catch_0
    move-exception p2

    .line 977
    nop

    .line 978
    new-instance p2, Lapp/flux/phone/Main$$ExternalSyntheticLambda28;

    invoke-direct {p2, p0, p1}, Lapp/flux/phone/Main$$ExternalSyntheticLambda28;-><init>(Lapp/flux/phone/Main;Landroid/net/Uri;)V

    .line 977
    invoke-virtual {p0, p2}, Lapp/flux/phone/Main;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 983
    :goto_0
    return-void
.end method

.method synthetic lambda$260$app-flux-phone-Main(Lapp/flux/phone/Main$Sheet;)V
    .locals 4

    .line 5377
    iget-object v0, p0, Lapp/flux/phone/Main;->prefs:Landroid/content/SharedPreferences;

    .line 5378
    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    .line 5379
    iget-object v1, p0, Lapp/flux/phone/Main;->prefs:Landroid/content/SharedPreferences;

    const/4 v2, 0x0

    const-string v3, "lockAudio"

    invoke-interface {v1, v3, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    xor-int/lit8 v1, v1, 0x1

    invoke-interface {v0, v3, v1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    .line 5380
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 5381
    invoke-virtual {p1}, Lapp/flux/phone/Main$Sheet;->dismiss()V

    .line 5382
    invoke-virtual {p0}, Lapp/flux/phone/Main;->recordings()V

    .line 5383
    return-void
.end method

.method synthetic lambda$264$app-flux-phone-Main(Ljava/io/File;Lapp/flux/phone/Main$Sheet;)V
    .locals 0

    .line 5456
    invoke-virtual {p0, p1, p2}, Lapp/flux/phone/Main;->playRecording(Ljava/io/File;Lapp/flux/phone/Main$Sheet;)V

    return-void
.end method

.method synthetic lambda$265$app-flux-phone-Main(Ljava/io/File;Lapp/flux/phone/Main$Sheet;)V
    .locals 0

    .line 5464
    invoke-virtual {p0, p1, p2}, Lapp/flux/phone/Main;->playRecording(Ljava/io/File;Lapp/flux/phone/Main$Sheet;)V

    return-void
.end method

.method synthetic lambda$266$app-flux-phone-Main(Ljava/io/File;Lapp/flux/phone/AudioTools$Wave;)V
    .locals 2

    .line 5477
    sget-object v0, Lapp/flux/phone/Main;->pool:Ljava/util/concurrent/ExecutorService;

    .line 5478
    new-instance v1, Lapp/flux/phone/Main$$ExternalSyntheticLambda69;

    invoke-direct {v1, p0, p1, p2}, Lapp/flux/phone/Main$$ExternalSyntheticLambda69;-><init>(Lapp/flux/phone/Main;Ljava/io/File;Lapp/flux/phone/AudioTools$Wave;)V

    .line 5477
    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 5488
    return-void
.end method

.method synthetic lambda$267$app-flux-phone-Main(Ljava/io/File;Lapp/flux/phone/AudioTools$Wave;)V
    .locals 1

    .line 5480
    const/4 v0, 0x0

    :try_start_0
    invoke-static {p1, v0, p2}, Lapp/flux/phone/AudioTools;->decode(Ljava/io/File;Ljava/io/OutputStream;Landroid/view/View;)[F

    move-result-object p1

    .line 5481
    nop

    .line 5482
    new-instance v0, Lapp/flux/phone/Main$$ExternalSyntheticLambda68;

    invoke-direct {v0, p2, p1}, Lapp/flux/phone/Main$$ExternalSyntheticLambda68;-><init>(Lapp/flux/phone/AudioTools$Wave;[F)V

    .line 5481
    invoke-virtual {p0, v0}, Lapp/flux/phone/Main;->runOnUiThread(Ljava/lang/Runnable;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 5486
    :catch_0
    move-exception p1

    :goto_0
    nop

    .line 5488
    return-void
.end method

.method synthetic lambda$269$app-flux-phone-Main(Lapp/flux/phone/Main$Sheet;[ZLandroid/media/MediaPlayer;Landroid/widget/TextView;Ljava/io/File;Landroid/widget/SeekBar;[FLjava/lang/Runnable;)V
    .locals 2

    .line 5531
    invoke-static {}, Lapp/flux/phone/Line;->main()Landroid/telecom/Call;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 5532
    invoke-virtual {p1}, Lapp/flux/phone/Main$Sheet;->dismiss()V

    .line 5533
    return-void

    .line 5536
    :cond_0
    const/4 v0, 0x0

    :try_start_0
    aget-boolean v1, p2, v0

    if-eqz v1, :cond_1

    invoke-virtual {p3}, Landroid/media/MediaPlayer;->isPlaying()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 5537
    invoke-virtual {p3}, Landroid/media/MediaPlayer;->pause()V

    .line 5538
    const-string p2, "Play"

    invoke-virtual {p4, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 5539
    goto :goto_0

    .line 5540
    :cond_1
    aget-boolean v1, p2, v0

    if-nez v1, :cond_2

    .line 5541
    invoke-virtual {p5}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p5

    invoke-virtual {p3, p5}, Landroid/media/MediaPlayer;->setDataSource(Ljava/lang/String;)V

    .line 5542
    invoke-virtual {p3}, Landroid/media/MediaPlayer;->prepare()V

    .line 5543
    invoke-virtual {p3}, Landroid/media/MediaPlayer;->getDuration()I

    move-result p5

    invoke-virtual {p6, p5}, Landroid/widget/SeekBar;->setMax(I)V

    .line 5544
    const/4 p5, 0x1

    invoke-virtual {p6, p5}, Landroid/widget/SeekBar;->setEnabled(Z)V

    .line 5545
    aput-boolean p5, p2, v0

    .line 5547
    :cond_2
    invoke-virtual {p3}, Landroid/media/MediaPlayer;->start()V

    .line 5548
    invoke-virtual {p3}, Landroid/media/MediaPlayer;->getPlaybackParams()Landroid/media/PlaybackParams;

    move-result-object p2

    aget p5, p7, v0

    invoke-virtual {p2, p5}, Landroid/media/PlaybackParams;->setSpeed(F)Landroid/media/PlaybackParams;

    move-result-object p2

    invoke-virtual {p3, p2}, Landroid/media/MediaPlayer;->setPlaybackParams(Landroid/media/PlaybackParams;)V

    .line 5549
    invoke-virtual {p6, p8}, Landroid/widget/SeekBar;->removeCallbacks(Ljava/lang/Runnable;)Z

    .line 5550
    invoke-virtual {p6, p8}, Landroid/widget/SeekBar;->post(Ljava/lang/Runnable;)Z

    .line 5551
    const-string p2, "Pause"

    invoke-virtual {p4, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 5553
    goto :goto_0

    :catch_0
    move-exception p2

    .line 5554
    const-string p2, "Cannot play this file"

    invoke-virtual {p0, p2}, Lapp/flux/phone/Main;->toast(Ljava/lang/String;)V

    .line 5555
    invoke-virtual {p1}, Lapp/flux/phone/Main$Sheet;->dismiss()V

    .line 5557
    :goto_0
    return-void
.end method

.method synthetic lambda$270$app-flux-phone-Main([FF[ZLandroid/media/MediaPlayer;Landroid/widget/LinearLayout;Landroid/widget/TextView;)V
    .locals 1

    .line 5565
    const/4 v0, 0x0

    aput p2, p1, v0

    .line 5567
    :try_start_0
    aget-boolean p1, p3, v0

    if-eqz p1, :cond_0

    invoke-virtual {p4}, Landroid/media/MediaPlayer;->isPlaying()Z

    move-result p1

    if-eqz p1, :cond_0

    .line 5568
    invoke-virtual {p4}, Landroid/media/MediaPlayer;->getPlaybackParams()Landroid/media/PlaybackParams;

    move-result-object p1

    invoke-virtual {p1, p2}, Landroid/media/PlaybackParams;->setSpeed(F)Landroid/media/PlaybackParams;

    move-result-object p1

    invoke-virtual {p4, p1}, Landroid/media/MediaPlayer;->setPlaybackParams(Landroid/media/PlaybackParams;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 5569
    :catch_0
    move-exception p1

    :goto_0
    nop

    .line 5571
    :cond_0
    nop

    :goto_1
    invoke-virtual {p5}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result p1

    if-lt v0, p1, :cond_1

    .line 5576
    return-void

    .line 5572
    :cond_1
    invoke-virtual {p5, v0}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    .line 5573
    if-ne p1, p6, :cond_2

    iget p2, p0, Lapp/flux/phone/Main;->accent:I

    goto :goto_2

    :cond_2
    iget p2, p0, Lapp/flux/phone/Main;->SOFT:I

    :goto_2
    const/16 p3, 0x18

    invoke-virtual {p0, p1, p2, p3}, Lapp/flux/phone/Main;->bg(Landroid/view/View;II)V

    .line 5574
    if-ne p1, p6, :cond_3

    iget p2, p0, Lapp/flux/phone/Main;->onAccent:I

    goto :goto_3

    :cond_3
    iget p2, p0, Lapp/flux/phone/Main;->FG:I

    :goto_3
    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 5571
    add-int/lit8 v0, v0, 0x1

    goto :goto_1
.end method

.method synthetic lambda$272$app-flux-phone-Main(Ljava/io/File;)V
    .locals 1

    .line 5590
    iget-object v0, p0, Lapp/flux/phone/Main;->ai:Lapp/flux/phone/FluxAI;

    invoke-virtual {v0, p1}, Lapp/flux/phone/FluxAI;->recording(Ljava/io/File;)V

    return-void
.end method

.method synthetic lambda$274$app-flux-phone-Main(Landroid/widget/SeekBar;Ljava/lang/Runnable;Landroid/media/MediaPlayer;Lapp/flux/phone/Main$Sheet;Landroid/content/DialogInterface;)V
    .locals 0

    .line 5602
    invoke-virtual {p1, p2}, Landroid/widget/SeekBar;->removeCallbacks(Ljava/lang/Runnable;)Z

    .line 5603
    invoke-virtual {p3}, Landroid/media/MediaPlayer;->release()V

    .line 5604
    iget-object p1, p0, Lapp/flux/phone/Main;->audioPlayback:Lapp/flux/phone/Main$Sheet;

    if-ne p1, p4, :cond_0

    const/4 p1, 0x0

    iput-object p1, p0, Lapp/flux/phone/Main;->audioPlayback:Lapp/flux/phone/Main$Sheet;

    .line 5605
    :cond_0
    return-void
.end method

.method synthetic lambda$275$app-flux-phone-Main(Ljava/io/File;)V
    .locals 2

    .line 5611
    iput-object p1, p0, Lapp/flux/phone/Main;->exportFile:Ljava/io/File;

    .line 5612
    nop

    .line 5613
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.intent.action.CREATE_DOCUMENT"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 5614
    const-string v1, "audio/mp4"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    .line 5615
    const-string v1, "android.intent.category.OPENABLE"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    .line 5616
    const-string v1, "android.intent.extra.TITLE"

    invoke-virtual {p1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object p1

    .line 5617
    nop

    .line 5612
    const/16 v0, 0xcb

    invoke-virtual {p0, p1, v0}, Lapp/flux/phone/Main;->startActivityForResult(Landroid/content/Intent;I)V

    .line 5618
    return-void
.end method

.method synthetic lambda$276$app-flux-phone-Main(Ljava/io/File;Lapp/flux/phone/Main$Sheet;)V
    .locals 3

    .line 5623
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 5624
    const-string v1, "Delete this recording?"

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 5625
    const-string v1, "Cancel"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 5627
    nop

    .line 5628
    new-instance v1, Lapp/flux/phone/Main$$ExternalSyntheticLambda16;

    invoke-direct {v1, p0, p1, p2}, Lapp/flux/phone/Main$$ExternalSyntheticLambda16;-><init>(Lapp/flux/phone/Main;Ljava/io/File;Lapp/flux/phone/Main$Sheet;)V

    .line 5626
    const-string p1, "Delete"

    invoke-virtual {v0, p1, v1}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 5637
    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void
.end method

.method synthetic lambda$277$app-flux-phone-Main(Ljava/io/File;Lapp/flux/phone/Main$Sheet;Landroid/content/DialogInterface;I)V
    .locals 0

    .line 5629
    invoke-virtual {p1}, Ljava/io/File;->delete()Z

    move-result p3

    if-nez p3, :cond_0

    const-string p1, "Could not delete file"

    invoke-virtual {p0, p1}, Lapp/flux/phone/Main;->toast(Ljava/lang/String;)V

    goto :goto_0

    .line 5630
    :cond_0
    invoke-virtual {p0, p1}, Lapp/flux/phone/Main;->clearMeta(Ljava/io/File;)V

    .line 5631
    :goto_0
    invoke-virtual {p0}, Lapp/flux/phone/Main;->loadClips()V

    .line 5632
    if-eqz p2, :cond_1

    .line 5633
    invoke-virtual {p2}, Lapp/flux/phone/Main$Sheet;->dismiss()V

    .line 5634
    invoke-virtual {p0}, Lapp/flux/phone/Main;->recordings()V

    .line 5636
    :cond_1
    return-void
.end method

.method synthetic lambda$278$app-flux-phone-Main(Ljava/io/File;Landroid/net/Uri;)V
    .locals 4

    .line 5644
    const/4 v0, 0x0

    :try_start_0
    new-instance v1, Ljava/io/FileInputStream;

    invoke-direct {v1, p1}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    .line 5645
    :try_start_1
    invoke-virtual {p0}, Lapp/flux/phone/Main;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p1

    const-string v2, "wt"

    invoke-virtual {p1, p2, v2}, Landroid/content/ContentResolver;->openOutputStream(Landroid/net/Uri;Ljava/lang/String;)Ljava/io/OutputStream;

    move-result-object p1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 5646
    const p2, 0x8000

    :try_start_2
    new-array p2, p2, [B

    .line 5648
    :goto_0
    invoke-virtual {v1, p2}, Ljava/io/InputStream;->read([B)I

    move-result v2

    const/4 v3, -0x1

    if-ne v2, v3, :cond_1

    .line 5649
    invoke-virtual {p1}, Ljava/io/OutputStream;->flush()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 5650
    if-eqz p1, :cond_0

    :try_start_3
    invoke-virtual {p1}, Ljava/io/OutputStream;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    :cond_0
    :try_start_4
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    .line 5654
    new-instance p1, Lapp/flux/phone/Main$$ExternalSyntheticLambda133;

    invoke-direct {p1, p0}, Lapp/flux/phone/Main$$ExternalSyntheticLambda133;-><init>(Lapp/flux/phone/Main;)V

    invoke-virtual {p0, p1}, Lapp/flux/phone/Main;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 5655
    return-void

    .line 5648
    :cond_1
    const/4 v3, 0x0

    :try_start_5
    invoke-virtual {p1, p2, v3, v2}, Ljava/io/OutputStream;->write([BII)V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    goto :goto_0

    .line 5650
    :catchall_0
    move-exception p2

    move-object v0, p2

    if-eqz p1, :cond_2

    :try_start_6
    invoke-virtual {p1}, Ljava/io/OutputStream;->close()V

    :cond_2
    throw v0
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_1

    :catchall_1
    move-exception p1

    if-eqz v0, :cond_3

    if-eq v0, p1, :cond_4

    :try_start_7
    invoke-virtual {v0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    goto :goto_1

    :cond_3
    move-object v0, p1

    :cond_4
    :goto_1
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V

    throw v0
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_2

    :catchall_2
    move-exception p1

    if-eqz v0, :cond_6

    if-eq v0, p1, :cond_5

    :try_start_8
    invoke-virtual {v0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_5
    move-object p1, v0

    :cond_6
    throw p1
    :try_end_8
    .catch Ljava/lang/Exception; {:try_start_8 .. :try_end_8} :catch_0

    :catch_0
    move-exception p1

    .line 5651
    new-instance p1, Lapp/flux/phone/Main$$ExternalSyntheticLambda132;

    invoke-direct {p1, p0}, Lapp/flux/phone/Main$$ExternalSyntheticLambda132;-><init>(Lapp/flux/phone/Main;)V

    invoke-virtual {p0, p1}, Lapp/flux/phone/Main;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 5652
    return-void
.end method

.method synthetic lambda$279$app-flux-phone-Main()V
    .locals 1

    .line 5651
    const-string v0, "Export failed"

    invoke-virtual {p0, v0}, Lapp/flux/phone/Main;->toast(Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$28$app-flux-phone-Main(Ljava/lang/String;Landroid/net/Uri;)V
    .locals 0

    .line 973
    invoke-virtual {p2}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p0, p1, p2}, Lapp/flux/phone/Main;->storePoster(Ljava/lang/String;Ljava/lang/String;)V

    .line 974
    const-string p1, "Call poster saved"

    invoke-virtual {p0, p1}, Lapp/flux/phone/Main;->toast(Ljava/lang/String;)V

    .line 975
    return-void
.end method

.method synthetic lambda$280$app-flux-phone-Main()V
    .locals 1

    .line 5654
    const-string v0, "Recording exported"

    invoke-virtual {p0, v0}, Lapp/flux/phone/Main;->toast(Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$29$app-flux-phone-Main(Landroid/net/Uri;)V
    .locals 0

    .line 979
    invoke-virtual {p1}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lapp/flux/phone/Main;->release(Ljava/lang/String;)V

    .line 980
    const-string p1, "Could not open this photo"

    invoke-virtual {p0, p1}, Lapp/flux/phone/Main;->toast(Ljava/lang/String;)V

    .line 981
    return-void
.end method

.method synthetic lambda$3$app-flux-phone-Main()V
    .locals 4

    .line 143
    const/4 v0, 0x0

    iput-object v0, p0, Lapp/flux/phone/Main;->draftFace:Landroid/graphics/Bitmap;

    .line 144
    const/4 v1, 0x1

    iput-boolean v1, p0, Lapp/flux/phone/Main;->changedPhoto:Z

    .line 145
    iget-object v1, p0, Lapp/flux/phone/Main;->preview:Landroid/widget/FrameLayout;

    iget-object v2, p0, Lapp/flux/phone/Main;->fields:[Landroid/widget/EditText;

    const/4 v3, 0x0

    aget-object v2, v2, v3

    invoke-virtual {v2}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    const/16 v3, 0x54

    invoke-virtual {p0, v1, v3, v2, v0}, Lapp/flux/phone/Main;->paintMe(Landroid/widget/FrameLayout;ILjava/lang/String;Landroid/graphics/Bitmap;)V

    .line 146
    return-void
.end method

.method synthetic lambda$30$app-flux-phone-Main(Landroid/widget/TextView;Landroid/widget/TextView;Landroid/view/View;)V
    .locals 3

    .line 1056
    invoke-virtual {p1}, Landroid/widget/TextView;->getVisibility()I

    move-result p3

    const/4 v0, 0x0

    const/16 v1, 0x8

    if-ne p3, v1, :cond_0

    const/4 p3, 0x1

    goto :goto_0

    :cond_0
    move p3, v0

    .line 1057
    :goto_0
    if-eqz p3, :cond_1

    move v1, v0

    :cond_1
    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 1058
    invoke-virtual {p2}, Landroid/widget/TextView;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object p2

    if-eqz p3, :cond_2

    const/16 v1, 0xb4

    goto :goto_1

    :cond_2
    move v1, v0

    :goto_1
    int-to-float v1, v1

    invoke-virtual {p2, v1}, Landroid/view/ViewPropertyAnimator;->rotation(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p2

    const/16 v1, 0xa0

    invoke-virtual {p0, v1}, Lapp/flux/phone/Main;->ms(I)I

    move-result v1

    int-to-long v1, v1

    invoke-virtual {p2, v1, v2}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object p2

    invoke-virtual {p2}, Landroid/view/ViewPropertyAnimator;->start()V

    .line 1059
    if-eqz p3, :cond_3

    const/4 p2, 0x4

    invoke-virtual {p0, p1, p2, v0}, Lapp/flux/phone/Main;->enter(Landroid/view/View;II)V

    .line 1060
    :cond_3
    return-void
.end method

.method synthetic lambda$31$app-flux-phone-Main(Lapp/flux/phone/Main$P;I)V
    .locals 6

    .line 1074
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    const-wide/32 v2, 0xea60

    int-to-long v4, p2

    mul-long/2addr v4, v2

    add-long/2addr v0, v4

    invoke-virtual {p0, p1, v0, v1}, Lapp/flux/phone/Main;->setReminder(Lapp/flux/phone/Main$P;J)V

    return-void
.end method

.method synthetic lambda$32$app-flux-phone-Main(Lapp/flux/phone/Main$P;)V
    .locals 8

    .line 1079
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v0

    .line 1081
    new-instance v7, Landroid/app/DatePickerDialog;

    .line 1082
    nop

    .line 1083
    new-instance v3, Lapp/flux/phone/Main$$ExternalSyntheticLambda10;

    invoke-direct {v3, p0, v0, p1}, Lapp/flux/phone/Main$$ExternalSyntheticLambda10;-><init>(Lapp/flux/phone/Main;Ljava/util/Calendar;Lapp/flux/phone/Main$P;)V

    .line 1098
    const/4 p1, 0x1

    invoke-virtual {v0, p1}, Ljava/util/Calendar;->get(I)I

    move-result v4

    .line 1099
    const/4 p1, 0x2

    invoke-virtual {v0, p1}, Ljava/util/Calendar;->get(I)I

    move-result v5

    .line 1100
    const/4 p1, 0x5

    invoke-virtual {v0, p1}, Ljava/util/Calendar;->get(I)I

    move-result v6

    .line 1081
    move-object v1, v7

    move-object v2, p0

    invoke-direct/range {v1 .. v6}, Landroid/app/DatePickerDialog;-><init>(Landroid/content/Context;Landroid/app/DatePickerDialog$OnDateSetListener;III)V

    .line 1080
    nop

    .line 1101
    invoke-virtual {v7}, Landroid/app/DatePickerDialog;->getDatePicker()Landroid/widget/DatePicker;

    move-result-object p1

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    const-wide/16 v2, 0x3e8

    sub-long/2addr v0, v2

    invoke-virtual {p1, v0, v1}, Landroid/widget/DatePicker;->setMinDate(J)V

    .line 1102
    invoke-virtual {v7}, Landroid/app/DatePickerDialog;->show()V

    .line 1103
    return-void
.end method

.method synthetic lambda$33$app-flux-phone-Main(Ljava/util/Calendar;Lapp/flux/phone/Main$P;Landroid/widget/DatePicker;III)V
    .locals 1

    .line 1084
    invoke-virtual {p1, p4, p5, p6}, Ljava/util/Calendar;->set(III)V

    .line 1085
    new-instance v0, Landroid/app/TimePickerDialog;

    .line 1086
    nop

    .line 1087
    new-instance p3, Lapp/flux/phone/Main$$ExternalSyntheticLambda21;

    invoke-direct {p3, p0, p1, p2}, Lapp/flux/phone/Main$$ExternalSyntheticLambda21;-><init>(Lapp/flux/phone/Main;Ljava/util/Calendar;Lapp/flux/phone/Main$P;)V

    .line 1093
    const/16 p2, 0xb

    invoke-virtual {p1, p2}, Ljava/util/Calendar;->get(I)I

    move-result p4

    .line 1094
    const/16 p2, 0xc

    invoke-virtual {p1, p2}, Ljava/util/Calendar;->get(I)I

    move-result p5

    .line 1095
    invoke-static {p0}, Landroid/text/format/DateFormat;->is24HourFormat(Landroid/content/Context;)Z

    move-result p6

    .line 1085
    move-object p1, v0

    move-object p2, p0

    invoke-direct/range {p1 .. p6}, Landroid/app/TimePickerDialog;-><init>(Landroid/content/Context;Landroid/app/TimePickerDialog$OnTimeSetListener;IIZ)V

    .line 1096
    invoke-virtual {v0}, Landroid/app/TimePickerDialog;->show()V

    .line 1097
    return-void
.end method

.method synthetic lambda$34$app-flux-phone-Main(Ljava/util/Calendar;Lapp/flux/phone/Main$P;Landroid/widget/TimePicker;II)V
    .locals 0

    .line 1088
    const/16 p3, 0xb

    invoke-virtual {p1, p3, p4}, Ljava/util/Calendar;->set(II)V

    .line 1089
    const/16 p3, 0xc

    invoke-virtual {p1, p3, p5}, Ljava/util/Calendar;->set(II)V

    .line 1090
    const/16 p3, 0xd

    const/4 p4, 0x0

    invoke-virtual {p1, p3, p4}, Ljava/util/Calendar;->set(II)V

    .line 1091
    invoke-virtual {p1}, Ljava/util/Calendar;->getTimeInMillis()J

    move-result-wide p3

    invoke-virtual {p0, p2, p3, p4}, Lapp/flux/phone/Main;->setReminder(Lapp/flux/phone/Main$P;J)V

    .line 1092
    return-void
.end method

.method synthetic lambda$35$app-flux-phone-Main(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V
    .locals 1

    .line 1138
    new-instance v0, Lapp/flux/phone/Main$Sheet;

    invoke-direct {v0, p0, p1, p2}, Lapp/flux/phone/Main$Sheet;-><init>(Lapp/flux/phone/Main;Ljava/lang/String;Ljava/lang/String;)V

    .line 1139
    new-instance p1, Lapp/flux/phone/Main$$ExternalSyntheticLambda103;

    invoke-direct {p1, p0, p3}, Lapp/flux/phone/Main$$ExternalSyntheticLambda103;-><init>(Lapp/flux/phone/Main;Ljava/lang/String;)V

    const p2, 0xe0bc

    const-string p3, "Open keypad"

    invoke-virtual {v0, p2, p3, p1}, Lapp/flux/phone/Main$Sheet;->item(ILjava/lang/String;Ljava/lang/Runnable;)V

    .line 1140
    nop

    .line 1141
    nop

    .line 1142
    nop

    .line 1143
    new-instance p1, Lapp/flux/phone/Main$$ExternalSyntheticLambda104;

    invoke-direct {p1, p0, p4}, Lapp/flux/phone/Main$$ExternalSyntheticLambda104;-><init>(Lapp/flux/phone/Main;I)V

    .line 1140
    const p2, 0xe872

    const-string p3, "Cancel reminder"

    invoke-virtual {v0, p2, p3, p1}, Lapp/flux/phone/Main$Sheet;->item(ILjava/lang/String;Ljava/lang/Runnable;)V

    .line 1147
    invoke-virtual {v0}, Lapp/flux/phone/Main$Sheet;->show()V

    .line 1148
    return-void
.end method

.method synthetic lambda$36$app-flux-phone-Main(Ljava/lang/String;)V
    .locals 0

    .line 1139
    invoke-virtual {p0, p1}, Lapp/flux/phone/Main;->keypad(Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$37$app-flux-phone-Main(I)V
    .locals 0

    .line 1144
    invoke-static {p0, p1}, Lapp/flux/phone/CallbackAlarm;->remove(Landroid/content/Context;I)V

    .line 1145
    invoke-virtual {p0}, Lapp/flux/phone/Main;->reminders()V

    .line 1146
    return-void
.end method

.method synthetic lambda$38$app-flux-phone-Main(Lapp/flux/phone/Main$P;Ljava/lang/String;Ljava/lang/String;)V
    .locals 4

    .line 1174
    if-eqz p1, :cond_1

    .line 1176
    new-instance v0, Lapp/flux/phone/Main$$ExternalSyntheticLambda258;

    invoke-direct {v0, p0, p2, p1}, Lapp/flux/phone/Main$$ExternalSyntheticLambda258;-><init>(Lapp/flux/phone/Main;Ljava/lang/String;Lapp/flux/phone/Main$P;)V

    .line 1175
    nop

    .line 1184
    invoke-virtual {p3}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    goto :goto_0

    .line 1186
    :cond_0
    new-instance v1, Lapp/flux/phone/Main$Sheet;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Replace "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    const-string v2, "?"

    invoke-virtual {p3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    iget-object p1, p1, Lapp/flux/phone/Main$P;->name:Ljava/lang/String;

    invoke-direct {v1, p0, p3, p1}, Lapp/flux/phone/Main$Sheet;-><init>(Lapp/flux/phone/Main;Ljava/lang/String;Ljava/lang/String;)V

    .line 1187
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p3, "Assign key "

    invoke-direct {p1, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const p2, 0xe5ca

    invoke-virtual {v1, p2, p1, v0}, Lapp/flux/phone/Main$Sheet;->item(ILjava/lang/String;Ljava/lang/Runnable;)V

    .line 1188
    invoke-virtual {v1}, Lapp/flux/phone/Main$Sheet;->show()V

    .line 1190
    goto :goto_0

    :cond_1
    invoke-virtual {p0, p2}, Lapp/flux/phone/Main;->assign(Ljava/lang/String;)V

    .line 1191
    :goto_0
    return-void
.end method

.method synthetic lambda$39$app-flux-phone-Main(Ljava/lang/String;Lapp/flux/phone/Main$P;)V
    .locals 3

    .line 1177
    iget-object v0, p0, Lapp/flux/phone/Main;->prefs:Landroid/content/SharedPreferences;

    .line 1178
    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    .line 1179
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "speed"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    iget-object v2, p2, Lapp/flux/phone/Main$P;->num:Ljava/lang/String;

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    .line 1180
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "label"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    iget-object v2, p2, Lapp/flux/phone/Main$P;->name:Ljava/lang/String;

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    .line 1181
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 1182
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Hold "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, " to call "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    iget-object p2, p2, Lapp/flux/phone/Main$P;->name:Ljava/lang/String;

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lapp/flux/phone/Main;->toast(Ljava/lang/String;)V

    .line 1183
    return-void
.end method

.method synthetic lambda$40$app-flux-phone-Main(Ljava/lang/String;)V
    .locals 3

    .line 1203
    iget-object v0, p0, Lapp/flux/phone/Main;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "speed"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "label"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-interface {v0, p1}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 1204
    const/4 p1, 0x0

    invoke-virtual {p0, p1}, Lapp/flux/phone/Main;->speedSettings(Lapp/flux/phone/Main$P;)V

    .line 1205
    return-void
.end method

.method synthetic lambda$41$app-flux-phone-Main(Landroid/widget/LinearLayout;Landroid/widget/EditText;Ljava/lang/String;Lapp/flux/phone/Main$Sheet;)V
    .locals 4

    .line 1216
    invoke-virtual {p1}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 1217
    invoke-virtual {p2}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object p2

    .line 1218
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 1219
    const-string v1, "[+0-9 ()-]+"

    invoke-virtual {p2, v1}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-static {p2}, Lapp/flux/phone/Digits;->only(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_0

    .line 1220
    new-instance v1, Lapp/flux/phone/Main$P;

    const/4 v2, 0x0

    invoke-direct {v1, p2, p2, v2}, Lapp/flux/phone/Main$P;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1221
    :cond_0
    iget-object v1, p0, Lapp/flux/phone/Main;->contacts:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_1
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-nez v2, :cond_2

    goto :goto_0

    :cond_2
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lapp/flux/phone/Main$P;

    .line 1222
    invoke-virtual {p0, v2, p2}, Lapp/flux/phone/Main;->matches(Lapp/flux/phone/Main$P;Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_3

    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1223
    :cond_3
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v2

    const/16 v3, 0xa

    if-lt v2, v3, :cond_1

    .line 1225
    :goto_0
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_1
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-nez p2, :cond_4

    .line 1247
    return-void

    .line 1225
    :cond_4
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lapp/flux/phone/Main$P;

    .line 1227
    nop

    .line 1228
    nop

    .line 1229
    nop

    .line 1230
    iget-object v0, p2, Lapp/flux/phone/Main$P;->name:Ljava/lang/String;

    iget-object v1, p2, Lapp/flux/phone/Main$P;->num:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_5

    iget-object v0, p2, Lapp/flux/phone/Main$P;->num:Ljava/lang/String;

    goto :goto_2

    :cond_5
    new-instance v0, Ljava/lang/StringBuilder;

    iget-object v1, p2, Lapp/flux/phone/Main$P;->name:Ljava/lang/String;

    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v1, " \u00b7 "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p2, Lapp/flux/phone/Main$P;->num:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 1231
    :goto_2
    nop

    .line 1232
    iget v1, p0, Lapp/flux/phone/Main;->SOFT:I

    .line 1233
    new-instance v3, Lapp/flux/phone/Main$$ExternalSyntheticLambda229;

    invoke-direct {v3, p0, p3, p2, p4}, Lapp/flux/phone/Main$$ExternalSyntheticLambda229;-><init>(Lapp/flux/phone/Main;Ljava/lang/String;Lapp/flux/phone/Main$P;Lapp/flux/phone/Main$Sheet;)V

    .line 1229
    const/4 p2, 0x0

    invoke-virtual {p0, v0, p2, v1, v3}, Lapp/flux/phone/Main;->pill(Ljava/lang/String;IILjava/lang/Runnable;)Landroid/widget/LinearLayout;

    move-result-object v0

    .line 1242
    nop

    .line 1243
    nop

    .line 1227
    const/4 v1, -0x1

    const/16 v3, 0x30

    invoke-virtual {p0, p1, v0, v1, v3}, Lapp/flux/phone/Main;->put(Landroid/widget/LinearLayout;Landroid/view/View;II)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    .line 1226
    nop

    .line 1244
    const/16 v1, 0xc

    invoke-virtual {p0, v0, v1, p2}, Lapp/flux/phone/Main;->pad(Landroid/view/View;II)V

    .line 1245
    const/4 p2, 0x5

    invoke-virtual {p0, p1, p2}, Lapp/flux/phone/Main;->gap(Landroid/widget/LinearLayout;I)V

    goto :goto_1
.end method

.method synthetic lambda$42$app-flux-phone-Main(Ljava/lang/String;Lapp/flux/phone/Main$P;Lapp/flux/phone/Main$Sheet;)V
    .locals 3

    .line 1234
    iget-object v0, p0, Lapp/flux/phone/Main;->prefs:Landroid/content/SharedPreferences;

    .line 1235
    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    .line 1236
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "speed"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    iget-object v2, p2, Lapp/flux/phone/Main$P;->num:Ljava/lang/String;

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    .line 1237
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "label"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    iget-object p2, p2, Lapp/flux/phone/Main$P;->name:Ljava/lang/String;

    invoke-interface {v0, v1, p2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p2

    .line 1238
    invoke-interface {p2}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 1239
    invoke-virtual {p3}, Lapp/flux/phone/Main$Sheet;->dismiss()V

    .line 1240
    new-instance p2, Ljava/lang/StringBuilder;

    const-string p3, "Key "

    invoke-direct {p2, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, " assigned"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lapp/flux/phone/Main;->toast(Ljava/lang/String;)V

    .line 1241
    return-void
.end method

.method synthetic lambda$44$app-flux-phone-Main(Lapp/flux/phone/Main$P;)V
    .locals 1

    .line 1307
    iget-object v0, p0, Lapp/flux/phone/Main;->keypadNumber:Landroid/widget/EditText;

    iget-object p1, p1, Lapp/flux/phone/Main$P;->num:Ljava/lang/String;

    invoke-virtual {v0, p1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 1308
    iget-object p1, p0, Lapp/flux/phone/Main;->keypadNumber:Landroid/widget/EditText;

    iget-object v0, p0, Lapp/flux/phone/Main;->keypadNumber:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->length()I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/widget/EditText;->setSelection(I)V

    .line 1309
    return-void
.end method

.method synthetic lambda$45$app-flux-phone-Main(IILjava/lang/String;)V
    .locals 5

    .line 1325
    new-instance v0, Lapp/flux/phone/Main$Sheet;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Position "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    add-int/lit8 v2, p1, 0x1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "Other actions stay in More"

    invoke-direct {v0, p0, v1, v2}, Lapp/flux/phone/Main$Sheet;-><init>(Lapp/flux/phone/Main;Ljava/lang/String;Ljava/lang/String;)V

    .line 1326
    const/4 v1, 0x0

    :goto_0
    const/4 v2, 0x7

    if-lt v1, v2, :cond_0

    .line 1336
    invoke-virtual {v0}, Lapp/flux/phone/Main$Sheet;->show()V

    .line 1337
    return-void

    .line 1327
    :cond_0
    nop

    .line 1328
    nop

    .line 1329
    sget-object v2, Lapp/flux/phone/Controls;->icons:[I

    aget v2, v2, v1

    .line 1330
    new-instance v3, Ljava/lang/StringBuilder;

    sget-object v4, Lapp/flux/phone/Controls;->names:[Ljava/lang/String;

    aget-object v4, v4, v1

    invoke-static {v4}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    if-ne v1, p2, :cond_1

    const-string v4, "  \u2713"

    goto :goto_1

    :cond_1
    const-string v4, ""

    :goto_1
    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 1331
    new-instance v4, Lapp/flux/phone/Main$$ExternalSyntheticLambda102;

    invoke-direct {v4, p0, p3, p1, v1}, Lapp/flux/phone/Main$$ExternalSyntheticLambda102;-><init>(Lapp/flux/phone/Main;Ljava/lang/String;II)V

    .line 1328
    invoke-virtual {v0, v2, v3, v4}, Lapp/flux/phone/Main$Sheet;->item(ILjava/lang/String;Ljava/lang/Runnable;)V

    .line 1326
    add-int/lit8 v1, v1, 0x1

    goto :goto_0
.end method

.method synthetic lambda$46$app-flux-phone-Main(Ljava/lang/String;II)V
    .locals 2

    .line 1332
    iget-object v0, p0, Lapp/flux/phone/Main;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "controls"

    invoke-static {p1, p2, p3}, Lapp/flux/phone/Controls;->pick(Ljava/lang/String;II)Ljava/lang/String;

    move-result-object p1

    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 1333
    invoke-virtual {p0}, Lapp/flux/phone/Main;->controls()V

    .line 1334
    return-void
.end method

.method synthetic lambda$47$app-flux-phone-Main()V
    .locals 2

    .line 1343
    iget-object v0, p0, Lapp/flux/phone/Main;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "controls"

    invoke-interface {v0, v1}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 1344
    invoke-virtual {p0}, Lapp/flux/phone/Main;->controls()V

    .line 1345
    return-void
.end method

.method synthetic lambda$48$app-flux-phone-Main([I[Landroid/widget/TextView;Landroid/widget/LinearLayout;Landroid/widget/TextView;Landroid/view/View;Lapp/flux/phone/Main$Sheet;)V
    .locals 6

    .line 1378
    const/4 v0, 0x1

    aget v1, p1, v0

    const/4 v2, 0x0

    aget v3, p1, v2

    add-int/lit8 v3, v3, -0x6

    invoke-static {v1, v3}, Ljava/lang/Math;->min(II)I

    move-result v1

    aput v1, p1, v0

    .line 1379
    move v1, v2

    :goto_0
    const/4 v3, 0x3

    if-lt v1, v3, :cond_0

    .line 1380
    invoke-virtual {p3}, Landroid/widget/LinearLayout;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p2

    aget p3, p1, v2

    int-to-float p3, p3

    invoke-virtual {p0, p3}, Lapp/flux/phone/Main;->d(F)I

    move-result p3

    iput p3, p2, Landroid/view/ViewGroup$LayoutParams;->height:I

    .line 1381
    invoke-virtual {p4}, Landroid/widget/TextView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p2

    invoke-virtual {p4}, Landroid/widget/TextView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p3

    aget p4, p1, v0

    int-to-float p4, p4

    invoke-virtual {p0, p4}, Lapp/flux/phone/Main;->d(F)I

    move-result p4

    iput p4, p3, Landroid/view/ViewGroup$LayoutParams;->height:I

    iput p4, p2, Landroid/view/ViewGroup$LayoutParams;->width:I

    .line 1382
    invoke-virtual {p5}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p2

    const/4 p3, 0x2

    aget p1, p1, p3

    int-to-float p1, p1

    invoke-virtual {p0, p1}, Lapp/flux/phone/Main;->d(F)I

    move-result p1

    iput p1, p2, Landroid/view/ViewGroup$LayoutParams;->height:I

    .line 1383
    iget-object p1, p6, Lapp/flux/phone/Main$Sheet;->body:Landroid/widget/LinearLayout;

    invoke-virtual {p1}, Landroid/widget/LinearLayout;->requestLayout()V

    .line 1384
    return-void

    .line 1379
    :cond_0
    aget-object v3, p2, v1

    new-instance v4, Ljava/lang/StringBuilder;

    aget v5, p1, v1

    invoke-static {v5}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v5

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v5, " dp"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_0
.end method

.method synthetic lambda$5$app-flux-phone-Main(Lapp/flux/phone/Main$Sheet;)V
    .locals 4

    .line 195
    iget-object v0, p0, Lapp/flux/phone/Main;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    .line 196
    const/4 v1, 0x0

    :goto_0
    iget-object v2, p0, Lapp/flux/phone/Main;->keys:[Ljava/lang/String;

    array-length v2, v2

    if-lt v1, v2, :cond_1

    .line 198
    iget-boolean v1, p0, Lapp/flux/phone/Main;->changedPhoto:Z

    if-eqz v1, :cond_0

    .line 199
    iget-object v1, p0, Lapp/flux/phone/Main;->draftFace:Landroid/graphics/Bitmap;

    iput-object v1, p0, Lapp/flux/phone/Main;->savedFace:Landroid/graphics/Bitmap;

    .line 200
    const-string v1, "me.photo"

    const/4 v2, 0x1

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    .line 201
    iget-object v1, p0, Lapp/flux/phone/Main;->savedFace:Landroid/graphics/Bitmap;

    .line 202
    sget-object v2, Lapp/flux/phone/Main;->saveExecutor:Ljava/util/concurrent/ExecutorService;

    .line 203
    new-instance v3, Lapp/flux/phone/Main$$ExternalSyntheticLambda17;

    invoke-direct {v3, p0, v1}, Lapp/flux/phone/Main$$ExternalSyntheticLambda17;-><init>(Lapp/flux/phone/Main;Landroid/graphics/Bitmap;)V

    .line 202
    invoke-interface {v2, v3}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 222
    :cond_0
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 223
    invoke-virtual {p0}, Lapp/flux/phone/Main;->updateMe()V

    .line 224
    invoke-virtual {p1}, Lapp/flux/phone/Main$Sheet;->dismiss()V

    .line 225
    return-void

    .line 197
    :cond_1
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "me."

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v3, p0, Lapp/flux/phone/Main;->keys:[Ljava/lang/String;

    aget-object v3, v3, v1

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    iget-object v3, p0, Lapp/flux/phone/Main;->fields:[Landroid/widget/EditText;

    aget-object v3, v3, v1

    invoke-virtual {v3}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v3

    invoke-interface {v0, v2, v3}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 196
    add-int/lit8 v1, v1, 0x1

    goto :goto_0
.end method

.method synthetic lambda$52$app-flux-phone-Main([Z[Ljava/lang/String;[I)V
    .locals 3

    .line 1440
    iget-object v0, p0, Lapp/flux/phone/Main;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const/4 v1, 0x0

    aget-boolean p1, p1, v1

    const-string v2, "denseList"

    invoke-interface {v0, v2, p1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    .line 1441
    nop

    :goto_0
    const/4 v0, 0x3

    if-lt v1, v0, :cond_0

    .line 1442
    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 1443
    invoke-virtual {p0}, Lapp/flux/phone/Main;->recreate()V

    .line 1444
    return-void

    .line 1441
    :cond_0
    aget-object v0, p2, v1

    aget v2, p3, v1

    invoke-interface {p1, v0, v2}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    add-int/lit8 v1, v1, 0x1

    goto :goto_0
.end method

.method synthetic lambda$53$app-flux-phone-Main([I[I[ZLandroid/widget/LinearLayout;Landroid/widget/LinearLayout;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/LinearLayout;Landroid/widget/TextView;Landroid/widget/TextView;[Ljava/lang/String;[Landroid/view/View;)V
    .locals 12

    .line 1476
    move-object v0, p0

    move-object/from16 v1, p6

    move-object/from16 v2, p9

    const/4 v3, 0x0

    aget v4, p1, v3

    const/4 v5, 0x1

    if-nez v4, :cond_0

    move v4, v5

    goto :goto_0

    :cond_0
    move v4, v3

    .line 1477
    :goto_0
    if-eqz v4, :cond_1

    const v6, 0x106003b

    invoke-virtual {p0, v6}, Lapp/flux/phone/Main;->getColor(I)I

    move-result v6

    goto :goto_1

    :cond_1
    aget v6, p1, v3

    aget v6, p2, v6

    .line 1479
    :goto_1
    aget-boolean v7, p3, v3

    if-eqz v7, :cond_2

    .line 1480
    const/high16 v7, -0x1000000

    goto :goto_2

    .line 1481
    :cond_2
    if-eqz v4, :cond_3

    .line 1482
    const v7, 0x1060028

    invoke-virtual {p0, v7}, Lapp/flux/phone/Main;->getColor(I)I

    move-result v7

    goto :goto_2

    .line 1483
    :cond_3
    const v7, -0xe6e5e5

    const v8, 0x3d0b4396    # 0.034f

    invoke-static {v7, v6, v8}, Lapp/flux/phone/Main;->tone(IIF)I

    move-result v7

    .line 1478
    :goto_2
    nop

    .line 1485
    aget-boolean v8, p3, v3

    if-eqz v8, :cond_4

    .line 1486
    const v8, -0xe8e7e6

    goto :goto_3

    .line 1487
    :cond_4
    if-eqz v4, :cond_5

    .line 1488
    const v8, 0x1060034

    invoke-virtual {p0, v8}, Lapp/flux/phone/Main;->getColor(I)I

    move-result v8

    goto :goto_3

    .line 1489
    :cond_5
    const v8, -0xd3d1d0

    const v9, 0x3d6d9168    # 0.058f

    invoke-static {v8, v6, v9}, Lapp/flux/phone/Main;->tone(IIF)I

    move-result v8

    .line 1484
    :goto_3
    nop

    .line 1490
    const/16 v9, 0x1a

    move-object/from16 v10, p4

    invoke-virtual {p0, v10, v7, v9}, Lapp/flux/phone/Main;->bg(Landroid/view/View;II)V

    .line 1491
    const/16 v9, 0x14

    move-object/from16 v10, p5

    invoke-virtual {p0, v10, v8, v9}, Lapp/flux/phone/Main;->bg(Landroid/view/View;II)V

    .line 1492
    const v10, 0x3e3851ec    # 0.18f

    invoke-static {v8, v6, v10}, Lapp/flux/phone/Main;->tone(IIF)I

    move-result v10

    const/16 v11, 0x16

    invoke-virtual {p0, v1, v10, v11}, Lapp/flux/phone/Main;->bg(Landroid/view/View;II)V

    .line 1493
    invoke-virtual {v1, v6}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1494
    move-object/from16 v1, p7

    invoke-virtual {v1, v6}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1495
    nop

    .line 1496
    nop

    .line 1497
    aget-boolean v1, p3, v3

    const v10, 0x106004d

    if-eqz v1, :cond_6

    .line 1498
    const v1, -0xefeeed

    goto :goto_4

    .line 1499
    :cond_6
    if-eqz v4, :cond_7

    .line 1501
    const/high16 v1, 0x3f000000    # 0.5f

    invoke-static {v7, v8, v1}, Lapp/flux/phone/Main;->tone(IIF)I

    move-result v1

    .line 1502
    invoke-virtual {p0, v10}, Lapp/flux/phone/Main;->getColor(I)I

    move-result v7

    .line 1503
    nop

    .line 1500
    const v8, 0x3dcccccd    # 0.1f

    invoke-static {v1, v7, v8}, Lapp/flux/phone/Main;->tone(IIF)I

    move-result v1

    .line 1503
    goto :goto_4

    .line 1504
    :cond_7
    const v1, -0xdbd9d9

    const v7, 0x3d54fdf4    # 0.052f

    invoke-static {v1, v6, v7}, Lapp/flux/phone/Main;->tone(IIF)I

    move-result v1

    .line 1505
    :goto_4
    nop

    .line 1495
    const/16 v7, 0x12

    move-object/from16 v8, p8

    invoke-virtual {p0, v8, v1, v7}, Lapp/flux/phone/Main;->bg(Landroid/view/View;II)V

    .line 1506
    nop

    .line 1507
    nop

    .line 1508
    const/16 v1, 0x22

    if-eqz v4, :cond_9

    .line 1509
    nop

    .line 1510
    sget v7, Landroid/os/Build$VERSION;->SDK_INT:I

    if-lt v7, v1, :cond_8

    .line 1511
    const v10, 0x106008d

    goto :goto_5

    .line 1512
    :cond_8
    nop

    .line 1509
    :goto_5
    invoke-virtual {p0, v10}, Lapp/flux/phone/Main;->getColor(I)I

    move-result v7

    .line 1512
    goto :goto_6

    .line 1513
    :cond_9
    const v7, -0xdbd8d6

    const v8, 0x3e0f5c29    # 0.14f

    invoke-static {v7, v6, v8}, Lapp/flux/phone/Main;->tone(IIF)I

    move-result v7

    .line 1514
    :goto_6
    nop

    .line 1506
    invoke-virtual {p0, v2, v7, v9}, Lapp/flux/phone/Main;->bg(Landroid/view/View;II)V

    .line 1515
    nop

    .line 1516
    if-eqz v4, :cond_b

    .line 1517
    nop

    .line 1518
    sget v4, Landroid/os/Build$VERSION;->SDK_INT:I

    if-lt v4, v1, :cond_a

    .line 1519
    const v1, 0x106008e

    goto :goto_7

    .line 1520
    :cond_a
    const v1, 0x1060047

    .line 1517
    :goto_7
    invoke-virtual {p0, v1}, Lapp/flux/phone/Main;->getColor(I)I

    move-result v6

    .line 1520
    goto :goto_8

    .line 1521
    :cond_b
    nop

    .line 1515
    :goto_8
    invoke-virtual {v2, v6}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1522
    new-instance v0, Ljava/lang/StringBuilder;

    aget v1, p1, v3

    aget-object v1, p11, v1

    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    aget-boolean v1, p3, v3

    if-eqz v1, :cond_c

    const-string v1, "  \u00b7  AMOLED"

    goto :goto_9

    :cond_c
    const-string v1, "  \u00b7  Dark"

    :goto_9
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    move-object/from16 v1, p10

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1523
    move v0, v3

    :goto_a
    const/4 v1, 0x7

    if-lt v0, v1, :cond_d

    .line 1527
    return-void

    .line 1524
    :cond_d
    aget-object v1, p12, v0

    aget v2, p1, v3

    if-ne v0, v2, :cond_e

    const/high16 v2, 0x3f800000    # 1.0f

    goto :goto_b

    :cond_e
    const v2, 0x3f147ae1    # 0.58f

    :goto_b
    invoke-virtual {v1, v2}, Landroid/view/View;->setAlpha(F)V

    .line 1525
    aget-object v1, p12, v0

    aget v2, p1, v3

    if-ne v0, v2, :cond_f

    move v2, v5

    goto :goto_c

    :cond_f
    move v2, v3

    :goto_c
    invoke-virtual {v1, v2}, Landroid/view/View;->setSelected(Z)V

    .line 1523
    add-int/lit8 v0, v0, 0x1

    goto :goto_a
.end method

.method synthetic lambda$56$app-flux-phone-Main([I[I[Z)V
    .locals 4

    .line 1556
    iget-object v0, p0, Lapp/flux/phone/Main;->prefs:Landroid/content/SharedPreferences;

    .line 1557
    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    .line 1558
    const/4 v1, 0x0

    aget v2, p1, v1

    if-nez v2, :cond_0

    const/4 v2, 0x1

    goto :goto_0

    :cond_0
    move v2, v1

    :goto_0
    const-string v3, "dynamic"

    invoke-interface {v0, v3, v2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    .line 1559
    aget v2, p1, v1

    if-nez v2, :cond_1

    iget p1, p0, Lapp/flux/phone/Main;->accent:I

    goto :goto_1

    :cond_1
    aget p1, p1, v1

    aget p1, p2, p1

    :goto_1
    const-string p2, "accent"

    invoke-interface {v0, p2, p1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    .line 1560
    const-string p2, "black"

    aget-boolean v0, p3, v1

    invoke-interface {p1, p2, v0}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    .line 1561
    aget-boolean p2, p3, v1

    const-string p3, "theme"

    if-eqz p2, :cond_2

    goto :goto_2

    :cond_2
    iget-object p2, p0, Lapp/flux/phone/Main;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {p2, p3, v1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v1

    :goto_2
    invoke-interface {p1, p3, v1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    .line 1562
    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 1563
    invoke-virtual {p0}, Lapp/flux/phone/Main;->recreate()V

    .line 1564
    return-void
.end method

.method synthetic lambda$57$app-flux-phone-Main(ILapp/flux/phone/Main$Sheet;)V
    .locals 2

    .line 1588
    iget-object v0, p0, Lapp/flux/phone/Main;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "callShape"

    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 1589
    invoke-virtual {p2}, Lapp/flux/phone/Main$Sheet;->dismiss()V

    .line 1590
    return-void
.end method

.method synthetic lambda$59$app-flux-phone-Main(I)V
    .locals 2

    .line 1610
    iget-object v0, p0, Lapp/flux/phone/Main;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "buzz"

    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 1611
    iget-object p1, p0, Lapp/flux/phone/Main;->nav:Landroid/widget/LinearLayout;

    invoke-virtual {p0, p1}, Lapp/flux/phone/Main;->buzz(Landroid/view/View;)V

    .line 1612
    return-void
.end method

.method synthetic lambda$6$app-flux-phone-Main(Landroid/graphics/Bitmap;)V
    .locals 4

    .line 204
    new-instance v0, Landroid/util/AtomicFile;

    invoke-virtual {p0}, Lapp/flux/phone/Main;->myPhoto()Ljava/io/File;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/util/AtomicFile;-><init>(Ljava/io/File;)V

    .line 205
    nop

    .line 207
    if-nez p1, :cond_0

    .line 208
    :try_start_0
    invoke-virtual {v0}, Landroid/util/AtomicFile;->delete()V

    .line 209
    return-void

    .line 211
    :cond_0
    invoke-virtual {v0}, Landroid/util/AtomicFile;->startWrite()Ljava/io/FileOutputStream;

    move-result-object v1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_1

    .line 212
    nop

    .line 213
    :try_start_1
    sget-object v2, Landroid/graphics/Bitmap$CompressFormat;->JPEG:Landroid/graphics/Bitmap$CompressFormat;

    .line 212
    const/16 v3, 0x5c

    invoke-virtual {p1, v2, v3, v1}, Landroid/graphics/Bitmap;->compress(Landroid/graphics/Bitmap$CompressFormat;ILjava/io/OutputStream;)Z

    move-result p1

    .line 213
    if-eqz p1, :cond_1

    .line 215
    invoke-virtual {v0, v1}, Landroid/util/AtomicFile;->finishWrite(Ljava/io/FileOutputStream;)V

    .line 216
    goto :goto_1

    .line 214
    :cond_1
    new-instance p1, Ljava/io/IOException;

    invoke-direct {p1}, Ljava/io/IOException;-><init>()V

    throw p1
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    .line 216
    :catch_0
    move-exception p1

    goto :goto_0

    :catch_1
    move-exception p1

    .line 217
    const/4 v1, 0x0

    :goto_0
    invoke-virtual {v0, v1}, Landroid/util/AtomicFile;->failWrite(Ljava/io/FileOutputStream;)V

    .line 218
    new-instance p1, Lapp/flux/phone/Main$$ExternalSyntheticLambda254;

    invoke-direct {p1, p0}, Lapp/flux/phone/Main$$ExternalSyntheticLambda254;-><init>(Lapp/flux/phone/Main;)V

    invoke-virtual {p0, p1}, Lapp/flux/phone/Main;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 220
    :goto_1
    return-void
.end method

.method synthetic lambda$60$app-flux-phone-Main()V
    .locals 2

    .line 1783
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lapp/flux/phone/Live;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const/high16 v1, 0x10000000

    invoke-virtual {v0, v1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    move-result-object v0

    invoke-virtual {p0, v0}, Lapp/flux/phone/Main;->open(Landroid/content/Intent;)V

    return-void
.end method

.method synthetic lambda$62$app-flux-phone-Main(Landroid/telecom/Call;)V
    .locals 2

    .line 1810
    invoke-static {}, Lapp/flux/phone/Line;->main()Landroid/telecom/Call;

    move-result-object v0

    if-ne v0, p1, :cond_0

    invoke-static {p1}, Lapp/flux/phone/Line;->state(Landroid/telecom/Call;)I

    move-result v0

    const/4 v1, 0x2

    if-ne v0, v1, :cond_0

    .line 1811
    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/telecom/Call;->answer(I)V

    .line 1812
    new-instance p1, Landroid/content/Intent;

    const-class v0, Lapp/flux/phone/Live;

    invoke-direct {p1, p0, v0}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {p0, p1}, Lapp/flux/phone/Main;->open(Landroid/content/Intent;)V

    .line 1814
    :cond_0
    return-void
.end method

.method synthetic lambda$66$app-flux-phone-Main()V
    .locals 3

    .line 1842
    nop

    .line 1843
    new-instance v0, Landroid/content/Intent;

    .line 1844
    nop

    .line 1845
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "package:"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Lapp/flux/phone/Main;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    .line 1843
    const-string v2, "android.settings.MANAGE_APP_USE_FULL_SCREEN_INTENT"

    invoke-direct {v0, v2, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    .line 1842
    invoke-virtual {p0, v0}, Lapp/flux/phone/Main;->open(Landroid/content/Intent;)V

    .line 1845
    return-void
.end method

.method synthetic lambda$67$app-flux-phone-Main(I)V
    .locals 25

    .line 1850
    move-object/from16 v1, p0

    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    .line 1851
    new-instance v4, Ljava/util/HashMap;

    invoke-direct {v4}, Ljava/util/HashMap;-><init>()V

    .line 1852
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    .line 1853
    const-string v5, "android.permission.READ_CONTACTS"

    invoke-virtual {v1, v5}, Lapp/flux/phone/Main;->ok(Ljava/lang/String;)Z

    move-result v5

    const/4 v6, 0x4

    const/4 v7, 0x2

    const/4 v8, 0x3

    const/4 v10, 0x5

    const/4 v11, 0x0

    const/4 v12, 0x1

    if-eqz v5, :cond_d

    .line 1854
    nop

    .line 1855
    :try_start_0
    invoke-virtual/range {p0 .. p0}, Lapp/flux/phone/Main;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v13

    .line 1857
    sget-object v14, Landroid/provider/ContactsContract$CommonDataKinds$Phone;->CONTENT_URI:Landroid/net/Uri;

    .line 1858
    nop

    .line 1859
    const-string v15, "display_name"

    .line 1860
    const-string v16, "data1"

    .line 1861
    const-string v17, "photo_uri"

    .line 1862
    const-string v18, "contact_id"

    .line 1863
    const-string v19, "starred"

    .line 1864
    const-string v20, "photo_thumb_uri"

    filled-new-array/range {v15 .. v20}, [Ljava/lang/String;

    move-result-object v15

    .line 1866
    nop

    .line 1867
    nop

    .line 1868
    const-string v18, "sort_key ASC"

    .line 1856
    const/16 v16, 0x0

    const/16 v17, 0x0

    invoke-virtual/range {v13 .. v18}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v5
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    .line 1854
    nop

    .line 1869
    nop

    :goto_0
    if-eqz v5, :cond_a

    :try_start_1
    invoke-interface {v5}, Landroid/database/Cursor;->moveToNext()Z

    move-result v13

    if-nez v13, :cond_0

    goto/16 :goto_5

    .line 1870
    :cond_0
    invoke-interface {v5, v12}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v13

    .line 1871
    invoke-static {v13}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v14

    if-nez v14, :cond_8

    .line 1872
    new-instance v14, Ljava/lang/StringBuilder;

    invoke-interface {v5, v8}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v15

    invoke-static/range {v15 .. v16}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v15

    invoke-direct {v14, v15}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v15, ":"

    invoke-virtual {v14, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v14

    invoke-static {v13}, Landroid/telephony/PhoneNumberUtils;->normalizeNumber(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v15

    invoke-virtual {v14, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v14

    invoke-virtual {v14}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v0, v14}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    move-result v14

    if-nez v14, :cond_1

    .line 1873
    goto :goto_0

    .line 1875
    :cond_1
    new-instance v14, Lapp/flux/phone/Main$P;

    .line 1876
    invoke-interface {v5, v11}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v15

    .line 1877
    nop

    .line 1878
    invoke-interface {v5, v7}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v16

    if-eqz v16, :cond_2

    invoke-interface {v5, v7}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v16

    goto :goto_1

    :cond_2
    invoke-interface {v5, v10}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v16

    :goto_1
    move-object/from16 v9, v16

    .line 1875
    invoke-direct {v14, v15, v13, v9}, Lapp/flux/phone/Main$P;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 1874
    nop

    .line 1879
    invoke-interface {v5, v8}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v10

    iput-wide v10, v14, Lapp/flux/phone/Main$P;->id:J

    .line 1880
    invoke-interface {v5, v6}, Landroid/database/Cursor;->getInt(I)I

    move-result v10

    if-lez v10, :cond_3

    move v10, v12

    goto :goto_2

    :cond_3
    const/4 v10, 0x0

    :goto_2
    iput-boolean v10, v14, Lapp/flux/phone/Main$P;->star:Z

    .line 1881
    iput-object v13, v14, Lapp/flux/phone/Main$P;->info:Ljava/lang/String;

    .line 1882
    iget-object v10, v14, Lapp/flux/phone/Main$P;->name:Ljava/lang/String;

    iget-object v11, v14, Lapp/flux/phone/Main$P;->name:Ljava/lang/String;

    const/4 v15, 0x0

    invoke-virtual {v11, v15, v12}, Ljava/lang/String;->offsetByCodePoints(II)I

    move-result v11

    invoke-virtual {v10, v15, v11}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/String;->toUpperCase()Ljava/lang/String;

    move-result-object v10

    iput-object v10, v14, Lapp/flux/phone/Main$P;->group:Ljava/lang/String;

    .line 1883
    iget-object v10, v14, Lapp/flux/phone/Main$P;->name:Ljava/lang/String;

    invoke-static {v10}, Lapp/flux/phone/Digits;->t9(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    iput-object v10, v14, Lapp/flux/phone/Main$P;->t9:Ljava/lang/String;

    .line 1884
    invoke-static {v13}, Lapp/flux/phone/Digits;->only(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    iput-object v10, v14, Lapp/flux/phone/Main$P;->digits:Ljava/lang/String;

    .line 1885
    invoke-virtual {v1, v13}, Lapp/flux/phone/Main;->phoneKey(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    iput-object v10, v14, Lapp/flux/phone/Main$P;->matchKey:Ljava/lang/String;

    .line 1886
    invoke-virtual {v2, v14}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 1887
    iget-object v10, v14, Lapp/flux/phone/Main$P;->matchKey:Ljava/lang/String;

    invoke-virtual {v4, v10}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Lapp/flux/phone/Main$P;

    .line 1888
    iget-object v11, v14, Lapp/flux/phone/Main$P;->matchKey:Ljava/lang/String;

    invoke-virtual {v11}, Ljava/lang/String;->isEmpty()Z

    move-result v11

    if-nez v11, :cond_7

    .line 1889
    if-eqz v10, :cond_4

    move v11, v12

    goto :goto_3

    :cond_4
    const/4 v11, 0x0

    :goto_3
    if-eqz v10, :cond_5

    iget-boolean v10, v10, Lapp/flux/phone/Main$P;->star:Z

    if-eqz v10, :cond_5

    move v10, v12

    goto :goto_4

    :cond_5
    const/4 v10, 0x0

    :goto_4
    iget-boolean v13, v14, Lapp/flux/phone/Main$P;->star:Z

    invoke-static {v11, v10, v13}, Lapp/flux/phone/Recents;->replace(ZZZ)Z

    move-result v10

    if-eqz v10, :cond_6

    .line 1890
    iget-object v10, v14, Lapp/flux/phone/Main$P;->matchKey:Ljava/lang/String;

    invoke-virtual {v4, v10, v14}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    const/4 v10, 0x5

    const/4 v11, 0x0

    goto/16 :goto_0

    .line 1889
    :cond_6
    const/4 v10, 0x5

    const/4 v11, 0x0

    goto/16 :goto_0

    .line 1888
    :cond_7
    const/4 v10, 0x5

    const/4 v11, 0x0

    goto/16 :goto_0

    .line 1871
    :cond_8
    const/4 v10, 0x5

    const/4 v11, 0x0

    goto/16 :goto_0

    .line 1892
    :catchall_0
    move-exception v0

    move-object v10, v0

    if-eqz v5, :cond_9

    :try_start_2
    invoke-interface {v5}, Landroid/database/Cursor;->close()V

    :cond_9
    throw v10
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    :catchall_1
    move-exception v0

    goto :goto_6

    :cond_a
    :goto_5
    if-eqz v5, :cond_d

    :try_start_3
    invoke-interface {v5}, Landroid/database/Cursor;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    goto :goto_8

    :catchall_2
    move-exception v0

    const/4 v10, 0x0

    :goto_6
    if-eqz v10, :cond_b

    if-eq v10, v0, :cond_c

    :try_start_4
    invoke-virtual {v10, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    goto :goto_7

    :cond_b
    move-object v10, v0

    :cond_c
    :goto_7
    throw v10
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_0

    :catch_0
    move-exception v0

    .line 1894
    :cond_d
    :goto_8
    new-instance v0, Ljava/text/SimpleDateFormat;

    const-string v5, "MMM d, yyyy"

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v10

    invoke-direct {v0, v5, v10}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    .line 1895
    invoke-static/range {p0 .. p0}, Landroid/text/format/DateFormat;->getTimeFormat(Landroid/content/Context;)Ljava/text/DateFormat;

    move-result-object v5

    .line 1896
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v10

    .line 1897
    invoke-virtual {v10}, Ljava/util/Calendar;->getTime()Ljava/util/Date;

    move-result-object v11

    invoke-virtual {v0, v11}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v11

    .line 1898
    const/4 v13, -0x1

    const/4 v9, 0x5

    invoke-virtual {v10, v9, v13}, Ljava/util/Calendar;->add(II)V

    .line 1899
    invoke-virtual {v10}, Ljava/util/Calendar;->getTime()Ljava/util/Date;

    move-result-object v10

    invoke-virtual {v0, v10}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v10

    .line 1900
    const-string v13, "android.permission.READ_CALL_LOG"

    invoke-virtual {v1, v13}, Lapp/flux/phone/Main;->ok(Ljava/lang/String;)Z

    move-result v14

    if-eqz v14, :cond_27

    .line 1901
    :try_start_5
    invoke-static/range {p0 .. p0}, Lapp/flux/phone/Connect;->query(Landroid/content/Context;)Landroid/database/Cursor;

    move-result-object v14
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_b

    .line 1902
    nop

    :goto_9
    if-eqz v14, :cond_24

    :try_start_6
    invoke-interface {v14}, Landroid/database/Cursor;->moveToNext()Z

    move-result v16

    if-nez v16, :cond_e

    move-object v4, v2

    move-object v12, v13

    goto/16 :goto_1b

    .line 1903
    :cond_e
    const/4 v9, 0x7

    invoke-interface {v14, v9}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v9

    invoke-static {v9}, Lapp/flux/phone/AppSource;->pkg(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    .line 1904
    invoke-virtual {v9}, Ljava/lang/String;->isEmpty()Z

    move-result v18
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_8

    if-nez v18, :cond_f

    :try_start_7
    invoke-static {v1, v9}, Lapp/flux/phone/Connect;->allowed(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v18
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_3

    if-nez v18, :cond_f

    goto :goto_9

    .line 1946
    :catchall_3
    move-exception v0

    move-object v9, v0

    move-object v4, v2

    :goto_a
    move-object v12, v13

    goto/16 :goto_1a

    .line 1905
    :cond_f
    const/4 v15, 0x0

    :try_start_8
    invoke-interface {v14, v15}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v18

    .line 1906
    const/4 v15, 0x5

    invoke-interface {v14, v15}, Landroid/database/Cursor;->getInt(I)I

    move-result v8

    move-object v15, v9

    if-ne v8, v12, :cond_11

    if-nez v18, :cond_10

    goto :goto_c

    :cond_10
    :goto_b
    move-object/from16 v8, v18

    goto :goto_d

    :cond_11
    :goto_c
    const-string v18, ""

    goto :goto_b

    .line 1907
    :goto_d
    invoke-virtual {v15}, Ljava/lang/String;->isEmpty()Z

    move-result v18
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_8

    if-eqz v18, :cond_12

    :try_start_9
    invoke-virtual {v1, v8}, Lapp/flux/phone/Main;->phoneKey(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v18
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_3

    move-object/from16 v9, v18

    goto :goto_e

    :cond_12
    move-object v9, v8

    .line 1908
    :goto_e
    :try_start_a
    invoke-virtual {v15}, Ljava/lang/String;->isEmpty()Z

    move-result v20
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_8

    if-eqz v20, :cond_13

    :try_start_b
    invoke-virtual {v4, v9}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v20

    check-cast v20, Lapp/flux/phone/Main$P;
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_3

    move-object/from16 v7, v20

    goto :goto_f

    :cond_13
    const/4 v7, 0x0

    .line 1910
    :goto_f
    :try_start_c
    new-instance v6, Lapp/flux/phone/Main$P;

    .line 1911
    invoke-virtual {v8}, Ljava/lang/String;->isEmpty()Z

    move-result v22
    :try_end_c
    .catchall {:try_start_c .. :try_end_c} :catchall_8

    if-eqz v22, :cond_14

    .line 1912
    :try_start_d
    const-string v22, "Private number"

    move-object/from16 v12, v22

    goto :goto_10

    .line 1913
    :cond_14
    if-nez v7, :cond_15

    invoke-interface {v14, v12}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v22
    :try_end_d
    .catchall {:try_start_d .. :try_end_d} :catchall_3

    move-object/from16 v12, v22

    goto :goto_10

    :cond_15
    :try_start_e
    iget-object v12, v7, Lapp/flux/phone/Main$P;->name:Ljava/lang/String;
    :try_end_e
    .catchall {:try_start_e .. :try_end_e} :catchall_8

    .line 1914
    :goto_10
    nop

    .line 1915
    if-eqz v7, :cond_17

    move-object/from16 v23, v4

    :try_start_f
    iget-object v4, v7, Lapp/flux/phone/Main$P;->photo:Ljava/lang/String;

    if-nez v4, :cond_16

    goto :goto_11

    :cond_16
    iget-object v4, v7, Lapp/flux/phone/Main$P;->photo:Ljava/lang/String;
    :try_end_f
    .catchall {:try_start_f .. :try_end_f} :catchall_3

    goto :goto_12

    :cond_17
    move-object/from16 v23, v4

    :goto_11
    const/4 v4, 0x4

    :try_start_10
    invoke-interface {v14, v4}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v21

    move-object/from16 v4, v21

    .line 1910
    :goto_12
    invoke-direct {v6, v12, v8, v4}, Lapp/flux/phone/Main$P;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    :try_end_10
    .catchall {:try_start_10 .. :try_end_10} :catchall_8

    .line 1909
    nop

    .line 1916
    if-eqz v7, :cond_18

    .line 1917
    move-object v4, v2

    :try_start_11
    iget-wide v1, v7, Lapp/flux/phone/Main$P;->id:J

    iput-wide v1, v6, Lapp/flux/phone/Main$P;->id:J

    .line 1918
    iget-boolean v1, v7, Lapp/flux/phone/Main$P;->star:Z

    iput-boolean v1, v6, Lapp/flux/phone/Main$P;->star:Z
    :try_end_11
    .catchall {:try_start_11 .. :try_end_11} :catchall_4

    goto :goto_13

    .line 1946
    :catchall_4
    move-exception v0

    move-object v9, v0

    goto :goto_a

    .line 1916
    :cond_18
    move-object v4, v2

    .line 1920
    :goto_13
    move-object v2, v13

    const/4 v1, 0x2

    :try_start_12
    invoke-interface {v14, v1}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v12

    iput-wide v12, v6, Lapp/flux/phone/Main$P;->date:J

    .line 1921
    const/4 v1, 0x6

    invoke-interface {v14, v1}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v12

    iput-wide v12, v6, Lapp/flux/phone/Main$P;->duration:J

    .line 1922
    iput-object v15, v6, Lapp/flux/phone/Main$P;->app:Ljava/lang/String;

    .line 1923
    const/16 v7, 0x8

    invoke-interface {v14, v7}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v12

    iput-wide v12, v6, Lapp/flux/phone/Main$P;->logId:J

    .line 1924
    invoke-virtual {v15}, Ljava/lang/String;->isEmpty()Z

    move-result v7
    :try_end_12
    .catchall {:try_start_12 .. :try_end_12} :catchall_7

    if-nez v7, :cond_1c

    .line 1925
    const/4 v7, 0x5

    :try_start_13
    invoke-interface {v14, v7}, Landroid/database/Cursor;->getInt(I)I

    move-result v12

    const/4 v13, 0x1

    if-ne v12, v13, :cond_19

    invoke-interface {v14, v13}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v12

    goto :goto_14

    :cond_19
    const/4 v12, 0x0

    .line 1926
    :goto_14
    nop

    .line 1927
    if-eqz v12, :cond_1a

    invoke-virtual {v12}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v18

    invoke-virtual/range {v18 .. v18}, Ljava/lang/String;->isEmpty()Z

    move-result v18

    if-nez v18, :cond_1a

    .line 1928
    move-object v8, v12

    goto :goto_15

    .line 1929
    :cond_1a
    invoke-virtual {v8}, Ljava/lang/String;->isEmpty()Z

    move-result v12

    if-eqz v12, :cond_1b

    invoke-static {v15}, Lapp/flux/phone/AppSource;->label(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    .line 1926
    :cond_1b
    :goto_15
    iput-object v8, v6, Lapp/flux/phone/Main$P;->name:Ljava/lang/String;
    :try_end_13
    .catchall {:try_start_13 .. :try_end_13} :catchall_5

    goto :goto_16

    .line 1946
    :catchall_5
    move-exception v0

    move-object v9, v0

    move-object v12, v2

    goto/16 :goto_1a

    .line 1924
    :cond_1c
    const/4 v13, 0x1

    .line 1931
    :goto_16
    :try_start_14
    iget-object v8, v6, Lapp/flux/phone/Main$P;->name:Ljava/lang/String;
    :try_end_14
    .catchall {:try_start_14 .. :try_end_14} :catchall_7

    move-object v12, v2

    :try_start_15
    iget-wide v1, v6, Lapp/flux/phone/Main$P;->logId:J

    invoke-static {v15, v9, v8, v1, v2}, Lapp/flux/phone/AppSource;->key(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;J)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v6, Lapp/flux/phone/Main$P;->matchKey:Ljava/lang/String;

    .line 1932
    const/4 v1, 0x3

    invoke-interface {v14, v1}, Landroid/database/Cursor;->getInt(I)I

    move-result v2

    iput v2, v6, Lapp/flux/phone/Main$P;->type:I

    .line 1933
    new-instance v1, Ljava/util/Date;

    iget-wide v8, v6, Lapp/flux/phone/Main$P;->date:J

    invoke-direct {v1, v8, v9}, Ljava/util/Date;-><init>(J)V

    .line 1934
    invoke-virtual {v0, v1}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v2

    .line 1935
    invoke-virtual {v2, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_1d

    const-string v2, "Today"

    goto :goto_17

    :cond_1d
    invoke-virtual {v2, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_1e

    const-string v2, "Yesterday"

    :cond_1e
    :goto_17
    iput-object v2, v6, Lapp/flux/phone/Main$P;->group:Ljava/lang/String;

    .line 1936
    nop

    .line 1937
    new-instance v2, Ljava/lang/StringBuilder;

    iget v8, v6, Lapp/flux/phone/Main$P;->type:I

    const/4 v9, 0x2

    if-ne v8, v9, :cond_1f

    .line 1938
    const-string v8, "Outgoing"

    const/4 v15, 0x3

    goto :goto_18

    .line 1939
    :cond_1f
    iget v8, v6, Lapp/flux/phone/Main$P;->type:I

    const/4 v15, 0x3

    if-ne v8, v15, :cond_20

    .line 1940
    const-string v8, "Missed"

    goto :goto_18

    .line 1941
    :cond_20
    iget v8, v6, Lapp/flux/phone/Main$P;->type:I

    const/4 v7, 0x5

    if-ne v8, v7, :cond_21

    const-string v8, "Declined"

    goto :goto_18

    :cond_21
    iget v8, v6, Lapp/flux/phone/Main$P;->type:I

    const/4 v7, 0x6

    if-ne v8, v7, :cond_22

    const-string v8, "Blocked"

    goto :goto_18

    :cond_22
    const-string v8, "Incoming"

    :goto_18
    invoke-static {v8}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v7

    invoke-direct {v2, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 1942
    const-string v7, "  \u2022  "

    invoke-virtual {v2, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    .line 1943
    invoke-virtual {v5, v1}, Ljava/text/DateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 1937
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 1936
    iput-object v1, v6, Lapp/flux/phone/Main$P;->info:Ljava/lang/String;

    .line 1944
    invoke-virtual {v3, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_15
    .catchall {:try_start_15 .. :try_end_15} :catchall_6

    move-object/from16 v1, p0

    move-object v2, v4

    move v7, v9

    move v8, v15

    move-object/from16 v4, v23

    const/4 v6, 0x4

    move/from16 v24, v13

    move-object v13, v12

    move/from16 v12, v24

    goto/16 :goto_9

    .line 1946
    :catchall_6
    move-exception v0

    goto :goto_19

    :catchall_7
    move-exception v0

    move-object v12, v2

    goto :goto_19

    :catchall_8
    move-exception v0

    move-object v4, v2

    move-object v12, v13

    :goto_19
    move-object v9, v0

    :goto_1a
    if-eqz v14, :cond_23

    :try_start_16
    invoke-interface {v14}, Landroid/database/Cursor;->close()V

    :cond_23
    throw v9
    :try_end_16
    .catchall {:try_start_16 .. :try_end_16} :catchall_9

    :catchall_9
    move-exception v0

    goto :goto_1d

    .line 1902
    :cond_24
    move-object v4, v2

    move-object v12, v13

    .line 1946
    :goto_1b
    if-eqz v14, :cond_28

    :try_start_17
    invoke-interface {v14}, Landroid/database/Cursor;->close()V
    :try_end_17
    .catchall {:try_start_17 .. :try_end_17} :catchall_a

    goto :goto_1f

    :catchall_a
    move-exception v0

    goto :goto_1c

    :catchall_b
    move-exception v0

    move-object v4, v2

    move-object v12, v13

    :goto_1c
    const/4 v9, 0x0

    :goto_1d
    if-eqz v9, :cond_25

    if-eq v9, v0, :cond_26

    :try_start_18
    invoke-virtual {v9, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    goto :goto_1e

    :cond_25
    move-object v9, v0

    :cond_26
    :goto_1e
    throw v9
    :try_end_18
    .catch Ljava/lang/Exception; {:try_start_18 .. :try_end_18} :catch_1

    :catch_1
    move-exception v0

    goto :goto_1f

    .line 1900
    :cond_27
    move-object v4, v2

    move-object v12, v13

    .line 1948
    :cond_28
    :goto_1f
    move-object/from16 v1, p0

    invoke-virtual {v1, v12}, Lapp/flux/phone/Main;->ok(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_29

    invoke-static {v1, v3}, Lapp/flux/phone/Connect;->merge(Lapp/flux/phone/Main;Ljava/util/List;)V

    .line 1949
    :cond_29
    invoke-static {v1, v3}, Lapp/flux/phone/ImportStore;->merge(Lapp/flux/phone/Main;Ljava/util/List;)V

    .line 1950
    nop

    .line 1951
    new-instance v0, Lapp/flux/phone/Main$$ExternalSyntheticLambda131;

    move/from16 v2, p1

    invoke-direct {v0, v1, v2, v4, v3}, Lapp/flux/phone/Main$$ExternalSyntheticLambda131;-><init>(Lapp/flux/phone/Main;ILjava/util/ArrayList;Ljava/util/ArrayList;)V

    .line 1950
    invoke-virtual {v1, v0}, Lapp/flux/phone/Main;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 1959
    return-void
.end method

.method synthetic lambda$68$app-flux-phone-Main(ILjava/util/ArrayList;Ljava/util/ArrayList;)V
    .locals 1

    .line 1952
    invoke-virtual {p0}, Lapp/flux/phone/Main;->isDestroyed()Z

    move-result v0

    if-nez v0, :cond_0

    iget v0, p0, Lapp/flux/phone/Main;->generation:I

    if-ne v0, p1, :cond_0

    .line 1953
    iput-object p2, p0, Lapp/flux/phone/Main;->contacts:Ljava/util/List;

    .line 1954
    invoke-virtual {p0}, Lapp/flux/phone/Main;->suggest()V

    .line 1955
    iput-object p3, p0, Lapp/flux/phone/Main;->history:Ljava/util/List;

    .line 1956
    invoke-virtual {p0}, Lapp/flux/phone/Main;->refresh()V

    .line 1958
    :cond_0
    return-void
.end method

.method synthetic lambda$7$app-flux-phone-Main()V
    .locals 1

    .line 218
    const-string v0, "Could not save the photo"

    invoke-virtual {p0, v0}, Lapp/flux/phone/Main;->toast(Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$71$app-flux-phone-Main(Landroid/view/View;Landroid/view/View;Landroid/view/MotionEvent;)Z
    .locals 3

    .line 2091
    invoke-virtual {p3}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result p2

    .line 2092
    const/4 p3, 0x0

    const/4 v0, 0x1

    if-eqz p2, :cond_0

    if-eq p2, v0, :cond_0

    const/4 v1, 0x3

    if-ne p2, v1, :cond_6

    .line 2093
    :cond_0
    if-nez p2, :cond_1

    goto :goto_0

    :cond_1
    move v0, p3

    .line 2094
    :goto_0
    nop

    .line 2095
    invoke-virtual {p1}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    .line 2096
    const/high16 p2, 0x3f800000    # 1.0f

    if-eqz v0, :cond_2

    const v1, 0x3f8a3d71    # 1.08f

    goto :goto_1

    :cond_2
    move v1, p2

    :goto_1
    invoke-virtual {p1, v1}, Landroid/view/ViewPropertyAnimator;->scaleX(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    .line 2097
    if-eqz v0, :cond_3

    const p2, 0x3f63d70a    # 0.89f

    :cond_3
    invoke-virtual {p1, p2}, Landroid/view/ViewPropertyAnimator;->scaleY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    .line 2098
    if-eqz v0, :cond_4

    const/16 p2, 0x4b

    goto :goto_2

    :cond_4
    const/16 p2, 0xbe

    :goto_2
    invoke-virtual {p0, p2}, Lapp/flux/phone/Main;->ms(I)I

    move-result p2

    int-to-long v1, p2

    invoke-virtual {p1, v1, v2}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    .line 2099
    if-eqz v0, :cond_5

    sget-object p2, Lapp/flux/phone/Motion;->fast:Landroid/view/animation/Interpolator;

    goto :goto_3

    :cond_5
    sget-object p2, Lapp/flux/phone/Motion;->spring:Landroid/view/animation/Interpolator;

    :goto_3
    invoke-virtual {p1, p2}, Landroid/view/ViewPropertyAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    .line 2100
    invoke-virtual {p1}, Landroid/view/ViewPropertyAnimator;->start()V

    .line 2102
    :cond_6
    return p3
.end method

.method synthetic lambda$72$app-flux-phone-Main(Lapp/flux/phone/Main$P;)V
    .locals 0

    .line 2122
    iget-object p1, p1, Lapp/flux/phone/Main$P;->num:Ljava/lang/String;

    invoke-virtual {p0, p1}, Lapp/flux/phone/Main;->dial(Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$74$app-flux-phone-Main(ZLandroid/view/View;)V
    .locals 0

    .line 2157
    iget-boolean p2, p0, Lapp/flux/phone/Main;->missed:Z

    if-ne p1, p2, :cond_0

    return-void

    .line 2158
    :cond_0
    iput-boolean p1, p0, Lapp/flux/phone/Main;->missed:Z

    .line 2159
    const/4 p1, 0x1

    iput-boolean p1, p0, Lapp/flux/phone/Main;->animateFilter:Z

    .line 2160
    invoke-virtual {p0}, Lapp/flux/phone/Main;->refresh()V

    .line 2161
    iget-object p1, p0, Lapp/flux/phone/Main;->list:Landroid/widget/ListView;

    const/4 p2, 0x0

    invoke-virtual {p1, p2}, Landroid/widget/ListView;->setSelection(I)V

    .line 2162
    return-void
.end method

.method synthetic lambda$75$app-flux-phone-Main()V
    .locals 1

    .line 2196
    new-instance v0, Lapp/flux/phone/Main$$ExternalSyntheticLambda64;

    invoke-direct {v0, p0}, Lapp/flux/phone/Main$$ExternalSyntheticLambda64;-><init>(Lapp/flux/phone/Main;)V

    invoke-virtual {p0, v0}, Lapp/flux/phone/Main;->authenticate(Ljava/lang/Runnable;)V

    return-void
.end method

.method synthetic lambda$77$app-flux-phone-Main(Lapp/flux/phone/Main$P;)V
    .locals 5

    .line 2596
    :try_start_0
    new-instance v0, Landroid/content/ContentValues;

    invoke-direct {v0}, Landroid/content/ContentValues;-><init>()V

    .line 2597
    const-string v1, "starred"

    iget-boolean v2, p1, Lapp/flux/phone/Main$P;->star:Z

    if-eqz v2, :cond_0

    const/4 v2, 0x0

    goto :goto_0

    :cond_0
    const/4 v2, 0x1

    :goto_0
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 2598
    invoke-virtual {p0}, Lapp/flux/phone/Main;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    .line 2599
    sget-object v2, Landroid/provider/ContactsContract$Contacts;->CONTENT_URI:Landroid/net/Uri;

    iget-wide v3, p1, Lapp/flux/phone/Main$P;->id:J

    invoke-static {v2, v3, v4}, Landroid/content/ContentUris;->withAppendedId(Landroid/net/Uri;J)Landroid/net/Uri;

    move-result-object p1

    const/4 v2, 0x0

    invoke-virtual {v1, p1, v0, v2, v2}, Landroid/content/ContentResolver;->update(Landroid/net/Uri;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I

    .line 2600
    new-instance p1, Lapp/flux/phone/Main$$ExternalSyntheticLambda24;

    invoke-direct {p1, p0}, Lapp/flux/phone/Main$$ExternalSyntheticLambda24;-><init>(Lapp/flux/phone/Main;)V

    invoke-virtual {p0, p1}, Lapp/flux/phone/Main;->runOnUiThread(Ljava/lang/Runnable;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 2601
    goto :goto_1

    :catch_0
    move-exception p1

    .line 2602
    new-instance p1, Lapp/flux/phone/Main$$ExternalSyntheticLambda25;

    invoke-direct {p1, p0}, Lapp/flux/phone/Main$$ExternalSyntheticLambda25;-><init>(Lapp/flux/phone/Main;)V

    invoke-virtual {p0, p1}, Lapp/flux/phone/Main;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 2604
    :goto_1
    return-void
.end method

.method synthetic lambda$79$app-flux-phone-Main()V
    .locals 1

    .line 2602
    const-string v0, "Unable to change favorite"

    invoke-virtual {p0, v0}, Lapp/flux/phone/Main;->toast(Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$8$app-flux-phone-Main(Lapp/flux/phone/Main$Sheet;Landroid/content/DialogInterface;)V
    .locals 0

    .line 235
    iget-object p2, p0, Lapp/flux/phone/Main;->profileSheet:Lapp/flux/phone/Main$Sheet;

    if-ne p2, p1, :cond_0

    .line 236
    const/4 p1, 0x0

    iput-object p1, p0, Lapp/flux/phone/Main;->profileSheet:Lapp/flux/phone/Main$Sheet;

    .line 237
    iput-object p1, p0, Lapp/flux/phone/Main;->draftFace:Landroid/graphics/Bitmap;

    .line 238
    iput-object p1, p0, Lapp/flux/phone/Main;->fields:[Landroid/widget/EditText;

    .line 239
    iput-object p1, p0, Lapp/flux/phone/Main;->preview:Landroid/widget/FrameLayout;

    .line 241
    :cond_0
    return-void
.end method

.method synthetic lambda$80$app-flux-phone-Main(Lapp/flux/phone/Main$Sheet;Lapp/flux/phone/Main$P;)V
    .locals 0

    .line 2860
    invoke-virtual {p1}, Lapp/flux/phone/Main$Sheet;->dismiss()V

    .line 2861
    iget-object p1, p2, Lapp/flux/phone/Main$P;->num:Ljava/lang/String;

    invoke-virtual {p0, p1}, Lapp/flux/phone/Main;->dial(Ljava/lang/String;)V

    .line 2862
    return-void
.end method

.method synthetic lambda$81$app-flux-phone-Main(Lapp/flux/phone/Main$Sheet;Lapp/flux/phone/Main$P;)V
    .locals 0

    .line 2873
    invoke-virtual {p1}, Lapp/flux/phone/Main$Sheet;->dismiss()V

    .line 2874
    iget-object p1, p2, Lapp/flux/phone/Main$P;->num:Ljava/lang/String;

    invoke-virtual {p0, p1}, Lapp/flux/phone/Main;->sms(Ljava/lang/String;)V

    .line 2875
    return-void
.end method

.method synthetic lambda$82$app-flux-phone-Main(Lapp/flux/phone/Main$P;)V
    .locals 0

    .line 2892
    invoke-static {p0, p1}, Lapp/flux/phone/Connect;->callback(Lapp/flux/phone/Main;Lapp/flux/phone/Main$P;)V

    return-void
.end method

.method synthetic lambda$83$app-flux-phone-Main(Lapp/flux/phone/Main$P;)V
    .locals 1

    .line 2896
    iget-object v0, p0, Lapp/flux/phone/Main;->ai:Lapp/flux/phone/FluxAI;

    invoke-virtual {v0, p1}, Lapp/flux/phone/FluxAI;->prepare(Lapp/flux/phone/Main$P;)V

    return-void
.end method

.method synthetic lambda$84$app-flux-phone-Main(Lapp/flux/phone/Main$P;)V
    .locals 0

    .line 2897
    invoke-virtual {p0, p1}, Lapp/flux/phone/Main;->timeline(Lapp/flux/phone/Main$P;)V

    return-void
.end method

.method synthetic lambda$85$app-flux-phone-Main(Lapp/flux/phone/Main$P;)V
    .locals 0

    .line 2898
    invoke-virtual {p0, p1}, Lapp/flux/phone/Main;->individual(Lapp/flux/phone/Main$P;)V

    return-void
.end method

.method synthetic lambda$86$app-flux-phone-Main(Lapp/flux/phone/Main$P;)V
    .locals 0

    .line 2900
    invoke-virtual {p0, p1}, Lapp/flux/phone/Main;->recordingsFor(Lapp/flux/phone/Main$P;)V

    return-void
.end method

.method synthetic lambda$87$app-flux-phone-Main(Lapp/flux/phone/Main$P;)V
    .locals 0

    .line 2901
    iget-object p1, p1, Lapp/flux/phone/Main$P;->num:Ljava/lang/String;

    invoke-virtual {p0, p1}, Lapp/flux/phone/Main;->note(Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$88$app-flux-phone-Main(Lapp/flux/phone/Main$P;)V
    .locals 0

    .line 2902
    invoke-virtual {p0, p1}, Lapp/flux/phone/Main;->remind(Lapp/flux/phone/Main$P;)V

    return-void
.end method

.method synthetic lambda$89$app-flux-phone-Main(Lapp/flux/phone/Main$P;)V
    .locals 0

    .line 2903
    invoke-virtual {p0, p1}, Lapp/flux/phone/Main;->speedSettings(Lapp/flux/phone/Main$P;)V

    return-void
.end method

.method synthetic lambda$9$app-flux-phone-Main(Landroid/net/Uri;Lapp/flux/phone/Main$Sheet;)V
    .locals 1

    .line 255
    :try_start_0
    invoke-virtual {p0}, Lapp/flux/phone/Main;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    invoke-static {v0, p1}, Landroid/graphics/ImageDecoder;->createSource(Landroid/content/ContentResolver;Landroid/net/Uri;)Landroid/graphics/ImageDecoder$Source;

    move-result-object p1

    .line 254
    const/16 v0, 0x200

    invoke-static {p1, v0}, Lapp/flux/phone/Main;->squarePhoto(Landroid/graphics/ImageDecoder$Source;I)Landroid/graphics/Bitmap;

    move-result-object p1

    .line 253
    nop

    .line 256
    nop

    .line 257
    new-instance v0, Lapp/flux/phone/Main$$ExternalSyntheticLambda268;

    invoke-direct {v0, p0, p2, p1}, Lapp/flux/phone/Main$$ExternalSyntheticLambda268;-><init>(Lapp/flux/phone/Main;Lapp/flux/phone/Main$Sheet;Landroid/graphics/Bitmap;)V

    .line 256
    invoke-virtual {p0, v0}, Lapp/flux/phone/Main;->runOnUiThread(Ljava/lang/Runnable;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 264
    goto :goto_0

    :catch_0
    move-exception p1

    .line 265
    new-instance p1, Lapp/flux/phone/Main$$ExternalSyntheticLambda269;

    invoke-direct {p1, p0}, Lapp/flux/phone/Main$$ExternalSyntheticLambda269;-><init>(Lapp/flux/phone/Main;)V

    invoke-virtual {p0, p1}, Lapp/flux/phone/Main;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 267
    :goto_0
    return-void
.end method

.method synthetic lambda$90$app-flux-phone-Main(Lapp/flux/phone/Main$P;)V
    .locals 0

    .line 2908
    invoke-virtual {p0, p1}, Lapp/flux/phone/Main;->choosePoster(Lapp/flux/phone/Main$P;)V

    return-void
.end method

.method synthetic lambda$91$app-flux-phone-Main(Ljava/lang/String;)V
    .locals 1

    .line 2914
    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Lapp/flux/phone/Main;->storePoster(Ljava/lang/String;Ljava/lang/String;)V

    .line 2915
    const-string p1, "Poster removed"

    invoke-virtual {p0, p1}, Lapp/flux/phone/Main;->toast(Ljava/lang/String;)V

    .line 2916
    return-void
.end method

.method synthetic lambda$92$app-flux-phone-Main(Lapp/flux/phone/Main$P;)V
    .locals 0

    .line 2917
    iget-object p1, p1, Lapp/flux/phone/Main$P;->num:Ljava/lang/String;

    invoke-virtual {p0, p1}, Lapp/flux/phone/Main;->create(Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$93$app-flux-phone-Main(Lapp/flux/phone/Main$P;)V
    .locals 0

    .line 2922
    invoke-virtual {p0, p1}, Lapp/flux/phone/Main;->star(Lapp/flux/phone/Main$P;)V

    return-void
.end method

.method synthetic lambda$94$app-flux-phone-Main(Lapp/flux/phone/Main$P;)V
    .locals 4

    .line 2927
    nop

    .line 2928
    new-instance v0, Landroid/content/Intent;

    .line 2929
    sget-object v1, Landroid/provider/ContactsContract$Contacts;->CONTENT_URI:Landroid/net/Uri;

    iget-wide v2, p1, Lapp/flux/phone/Main$P;->id:J

    invoke-static {v1, v2, v3}, Landroid/content/ContentUris;->withAppendedId(Landroid/net/Uri;J)Landroid/net/Uri;

    move-result-object p1

    .line 2928
    const-string v1, "android.intent.action.EDIT"

    invoke-direct {v0, v1, p1}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    .line 2927
    invoke-virtual {p0, v0}, Lapp/flux/phone/Main;->open(Landroid/content/Intent;)V

    .line 2929
    return-void
.end method

.method synthetic lambda$95$app-flux-phone-Main(Lapp/flux/phone/Main$P;)V
    .locals 2

    .line 2935
    const-class v0, Landroid/content/ClipboardManager;

    invoke-virtual {p0, v0}, Lapp/flux/phone/Main;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/content/ClipboardManager;

    .line 2936
    const-string v1, "Phone"

    iget-object p1, p1, Lapp/flux/phone/Main$P;->num:Ljava/lang/String;

    invoke-static {v1, p1}, Landroid/content/ClipData;->newPlainText(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Landroid/content/ClipData;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/content/ClipboardManager;->setPrimaryClip(Landroid/content/ClipData;)V

    .line 2937
    sget p1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v0, 0x21

    if-ge p1, v0, :cond_0

    const-string p1, "Number copied"

    invoke-virtual {p0, p1}, Lapp/flux/phone/Main;->toast(Ljava/lang/String;)V

    .line 2938
    :cond_0
    return-void
.end method

.method synthetic lambda$96$app-flux-phone-Main(Lapp/flux/phone/Main$Sheet;Landroid/widget/TextView;I)V
    .locals 3

    .line 2943
    new-instance v0, Landroid/transition/ChangeBounds;

    invoke-direct {v0}, Landroid/transition/ChangeBounds;-><init>()V

    .line 2944
    const/16 v1, 0xfa

    invoke-virtual {p0, v1}, Lapp/flux/phone/Main;->ms(I)I

    move-result v1

    int-to-long v1, v1

    invoke-virtual {v0, v1, v2}, Landroid/transition/ChangeBounds;->setDuration(J)Landroid/transition/Transition;

    .line 2945
    sget-object v1, Lapp/flux/phone/Main;->ease:Landroid/view/animation/Interpolator;

    invoke-virtual {v0, v1}, Landroid/transition/ChangeBounds;->setInterpolator(Landroid/animation/TimeInterpolator;)Landroid/transition/Transition;

    .line 2947
    iget-object v1, p1, Lapp/flux/phone/Main$Sheet;->body:Landroid/widget/LinearLayout;

    invoke-virtual {v1}, Landroid/widget/LinearLayout;->getParent()Landroid/view/ViewParent;

    move-result-object v1

    invoke-interface {v1}, Landroid/view/ViewParent;->getParent()Landroid/view/ViewParent;

    move-result-object v1

    check-cast v1, Landroid/view/ViewGroup;

    .line 2946
    invoke-static {v1, v0}, Landroid/transition/TransitionManager;->beginDelayedTransition(Landroid/view/ViewGroup;Landroid/transition/Transition;)V

    .line 2948
    invoke-virtual {p2}, Landroid/widget/TextView;->isSelected()Z

    move-result v0

    .line 2949
    xor-int/lit8 v1, v0, 0x1

    invoke-virtual {p2, v1}, Landroid/widget/TextView;->setSelected(Z)V

    .line 2950
    if-nez v0, :cond_0

    const-string v1, "Fewer actions"

    goto :goto_0

    :cond_0
    const-string v1, "More actions"

    :goto_0
    invoke-virtual {p2, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 2951
    nop

    :goto_1
    iget-object p2, p1, Lapp/flux/phone/Main$Sheet;->body:Landroid/widget/LinearLayout;

    invoke-virtual {p2}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result p2

    const/4 v1, 0x0

    if-lt p3, p2, :cond_2

    .line 2956
    if-eqz v0, :cond_1

    iget-object p1, p1, Lapp/flux/phone/Main$Sheet;->body:Landroid/widget/LinearLayout;

    invoke-virtual {p1}, Landroid/widget/LinearLayout;->getParent()Landroid/view/ViewParent;

    move-result-object p1

    check-cast p1, Landroid/widget/ScrollView;

    invoke-virtual {p1, v1, v1}, Landroid/widget/ScrollView;->scrollTo(II)V

    .line 2957
    :cond_1
    return-void

    .line 2952
    :cond_2
    iget-object p2, p1, Lapp/flux/phone/Main$Sheet;->body:Landroid/widget/LinearLayout;

    invoke-virtual {p2, p3}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object p2

    .line 2953
    if-nez v0, :cond_3

    move v2, v1

    goto :goto_2

    :cond_3
    const/16 v2, 0x8

    :goto_2
    invoke-virtual {p2, v2}, Landroid/view/View;->setVisibility(I)V

    .line 2954
    if-nez v0, :cond_4

    instance-of v2, p2, Landroid/widget/Space;

    if-nez v2, :cond_4

    const/4 v2, 0x6

    invoke-virtual {p0, p2, v2, v1}, Lapp/flux/phone/Main;->enter(Landroid/view/View;II)V

    .line 2951
    :cond_4
    add-int/lit8 p3, p3, 0x1

    goto :goto_1
.end method

.method synthetic lambda$98$app-flux-phone-Main(Landroid/widget/EditText;Ljava/lang/String;Ljava/lang/Runnable;Landroid/content/DialogInterface;I)V
    .locals 0

    .line 3008
    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    .line 3009
    iget-object p4, p0, Lapp/flux/phone/Main;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {p4}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p4

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result p5

    if-eqz p5, :cond_0

    const/4 p1, 0x0

    :cond_0
    invoke-interface {p4, p2, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 3010
    if-eqz p3, :cond_1

    invoke-interface {p3}, Ljava/lang/Runnable;->run()V

    .line 3011
    :cond_1
    return-void
.end method

.method linkContacts(Ljava/util/Collection;)V
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Collection<",
            "Lapp/flux/phone/Main$P;",
            ">;)V"
        }
    .end annotation

    .line 3281
    const-string v0, "android.permission.WRITE_CONTACTS"

    invoke-virtual {p0, v0}, Lapp/flux/phone/Main;->ok(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_0

    .line 3282
    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object p1

    const/16 v0, 0xdd

    invoke-virtual {p0, p1, v0}, Lapp/flux/phone/Main;->requestPermissions([Ljava/lang/String;I)V

    .line 3283
    return-void

    .line 3285
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 3286
    invoke-interface {p1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-nez v2, :cond_1

    .line 3287
    new-instance v1, Landroid/app/AlertDialog$Builder;

    invoke-direct {v1, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 3288
    const-string v2, "Link these contacts?"

    invoke-virtual {v1, v2}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    .line 3290
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, "Android will combine their entries. Only link records for the same person."

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 3289
    invoke-virtual {v1, v0}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 3291
    const-string v1, "Cancel"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 3293
    nop

    .line 3294
    new-instance v1, Lapp/flux/phone/Main$$ExternalSyntheticLambda223;

    invoke-direct {v1, p0, p1}, Lapp/flux/phone/Main$$ExternalSyntheticLambda223;-><init>(Lapp/flux/phone/Main;Ljava/util/Collection;)V

    .line 3292
    const-string p1, "Link"

    invoke-virtual {v0, p1, v1}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 3331
    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    .line 3332
    return-void

    .line 3286
    :cond_1
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lapp/flux/phone/Main$P;

    iget-object v2, v2, Lapp/flux/phone/Main$P;->name:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "\n"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_0
.end method

.method load()V
    .locals 8

    .line 1825
    iget v0, p0, Lapp/flux/phone/Main;->generation:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lapp/flux/phone/Main;->generation:I

    .line 1826
    invoke-virtual {p0}, Lapp/flux/phone/Main;->updateBanner()V

    .line 1827
    invoke-virtual {p0}, Lapp/flux/phone/Main;->role()Z

    move-result v1

    const/16 v2, 0x2e

    const/4 v3, -0x1

    if-nez v1, :cond_0

    .line 1828
    iget-object v1, p0, Lapp/flux/phone/Main;->banner:Landroid/widget/LinearLayout;

    iget v4, p0, Lapp/flux/phone/Main;->accent:I

    new-instance v5, Lapp/flux/phone/Main$$ExternalSyntheticLambda139;

    invoke-direct {v5, p0}, Lapp/flux/phone/Main$$ExternalSyntheticLambda139;-><init>(Lapp/flux/phone/Main;)V

    const-string v6, "Set as default phone"

    const v7, 0xe0cd

    invoke-virtual {p0, v6, v7, v4, v5}, Lapp/flux/phone/Main;->pill(Ljava/lang/String;IILjava/lang/Runnable;)Landroid/widget/LinearLayout;

    move-result-object v4

    invoke-virtual {p0, v1, v4, v3, v2}, Lapp/flux/phone/Main;->put(Landroid/widget/LinearLayout;Landroid/view/View;II)Landroid/view/View;

    goto/16 :goto_1

    .line 1829
    :cond_0
    const-class v1, Landroid/app/NotificationManager;

    invoke-virtual {p0, v1}, Lapp/flux/phone/Main;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/app/NotificationManager;

    invoke-virtual {v1}, Landroid/app/NotificationManager;->areNotificationsEnabled()Z

    move-result v1

    if-nez v1, :cond_1

    .line 1830
    iget-object v1, p0, Lapp/flux/phone/Main;->banner:Landroid/widget/LinearLayout;

    iget v4, p0, Lapp/flux/phone/Main;->accent:I

    new-instance v5, Lapp/flux/phone/Main$$ExternalSyntheticLambda35;

    invoke-direct {v5, p0}, Lapp/flux/phone/Main$$ExternalSyntheticLambda35;-><init>(Lapp/flux/phone/Main;)V

    const-string v6, "Enable call notifications"

    const v7, 0xe7f4

    invoke-virtual {p0, v6, v7, v4, v5}, Lapp/flux/phone/Main;->pill(Ljava/lang/String;IILjava/lang/Runnable;)Landroid/widget/LinearLayout;

    move-result-object v4

    invoke-virtual {p0, v1, v4, v3, v2}, Lapp/flux/phone/Main;->put(Landroid/widget/LinearLayout;Landroid/view/View;II)Landroid/view/View;

    goto :goto_1

    .line 1831
    :cond_1
    const-string v1, "android.permission.READ_CONTACTS"

    invoke-virtual {p0, v1}, Lapp/flux/phone/Main;->ok(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_3

    const-string v1, "android.permission.READ_CALL_LOG"

    invoke-virtual {p0, v1}, Lapp/flux/phone/Main;->ok(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_3

    const-string v1, "android.permission.CALL_PHONE"

    invoke-virtual {p0, v1}, Lapp/flux/phone/Main;->ok(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_2

    goto :goto_0

    .line 1833
    :cond_2
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v4, 0x22

    if-lt v1, v4, :cond_4

    .line 1834
    const-class v1, Landroid/app/NotificationManager;

    invoke-virtual {p0, v1}, Lapp/flux/phone/Main;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/app/NotificationManager;

    invoke-virtual {v1}, Landroid/app/NotificationManager;->canUseFullScreenIntent()Z

    move-result v1

    if-nez v1, :cond_4

    .line 1835
    nop

    .line 1836
    iget-object v1, p0, Lapp/flux/phone/Main;->banner:Landroid/widget/LinearLayout;

    .line 1837
    nop

    .line 1838
    nop

    .line 1839
    nop

    .line 1840
    iget v4, p0, Lapp/flux/phone/Main;->accent:I

    .line 1841
    new-instance v5, Lapp/flux/phone/Main$$ExternalSyntheticLambda141;

    invoke-direct {v5, p0}, Lapp/flux/phone/Main$$ExternalSyntheticLambda141;-><init>(Lapp/flux/phone/Main;)V

    .line 1837
    const-string v6, "Allow full-screen calls"

    const v7, 0xe0b0

    invoke-virtual {p0, v6, v7, v4, v5}, Lapp/flux/phone/Main;->pill(Ljava/lang/String;IILjava/lang/Runnable;)Landroid/widget/LinearLayout;

    move-result-object v4

    .line 1846
    nop

    .line 1847
    nop

    .line 1835
    invoke-virtual {p0, v1, v4, v3, v2}, Lapp/flux/phone/Main;->put(Landroid/widget/LinearLayout;Landroid/view/View;II)Landroid/view/View;

    goto :goto_1

    .line 1832
    :cond_3
    :goto_0
    iget-object v1, p0, Lapp/flux/phone/Main;->banner:Landroid/widget/LinearLayout;

    iget v4, p0, Lapp/flux/phone/Main;->accent:I

    new-instance v5, Lapp/flux/phone/Main$$ExternalSyntheticLambda140;

    invoke-direct {v5, p0}, Lapp/flux/phone/Main$$ExternalSyntheticLambda140;-><init>(Lapp/flux/phone/Main;)V

    const-string v6, "Enable phone permissions"

    const v7, 0xe88e

    invoke-virtual {p0, v6, v7, v4, v5}, Lapp/flux/phone/Main;->pill(Ljava/lang/String;IILjava/lang/Runnable;)Landroid/widget/LinearLayout;

    move-result-object v4

    invoke-virtual {p0, v1, v4, v3, v2}, Lapp/flux/phone/Main;->put(Landroid/widget/LinearLayout;Landroid/view/View;II)Landroid/view/View;

    .line 1848
    :cond_4
    :goto_1
    sget-object v1, Lapp/flux/phone/Main;->pool:Ljava/util/concurrent/ExecutorService;

    .line 1849
    new-instance v2, Lapp/flux/phone/Main$$ExternalSyntheticLambda142;

    invoke-direct {v2, p0, v0}, Lapp/flux/phone/Main$$ExternalSyntheticLambda142;-><init>(Lapp/flux/phone/Main;I)V

    .line 1848
    invoke-interface {v1, v2}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 1960
    return-void
.end method

.method loadClips()V
    .locals 3

    .line 5076
    invoke-virtual {p0}, Lapp/flux/phone/Main;->locked()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 5077
    iget-object v0, p0, Lapp/flux/phone/Main;->clips:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 5078
    iget v0, p0, Lapp/flux/phone/Main;->tab:I

    const/16 v1, 0x8

    if-ne v0, v1, :cond_0

    invoke-virtual {p0}, Lapp/flux/phone/Main;->refresh()V

    .line 5079
    :cond_0
    return-void

    .line 5081
    :cond_1
    iget v0, p0, Lapp/flux/phone/Main;->scan:I

    const/4 v1, 0x1

    add-int/2addr v0, v1

    iput v0, p0, Lapp/flux/phone/Main;->scan:I

    .line 5082
    iput-boolean v1, p0, Lapp/flux/phone/Main;->loadingClips:Z

    .line 5083
    sget-object v1, Lapp/flux/phone/Main;->pool:Ljava/util/concurrent/ExecutorService;

    .line 5084
    new-instance v2, Lapp/flux/phone/Main$$ExternalSyntheticLambda29;

    invoke-direct {v2, p0, v0}, Lapp/flux/phone/Main$$ExternalSyntheticLambda29;-><init>(Lapp/flux/phone/Main;I)V

    .line 5083
    invoke-interface {v1, v2}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 5140
    return-void
.end method

.method locked()Z
    .locals 3

    .line 5198
    iget-object v0, p0, Lapp/flux/phone/Main;->prefs:Landroid/content/SharedPreferences;

    const-string v1, "lockAudio"

    const/4 v2, 0x0

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-boolean v0, p0, Lapp/flux/phone/Main;->unlocked:Z

    if-nez v0, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    return v2
.end method

.method matches(Lapp/flux/phone/Main$P;Ljava/lang/String;)Z
    .locals 2

    iget-object v0, p1, Lapp/flux/phone/Main$P;->name:Ljava/lang/String;

    iget-object v1, p1, Lapp/flux/phone/Main$P;->num:Ljava/lang/String;

    invoke-static {v0, v1, p2}, Lapp/flux/phone/FluxCards;->fastMatches(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_check_ar

    const/4 v0, 0x1

    return v0

    :cond_check_ar
    invoke-static {}, Lapp/flux/phone/FluxCards;->lastQueryHasArabic()Z

    move-result v1

    if-eqz v1, :cond_no

    invoke-static {v0, p2}, Lapp/flux/phone/Insights;->matches(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0

    return v0

    :cond_no
    const/4 v0, 0x0

    return v0
.end method

.method menu()V
    .locals 7

    .line 3335
    new-instance v0, Lapp/flux/phone/Main$Sheet;

    const-string v1, ""

    const/4 v2, 0x1

    const-string v3, "Settings"

    invoke-direct {v0, p0, v3, v1, v2}, Lapp/flux/phone/Main$Sheet;-><init>(Lapp/flux/phone/Main;Ljava/lang/String;Ljava/lang/String;Z)V

    .line 3336
    const-string v1, "You and your phone"

    invoke-virtual {v0, v1}, Lapp/flux/phone/Main$Sheet;->section(Ljava/lang/String;)V

    .line 3337
    new-instance v1, Lapp/flux/phone/Main$$ExternalSyntheticLambda72;

    invoke-direct {v1, p0}, Lapp/flux/phone/Main$$ExternalSyntheticLambda72;-><init>(Lapp/flux/phone/Main;)V

    const v2, 0xe40a

    const-string v3, "Appearance Studio"

    invoke-virtual {v0, v2, v3, v1}, Lapp/flux/phone/Main$Sheet;->item(ILjava/lang/String;Ljava/lang/Runnable;)V

    .line 3338
    new-instance v1, Lapp/flux/phone/Main$$ExternalSyntheticLambda82;

    invoke-direct {v1, p0}, Lapp/flux/phone/Main$$ExternalSyntheticLambda82;-><init>(Lapp/flux/phone/Main;)V

    const v3, 0xe5d2

    const-string v4, "Home and navigation"

    invoke-virtual {v0, v3, v4, v1}, Lapp/flux/phone/Main$Sheet;->item(ILjava/lang/String;Ljava/lang/Runnable;)V

    .line 3339
    new-instance v1, Lapp/flux/phone/Main$$ExternalSyntheticLambda91;

    invoke-direct {v1, p0}, Lapp/flux/phone/Main$$ExternalSyntheticLambda91;-><init>(Lapp/flux/phone/Main;)V

    const v4, 0xe7fd

    const-string v5, "Edit my profile"

    invoke-virtual {v0, v4, v5, v1}, Lapp/flux/phone/Main$Sheet;->item(ILjava/lang/String;Ljava/lang/Runnable;)V

    .line 3340
    new-instance v1, Lapp/flux/phone/Main$$ExternalSyntheticLambda92;

    invoke-direct {v1, p0}, Lapp/flux/phone/Main$$ExternalSyntheticLambda92;-><init>(Lapp/flux/phone/Main;)V

    const v4, 0xe574

    const-string v5, "Contact shapes"

    invoke-virtual {v0, v4, v5, v1}, Lapp/flux/phone/Main$Sheet;->item(ILjava/lang/String;Ljava/lang/Runnable;)V

    .line 3341
    new-instance v1, Lapp/flux/phone/Main$$ExternalSyntheticLambda93;

    invoke-direct {v1, p0}, Lapp/flux/phone/Main$$ExternalSyntheticLambda93;-><init>(Lapp/flux/phone/Main;)V

    const-string v4, "Appearance"

    invoke-virtual {v0, v2, v4, v1}, Lapp/flux/phone/Main$Sheet;->item(ILjava/lang/String;Ljava/lang/Runnable;)V

    .line 3342
    new-instance v1, Lapp/flux/phone/Main$$ExternalSyntheticLambda94;

    invoke-direct {v1, p0}, Lapp/flux/phone/Main$$ExternalSyntheticLambda94;-><init>(Lapp/flux/phone/Main;)V

    const-string v2, "List spacing"

    invoke-virtual {v0, v3, v2, v1}, Lapp/flux/phone/Main$Sheet;->item(ILjava/lang/String;Ljava/lang/Runnable;)V

    .line 3343
    const-string v1, "Calling"

    invoke-virtual {v0, v1}, Lapp/flux/phone/Main$Sheet;->section(Ljava/lang/String;)V

    .line 3344
    nop

    .line 3345
    nop

    .line 3346
    nop

    .line 3347
    new-instance v1, Lapp/flux/phone/Main$$ExternalSyntheticLambda95;

    invoke-direct {v1, p0, v0}, Lapp/flux/phone/Main$$ExternalSyntheticLambda95;-><init>(Lapp/flux/phone/Main;Lapp/flux/phone/Main$Sheet;)V

    .line 3344
    const v2, 0xe838

    const-string v3, "Flux AI"

    invoke-virtual {v0, v2, v3, v1}, Lapp/flux/phone/Main$Sheet;->item(ILjava/lang/String;Ljava/lang/Runnable;)V

    .line 3351
    new-instance v1, Lapp/flux/phone/Main$$ExternalSyntheticLambda96;

    invoke-direct {v1, p0}, Lapp/flux/phone/Main$$ExternalSyntheticLambda96;-><init>(Lapp/flux/phone/Main;)V

    const v2, 0xe0b0

    const-string v3, "Call behavior"

    invoke-virtual {v0, v2, v3, v1}, Lapp/flux/phone/Main$Sheet;->item(ILjava/lang/String;Ljava/lang/Runnable;)V

    .line 3352
    new-instance v1, Lapp/flux/phone/Main$$ExternalSyntheticLambda97;

    invoke-direct {v1, p0}, Lapp/flux/phone/Main$$ExternalSyntheticLambda97;-><init>(Lapp/flux/phone/Main;)V

    const v3, 0xe61d

    const-string v4, "Call screen"

    invoke-virtual {v0, v3, v4, v1}, Lapp/flux/phone/Main$Sheet;->item(ILjava/lang/String;Ljava/lang/Runnable;)V

    .line 3353
    new-instance v1, Lapp/flux/phone/Main$$ExternalSyntheticLambda98;

    invoke-direct {v1, p0}, Lapp/flux/phone/Main$$ExternalSyntheticLambda98;-><init>(Lapp/flux/phone/Main;)V

    const v4, 0xe037

    const-string v5, "Simulate incoming call"

    invoke-virtual {v0, v4, v5, v1}, Lapp/flux/phone/Main$Sheet;->item(ILjava/lang/String;Ljava/lang/Runnable;)V

    .line 3354
    new-instance v1, Lapp/flux/phone/Main$$ExternalSyntheticLambda73;

    invoke-direct {v1, p0}, Lapp/flux/phone/Main$$ExternalSyntheticLambda73;-><init>(Lapp/flux/phone/Main;)V

    const v4, 0xe0c9

    const-string v5, "Quick replies"

    invoke-virtual {v0, v4, v5, v1}, Lapp/flux/phone/Main$Sheet;->item(ILjava/lang/String;Ljava/lang/Runnable;)V

    .line 3355
    new-instance v1, Lapp/flux/phone/Main$$ExternalSyntheticLambda74;

    invoke-direct {v1, p0}, Lapp/flux/phone/Main$$ExternalSyntheticLambda74;-><init>(Lapp/flux/phone/Main;)V

    const v4, 0xe061

    const-string v5, "Call recordings"

    invoke-virtual {v0, v4, v5, v1}, Lapp/flux/phone/Main$Sheet;->item(ILjava/lang/String;Ljava/lang/Runnable;)V

    .line 3356
    new-instance v1, Lapp/flux/phone/Main$$ExternalSyntheticLambda75;

    invoke-direct {v1, p0}, Lapp/flux/phone/Main$$ExternalSyntheticLambda75;-><init>(Lapp/flux/phone/Main;)V

    const v4, 0xe889

    const-string v5, "Call statistics"

    invoke-virtual {v0, v4, v5, v1}, Lapp/flux/phone/Main$Sheet;->item(ILjava/lang/String;Ljava/lang/Runnable;)V

    .line 3357
    new-instance v1, Lapp/flux/phone/Main$$ExternalSyntheticLambda76;

    invoke-direct {v1, p0}, Lapp/flux/phone/Main$$ExternalSyntheticLambda76;-><init>(Lapp/flux/phone/Main;)V

    const v4, 0xe7fb

    const-string v5, "Duplicate contacts"

    invoke-virtual {v0, v4, v5, v1}, Lapp/flux/phone/Main$Sheet;->item(ILjava/lang/String;Ljava/lang/Runnable;)V

    .line 3358
    new-instance v1, Lapp/flux/phone/Main$$ExternalSyntheticLambda77;

    invoke-direct {v1, p0}, Lapp/flux/phone/Main$$ExternalSyntheticLambda77;-><init>(Lapp/flux/phone/Main;)V

    const v4, 0xe2c6

    const-string v5, "Settings backup"

    invoke-virtual {v0, v4, v5, v1}, Lapp/flux/phone/Main$Sheet;->item(ILjava/lang/String;Ljava/lang/Runnable;)V

    .line 3359
    new-instance v1, Lapp/flux/phone/Main$$ExternalSyntheticLambda78;

    invoke-direct {v1, p0}, Lapp/flux/phone/Main$$ExternalSyntheticLambda78;-><init>(Lapp/flux/phone/Main;)V

    const v4, 0xe855

    const-string v5, "Do Not Disturb schedules"

    invoke-virtual {v0, v4, v5, v1}, Lapp/flux/phone/Main$Sheet;->item(ILjava/lang/String;Ljava/lang/Runnable;)V

    .line 3360
    new-instance v1, Lapp/flux/phone/Main$$ExternalSyntheticLambda79;

    invoke-direct {v1, p0}, Lapp/flux/phone/Main$$ExternalSyntheticLambda79;-><init>(Lapp/flux/phone/Main;)V

    const v5, 0xe7f4

    const-string v6, "Call notifications"

    invoke-virtual {v0, v5, v6, v1}, Lapp/flux/phone/Main$Sheet;->item(ILjava/lang/String;Ljava/lang/Runnable;)V

    .line 3361
    nop

    .line 3362
    nop

    .line 3363
    nop

    .line 3364
    new-instance v1, Lapp/flux/phone/Main$$ExternalSyntheticLambda80;

    invoke-direct {v1, p0, v0}, Lapp/flux/phone/Main$$ExternalSyntheticLambda80;-><init>(Lapp/flux/phone/Main;Lapp/flux/phone/Main$Sheet;)V

    .line 3361
    const-string v5, "Flux Connect"

    invoke-virtual {v0, v2, v5, v1}, Lapp/flux/phone/Main$Sheet;->item(ILjava/lang/String;Ljava/lang/Runnable;)V

    new-instance v1, Lapp/flux/phone/ThirdPartyOpenRun;

    invoke-direct {v1, p0}, Lapp/flux/phone/ThirdPartyOpenRun;-><init>(Lapp/flux/phone/Main;)V

    const-string v5, "3rd party calls"

    invoke-virtual {v0, v2, v5, v1}, Lapp/flux/phone/Main$Sheet;->item(ILjava/lang/String;Ljava/lang/Runnable;)V

    .line 3368
    new-instance v1, Lapp/flux/phone/Main$$ExternalSyntheticLambda43;

    invoke-direct {v1, p0}, Lapp/flux/phone/Main$$ExternalSyntheticLambda43;-><init>(Lapp/flux/phone/Main;)V

    const-string v5, "Incoming calls"

    invoke-virtual {v0, v3, v5, v1}, Lapp/flux/phone/Main$Sheet;->item(ILjava/lang/String;Ljava/lang/Runnable;)V

    .line 3369
    new-instance v1, Lapp/flux/phone/Main$$ExternalSyntheticLambda81;

    invoke-direct {v1, p0}, Lapp/flux/phone/Main$$ExternalSyntheticLambda81;-><init>(Lapp/flux/phone/Main;)V

    const-string v3, "Call button shape"

    invoke-virtual {v0, v2, v3, v1}, Lapp/flux/phone/Main$Sheet;->item(ILjava/lang/String;Ljava/lang/Runnable;)V

    .line 3370
    new-instance v1, Lapp/flux/phone/Main$$ExternalSyntheticLambda83;

    invoke-direct {v1, p0}, Lapp/flux/phone/Main$$ExternalSyntheticLambda83;-><init>(Lapp/flux/phone/Main;)V

    const v2, 0xe5d4

    const-string v3, "In-call controls"

    invoke-virtual {v0, v2, v3, v1}, Lapp/flux/phone/Main$Sheet;->item(ILjava/lang/String;Ljava/lang/Runnable;)V

    .line 3371
    new-instance v1, Lapp/flux/phone/Main$$ExternalSyntheticLambda84;

    invoke-direct {v1, p0}, Lapp/flux/phone/Main$$ExternalSyntheticLambda84;-><init>(Lapp/flux/phone/Main;)V

    const v2, 0xe155

    const-string v3, "Gestures and feedback"

    invoke-virtual {v0, v2, v3, v1}, Lapp/flux/phone/Main$Sheet;->item(ILjava/lang/String;Ljava/lang/Runnable;)V

    .line 3372
    new-instance v1, Lapp/flux/phone/Main$$ExternalSyntheticLambda85;

    invoke-direct {v1, p0}, Lapp/flux/phone/Main$$ExternalSyntheticLambda85;-><init>(Lapp/flux/phone/Main;)V

    const v2, 0xe9e4

    const-string v3, "Speed dial"

    invoke-virtual {v0, v2, v3, v1}, Lapp/flux/phone/Main$Sheet;->item(ILjava/lang/String;Ljava/lang/Runnable;)V

    .line 3373
    new-instance v1, Lapp/flux/phone/Main$$ExternalSyntheticLambda86;

    invoke-direct {v1, p0}, Lapp/flux/phone/Main$$ExternalSyntheticLambda86;-><init>(Lapp/flux/phone/Main;)V

    const-string v2, "Call reminders"

    invoke-virtual {v0, v4, v2, v1}, Lapp/flux/phone/Main$Sheet;->item(ILjava/lang/String;Ljava/lang/Runnable;)V

    .line 3374
    const-string v1, "Android"

    invoke-virtual {v0, v1}, Lapp/flux/phone/Main$Sheet;->section(Ljava/lang/String;)V

    .line 3375
    nop

    .line 3376
    nop

    .line 3377
    nop

    .line 3378
    new-instance v1, Lapp/flux/phone/Main$$ExternalSyntheticLambda87;

    invoke-direct {v1, p0}, Lapp/flux/phone/Main$$ExternalSyntheticLambda87;-><init>(Lapp/flux/phone/Main;)V

    .line 3375
    const v2, 0xe0cd

    const-string v3, "Default phone app"

    invoke-virtual {v0, v2, v3, v1}, Lapp/flux/phone/Main$Sheet;->item(ILjava/lang/String;Ljava/lang/Runnable;)V

    .line 3379
    nop

    .line 3380
    nop

    .line 3381
    nop

    .line 3382
    new-instance v1, Lapp/flux/phone/Main$$ExternalSyntheticLambda88;

    invoke-direct {v1, p0}, Lapp/flux/phone/Main$$ExternalSyntheticLambda88;-><init>(Lapp/flux/phone/Main;)V

    .line 3379
    const v2, 0xe88e

    const-string v3, "App permissions"

    invoke-virtual {v0, v2, v3, v1}, Lapp/flux/phone/Main$Sheet;->item(ILjava/lang/String;Ljava/lang/Runnable;)V

    .line 3387
    nop

    .line 3388
    nop

    .line 3389
    nop

    .line 3390
    new-instance v1, Lapp/flux/phone/Main$$ExternalSyntheticLambda89;

    invoke-direct {v1, p0}, Lapp/flux/phone/Main$$ExternalSyntheticLambda89;-><init>(Lapp/flux/phone/Main;)V

    .line 3387
    const v2, 0xe8b8

    const-string v3, "Call settings"

    invoke-virtual {v0, v2, v3, v1}, Lapp/flux/phone/Main$Sheet;->item(ILjava/lang/String;Ljava/lang/Runnable;)V

    .line 3391
    nop

    .line 3392
    nop

    .line 3393
    nop

    .line 3394
    new-instance v1, Lapp/flux/phone/Main$$ExternalSyntheticLambda90;

    invoke-direct {v1, p0}, Lapp/flux/phone/Main$$ExternalSyntheticLambda90;-><init>(Lapp/flux/phone/Main;)V

    .line 3391
    const v2, 0xe14b

    const-string v3, "Blocked numbers"

    invoke-virtual {v0, v2, v3, v1}, Lapp/flux/phone/Main$Sheet;->item(ILjava/lang/String;Ljava/lang/Runnable;)V

    .line 3403
    invoke-virtual {v0}, Lapp/flux/phone/Main$Sheet;->endGroup()V

    .line 3404
    iget-object v1, v0, Lapp/flux/phone/Main$Sheet;->body:Landroid/widget/LinearLayout;

    const/16 v2, 0xe

    iget v3, p0, Lapp/flux/phone/Main;->DIM:I

    const-string v4, "Flux Phone   \u00b7   2.34"

    invoke-virtual {p0, v4, v2, v3}, Lapp/flux/phone/Main;->txt(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v2

    const/4 v3, -0x1

    const/16 v4, 0x3e

    invoke-virtual {p0, v1, v2, v3, v4}, Lapp/flux/phone/Main;->put(Landroid/widget/LinearLayout;Landroid/view/View;II)Landroid/view/View;

    .line 3405
    iget-object v1, v0, Lapp/flux/phone/Main$Sheet;->body:Landroid/widget/LinearLayout;

    invoke-static {p0, v1}, Lapp/flux/phone/PhoneUi;->mount(Lapp/flux/phone/Main;Landroid/widget/LinearLayout;)V

    .line 3406
    return-void
.end method

.method moduleCheck()V
    .locals 3

    .line 3070
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 3071
    const-string v1, "Check installed module?"

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 3073
    nop

    .line 3072
    const-string v1, "This requests root from your root manager to read the Flux Phone module version. Your recording setup is unchanged."

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 3075
    const-string v1, "Cancel"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 3077
    nop

    .line 3078
    new-instance v1, Lapp/flux/phone/Main$$ExternalSyntheticLambda169;

    invoke-direct {v1, p0}, Lapp/flux/phone/Main$$ExternalSyntheticLambda169;-><init>(Lapp/flux/phone/Main;)V

    .line 3076
    const-string v2, "Check"

    invoke-virtual {v0, v2, v1}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 3115
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    .line 3116
    return-void
.end method

.method myCard()V
    .locals 15

    .line 5032
    iget-object v0, p0, Lapp/flux/phone/Main;->prefs:Landroid/content/SharedPreferences;

    const-string v1, "me.name"

    const-string v2, ""

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    .line 5033
    new-instance v1, Lapp/flux/phone/Main$Sheet;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_0

    const-string v3, "My profile"

    goto :goto_0

    :cond_0
    move-object v3, v0

    :goto_0
    invoke-direct {v1, p0, v3, v2}, Lapp/flux/phone/Main$Sheet;-><init>(Lapp/flux/phone/Main;Ljava/lang/String;Ljava/lang/String;)V

    .line 5034
    iget-object v3, v1, Lapp/flux/phone/Main$Sheet;->body:Landroid/widget/LinearLayout;

    new-instance v4, Landroid/widget/FrameLayout;

    invoke-direct {v4, p0}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    const/16 v5, 0x68

    invoke-virtual {p0, v3, v4, v5, v5}, Lapp/flux/phone/Main;->put(Landroid/widget/LinearLayout;Landroid/view/View;II)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/FrameLayout;

    .line 5035
    const/16 v4, 0x66

    iget-object v5, p0, Lapp/flux/phone/Main;->savedFace:Landroid/graphics/Bitmap;

    invoke-virtual {p0, v3, v4, v0, v5}, Lapp/flux/phone/Main;->paintMe(Landroid/widget/FrameLayout;ILjava/lang/String;Landroid/graphics/Bitmap;)V

    .line 5036
    iget-object v0, v1, Lapp/flux/phone/Main$Sheet;->body:Landroid/widget/LinearLayout;

    const/16 v3, 0x12

    invoke-virtual {p0, v0, v3}, Lapp/flux/phone/Main;->gap(Landroid/widget/LinearLayout;I)V

    .line 5037
    const/4 v0, 0x6

    new-array v3, v0, [I

    const v4, 0xe0b0

    const/4 v5, 0x1

    aput v4, v3, v5

    const/4 v4, 0x2

    const v6, 0xe0be

    aput v6, v3, v4

    const/4 v4, 0x3

    const v6, 0xe88a

    aput v6, v3, v4

    const/4 v4, 0x4

    const v6, 0xe8f9

    aput v6, v3, v4

    const/4 v4, 0x5

    const v6, 0xe88e

    aput v6, v3, v4

    .line 5038
    nop

    .line 5039
    const/4 v4, 0x0

    move v7, v4

    move v6, v5

    :goto_1
    iget-object v8, p0, Lapp/flux/phone/Main;->keys:[Ljava/lang/String;

    array-length v8, v8

    const/4 v9, -0x1

    if-lt v6, v8, :cond_2

    .line 5055
    if-nez v7, :cond_1

    iget-object v0, v1, Lapp/flux/phone/Main$Sheet;->body:Landroid/widget/LinearLayout;

    const/16 v2, 0xf

    iget v3, p0, Lapp/flux/phone/Main;->DIM:I

    const-string v4, "No profile details saved"

    invoke-virtual {p0, v4, v2, v3}, Lapp/flux/phone/Main;->txt(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v2

    const/16 v3, 0x32

    invoke-virtual {p0, v0, v2, v9, v3}, Lapp/flux/phone/Main;->put(Landroid/widget/LinearLayout;Landroid/view/View;II)Landroid/view/View;

    .line 5056
    :cond_1
    invoke-virtual {v1}, Lapp/flux/phone/Main$Sheet;->show()V

    .line 5057
    return-void

    .line 5040
    :cond_2
    iget-object v8, p0, Lapp/flux/phone/Main;->prefs:Landroid/content/SharedPreferences;

    new-instance v10, Ljava/lang/StringBuilder;

    const-string v11, "me."

    invoke-direct {v10, v11}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v11, p0, Lapp/flux/phone/Main;->keys:[Ljava/lang/String;

    aget-object v11, v11, v6

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-interface {v8, v10, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v8

    .line 5041
    invoke-virtual {v8}, Ljava/lang/String;->isEmpty()Z

    move-result v10

    if-eqz v10, :cond_3

    goto :goto_2

    .line 5042
    :cond_3
    nop

    .line 5043
    iget-object v7, v1, Lapp/flux/phone/Main$Sheet;->body:Landroid/widget/LinearLayout;

    invoke-virtual {p0}, Lapp/flux/phone/Main;->row()Landroid/widget/LinearLayout;

    move-result-object v10

    const/4 v11, -0x2

    invoke-virtual {p0, v7, v10, v9, v11}, Lapp/flux/phone/Main;->put(Landroid/widget/LinearLayout;Landroid/view/View;II)Landroid/view/View;

    move-result-object v7

    check-cast v7, Landroid/widget/LinearLayout;

    .line 5044
    const/16 v10, 0x10

    const/16 v12, 0xd

    invoke-virtual {p0, v7, v10, v12}, Lapp/flux/phone/Main;->pad(Landroid/view/View;II)V

    .line 5045
    iget v10, p0, Lapp/flux/phone/Main;->SOFT:I

    const/16 v13, 0x15

    invoke-virtual {p0, v7, v10, v13}, Lapp/flux/phone/Main;->bg(Landroid/view/View;II)V

    .line 5046
    aget v10, v3, v6

    const/16 v13, 0x18

    iget v14, p0, Lapp/flux/phone/Main;->accent:I

    invoke-virtual {p0, v10, v13, v14}, Lapp/flux/phone/Main;->icon(III)Landroid/widget/TextView;

    move-result-object v10

    const/16 v13, 0x1e

    const/16 v14, 0x28

    invoke-virtual {p0, v7, v10, v13, v14}, Lapp/flux/phone/Main;->put(Landroid/widget/LinearLayout;Landroid/view/View;II)Landroid/view/View;

    .line 5047
    const/16 v10, 0xe

    invoke-virtual {p0, v7, v10}, Lapp/flux/phone/Main;->gap(Landroid/widget/LinearLayout;I)V

    .line 5048
    invoke-virtual {p0}, Lapp/flux/phone/Main;->col()Landroid/widget/LinearLayout;

    move-result-object v10

    invoke-virtual {p0, v7, v10, v4, v11}, Lapp/flux/phone/Main;->put(Landroid/widget/LinearLayout;Landroid/view/View;II)Landroid/view/View;

    move-result-object v7

    check-cast v7, Landroid/widget/LinearLayout;

    .line 5049
    iget-object v10, p0, Lapp/flux/phone/Main;->labels:[Ljava/lang/String;

    aget-object v10, v10, v6

    iget v13, p0, Lapp/flux/phone/Main;->DIM:I

    invoke-virtual {p0, v10, v12, v13}, Lapp/flux/phone/Main;->left(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v10

    const/16 v12, 0x14

    invoke-virtual {p0, v7, v10, v9, v12}, Lapp/flux/phone/Main;->put(Landroid/widget/LinearLayout;Landroid/view/View;II)Landroid/view/View;

    .line 5050
    const/16 v10, 0x11

    iget v12, p0, Lapp/flux/phone/Main;->FG:I

    invoke-virtual {p0, v8, v10, v12}, Lapp/flux/phone/Main;->left(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v8

    invoke-virtual {p0, v7, v8, v9, v11}, Lapp/flux/phone/Main;->put(Landroid/widget/LinearLayout;Landroid/view/View;II)Landroid/view/View;

    move-result-object v7

    check-cast v7, Landroid/widget/TextView;

    .line 5051
    invoke-virtual {v7, v4}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 5052
    invoke-virtual {v7, v5}, Landroid/widget/TextView;->setTextIsSelectable(Z)V

    .line 5053
    iget-object v7, v1, Lapp/flux/phone/Main$Sheet;->body:Landroid/widget/LinearLayout;

    invoke-virtual {p0, v7, v0}, Lapp/flux/phone/Main;->gap(Landroid/widget/LinearLayout;I)V

    move v7, v5

    .line 5039
    :goto_2
    add-int/lit8 v6, v6, 0x1

    goto/16 :goto_1
.end method

.method myPhoto()Ljava/io/File;
    .locals 3

    .line 64
    new-instance v0, Ljava/io/File;

    invoke-virtual {p0}, Lapp/flux/phone/Main;->getFilesDir()Ljava/io/File;

    move-result-object v1

    const-string v2, "profile.jpg"

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    return-object v0
.end method

.method navOrder()Ljava/lang/String;
    .locals 3

    .line 4128
    iget-object v0, p0, Lapp/flux/phone/Main;->prefs:Landroid/content/SharedPreferences;

    const-string v1, "navOrder"

    const-string v2, "012"

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lapp/flux/phone/Layouts;->nav(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method navbar(I)V
    .locals 16

    .line 743
    move-object/from16 v0, p0

    iget-object v1, v0, Lapp/flux/phone/Main;->nav:Landroid/widget/LinearLayout;

    invoke-virtual {v1}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 744
    sget-object v1, Lapp/flux/phone/Main;->destinations:[Ljava/lang/String;

    .line 745
    invoke-virtual/range {p0 .. p0}, Lapp/flux/phone/Main;->navOrder()Ljava/lang/String;

    move-result-object v2

    iget-object v3, v0, Lapp/flux/phone/Main;->prefs:Landroid/content/SharedPreferences;

    const-string v4, "showRecordings"

    const/4 v5, 0x0

    invoke-interface {v3, v4, v5}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v3

    invoke-static {v2, v3}, Lapp/flux/phone/Recents;->navigation(Ljava/lang/String;Z)Ljava/lang/String;

    move-result-object v2

    .line 746
    const/16 v3, 0x9

    new-array v4, v3, [I

    fill-array-data v4, :array_0

    .line 747
    new-array v6, v3, [I

    fill-array-data v6, :array_1

    .line 748
    move v7, v5

    :goto_0
    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v8

    if-lt v7, v8, :cond_0

    .line 814
    invoke-static {v0, v2, v4, v6}, Lapp/flux/phone/PhoneUi;->bind(Lapp/flux/phone/Main;Ljava/lang/String;[I[I)V

    return-void

    .line 749
    :cond_0
    invoke-virtual {v2, v7}, Ljava/lang/String;->charAt(I)C

    move-result v8

    add-int/lit8 v8, v8, -0x30

    .line 750
    iget-object v9, v0, Lapp/flux/phone/Main;->nav:Landroid/widget/LinearLayout;

    invoke-virtual/range {p0 .. p0}, Lapp/flux/phone/Main;->col()Landroid/widget/LinearLayout;

    move-result-object v10

    const/4 v11, -0x1

    invoke-virtual {v0, v9, v10, v5, v11}, Lapp/flux/phone/Main;->put(Landroid/widget/LinearLayout;Landroid/view/View;II)Landroid/view/View;

    move-result-object v9

    check-cast v9, Landroid/widget/LinearLayout;

    .line 751
    const/16 v10, 0x11

    invoke-virtual {v9, v10}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 752
    new-instance v12, Landroid/widget/FrameLayout;

    invoke-direct {v12, v0}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    const/16 v13, 0x38

    const/16 v14, 0x26

    invoke-virtual {v0, v9, v12, v13, v14}, Lapp/flux/phone/Main;->put(Landroid/widget/LinearLayout;Landroid/view/View;II)Landroid/view/View;

    move-result-object v12

    check-cast v12, Landroid/widget/FrameLayout;

    .line 753
    iget v13, v0, Lapp/flux/phone/Main;->tab:I

    if-ne v13, v8, :cond_1

    .line 754
    new-instance v13, Landroid/view/View;

    invoke-direct {v13, v0}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 755
    iget v14, v0, Lapp/flux/phone/Main;->navFill:I

    const/16 v15, 0x1a

    invoke-virtual {v0, v13, v14, v15}, Lapp/flux/phone/Main;->bg(Landroid/view/View;II)V

    .line 756
    new-instance v14, Landroid/widget/FrameLayout$LayoutParams;

    const/high16 v15, 0x42000000    # 32.0f

    invoke-virtual {v0, v15}, Lapp/flux/phone/Main;->d(F)I

    move-result v15

    invoke-direct {v14, v11, v15, v10}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    invoke-virtual {v12, v13, v14}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 757
    move/from16 v10, p1

    if-ne v8, v10, :cond_2

    nop

    goto :goto_1

    .line 753
    :cond_1
    move/from16 v10, p1

    .line 759
    :cond_2
    :goto_1
    iget v13, v0, Lapp/flux/phone/Main;->tab:I

    if-ne v13, v8, :cond_3

    aget v13, v4, v8

    goto :goto_2

    :cond_3
    aget v13, v6, v8

    :goto_2
    iget v14, v0, Lapp/flux/phone/Main;->tab:I

    if-ne v14, v8, :cond_4

    iget v14, v0, Lapp/flux/phone/Main;->navInk:I

    goto :goto_3

    :cond_4
    iget v14, v0, Lapp/flux/phone/Main;->DIM:I

    :goto_3
    const/16 v15, 0x8

    if-ne v8, v15, :cond_not_rec

    iget v13, v0, Lapp/flux/phone/Main;->tab:I

    if-ne v13, v8, :cond_rec_unsel

    const/4 v13, 0x1

    goto :goto_rec_draw

    :cond_rec_unsel
    const/4 v13, 0x0

    :goto_rec_draw
    invoke-static {v0, v12, v13, v14}, Lapp/flux/phone/UiTweaks;->addRecordingsIcon(Lapp/flux/phone/Main;Landroid/widget/FrameLayout;ZI)V

    const/4 v14, 0x2

    const/4 v15, 0x1

    goto :goto_after_icon

    :cond_not_rec
    const/16 v15, 0x19

    invoke-virtual {v0, v13, v15, v14}, Lapp/flux/phone/Main;->icon(III)Landroid/widget/TextView;

    move-result-object v13

    .line 760
    iget v14, v0, Lapp/flux/phone/Main;->tab:I

    if-ne v14, v8, :cond_5

    iget-object v14, v0, Lapp/flux/phone/Main;->selectedSymbols:Landroid/graphics/Typeface;

    goto :goto_4

    :cond_5
    iget-object v14, v0, Lapp/flux/phone/Main;->navSymbols:Landroid/graphics/Typeface;

    :goto_4
    invoke-virtual {v13, v14}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 761
    const/high16 v14, 0x41c80000    # 25.0f

    const/4 v15, 0x1

    invoke-virtual {v13, v15, v14}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 762
    const/4 v14, 0x2

    invoke-virtual {v13, v14}, Landroid/widget/TextView;->setImportantForAccessibility(I)V

    .line 763
    new-instance v3, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v3, v11, v11}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v12, v13, v3}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    :goto_after_icon
    .line 764
    iget v3, v0, Lapp/flux/phone/Main;->tab:I

    if-ne v3, v8, :cond_6

    move v3, v15

    goto :goto_5

    :cond_6
    move v3, v5

    :goto_5
    invoke-virtual {v9, v3}, Landroid/widget/LinearLayout;->setSelected(Z)V

    .line 765
    iget-boolean v3, v0, Lapp/flux/phone/Main;->floating:Z

    if-nez v3, :cond_8

    .line 766
    aget-object v3, v1, v8

    iget v12, v0, Lapp/flux/phone/Main;->FG:I

    const/16 v13, 0xd

    invoke-virtual {v0, v3, v13, v12}, Lapp/flux/phone/Main;->txt(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v3

    const/16 v12, 0x14

    invoke-virtual {v0, v9, v3, v11, v12}, Lapp/flux/phone/Main;->put(Landroid/widget/LinearLayout;Landroid/view/View;II)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/TextView;

    .line 767
    iget-object v11, v0, Lapp/flux/phone/Main;->regular:Landroid/graphics/Typeface;

    iget v12, v0, Lapp/flux/phone/Main;->tab:I

    if-ne v12, v8, :cond_7

    const/16 v12, 0x258

    goto :goto_6

    :cond_7
    const/16 v12, 0x1f4

    :goto_6
    invoke-static {v11, v12, v5}, Landroid/graphics/Typeface;->create(Landroid/graphics/Typeface;IZ)Landroid/graphics/Typeface;

    move-result-object v11

    invoke-virtual {v3, v11}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 768
    nop

    .line 769
    nop

    .line 768
    const/16 v11, 0x9

    invoke-virtual {v3, v11, v13, v15, v14}, Landroid/widget/TextView;->setAutoSizeTextTypeUniformWithConfiguration(IIII)V

    .line 770
    aget-object v3, v1, v8

    invoke-virtual {v9, v3}, Landroid/widget/LinearLayout;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 771
    goto :goto_8

    .line 772
    :cond_8
    const/16 v11, 0x9

    aget-object v3, v1, v8

    invoke-virtual {v9, v3}, Landroid/widget/LinearLayout;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 773
    iget v3, v0, Lapp/flux/phone/Main;->tab:I

    if-ne v3, v8, :cond_9

    goto :goto_7

    :cond_9
    move v15, v5

    :goto_7
    invoke-virtual {v9, v15}, Landroid/widget/LinearLayout;->setSelected(Z)V

    .line 774
    aget-object v3, v1, v8

    invoke-virtual {v9, v3}, Landroid/widget/LinearLayout;->setTooltipText(Ljava/lang/CharSequence;)V

    .line 776
    :goto_8
    nop

    .line 777
    new-instance v3, Lapp/flux/phone/Main$$ExternalSyntheticLambda228;

    invoke-direct {v3, v0, v8}, Lapp/flux/phone/Main$$ExternalSyntheticLambda228;-><init>(Lapp/flux/phone/Main;I)V

    .line 776
    invoke-virtual {v9, v3}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 748
    add-int/lit8 v7, v7, 0x1

    move v3, v11

    goto/16 :goto_0

    nop

    :array_0
    .array-data 4
        0xe924
        0xe838
        0xe7fb
        0xe5d4
        0xe0bc
        0xe889
        0xe855
        0xe8b6
        0xe1b8
    .end array-data

    :array_1
    .array-data 4
        0xe8b5
        0xe83a
        0xe7fc
        0xe5d4
        0xe0bc
        0xe889
        0xe855
        0xe8b6
        0xe1b8
    .end array-data
.end method

.method notificationPanel()V
    .locals 11

    .line 3828
    invoke-static {p0}, Lapp/flux/phone/Line;->channels(Landroid/content/Context;)V

    .line 3829
    const-class v0, Landroid/app/NotificationManager;

    invoke-virtual {p0, v0}, Lapp/flux/phone/Main;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/NotificationManager;

    .line 3830
    new-instance v1, Lapp/flux/phone/Main$Sheet;

    const-string v2, ""

    const/4 v3, 0x1

    const-string v4, "Call notifications"

    invoke-direct {v1, p0, v4, v2, v3}, Lapp/flux/phone/Main$Sheet;-><init>(Lapp/flux/phone/Main;Ljava/lang/String;Ljava/lang/String;Z)V

    .line 3831
    invoke-virtual {v0}, Landroid/app/NotificationManager;->areNotificationsEnabled()Z

    move-result v2

    .line 3832
    nop

    .line 3833
    nop

    .line 3834
    if-eqz v2, :cond_0

    const-string v2, "App notifications \u00b7 On"

    goto :goto_0

    :cond_0
    const-string v2, "Enable app notifications"

    .line 3835
    :goto_0
    new-instance v3, Lapp/flux/phone/Main$$ExternalSyntheticLambda35;

    invoke-direct {v3, p0}, Lapp/flux/phone/Main$$ExternalSyntheticLambda35;-><init>(Lapp/flux/phone/Main;)V

    .line 3832
    const v4, 0xe7f4

    invoke-virtual {v1, v4, v2, v3}, Lapp/flux/phone/Main$Sheet;->item(ILjava/lang/String;Ljava/lang/Runnable;)V

    .line 3836
    const-string v2, "active"

    const-string v3, "incoming"

    filled-new-array {v3, v2}, [Ljava/lang/String;

    move-result-object v2

    const/4 v5, 0x0

    :goto_1
    const/4 v6, 0x2

    if-lt v5, v6, :cond_3

    .line 3849
    sget v2, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v3, 0x22

    const v5, 0xe0b0

    if-lt v2, v3, :cond_2

    .line 3850
    nop

    .line 3851
    nop

    .line 3852
    invoke-virtual {v0}, Landroid/app/NotificationManager;->canUseFullScreenIntent()Z

    move-result v0

    if-eqz v0, :cond_1

    const-string v0, "Full screen \u00b7 Allowed"

    goto :goto_2

    :cond_1
    const-string v0, "Allow full-screen calls"

    .line 3853
    :goto_2
    new-instance v2, Lapp/flux/phone/Main$$ExternalSyntheticLambda37;

    invoke-direct {v2, p0}, Lapp/flux/phone/Main$$ExternalSyntheticLambda37;-><init>(Lapp/flux/phone/Main;)V

    .line 3850
    invoke-virtual {v1, v5, v0, v2}, Lapp/flux/phone/Main$Sheet;->item(ILjava/lang/String;Ljava/lang/Runnable;)V

    .line 3858
    :cond_2
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "Last call check\n"

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lapp/flux/phone/Main;->prefs:Landroid/content/SharedPreferences;

    const-string v3, "callAlertStatus"

    const-string v6, "Waiting for a call"

    invoke-interface {v2, v3, v6}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v1, v0}, Lapp/flux/phone/Main;->description(Lapp/flux/phone/Main$Sheet;Ljava/lang/String;)V

    .line 3859
    new-instance v0, Lapp/flux/phone/Main$$ExternalSyntheticLambda38;

    invoke-direct {v0, p0}, Lapp/flux/phone/Main$$ExternalSyntheticLambda38;-><init>(Lapp/flux/phone/Main;)V

    const-string v2, "Test incoming notification"

    invoke-virtual {v1, v4, v2, v0}, Lapp/flux/phone/Main$Sheet;->item(ILjava/lang/String;Ljava/lang/Runnable;)V

    .line 3860
    new-instance v0, Lapp/flux/phone/Main$$ExternalSyntheticLambda39;

    invoke-direct {v0, p0}, Lapp/flux/phone/Main$$ExternalSyntheticLambda39;-><init>(Lapp/flux/phone/Main;)V

    const-string v2, "Test ongoing notification"

    invoke-virtual {v1, v5, v2, v0}, Lapp/flux/phone/Main$Sheet;->item(ILjava/lang/String;Ljava/lang/Runnable;)V

    .line 3861
    nop

    .line 3862
    nop

    .line 3863
    nop

    .line 3861
    const-string v0, "Tests use the two Android channels for 10 seconds without making a call. For a banner, enable Pop on screen for incoming calls."

    invoke-virtual {p0, v1, v0}, Lapp/flux/phone/Main;->description(Lapp/flux/phone/Main$Sheet;Ljava/lang/String;)V

    .line 3865
    invoke-virtual {v1}, Lapp/flux/phone/Main$Sheet;->show()V

    .line 3866
    return-void

    .line 3836
    :cond_3
    aget-object v6, v2, v5

    .line 3837
    invoke-virtual {v0, v6}, Landroid/app/NotificationManager;->getNotificationChannel(Ljava/lang/String;)Landroid/app/NotificationChannel;

    move-result-object v7

    .line 3838
    invoke-virtual {v6, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    .line 3839
    invoke-virtual {v7}, Landroid/app/NotificationChannel;->getImportance()I

    move-result v7

    .line 3840
    nop

    .line 3841
    nop

    .line 3842
    new-instance v9, Ljava/lang/StringBuilder;

    if-eqz v8, :cond_4

    const-string v10, "Incoming"

    goto :goto_3

    :cond_4
    const-string v10, "Ongoing"

    :goto_3
    invoke-static {v10}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v10

    invoke-direct {v9, v10}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 3843
    const-string v10, " \u00b7 "

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    .line 3844
    if-nez v7, :cond_5

    .line 3845
    const-string v7, "Blocked"

    goto :goto_4

    .line 3846
    :cond_5
    const/4 v10, 0x3

    if-ge v7, v10, :cond_6

    const-string v7, "Silent"

    goto :goto_4

    :cond_6
    if-eqz v8, :cond_7

    const/4 v8, 0x4

    if-ge v7, v8, :cond_7

    const-string v7, "Pop-up off"

    goto :goto_4

    :cond_7
    const-string v7, "Enabled"

    .line 3844
    :goto_4
    invoke-virtual {v9, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    .line 3842
    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    .line 3847
    new-instance v8, Lapp/flux/phone/Main$$ExternalSyntheticLambda36;

    invoke-direct {v8, p0, v6}, Lapp/flux/phone/Main$$ExternalSyntheticLambda36;-><init>(Lapp/flux/phone/Main;Ljava/lang/String;)V

    .line 3840
    invoke-virtual {v1, v4, v7, v8}, Lapp/flux/phone/Main$Sheet;->item(ILjava/lang/String;Ljava/lang/Runnable;)V

    .line 3836
    add-int/lit8 v5, v5, 0x1

    goto/16 :goto_1
.end method

.method offsetHeader(F)V
    .locals 4

    .line 342
    iput p1, p0, Lapp/flux/phone/Main;->fold:F

    .line 343
    const/high16 v0, 0x42880000    # 68.0f

    invoke-virtual {p0, v0}, Lapp/flux/phone/Main;->d(F)I

    move-result v1

    neg-int v1, v1

    int-to-float v1, v1

    mul-float/2addr v1, p1

    .line 344
    iget-object v2, p0, Lapp/flux/phone/Main;->head:Landroid/widget/LinearLayout;

    invoke-virtual {v2, v1}, Landroid/widget/LinearLayout;->setTranslationY(F)V

    .line 345
    iget-object v2, p0, Lapp/flux/phone/Main;->head:Landroid/widget/LinearLayout;

    const/high16 v3, 0x3f800000    # 1.0f

    sub-float/2addr v3, p1

    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setAlpha(F)V

    .line 346
    iget-object p1, p0, Lapp/flux/phone/Main;->search:Landroid/widget/LinearLayout;

    iget-boolean v2, p0, Lapp/flux/phone/Main;->searching:Z

    const/4 v3, 0x0

    if-eqz v2, :cond_0

    move v2, v3

    goto :goto_0

    :cond_0
    invoke-virtual {p0, v0}, Lapp/flux/phone/Main;->d(F)I

    move-result v2

    int-to-float v2, v2

    add-float/2addr v2, v1

    :goto_0
    invoke-virtual {p1, v2}, Landroid/widget/LinearLayout;->setTranslationY(F)V

    .line 347
    iget-object p1, p0, Lapp/flux/phone/Main;->banner:Landroid/widget/LinearLayout;

    iget-boolean v2, p0, Lapp/flux/phone/Main;->searching:Z

    if-eqz v2, :cond_1

    move v2, v3

    goto :goto_1

    :cond_1
    invoke-virtual {p0, v0}, Lapp/flux/phone/Main;->d(F)I

    move-result v2

    int-to-float v2, v2

    add-float/2addr v2, v1

    :goto_1
    invoke-virtual {p1, v2}, Landroid/widget/LinearLayout;->setTranslationY(F)V

    .line 348
    iget-object p1, p0, Lapp/flux/phone/Main;->list:Landroid/widget/ListView;

    iget-boolean v2, p0, Lapp/flux/phone/Main;->searching:Z

    if-eqz v2, :cond_2

    goto :goto_2

    :cond_2
    invoke-virtual {p0, v0}, Lapp/flux/phone/Main;->d(F)I

    move-result v0

    int-to-float v0, v0

    add-float v3, v0, v1

    :goto_2
    invoke-virtual {p1, v3}, Landroid/widget/ListView;->setTranslationY(F)V

    .line 349
    return-void
.end method

.method protected onActivityResult(IILandroid/content/Intent;)V
    .locals 5

    .line 896
    invoke-super {p0, p1, p2, p3}, Lapp/flux/phone/Base;->onActivityResult(IILandroid/content/Intent;)V

    .line 897
    const/4 v0, -0x1

    const/16 v1, 0x262

    if-lt p1, v1, :cond_1

    const/16 v2, 0x266

    if-ge p1, v2, :cond_1

    .line 898
    if-ne p2, v0, :cond_0

    if-eqz p3, :cond_0

    invoke-virtual {p3}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object p2

    if-eqz p2, :cond_0

    .line 899
    new-instance p2, Lapp/flux/phone/CallImport;

    invoke-direct {p2, p0}, Lapp/flux/phone/CallImport;-><init>(Lapp/flux/phone/Main;)V

    sub-int/2addr p1, v1

    invoke-virtual {p3}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object p3

    invoke-virtual {p2, p1, p3}, Lapp/flux/phone/CallImport;->selected(ILandroid/net/Uri;)V

    .line 900
    :cond_0
    return-void

    .line 902
    :cond_1
    const/16 v1, 0xeb

    if-ne p1, v1, :cond_3

    .line 903
    if-ne p2, v0, :cond_2

    if-eqz p3, :cond_2

    invoke-virtual {p3}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object p1

    if-eqz p1, :cond_2

    invoke-virtual {p3}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object p1

    invoke-virtual {p0, p1}, Lapp/flux/phone/Main;->archive(Landroid/net/Uri;)V

    .line 904
    :cond_2
    return-void

    .line 906
    :cond_3
    const/16 v1, 0xcb

    if-ne p1, v1, :cond_5

    .line 907
    if-ne p2, v0, :cond_4

    if-eqz p3, :cond_4

    invoke-virtual {p3}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object p1

    if-eqz p1, :cond_4

    iget-object p1, p0, Lapp/flux/phone/Main;->exportFile:Ljava/io/File;

    if-eqz p1, :cond_4

    .line 908
    iget-object p1, p0, Lapp/flux/phone/Main;->exportFile:Ljava/io/File;

    invoke-virtual {p3}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object p2

    invoke-virtual {p0, p1, p2}, Lapp/flux/phone/Main;->exportAudio(Ljava/io/File;Landroid/net/Uri;)V

    .line 909
    :cond_4
    const/4 p1, 0x0

    iput-object p1, p0, Lapp/flux/phone/Main;->exportFile:Ljava/io/File;

    .line 910
    return-void

    .line 912
    :cond_5
    const/4 v1, 0x0

    const/4 v2, 0x1

    const/16 v3, 0x5c

    if-eq p1, v3, :cond_6

    const/16 v4, 0x5d

    if-ne p1, v4, :cond_8

    :cond_6
    if-ne p2, v0, :cond_8

    if-eqz p3, :cond_8

    invoke-virtual {p3}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object v4

    if-eqz v4, :cond_8

    .line 913
    invoke-virtual {p3}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object p2

    if-ne p1, v3, :cond_7

    move v1, v2

    :cond_7
    invoke-virtual {p0, p2, v1}, Lapp/flux/phone/Main;->transfer(Landroid/net/Uri;Z)V

    .line 914
    return-void

    .line 916
    :cond_8
    const/16 v3, 0x51

    if-ne p1, v3, :cond_9

    if-ne p2, v0, :cond_9

    if-eqz p3, :cond_9

    invoke-virtual {p3}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object v3

    if-eqz v3, :cond_9

    .line 917
    invoke-virtual {p3}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object p1

    invoke-virtual {p0, p1}, Lapp/flux/phone/Main;->posterResult(Landroid/net/Uri;)V

    .line 918
    return-void

    .line 920
    :cond_9
    const/16 v3, 0x46

    if-ne p1, v3, :cond_b

    if-ne p2, v0, :cond_b

    if-eqz p3, :cond_b

    invoke-virtual {p3}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object v3

    if-eqz v3, :cond_b

    .line 921
    iget-object p1, p0, Lapp/flux/phone/Main;->profileSheet:Lapp/flux/phone/Main$Sheet;

    if-nez p1, :cond_a

    invoke-virtual {p0}, Lapp/flux/phone/Main;->profile()V

    .line 922
    :cond_a
    invoke-virtual {p3}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object p1

    invoke-virtual {p0, p1}, Lapp/flux/phone/Main;->picked(Landroid/net/Uri;)V

    .line 923
    return-void

    .line 925
    :cond_b
    if-ne p2, v0, :cond_c

    if-ne p1, v2, :cond_c

    invoke-virtual {p0}, Lapp/flux/phone/Main;->permissions()V

    .line 926
    :cond_c
    const/4 p2, 0x3

    if-ne p1, p2, :cond_d

    if-eqz p3, :cond_d

    .line 927
    const-string p1, "android.speech.extra.RESULTS"

    invoke-virtual {p3, p1}, Landroid/content/Intent;->getStringArrayListExtra(Ljava/lang/String;)Ljava/util/ArrayList;

    move-result-object p1

    .line 928
    if-eqz p1, :cond_d

    invoke-virtual {p1}, Ljava/util/ArrayList;->isEmpty()Z

    move-result p2

    if-nez p2, :cond_d

    invoke-virtual {p1, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    invoke-virtual {p0, p1}, Lapp/flux/phone/Main;->voiceResults(Ljava/lang/String;)V

    .line 930
    :cond_d
    return-void
.end method

.method public onBackPressed()V
    .locals 2

    .line 439
    iget-boolean v0, p0, Lapp/flux/phone/Main;->searching:Z

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lapp/flux/phone/Main;->searchMode(Z)V

    goto :goto_0

    .line 440
    :cond_0
    iget v0, p0, Lapp/flux/phone/Main;->tab:I

    if-eqz v0, :cond_1

    const/4 v0, 0x0

    iput v0, p0, Lapp/flux/phone/Main;->tab:I

    const/4 v1, 0x0

    iput-object v1, p0, Lapp/flux/phone/Main;->expanded:Lapp/flux/phone/Main$P;

    invoke-virtual {p0, v0}, Lapp/flux/phone/Main;->collapseHeader(Z)V

    invoke-virtual {p0}, Lapp/flux/phone/Main;->hide()V

    invoke-virtual {p0, v0}, Lapp/flux/phone/Main;->navbar(I)V

    invoke-virtual {p0}, Lapp/flux/phone/Main;->refresh()V

    invoke-virtual {p0}, Lapp/flux/phone/Main;->fadeList()V

    iget-object v1, p0, Lapp/flux/phone/Main;->list:Landroid/widget/ListView;

    if-eqz v1, :cond_ret

    invoke-virtual {v1, v0}, Landroid/widget/ListView;->setSelection(I)V

    :cond_ret
    invoke-virtual {p0, v0}, Lapp/flux/phone/Main;->shrink(Z)V

    goto :goto_0

    :cond_1
    invoke-super {p0}, Lapp/flux/phone/Base;->onBackPressed()V

    .line 441
    :goto_0
    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 14

    .line 448
    invoke-super {p0, p1}, Lapp/flux/phone/Base;->onCreate(Landroid/os/Bundle;)V

    .line 449
    if-eqz p1, :cond_0

    .line 450
    const-string v0, "posterKey"

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lapp/flux/phone/Main;->posterKey:Ljava/lang/String;

    .line 451
    const-string v0, "audioExport"

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 452
    if-eqz v0, :cond_0

    const-string v1, "[0-9 -]+[.]m4a"

    invoke-virtual {v0, v1}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 453
    new-instance v1, Ljava/io/File;

    invoke-static {p0}, Lapp/flux/phone/Recorder;->library(Landroid/content/Context;)Ljava/io/File;

    move-result-object v2

    invoke-direct {v1, v2, v0}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    iput-object v1, p0, Lapp/flux/phone/Main;->exportFile:Ljava/io/File;

    .line 455
    :cond_0
    const-class v0, Landroid/app/role/RoleManager;

    invoke-virtual {p0, v0}, Lapp/flux/phone/Main;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/role/RoleManager;

    iput-object v0, p0, Lapp/flux/phone/Main;->roles:Landroid/app/role/RoleManager;

    .line 456
    if-eqz p1, :cond_1

    .line 457
    const-string v0, "tab"

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v0

    iput v0, p0, Lapp/flux/phone/Main;->tab:I

    .line 458
    const-string v0, "missed"

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;)Z

    move-result v0

    iput-boolean v0, p0, Lapp/flux/phone/Main;->missed:Z

    .line 460
    :cond_1
    iget-object v0, p0, Lapp/flux/phone/Main;->prefs:Landroid/content/SharedPreferences;

    const-string v1, "floating"

    const/4 v2, 0x0

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    iput-boolean v0, p0, Lapp/flux/phone/Main;->floating:Z

    .line 461
    iget-object v0, p0, Lapp/flux/phone/Main;->root:Landroid/widget/LinearLayout;

    invoke-virtual {p0}, Lapp/flux/phone/Main;->row()Landroid/widget/LinearLayout;

    move-result-object v1

    const/16 v3, 0x44

    const/4 v4, -0x1

    invoke-virtual {p0, v0, v1, v4, v3}, Lapp/flux/phone/Main;->put(Landroid/widget/LinearLayout;Landroid/view/View;II)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    iput-object v0, p0, Lapp/flux/phone/Main;->head:Landroid/widget/LinearLayout;

    .line 462
    iget-object v0, p0, Lapp/flux/phone/Main;->head:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v1, 0x42880000    # 68.0f

    invoke-virtual {p0, v1}, Lapp/flux/phone/Main;->d(F)I

    move-result v1

    neg-int v1, v1

    iput v1, v0, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 463
    iget-object v0, p0, Lapp/flux/phone/Main;->head:Landroid/widget/LinearLayout;

    const/16 v1, 0x11

    invoke-virtual {p0, v0, v1, v2}, Lapp/flux/phone/Main;->pad(Landroid/view/View;II)V

    .line 464
    iget-object v0, p0, Lapp/flux/phone/Main;->head:Landroid/widget/LinearLayout;

    invoke-virtual {p0}, Lapp/flux/phone/Main;->logo()Landroid/widget/ImageView;

    move-result-object v3

    const/16 v5, 0x26

    invoke-virtual {p0, v0, v3, v5, v5}, Lapp/flux/phone/Main;->put(Landroid/widget/LinearLayout;Landroid/view/View;II)Landroid/view/View;

    .line 465
    iget-object v0, p0, Lapp/flux/phone/Main;->head:Landroid/widget/LinearLayout;

    const/16 v3, 0x9

    invoke-virtual {p0, v0, v3}, Lapp/flux/phone/Main;->gap(Landroid/widget/LinearLayout;I)V

    .line 466
    iget-object v0, p0, Lapp/flux/phone/Main;->head:Landroid/widget/LinearLayout;

    const-string v3, "flux phone"

    iget v5, p0, Lapp/flux/phone/Main;->FG:I

    const/16 v6, 0x1b

    invoke-virtual {p0, v3, v6, v5}, Lapp/flux/phone/Main;->left(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v3

    invoke-virtual {p0, v0, v3, v2, v4}, Lapp/flux/phone/Main;->put(Landroid/widget/LinearLayout;Landroid/view/View;II)Landroid/view/View;

    .line 467
    iget-object v0, p0, Lapp/flux/phone/Main;->head:Landroid/widget/LinearLayout;

    new-instance v3, Landroid/widget/FrameLayout;

    invoke-direct {v3, p0}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    const/16 v5, 0x2c

    invoke-virtual {p0, v0, v3, v5, v5}, Lapp/flux/phone/Main;->put(Landroid/widget/LinearLayout;Landroid/view/View;II)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/FrameLayout;

    iput-object v0, p0, Lapp/flux/phone/Main;->me:Landroid/widget/FrameLayout;

    .line 468
    iget-object v0, p0, Lapp/flux/phone/Main;->me:Landroid/widget/FrameLayout;

    iget v3, p0, Lapp/flux/phone/Main;->SOFT:I

    invoke-virtual {p0, v0, v3, v5}, Lapp/flux/phone/Main;->bg(Landroid/view/View;II)V

    .line 469
    invoke-virtual {p0}, Lapp/flux/phone/Main;->readMe()V

    .line 470
    iget-object v0, p0, Lapp/flux/phone/Main;->me:Landroid/widget/FrameLayout;

    new-instance v3, Lapp/flux/phone/Main$$ExternalSyntheticLambda0;

    invoke-direct {v3, p0}, Lapp/flux/phone/Main$$ExternalSyntheticLambda0;-><init>(Lapp/flux/phone/Main;)V

    invoke-virtual {p0, v0, v3}, Lapp/flux/phone/Main;->click(Landroid/view/View;Ljava/lang/Runnable;)V

    .line 471
    iget-object v0, p0, Lapp/flux/phone/Main;->root:Landroid/widget/LinearLayout;

    invoke-virtual {p0}, Lapp/flux/phone/Main;->row()Landroid/widget/LinearLayout;

    move-result-object v3

    const/16 v7, 0x3a

    invoke-virtual {p0, v0, v3, v4, v7}, Lapp/flux/phone/Main;->put(Landroid/widget/LinearLayout;Landroid/view/View;II)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    iput-object v0, p0, Lapp/flux/phone/Main;->search:Landroid/widget/LinearLayout;

    .line 472
    iget-object v0, p0, Lapp/flux/phone/Main;->search:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout$LayoutParams;

    .line 473
    const/high16 v3, 0x41600000    # 14.0f

    invoke-virtual {p0, v3}, Lapp/flux/phone/Main;->d(F)I

    move-result v7

    const/high16 v8, 0x41400000    # 12.0f

    invoke-virtual {p0, v8}, Lapp/flux/phone/Main;->d(F)I

    move-result v9

    invoke-virtual {p0, v3}, Lapp/flux/phone/Main;->d(F)I

    move-result v3

    const/high16 v10, 0x41900000    # 18.0f

    invoke-virtual {p0, v10}, Lapp/flux/phone/Main;->d(F)I

    move-result v10

    invoke-virtual {v0, v7, v9, v3, v10}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 474
    iget-object v0, p0, Lapp/flux/phone/Main;->search:Landroid/widget/LinearLayout;

    iget v3, p0, Lapp/flux/phone/Main;->SOFT:I

    invoke-virtual {p0, v0, v3, v5}, Lapp/flux/phone/Main;->bg(Landroid/view/View;II)V

    .line 475
    iget-object v0, p0, Lapp/flux/phone/Main;->search:Landroid/widget/LinearLayout;

    const/4 v3, 0x7

    invoke-virtual {p0, v0, v3, v2}, Lapp/flux/phone/Main;->pad(Landroid/view/View;II)V

    .line 476
    iget-object v0, p0, Lapp/flux/phone/Main;->search:Landroid/widget/LinearLayout;

    const/16 v3, 0x19

    iget v7, p0, Lapp/flux/phone/Main;->FG:I

    const v9, 0xe8b6

    invoke-virtual {p0, v9, v3, v7}, Lapp/flux/phone/Main;->icon(III)Landroid/widget/TextView;

    move-result-object v3

    const/16 v7, 0x2a

    invoke-virtual {p0, v0, v3, v7, v4}, Lapp/flux/phone/Main;->put(Landroid/widget/LinearLayout;Landroid/view/View;II)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lapp/flux/phone/Main;->searchGlyph:Landroid/widget/TextView;

    iget v3, p0, Lapp/flux/phone/Main;->accent:I

    iget v7, p0, Lapp/flux/phone/Main;->onAccent:I

    invoke-static {p0, v0, v3, v7}, Lapp/flux/phone/FluxCards;->styleSearchLeftIcon(Landroid/content/Context;Landroid/widget/TextView;II)V

    .line 477
    iget-object v0, p0, Lapp/flux/phone/Main;->searchGlyph:Landroid/widget/TextView;

    const-string v3, "Search"

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 478
    iget-object v0, p0, Lapp/flux/phone/Main;->searchGlyph:Landroid/widget/TextView;

    .line 479
    new-instance v3, Lapp/flux/phone/Main$$ExternalSyntheticLambda1;

    invoke-direct {v3, p0}, Lapp/flux/phone/Main$$ExternalSyntheticLambda1;-><init>(Lapp/flux/phone/Main;)V

    .line 478
    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 486
    iget-object v0, p0, Lapp/flux/phone/Main;->search:Landroid/widget/LinearLayout;

    new-instance v3, Landroid/widget/EditText;

    invoke-direct {v3, p0}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    invoke-virtual {p0, v0, v3, v2, v4}, Lapp/flux/phone/Main;->put(Landroid/widget/LinearLayout;Landroid/view/View;II)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/EditText;

    iput-object v0, p0, Lapp/flux/phone/Main;->query:Landroid/widget/EditText;

    .line 487
    iget-object v0, p0, Lapp/flux/phone/Main;->query:Landroid/widget/EditText;

    const/4 v3, 0x0

    invoke-virtual {v0, v3}, Landroid/widget/EditText;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 488
    iget-object v0, p0, Lapp/flux/phone/Main;->query:Landroid/widget/EditText;

    const-string v7, "Search contacts"

    invoke-virtual {v0, v7}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    .line 489
    iget-object v0, p0, Lapp/flux/phone/Main;->query:Landroid/widget/EditText;

    iget v7, p0, Lapp/flux/phone/Main;->FG:I

    invoke-virtual {v0, v7}, Landroid/widget/EditText;->setHintTextColor(I)V

    .line 490
    iget-object v0, p0, Lapp/flux/phone/Main;->query:Landroid/widget/EditText;

    iget-object v7, p0, Lapp/flux/phone/Main;->bold:Landroid/graphics/Typeface;

    invoke-virtual {v0, v7}, Landroid/widget/EditText;->setTypeface(Landroid/graphics/Typeface;)V

    .line 491
    iget-object v0, p0, Lapp/flux/phone/Main;->query:Landroid/widget/EditText;

    const/high16 v7, 0x41880000    # 17.0f

    invoke-virtual {v0, v7}, Landroid/widget/EditText;->setTextSize(F)V

    .line 492
    iget-object v0, p0, Lapp/flux/phone/Main;->query:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->setSingleLine()V

    const v9, 0x800b1

    invoke-virtual {v0, v9}, Landroid/widget/EditText;->setInputType(I)V

    .line 493
    iget-object v0, p0, Lapp/flux/phone/Main;->query:Landroid/widget/EditText;

    const/4 v9, 0x3

    invoke-virtual {v0, v9}, Landroid/widget/EditText;->setImeOptions(I)V

    .line 494
    iget-object v0, p0, Lapp/flux/phone/Main;->query:Landroid/widget/EditText;

    iget v9, p0, Lapp/flux/phone/Main;->FG:I

    invoke-virtual {v0, v9}, Landroid/widget/EditText;->setTextColor(I)V

    .line 495
    iget-object v0, p0, Lapp/flux/phone/Main;->query:Landroid/widget/EditText;

    const/4 v9, 0x6

    invoke-virtual {p0, v0, v9, v2}, Lapp/flux/phone/Main;->pad(Landroid/view/View;II)V

    .line 497
    nop

    .line 498
    iget-object v0, p0, Lapp/flux/phone/Main;->search:Landroid/widget/LinearLayout;

    .line 499
    nop

    .line 500
    nop

    .line 501
    nop

    .line 502
    iget v9, p0, Lapp/flux/phone/Main;->BG:I

    .line 503
    new-instance v10, Lapp/flux/phone/Main$$ExternalSyntheticLambda2;

    invoke-direct {v10, p0}, Lapp/flux/phone/Main$$ExternalSyntheticLambda2;-><init>(Lapp/flux/phone/Main;)V

    .line 499
    const v11, 0xe029

    const-string v12, "Voice search"

    invoke-virtual {p0, v11, v12, v9, v10}, Lapp/flux/phone/Main;->btn(ILjava/lang/String;ILjava/lang/Runnable;)Landroid/widget/TextView;

    move-result-object v9

    .line 510
    nop

    .line 511
    nop

    .line 497
    invoke-virtual {p0, v0, v9, v5, v5}, Lapp/flux/phone/Main;->put(Landroid/widget/LinearLayout;Landroid/view/View;II)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    .line 496
    nop

    .line 512
    iget v5, p0, Lapp/flux/phone/Main;->FG:I

    iget v9, p0, Lapp/flux/phone/Main;->onAccent:I

    invoke-static {p0, v0, v5, v9}, Lapp/flux/phone/FluxCards;->styleSearchVoiceButton(Landroid/content/Context;Landroid/widget/TextView;II)V

    .line 513
    iget-object v5, p0, Lapp/flux/phone/Main;->root:Landroid/widget/LinearLayout;

    invoke-virtual {p0}, Lapp/flux/phone/Main;->col()Landroid/widget/LinearLayout;

    move-result-object v9

    const/4 v10, -0x2

    invoke-virtual {p0, v5, v9, v4, v10}, Lapp/flux/phone/Main;->put(Landroid/widget/LinearLayout;Landroid/view/View;II)Landroid/view/View;

    move-result-object v5

    check-cast v5, Landroid/widget/LinearLayout;

    iput-object v5, p0, Lapp/flux/phone/Main;->banner:Landroid/widget/LinearLayout;

    .line 514
    iget-object v5, p0, Lapp/flux/phone/Main;->banner:Landroid/widget/LinearLayout;

    const/16 v9, 0xe

    invoke-virtual {p0, v5, v9, v2}, Lapp/flux/phone/Main;->pad(Landroid/view/View;II)V

    .line 515
    iget-object v5, p0, Lapp/flux/phone/Main;->root:Landroid/widget/LinearLayout;

    new-instance v9, Landroid/widget/FrameLayout;

    invoke-direct {v9, p0}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    invoke-virtual {p0, v5, v9, v4, v2}, Lapp/flux/phone/Main;->put(Landroid/widget/LinearLayout;Landroid/view/View;II)Landroid/view/View;

    move-result-object v5

    check-cast v5, Landroid/widget/FrameLayout;

    iput-object v5, p0, Lapp/flux/phone/Main;->contentFrame:Landroid/widget/FrameLayout;

    .line 517
    nop

    .line 518
    new-instance v9, Lapp/flux/phone/Main$2;

    invoke-direct {v9, p0, p0}, Lapp/flux/phone/Main$2;-><init>(Lapp/flux/phone/Main;Landroid/content/Context;)V

    .line 517
    iput-object v9, p0, Lapp/flux/phone/Main;->list:Landroid/widget/ListView;

    .line 549
    iget-object v9, p0, Lapp/flux/phone/Main;->list:Landroid/widget/ListView;

    invoke-virtual {v9, v3}, Landroid/widget/ListView;->setDivider(Landroid/graphics/drawable/Drawable;)V

    .line 550
    iget-object v9, p0, Lapp/flux/phone/Main;->list:Landroid/widget/ListView;

    const v11, 0x106000d

    invoke-virtual {v9, v11}, Landroid/widget/ListView;->setSelector(I)V

    .line 551
    iget-object v9, p0, Lapp/flux/phone/Main;->list:Landroid/widget/ListView;

    invoke-virtual {v9, v2}, Landroid/widget/ListView;->setVerticalScrollBarEnabled(Z)V

    .line 552
    iget-object v9, p0, Lapp/flux/phone/Main;->list:Landroid/widget/ListView;

    invoke-virtual {v9, v2}, Landroid/widget/ListView;->setClipToPadding(Z)V

    .line 553
    invoke-virtual {p0}, Lapp/flux/phone/Main;->updatePadding()V

    .line 554
    const/4 v9, 0x0

    invoke-virtual {p0, v9}, Lapp/flux/phone/Main;->offsetHeader(F)V

    .line 555
    iget-object v9, p0, Lapp/flux/phone/Main;->list:Landroid/widget/ListView;

    invoke-virtual {v5, v9}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;)V

    .line 556
    const-string v9, ""

    iget v11, p0, Lapp/flux/phone/Main;->FG:I

    const/16 v12, 0x10

    invoke-virtual {p0, v9, v12, v11}, Lapp/flux/phone/Main;->left(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v9

    iput-object v9, p0, Lapp/flux/phone/Main;->dayHeader:Landroid/widget/TextView;

    .line 557
    iget-object v9, p0, Lapp/flux/phone/Main;->dayHeader:Landroid/widget/TextView;

    iget v11, p0, Lapp/flux/phone/Main;->BG:I

    invoke-virtual {v9, v11}, Landroid/widget/TextView;->setBackgroundColor(I)V

    .line 558
    iget-object v9, p0, Lapp/flux/phone/Main;->dayHeader:Landroid/widget/TextView;

    const/16 v11, 0x16

    invoke-virtual {p0, v9, v11, v2}, Lapp/flux/phone/Main;->pad(Landroid/view/View;II)V

    .line 559
    iget-object v9, p0, Lapp/flux/phone/Main;->dayHeader:Landroid/widget/TextView;

    const/16 v11, 0x8

    invoke-virtual {v9, v11}, Landroid/widget/TextView;->setVisibility(I)V

    .line 560
    iget-object v9, p0, Lapp/flux/phone/Main;->dayHeader:Landroid/widget/TextView;

    new-instance v11, Landroid/widget/FrameLayout$LayoutParams;

    const/high16 v13, 0x42100000    # 36.0f

    invoke-virtual {p0, v13}, Lapp/flux/phone/Main;->d(F)I

    move-result v13

    invoke-direct {v11, v4, v13}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v5, v9, v11}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 561
    invoke-virtual {p0}, Lapp/flux/phone/Main;->col()Landroid/widget/LinearLayout;

    move-result-object v9

    iput-object v9, p0, Lapp/flux/phone/Main;->top:Landroid/widget/LinearLayout;

    .line 562
    iget-object v9, p0, Lapp/flux/phone/Main;->list:Landroid/widget/ListView;

    iget-object v11, p0, Lapp/flux/phone/Main;->top:Landroid/widget/LinearLayout;

    invoke-virtual {v9, v11, v3, v2}, Landroid/widget/ListView;->addHeaderView(Landroid/view/View;Ljava/lang/Object;Z)V

    .line 563
    nop

    .line 564
    new-instance v3, Lapp/flux/phone/Main$3;

    invoke-direct {v3, p0}, Lapp/flux/phone/Main$3;-><init>(Lapp/flux/phone/Main;)V

    .line 563
    iput-object v3, p0, Lapp/flux/phone/Main;->adapter:Landroid/widget/BaseAdapter;

    .line 590
    iget-object v3, p0, Lapp/flux/phone/Main;->list:Landroid/widget/ListView;

    iget-object v9, p0, Lapp/flux/phone/Main;->adapter:Landroid/widget/BaseAdapter;

    invoke-virtual {v3, v9}, Landroid/widget/ListView;->setAdapter(Landroid/widget/ListAdapter;)V

    .line 591
    invoke-virtual {p0}, Lapp/flux/phone/Main;->row()Landroid/widget/LinearLayout;

    move-result-object v3

    iput-object v3, p0, Lapp/flux/phone/Main;->floatRow:Landroid/widget/LinearLayout;

    .line 593
    new-instance v3, Landroid/widget/FrameLayout$LayoutParams;

    const/high16 v9, 0x42780000    # 62.0f

    invoke-virtual {p0, v9}, Lapp/flux/phone/Main;->d(F)I

    move-result v9

    const/16 v11, 0x55

    invoke-direct {v3, v10, v9, v11}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    .line 592
    nop

    .line 594
    const/high16 v9, 0x41700000    # 15.0f

    invoke-virtual {p0, v9}, Lapp/flux/phone/Main;->d(F)I

    move-result v9

    iget-boolean v10, p0, Lapp/flux/phone/Main;->floating:Z

    if-eqz v10, :cond_2

    const/16 v12, 0x54

    :cond_2
    int-to-float v10, v12

    invoke-virtual {p0, v10}, Lapp/flux/phone/Main;->d(F)I

    move-result v10

    invoke-virtual {v3, v2, v2, v9, v10}, Landroid/widget/FrameLayout$LayoutParams;->setMargins(IIII)V

    .line 595
    iget-object v9, p0, Lapp/flux/phone/Main;->floatRow:Landroid/widget/LinearLayout;

    invoke-virtual {v5, v9, v3}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 596
    iget-object v3, p0, Lapp/flux/phone/Main;->floatRow:Landroid/widget/LinearLayout;

    iget v9, p0, Lapp/flux/phone/Main;->BG:I

    new-instance v10, Lapp/flux/phone/Main$$ExternalSyntheticLambda3;

    invoke-direct {v10, p0}, Lapp/flux/phone/Main$$ExternalSyntheticLambda3;-><init>(Lapp/flux/phone/Main;)V

    const v11, 0xe7fe

    const-string v12, "New contact"

    invoke-virtual {p0, v11, v12, v9, v10}, Lapp/flux/phone/Main;->btn(ILjava/lang/String;ILjava/lang/Runnable;)Landroid/widget/TextView;

    move-result-object v9

    const/16 v10, 0x34

    invoke-virtual {p0, v3, v9, v10, v10}, Lapp/flux/phone/Main;->put(Landroid/widget/LinearLayout;Landroid/view/View;II)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/TextView;

    .line 597
    iget v9, p0, Lapp/flux/phone/Main;->accent:I

    const/16 v10, 0x1e

    invoke-virtual {p0, v3, v9, v10}, Lapp/flux/phone/Main;->bg(Landroid/view/View;II)V

    .line 598
    const-string v9, "add"

    invoke-virtual {v3, v9}, Landroid/widget/TextView;->setTag(Ljava/lang/Object;)V

    .line 599
    iget-object v3, p0, Lapp/flux/phone/Main;->floatRow:Landroid/widget/LinearLayout;

    const/16 v9, 0xa

    invoke-virtual {p0, v3, v9}, Lapp/flux/phone/Main;->gap(Landroid/widget/LinearLayout;I)V

    .line 600
    nop

    .line 601
    nop

    .line 602
    iget-object v3, p0, Lapp/flux/phone/Main;->floatRow:Landroid/widget/LinearLayout;

    .line 603
    new-instance v9, Lapp/flux/phone/Main$4;

    invoke-direct {v9, p0, p0}, Lapp/flux/phone/Main$4;-><init>(Lapp/flux/phone/Main;Landroid/content/Context;)V

    .line 610
    nop

    .line 611
    nop

    .line 601
    const/16 v10, 0x9c

    const/16 v11, 0x3c

    invoke-virtual {p0, v3, v9, v10, v11}, Lapp/flux/phone/Main;->put(Landroid/widget/LinearLayout;Landroid/view/View;II)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/LinearLayout;

    .line 600
    iput-object v3, p0, Lapp/flux/phone/Main;->fab:Landroid/widget/LinearLayout;

    .line 612
    iget-object v3, p0, Lapp/flux/phone/Main;->fab:Landroid/widget/LinearLayout;

    invoke-virtual {v3, v1}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 613
    iget-object v1, p0, Lapp/flux/phone/Main;->fab:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setLayoutDirection(I)V

    .line 614
    iget-object v1, p0, Lapp/flux/phone/Main;->fab:Landroid/widget/LinearLayout;

    .line 615
    new-instance v3, Lapp/flux/phone/Main$5;

    invoke-direct {v3, p0}, Lapp/flux/phone/Main$5;-><init>(Lapp/flux/phone/Main;)V

    .line 614
    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->setOutlineProvider(Landroid/view/ViewOutlineProvider;)V

    .line 620
    iget-object v1, p0, Lapp/flux/phone/Main;->fab:Landroid/widget/LinearLayout;

    const/4 v3, 0x1

    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->setClipToOutline(Z)V

    .line 621
    iget-object v1, p0, Lapp/flux/phone/Main;->fab:Landroid/widget/LinearLayout;

    iget v9, p0, Lapp/flux/phone/Main;->accent:I

    invoke-virtual {v1, v9}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    .line 622
    iget-object v1, p0, Lapp/flux/phone/Main;->fab:Landroid/widget/LinearLayout;

    const/high16 v9, 0x40800000    # 4.0f

    invoke-virtual {p0, v9}, Lapp/flux/phone/Main;->d(F)I

    move-result v9

    int-to-float v9, v9

    invoke-virtual {v1, v9}, Landroid/widget/LinearLayout;->setElevation(F)V

    .line 623
    iget-object v1, p0, Lapp/flux/phone/Main;->fab:Landroid/widget/LinearLayout;

    const-string v9, "Keypad"

    invoke-virtual {v1, v9}, Landroid/widget/LinearLayout;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 624
    iget-object v1, p0, Lapp/flux/phone/Main;->fab:Landroid/widget/LinearLayout;

    const v10, 0xe0bc

    iget v12, p0, Lapp/flux/phone/Main;->onAccent:I

    invoke-virtual {p0, v10, v6, v12}, Lapp/flux/phone/Main;->icon(III)Landroid/widget/TextView;

    move-result-object v6

    invoke-virtual {p0, v1, v6, v11, v4}, Lapp/flux/phone/Main;->put(Landroid/widget/LinearLayout;Landroid/view/View;II)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    iget-object v6, p0, Lapp/flux/phone/Main;->controlSymbols:Landroid/graphics/Typeface;

    invoke-virtual {v1, v6}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 625
    iget-object v1, p0, Lapp/flux/phone/Main;->fab:Landroid/widget/LinearLayout;

    iget v6, p0, Lapp/flux/phone/Main;->onAccent:I

    const/16 v10, 0x12

    invoke-virtual {p0, v9, v10, v6}, Lapp/flux/phone/Main;->txt(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v6

    invoke-virtual {p0, v1, v6, v2, v4}, Lapp/flux/phone/Main;->put(Landroid/widget/LinearLayout;Landroid/view/View;II)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    iput-object v1, p0, Lapp/flux/phone/Main;->fabLabel:Landroid/widget/TextView;

    .line 626
    iget-object v1, p0, Lapp/flux/phone/Main;->fabLabel:Landroid/widget/TextView;

    invoke-virtual {p0, v7}, Lapp/flux/phone/Main;->d(F)I

    move-result v6

    invoke-virtual {v1, v2, v2, v6, v2}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 627
    iget-object v1, p0, Lapp/flux/phone/Main;->fab:Landroid/widget/LinearLayout;

    new-instance v6, Lapp/flux/phone/Main$$ExternalSyntheticLambda4;

    invoke-direct {v6, p0}, Lapp/flux/phone/Main$$ExternalSyntheticLambda4;-><init>(Lapp/flux/phone/Main;)V

    invoke-virtual {p0, v1, v6}, Lapp/flux/phone/Main;->click(Landroid/view/View;Ljava/lang/Runnable;)V

    .line 628
    iget-boolean v1, p0, Lapp/flux/phone/Main;->floating:Z

    if-eqz v1, :cond_3

    .line 629
    invoke-virtual {p0}, Lapp/flux/phone/Main;->row()Landroid/widget/LinearLayout;

    move-result-object v1

    iput-object v1, p0, Lapp/flux/phone/Main;->nav:Landroid/widget/LinearLayout;

    .line 630
    new-instance v1, Landroid/widget/FrameLayout$LayoutParams;

    const/high16 v6, 0x42700000    # 60.0f

    invoke-virtual {p0, v6}, Lapp/flux/phone/Main;->d(F)I

    move-result v6

    const/16 v7, 0x50

    invoke-direct {v1, v4, v6, v7}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    .line 631
    invoke-virtual {p0, v8}, Lapp/flux/phone/Main;->d(F)I

    move-result v6

    invoke-virtual {p0, v8}, Lapp/flux/phone/Main;->d(F)I

    move-result v7

    const/high16 v8, 0x41200000    # 10.0f

    invoke-virtual {p0, v8}, Lapp/flux/phone/Main;->d(F)I

    move-result v8

    invoke-virtual {v1, v6, v2, v7, v8}, Landroid/widget/FrameLayout$LayoutParams;->setMargins(IIII)V

    .line 632
    iget-object v6, p0, Lapp/flux/phone/Main;->nav:Landroid/widget/LinearLayout;

    invoke-virtual {v5, v6, v1}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 633
    iget-object v1, p0, Lapp/flux/phone/Main;->nav:Landroid/widget/LinearLayout;

    iget v5, p0, Lapp/flux/phone/Main;->BAR:I

    const/16 v6, 0x22

    invoke-virtual {p0, v1, v5, v6}, Lapp/flux/phone/Main;->bg(Landroid/view/View;II)V

    .line 634
    iget-object v1, p0, Lapp/flux/phone/Main;->nav:Landroid/widget/LinearLayout;

    const/high16 v5, 0x40a00000    # 5.0f

    invoke-virtual {p0, v5}, Lapp/flux/phone/Main;->d(F)I

    move-result v5

    int-to-float v5, v5

    invoke-virtual {v1, v5}, Landroid/widget/LinearLayout;->setElevation(F)V

    .line 635
    goto :goto_1

    .line 636
    :cond_3
    iget-object v1, p0, Lapp/flux/phone/Main;->root:Landroid/widget/LinearLayout;

    invoke-virtual {p0}, Lapp/flux/phone/Main;->row()Landroid/widget/LinearLayout;

    move-result-object v5

    iget-object v6, p0, Lapp/flux/phone/Main;->prefs:Landroid/content/SharedPreferences;

    const-string v7, "compactNav"

    invoke-interface {v6, v7, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v6

    if-eqz v6, :cond_4

    goto :goto_0

    :cond_4
    const/16 v11, 0x4a

    :goto_0
    invoke-virtual {p0, v1, v5, v4, v11}, Lapp/flux/phone/Main;->put(Landroid/widget/LinearLayout;Landroid/view/View;II)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/LinearLayout;

    iput-object v1, p0, Lapp/flux/phone/Main;->nav:Landroid/widget/LinearLayout;

    .line 637
    iget-object v1, p0, Lapp/flux/phone/Main;->nav:Landroid/widget/LinearLayout;

    iget v5, p0, Lapp/flux/phone/Main;->BAR:I

    invoke-virtual {p0, v1, v5, v2}, Lapp/flux/phone/Main;->bg(Landroid/view/View;II)V

    .line 639
    :goto_1
    invoke-virtual {p0, v4}, Lapp/flux/phone/Main;->navbar(I)V

    .line 640
    iget-object v1, p0, Lapp/flux/phone/Main;->query:Landroid/widget/EditText;

    .line 641
    new-instance v4, Lapp/flux/phone/Main$6;

    invoke-direct {v4, p0, v0}, Lapp/flux/phone/Main$6;-><init>(Lapp/flux/phone/Main;Landroid/widget/TextView;)V

    .line 640
    invoke-virtual {v1, v4}, Landroid/widget/EditText;->addTextChangedListener(Landroid/text/TextWatcher;)V

    .line 653
    iget-object v0, p0, Lapp/flux/phone/Main;->list:Landroid/widget/ListView;

    .line 654
    new-instance v1, Lapp/flux/phone/Main$7;

    invoke-direct {v1, p0}, Lapp/flux/phone/Main$7;-><init>(Lapp/flux/phone/Main;)V

    .line 653
    invoke-virtual {v0, v1}, Landroid/widget/ListView;->setOnScrollListener(Landroid/widget/AbsListView$OnScrollListener;)V

    .line 683
    iget-object v0, p0, Lapp/flux/phone/Main;->root:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->setFocusableInTouchMode(Z)V

    .line 684
    iget-object v0, p0, Lapp/flux/phone/Main;->root:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->requestFocus()Z

    .line 686
    iget-object v0, p0, Lapp/flux/phone/Main;->floatRow:Landroid/widget/LinearLayout;

    const/16 v1, 0x4b

    invoke-virtual {p0, v0, v10, v1}, Lapp/flux/phone/Main;->enter(Landroid/view/View;II)V

    .line 687
    iget-object v0, p0, Lapp/flux/phone/Main;->query:Landroid/widget/EditText;

    .line 688
    new-instance v1, Lapp/flux/phone/Main$$ExternalSyntheticLambda5;

    invoke-direct {v1, p0}, Lapp/flux/phone/Main$$ExternalSyntheticLambda5;-><init>(Lapp/flux/phone/Main;)V

    .line 687
    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setOnEditorActionListener(Landroid/widget/TextView$OnEditorActionListener;)V

    .line 692
    iget-object v0, p0, Lapp/flux/phone/Main;->query:Landroid/widget/EditText;

    .line 693
    new-instance v1, Lapp/flux/phone/Main$$ExternalSyntheticLambda6;

    invoke-direct {v1, p0}, Lapp/flux/phone/Main$$ExternalSyntheticLambda6;-><init>(Lapp/flux/phone/Main;)V

    .line 692
    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setOnFocusChangeListener(Landroid/view/View$OnFocusChangeListener;)V

    .line 696
    iget-object v0, p0, Lapp/flux/phone/Main;->query:Landroid/widget/EditText;

    new-instance v1, Lapp/flux/phone/Main$$ExternalSyntheticLambda7;

    invoke-direct {v1, p0}, Lapp/flux/phone/Main$$ExternalSyntheticLambda7;-><init>(Lapp/flux/phone/Main;)V

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 697
    iget-object v0, p0, Lapp/flux/phone/Main;->search:Landroid/widget/LinearLayout;

    .line 698
    new-instance v1, Lapp/flux/phone/Main$$ExternalSyntheticLambda8;

    invoke-direct {v1, p0}, Lapp/flux/phone/Main$$ExternalSyntheticLambda8;-><init>(Lapp/flux/phone/Main;)V

    .line 697
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 702
    invoke-virtual {p0}, Lapp/flux/phone/Main;->getIntent()Landroid/content/Intent;

    move-result-object v0

    invoke-virtual {p0, v0}, Lapp/flux/phone/Main;->handle(Landroid/content/Intent;)V

    .line 703
    if-eqz p1, :cond_6

    const-string v0, "draft"

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getStringArray(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_6

    .line 704
    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getStringArray(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p1

    .line 705
    invoke-virtual {p0}, Lapp/flux/phone/Main;->profile()V

    .line 706
    move v0, v2

    :goto_2
    iget-object v1, p0, Lapp/flux/phone/Main;->fields:[Landroid/widget/EditText;

    array-length v1, v1

    if-lt v0, v1, :cond_5

    goto :goto_3

    :cond_5
    iget-object v1, p0, Lapp/flux/phone/Main;->fields:[Landroid/widget/EditText;

    aget-object v1, v1, v0

    aget-object v4, p1, v0

    invoke-virtual {v1, v4}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_2

    .line 708
    :cond_6
    :goto_3
    iget-object p1, p0, Lapp/flux/phone/Main;->pending:Ljava/lang/String;

    if-nez p1, :cond_7

    invoke-virtual {p0}, Lapp/flux/phone/Main;->role()Z

    move-result p1

    if-nez p1, :cond_7

    iget-object p1, p0, Lapp/flux/phone/Main;->prefs:Landroid/content/SharedPreferences;

    const-string v0, "asked"

    invoke-interface {p1, v0, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p1

    if-nez p1, :cond_7

    .line 709
    iget-object p1, p0, Lapp/flux/phone/Main;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1, v0, v3}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 710
    invoke-virtual {p0}, Lapp/flux/phone/Main;->requestRole()V

    .line 712
    :cond_7
    return-void
.end method

.method protected onDestroy()V
    .locals 2

    .line 2615
    new-instance v0, Ljava/util/ArrayList;

    iget-object v1, p0, Lapp/flux/phone/Main;->visibleSheets:Ljava/util/Set;

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-nez v1, :cond_1

    .line 2616
    iget-object v0, p0, Lapp/flux/phone/Main;->padDialog:Landroid/app/Dialog;

    instance-of v0, v0, Lapp/flux/phone/Main$PadWindow;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lapp/flux/phone/Main;->padDialog:Landroid/app/Dialog;

    check-cast v0, Lapp/flux/phone/Main$PadWindow;

    invoke-virtual {v0}, Lapp/flux/phone/Main$PadWindow;->finishClose()V

    .line 2617
    :cond_0
    invoke-super {p0}, Lapp/flux/phone/Base;->onDestroy()V

    .line 2618
    return-void

    .line 2615
    :cond_1
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lapp/flux/phone/Main$Sheet;

    invoke-virtual {v1}, Lapp/flux/phone/Main$Sheet;->dismiss()V

    goto :goto_0
.end method

.method protected onNewIntent(Landroid/content/Intent;)V
    .locals 0

    .line 829
    invoke-super {p0, p1}, Lapp/flux/phone/Base;->onNewIntent(Landroid/content/Intent;)V

    .line 830
    invoke-virtual {p0, p1}, Lapp/flux/phone/Main;->handle(Landroid/content/Intent;)V

    .line 831
    return-void
.end method

.method protected onPause()V
    .locals 1

    .line 852
    iget-object v0, p0, Lapp/flux/phone/Main;->audioPlayback:Lapp/flux/phone/Main$Sheet;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lapp/flux/phone/Main;->audioPlayback:Lapp/flux/phone/Main$Sheet;

    invoke-virtual {v0}, Lapp/flux/phone/Main$Sheet;->dismiss()V

    .line 853
    :cond_0
    sget-object v0, Lapp/flux/phone/Main;->foreground:Lapp/flux/phone/Main;

    if-ne v0, p0, :cond_1

    const/4 v0, 0x0

    sput-object v0, Lapp/flux/phone/Main;->foreground:Lapp/flux/phone/Main;

    .line 854
    :cond_1
    invoke-super {p0}, Lapp/flux/phone/Base;->onPause()V

    .line 855
    return-void
.end method

.method public onRequestPermissionsResult(I[Ljava/lang/String;[I)V
    .locals 0

    .line 933
    invoke-super {p0, p1, p2, p3}, Lapp/flux/phone/Base;->onRequestPermissionsResult(I[Ljava/lang/String;[I)V

    .line 934
    invoke-virtual {p0}, Lapp/flux/phone/Main;->load()V

    .line 935
    const/4 p2, 0x5

    if-ne p1, p2, :cond_0

    const-string p1, "android.permission.WRITE_CONTACTS"

    invoke-virtual {p0, p1}, Lapp/flux/phone/Main;->ok(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_0

    iget-object p1, p0, Lapp/flux/phone/Main;->favor:Lapp/flux/phone/Main$P;

    if-eqz p1, :cond_0

    iget-object p1, p0, Lapp/flux/phone/Main;->favor:Lapp/flux/phone/Main$P;

    invoke-virtual {p0, p1}, Lapp/flux/phone/Main;->star(Lapp/flux/phone/Main$P;)V

    .line 936
    :cond_0
    return-void
.end method

.method protected onResume()V
    .locals 3

    .line 858
    sput-object p0, Lapp/flux/phone/Main;->foreground:Lapp/flux/phone/Main;

    .line 859
    invoke-super {p0}, Lapp/flux/phone/Base;->onResume()V

    .line 860
    sget-object v0, Lapp/flux/phone/Main;->reminderTarget:Lapp/flux/phone/Main$P;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 861
    sget-object v0, Lapp/flux/phone/Main;->reminderTarget:Lapp/flux/phone/Main$P;

    .line 862
    sput-object v1, Lapp/flux/phone/Main;->reminderTarget:Lapp/flux/phone/Main$P;

    .line 863
    invoke-virtual {p0, v0}, Lapp/flux/phone/Main;->remind(Lapp/flux/phone/Main$P;)V

    .line 865
    :cond_0
    iget v0, p0, Lapp/flux/phone/Main;->tab:I

    const/16 v2, 0x8

    if-ne v0, v2, :cond_1

    invoke-virtual {p0}, Lapp/flux/phone/Main;->loadClips()V

    .line 866
    :cond_1
    invoke-virtual {p0}, Lapp/flux/phone/Main;->indexClips()V

    .line 867
    invoke-virtual {p0}, Lapp/flux/phone/Main;->load()V

    .line 868
    iget-object v0, p0, Lapp/flux/phone/Main;->pending:Ljava/lang/String;

    if-eqz v0, :cond_2

    iget-boolean v0, p0, Lapp/flux/phone/Main;->searching:Z

    if-eqz v0, :cond_2

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lapp/flux/phone/Main;->searchMode(Z)V

    .line 869
    :cond_2
    iget-object v0, p0, Lapp/flux/phone/Main;->pending:Ljava/lang/String;

    if-eqz v0, :cond_3

    .line 870
    iget-object v0, p0, Lapp/flux/phone/Main;->pending:Ljava/lang/String;

    invoke-virtual {p0, v0}, Lapp/flux/phone/Main;->keypad(Ljava/lang/String;)V

    .line 871
    iput-object v1, p0, Lapp/flux/phone/Main;->pending:Ljava/lang/String;

    .line 873
    :cond_3
    return-void
.end method

.method protected onSaveInstanceState(Landroid/os/Bundle;)V
    .locals 4

    .line 834
    invoke-super {p0, p1}, Lapp/flux/phone/Base;->onSaveInstanceState(Landroid/os/Bundle;)V

    .line 835
    const-string v0, "posterKey"

    iget-object v1, p0, Lapp/flux/phone/Main;->posterKey:Ljava/lang/String;

    invoke-virtual {p1, v0, v1}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 836
    iget-object v0, p0, Lapp/flux/phone/Main;->exportFile:Ljava/io/File;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lapp/flux/phone/Main;->exportFile:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v0

    const-string v1, "audioExport"

    invoke-virtual {p1, v1, v0}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 837
    :cond_0
    iget-object v0, p0, Lapp/flux/phone/Main;->profileSheet:Lapp/flux/phone/Main$Sheet;

    if-eqz v0, :cond_2

    iget-object v0, p0, Lapp/flux/phone/Main;->profileSheet:Lapp/flux/phone/Main$Sheet;

    invoke-virtual {v0}, Lapp/flux/phone/Main$Sheet;->isShowing()Z

    move-result v0

    if-eqz v0, :cond_2

    iget-object v0, p0, Lapp/flux/phone/Main;->fields:[Landroid/widget/EditText;

    if-eqz v0, :cond_2

    .line 838
    iget-object v0, p0, Lapp/flux/phone/Main;->fields:[Landroid/widget/EditText;

    array-length v0, v0

    new-array v1, v0, [Ljava/lang/String;

    .line 839
    const/4 v2, 0x0

    :goto_0
    if-lt v2, v0, :cond_1

    .line 840
    const-string v0, "draft"

    invoke-virtual {p1, v0, v1}, Landroid/os/Bundle;->putStringArray(Ljava/lang/String;[Ljava/lang/String;)V

    goto :goto_1

    .line 839
    :cond_1
    iget-object v3, p0, Lapp/flux/phone/Main;->fields:[Landroid/widget/EditText;

    aget-object v3, v3, v2

    invoke-virtual {v3}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v3

    aput-object v3, v1, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 842
    :cond_2
    :goto_1
    const-string v0, "tab"

    iget v1, p0, Lapp/flux/phone/Main;->tab:I

    invoke-virtual {p1, v0, v1}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 843
    const-string v0, "missed"

    iget-boolean v1, p0, Lapp/flux/phone/Main;->missed:Z

    invoke-virtual {p1, v0, v1}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    .line 844
    return-void
.end method

.method protected onStart()V
    .locals 1

    .line 1993
    invoke-super {p0}, Lapp/flux/phone/Base;->onStart()V

    .line 1994
    new-instance v0, Ljava/util/Random;

    invoke-direct {v0}, Ljava/util/Random;-><init>()V

    invoke-virtual {v0}, Ljava/util/Random;->nextInt()I

    move-result v0

    iput v0, p0, Lapp/flux/phone/Main;->mixSeed:I

    .line 1995
    invoke-virtual {p0}, Lapp/flux/phone/Main;->refresh()V

    .line 1996
    return-void
.end method

.method protected onStop()V
    .locals 3

    .line 5237
    iget-object v0, p0, Lapp/flux/phone/Main;->ai:Lapp/flux/phone/FluxAI;

    invoke-virtual {v0}, Lapp/flux/phone/FluxAI;->close()V

    .line 5238
    iget-object v0, p0, Lapp/flux/phone/Main;->activeTranscript:Lapp/flux/phone/AudioTools$Transcript;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lapp/flux/phone/Main;->activeTranscript:Lapp/flux/phone/AudioTools$Transcript;

    invoke-virtual {v0, v1}, Lapp/flux/phone/AudioTools$Transcript;->finish(Z)V

    .line 5239
    :cond_0
    iget-object v0, p0, Lapp/flux/phone/Main;->prefs:Landroid/content/SharedPreferences;

    const-string v2, "lockAudio"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 5240
    iput-boolean v1, p0, Lapp/flux/phone/Main;->unlocked:Z

    .line 5241
    invoke-virtual {p0}, Lapp/flux/phone/Main;->indexClips()V

    .line 5242
    iget-object v0, p0, Lapp/flux/phone/Main;->clips:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 5243
    iget v0, p0, Lapp/flux/phone/Main;->scan:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lapp/flux/phone/Main;->scan:I

    .line 5244
    iget-object v0, p0, Lapp/flux/phone/Main;->vault:Lapp/flux/phone/Main$Sheet;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lapp/flux/phone/Main;->vault:Lapp/flux/phone/Main$Sheet;

    invoke-virtual {v0}, Lapp/flux/phone/Main$Sheet;->dismiss()V

    .line 5245
    :cond_1
    iget v0, p0, Lapp/flux/phone/Main;->tab:I

    const/16 v1, 0x8

    if-ne v0, v1, :cond_2

    .line 5246
    iget-object v0, p0, Lapp/flux/phone/Main;->query:Landroid/widget/EditText;

    const-string v1, ""

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 5247
    invoke-virtual {p0}, Lapp/flux/phone/Main;->refresh()V

    .line 5250
    :cond_2
    invoke-super {p0}, Lapp/flux/phone/Base;->onStop()V

    .line 5251
    return-void
.end method

.method padDesign()V
    .locals 12

    .line 4473
    new-instance v10, Lapp/flux/phone/Main$Sheet;

    const-string v0, ""

    const/4 v1, 0x1

    const-string v2, "Keypad design"

    invoke-direct {v10, p0, v2, v0, v1}, Lapp/flux/phone/Main$Sheet;-><init>(Lapp/flux/phone/Main;Ljava/lang/String;Ljava/lang/String;Z)V

    .line 4474
    iget-object v0, v10, Lapp/flux/phone/Main$Sheet;->body:Landroid/widget/LinearLayout;

    invoke-virtual {p0}, Lapp/flux/phone/Main;->col()Landroid/widget/LinearLayout;

    move-result-object v1

    const/4 v2, -0x1

    const/4 v3, -0x2

    invoke-virtual {p0, v0, v1, v2, v3}, Lapp/flux/phone/Main;->put(Landroid/widget/LinearLayout;Landroid/view/View;II)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    .line 4475
    const/4 v1, 0x6

    const/16 v2, 0xa

    invoke-virtual {p0, v0, v1, v2}, Lapp/flux/phone/Main;->pad(Landroid/view/View;II)V

    .line 4476
    const-string v1, "preview"

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setTag(Ljava/lang/Object;)V

    .line 4478
    new-instance v11, Lapp/flux/phone/Main$$ExternalSyntheticLambda23;

    invoke-direct {v11, p0, v0}, Lapp/flux/phone/Main$$ExternalSyntheticLambda23;-><init>(Lapp/flux/phone/Main;Landroid/widget/LinearLayout;)V

    .line 4477
    nop

    .line 4482
    invoke-interface {v11}, Ljava/lang/Runnable;->run()V

    .line 4483
    iput-object v11, v10, Lapp/flux/phone/Main$Sheet;->demoUpdate:Ljava/lang/Runnable;

    .line 4484
    const-string v0, "Circular"

    const-string v1, "Rounded tiles"

    const-string v2, "Expressive"

    filled-new-array {v2, v0, v1}, [Ljava/lang/String;

    move-result-object v5

    const-string v2, "Key shape"

    const-string v3, "keyStyle"

    const/4 v4, 0x0

    move-object v0, p0

    move-object v1, v10

    invoke-virtual/range {v0 .. v5}, Lapp/flux/phone/Main;->choice(Lapp/flux/phone/Main$Sheet;Ljava/lang/String;Ljava/lang/String;I[Ljava/lang/String;)V

    .line 4485
    const-string v0, "Left hand"

    const-string v1, "Right hand"

    const-string v2, "Centered"

    filled-new-array {v2, v0, v1}, [Ljava/lang/String;

    move-result-object v5

    const-string v2, "Reach"

    const-string v3, "hand"

    move-object v0, p0

    move-object v1, v10

    invoke-virtual/range {v0 .. v5}, Lapp/flux/phone/Main;->choice(Lapp/flux/phone/Main$Sheet;Ljava/lang/String;Ljava/lang/String;I[Ljava/lang/String;)V

    .line 4486
    nop

    .line 4487
    nop

    .line 4488
    nop

    .line 4489
    nop

    .line 4490
    invoke-virtual {p0}, Lapp/flux/phone/Main;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v0

    iget v0, v0, Landroid/content/res/Configuration;->screenHeightDp:I

    invoke-static {v0}, Lapp/flux/phone/Travel;->keyHeight(I)I

    move-result v4

    .line 4491
    nop

    .line 4492
    nop

    .line 4493
    nop

    .line 4494
    nop

    .line 4495
    nop

    .line 4486
    const-string v2, "Height"

    const-string v3, "keySize"

    const/16 v5, 0x30

    const/16 v6, 0x4c

    const/4 v7, 0x2

    const-string v8, " dp"

    move-object v0, p0

    move-object v9, v11

    invoke-virtual/range {v0 .. v9}, Lapp/flux/phone/Main;->slider(Lapp/flux/phone/Main$Sheet;Ljava/lang/String;Ljava/lang/String;IIIILjava/lang/String;Ljava/lang/Runnable;)V

    .line 4496
    const/4 v7, 0x1

    const-string v8, " dp"

    const-string v2, "Spacing"

    const-string v3, "keyGap"

    const/4 v4, 0x5

    const/4 v5, 0x3

    const/16 v6, 0xc

    invoke-virtual/range {v0 .. v9}, Lapp/flux/phone/Main;->slider(Lapp/flux/phone/Main$Sheet;Ljava/lang/String;Ljava/lang/String;IIIILjava/lang/String;Ljava/lang/Runnable;)V

    .line 4497
    invoke-virtual {v10}, Lapp/flux/phone/Main$Sheet;->show()V

    .line 4498
    return-void
.end method

.method paintMe(Landroid/widget/FrameLayout;ILjava/lang/String;Landroid/graphics/Bitmap;)V
    .locals 3

    .line 68
    invoke-virtual {p1}, Landroid/widget/FrameLayout;->removeAllViews()V

    .line 69
    new-instance v0, Lapp/flux/phone/Monogram;

    const/4 v1, 0x0

    invoke-direct {v0, p0, p3, p2, v1}, Lapp/flux/phone/Monogram;-><init>(Lapp/flux/phone/Base;Ljava/lang/String;II)V

    .line 70
    if-eqz p4, :cond_0

    invoke-virtual {v0, p4}, Lapp/flux/phone/Monogram;->show(Landroid/graphics/Bitmap;)V

    .line 71
    :cond_0
    iget-object p4, p0, Lapp/flux/phone/Main;->me:Landroid/widget/FrameLayout;

    if-ne p1, p4, :cond_sz_other

    const/4 v1, -0x1

    const/4 p2, -0x1

    goto :goto_sz_done

    :cond_sz_other
    int-to-float p2, p2

    invoke-virtual {p0, p2}, Lapp/flux/phone/Main;->d(F)I

    move-result v1

    invoke-virtual {p0, p2}, Lapp/flux/phone/Main;->d(F)I

    move-result p2

    :goto_sz_done
    new-instance p4, Landroid/widget/FrameLayout$LayoutParams;

    const/16 v2, 0x11

    invoke-direct {p4, v1, p2, v2}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    invoke-virtual {p1, v0, p4}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 72
    iget-object p2, p0, Lapp/flux/phone/Main;->me:Landroid/widget/FrameLayout;

    if-ne p1, p2, :cond_2

    invoke-static {p0, p1}, Lapp/flux/phone/UiTweaks;->applyProfileRing(Lapp/flux/phone/Base;Landroid/widget/FrameLayout;)V

    invoke-virtual {p3}, Ljava/lang/String;->isEmpty()Z

    move-result p2

    if-eqz p2, :cond_1

    const-string p2, "My profile"

    goto :goto_0

    :cond_1
    new-instance p2, Ljava/lang/StringBuilder;

    const-string p4, "My profile, "

    invoke-direct {p2, p4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    :goto_0
    invoke-virtual {p1, p2}, Landroid/widget/FrameLayout;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 73
    :cond_2
    return-void
.end method

.method permissions()V
    .locals 8

    .line 882
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 884
    nop

    .line 885
    const-string v1, "android.permission.READ_CONTACTS"

    const-string v2, "android.permission.READ_CALL_LOG"

    const-string v3, "android.permission.CALL_PHONE"

    const-string v4, "android.permission.READ_PHONE_STATE"

    const-string v5, "android.permission.POST_NOTIFICATIONS"

    filled-new-array {v1, v2, v3, v4, v5}, [Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    move v3, v2

    .line 883
    :goto_0
    const/4 v4, 0x5

    if-lt v3, v4, :cond_2

    .line 887
    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_0

    new-array v1, v2, [Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ljava/lang/String;

    const/4 v1, 0x2

    invoke-virtual {p0, v0, v1}, Lapp/flux/phone/Main;->requestPermissions([Ljava/lang/String;I)V

    goto :goto_1

    .line 888
    :cond_0
    const-class v0, Landroid/app/NotificationManager;

    invoke-virtual {p0, v0}, Lapp/flux/phone/Main;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/NotificationManager;

    invoke-virtual {v0}, Landroid/app/NotificationManager;->areNotificationsEnabled()Z

    move-result v0

    if-nez v0, :cond_1

    .line 889
    nop

    .line 890
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.settings.APP_NOTIFICATION_SETTINGS"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 891
    const-string v1, "android.provider.extra.APP_PACKAGE"

    invoke-virtual {p0}, Lapp/flux/phone/Main;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    .line 889
    invoke-virtual {p0, v0}, Lapp/flux/phone/Main;->open(Landroid/content/Intent;)V

    .line 891
    goto :goto_1

    .line 892
    :cond_1
    invoke-virtual {p0}, Lapp/flux/phone/Main;->load()V

    .line 893
    :goto_1
    return-void

    .line 885
    :cond_2
    aget-object v4, v1, v3

    .line 886
    invoke-virtual {p0, v4}, Lapp/flux/phone/Main;->ok(Ljava/lang/String;)Z

    move-result v6

    if-nez v6, :cond_4

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_3

    sget v6, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v7, 0x21

    if-lt v6, v7, :cond_4

    :cond_3
    invoke-virtual {v0, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 883
    :cond_4
    add-int/lit8 v3, v3, 0x1

    goto :goto_0
.end method

.method picked(Landroid/net/Uri;)V
    .locals 3

    .line 248
    iget-object v0, p0, Lapp/flux/phone/Main;->profileSheet:Lapp/flux/phone/Main$Sheet;

    .line 249
    if-nez v0, :cond_0

    return-void

    .line 250
    :cond_0
    sget-object v1, Lapp/flux/phone/Main;->pool:Ljava/util/concurrent/ExecutorService;

    .line 251
    new-instance v2, Lapp/flux/phone/Main$$ExternalSyntheticLambda70;

    invoke-direct {v2, p0, p1, v0}, Lapp/flux/phone/Main$$ExternalSyntheticLambda70;-><init>(Lapp/flux/phone/Main;Landroid/net/Uri;Lapp/flux/phone/Main$Sheet;)V

    .line 250
    invoke-interface {v1, v2}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 268
    return-void
.end method

.method pictureFor(Lapp/flux/phone/Main$P;)Ljava/lang/String;
    .locals 3

    .line 1988
    iget-object v0, p1, Lapp/flux/phone/Main$P;->matchKey:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object p1, p1, Lapp/flux/phone/Main$P;->photo:Ljava/lang/String;

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lapp/flux/phone/Main;->prefs:Landroid/content/SharedPreferences;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "poster."

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p1, Lapp/flux/phone/Main$P;->matchKey:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    iget-object p1, p1, Lapp/flux/phone/Main$P;->photo:Ljava/lang/String;

    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    :goto_0
    return-object p1
.end method

.method playRecording(Ljava/io/File;Lapp/flux/phone/Main$Sheet;)V
    .locals 27

    .line 5463
    move-object/from16 v10, p0

    move-object/from16 v11, p1

    move-object/from16 v12, p2

    invoke-virtual/range {p0 .. p0}, Lapp/flux/phone/Main;->locked()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 5464
    new-instance v0, Lapp/flux/phone/Main$$ExternalSyntheticLambda195;

    invoke-direct {v0, v10, v11, v12}, Lapp/flux/phone/Main$$ExternalSyntheticLambda195;-><init>(Lapp/flux/phone/Main;Ljava/io/File;Lapp/flux/phone/Main$Sheet;)V

    invoke-virtual {v10, v0}, Lapp/flux/phone/Main;->authenticate(Ljava/lang/Runnable;)V

    .line 5465
    return-void

    .line 5467
    :cond_0
    invoke-static {}, Lapp/flux/phone/Line;->main()Landroid/telecom/Call;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 5468
    const-string v0, "Finish the call before playback"

    invoke-virtual {v10, v0}, Lapp/flux/phone/Main;->toast(Ljava/lang/String;)V

    .line 5469
    return-void

    .line 5471
    :cond_1
    new-instance v13, Lapp/flux/phone/Main$Sheet;

    invoke-virtual/range {p0 .. p1}, Lapp/flux/phone/Main;->clipTitle(Ljava/io/File;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual/range {p0 .. p1}, Lapp/flux/phone/Main;->clipDate(Ljava/io/File;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v13, v10, v0, v1}, Lapp/flux/phone/Main$Sheet;-><init>(Lapp/flux/phone/Main;Ljava/lang/String;Ljava/lang/String;)V

    iput-object v13, v10, Lapp/flux/phone/Main;->audioPlayback:Lapp/flux/phone/Main$Sheet;

    .line 5472
    invoke-virtual {v13}, Lapp/flux/phone/Main$Sheet;->getWindow()Landroid/view/Window;

    move-result-object v0

    const/16 v1, 0x2000

    invoke-virtual {v0, v1}, Landroid/view/Window;->addFlags(I)V

    .line 5473
    new-instance v14, Landroid/media/MediaPlayer;

    invoke-direct {v14}, Landroid/media/MediaPlayer;-><init>()V

    .line 5474
    iget-object v0, v13, Lapp/flux/phone/Main$Sheet;->body:Landroid/widget/LinearLayout;

    new-instance v1, Lapp/flux/phone/AudioTools$Wave;

    invoke-direct {v1, v10}, Lapp/flux/phone/AudioTools$Wave;-><init>(Lapp/flux/phone/Main;)V

    const/16 v2, 0x44

    const/4 v15, -0x1

    invoke-virtual {v10, v0, v1, v15, v2}, Lapp/flux/phone/Main;->put(Landroid/widget/LinearLayout;Landroid/view/View;II)Landroid/view/View;

    move-result-object v0

    move-object v6, v0

    check-cast v6, Lapp/flux/phone/AudioTools$Wave;

    .line 5475
    nop

    .line 5476
    new-instance v0, Lapp/flux/phone/Main$$ExternalSyntheticLambda196;

    invoke-direct {v0, v10, v11, v6}, Lapp/flux/phone/Main$$ExternalSyntheticLambda196;-><init>(Lapp/flux/phone/Main;Ljava/io/File;Lapp/flux/phone/AudioTools$Wave;)V

    .line 5475
    invoke-virtual {v6, v0}, Lapp/flux/phone/AudioTools$Wave;->post(Ljava/lang/Runnable;)Z

    .line 5489
    const/4 v7, 0x1

    new-array v9, v7, [F

    const/4 v8, 0x0

    const/high16 v16, 0x3f800000    # 1.0f

    aput v16, v9, v8

    .line 5490
    iget-object v0, v13, Lapp/flux/phone/Main$Sheet;->body:Landroid/widget/LinearLayout;

    new-instance v1, Landroid/widget/SeekBar;

    invoke-direct {v1, v10}, Landroid/widget/SeekBar;-><init>(Landroid/content/Context;)V

    const/16 v2, 0x2c

    invoke-virtual {v10, v0, v1, v15, v2}, Lapp/flux/phone/Main;->put(Landroid/widget/LinearLayout;Landroid/view/View;II)Landroid/view/View;

    move-result-object v0

    move-object v5, v0

    check-cast v5, Landroid/widget/SeekBar;

    .line 5491
    invoke-virtual {v5, v8}, Landroid/widget/SeekBar;->setEnabled(Z)V

    .line 5492
    iget-object v0, v13, Lapp/flux/phone/Main$Sheet;->body:Landroid/widget/LinearLayout;

    const-string v1, "0:00"

    iget v2, v10, Lapp/flux/phone/Main;->DIM:I

    const/16 v4, 0xe

    invoke-virtual {v10, v1, v4, v2}, Lapp/flux/phone/Main;->txt(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v1

    const/16 v2, 0x1e

    invoke-virtual {v10, v0, v1, v15, v2}, Lapp/flux/phone/Main;->put(Landroid/widget/LinearLayout;Landroid/view/View;II)Landroid/view/View;

    move-result-object v0

    move-object v3, v0

    check-cast v3, Landroid/widget/TextView;

    .line 5493
    iget-object v0, v13, Lapp/flux/phone/Main$Sheet;->body:Landroid/widget/LinearLayout;

    const/16 v1, 0x11

    iget v2, v10, Lapp/flux/phone/Main;->BG:I

    const-string v4, "Play"

    invoke-virtual {v10, v4, v1, v2}, Lapp/flux/phone/Main;->txt(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v1

    const/16 v4, 0x36

    invoke-virtual {v10, v0, v1, v15, v4}, Lapp/flux/phone/Main;->put(Landroid/widget/LinearLayout;Landroid/view/View;II)Landroid/view/View;

    move-result-object v0

    move-object v2, v0

    check-cast v2, Landroid/widget/TextView;

    .line 5495
    new-instance v1, Lapp/flux/phone/Main$15;

    move-object v0, v1

    move-object/from16 v18, v1

    move-object/from16 v1, p0

    move-object v15, v2

    move-object v2, v13

    move-object/from16 v20, v3

    move-object v3, v14

    move-object v4, v5

    move-object/from16 v17, v5

    move-object/from16 v5, v20

    invoke-direct/range {v0 .. v5}, Lapp/flux/phone/Main$15;-><init>(Lapp/flux/phone/Main;Lapp/flux/phone/Main$Sheet;Landroid/media/MediaPlayer;Landroid/widget/SeekBar;Landroid/widget/TextView;)V

    .line 5494
    nop

    .line 5511
    nop

    .line 5512
    new-instance v5, Lapp/flux/phone/Main$16;

    move-object v0, v5

    move-object v2, v6

    move-object/from16 v4, v17

    move-object v6, v5

    move-object/from16 v5, v18

    invoke-direct/range {v0 .. v5}, Lapp/flux/phone/Main$16;-><init>(Lapp/flux/phone/Main;Lapp/flux/phone/AudioTools$Wave;Landroid/media/MediaPlayer;Landroid/widget/SeekBar;Ljava/lang/Runnable;)V

    .line 5511
    move-object/from16 v5, v17

    invoke-virtual {v5, v6}, Landroid/widget/SeekBar;->setOnSeekBarChangeListener(Landroid/widget/SeekBar$OnSeekBarChangeListener;)V

    .line 5526
    iget v0, v10, Lapp/flux/phone/Main;->accent:I

    const/16 v1, 0x1c

    invoke-virtual {v10, v15, v0, v1}, Lapp/flux/phone/Main;->bg(Landroid/view/View;II)V

    .line 5527
    new-array v7, v7, [Z

    .line 5528
    nop

    .line 5529
    nop

    .line 5530
    new-instance v6, Lapp/flux/phone/Main$$ExternalSyntheticLambda197;

    move-object v0, v6

    move-object/from16 v1, p0

    move-object v2, v13

    move-object v3, v7

    move-object v4, v14

    move-object v5, v15

    move-object/from16 v22, v14

    move-object v14, v6

    move-object/from16 v6, p1

    move-object/from16 v23, v7

    move-object/from16 v7, v17

    move-object v8, v9

    move-object/from16 v24, v9

    move-object/from16 v9, v18

    invoke-direct/range {v0 .. v9}, Lapp/flux/phone/Main$$ExternalSyntheticLambda197;-><init>(Lapp/flux/phone/Main;Lapp/flux/phone/Main$Sheet;[ZLandroid/media/MediaPlayer;Landroid/widget/TextView;Ljava/io/File;Landroid/widget/SeekBar;[FLjava/lang/Runnable;)V

    .line 5528
    invoke-virtual {v10, v15, v14}, Lapp/flux/phone/Main;->click(Landroid/view/View;Ljava/lang/Runnable;)V

    .line 5558
    iget-object v0, v13, Lapp/flux/phone/Main$Sheet;->body:Landroid/widget/LinearLayout;

    invoke-virtual/range {p0 .. p0}, Lapp/flux/phone/Main;->row()Landroid/widget/LinearLayout;

    move-result-object v1

    const/16 v2, 0x36

    const/4 v3, -0x1

    invoke-virtual {v10, v0, v1, v3, v2}, Lapp/flux/phone/Main;->put(Landroid/widget/LinearLayout;Landroid/view/View;II)Landroid/view/View;

    move-result-object v0

    move-object v8, v0

    check-cast v8, Landroid/widget/LinearLayout;

    .line 5559
    const/4 v9, 0x5

    new-array v14, v9, [F

    fill-array-data v14, :array_0

    const/4 v7, 0x0

    :goto_0
    if-lt v7, v9, :cond_4

    .line 5578
    iget-object v0, v10, Lapp/flux/phone/Main;->prefs:Landroid/content/SharedPreferences;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "marks."

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual/range {p1 .. p1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, ""

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, ","

    invoke-virtual {v0, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    array-length v1, v0

    const/4 v8, 0x0

    :goto_1
    if-lt v8, v1, :cond_2

    .line 5590
    new-instance v0, Lapp/flux/phone/Main$$ExternalSyntheticLambda200;

    invoke-direct {v0, v10, v11}, Lapp/flux/phone/Main$$ExternalSyntheticLambda200;-><init>(Lapp/flux/phone/Main;Ljava/io/File;)V

    const v1, 0xe838

    const-string v2, "Flux AI  \u00b7  Call insights"

    invoke-virtual {v13, v1, v2, v0}, Lapp/flux/phone/Main$Sheet;->item(ILjava/lang/String;Ljava/lang/Runnable;)V

    .line 5591
    invoke-virtual {v10, v13, v11, v12}, Lapp/flux/phone/Main;->toolsForRecording(Lapp/flux/phone/Main$Sheet;Ljava/io/File;Lapp/flux/phone/Main$Sheet;)V

    .line 5592
    nop

    .line 5593
    new-instance v0, Lapp/flux/phone/Main$$ExternalSyntheticLambda201;

    move-object/from16 v6, v17

    move-object/from16 v4, v18

    move-object/from16 v5, v20

    invoke-direct {v0, v6, v4, v5, v15}, Lapp/flux/phone/Main$$ExternalSyntheticLambda201;-><init>(Landroid/widget/SeekBar;Ljava/lang/Runnable;Landroid/widget/TextView;Landroid/widget/TextView;)V

    .line 5592
    move-object/from16 v7, v22

    invoke-virtual {v7, v0}, Landroid/media/MediaPlayer;->setOnCompletionListener(Landroid/media/MediaPlayer$OnCompletionListener;)V

    .line 5600
    nop

    .line 5601
    new-instance v8, Lapp/flux/phone/Main$$ExternalSyntheticLambda202;

    move-object v0, v8

    move-object/from16 v1, p0

    move-object v2, v6

    move-object v3, v4

    move-object v4, v7

    move-object v5, v13

    invoke-direct/range {v0 .. v5}, Lapp/flux/phone/Main$$ExternalSyntheticLambda202;-><init>(Lapp/flux/phone/Main;Landroid/widget/SeekBar;Ljava/lang/Runnable;Landroid/media/MediaPlayer;Lapp/flux/phone/Main$Sheet;)V

    .line 5600
    invoke-virtual {v13, v8}, Lapp/flux/phone/Main$Sheet;->setOnDismissListener(Landroid/content/DialogInterface$OnDismissListener;)V

    .line 5606
    iget-object v0, v13, Lapp/flux/phone/Main$Sheet;->body:Landroid/widget/LinearLayout;

    const/16 v1, 0xa

    invoke-virtual {v10, v0, v1}, Lapp/flux/phone/Main;->gap(Landroid/widget/LinearLayout;I)V

    .line 5607
    nop

    .line 5608
    nop

    .line 5609
    nop

    .line 5610
    new-instance v0, Lapp/flux/phone/Main$$ExternalSyntheticLambda203;

    invoke-direct {v0, v10, v11}, Lapp/flux/phone/Main$$ExternalSyntheticLambda203;-><init>(Lapp/flux/phone/Main;Ljava/io/File;)V

    .line 5607
    const v1, 0xe2c4

    const-string v2, "Export audio"

    invoke-virtual {v13, v1, v2, v0}, Lapp/flux/phone/Main$Sheet;->item(ILjava/lang/String;Ljava/lang/Runnable;)V

    .line 5619
    nop

    .line 5620
    nop

    .line 5621
    nop

    .line 5622
    new-instance v0, Lapp/flux/phone/Main$$ExternalSyntheticLambda204;

    invoke-direct {v0, v10, v11, v12}, Lapp/flux/phone/Main$$ExternalSyntheticLambda204;-><init>(Lapp/flux/phone/Main;Ljava/io/File;Lapp/flux/phone/Main$Sheet;)V

    .line 5619
    const v1, 0xe872

    const-string v2, "Delete recording"

    invoke-virtual {v13, v1, v2, v0}, Lapp/flux/phone/Main$Sheet;->item(ILjava/lang/String;Ljava/lang/Runnable;)V

    .line 5638
    invoke-virtual {v13}, Lapp/flux/phone/Main$Sheet;->show()V

    .line 5639
    return-void

    .line 5578
    :cond_2
    move-object/from16 v6, v17

    move-object/from16 v4, v18

    move-object/from16 v5, v20

    move-object/from16 v7, v22

    aget-object v2, v0, v8

    .line 5579
    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_3

    .line 5580
    invoke-static {v2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v2

    .line 5582
    iget-object v3, v13, Lapp/flux/phone/Main$Sheet;->body:Landroid/widget/LinearLayout;

    new-instance v9, Ljava/lang/StringBuilder;

    const-string v14, "Bookmark   \u00b7   "

    invoke-direct {v9, v14}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    div-int/lit16 v14, v2, 0x3e8

    move-object/from16 v17, v0

    move/from16 v18, v1

    int-to-long v0, v14

    invoke-virtual {v10, v0, v1}, Lapp/flux/phone/Main;->elapsed(J)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v9, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/16 v1, 0x10

    iget v9, v10, Lapp/flux/phone/Main;->accent:I

    invoke-virtual {v10, v0, v1, v9}, Lapp/flux/phone/Main;->left(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v0

    const/16 v1, 0x30

    const/4 v9, -0x1

    invoke-virtual {v10, v3, v0, v9, v1}, Lapp/flux/phone/Main;->put(Landroid/widget/LinearLayout;Landroid/view/View;II)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    .line 5581
    nop

    .line 5583
    nop

    .line 5584
    nop

    .line 5585
    new-instance v1, Lapp/flux/phone/Main$$ExternalSyntheticLambda199;

    move-object/from16 v3, v23

    invoke-direct {v1, v3, v15, v7, v2}, Lapp/flux/phone/Main$$ExternalSyntheticLambda199;-><init>([ZLandroid/widget/TextView;Landroid/media/MediaPlayer;I)V

    .line 5583
    invoke-virtual {v10, v0, v1}, Lapp/flux/phone/Main;->click(Landroid/view/View;Ljava/lang/Runnable;)V

    goto :goto_2

    .line 5579
    :cond_3
    move-object/from16 v17, v0

    move/from16 v18, v1

    move-object/from16 v3, v23

    const/4 v9, -0x1

    .line 5578
    :goto_2
    add-int/lit8 v8, v8, 0x1

    move-object/from16 v23, v3

    move-object/from16 v20, v5

    move-object/from16 v22, v7

    move-object/from16 v0, v17

    move/from16 v1, v18

    move-object/from16 v18, v4

    move-object/from16 v17, v6

    goto/16 :goto_1

    .line 5559
    :cond_4
    move-object/from16 v6, v17

    move-object/from16 v4, v18

    move-object/from16 v5, v20

    move-object/from16 v19, v22

    move-object/from16 v3, v23

    const/16 v20, -0x1

    aget v17, v14, v7

    .line 5560
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-static/range {v17 .. v17}, Ljava/lang/String;->valueOf(F)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v1, "\u00d7"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    cmpl-float v1, v17, v16

    if-nez v1, :cond_5

    iget v2, v10, Lapp/flux/phone/Main;->onAccent:I

    goto :goto_3

    :cond_5
    iget v2, v10, Lapp/flux/phone/Main;->FG:I

    :goto_3
    const/16 v9, 0xe

    invoke-virtual {v10, v0, v9, v2}, Lapp/flux/phone/Main;->txt(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v0

    const/16 v2, 0x28

    const/4 v9, 0x0

    invoke-virtual {v10, v8, v0, v9, v2}, Lapp/flux/phone/Main;->put(Landroid/widget/LinearLayout;Landroid/view/View;II)Landroid/view/View;

    move-result-object v0

    move-object v2, v0

    check-cast v2, Landroid/widget/TextView;

    .line 5561
    if-nez v1, :cond_6

    iget v0, v10, Lapp/flux/phone/Main;->accent:I

    goto :goto_4

    :cond_6
    iget v0, v10, Lapp/flux/phone/Main;->SOFT:I

    :goto_4
    const/16 v1, 0x18

    invoke-virtual {v10, v2, v0, v1}, Lapp/flux/phone/Main;->bg(Landroid/view/View;II)V

    .line 5562
    nop

    .line 5563
    nop

    .line 5564
    new-instance v1, Lapp/flux/phone/Main$$ExternalSyntheticLambda198;

    move-object v0, v1

    move-object v9, v1

    move-object/from16 v1, p0

    move-object/from16 v21, v2

    move-object/from16 v2, v24

    move-object/from16 v22, v3

    move/from16 v3, v17

    move-object/from16 v17, v4

    move-object/from16 v4, v22

    move-object/from16 v23, v5

    move-object/from16 v5, v19

    move-object/from16 v25, v6

    move-object v6, v8

    move/from16 v26, v7

    move-object/from16 v7, v21

    invoke-direct/range {v0 .. v7}, Lapp/flux/phone/Main$$ExternalSyntheticLambda198;-><init>(Lapp/flux/phone/Main;[FF[ZLandroid/media/MediaPlayer;Landroid/widget/LinearLayout;Landroid/widget/TextView;)V

    .line 5562
    move-object/from16 v0, v21

    invoke-virtual {v10, v0, v9}, Lapp/flux/phone/Main;->click(Landroid/view/View;Ljava/lang/Runnable;)V

    .line 5559
    add-int/lit8 v7, v26, 0x1

    move-object/from16 v18, v17

    move-object/from16 v20, v23

    move-object/from16 v17, v25

    const/4 v9, 0x5

    move-object/from16 v23, v22

    move-object/from16 v22, v19

    goto/16 :goto_0

    :array_0
    .array-data 4
        0x3f000000    # 0.5f
        0x3f800000    # 1.0f
        0x3fa00000    # 1.25f
        0x3fc00000    # 1.5f
        0x40000000    # 2.0f
    .end array-data
.end method

.method posterResult(Landroid/net/Uri;)V
    .locals 3

    .line 957
    iget-object v0, p0, Lapp/flux/phone/Main;->posterKey:Ljava/lang/String;

    if-nez v0, :cond_0

    return-void

    .line 959
    :cond_0
    :try_start_0
    invoke-virtual {p0}, Lapp/flux/phone/Main;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {v0, p1, v1}, Landroid/content/ContentResolver;->takePersistableUriPermission(Landroid/net/Uri;I)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 960
    nop

    .line 964
    iget-object v0, p0, Lapp/flux/phone/Main;->posterKey:Ljava/lang/String;

    .line 965
    sget-object v1, Lapp/flux/phone/Main;->pool:Ljava/util/concurrent/ExecutorService;

    .line 966
    new-instance v2, Lapp/flux/phone/Main$$ExternalSyntheticLambda145;

    invoke-direct {v2, p0, p1, v0}, Lapp/flux/phone/Main$$ExternalSyntheticLambda145;-><init>(Lapp/flux/phone/Main;Landroid/net/Uri;Ljava/lang/String;)V

    .line 965
    invoke-interface {v1, v2}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 984
    return-void

    .line 960
    :catch_0
    move-exception p1

    .line 961
    const-string p1, "Choose a photo from device storage"

    invoke-virtual {p0, p1}, Lapp/flux/phone/Main;->toast(Ljava/lang/String;)V

    .line 962
    return-void
.end method

.method preferredSim(Lapp/flux/phone/Main$P;)V
    .locals 6

    .line 3216
    :try_start_0
    const-class v0, Landroid/telecom/TelecomManager;

    invoke-virtual {p0, v0}, Lapp/flux/phone/Main;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/telecom/TelecomManager;

    .line 3215
    nop

    .line 3217
    new-instance v1, Lapp/flux/phone/Main$Sheet;

    const-string v2, "Preferred SIM"

    iget-object v3, p1, Lapp/flux/phone/Main$P;->name:Ljava/lang/String;

    invoke-direct {v1, p0, v2, v3}, Lapp/flux/phone/Main$Sheet;-><init>(Lapp/flux/phone/Main;Ljava/lang/String;Ljava/lang/String;)V

    .line 3218
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "sim."

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p1, p1, Lapp/flux/phone/Main$P;->num:Ljava/lang/String;

    invoke-virtual {p0, p1}, Lapp/flux/phone/Main;->phoneKey(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 3219
    const-string v2, "System default"

    new-instance v3, Lapp/flux/phone/Main$$ExternalSyntheticLambda178;

    invoke-direct {v3, p0, p1}, Lapp/flux/phone/Main$$ExternalSyntheticLambda178;-><init>(Lapp/flux/phone/Main;Ljava/lang/String;)V

    const v4, 0xe5d5

    invoke-virtual {v1, v4, v2, v3}, Lapp/flux/phone/Main$Sheet;->item(ILjava/lang/String;Ljava/lang/Runnable;)V

    .line 3220
    invoke-virtual {v0}, Landroid/telecom/TelecomManager;->getCallCapablePhoneAccounts()Ljava/util/List;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_0
    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-nez v3, :cond_1

    .line 3233
    invoke-virtual {v1}, Lapp/flux/phone/Main$Sheet;->show()V

    .line 3234
    goto :goto_1

    .line 3220
    :cond_1
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/telecom/PhoneAccountHandle;

    .line 3221
    invoke-virtual {v0, v3}, Landroid/telecom/TelecomManager;->getPhoneAccount(Landroid/telecom/PhoneAccountHandle;)Landroid/telecom/PhoneAccount;

    move-result-object v4

    .line 3222
    if-eqz v4, :cond_0

    .line 3223
    const/4 v5, 0x4

    invoke-virtual {v4, v5}, Landroid/telecom/PhoneAccount;->hasCapabilities(I)Z

    move-result v5

    if-eqz v5, :cond_0

    .line 3224
    nop

    .line 3225
    nop

    .line 3226
    invoke-virtual {v4}, Landroid/telecom/PhoneAccount;->getLabel()Ljava/lang/CharSequence;

    move-result-object v4

    invoke-interface {v4}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v4

    .line 3227
    new-instance v5, Lapp/flux/phone/Main$$ExternalSyntheticLambda179;

    invoke-direct {v5, p0, p1, v3}, Lapp/flux/phone/Main$$ExternalSyntheticLambda179;-><init>(Lapp/flux/phone/Main;Ljava/lang/String;Landroid/telecom/PhoneAccountHandle;)V

    .line 3224
    const v3, 0xe0b0

    invoke-virtual {v1, v3, v4, v5}, Lapp/flux/phone/Main$Sheet;->item(ILjava/lang/String;Ljava/lang/Runnable;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 3234
    :catch_0
    move-exception p1

    .line 3235
    const-string p1, "Allow phone access first"

    invoke-virtual {p0, p1}, Lapp/flux/phone/Main;->toast(Ljava/lang/String;)V

    .line 3237
    :goto_1
    return-void
.end method

.method profile()V
    .locals 13

    .line 112
    new-instance v0, Lapp/flux/phone/Main$Sheet;

    const-string v1, "My profile"

    const-string v2, "Saved on this device in Flux Phone"

    invoke-direct {v0, p0, v1, v2}, Lapp/flux/phone/Main$Sheet;-><init>(Lapp/flux/phone/Main;Ljava/lang/String;Ljava/lang/String;)V

    iput-object v0, p0, Lapp/flux/phone/Main;->profileSheet:Lapp/flux/phone/Main$Sheet;

    .line 113
    iget-object v1, p0, Lapp/flux/phone/Main;->savedFace:Landroid/graphics/Bitmap;

    iput-object v1, p0, Lapp/flux/phone/Main;->draftFace:Landroid/graphics/Bitmap;

    .line 114
    const/4 v1, 0x0

    iput-boolean v1, p0, Lapp/flux/phone/Main;->changedPhoto:Z

    .line 115
    iget-object v2, v0, Lapp/flux/phone/Main$Sheet;->body:Landroid/widget/LinearLayout;

    new-instance v3, Landroid/widget/FrameLayout;

    invoke-direct {v3, p0}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    const/16 v4, 0x5a

    invoke-virtual {p0, v2, v3, v4, v4}, Lapp/flux/phone/Main;->put(Landroid/widget/LinearLayout;Landroid/view/View;II)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/FrameLayout;

    iput-object v2, p0, Lapp/flux/phone/Main;->preview:Landroid/widget/FrameLayout;

    .line 116
    iget-object v2, p0, Lapp/flux/phone/Main;->preview:Landroid/widget/FrameLayout;

    iget v3, p0, Lapp/flux/phone/Main;->SOFT:I

    const/16 v4, 0x3c

    invoke-virtual {p0, v2, v3, v4}, Lapp/flux/phone/Main;->bg(Landroid/view/View;II)V

    .line 117
    iget-object v2, p0, Lapp/flux/phone/Main;->preview:Landroid/widget/FrameLayout;

    iget-object v3, p0, Lapp/flux/phone/Main;->prefs:Landroid/content/SharedPreferences;

    const-string v4, "me.name"

    const-string v5, ""

    invoke-interface {v3, v4, v5}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    iget-object v4, p0, Lapp/flux/phone/Main;->draftFace:Landroid/graphics/Bitmap;

    const/16 v6, 0x54

    invoke-virtual {p0, v2, v6, v3, v4}, Lapp/flux/phone/Main;->paintMe(Landroid/widget/FrameLayout;ILjava/lang/String;Landroid/graphics/Bitmap;)V

    .line 119
    new-instance v2, Lapp/flux/phone/Main$$ExternalSyntheticLambda11;

    invoke-direct {v2, p0}, Lapp/flux/phone/Main$$ExternalSyntheticLambda11;-><init>(Lapp/flux/phone/Main;)V

    .line 118
    nop

    .line 130
    iget-object v3, p0, Lapp/flux/phone/Main;->preview:Landroid/widget/FrameLayout;

    const-string v4, "Choose profile photo"

    invoke-virtual {v3, v4}, Landroid/widget/FrameLayout;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 131
    iget-object v3, p0, Lapp/flux/phone/Main;->preview:Landroid/widget/FrameLayout;

    invoke-virtual {p0, v3, v2}, Lapp/flux/phone/Main;->click(Landroid/view/View;Ljava/lang/Runnable;)V

    .line 132
    iget-object v3, v0, Lapp/flux/phone/Main$Sheet;->body:Landroid/widget/LinearLayout;

    const/16 v4, 0xa

    invoke-virtual {p0, v3, v4}, Lapp/flux/phone/Main;->gap(Landroid/widget/LinearLayout;I)V

    .line 133
    iget-object v3, v0, Lapp/flux/phone/Main$Sheet;->body:Landroid/widget/LinearLayout;

    invoke-virtual {p0}, Lapp/flux/phone/Main;->row()Landroid/widget/LinearLayout;

    move-result-object v6

    const/16 v7, 0x2c

    const/4 v8, -0x1

    invoke-virtual {p0, v3, v6, v8, v7}, Lapp/flux/phone/Main;->put(Landroid/widget/LinearLayout;Landroid/view/View;II)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/LinearLayout;

    .line 134
    const v6, 0xe412

    iget v7, p0, Lapp/flux/phone/Main;->SOFT:I

    const-string v9, "Change photo"

    invoke-virtual {p0, v9, v6, v7, v2}, Lapp/flux/phone/Main;->pill(Ljava/lang/String;IILjava/lang/Runnable;)Landroid/widget/LinearLayout;

    move-result-object v2

    invoke-virtual {p0, v3, v2, v1, v8}, Lapp/flux/phone/Main;->put(Landroid/widget/LinearLayout;Landroid/view/View;II)Landroid/view/View;

    .line 135
    const/16 v2, 0x8

    invoke-virtual {p0, v3, v2}, Lapp/flux/phone/Main;->gap(Landroid/widget/LinearLayout;I)V

    .line 136
    nop

    .line 137
    nop

    .line 138
    nop

    .line 139
    nop

    .line 140
    nop

    .line 141
    iget v6, p0, Lapp/flux/phone/Main;->SOFT:I

    .line 142
    new-instance v7, Lapp/flux/phone/Main$$ExternalSyntheticLambda12;

    invoke-direct {v7, p0}, Lapp/flux/phone/Main$$ExternalSyntheticLambda12;-><init>(Lapp/flux/phone/Main;)V

    .line 138
    const-string v9, "Remove"

    invoke-virtual {p0, v9, v1, v6, v7}, Lapp/flux/phone/Main;->pill(Ljava/lang/String;IILjava/lang/Runnable;)Landroid/widget/LinearLayout;

    move-result-object v6

    .line 147
    nop

    .line 148
    nop

    .line 136
    const/16 v7, 0x60

    invoke-virtual {p0, v3, v6, v7, v8}, Lapp/flux/phone/Main;->put(Landroid/widget/LinearLayout;Landroid/view/View;II)Landroid/view/View;

    .line 149
    iget-object v3, p0, Lapp/flux/phone/Main;->keys:[Ljava/lang/String;

    array-length v3, v3

    new-array v3, v3, [Landroid/widget/EditText;

    iput-object v3, p0, Lapp/flux/phone/Main;->fields:[Landroid/widget/EditText;

    .line 150
    move v3, v1

    :goto_0
    iget-object v6, p0, Lapp/flux/phone/Main;->keys:[Ljava/lang/String;

    array-length v6, v6

    const/16 v7, 0x10

    if-lt v3, v6, :cond_0

    .line 174
    iget-object v2, p0, Lapp/flux/phone/Main;->fields:[Landroid/widget/EditText;

    aget-object v2, v2, v1

    .line 175
    new-instance v3, Lapp/flux/phone/Main$1;

    invoke-direct {v3, p0}, Lapp/flux/phone/Main$1;-><init>(Lapp/flux/phone/Main;)V

    .line 174
    invoke-virtual {v2, v3}, Landroid/widget/EditText;->addTextChangedListener(Landroid/text/TextWatcher;)V

    .line 184
    iget-object v2, v0, Lapp/flux/phone/Main$Sheet;->body:Landroid/widget/LinearLayout;

    invoke-virtual {p0, v2, v7}, Lapp/flux/phone/Main;->gap(Landroid/widget/LinearLayout;I)V

    .line 185
    iget-object v2, v0, Lapp/flux/phone/Main$Sheet;->body:Landroid/widget/LinearLayout;

    invoke-virtual {p0}, Lapp/flux/phone/Main;->row()Landroid/widget/LinearLayout;

    move-result-object v3

    const/16 v5, 0x34

    invoke-virtual {p0, v2, v3, v8, v5}, Lapp/flux/phone/Main;->put(Landroid/widget/LinearLayout;Landroid/view/View;II)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/LinearLayout;

    .line 186
    iget v3, p0, Lapp/flux/phone/Main;->SOFT:I

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v5, Lapp/flux/phone/Main$$ExternalSyntheticLambda13;

    invoke-direct {v5, v0}, Lapp/flux/phone/Main$$ExternalSyntheticLambda13;-><init>(Lapp/flux/phone/Main$Sheet;)V

    const-string v6, "Cancel"

    invoke-virtual {p0, v6, v1, v3, v5}, Lapp/flux/phone/Main;->pill(Ljava/lang/String;IILjava/lang/Runnable;)Landroid/widget/LinearLayout;

    move-result-object v3

    invoke-virtual {p0, v2, v3, v1, v8}, Lapp/flux/phone/Main;->put(Landroid/widget/LinearLayout;Landroid/view/View;II)Landroid/view/View;

    .line 187
    invoke-virtual {p0, v2, v4}, Lapp/flux/phone/Main;->gap(Landroid/widget/LinearLayout;I)V

    .line 188
    nop

    .line 189
    nop

    .line 190
    nop

    .line 191
    nop

    .line 192
    nop

    .line 193
    iget v3, p0, Lapp/flux/phone/Main;->accent:I

    .line 194
    new-instance v4, Lapp/flux/phone/Main$$ExternalSyntheticLambda14;

    invoke-direct {v4, p0, v0}, Lapp/flux/phone/Main$$ExternalSyntheticLambda14;-><init>(Lapp/flux/phone/Main;Lapp/flux/phone/Main$Sheet;)V

    .line 190
    const-string v5, "Save"

    const v6, 0xe5ca

    invoke-virtual {p0, v5, v6, v3, v4}, Lapp/flux/phone/Main;->pill(Ljava/lang/String;IILjava/lang/Runnable;)Landroid/widget/LinearLayout;

    move-result-object v3

    .line 226
    nop

    .line 227
    nop

    .line 188
    invoke-virtual {p0, v2, v3, v1, v8}, Lapp/flux/phone/Main;->put(Landroid/widget/LinearLayout;Landroid/view/View;II)Landroid/view/View;

    .line 228
    invoke-virtual {v0}, Lapp/flux/phone/Main$Sheet;->getWindow()Landroid/view/Window;

    move-result-object v1

    .line 230
    nop

    .line 229
    const/16 v2, 0x13

    invoke-virtual {v1, v2}, Landroid/view/Window;->setSoftInputMode(I)V

    .line 232
    invoke-virtual {v0}, Lapp/flux/phone/Main$Sheet;->show()V

    .line 233
    nop

    .line 234
    new-instance v1, Lapp/flux/phone/Main$$ExternalSyntheticLambda15;

    invoke-direct {v1, p0, v0}, Lapp/flux/phone/Main$$ExternalSyntheticLambda15;-><init>(Lapp/flux/phone/Main;Lapp/flux/phone/Main$Sheet;)V

    .line 233
    invoke-virtual {v0, v1}, Lapp/flux/phone/Main$Sheet;->setOnDismissListener(Landroid/content/DialogInterface$OnDismissListener;)V

    .line 242
    return-void

    .line 151
    :cond_0
    iget-object v6, v0, Lapp/flux/phone/Main$Sheet;->body:Landroid/widget/LinearLayout;

    invoke-virtual {p0, v6, v4}, Lapp/flux/phone/Main;->gap(Landroid/widget/LinearLayout;I)V

    .line 152
    iget-object v6, v0, Lapp/flux/phone/Main$Sheet;->body:Landroid/widget/LinearLayout;

    iget-object v9, p0, Lapp/flux/phone/Main;->labels:[Ljava/lang/String;

    aget-object v9, v9, v3

    const/16 v10, 0xd

    iget v11, p0, Lapp/flux/phone/Main;->DIM:I

    invoke-virtual {p0, v9, v10, v11}, Lapp/flux/phone/Main;->left(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v9

    const/16 v10, 0x16

    invoke-virtual {p0, v6, v9, v8, v10}, Lapp/flux/phone/Main;->put(Landroid/widget/LinearLayout;Landroid/view/View;II)Landroid/view/View;

    move-result-object v6

    check-cast v6, Landroid/widget/TextView;

    .line 153
    invoke-virtual {p0, v6, v2, v1}, Lapp/flux/phone/Main;->pad(Landroid/view/View;II)V

    .line 154
    iget-object v6, p0, Lapp/flux/phone/Main;->fields:[Landroid/widget/EditText;

    iget-object v9, v0, Lapp/flux/phone/Main$Sheet;->body:Landroid/widget/LinearLayout;

    new-instance v10, Landroid/widget/EditText;

    invoke-direct {v10, p0}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    const/4 v11, 0x5

    if-ne v3, v11, :cond_1

    const/16 v12, 0x4c

    goto :goto_1

    :cond_1
    const/16 v12, 0x32

    :goto_1
    invoke-virtual {p0, v9, v10, v8, v12}, Lapp/flux/phone/Main;->put(Landroid/widget/LinearLayout;Landroid/view/View;II)Landroid/view/View;

    move-result-object v9

    check-cast v9, Landroid/widget/EditText;

    aput-object v9, v6, v3

    .line 155
    iget v6, p0, Lapp/flux/phone/Main;->SOFT:I

    invoke-virtual {p0, v9, v6, v7}, Lapp/flux/phone/Main;->bg(Landroid/view/View;II)V

    .line 156
    const/16 v6, 0xf

    const/4 v7, 0x6

    invoke-virtual {p0, v9, v6, v7}, Lapp/flux/phone/Main;->pad(Landroid/view/View;II)V

    .line 157
    iget v6, p0, Lapp/flux/phone/Main;->FG:I

    invoke-virtual {v9, v6}, Landroid/widget/EditText;->setTextColor(I)V

    .line 158
    iget-object v6, p0, Lapp/flux/phone/Main;->regular:Landroid/graphics/Typeface;

    invoke-virtual {v9, v6}, Landroid/widget/EditText;->setTypeface(Landroid/graphics/Typeface;)V

    .line 159
    const/high16 v6, 0x41800000    # 16.0f

    invoke-virtual {v9, v6}, Landroid/widget/EditText;->setTextSize(F)V

    .line 160
    const/4 v6, 0x1

    if-eq v3, v11, :cond_2

    move v10, v6

    goto :goto_2

    :cond_2
    move v10, v1

    :goto_2
    invoke-virtual {v9, v10}, Landroid/widget/EditText;->setSingleLine(Z)V

    .line 161
    nop

    .line 162
    if-ne v3, v6, :cond_3

    .line 163
    const/4 v6, 0x3

    goto :goto_3

    .line 164
    :cond_3
    const/4 v6, 0x2

    if-ne v3, v6, :cond_4

    .line 165
    const/16 v6, 0x21

    goto :goto_3

    .line 166
    :cond_4
    if-ne v3, v11, :cond_5

    .line 167
    const v6, 0x20001

    goto :goto_3

    .line 168
    :cond_5
    const/16 v6, 0x2001

    .line 161
    :goto_3
    invoke-virtual {v9, v6}, Landroid/widget/EditText;->setInputType(I)V

    .line 169
    iget-object v6, p0, Lapp/flux/phone/Main;->labels:[Ljava/lang/String;

    aget-object v6, v6, v3

    invoke-virtual {v9, v6}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    .line 170
    const v6, -0x5a5651

    invoke-virtual {v9, v6}, Landroid/widget/EditText;->setHintTextColor(I)V

    .line 171
    iget-object v6, p0, Lapp/flux/phone/Main;->prefs:Landroid/content/SharedPreferences;

    new-instance v10, Ljava/lang/StringBuilder;

    const-string v12, "me."

    invoke-direct {v10, v12}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v12, p0, Lapp/flux/phone/Main;->keys:[Ljava/lang/String;

    aget-object v12, v12, v3

    invoke-virtual {v10, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-interface {v6, v10, v5}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v9, v6}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 172
    if-ne v3, v11, :cond_6

    move v11, v7

    :cond_6
    invoke-virtual {v9, v11}, Landroid/widget/EditText;->setImeOptions(I)V

    .line 150
    add-int/lit8 v3, v3, 0x1

    goto/16 :goto_0
.end method

.method readMe()V
    .locals 2

    .line 80
    invoke-virtual {p0}, Lapp/flux/phone/Main;->updateMe()V

    .line 81
    sget-object v0, Lapp/flux/phone/Main;->pool:Ljava/util/concurrent/ExecutorService;

    .line 82
    new-instance v1, Lapp/flux/phone/Main$$ExternalSyntheticLambda18;

    invoke-direct {v1, p0}, Lapp/flux/phone/Main$$ExternalSyntheticLambda18;-><init>(Lapp/flux/phone/Main;)V

    .line 81
    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 109
    return-void
.end method

.method recordings()V
    .locals 9

    .line 5364
    invoke-virtual {p0}, Lapp/flux/phone/Main;->locked()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 5365
    new-instance v0, Lapp/flux/phone/Main$$ExternalSyntheticLambda74;

    invoke-direct {v0, p0}, Lapp/flux/phone/Main$$ExternalSyntheticLambda74;-><init>(Lapp/flux/phone/Main;)V

    invoke-virtual {p0, v0}, Lapp/flux/phone/Main;->authenticate(Ljava/lang/Runnable;)V

    .line 5366
    return-void

    .line 5368
    :cond_0
    invoke-virtual {p0}, Lapp/flux/phone/Main;->cleanAudio()V

    .line 5369
    new-instance v0, Lapp/flux/phone/Main$Sheet;

    const-string v1, "Call recordings"

    const-string v2, ""

    const/4 v3, 0x1

    invoke-direct {v0, p0, v1, v2, v3}, Lapp/flux/phone/Main$Sheet;-><init>(Lapp/flux/phone/Main;Ljava/lang/String;Ljava/lang/String;Z)V

    iput-object v0, p0, Lapp/flux/phone/Main;->vault:Lapp/flux/phone/Main$Sheet;

    .line 5370
    invoke-virtual {v0}, Lapp/flux/phone/Main$Sheet;->getWindow()Landroid/view/Window;

    move-result-object v1

    const/16 v2, 0x2000

    invoke-virtual {v1, v2}, Landroid/view/Window;->addFlags(I)V

    .line 5371
    nop

    .line 5372
    nop

    .line 5373
    iget-object v1, p0, Lapp/flux/phone/Main;->prefs:Landroid/content/SharedPreferences;

    const-string v2, "lockAudio"

    const/4 v7, 0x0

    invoke-interface {v1, v2, v7}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    if-eqz v1, :cond_1

    const-string v1, "Disable recording lock"

    goto :goto_0

    :cond_1
    const-string v1, "Lock recordings"

    .line 5374
    :goto_0
    new-instance v2, Lapp/flux/phone/Main$$ExternalSyntheticLambda180;

    invoke-direct {v2, p0, v0}, Lapp/flux/phone/Main$$ExternalSyntheticLambda180;-><init>(Lapp/flux/phone/Main;Lapp/flux/phone/Main$Sheet;)V

    .line 5371
    const v3, 0xe897

    invoke-virtual {v0, v3, v1, v2}, Lapp/flux/phone/Main$Sheet;->item(ILjava/lang/String;Ljava/lang/Runnable;)V

    .line 5384
    nop

    .line 5385
    nop

    .line 5386
    nop

    .line 5387
    nop

    .line 5388
    nop

    .line 5389
    nop

    .line 5390
    nop

    .line 5391
    const-string v1, "Other voice only"

    const-string v2, "Both voices"

    const-string v3, "My voice only"

    filled-new-array {v2, v3, v1}, [Ljava/lang/String;

    move-result-object v6

    .line 5384
    const-string v3, "Recording source"

    const-string v4, "captureSource"

    const/4 v5, 0x0

    move-object v1, p0

    move-object v2, v0

    invoke-virtual/range {v1 .. v6}, Lapp/flux/phone/Main;->choice(Lapp/flux/phone/Main$Sheet;Ljava/lang/String;Ljava/lang/String;I[Ljava/lang/String;)V

    .line 5392
    nop

    .line 5393
    nop

    .line 5394
    nop

    .line 5395
    nop

    .line 5396
    nop

    .line 5397
    nop

    .line 5398
    nop

    .line 5399
    const-string v1, "High \u00b7 96 kbps"

    const-string v2, "Standard \u00b7 64 kbps"

    const-string v3, "Compact \u00b7 32 kbps"

    filled-new-array {v2, v3, v1}, [Ljava/lang/String;

    move-result-object v6

    .line 5392
    const-string v3, "Audio quality"

    const-string v4, "quality"

    move-object v1, p0

    move-object v2, v0

    invoke-virtual/range {v1 .. v6}, Lapp/flux/phone/Main;->choice(Lapp/flux/phone/Main$Sheet;Ljava/lang/String;Ljava/lang/String;I[Ljava/lang/String;)V

    .line 5400
    nop

    .line 5401
    nop

    .line 5402
    nop

    .line 5400
    const-string v1, "Alternative sources and sample rates depend on your ROM. Check System diagnostics after a test call."

    invoke-virtual {p0, v0, v1}, Lapp/flux/phone/Main;->description(Lapp/flux/phone/Main$Sheet;Ljava/lang/String;)V

    .line 5404
    const-string v1, "Automatic recording"

    const v2, 0xe061

    const-string v3, "autoCapture"

    invoke-virtual {v0, v3, v1, v2}, Lapp/flux/phone/Main$Sheet;->toggle(Ljava/lang/String;Ljava/lang/String;I)V

    .line 5405
    nop

    .line 5406
    nop

    .line 5407
    nop

    .line 5405
    const-string v1, "Only for numbers with confirmed consent in Contact details \u2192 Caller layout. Unlock and open the call screen to record."

    invoke-virtual {p0, v0, v1}, Lapp/flux/phone/Main;->description(Lapp/flux/phone/Main$Sheet;Ljava/lang/String;)V

    .line 5409
    const-string v1, "Group by caller"

    const v2, 0xe7fd

    const-string v3, "folder"

    invoke-virtual {v0, v3, v1, v2}, Lapp/flux/phone/Main$Sheet;->toggle(Ljava/lang/String;Ljava/lang/String;I)V

    .line 5410
    nop

    .line 5411
    nop

    .line 5412
    nop

    .line 5413
    nop

    .line 5414
    nop

    .line 5415
    nop

    .line 5416
    nop

    .line 5417
    nop

    .line 5418
    const-string v1, "After 90 days"

    const-string v2, "Keep all"

    const-string v3, "After 7 days"

    const-string v4, "After 30 days"

    filled-new-array {v2, v3, v4, v1}, [Ljava/lang/String;

    move-result-object v6

    .line 5410
    const-string v3, "Remove unpinned recordings"

    const-string v4, "retention"

    move-object v1, p0

    move-object v2, v0

    invoke-virtual/range {v1 .. v6}, Lapp/flux/phone/Main;->choice(Lapp/flux/phone/Main$Sheet;Ljava/lang/String;Ljava/lang/String;I[Ljava/lang/String;)V

    .line 5419
    const-string v1, "Cleanup runs when you open the library. Pinned recordings are kept."

    invoke-virtual {p0, v0, v1}, Lapp/flux/phone/Main;->description(Lapp/flux/phone/Main$Sheet;Ljava/lang/String;)V

    .line 5420
    new-instance v1, Lapp/flux/phone/Main$$ExternalSyntheticLambda176;

    invoke-direct {v1, p0}, Lapp/flux/phone/Main$$ExternalSyntheticLambda176;-><init>(Lapp/flux/phone/Main;)V

    const v2, 0xe1b8

    const-string v3, "System diagnostics"

    invoke-virtual {v0, v2, v3, v1}, Lapp/flux/phone/Main$Sheet;->item(ILjava/lang/String;Ljava/lang/Runnable;)V

    .line 5421
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x21

    if-lt v1, v2, :cond_2

    .line 5422
    new-instance v1, Lapp/flux/phone/FluxAI$$ExternalSyntheticLambda9;

    invoke-direct {v1, p0}, Lapp/flux/phone/FluxAI$$ExternalSyntheticLambda9;-><init>(Lapp/flux/phone/Main;)V

    const v2, 0xe2c4

    const-string v3, "Offline speech models"

    invoke-virtual {v0, v2, v3, v1}, Lapp/flux/phone/Main$Sheet;->item(ILjava/lang/String;Ljava/lang/Runnable;)V

    .line 5423
    :cond_2
    const-string v1, "android.permission.CAPTURE_AUDIO_OUTPUT"

    invoke-virtual {p0, v1}, Lapp/flux/phone/Main;->ok(Ljava/lang/String;)Z

    move-result v1

    .line 5425
    nop

    .line 5426
    iget-object v2, v0, Lapp/flux/phone/Main$Sheet;->body:Landroid/widget/LinearLayout;

    .line 5427
    nop

    .line 5428
    if-eqz v1, :cond_3

    .line 5429
    const-string v1, "Call audio permission granted. Device support still depends on your ROM."

    goto :goto_1

    .line 5430
    :cond_3
    const-string v1, "Call audio permission unavailable. A privileged installation is required to record both sides."

    .line 5432
    :goto_1
    nop

    .line 5433
    iget v3, p0, Lapp/flux/phone/Main;->FG:I

    .line 5427
    const/16 v4, 0x10

    invoke-virtual {p0, v1, v4, v3}, Lapp/flux/phone/Main;->left(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v1

    .line 5434
    nop

    .line 5435
    nop

    .line 5425
    const/4 v3, -0x1

    const/4 v5, -0x2

    invoke-virtual {p0, v2, v1, v3, v5}, Lapp/flux/phone/Main;->put(Landroid/widget/LinearLayout;Landroid/view/View;II)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    .line 5424
    nop

    .line 5436
    invoke-virtual {v1, v7}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 5437
    const/16 v2, 0x12

    invoke-virtual {p0, v1, v4, v2}, Lapp/flux/phone/Main;->pad(Landroid/view/View;II)V

    .line 5438
    iget v2, p0, Lapp/flux/phone/Main;->CARD:I

    const/16 v6, 0x16

    invoke-virtual {p0, v1, v2, v6}, Lapp/flux/phone/Main;->bg(Landroid/view/View;II)V

    .line 5440
    nop

    .line 5441
    iget-object v1, v0, Lapp/flux/phone/Main$Sheet;->body:Landroid/widget/LinearLayout;

    .line 5442
    nop

    .line 5443
    nop

    .line 5445
    nop

    .line 5446
    iget v2, p0, Lapp/flux/phone/Main;->DIM:I

    .line 5442
    const-string v6, "During a connected call, open More and tap Record call. Get consent first. Leaving the call screen stops recording."

    const/16 v8, 0xe

    invoke-virtual {p0, v6, v8, v2}, Lapp/flux/phone/Main;->left(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v2

    .line 5447
    nop

    .line 5448
    nop

    .line 5440
    invoke-virtual {p0, v1, v2, v3, v5}, Lapp/flux/phone/Main;->put(Landroid/widget/LinearLayout;Landroid/view/View;II)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    .line 5439
    nop

    .line 5449
    invoke-virtual {v1, v7}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 5450
    const/16 v2, 0x8

    invoke-virtual {p0, v1, v2, v4}, Lapp/flux/phone/Main;->pad(Landroid/view/View;II)V

    .line 5451
    invoke-static {p0}, Lapp/flux/phone/Recorder;->library(Landroid/content/Context;)Ljava/io/File;

    move-result-object v1

    new-instance v2, Lapp/flux/phone/Main$$ExternalSyntheticLambda181;

    invoke-direct {v2}, Lapp/flux/phone/Main$$ExternalSyntheticLambda181;-><init>()V

    invoke-virtual {v1, v2}, Ljava/io/File;->listFiles(Ljava/io/FilenameFilter;)[Ljava/io/File;

    move-result-object v1

    .line 5452
    if-eqz v1, :cond_6

    array-length v2, v1

    if-nez v2, :cond_4

    goto :goto_3

    .line 5454
    :cond_4
    invoke-static {}, Ljava/util/Collections;->reverseOrder()Ljava/util/Comparator;

    move-result-object v2

    invoke-static {v1, v2}, Ljava/util/Arrays;->sort([Ljava/lang/Object;Ljava/util/Comparator;)V

    .line 5455
    array-length v2, v1

    :goto_2
    if-lt v7, v2, :cond_5

    goto :goto_4

    :cond_5
    aget-object v3, v1, v7

    .line 5456
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-virtual {p0, v3}, Lapp/flux/phone/Main;->clipTitle(Ljava/io/File;)Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v5, " \u00b7 "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {p0, v3}, Lapp/flux/phone/Main;->clipDate(Ljava/io/File;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    new-instance v5, Lapp/flux/phone/Main$$ExternalSyntheticLambda182;

    invoke-direct {v5, p0, v3, v0}, Lapp/flux/phone/Main$$ExternalSyntheticLambda182;-><init>(Lapp/flux/phone/Main;Ljava/io/File;Lapp/flux/phone/Main$Sheet;)V

    const v3, 0xe037

    invoke-virtual {v0, v3, v4, v5}, Lapp/flux/phone/Main$Sheet;->item(ILjava/lang/String;Ljava/lang/Runnable;)V

    .line 5455
    add-int/lit8 v7, v7, 0x1

    goto :goto_2

    .line 5452
    :cond_6
    :goto_3
    iget-object v1, v0, Lapp/flux/phone/Main$Sheet;->body:Landroid/widget/LinearLayout;

    const-string v2, "No recordings yet"

    iget v5, p0, Lapp/flux/phone/Main;->DIM:I

    invoke-virtual {p0, v2, v4, v5}, Lapp/flux/phone/Main;->txt(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v2

    const/16 v4, 0x48

    invoke-virtual {p0, v1, v2, v3, v4}, Lapp/flux/phone/Main;->put(Landroid/widget/LinearLayout;Landroid/view/View;II)Landroid/view/View;

    .line 5459
    :goto_4
    invoke-virtual {v0}, Lapp/flux/phone/Main$Sheet;->show()V

    .line 5460
    return-void
.end method

.method recordingsFor(Lapp/flux/phone/Main$P;)V
    .locals 6

    .line 5294
    invoke-virtual {p0}, Lapp/flux/phone/Main;->locked()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 5295
    new-instance v0, Lapp/flux/phone/Main$$ExternalSyntheticLambda152;

    invoke-direct {v0, p0, p1}, Lapp/flux/phone/Main$$ExternalSyntheticLambda152;-><init>(Lapp/flux/phone/Main;Lapp/flux/phone/Main$P;)V

    invoke-virtual {p0, v0}, Lapp/flux/phone/Main;->authenticate(Ljava/lang/Runnable;)V

    .line 5296
    return-void

    .line 5298
    :cond_0
    new-instance v0, Lapp/flux/phone/Main$Sheet;

    const-string v1, "Recordings"

    iget-object v2, p1, Lapp/flux/phone/Main$P;->name:Ljava/lang/String;

    invoke-direct {v0, p0, v1, v2}, Lapp/flux/phone/Main$Sheet;-><init>(Lapp/flux/phone/Main;Ljava/lang/String;Ljava/lang/String;)V

    iput-object v0, p0, Lapp/flux/phone/Main;->vault:Lapp/flux/phone/Main$Sheet;

    .line 5299
    invoke-virtual {v0}, Lapp/flux/phone/Main$Sheet;->getWindow()Landroid/view/Window;

    move-result-object v1

    const/16 v2, 0x2000

    invoke-virtual {v1, v2}, Landroid/view/Window;->addFlags(I)V

    .line 5301
    invoke-static {p0}, Lapp/flux/phone/Recorder;->library(Landroid/content/Context;)Ljava/io/File;

    move-result-object v1

    .line 5303
    new-instance v2, Lapp/flux/phone/Main$$ExternalSyntheticLambda153;

    invoke-direct {v2, p0, p1}, Lapp/flux/phone/Main$$ExternalSyntheticLambda153;-><init>(Lapp/flux/phone/Main;Lapp/flux/phone/Main$P;)V

    .line 5302
    invoke-virtual {v1, v2}, Ljava/io/File;->listFiles(Ljava/io/FilenameFilter;)[Ljava/io/File;

    move-result-object p1

    .line 5300
    nop

    .line 5306
    if-eqz p1, :cond_2

    .line 5307
    invoke-static {}, Ljava/util/Collections;->reverseOrder()Ljava/util/Comparator;

    move-result-object v1

    invoke-static {p1, v1}, Ljava/util/Arrays;->sort([Ljava/lang/Object;Ljava/util/Comparator;)V

    .line 5308
    array-length v1, p1

    const/4 v2, 0x0

    :goto_0
    if-lt v2, v1, :cond_1

    goto :goto_1

    :cond_1
    aget-object v3, p1, v2

    invoke-virtual {p0, v3}, Lapp/flux/phone/Main;->clipDate(Ljava/io/File;)Ljava/lang/String;

    move-result-object v4

    new-instance v5, Lapp/flux/phone/Main$$ExternalSyntheticLambda154;

    invoke-direct {v5, p0, v3}, Lapp/flux/phone/Main$$ExternalSyntheticLambda154;-><init>(Lapp/flux/phone/Main;Ljava/io/File;)V

    const v3, 0xe037

    invoke-virtual {v0, v3, v4, v5}, Lapp/flux/phone/Main$Sheet;->item(ILjava/lang/String;Ljava/lang/Runnable;)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 5310
    :cond_2
    :goto_1
    invoke-virtual {v0}, Lapp/flux/phone/Main$Sheet;->show()V

    .line 5311
    return-void
.end method

.method refresh()V
    .locals 19

    .line 1999
    move-object/from16 v0, p0

    invoke-static {v0}, Lapp/flux/phone/PhoneUi;->menuActive(Lapp/flux/phone/Main;)Z
    move-result v1
    if-eqz v1, :phone_content
    return-void

    :phone_content

    iget-object v1, v0, Lapp/flux/phone/Main;->expanded:Lapp/flux/phone/Main$P;

    const/4 v2, 0x0

    if-eqz v1, :cond_0

    iget-object v1, v0, Lapp/flux/phone/Main;->history:Ljava/util/List;

    iget-object v3, v0, Lapp/flux/phone/Main;->expanded:Lapp/flux/phone/Main$P;

    invoke-interface {v1, v3}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_0

    iput-object v2, v0, Lapp/flux/phone/Main;->expanded:Lapp/flux/phone/Main$P;

    .line 2000
    :cond_0
    iget-object v1, v0, Lapp/flux/phone/Main;->query:Landroid/widget/EditText;

    invoke-virtual {v1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v1

    .line 2001
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    iput-object v3, v0, Lapp/flux/phone/Main;->shown:Ljava/util/List;

    .line 2002
    iget-object v3, v0, Lapp/flux/phone/Main;->top:Landroid/widget/LinearLayout;

    invoke-virtual {v3}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v4

    if-lez v4, :cond_top_empty

    invoke-virtual {v3}, Landroid/widget/LinearLayout;->removeAllViews()V

    :cond_top_empty

    .line 2003
    iget-object v3, v0, Lapp/flux/phone/Main;->root:Landroid/widget/LinearLayout;

    const-string v4, "add"

    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;

    move-result-object v3

    iget v4, v0, Lapp/flux/phone/Main;->tab:I

    const/4 v5, 0x2

    const/16 v6, 0x8

    const/4 v7, 0x0

    if-ne v4, v5, :cond_1

    move v4, v7

    goto :goto_0

    :cond_1
    move v4, v6

    :goto_0
    invoke-virtual {v3, v4}, Landroid/view/View;->setVisibility(I)V

    .line 2004
    iget-object v3, v0, Lapp/flux/phone/Main;->floatRow:Landroid/widget/LinearLayout;

    iget-boolean v4, v0, Lapp/flux/phone/Main;->searching:Z

    if-nez v4, :cond_3

    iget v4, v0, Lapp/flux/phone/Main;->tab:I

    if-ne v4, v6, :cond_2

    goto :goto_1

    :cond_2
    move v4, v7

    goto :goto_2

    :cond_3
    :goto_1
    move v4, v6

    :goto_2
    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 2005
    iget v3, v0, Lapp/flux/phone/Main;->tab:I

    const/16 v4, 0x2000

    if-ne v3, v6, :cond_4

    iget-object v3, v0, Lapp/flux/phone/Main;->prefs:Landroid/content/SharedPreferences;

    const-string v8, "lockAudio"

    invoke-interface {v3, v8, v7}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v3

    if-eqz v3, :cond_4

    .line 2006
    invoke-virtual/range {p0 .. p0}, Lapp/flux/phone/Main;->getWindow()Landroid/view/Window;

    move-result-object v3

    invoke-virtual {v3, v4}, Landroid/view/Window;->addFlags(I)V

    goto :goto_3

    .line 2007
    :cond_4
    invoke-virtual/range {p0 .. p0}, Lapp/flux/phone/Main;->getWindow()Landroid/view/Window;

    move-result-object v3

    invoke-virtual {v3, v4}, Landroid/view/Window;->clearFlags(I)V

    .line 2008
    :goto_3
    iget v3, v0, Lapp/flux/phone/Main;->tab:I

    if-ne v3, v6, :cond_5

    const-string v3, "Search recordings"

    goto :goto_4

    :cond_5
    const-string v3, "Search contacts"

    .line 2009
    :goto_4
    iget-object v4, v0, Lapp/flux/phone/Main;->query:Landroid/widget/EditText;

    invoke-virtual {v4}, Landroid/widget/EditText;->getHint()Ljava/lang/CharSequence;

    move-result-object v4

    invoke-static {v4, v3}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_6

    iget-object v4, v0, Lapp/flux/phone/Main;->query:Landroid/widget/EditText;

    invoke-virtual {v4, v3}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    .line 2010
    :cond_6
    iget v3, v0, Lapp/flux/phone/Main;->tab:I

    const-string v8, ""

    const/16 v9, 0xc

    const/16 v10, 0x1e

    const/16 v11, 0xe

    const/16 v12, 0x18

    const-string v14, " "

    const/4 v15, -0x2

    const/4 v2, 0x1

    const/4 v4, -0x1

    if-ne v3, v6, :cond_b

    .line 2011
    iget-object v3, v0, Lapp/flux/phone/Main;->top:Landroid/widget/LinearLayout;

    invoke-virtual/range {p0 .. p0}, Lapp/flux/phone/Main;->row()Landroid/widget/LinearLayout;

    move-result-object v5

    const/16 v6, 0x38

    invoke-virtual {v0, v3, v5, v4, v6}, Lapp/flux/phone/Main;->put(Landroid/widget/LinearLayout;Landroid/view/View;II)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/LinearLayout;

    .line 2012
    const-string v5, "Recordings"

    iget v6, v0, Lapp/flux/phone/Main;->FG:I

    invoke-virtual {v0, v5, v12, v6}, Lapp/flux/phone/Main;->left(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v5

    invoke-virtual {v0, v3, v5, v7, v4}, Lapp/flux/phone/Main;->put(Landroid/widget/LinearLayout;Landroid/view/View;II)Landroid/view/View;

    .line 2013
    iget-object v5, v0, Lapp/flux/phone/Main;->clips:Ljava/util/List;

    invoke-interface {v5}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :goto_5
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-nez v5, :cond_7

    .line 2026
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v6, v0, Lapp/flux/phone/Main;->shown:Ljava/util/List;

    invoke-interface {v6}, Ljava/util/List;->size()I

    move-result v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    iget v6, v0, Lapp/flux/phone/Main;->accent:I

    invoke-virtual {v0, v5, v11, v6}, Lapp/flux/phone/Main;->txt(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v5

    invoke-virtual {v0, v3, v5, v15, v10}, Lapp/flux/phone/Main;->put(Landroid/widget/LinearLayout;Landroid/view/View;II)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/TextView;

    .line 2027
    invoke-virtual {v0, v3, v9, v7}, Lapp/flux/phone/Main;->pad(Landroid/view/View;II)V

    .line 2028
    iget v5, v0, Lapp/flux/phone/Main;->CARD:I

    const/16 v6, 0x12

    invoke-virtual {v0, v3, v5, v6}, Lapp/flux/phone/Main;->bg(Landroid/view/View;II)V

    .line 2029
    goto/16 :goto_14

    .line 2013
    :cond_7
    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lapp/flux/phone/Main$P;

    .line 2014
    invoke-virtual/range {p0 .. p0}, Lapp/flux/phone/Main;->locked()Z

    move-result v16

    if-nez v16, :cond_a

    .line 2015
    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v16

    if-nez v16, :cond_8

    .line 2016
    iget-object v12, v5, Lapp/flux/phone/Main$P;->matchKey:Ljava/lang/String;

    invoke-static {v12, v1}, Lapp/flux/phone/Insights;->containsTerms(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v12

    if-nez v12, :cond_8

    .line 2017
    new-instance v12, Ljava/lang/StringBuilder;

    iget-object v10, v5, Lapp/flux/phone/Main$P;->name:Ljava/lang/String;

    invoke-static {v10}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v10

    invoke-direct {v12, v10}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 2018
    invoke-virtual {v12, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    .line 2019
    iget-object v12, v5, Lapp/flux/phone/Main$P;->group:Ljava/lang/String;

    invoke-virtual {v10, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    .line 2020
    invoke-virtual {v10, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    .line 2021
    iget-object v12, v5, Lapp/flux/phone/Main$P;->info:Ljava/lang/String;

    invoke-virtual {v10, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    .line 2022
    invoke-virtual {v10, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    .line 2023
    iget-object v12, v0, Lapp/flux/phone/Main;->prefs:Landroid/content/SharedPreferences;

    new-instance v9, Ljava/lang/StringBuilder;

    const-string v11, "text."

    invoke-direct {v9, v11}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v11, v5, Lapp/flux/phone/Main$P;->clip:Ljava/io/File;

    invoke-virtual {v11}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v9, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-interface {v12, v9, v8}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v10, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    .line 2017
    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    .line 2024
    invoke-virtual {v9}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v9

    .line 2025
    invoke-virtual {v9, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v9

    if-eqz v9, :cond_9

    :cond_8
    iget-object v9, v0, Lapp/flux/phone/Main;->shown:Ljava/util/List;

    invoke-interface {v9, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_9
    const/16 v9, 0xc

    const/16 v10, 0x1e

    const/16 v11, 0xe

    const/16 v12, 0x18

    goto/16 :goto_5

    .line 2014
    :cond_a
    const/16 v9, 0xc

    const/16 v10, 0x1e

    const/16 v11, 0xe

    const/16 v12, 0x18

    goto/16 :goto_5

    .line 2029
    :cond_b
    iget-boolean v3, v0, Lapp/flux/phone/Main;->searching:Z

    const/16 v6, 0x14

    if-eqz v3, :cond_c

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_c

    .line 2030
    iget-object v3, v0, Lapp/flux/phone/Main;->top:Landroid/widget/LinearLayout;

    const-string v5, "Contacts"

    iget v8, v0, Lapp/flux/phone/Main;->FG:I

    invoke-virtual {v0, v5, v6, v8}, Lapp/flux/phone/Main;->left(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v5

    const/16 v6, 0x2e

    invoke-virtual {v0, v3, v5, v4, v6}, Lapp/flux/phone/Main;->put(Landroid/widget/LinearLayout;Landroid/view/View;II)Landroid/view/View;

    .line 2031
    iget-object v3, v0, Lapp/flux/phone/Main;->shown:Ljava/util/List;

    iget-object v5, v0, Lapp/flux/phone/Main;->contacts:Ljava/util/List;

    invoke-interface {v3, v5}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 2032
    goto/16 :goto_14

    :cond_c
    iget v3, v0, Lapp/flux/phone/Main;->tab:I

    if-nez v3, :cond_1f

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_1f

    .line 2034
    iget-object v3, v0, Lapp/flux/phone/Main;->top:Landroid/widget/LinearLayout;

    invoke-static {v0, v3}, Lapp/flux/phone/CardBridge;->mountFavorites(Lapp/flux/phone/Main;Landroid/widget/LinearLayout;)Z

    const/4 v4, 0x6

    goto/16 :goto_b
    iget-object v3, v0, Lapp/flux/phone/Main;->prefs:Landroid/content/SharedPreferences;

    const-string v9, "twoRows"

    invoke-interface {v3, v9, v7}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v3

    .line 2035
    invoke-virtual/range {p0 .. p0}, Lapp/flux/phone/Main;->row()Landroid/widget/LinearLayout;

    move-result-object v9

    .line 2037
    nop

    .line 2038
    iget-object v10, v0, Lapp/flux/phone/Main;->top:Landroid/widget/LinearLayout;

    .line 2039
    new-instance v11, Lapp/flux/phone/Main$10;

    invoke-direct {v11, v0, v0, v9}, Lapp/flux/phone/Main$10;-><init>(Lapp/flux/phone/Main;Landroid/content/Context;Landroid/widget/LinearLayout;)V

    .line 2051
    nop

    .line 2052
    nop

    .line 2037
    invoke-virtual {v0, v10, v11, v4, v15}, Lapp/flux/phone/Main;->put(Landroid/widget/LinearLayout;Landroid/view/View;II)Landroid/view/View;

    move-result-object v10

    check-cast v10, Landroid/widget/HorizontalScrollView;

    .line 2036
    nop

    .line 2053
    invoke-virtual {v10, v7}, Landroid/widget/HorizontalScrollView;->setHorizontalScrollBarEnabled(Z)V

    .line 2054
    invoke-virtual {v10, v2}, Landroid/widget/HorizontalScrollView;->setFillViewport(Z)V

    .line 2055
    invoke-virtual {v10, v9}, Landroid/widget/HorizontalScrollView;->addView(Landroid/view/View;)V

    .line 2056
    iget-object v11, v0, Lapp/flux/phone/Main;->prefs:Landroid/content/SharedPreferences;

    const-string v12, "snap"

    invoke-interface {v11, v12, v7}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v11

    if-eqz v11, :cond_d

    .line 2058
    new-instance v11, Lapp/flux/phone/Main$$ExternalSyntheticLambda123;

    invoke-direct {v11, v10, v9}, Lapp/flux/phone/Main$$ExternalSyntheticLambda123;-><init>(Landroid/widget/HorizontalScrollView;Landroid/widget/LinearLayout;)V

    .line 2057
    nop

    .line 2065
    nop

    .line 2066
    new-instance v12, Lapp/flux/phone/Main$$ExternalSyntheticLambda124;

    invoke-direct {v12, v11}, Lapp/flux/phone/Main$$ExternalSyntheticLambda124;-><init>(Ljava/lang/Runnable;)V

    .line 2065
    invoke-virtual {v10, v12}, Landroid/widget/HorizontalScrollView;->setOnScrollChangeListener(Landroid/view/View$OnScrollChangeListener;)V

    .line 2071
    :cond_d
    new-instance v11, Ljava/util/HashSet;

    invoke-direct {v11}, Ljava/util/HashSet;-><init>()V

    .line 2072
    nop

    .line 2073
    invoke-virtual/range {p0 .. p0}, Lapp/flux/phone/Main;->favorites()Ljava/util/List;

    move-result-object v12

    invoke-interface {v12}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v12

    const/4 v6, 0x0

    :goto_6
    invoke-interface {v12}, Ljava/util/Iterator;->hasNext()Z

    move-result v16

    if-nez v16, :cond_e

    goto/16 :goto_a

    :cond_e
    invoke-interface {v12}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v16

    move-object/from16 v7, v16

    check-cast v7, Lapp/flux/phone/Main$P;

    .line 2074
    move-object/from16 v17, v14

    iget-wide v13, v7, Lapp/flux/phone/Main$P;->id:J

    invoke-static {v13, v14}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v13

    invoke-virtual {v11, v13}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    move-result v13

    if-eqz v13, :cond_1e

    .line 2075
    if-eqz v3, :cond_10

    invoke-virtual {v11}, Ljava/util/HashSet;->size()I

    move-result v13

    rem-int/2addr v13, v5

    if-ne v13, v2, :cond_f

    goto :goto_7

    .line 2076
    :cond_f
    const/16 v13, 0xa

    invoke-virtual {v0, v6, v13}, Lapp/flux/phone/Main;->gap(Landroid/widget/LinearLayout;I)V

    goto :goto_8

    .line 2075
    :cond_10
    :goto_7
    invoke-virtual/range {p0 .. p0}, Lapp/flux/phone/Main;->col()Landroid/widget/LinearLayout;

    move-result-object v6

    const/16 v13, 0x54

    invoke-virtual {v0, v9, v6, v13, v15}, Lapp/flux/phone/Main;->put(Landroid/widget/LinearLayout;Landroid/view/View;II)Landroid/view/View;

    move-result-object v6

    check-cast v6, Landroid/widget/LinearLayout;

    .line 2077
    :goto_8
    invoke-virtual/range {p0 .. p0}, Lapp/flux/phone/Main;->col()Landroid/widget/LinearLayout;

    move-result-object v13

    invoke-virtual {v0, v6, v13, v4, v15}, Lapp/flux/phone/Main;->put(Landroid/widget/LinearLayout;Landroid/view/View;II)Landroid/view/View;

    move-result-object v13

    check-cast v13, Landroid/widget/LinearLayout;

    .line 2078
    const/16 v14, 0x11

    invoke-virtual {v13, v14}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 2080
    nop

    .line 2081
    nop

    .line 2082
    nop

    .line 2083
    iget-object v14, v7, Lapp/flux/phone/Main$P;->name:Ljava/lang/String;

    .line 2084
    invoke-virtual {v0, v7}, Lapp/flux/phone/Main;->pictureFor(Lapp/flux/phone/Main$P;)Ljava/lang/String;

    move-result-object v2

    .line 2085
    nop

    .line 2086
    iget-object v15, v0, Lapp/flux/phone/Main;->prefs:Landroid/content/SharedPreferences;

    iget-object v4, v0, Lapp/flux/phone/Main;->prefs:Landroid/content/SharedPreferences;

    const-string v5, "shape"

    move/from16 v18, v3

    const/4 v3, 0x0

    invoke-interface {v4, v5, v3}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v4

    const-string v3, "favoriteShape"

    invoke-interface {v15, v3, v4}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v3

    .line 2082
    const/16 v4, 0x3e

    invoke-virtual {v0, v14, v2, v4, v3}, Lapp/flux/phone/Main;->avatar(Ljava/lang/String;Ljava/lang/String;II)Lapp/flux/phone/Monogram;

    move-result-object v2

    .line 2087
    nop

    .line 2088
    nop

    .line 2080
    invoke-virtual {v0, v13, v2, v4, v4}, Lapp/flux/phone/Main;->put(Landroid/widget/LinearLayout;Landroid/view/View;II)Landroid/view/View;

    move-result-object v2

    .line 2079
    nop

    .line 2089
    nop

    .line 2090
    new-instance v3, Lapp/flux/phone/Main$$ExternalSyntheticLambda125;

    invoke-direct {v3, v0, v2}, Lapp/flux/phone/Main$$ExternalSyntheticLambda125;-><init>(Lapp/flux/phone/Main;Landroid/view/View;)V

    .line 2089
    invoke-virtual {v13, v3}, Landroid/widget/LinearLayout;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    .line 2104
    const/4 v2, 0x4

    invoke-virtual {v0, v13, v2}, Lapp/flux/phone/Main;->gap(Landroid/widget/LinearLayout;I)V

    .line 2106
    nop

    .line 2107
    nop

    .line 2108
    nop

    .line 2109
    iget-object v2, v0, Lapp/flux/phone/Main;->prefs:Landroid/content/SharedPreferences;

    const-string v3, "firstOnly"

    const/4 v4, 0x0

    invoke-interface {v2, v3, v4}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v2

    if-eqz v2, :cond_11

    .line 2110
    iget-object v2, v7, Lapp/flux/phone/Main$P;->name:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    move-object/from16 v3, v17

    const/4 v5, 0x2

    invoke-virtual {v2, v3, v5}, Ljava/lang/String;->split(Ljava/lang/String;I)[Ljava/lang/String;

    move-result-object v2

    aget-object v2, v2, v4

    goto :goto_9

    .line 2111
    :cond_11
    move-object/from16 v3, v17

    iget-object v2, v7, Lapp/flux/phone/Main$P;->name:Ljava/lang/String;

    .line 2112
    :goto_9
    nop

    .line 2113
    iget v4, v0, Lapp/flux/phone/Main;->FG:I

    .line 2108
    const/16 v5, 0xe

    invoke-virtual {v0, v2, v5, v4}, Lapp/flux/phone/Main;->txt(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v2

    .line 2114
    nop

    .line 2115
    nop

    .line 2106
    const/16 v4, 0x27

    const/4 v5, -0x1

    invoke-virtual {v0, v13, v2, v5, v4}, Lapp/flux/phone/Main;->put(Landroid/widget/LinearLayout;Landroid/view/View;II)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/TextView;

    .line 2105
    nop

    .line 2116
    invoke-virtual {v2}, Landroid/widget/TextView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v4

    const/4 v5, -0x2

    iput v5, v4, Landroid/view/ViewGroup$LayoutParams;->height:I

    .line 2117
    const/4 v4, 0x0

    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 2118
    const/4 v5, 0x2

    invoke-virtual {v2, v5}, Landroid/widget/TextView;->setMaxLines(I)V

    .line 2119
    const/16 v5, 0x11

    invoke-virtual {v2, v5}, Landroid/widget/TextView;->setGravity(I)V

    .line 2120
    const/4 v5, 0x3

    invoke-virtual {v0, v2, v5, v4}, Lapp/flux/phone/Main;->pad(Landroid/view/View;II)V

    .line 2121
    iget-object v2, v7, Lapp/flux/phone/Main$P;->name:Ljava/lang/String;

    invoke-virtual {v13, v2}, Landroid/widget/LinearLayout;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 2122
    new-instance v2, Lapp/flux/phone/Main$$ExternalSyntheticLambda126;

    invoke-direct {v2, v0, v7}, Lapp/flux/phone/Main$$ExternalSyntheticLambda126;-><init>(Lapp/flux/phone/Main;Lapp/flux/phone/Main$P;)V

    invoke-virtual {v0, v13, v2}, Lapp/flux/phone/Main;->click(Landroid/view/View;Ljava/lang/Runnable;)V

    .line 2123
    invoke-virtual {v0, v13, v7, v10}, Lapp/flux/phone/Main;->dragFavorite(Landroid/view/View;Lapp/flux/phone/Main$P;Landroid/widget/HorizontalScrollView;)V

    .line 2124
    invoke-virtual {v11}, Ljava/util/HashSet;->size()I

    move-result v2

    const/16 v4, 0x14

    if-ne v2, v4, :cond_1d

    .line 2126
    :goto_a
    invoke-virtual {v11}, Ljava/util/HashSet;->size()I

    move-result v2

    const/4 v4, 0x6

    if-lez v2, :cond_12

    iget-object v2, v0, Lapp/flux/phone/Main;->prefs:Landroid/content/SharedPreferences;

    const-string v3, "favBox"

    const/4 v5, 0x0

    invoke-interface {v2, v3, v5}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v2

    if-eqz v2, :cond_12

    .line 2127
    iget v2, v0, Lapp/flux/phone/Main;->CARD:I

    const/16 v3, 0x1c

    invoke-virtual {v0, v10, v2, v3}, Lapp/flux/phone/Main;->bg(Landroid/view/View;II)V

    .line 2128
    const/16 v2, 0xe

    invoke-virtual {v0, v10, v4, v2}, Lapp/flux/phone/Main;->pad(Landroid/view/View;II)V

    .line 2129
    const/4 v2, 0x1

    invoke-virtual {v10, v2}, Landroid/widget/HorizontalScrollView;->setClipToOutline(Z)V

    .line 2131
    :cond_12
    invoke-virtual {v11}, Ljava/util/HashSet;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_13

    const/16 v2, 0x8

    invoke-virtual {v10, v2}, Landroid/widget/HorizontalScrollView;->setVisibility(I)V

    goto :goto_b

    .line 2132
    :cond_13
    iget-object v2, v0, Lapp/flux/phone/Main;->top:Landroid/widget/LinearLayout;

    const/16 v5, 0xc

    invoke-virtual {v0, v2, v5}, Lapp/flux/phone/Main;->gap(Landroid/widget/LinearLayout;I)V

    .line 2133
    :goto_b
    iget-object v2, v0, Lapp/flux/phone/Main;->prefs:Landroid/content/SharedPreferences;

    const-string v3, "stats"

    const/4 v5, 0x0

    invoke-interface {v2, v3, v5}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v2

    if-eqz v2, :cond_14

    iget-object v2, v0, Lapp/flux/phone/Main;->prefs:Landroid/content/SharedPreferences;

    const-string v3, "statsTop"

    invoke-interface {v2, v3, v5}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v2

    if-nez v2, :cond_14

    .line 2134
    iget-object v2, v0, Lapp/flux/phone/Main;->top:Landroid/widget/LinearLayout;

    iget-object v3, v0, Lapp/flux/phone/Main;->history:Ljava/util/List;

    invoke-virtual {v0, v2, v3}, Lapp/flux/phone/Main;->statsCard(Landroid/widget/LinearLayout;Ljava/util/List;)V

    .line 2135
    iget-object v2, v0, Lapp/flux/phone/Main;->top:Landroid/widget/LinearLayout;

    iget-object v3, v0, Lapp/flux/phone/Main;->top:Landroid/widget/LinearLayout;

    invoke-virtual {v3}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v3

    const/4 v5, 0x2

    sub-int/2addr v3, v5

    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    new-instance v3, Lapp/flux/phone/Main$$ExternalSyntheticLambda75;

    invoke-direct {v3, v0}, Lapp/flux/phone/Main$$ExternalSyntheticLambda75;-><init>(Lapp/flux/phone/Main;)V

    invoke-virtual {v0, v2, v3}, Lapp/flux/phone/Main;->click(Landroid/view/View;Ljava/lang/Runnable;)V

    .line 2137
    :cond_14
    iget-object v2, v0, Lapp/flux/phone/Main;->top:Landroid/widget/LinearLayout;

    invoke-virtual/range {p0 .. p0}, Lapp/flux/phone/Main;->row()Landroid/widget/LinearLayout;

    move-result-object v3

    const/16 v5, 0x34

    const/4 v6, -0x1

    invoke-virtual {v0, v2, v3, v6, v5}, Lapp/flux/phone/Main;->put(Landroid/widget/LinearLayout;Landroid/view/View;II)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/LinearLayout;

    iput-object v2, v0, Lapp/flux/phone/Main;->filters:Landroid/widget/LinearLayout;

    .line 2138
    iget-object v2, v0, Lapp/flux/phone/Main;->filters:Landroid/widget/LinearLayout;

    iget v3, v0, Lapp/flux/phone/Main;->CARD:I

    const/16 v5, 0x1e

    invoke-virtual {v0, v2, v3, v5}, Lapp/flux/phone/Main;->bg(Landroid/view/View;II)V

    .line 2139
    iget-object v2, v0, Lapp/flux/phone/Main;->filters:Landroid/widget/LinearLayout;

    const/4 v3, 0x4

    invoke-virtual {v0, v2, v3, v3}, Lapp/flux/phone/Main;->pad(Landroid/view/View;II)V

    .line 2140
    const/4 v2, 0x0

    :goto_c
    const/4 v7, 0x2

    if-lt v2, v7, :cond_15

    .line 2164
    const/4 v2, 0x0

    iput-boolean v2, v0, Lapp/flux/phone/Main;->animateFilter:Z

    .line 2165
    iget-boolean v2, v0, Lapp/flux/phone/Main;->missed:Z

    invoke-virtual {v0, v8, v2}, Lapp/flux/phone/Main;->addRecentRows(Ljava/lang/String;Z)V

    .line 2166
    goto/16 :goto_14

    .line 2141
    :cond_15
    const/4 v3, 0x1

    if-ne v2, v3, :cond_16

    const/4 v3, 0x1

    goto :goto_d

    :cond_16
    const/4 v3, 0x0

    :goto_d
    iget-boolean v5, v0, Lapp/flux/phone/Main;->missed:Z

    if-ne v3, v5, :cond_17

    const/4 v5, 0x1

    goto :goto_e

    :cond_17
    const/4 v5, 0x0

    .line 2142
    :goto_e
    iget-object v6, v0, Lapp/flux/phone/Main;->filters:Landroid/widget/LinearLayout;

    new-instance v9, Landroid/widget/FrameLayout;

    invoke-direct {v9, v0}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    const/4 v10, -0x1

    const/4 v11, 0x0

    invoke-virtual {v0, v6, v9, v11, v10}, Lapp/flux/phone/Main;->put(Landroid/widget/LinearLayout;Landroid/view/View;II)Landroid/view/View;

    move-result-object v6

    check-cast v6, Landroid/widget/FrameLayout;

    .line 2143
    if-eqz v5, :cond_18

    .line 2144
    new-instance v9, Landroid/view/View;

    invoke-direct {v9, v0}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 2145
    iget v10, v0, Lapp/flux/phone/Main;->accent:I

    const/16 v11, 0x19

    invoke-virtual {v0, v9, v10, v11}, Lapp/flux/phone/Main;->bg(Landroid/view/View;II)V

    .line 2146
    new-instance v10, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v11, -0x1

    invoke-direct {v10, v11, v11}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v6, v9, v10}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 2147
    iget-boolean v10, v0, Lapp/flux/phone/Main;->animateFilter:Z

    if-eqz v10, :cond_18

    invoke-virtual {v0, v9}, Lapp/flux/phone/Main;->reveal(Landroid/view/View;)V

    .line 2149
    :cond_18
    invoke-virtual/range {p0 .. p0}, Lapp/flux/phone/Main;->row()Landroid/widget/LinearLayout;

    move-result-object v9

    .line 2150
    new-instance v10, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v11, -0x1

    invoke-direct {v10, v11, v11}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v6, v9, v10}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 2151
    if-eqz v3, :cond_19

    const v10, 0xe0b4

    goto :goto_f

    :cond_19
    const v10, 0xe889

    :goto_f
    if-eqz v5, :cond_1a

    iget v11, v0, Lapp/flux/phone/Main;->onAccent:I

    goto :goto_10

    :cond_1a
    iget v11, v0, Lapp/flux/phone/Main;->DIM:I

    :goto_10
    const/16 v13, 0x14

    invoke-virtual {v0, v10, v13, v11}, Lapp/flux/phone/Main;->icon(III)Landroid/widget/TextView;

    move-result-object v10

    const/16 v11, 0x18

    const/4 v12, -0x1

    invoke-virtual {v0, v9, v10, v11, v12}, Lapp/flux/phone/Main;->put(Landroid/widget/LinearLayout;Landroid/view/View;II)Landroid/view/View;

    .line 2152
    invoke-virtual {v0, v9, v4}, Lapp/flux/phone/Main;->gap(Landroid/widget/LinearLayout;I)V

    .line 2153
    if-eqz v3, :cond_1b

    const-string v10, "Missed"

    goto :goto_11

    :cond_1b
    const-string v10, "All calls"

    :goto_11
    if-eqz v5, :cond_1c

    iget v11, v0, Lapp/flux/phone/Main;->onAccent:I

    goto :goto_12

    :cond_1c
    iget v11, v0, Lapp/flux/phone/Main;->DIM:I

    :goto_12
    const/16 v12, 0xf

    invoke-virtual {v0, v10, v12, v11}, Lapp/flux/phone/Main;->txt(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v10

    const/4 v11, -0x2

    const/4 v12, -0x1

    invoke-virtual {v0, v9, v10, v11, v12}, Lapp/flux/phone/Main;->put(Landroid/widget/LinearLayout;Landroid/view/View;II)Landroid/view/View;

    .line 2154
    invoke-virtual {v6, v5}, Landroid/widget/FrameLayout;->setSelected(Z)V

    .line 2155
    nop

    .line 2156
    new-instance v5, Lapp/flux/phone/Main$$ExternalSyntheticLambda127;

    invoke-direct {v5, v0, v3}, Lapp/flux/phone/Main$$ExternalSyntheticLambda127;-><init>(Lapp/flux/phone/Main;Z)V

    .line 2155
    invoke-virtual {v6, v5}, Landroid/widget/FrameLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 2140
    add-int/lit8 v2, v2, 0x1

    goto/16 :goto_c

    .line 2124
    :cond_1d
    move v13, v4

    const/16 v2, 0xe

    const/16 v5, 0xc

    const/4 v7, 0x2

    move-object v14, v3

    move v5, v7

    move/from16 v3, v18

    const/4 v2, 0x1

    const/4 v4, -0x1

    const/4 v7, 0x0

    const/4 v15, -0x2

    goto/16 :goto_6

    .line 2074
    :cond_1e
    move/from16 v18, v3

    move v7, v5

    move-object/from16 v3, v17

    const/16 v2, 0xe

    const/16 v5, 0xc

    const/16 v13, 0x14

    move-object v14, v3

    move v5, v7

    move/from16 v3, v18

    const/4 v2, 0x1

    const/4 v4, -0x1

    const/4 v7, 0x0

    const/4 v15, -0x2

    goto/16 :goto_6

    .line 2167
    :cond_1f
    iget-object v2, v0, Lapp/flux/phone/Main;->contacts:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_20
    :goto_13
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-nez v3, :cond_2f

    .line 2168
    iget-boolean v2, v0, Lapp/flux/phone/Main;->searching:Z

    if-nez v2, :cond_21

    iget v2, v0, Lapp/flux/phone/Main;->tab:I

    if-nez v2, :cond_22

    :cond_21
    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Lapp/flux/phone/Main;->addRecentRows(Ljava/lang/String;Z)V

    .line 2170
    :cond_22
    :goto_14
    const/4 v3, 0x0

    :goto_15
    iget-object v2, v0, Lapp/flux/phone/Main;->shown:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    if-lt v3, v2, :cond_2c

    .line 2175
    iget-object v2, v0, Lapp/flux/phone/Main;->shown:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_29

    .line 2176
    nop

    .line 2177
    iget-object v2, v0, Lapp/flux/phone/Main;->top:Landroid/widget/LinearLayout;

    .line 2178
    nop

    .line 2179
    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_23

    .line 2180
    const-string v3, "No matches"

    goto :goto_16

    .line 2181
    :cond_23
    iget v3, v0, Lapp/flux/phone/Main;->tab:I

    const/16 v4, 0x8

    if-ne v3, v4, :cond_26

    .line 2182
    invoke-virtual/range {p0 .. p0}, Lapp/flux/phone/Main;->locked()Z

    move-result v3

    if-eqz v3, :cond_24

    .line 2183
    const-string v3, "Recordings locked"

    goto :goto_16

    .line 2184
    :cond_24
    iget-boolean v3, v0, Lapp/flux/phone/Main;->loadingClips:Z

    if-eqz v3, :cond_25

    const-string v3, "Loading recordings\u2026"

    goto :goto_16

    :cond_25
    const-string v3, "No recordings yet"

    goto :goto_16

    .line 2185
    :cond_26
    iget v3, v0, Lapp/flux/phone/Main;->tab:I

    if-nez v3, :cond_27

    .line 2186
    const-string v3, "No calls yet"

    goto :goto_16

    .line 2187
    :cond_27
    iget v3, v0, Lapp/flux/phone/Main;->tab:I

    const/4 v4, 0x1

    if-ne v3, v4, :cond_28

    const-string v3, "Star a contact to add it here"

    goto :goto_16

    :cond_28
    const-string v3, "No contacts"

    .line 2188
    :goto_16
    nop

    .line 2189
    iget v4, v0, Lapp/flux/phone/Main;->DIM:I

    .line 2178
    const/16 v5, 0x11

    invoke-virtual {v0, v3, v5, v4}, Lapp/flux/phone/Main;->txt(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v3

    .line 2190
    nop

    .line 2191
    nop

    .line 2176
    const/16 v4, 0x5e

    const/4 v5, -0x1

    invoke-virtual {v0, v2, v3, v5, v4}, Lapp/flux/phone/Main;->put(Landroid/widget/LinearLayout;Landroid/view/View;II)Landroid/view/View;

    .line 2193
    :cond_29
    iget v2, v0, Lapp/flux/phone/Main;->tab:I

    const/16 v3, 0x8

    if-ne v2, v3, :cond_2a

    invoke-virtual/range {p0 .. p0}, Lapp/flux/phone/Main;->locked()Z

    move-result v2

    if-eqz v2, :cond_2a

    .line 2194
    iget-object v1, v0, Lapp/flux/phone/Main;->top:Landroid/widget/LinearLayout;

    const-string v2, "Unlock recordings"

    iget v3, v0, Lapp/flux/phone/Main;->onAccent:I

    const/16 v4, 0x11

    invoke-virtual {v0, v2, v4, v3}, Lapp/flux/phone/Main;->txt(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v2

    const/16 v3, 0x36

    const/4 v4, -0x1

    invoke-virtual {v0, v1, v2, v4, v3}, Lapp/flux/phone/Main;->put(Landroid/widget/LinearLayout;Landroid/view/View;II)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    .line 2195
    iget v2, v0, Lapp/flux/phone/Main;->accent:I

    const/16 v5, 0x1e

    invoke-virtual {v0, v1, v2, v5}, Lapp/flux/phone/Main;->bg(Landroid/view/View;II)V

    .line 2196
    new-instance v2, Lapp/flux/phone/Main$$ExternalSyntheticLambda128;

    invoke-direct {v2, v0}, Lapp/flux/phone/Main$$ExternalSyntheticLambda128;-><init>(Lapp/flux/phone/Main;)V

    invoke-virtual {v0, v1, v2}, Lapp/flux/phone/Main;->click(Landroid/view/View;Ljava/lang/Runnable;)V

    goto :goto_17

    .line 2197
    :cond_2a
    iget v2, v0, Lapp/flux/phone/Main;->tab:I

    const/16 v3, 0x8

    if-ne v2, v3, :cond_2b

    iget-object v2, v0, Lapp/flux/phone/Main;->shown:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_2b

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_2b

    iget-boolean v1, v0, Lapp/flux/phone/Main;->loadingClips:Z

    if-nez v1, :cond_2b

    .line 2199
    nop

    .line 2200
    iget-object v1, v0, Lapp/flux/phone/Main;->top:Landroid/widget/LinearLayout;

    .line 2201
    const-string v2, "With everyone\u2019s consent, tap More \u2192 Record call during a call."

    iget v3, v0, Lapp/flux/phone/Main;->DIM:I

    const/16 v6, 0xf

    invoke-virtual {v0, v2, v6, v3}, Lapp/flux/phone/Main;->txt(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v2

    .line 2202
    nop

    .line 2203
    nop

    .line 2199
    const/4 v7, -0x2

    const/4 v8, -0x1

    invoke-virtual {v0, v1, v2, v8, v7}, Lapp/flux/phone/Main;->put(Landroid/widget/LinearLayout;Landroid/view/View;II)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    .line 2198
    nop

    .line 2204
    const/4 v9, 0x0

    invoke-virtual {v1, v9}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 2205
    const/16 v10, 0x18

    const/16 v11, 0x8

    invoke-virtual {v0, v1, v10, v11}, Lapp/flux/phone/Main;->pad(Landroid/view/View;II)V

    goto :goto_18

    .line 2197
    :cond_2b
    :goto_17
    nop

    .line 2207
    :goto_18
    iget-object v1, v0, Lapp/flux/phone/Main;->adapter:Landroid/widget/BaseAdapter;

    invoke-virtual {v1}, Landroid/widget/BaseAdapter;->notifyDataSetChanged()V

    .line 2208
    invoke-virtual/range {p0 .. p0}, Lapp/flux/phone/Main;->alphabet()V

    .line 2209
    return-void

    .line 2171
    :cond_2c
    const/16 v4, 0x11

    const/16 v5, 0x1e

    const/16 v6, 0xf

    const/4 v7, -0x2

    const/4 v8, -0x1

    const/4 v9, 0x0

    const/16 v10, 0x18

    const/16 v11, 0x8

    iget-object v2, v0, Lapp/flux/phone/Main;->shown:Ljava/util/List;

    invoke-interface {v2, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lapp/flux/phone/Main$P;

    .line 2172
    if-eqz v3, :cond_2d

    iget-object v12, v2, Lapp/flux/phone/Main$P;->group:Ljava/lang/String;

    iget-object v13, v0, Lapp/flux/phone/Main;->shown:Ljava/util/List;

    add-int/lit8 v14, v3, -0x1

    invoke-interface {v13, v14}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Lapp/flux/phone/Main$P;

    iget-object v13, v13, Lapp/flux/phone/Main$P;->group:Ljava/lang/String;

    invoke-virtual {v12, v13}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v12

    if-eqz v12, :cond_2d

    move v12, v9

    goto :goto_19

    :cond_2d
    const/4 v12, 0x1

    :goto_19
    iput-boolean v12, v2, Lapp/flux/phone/Main$P;->first:Z

    .line 2173
    add-int/lit8 v3, v3, 0x1

    iget-object v12, v0, Lapp/flux/phone/Main;->shown:Ljava/util/List;

    invoke-interface {v12}, Ljava/util/List;->size()I

    move-result v12

    if-eq v3, v12, :cond_2e

    iget-object v12, v2, Lapp/flux/phone/Main$P;->group:Ljava/lang/String;

    iget-object v13, v0, Lapp/flux/phone/Main;->shown:Ljava/util/List;

    invoke-interface {v13, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Lapp/flux/phone/Main$P;

    iget-object v13, v13, Lapp/flux/phone/Main$P;->group:Ljava/lang/String;

    invoke-virtual {v12, v13}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v12

    if-eqz v12, :cond_2e

    move v12, v9

    goto :goto_1a

    :cond_2e
    const/4 v12, 0x1

    :goto_1a
    iput-boolean v12, v2, Lapp/flux/phone/Main$P;->last:Z

    .line 2170
    goto/16 :goto_15

    .line 2167
    :cond_2f
    const/16 v4, 0x11

    const/16 v5, 0x1e

    const/16 v6, 0xf

    const/4 v7, -0x2

    const/4 v8, -0x1

    const/4 v9, 0x0

    const/16 v10, 0x18

    const/16 v11, 0x8

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lapp/flux/phone/Main$P;

    iget-boolean v12, v0, Lapp/flux/phone/Main;->searching:Z

    if-nez v12, :cond_30

    iget v12, v0, Lapp/flux/phone/Main;->tab:I

    const/4 v13, 0x1

    if-ne v12, v13, :cond_31

    iget-boolean v12, v3, Lapp/flux/phone/Main$P;->star:Z

    if-eqz v12, :cond_20

    goto :goto_1b

    :cond_30
    const/4 v13, 0x1

    :cond_31
    :goto_1b
    invoke-virtual {v0, v3, v1}, Lapp/flux/phone/Main;->matches(Lapp/flux/phone/Main$P;Ljava/lang/String;)Z

    move-result v12

    if-eqz v12, :cond_20

    iget-object v12, v0, Lapp/flux/phone/Main;->shown:Ljava/util/List;

    invoke-interface {v12, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto/16 :goto_13
.end method

.method release(Ljava/lang/String;)V
    .locals 2

    .line 987
    if-eqz p1, :cond_1

    iget-object v0, p0, Lapp/flux/phone/Main;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->getAll()Ljava/util/Map;

    move-result-object v0

    invoke-interface {v0, p1}, Ljava/util/Map;->containsValue(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_1

    .line 989
    :cond_0
    :try_start_0
    invoke-virtual {p0}, Lapp/flux/phone/Main;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    .line 990
    invoke-static {p1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p1

    const/4 v1, 0x1

    invoke-virtual {v0, p1, v1}, Landroid/content/ContentResolver;->releasePersistableUriPermission(Landroid/net/Uri;I)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 991
    :catch_0
    move-exception p1

    :goto_0
    nop

    .line 993
    return-void

    .line 987
    :cond_1
    :goto_1
    return-void
.end method

.method remind(Lapp/flux/phone/Main$P;)V
    .locals 9

    .line 1067
    new-instance v0, Lapp/flux/phone/Main$Sheet;

    const-string v1, "Remind me to call"

    iget-object v2, p1, Lapp/flux/phone/Main$P;->name:Ljava/lang/String;

    invoke-direct {v0, p0, v1, v2}, Lapp/flux/phone/Main$Sheet;-><init>(Lapp/flux/phone/Main;Ljava/lang/String;Ljava/lang/String;)V

    .line 1068
    const/16 v1, 0x5a0

    const/16 v2, 0xf

    const/16 v3, 0x3c

    const/16 v4, 0xb4

    filled-new-array {v2, v3, v4, v1}, [I

    move-result-object v1

    const/4 v5, 0x0

    :goto_0
    const/4 v6, 0x4

    if-lt v5, v6, :cond_0

    .line 1075
    nop

    .line 1076
    nop

    .line 1077
    nop

    .line 1078
    new-instance v1, Lapp/flux/phone/Main$$ExternalSyntheticLambda191;

    invoke-direct {v1, p0, p1}, Lapp/flux/phone/Main$$ExternalSyntheticLambda191;-><init>(Lapp/flux/phone/Main;Lapp/flux/phone/Main$P;)V

    .line 1075
    const p1, 0xe192

    const-string v2, "Pick date and time"

    invoke-virtual {v0, p1, v2, v1}, Lapp/flux/phone/Main$Sheet;->item(ILjava/lang/String;Ljava/lang/Runnable;)V

    .line 1104
    invoke-virtual {v0}, Lapp/flux/phone/Main$Sheet;->show()V

    .line 1105
    return-void

    .line 1068
    :cond_0
    aget v6, v1, v5

    .line 1069
    nop

    .line 1070
    nop

    .line 1071
    if-ne v6, v2, :cond_1

    .line 1072
    const-string v7, "In 15 minutes"

    goto :goto_1

    .line 1073
    :cond_1
    if-ne v6, v3, :cond_2

    const-string v7, "In an hour"

    goto :goto_1

    :cond_2
    if-ne v6, v4, :cond_3

    const-string v7, "In 3 hours"

    goto :goto_1

    :cond_3
    const-string v7, "In 24 hours"

    .line 1074
    :goto_1
    new-instance v8, Lapp/flux/phone/Main$$ExternalSyntheticLambda190;

    invoke-direct {v8, p0, p1, v6}, Lapp/flux/phone/Main$$ExternalSyntheticLambda190;-><init>(Lapp/flux/phone/Main;Lapp/flux/phone/Main$P;I)V

    .line 1069
    const v6, 0xe855

    invoke-virtual {v0, v6, v7, v8}, Lapp/flux/phone/Main$Sheet;->item(ILjava/lang/String;Ljava/lang/Runnable;)V

    .line 1068
    add-int/lit8 v5, v5, 0x1

    goto :goto_0
.end method

.method reminders()V
    .locals 12

    .line 1126
    new-instance v0, Lapp/flux/phone/Main$Sheet;

    const-string v1, "Call reminders"

    const-string v2, "Tap a reminder to manage it"

    invoke-direct {v0, p0, v1, v2}, Lapp/flux/phone/Main$Sheet;-><init>(Lapp/flux/phone/Main;Ljava/lang/String;Ljava/lang/String;)V

    .line 1127
    invoke-static {p0}, Lapp/flux/phone/CallbackAlarm;->data(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v1

    .line 1128
    invoke-static {p0}, Lapp/flux/phone/CallbackAlarm;->ids(Landroid/content/Context;)Ljava/util/ArrayList;

    move-result-object v2

    .line 1129
    invoke-interface {v2}, Ljava/util/List;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_0

    iget-object v3, v0, Lapp/flux/phone/Main$Sheet;->body:Landroid/widget/LinearLayout;

    const/16 v4, 0xf

    iget v5, p0, Lapp/flux/phone/Main;->DIM:I

    const-string v6, "Tap a contact to set a reminder"

    invoke-virtual {p0, v6, v4, v5}, Lapp/flux/phone/Main;->txt(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v4

    const/4 v5, -0x1

    const/16 v6, 0x3e

    invoke-virtual {p0, v3, v4, v5, v6}, Lapp/flux/phone/Main;->put(Landroid/widget/LinearLayout;Landroid/view/View;II)Landroid/view/View;

    .line 1130
    :cond_0
    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-nez v3, :cond_1

    .line 1150
    invoke-virtual {v0}, Lapp/flux/phone/Main$Sheet;->show()V

    .line 1151
    return-void

    .line 1130
    :cond_1
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v9

    .line 1131
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "p"

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const-string v4, ""

    invoke-interface {v1, v3, v4}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v5, "n"

    invoke-direct {v3, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-interface {v1, v3, v4}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    .line 1133
    const/4 v3, 0x3

    invoke-static {v3, v3}, Ljava/text/DateFormat;->getDateTimeInstance(II)Ljava/text/DateFormat;

    move-result-object v3

    new-instance v4, Ljava/util/Date;

    new-instance v5, Ljava/lang/StringBuilder;

    const-string v7, "t"

    invoke-direct {v5, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    const-wide/16 v10, 0x0

    invoke-interface {v1, v5, v10, v11}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J

    move-result-wide v10

    invoke-direct {v4, v10, v11}, Ljava/util/Date;-><init>(J)V

    invoke-virtual {v3, v4}, Ljava/text/DateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v7

    .line 1132
    nop

    .line 1134
    nop

    .line 1135
    nop

    .line 1136
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-static {v6}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v4, "  \u00b7  "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 1137
    new-instance v10, Lapp/flux/phone/Main$$ExternalSyntheticLambda71;

    move-object v4, v10

    move-object v5, p0

    invoke-direct/range {v4 .. v9}, Lapp/flux/phone/Main$$ExternalSyntheticLambda71;-><init>(Lapp/flux/phone/Main;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    .line 1134
    const v4, 0xe855

    invoke-virtual {v0, v4, v3, v10}, Lapp/flux/phone/Main$Sheet;->item(ILjava/lang/String;Ljava/lang/Runnable;)V

    goto/16 :goto_0
.end method

.method replies()V
    .locals 8

    .line 4738
    new-instance v0, Lapp/flux/phone/Main$Sheet;

    const-string v1, "Quick replies"

    const-string v2, "Review each draft in your messaging app"

    invoke-direct {v0, p0, v1, v2}, Lapp/flux/phone/Main$Sheet;-><init>(Lapp/flux/phone/Main;Ljava/lang/String;Ljava/lang/String;)V

    .line 4739
    const/4 v1, 0x3

    new-array v2, v1, [Landroid/widget/EditText;

    .line 4740
    const/4 v3, 0x0

    :goto_0
    if-lt v3, v1, :cond_0

    .line 4746
    nop

    .line 4747
    nop

    .line 4748
    nop

    .line 4749
    new-instance v1, Lapp/flux/phone/Main$$ExternalSyntheticLambda30;

    invoke-direct {v1, p0, v2}, Lapp/flux/phone/Main$$ExternalSyntheticLambda30;-><init>(Lapp/flux/phone/Main;[Landroid/widget/EditText;)V

    .line 4746
    const v2, 0xe5ca

    const-string v3, "Save replies"

    invoke-virtual {v0, v2, v3, v1}, Lapp/flux/phone/Main$Sheet;->item(ILjava/lang/String;Ljava/lang/Runnable;)V

    .line 4757
    invoke-virtual {v0}, Lapp/flux/phone/Main$Sheet;->show()V

    .line 4758
    return-void

    .line 4741
    :cond_0
    iget-object v4, v0, Lapp/flux/phone/Main$Sheet;->body:Landroid/widget/LinearLayout;

    new-instance v5, Landroid/widget/EditText;

    invoke-direct {v5, p0}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    const/4 v6, -0x1

    const/16 v7, 0x40

    invoke-virtual {p0, v4, v5, v6, v7}, Lapp/flux/phone/Main;->put(Landroid/widget/LinearLayout;Landroid/view/View;II)Landroid/view/View;

    move-result-object v4

    check-cast v4, Landroid/widget/EditText;

    aput-object v4, v2, v3

    .line 4742
    iget v5, p0, Lapp/flux/phone/Main;->FG:I

    invoke-virtual {v4, v5}, Landroid/widget/EditText;->setTextColor(I)V

    .line 4743
    invoke-virtual {p0, v3}, Lapp/flux/phone/Main;->reply(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 4744
    const/4 v5, 0x2

    invoke-virtual {v4, v5}, Landroid/widget/EditText;->setMaxLines(I)V

    .line 4740
    add-int/lit8 v3, v3, 0x1

    goto :goto_0
.end method

.method requestArchive()V
    .locals 3

    .line 4819
    invoke-virtual {p0}, Lapp/flux/phone/Main;->locked()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 4820
    new-instance v0, Lapp/flux/phone/Main$$ExternalSyntheticLambda61;

    invoke-direct {v0, p0}, Lapp/flux/phone/Main$$ExternalSyntheticLambda61;-><init>(Lapp/flux/phone/Main;)V

    invoke-virtual {p0, v0}, Lapp/flux/phone/Main;->authenticate(Ljava/lang/Runnable;)V

    .line 4821
    return-void

    .line 4823
    :cond_0
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 4824
    const-string v1, "Export personal archive?"

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 4826
    nop

    .line 4825
    const-string v1, "This unencrypted ZIP includes audio, transcripts, notes, profile, call posters and settings. Save it to a private location. Only the settings JSON can be restored automatically."

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 4829
    const-string v1, "Cancel"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 4831
    nop

    .line 4832
    new-instance v1, Lapp/flux/phone/Main$$ExternalSyntheticLambda177;

    invoke-direct {v1, p0}, Lapp/flux/phone/Main$$ExternalSyntheticLambda177;-><init>(Lapp/flux/phone/Main;)V

    .line 4830
    const-string v2, "Choose location"

    invoke-virtual {v0, v2, v1}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 4839
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    .line 4840
    return-void
.end method

.method requestRole()V
    .locals 2

    .line 876
    invoke-virtual {p0}, Lapp/flux/phone/Main;->role()Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lapp/flux/phone/Main;->roles:Landroid/app/role/RoleManager;

    const-string v1, "android.app.role.DIALER"

    invoke-virtual {v0, v1}, Landroid/app/role/RoleManager;->isRoleAvailable(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 877
    iget-object v0, p0, Lapp/flux/phone/Main;->roles:Landroid/app/role/RoleManager;

    invoke-virtual {v0, v1}, Landroid/app/role/RoleManager;->createRequestRoleIntent(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {p0, v0, v1}, Lapp/flux/phone/Main;->startActivityForResult(Landroid/content/Intent;I)V

    goto :goto_0

    .line 878
    :cond_0
    invoke-virtual {p0}, Lapp/flux/phone/Main;->permissions()V

    .line 879
    :goto_0
    return-void
.end method

.method role()Z
    .locals 2

    .line 444
    iget-object v0, p0, Lapp/flux/phone/Main;->roles:Landroid/app/role/RoleManager;

    const-string v1, "android.app.role.DIALER"

    invoke-virtual {v0, v1}, Landroid/app/role/RoleManager;->isRoleHeld(Ljava/lang/String;)Z

    move-result v0

    return v0
.end method

.method schedule()V
    .locals 4

    .line 4804
    nop

    .line 4805
    nop

    .line 4806
    nop

    .line 4807
    const-string v0, "android.settings.SOUND_SETTINGS"

    const-string v1, "android.settings.ZEN_MODE_AUTOMATION_SETTINGS"

    const-string v2, "android.settings.ZEN_MODE_SETTINGS"

    filled-new-array {v1, v2, v0}, [Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    .line 4803
    :goto_0
    const/4 v2, 0x3

    if-lt v1, v2, :cond_0

    .line 4815
    const-string v0, "Open Do Not Disturb in Android Settings"

    invoke-virtual {p0, v0}, Lapp/flux/phone/Main;->toast(Ljava/lang/String;)V

    .line 4816
    return-void

    .line 4807
    :cond_0
    aget-object v2, v0, v1

    .line 4810
    :try_start_0
    new-instance v3, Landroid/content/Intent;

    invoke-direct {v3, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v3}, Lapp/flux/phone/Main;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    .line 4811
    return-void

    .line 4812
    :catch_0
    move-exception v2

    .line 4803
    add-int/lit8 v1, v1, 0x1

    goto :goto_0
.end method

.method screening()V
    .locals 8

    .line 3040
    new-instance v6, Lapp/flux/phone/Main$Sheet;

    const-string v0, "Call screening"

    const-string v1, ""

    const/4 v2, 0x1

    invoke-direct {v6, p0, v0, v1, v2}, Lapp/flux/phone/Main$Sheet;-><init>(Lapp/flux/phone/Main;Ljava/lang/String;Ljava/lang/String;Z)V

    .line 3041
    nop

    .line 3042
    iget-object v0, p0, Lapp/flux/phone/Main;->roles:Landroid/app/role/RoleManager;

    const-string v1, "android.app.role.CALL_SCREENING"

    invoke-virtual {v0, v1}, Landroid/app/role/RoleManager;->isRoleAvailable(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lapp/flux/phone/Main;->roles:Landroid/app/role/RoleManager;

    invoke-virtual {v0, v1}, Landroid/app/role/RoleManager;->isRoleHeld(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v2, 0x0

    .line 3043
    :goto_0
    nop

    .line 3044
    nop

    .line 3045
    if-eqz v2, :cond_1

    const-string v0, "Screening enabled"

    goto :goto_1

    :cond_1
    const-string v0, "Choose Flux for screening"

    .line 3046
    :goto_1
    new-instance v3, Lapp/flux/phone/Main$$ExternalSyntheticLambda231;

    invoke-direct {v3, p0, v2, v1}, Lapp/flux/phone/Main$$ExternalSyntheticLambda231;-><init>(Lapp/flux/phone/Main;ZLjava/lang/String;)V

    .line 3043
    const v7, 0xe14b

    invoke-virtual {v6, v7, v0, v3}, Lapp/flux/phone/Main$Sheet;->item(ILjava/lang/String;Ljava/lang/Runnable;)V

    .line 3052
    nop

    .line 3053
    nop

    .line 3054
    nop

    .line 3052
    const-string v0, "Rules apply to incoming calls that Android sends to Flux. Prefixes also match saved contacts. Emergency callbacks are excluded when identified by Android."

    invoke-virtual {p0, v6, v0}, Lapp/flux/phone/Main;->description(Lapp/flux/phone/Main$Sheet;Ljava/lang/String;)V

    .line 3056
    const-string v0, "Silence"

    const-string v1, "Reject"

    const-string v2, "Allow"

    filled-new-array {v2, v0, v1}, [Ljava/lang/String;

    move-result-object v5

    const-string v2, "Unsaved numbers"

    const-string v3, "unknownMode"

    const/4 v4, 0x0

    move-object v0, p0

    move-object v1, v6

    invoke-virtual/range {v0 .. v5}, Lapp/flux/phone/Main;->choice(Lapp/flux/phone/Main$Sheet;Ljava/lang/String;Ljava/lang/String;I[Ljava/lang/String;)V

    .line 3057
    const-string v0, "spamSilent"

    const-string v1, "Silence failed verification"

    invoke-virtual {v6, v0, v1, v7}, Lapp/flux/phone/Main$Sheet;->toggle(Ljava/lang/String;Ljava/lang/String;I)V

    .line 3058
    nop

    .line 3059
    nop

    .line 3060
    nop

    .line 3061
    new-instance v0, Lapp/flux/phone/Main$$ExternalSyntheticLambda232;

    invoke-direct {v0, p0}, Lapp/flux/phone/Main$$ExternalSyntheticLambda232;-><init>(Lapp/flux/phone/Main;)V

    .line 3058
    const v1, 0xe0b1

    const-string v2, "Blocked prefixes"

    invoke-virtual {v6, v1, v2, v0}, Lapp/flux/phone/Main$Sheet;->item(ILjava/lang/String;Ljava/lang/Runnable;)V

    .line 3062
    nop

    .line 3063
    nop

    .line 3064
    nop

    .line 3062
    const-string v0, "Use a local prefix or a country code such as +44. Clear the field to disable prefix blocking. Caller verification depends on your network."

    invoke-virtual {p0, v6, v0}, Lapp/flux/phone/Main;->description(Lapp/flux/phone/Main$Sheet;Ljava/lang/String;)V

    .line 3066
    invoke-virtual {v6}, Lapp/flux/phone/Main$Sheet;->show()V

    .line 3067
    return-void
.end method

.method searchMode(Z)V
    .locals 5

    if-eqz p1, :continue_search
    iget v0, p0, Lapp/flux/phone/Main;->tab:I
    const/4 v1, 0x3
    if-ne v0, v1, :continue_search
    const/4 v0, 0x0
    iput v0, p0, Lapp/flux/phone/Main;->tab:I
    invoke-virtual {p0, v0}, Lapp/flux/phone/Main;->navbar(I)V
    :continue_search

    .line 399
    iget-boolean v0, p0, Lapp/flux/phone/Main;->searching:Z

    if-ne v0, p1, :cond_0

    return-void

    .line 400
    :cond_0
    iput-boolean p1, p0, Lapp/flux/phone/Main;->searching:Z

    .line 401
    iget-object v0, p0, Lapp/flux/phone/Main;->folding:Landroid/animation/ValueAnimator;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lapp/flux/phone/Main;->folding:Landroid/animation/ValueAnimator;

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->cancel()V

    .line 402
    :cond_1
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lapp/flux/phone/Main;->offsetHeader(F)V

    .line 403
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lapp/flux/phone/Main;->shrink(Z)V

    .line 405
    iput-boolean v0, p0, Lapp/flux/phone/Main;->collapsed:Z

    .line 406
    const/4 v1, 0x0

    iput-object v1, p0, Lapp/flux/phone/Main;->expanded:Lapp/flux/phone/Main$P;

    .line 407
    iget-object v1, p0, Lapp/flux/phone/Main;->root:Landroid/widget/LinearLayout;

    invoke-virtual {v1}, Landroid/widget/LinearLayout;->invalidate()V

    .line 408
    if-nez p1, :cond_2

    .line 409
    invoke-virtual {p0}, Lapp/flux/phone/Main;->hide()V

    .line 410
    iget-object v1, p0, Lapp/flux/phone/Main;->query:Landroid/widget/EditText;

    const-string v2, ""

    invoke-virtual {v1, v2}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 412
    :cond_2
    new-instance v1, Landroid/transition/ChangeBounds;

    invoke-direct {v1}, Landroid/transition/ChangeBounds;-><init>()V

    .line 413
    iget-object v2, p0, Lapp/flux/phone/Main;->search:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v2}, Landroid/transition/ChangeBounds;->addTarget(Landroid/view/View;)Landroid/transition/Transition;

    .line 414
    iget-object v2, p0, Lapp/flux/phone/Main;->list:Landroid/widget/ListView;

    invoke-virtual {v2}, Landroid/widget/ListView;->getParent()Landroid/view/ViewParent;

    move-result-object v2

    check-cast v2, Landroid/view/View;

    invoke-virtual {v1, v2}, Landroid/transition/ChangeBounds;->addTarget(Landroid/view/View;)Landroid/transition/Transition;

    .line 415
    const/16 v2, 0xc3

    invoke-virtual {p0, v2}, Lapp/flux/phone/Main;->ms(I)I

    move-result v2

    int-to-long v2, v2

    invoke-virtual {v1, v2, v3}, Landroid/transition/ChangeBounds;->setDuration(J)Landroid/transition/Transition;

    .line 416
    sget-object v2, Lapp/flux/phone/Main;->ease:Landroid/view/animation/Interpolator;

    invoke-virtual {v1, v2}, Landroid/transition/ChangeBounds;->setInterpolator(Landroid/animation/TimeInterpolator;)Landroid/transition/Transition;

    .line 417
    iget-object v2, p0, Lapp/flux/phone/Main;->root:Landroid/widget/LinearLayout;

    invoke-static {v2, v1}, Landroid/transition/TransitionManager;->beginDelayedTransition(Landroid/view/ViewGroup;Landroid/transition/Transition;)V

    .line 418
    iget-object v1, p0, Lapp/flux/phone/Main;->head:Landroid/widget/LinearLayout;

    const/16 v2, 0x8

    if-eqz p1, :cond_3

    move v3, v2

    goto :goto_0

    :cond_3
    move v3, v0

    :goto_0
    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 419
    iget-object v1, p0, Lapp/flux/phone/Main;->nav:Landroid/widget/LinearLayout;

    if-eqz p1, :cond_4

    move v3, v2

    goto :goto_1

    :cond_4
    move v3, v0

    :goto_1
    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 420
    iget-object v1, p0, Lapp/flux/phone/Main;->floatRow:Landroid/widget/LinearLayout;

    if-eqz p1, :cond_5

    goto :goto_2

    :cond_5
    move v2, v0

    :goto_2
    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 421
    iget-object v1, p0, Lapp/flux/phone/Main;->search:Landroid/widget/LinearLayout;

    invoke-virtual {v1}, Landroid/widget/LinearLayout;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v1

    check-cast v1, Landroid/widget/LinearLayout$LayoutParams;

    .line 422
    if-eqz p1, :cond_6

    move v2, v0

    goto :goto_3

    :cond_6
    const/high16 v2, 0x41600000    # 14.0f

    invoke-virtual {p0, v2}, Lapp/flux/phone/Main;->d(F)I

    move-result v2

    .line 423
    :goto_3
    if-eqz p1, :cond_7

    move v3, v0

    goto :goto_4

    :cond_7
    const/high16 v3, 0x41400000    # 12.0f

    invoke-virtual {p0, v3}, Lapp/flux/phone/Main;->d(F)I

    move-result v3

    :goto_4
    if-eqz p1, :cond_8

    const/high16 v4, 0x40c00000    # 6.0f

    goto :goto_5

    :cond_8
    const/high16 v4, 0x41900000    # 18.0f

    :goto_5
    invoke-virtual {p0, v4}, Lapp/flux/phone/Main;->d(F)I

    move-result v4

    invoke-virtual {v1, v2, v3, v2, v4}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 424
    if-eqz p1, :cond_9

    const/16 v2, 0x44

    goto :goto_6

    :cond_9
    const/16 v2, 0x3a

    :goto_6
    int-to-float v2, v2

    invoke-virtual {p0, v2}, Lapp/flux/phone/Main;->d(F)I

    move-result v2

    iput v2, v1, Landroid/widget/LinearLayout$LayoutParams;->height:I

    .line 425
    iget-object v2, p0, Lapp/flux/phone/Main;->search:Landroid/widget/LinearLayout;

    invoke-virtual {v2, v1}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 426
    iget-object v1, p0, Lapp/flux/phone/Main;->search:Landroid/widget/LinearLayout;

    if-eqz p1, :cond_a

    iget v2, p0, Lapp/flux/phone/Main;->BAR:I

    goto :goto_7

    :cond_a
    iget v2, p0, Lapp/flux/phone/Main;->SOFT:I

    :goto_7
    if-eqz p1, :cond_b

    move v3, v0

    goto :goto_8

    :cond_b
    const/16 v3, 0x2c

    :goto_8
    invoke-virtual {p0, v1, v2, v3}, Lapp/flux/phone/Main;->bg(Landroid/view/View;II)V

    .line 427
    iget-object v1, p0, Lapp/flux/phone/Main;->search:Landroid/widget/LinearLayout;

    if-eqz p1, :cond_c

    const/16 v2, 0xe

    goto :goto_9

    :cond_c
    const/4 v2, 0x7

    :goto_9
    invoke-virtual {p0, v1, v2, v0}, Lapp/flux/phone/Main;->pad(Landroid/view/View;II)V

    .line 428
    iget-object v1, p0, Lapp/flux/phone/Main;->searchGlyph:Landroid/widget/TextView;

    if-eqz p1, :cond_d

    const-string v2, "\ue5c4"

    goto :goto_a

    :cond_d
    const-string v2, "\ue8b6"

    :goto_a
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 429
    iget-object v1, p0, Lapp/flux/phone/Main;->searchGlyph:Landroid/widget/TextView;

    if-eqz p1, :cond_e

    const-string v2, "Back"

    goto :goto_b

    :cond_e
    const-string v2, "Search"

    :goto_b
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 430
    iget-object v1, p0, Lapp/flux/phone/Main;->query:Landroid/widget/EditText;

    invoke-virtual {p0, v1, p1}, Lapp/flux/phone/Main;->weight(Landroid/widget/TextView;Z)V

    .line 431
    invoke-virtual {p0}, Lapp/flux/phone/Main;->updatePadding()V

    .line 432
    invoke-virtual {p0}, Lapp/flux/phone/Main;->refresh()V

    .line 433
    iget-object p1, p0, Lapp/flux/phone/Main;->list:Landroid/widget/ListView;

    invoke-virtual {p1, v0}, Landroid/widget/ListView;->setSelection(I)V

    .line 434
    invoke-virtual {p0}, Lapp/flux/phone/Main;->fadeList()V

    .line 435
    return-void
.end method

.method setReminder(Lapp/flux/phone/Main$P;J)V
    .locals 2

    .line 1108
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    cmp-long v0, p2, v0

    if-gtz v0, :cond_0

    .line 1109
    const-string p1, "Choose a future time"

    invoke-virtual {p0, p1}, Lapp/flux/phone/Main;->toast(Ljava/lang/String;)V

    .line 1110
    return-void

    .line 1112
    :cond_0
    const-class v0, Landroid/app/NotificationManager;

    invoke-virtual {p0, v0}, Lapp/flux/phone/Main;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/NotificationManager;

    .line 1113
    const-string v1, "callback"

    invoke-virtual {v0, v1}, Landroid/app/NotificationManager;->getNotificationChannel(Ljava/lang/String;)Landroid/app/NotificationChannel;

    move-result-object v1

    .line 1114
    invoke-virtual {v0}, Landroid/app/NotificationManager;->areNotificationsEnabled()Z

    move-result v0

    if-eqz v0, :cond_2

    if-eqz v1, :cond_1

    invoke-virtual {v1}, Landroid/app/NotificationChannel;->getImportance()I

    move-result v0

    if-nez v0, :cond_1

    goto :goto_0

    .line 1121
    :cond_1
    iget-object v0, p1, Lapp/flux/phone/Main$P;->name:Ljava/lang/String;

    iget-object p1, p1, Lapp/flux/phone/Main$P;->num:Ljava/lang/String;

    invoke-static {p0, v0, p1, p2, p3}, Lapp/flux/phone/CallbackAlarm;->add(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;J)V

    .line 1122
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "Reminder set \u00b7 "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const/4 v0, 0x3

    invoke-static {v0, v0}, Ljava/text/DateFormat;->getDateTimeInstance(II)Ljava/text/DateFormat;

    move-result-object v0

    new-instance v1, Ljava/util/Date;

    invoke-direct {v1, p2, p3}, Ljava/util/Date;-><init>(J)V

    invoke-virtual {v0, v1}, Ljava/text/DateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lapp/flux/phone/Main;->toast(Ljava/lang/String;)V

    .line 1123
    return-void

    .line 1115
    :cond_2
    :goto_0
    const-string p1, "Enable reminder notifications first"

    invoke-virtual {p0, p1}, Lapp/flux/phone/Main;->toast(Ljava/lang/String;)V

    .line 1116
    nop

    .line 1117
    new-instance p1, Landroid/content/Intent;

    const-string p2, "android.settings.APP_NOTIFICATION_SETTINGS"

    invoke-direct {p1, p2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 1118
    const-string p2, "android.provider.extra.APP_PACKAGE"

    invoke-virtual {p0}, Lapp/flux/phone/Main;->getPackageName()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p1, p2, p3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object p1

    .line 1116
    invoke-virtual {p0, p1}, Lapp/flux/phone/Main;->open(Landroid/content/Intent;)V

    .line 1119
    return-void
.end method

.method shapes()V
    .locals 9

    .line 271
    new-instance v0, Lapp/flux/phone/Main$Sheet;

    const-string v1, "Contact shapes"

    const-string v2, "Applies to contact photos and initials"

    invoke-direct {v0, p0, v1, v2}, Lapp/flux/phone/Main$Sheet;-><init>(Lapp/flux/phone/Main;Ljava/lang/String;Ljava/lang/String;)V

    .line 272
    iget-object v1, p0, Lapp/flux/phone/Main;->prefs:Landroid/content/SharedPreferences;

    const-string v2, "shape"

    const/4 v3, 0x0

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v1

    .line 273
    move v2, v3

    :goto_0
    sget-object v4, Lapp/flux/phone/Monogram;->styles:[Ljava/lang/String;

    array-length v4, v4

    if-lt v2, v4, :cond_0

    .line 292
    invoke-virtual {v0}, Lapp/flux/phone/Main$Sheet;->show()V

    .line 293
    return-void

    .line 274
    :cond_0
    nop

    .line 275
    iget-object v4, v0, Lapp/flux/phone/Main$Sheet;->body:Landroid/widget/LinearLayout;

    invoke-virtual {p0}, Lapp/flux/phone/Main;->row()Landroid/widget/LinearLayout;

    move-result-object v5

    const/16 v6, 0x3e

    const/4 v7, -0x1

    invoke-virtual {p0, v4, v5, v7, v6}, Lapp/flux/phone/Main;->put(Landroid/widget/LinearLayout;Landroid/view/View;II)Landroid/view/View;

    move-result-object v4

    check-cast v4, Landroid/widget/LinearLayout;

    .line 276
    iget v5, p0, Lapp/flux/phone/Main;->SOFT:I

    const/16 v6, 0x12

    invoke-virtual {p0, v4, v5, v6}, Lapp/flux/phone/Main;->bg(Landroid/view/View;II)V

    .line 277
    const/16 v5, 0xe

    invoke-virtual {p0, v4, v5, v3}, Lapp/flux/phone/Main;->pad(Landroid/view/View;II)V

    .line 278
    new-instance v5, Lapp/flux/phone/Monogram;

    const/4 v6, 0x6

    if-ne v2, v6, :cond_1

    const-string v6, "M"

    goto :goto_1

    :cond_1
    const-string v6, "A"

    :goto_1
    const/16 v8, 0x2c

    invoke-direct {v5, p0, v6, v8, v2}, Lapp/flux/phone/Monogram;-><init>(Lapp/flux/phone/Base;Ljava/lang/String;II)V

    invoke-virtual {p0, v4, v5, v8, v8}, Lapp/flux/phone/Main;->put(Landroid/widget/LinearLayout;Landroid/view/View;II)Landroid/view/View;

    .line 279
    const/16 v5, 0x10

    invoke-virtual {p0, v4, v5}, Lapp/flux/phone/Main;->gap(Landroid/widget/LinearLayout;I)V

    .line 280
    sget-object v5, Lapp/flux/phone/Monogram;->styles:[Ljava/lang/String;

    aget-object v5, v5, v2

    const/16 v6, 0x11

    iget v8, p0, Lapp/flux/phone/Main;->FG:I

    invoke-virtual {p0, v5, v6, v8}, Lapp/flux/phone/Main;->left(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v5

    invoke-virtual {p0, v4, v5, v3, v7}, Lapp/flux/phone/Main;->put(Landroid/widget/LinearLayout;Landroid/view/View;II)Landroid/view/View;

    .line 281
    if-ne v2, v1, :cond_2

    const/16 v5, 0x18

    iget v6, p0, Lapp/flux/phone/Main;->accent:I

    const v8, 0xe5ca

    invoke-virtual {p0, v8, v5, v6}, Lapp/flux/phone/Main;->icon(III)Landroid/widget/TextView;

    move-result-object v5

    const/16 v6, 0x22

    invoke-virtual {p0, v4, v5, v6, v7}, Lapp/flux/phone/Main;->put(Landroid/widget/LinearLayout;Landroid/view/View;II)Landroid/view/View;

    .line 282
    :cond_2
    nop

    .line 283
    nop

    .line 284
    new-instance v5, Lapp/flux/phone/Main$$ExternalSyntheticLambda107;

    invoke-direct {v5, p0, v2, v0}, Lapp/flux/phone/Main$$ExternalSyntheticLambda107;-><init>(Lapp/flux/phone/Main;ILapp/flux/phone/Main$Sheet;)V

    .line 282
    invoke-virtual {p0, v4, v5}, Lapp/flux/phone/Main;->click(Landroid/view/View;Ljava/lang/Runnable;)V

    .line 290
    iget-object v4, v0, Lapp/flux/phone/Main$Sheet;->body:Landroid/widget/LinearLayout;

    const/4 v5, 0x5

    invoke-virtual {p0, v4, v5}, Lapp/flux/phone/Main;->gap(Landroid/widget/LinearLayout;I)V

    .line 273
    add-int/lit8 v2, v2, 0x1

    goto :goto_0
.end method

.method shrink(Z)V
    .locals 4

    .line 723
    iget-object v0, p0, Lapp/flux/phone/Main;->fab:Landroid/widget/LinearLayout;

    if-eqz v0, :cond_3

    iget-boolean v0, p0, Lapp/flux/phone/Main;->compact:Z

    if-ne v0, p1, :cond_0

    goto :goto_1

    .line 724
    :cond_0
    iput-boolean p1, p0, Lapp/flux/phone/Main;->compact:Z

    .line 725
    iget-object v0, p0, Lapp/flux/phone/Main;->anim:Landroid/animation/ValueAnimator;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lapp/flux/phone/Main;->anim:Landroid/animation/ValueAnimator;

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->cancel()V

    .line 726
    :cond_1
    const/high16 v0, 0x431c0000    # 156.0f

    invoke-virtual {p0, v0}, Lapp/flux/phone/Main;->d(F)I

    move-result v0

    const/high16 v1, 0x42700000    # 60.0f

    invoke-virtual {p0, v1}, Lapp/flux/phone/Main;->d(F)I

    move-result v1

    sub-int/2addr v0, v1

    int-to-float v0, v0

    .line 727
    iget v1, p0, Lapp/flux/phone/Main;->cut:F

    if-eqz p1, :cond_2

    move p1, v0

    goto :goto_0

    :cond_2
    const/4 p1, 0x0

    :goto_0
    const/4 v2, 0x2

    new-array v2, v2, [F

    const/4 v3, 0x0

    aput v1, v2, v3

    const/4 v1, 0x1

    aput p1, v2, v1

    invoke-static {v2}, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;

    move-result-object p1

    iput-object p1, p0, Lapp/flux/phone/Main;->anim:Landroid/animation/ValueAnimator;

    .line 728
    iget-object p1, p0, Lapp/flux/phone/Main;->anim:Landroid/animation/ValueAnimator;

    const/16 v1, 0xd2
    iget-boolean v2, p0, Lapp/flux/phone/Main;->compact:Z
    if-nez v2, :resize_speed
    const/16 v1, 0xa0
    :resize_speed

    invoke-virtual {p0, v1}, Lapp/flux/phone/Main;->ms(I)I

    move-result v1

    int-to-long v1, v1

    invoke-virtual {p1, v1, v2}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    .line 729
    iget-object p1, p0, Lapp/flux/phone/Main;->anim:Landroid/animation/ValueAnimator;

    sget-object v1, Lapp/flux/phone/Main;->ease:Landroid/view/animation/Interpolator;

    invoke-virtual {p1, v1}, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    .line 730
    iget-object p1, p0, Lapp/flux/phone/Main;->anim:Landroid/animation/ValueAnimator;

    .line 731
    new-instance v1, Lapp/flux/phone/Main$$ExternalSyntheticLambda101;

    invoke-direct {v1, p0, v0}, Lapp/flux/phone/Main$$ExternalSyntheticLambda101;-><init>(Lapp/flux/phone/Main;F)V

    .line 730
    invoke-virtual {p1, v1}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    .line 739
    iget-object p1, p0, Lapp/flux/phone/Main;->anim:Landroid/animation/ValueAnimator;

    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->start()V

    .line 740
    return-void

    .line 723
    :cond_3
    :goto_1
    return-void
.end method

.method simulate(Lapp/flux/phone/Main$P;)V
    .locals 19

    .line 4648
    move-object/from16 v10, p0

    move-object/from16 v2, p1

    if-nez v2, :cond_0

    const-string v0, "Ali Hassan"

    goto :goto_0

    :cond_0
    iget-object v0, v2, Lapp/flux/phone/Main$P;->name:Ljava/lang/String;

    .line 4649
    :goto_0
    if-nez v2, :cond_1

    const-string v1, ""

    goto :goto_1

    :cond_1
    iget-object v1, v2, Lapp/flux/phone/Main$P;->num:Ljava/lang/String;

    .line 4650
    :goto_1
    if-nez v2, :cond_2

    const/4 v3, 0x0

    goto :goto_2

    :cond_2
    iget-object v3, v2, Lapp/flux/phone/Main$P;->photo:Ljava/lang/String;

    .line 4651
    :goto_2
    iget-object v4, v10, Lapp/flux/phone/Main;->prefs:Landroid/content/SharedPreferences;

    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "poster."

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v10, v1}, Lapp/flux/phone/Main;->phoneKey(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-interface {v4, v5, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 4652
    new-instance v11, Landroid/app/Dialog;

    const v5, 0x7f040001

    invoke-direct {v11, v10, v5}, Landroid/app/Dialog;-><init>(Landroid/content/Context;I)V

    .line 4653
    new-instance v12, Landroid/widget/FrameLayout;

    invoke-direct {v12, v10}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 4654
    iget v5, v10, Lapp/flux/phone/Main;->BG:I

    invoke-virtual {v12, v5}, Landroid/widget/FrameLayout;->setBackgroundColor(I)V

    .line 4655
    iget-object v5, v10, Lapp/flux/phone/Main;->prefs:Landroid/content/SharedPreferences;

    new-instance v6, Ljava/lang/StringBuilder;

    const-string v7, "faceMode."

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v10, v1}, Lapp/flux/phone/Main;->phoneKey(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    const/4 v7, 0x0

    invoke-interface {v5, v6, v7}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v5

    .line 4656
    const/4 v6, 0x1

    if-nez v5, :cond_3

    iget-object v5, v10, Lapp/flux/phone/Main;->prefs:Landroid/content/SharedPreferences;

    const-string v8, "cover"

    invoke-interface {v5, v8, v7}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v5

    goto :goto_3

    :cond_3
    if-ne v5, v6, :cond_4

    move v5, v6

    goto :goto_3

    :cond_4
    move v5, v7

    .line 4658
    :goto_3
    if-nez v5, :cond_5

    iget-object v8, v10, Lapp/flux/phone/Main;->prefs:Landroid/content/SharedPreferences;

    const-string v9, "blur"

    invoke-interface {v8, v9, v7}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v8

    if-eqz v8, :cond_5

    move v8, v6

    goto :goto_4

    :cond_5
    move v8, v7

    .line 4660
    :goto_4
    if-eqz v2, :cond_7

    if-eqz v4, :cond_6

    if-nez v5, :cond_7

    if-nez v8, :cond_7

    invoke-static {v4, v3}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_7

    .line 4659
    :cond_6
    move v9, v7

    goto :goto_5

    :cond_7
    move v9, v6

    .line 4661
    :goto_5
    new-instance v13, Landroid/widget/ImageView;

    invoke-direct {v13, v10}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 4662
    new-instance v14, Landroid/view/View;

    invoke-direct {v14, v10}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 4663
    if-eqz v9, :cond_9

    .line 4664
    invoke-virtual {v12, v13}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;)V

    .line 4665
    invoke-virtual {v12, v14}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;)V

    .line 4666
    if-eqz v5, :cond_8

    const/high16 v15, 0x45000000    # 2048.0f

    goto :goto_6

    :cond_8
    const/high16 v15, -0x78000000

    :goto_6
    invoke-virtual {v14, v15}, Landroid/view/View;->setBackgroundColor(I)V

    .line 4668
    :cond_9
    iget-object v15, v10, Lapp/flux/phone/Main;->prefs:Landroid/content/SharedPreferences;

    const-string v6, "edge"

    invoke-interface {v15, v6, v7}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v6

    if-eqz v6, :cond_a

    new-instance v6, Lapp/flux/phone/Motion$Edge;

    invoke-direct {v6, v10}, Lapp/flux/phone/Motion$Edge;-><init>(Lapp/flux/phone/Base;)V

    invoke-virtual {v12, v6}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;)V

    .line 4669
    :cond_a
    new-instance v6, Landroid/widget/ScrollView;

    invoke-direct {v6, v10}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    .line 4670
    const/4 v15, 0x1

    invoke-virtual {v6, v15}, Landroid/widget/ScrollView;->setFillViewport(Z)V

    .line 4671
    invoke-virtual {v12, v6}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;)V

    .line 4672
    invoke-virtual/range {p0 .. p0}, Lapp/flux/phone/Main;->col()Landroid/widget/LinearLayout;

    move-result-object v15

    .line 4673
    invoke-virtual {v6, v15}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    .line 4674
    nop

    .line 4675
    new-instance v7, Lapp/flux/phone/Main$$ExternalSyntheticLambda161;

    invoke-direct {v7, v10}, Lapp/flux/phone/Main$$ExternalSyntheticLambda161;-><init>(Lapp/flux/phone/Main;)V

    .line 4674
    invoke-virtual {v6, v7}, Landroid/widget/ScrollView;->setOnApplyWindowInsetsListener(Landroid/view/View$OnApplyWindowInsetsListener;)V

    .line 4681
    iget v6, v10, Lapp/flux/phone/Main;->CARD:I

    invoke-virtual {v11}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v7, Lapp/flux/phone/Main$$ExternalSyntheticLambda162;

    invoke-direct {v7, v11}, Lapp/flux/phone/Main$$ExternalSyntheticLambda162;-><init>(Landroid/app/Dialog;)V

    const-string v2, "Exit simulation"

    move-object/from16 v17, v12

    const v12, 0xe5cd

    invoke-virtual {v10, v2, v12, v6, v7}, Lapp/flux/phone/Main;->pill(Ljava/lang/String;IILjava/lang/Runnable;)Landroid/widget/LinearLayout;

    move-result-object v2

    const/16 v6, 0xbe

    const/16 v7, 0x30

    invoke-virtual {v10, v15, v2, v6, v7}, Lapp/flux/phone/Main;->put(Landroid/widget/LinearLayout;Landroid/view/View;II)Landroid/view/View;

    .line 4682
    iget-object v2, v10, Lapp/flux/phone/Main;->prefs:Landroid/content/SharedPreferences;

    const-string v6, "nameOffset"

    const/16 v7, 0xc

    invoke-interface {v2, v6, v7}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v2

    invoke-virtual {v10, v15, v2}, Lapp/flux/phone/Main;->gap(Landroid/widget/LinearLayout;I)V

    .line 4683
    iget-object v2, v10, Lapp/flux/phone/Main;->prefs:Landroid/content/SharedPreferences;

    const-string v6, "nameSize"

    const/16 v7, 0x24

    invoke-interface {v2, v6, v7}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v2

    .line 4684
    const/4 v12, -0x1

    if-eqz v9, :cond_b

    move v6, v12

    goto :goto_7

    :cond_b
    iget v6, v10, Lapp/flux/phone/Main;->FG:I

    :goto_7
    invoke-virtual {v10, v0, v2, v6}, Lapp/flux/phone/Main;->txt(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v6

    add-int/lit8 v7, v2, 0x14

    invoke-virtual {v10, v15, v6, v12, v7}, Lapp/flux/phone/Main;->put(Landroid/widget/LinearLayout;Landroid/view/View;II)Landroid/view/View;

    move-result-object v6

    move-object v7, v6

    check-cast v7, Landroid/widget/TextView;

    .line 4685
    const/16 v6, 0x10

    const/4 v12, 0x2

    move-object/from16 v18, v14

    const/4 v14, 0x1

    invoke-virtual {v7, v6, v2, v14, v12}, Landroid/widget/TextView;->setAutoSizeTextTypeUniformWithConfiguration(IIII)V

    .line 4686
    const/16 v2, 0xf

    invoke-virtual {v7}, Landroid/widget/TextView;->getCurrentTextColor()I

    move-result v6

    const-string v12, "Incoming call preview"

    invoke-virtual {v10, v12, v2, v6}, Lapp/flux/phone/Main;->txt(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v2

    const/16 v6, 0x20

    const/4 v12, -0x1

    invoke-virtual {v10, v15, v2, v12, v6}, Lapp/flux/phone/Main;->put(Landroid/widget/LinearLayout;Landroid/view/View;II)Landroid/view/View;

    .line 4687
    new-instance v2, Landroid/widget/FrameLayout;

    invoke-direct {v2, v10}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    const/4 v6, 0x0

    invoke-virtual {v10, v15, v2, v12, v6}, Lapp/flux/phone/Main;->put(Landroid/widget/LinearLayout;Landroid/view/View;II)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/FrameLayout;

    .line 4688
    const/4 v12, 0x1

    new-array v12, v12, [Lapp/flux/phone/Monogram;

    .line 4689
    if-nez v5, :cond_d

    .line 4690
    iget-object v5, v10, Lapp/flux/phone/Main;->prefs:Landroid/content/SharedPreferences;

    iget-object v14, v10, Lapp/flux/phone/Main;->prefs:Landroid/content/SharedPreferences;

    move-object/from16 v16, v7

    const-string v7, "shape"

    invoke-interface {v14, v7, v6}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v7

    const-string v6, "incomingShape"

    invoke-interface {v5, v6, v7}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v5

    .line 4692
    nop

    .line 4693
    const/4 v6, 0x6

    if-ne v5, v6, :cond_c

    new-instance v5, Ljava/util/Random;

    invoke-direct {v5}, Ljava/util/Random;-><init>()V

    const/4 v6, 0x7

    invoke-virtual {v5, v6}, Ljava/util/Random;->nextInt(I)I

    move-result v5

    const/4 v6, -0x1

    invoke-static {v6, v5}, Lapp/flux/phone/Ring;->nextShape(II)I

    move-result v5

    .line 4692
    :cond_c
    const/16 v6, 0xb0

    invoke-virtual {v10, v0, v3, v6, v5}, Lapp/flux/phone/Main;->avatar(Ljava/lang/String;Ljava/lang/String;II)Lapp/flux/phone/Monogram;

    move-result-object v0

    .line 4691
    nop

    .line 4694
    const/4 v3, 0x0

    aput-object v0, v12, v3

    .line 4695
    new-instance v3, Lapp/flux/phone/Motion$Signal;

    invoke-direct {v3, v10, v0}, Lapp/flux/phone/Motion$Signal;-><init>(Lapp/flux/phone/Base;Lapp/flux/phone/Monogram;)V

    new-instance v5, Landroid/widget/FrameLayout$LayoutParams;

    const/high16 v6, 0x43520000    # 210.0f

    invoke-virtual {v10, v6}, Lapp/flux/phone/Main;->d(F)I

    move-result v7

    invoke-virtual {v10, v6}, Lapp/flux/phone/Main;->d(F)I

    move-result v6

    const/16 v14, 0x11

    invoke-direct {v5, v7, v6, v14}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    invoke-virtual {v2, v3, v5}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 4696
    new-instance v3, Landroid/widget/FrameLayout$LayoutParams;

    const/high16 v5, 0x43300000    # 176.0f

    invoke-virtual {v10, v5}, Lapp/flux/phone/Main;->d(F)I

    move-result v6

    invoke-virtual {v10, v5}, Lapp/flux/phone/Main;->d(F)I

    move-result v5

    invoke-direct {v3, v6, v5, v14}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    invoke-virtual {v2, v0, v3}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    goto :goto_8

    .line 4689
    :cond_d
    move-object/from16 v16, v7

    .line 4698
    :goto_8
    iget v0, v10, Lapp/flux/phone/Main;->CARD:I

    new-instance v2, Lapp/flux/phone/Main$$ExternalSyntheticLambda163;

    invoke-direct {v2, v10}, Lapp/flux/phone/Main$$ExternalSyntheticLambda163;-><init>(Lapp/flux/phone/Main;)V

    const-string v3, "Message"

    const v5, 0xe0c9

    invoke-virtual {v10, v3, v5, v0, v2}, Lapp/flux/phone/Main;->pill(Ljava/lang/String;IILjava/lang/Runnable;)Landroid/widget/LinearLayout;

    move-result-object v0

    const/16 v2, 0x9e

    const/16 v3, 0x2e

    invoke-virtual {v10, v15, v0, v2, v3}, Lapp/flux/phone/Main;->put(Landroid/widget/LinearLayout;Landroid/view/View;II)Landroid/view/View;

    .line 4699
    const/16 v0, 0x12

    invoke-virtual {v10, v15, v0}, Lapp/flux/phone/Main;->gap(Landroid/widget/LinearLayout;I)V

    .line 4700
    nop

    .line 4701
    nop

    .line 4702
    iget-object v0, v10, Lapp/flux/phone/Main;->prefs:Landroid/content/SharedPreferences;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "layout."

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v10, v1}, Lapp/flux/phone/Main;->phoneKey(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual/range {p0 .. p0}, Lapp/flux/phone/Main;->ringMode()I

    move-result v2

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    .line 4703
    new-instance v1, Lapp/flux/phone/Main$$ExternalSyntheticLambda164;

    invoke-direct {v1, v10, v11}, Lapp/flux/phone/Main$$ExternalSyntheticLambda164;-><init>(Lapp/flux/phone/Main;Landroid/app/Dialog;)V

    .line 4707
    new-instance v2, Lapp/flux/phone/Main$$ExternalSyntheticLambda165;

    invoke-direct {v2, v10, v11}, Lapp/flux/phone/Main$$ExternalSyntheticLambda165;-><init>(Lapp/flux/phone/Main;Landroid/app/Dialog;)V

    .line 4700
    invoke-virtual {v10, v15, v0, v1, v2}, Lapp/flux/phone/Main;->ringActions(Landroid/widget/LinearLayout;ILjava/lang/Runnable;Ljava/lang/Runnable;)V

    .line 4711
    if-eqz v9, :cond_e

    .line 4712
    sget-object v14, Lapp/flux/phone/Main;->pool:Ljava/util/concurrent/ExecutorService;

    .line 4713
    new-instance v15, Lapp/flux/phone/Main$$ExternalSyntheticLambda166;

    move-object v0, v15

    move-object/from16 v1, p0

    move-object/from16 v2, p1

    move-object v3, v4

    move v4, v8

    move-object v5, v11

    move-object v6, v13

    move-object/from16 v9, v16

    move-object v7, v12

    move-object/from16 v8, v18

    invoke-direct/range {v0 .. v9}, Lapp/flux/phone/Main$$ExternalSyntheticLambda166;-><init>(Lapp/flux/phone/Main;Lapp/flux/phone/Main$P;Ljava/lang/String;ZLandroid/app/Dialog;Landroid/widget/ImageView;[Lapp/flux/phone/Monogram;Landroid/view/View;Landroid/widget/TextView;)V

    .line 4712
    invoke-interface {v14, v15}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 4731
    :cond_e
    move-object/from16 v0, v17

    invoke-virtual {v11, v0}, Landroid/app/Dialog;->setContentView(Landroid/view/View;)V

    .line 4732
    invoke-virtual {v11}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v10, v0}, Lapp/flux/phone/Main;->sheetWindow(Landroid/view/Window;)V

    .line 4733
    invoke-virtual {v11}, Landroid/app/Dialog;->show()V

    .line 4734
    invoke-virtual {v11}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    const/4 v1, -0x1

    invoke-virtual {v0, v1, v1}, Landroid/view/Window;->setLayout(II)V

    .line 4735
    return-void
.end method

.method slider(Lapp/flux/phone/Main$Sheet;Ljava/lang/String;Ljava/lang/String;IIIILjava/lang/String;Ljava/lang/Runnable;)V
    .locals 12

    .line 4437
    move-object v8, p0

    move-object v9, p1

    move-object v0, p2

    move-object v5, p3

    iget-object v1, v9, Lapp/flux/phone/Main$Sheet;->body:Landroid/widget/LinearLayout;

    invoke-virtual {p0}, Lapp/flux/phone/Main;->col()Landroid/widget/LinearLayout;

    move-result-object v2

    const/16 v3, 0x56

    const/4 v4, -0x1

    invoke-virtual {p0, v1, v2, v4, v3}, Lapp/flux/phone/Main;->put(Landroid/widget/LinearLayout;Landroid/view/View;II)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/LinearLayout;

    .line 4438
    iget v2, v8, Lapp/flux/phone/Main;->CARD:I

    const/16 v3, 0x12

    invoke-virtual {p0, v1, v2, v3}, Lapp/flux/phone/Main;->bg(Landroid/view/View;II)V

    .line 4439
    const/16 v2, 0xc

    const/4 v3, 0x4

    invoke-virtual {p0, v1, v2, v3}, Lapp/flux/phone/Main;->pad(Landroid/view/View;II)V

    .line 4440
    invoke-virtual {p0}, Lapp/flux/phone/Main;->row()Landroid/widget/LinearLayout;

    move-result-object v2

    const/16 v3, 0x24

    invoke-virtual {p0, v1, v2, v4, v3}, Lapp/flux/phone/Main;->put(Landroid/widget/LinearLayout;Landroid/view/View;II)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/LinearLayout;

    .line 4441
    const/16 v3, 0xf

    iget v6, v8, Lapp/flux/phone/Main;->FG:I

    invoke-virtual {p0, p2, v3, v6}, Lapp/flux/phone/Main;->left(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v3

    const/4 v6, 0x0

    invoke-virtual {p0, v2, v3, v6, v4}, Lapp/flux/phone/Main;->put(Landroid/widget/LinearLayout;Landroid/view/View;II)Landroid/view/View;

    .line 4442
    iget-object v3, v8, Lapp/flux/phone/Main;->prefs:Landroid/content/SharedPreferences;

    move/from16 v6, p4

    invoke-interface {v3, p3, v6}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v3

    .line 4444
    nop

    .line 4445
    nop

    .line 4446
    const-string v6, "stroke"

    invoke-virtual {p3, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_0

    new-instance v6, Ljava/lang/StringBuilder;

    int-to-float v7, v3

    const/high16 v10, 0x41200000    # 10.0f

    div-float/2addr v7, v10

    invoke-static {v7}, Ljava/lang/String;->valueOf(F)Ljava/lang/String;

    move-result-object v7

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v7, " dp"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    move-object/from16 v7, p8

    goto :goto_0

    :cond_0
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-static {v3}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v7

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    move-object/from16 v7, p8

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    :goto_0
    const/16 v10, 0xe

    iget v11, v8, Lapp/flux/phone/Main;->accent:I

    invoke-virtual {p0, v6, v10, v11}, Lapp/flux/phone/Main;->txt(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v6

    .line 4447
    nop

    .line 4448
    nop

    .line 4444
    const/16 v10, 0x54

    invoke-virtual {p0, v2, v6, v10, v4}, Lapp/flux/phone/Main;->put(Landroid/widget/LinearLayout;Landroid/view/View;II)Landroid/view/View;

    move-result-object v2

    move-object v6, v2

    check-cast v6, Landroid/widget/TextView;

    .line 4443
    nop

    .line 4449
    new-instance v2, Landroid/widget/SeekBar;

    invoke-direct {v2, p0}, Landroid/widget/SeekBar;-><init>(Landroid/content/Context;)V

    const/16 v10, 0x28

    invoke-virtual {p0, v1, v2, v4, v10}, Lapp/flux/phone/Main;->put(Landroid/widget/LinearLayout;Landroid/view/View;II)Landroid/view/View;

    move-result-object v1

    move-object v10, v1

    check-cast v10, Landroid/widget/SeekBar;

    .line 4450
    invoke-virtual {v10, p2}, Landroid/widget/SeekBar;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 4451
    sub-int v0, p6, p5

    div-int v0, v0, p7

    invoke-virtual {v10, v0}, Landroid/widget/SeekBar;->setMax(I)V

    .line 4452
    sub-int v3, v3, p5

    div-int v3, v3, p7

    invoke-virtual {v10, v3}, Landroid/widget/SeekBar;->setProgress(I)V

    .line 4453
    iget v0, v8, Lapp/flux/phone/Main;->accent:I

    invoke-static {v0}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object v0

    invoke-virtual {v10, v0}, Landroid/widget/SeekBar;->setProgressTintList(Landroid/content/res/ColorStateList;)V

    .line 4454
    iget v0, v8, Lapp/flux/phone/Main;->accent:I

    invoke-static {v0}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object v0

    invoke-virtual {v10, v0}, Landroid/widget/SeekBar;->setThumbTintList(Landroid/content/res/ColorStateList;)V

    .line 4455
    nop

    .line 4456
    new-instance v11, Lapp/flux/phone/Main$13;

    move-object v0, v11

    move-object v1, p0

    move/from16 v2, p5

    move/from16 v3, p7

    move-object v4, v6

    move-object v5, p3

    move-object/from16 v6, p8

    move-object/from16 v7, p9

    invoke-direct/range {v0 .. v7}, Lapp/flux/phone/Main$13;-><init>(Lapp/flux/phone/Main;IILandroid/widget/TextView;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)V

    .line 4455
    invoke-virtual {v10, v11}, Landroid/widget/SeekBar;->setOnSeekBarChangeListener(Landroid/widget/SeekBar$OnSeekBarChangeListener;)V

    .line 4469
    iget-object v0, v9, Lapp/flux/phone/Main$Sheet;->body:Landroid/widget/LinearLayout;

    const/4 v1, 0x5

    invoke-virtual {p0, v0, v1}, Lapp/flux/phone/Main;->gap(Landroid/widget/LinearLayout;I)V

    .line 4470
    return-void
.end method

.method spacing()V
    .locals 20

    .line 1354
    move-object/from16 v8, p0

    new-instance v9, Lapp/flux/phone/Main$Sheet;

    const-string v0, "List spacing"

    const-string v1, "Adjust Recents and Contacts"

    invoke-direct {v9, v8, v0, v1}, Lapp/flux/phone/Main$Sheet;-><init>(Lapp/flux/phone/Main;Ljava/lang/String;Ljava/lang/String;)V

    .line 1355
    iget-object v0, v8, Lapp/flux/phone/Main;->prefs:Landroid/content/SharedPreferences;

    const-string v1, "denseList"

    const/4 v10, 0x0

    invoke-interface {v0, v1, v10}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v11

    .line 1356
    nop

    .line 1357
    iget-object v0, v8, Lapp/flux/phone/Main;->prefs:Landroid/content/SharedPreferences;

    const-string v1, "rowStyle"

    invoke-interface {v0, v1, v10}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    const/16 v1, 0x3e

    const-string v2, "height"

    const/4 v12, 0x2

    if-ne v0, v12, :cond_0

    move v0, v1

    goto :goto_0

    :cond_0
    const/16 v0, 0x4c

    const/16 v3, 0x40

    invoke-virtual {v8, v2, v0, v3}, Lapp/flux/phone/Main;->dim(Ljava/lang/String;II)I

    move-result v0

    .line 1358
    :goto_0
    const/16 v3, 0x36

    const/16 v4, 0x2a

    const-string v5, "avatar"

    invoke-virtual {v8, v5, v3, v4}, Lapp/flux/phone/Main;->dim(Ljava/lang/String;II)I

    move-result v3

    .line 1359
    const-string v4, "space"

    const/4 v13, 0x1

    invoke-virtual {v8, v4, v12, v13}, Lapp/flux/phone/Main;->dim(Ljava/lang/String;II)I

    move-result v6

    filled-new-array {v0, v3, v6}, [I

    move-result-object v14

    .line 1356
    nop

    .line 1361
    iget-object v0, v9, Lapp/flux/phone/Main$Sheet;->body:Landroid/widget/LinearLayout;

    invoke-virtual/range {p0 .. p0}, Lapp/flux/phone/Main;->row()Landroid/widget/LinearLayout;

    move-result-object v3

    const/4 v15, -0x1

    const/16 v7, 0x30

    invoke-virtual {v8, v0, v3, v15, v7}, Lapp/flux/phone/Main;->put(Landroid/widget/LinearLayout;Landroid/view/View;II)Landroid/view/View;

    move-result-object v0

    move-object v6, v0

    check-cast v6, Landroid/widget/LinearLayout;

    .line 1362
    filled-new-array {v2, v5, v4}, [Ljava/lang/String;

    move-result-object v5

    const-string v0, "Avatar"

    const-string v2, "Gap"

    const-string v3, "Row height"

    filled-new-array {v3, v0, v2}, [Ljava/lang/String;

    move-result-object v16

    .line 1363
    const/4 v4, 0x3

    new-array v3, v4, [I

    aput v1, v3, v10

    const/16 v0, 0x24

    aput v0, v3, v13

    const/16 v0, 0x62

    const/16 v1, 0x3c

    const/16 v2, 0xc

    filled-new-array {v0, v1, v2}, [I

    move-result-object v1

    .line 1364
    new-array v0, v4, [Landroid/widget/TextView;

    .line 1365
    iget-object v4, v9, Lapp/flux/phone/Main$Sheet;->body:Landroid/widget/LinearLayout;

    invoke-virtual/range {p0 .. p0}, Lapp/flux/phone/Main;->row()Landroid/widget/LinearLayout;

    move-result-object v7

    aget v12, v14, v10

    invoke-virtual {v8, v4, v7, v15, v12}, Lapp/flux/phone/Main;->put(Landroid/widget/LinearLayout;Landroid/view/View;II)Landroid/view/View;

    move-result-object v4

    check-cast v4, Landroid/widget/LinearLayout;

    .line 1366
    iget v7, v8, Lapp/flux/phone/Main;->CARD:I

    const/16 v12, 0x16

    invoke-virtual {v8, v4, v7, v12}, Lapp/flux/phone/Main;->bg(Landroid/view/View;II)V

    .line 1367
    const-string v7, "A"

    iget v12, v8, Lapp/flux/phone/Main;->FG:I

    const/16 v10, 0x12

    invoke-virtual {v8, v7, v10, v12}, Lapp/flux/phone/Main;->txt(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v7

    aget v12, v14, v13

    aget v15, v14, v13

    invoke-virtual {v8, v4, v7, v12, v15}, Lapp/flux/phone/Main;->put(Landroid/widget/LinearLayout;Landroid/view/View;II)Landroid/view/View;

    move-result-object v7

    check-cast v7, Landroid/widget/TextView;

    .line 1368
    iget v12, v8, Lapp/flux/phone/Main;->SOFT:I

    const/16 v15, 0x20

    invoke-virtual {v8, v7, v12, v15}, Lapp/flux/phone/Main;->bg(Landroid/view/View;II)V

    .line 1369
    invoke-virtual {v8, v4, v2}, Lapp/flux/phone/Main;->gap(Landroid/widget/LinearLayout;I)V

    .line 1370
    const-string v12, "Ali Hassan"

    iget v15, v8, Lapp/flux/phone/Main;->FG:I

    invoke-virtual {v8, v12, v10, v15}, Lapp/flux/phone/Main;->left(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v10

    const/4 v12, -0x1

    const/4 v15, 0x0

    invoke-virtual {v8, v4, v10, v15, v12}, Lapp/flux/phone/Main;->put(Landroid/widget/LinearLayout;Landroid/view/View;II)Landroid/view/View;

    .line 1371
    const v10, 0xe0b0

    iget v13, v8, Lapp/flux/phone/Main;->accent:I

    const/16 v2, 0x16

    invoke-virtual {v8, v10, v2, v13}, Lapp/flux/phone/Main;->icon(III)Landroid/widget/TextView;

    move-result-object v2

    const/16 v10, 0x2c

    invoke-virtual {v8, v4, v2, v10, v12}, Lapp/flux/phone/Main;->put(Landroid/widget/LinearLayout;Landroid/view/View;II)Landroid/view/View;

    .line 1372
    const/16 v2, 0xc

    invoke-virtual {v8, v4, v2, v15}, Lapp/flux/phone/Main;->pad(Landroid/view/View;II)V

    .line 1373
    iget-object v2, v9, Lapp/flux/phone/Main$Sheet;->body:Landroid/widget/LinearLayout;

    new-instance v12, Landroid/widget/Space;

    invoke-direct {v12, v8}, Landroid/widget/Space;-><init>(Landroid/content/Context;)V

    const/4 v13, 0x2

    aget v15, v14, v13

    const/4 v13, 0x1

    invoke-virtual {v8, v2, v12, v13, v15}, Lapp/flux/phone/Main;->put(Landroid/widget/LinearLayout;Landroid/view/View;II)Landroid/view/View;

    move-result-object v12

    .line 1374
    iget-object v2, v9, Lapp/flux/phone/Main$Sheet;->body:Landroid/widget/LinearLayout;

    new-instance v13, Landroid/view/View;

    invoke-direct {v13, v8}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    const/16 v15, 0x14

    const/4 v10, -0x1

    invoke-virtual {v8, v2, v13, v10, v15}, Lapp/flux/phone/Main;->put(Landroid/widget/LinearLayout;Landroid/view/View;II)Landroid/view/View;

    move-result-object v2

    .line 1375
    iget v10, v8, Lapp/flux/phone/Main;->CARD:I

    const/16 v13, 0x8

    invoke-virtual {v8, v2, v10, v13}, Lapp/flux/phone/Main;->bg(Landroid/view/View;II)V

    .line 1377
    new-instance v10, Lapp/flux/phone/Main$$ExternalSyntheticLambda170;

    move-object v13, v0

    move-object v0, v10

    move-object v15, v1

    move-object/from16 v1, p0

    move-object v2, v14

    move-object/from16 v17, v15

    move-object v15, v3

    move-object v3, v13

    move-object/from16 v18, v13

    const/4 v13, 0x3

    move-object/from16 v19, v5

    move-object v5, v7

    move-object v7, v6

    move-object v6, v12

    move-object v12, v7

    move-object v7, v9

    invoke-direct/range {v0 .. v7}, Lapp/flux/phone/Main$$ExternalSyntheticLambda170;-><init>(Lapp/flux/phone/Main;[I[Landroid/widget/TextView;Landroid/widget/LinearLayout;Landroid/widget/TextView;Landroid/view/View;Lapp/flux/phone/Main$Sheet;)V

    .line 1376
    nop

    .line 1385
    const/4 v0, 0x0

    :goto_1
    if-lt v0, v13, :cond_5

    .line 1415
    const/4 v0, 0x1

    new-array v1, v0, [Z

    const/4 v0, 0x0

    aput-boolean v11, v1, v0

    .line 1416
    const/4 v15, 0x0

    :goto_2
    const/4 v2, 0x2

    if-lt v15, v2, :cond_1

    .line 1435
    invoke-interface {v10}, Ljava/lang/Runnable;->run()V

    .line 1436
    nop

    .line 1437
    nop

    .line 1438
    nop

    .line 1439
    new-instance v0, Lapp/flux/phone/Main$$ExternalSyntheticLambda174;

    move-object/from16 v3, v19

    invoke-direct {v0, v8, v1, v3, v14}, Lapp/flux/phone/Main$$ExternalSyntheticLambda174;-><init>(Lapp/flux/phone/Main;[Z[Ljava/lang/String;[I)V

    .line 1436
    const v1, 0xe5ca

    const-string v2, "Apply spacing"

    invoke-virtual {v9, v1, v2, v0}, Lapp/flux/phone/Main$Sheet;->item(ILjava/lang/String;Ljava/lang/Runnable;)V

    .line 1445
    invoke-virtual {v9}, Lapp/flux/phone/Main$Sheet;->show()V

    .line 1446
    return-void

    .line 1417
    :cond_1
    move-object/from16 v3, v19

    const/4 v4, 0x1

    if-ne v15, v4, :cond_2

    move v0, v4

    goto :goto_3

    :cond_2
    const/4 v0, 0x0

    .line 1418
    :goto_3
    nop

    .line 1419
    nop

    .line 1420
    nop

    .line 1421
    if-eqz v0, :cond_3

    const-string v5, "Compact"

    goto :goto_4

    :cond_3
    const-string v5, "Standard"

    .line 1422
    :goto_4
    nop

    .line 1423
    iget v6, v8, Lapp/flux/phone/Main;->SOFT:I

    .line 1424
    new-instance v7, Lapp/flux/phone/Main$$ExternalSyntheticLambda173;

    invoke-direct {v7, v1, v0, v14, v10}, Lapp/flux/phone/Main$$ExternalSyntheticLambda173;-><init>([ZZ[ILjava/lang/Runnable;)V

    .line 1420
    const/4 v0, 0x0

    invoke-virtual {v8, v5, v0, v6, v7}, Lapp/flux/phone/Main;->pill(Ljava/lang/String;IILjava/lang/Runnable;)Landroid/widget/LinearLayout;

    move-result-object v5

    .line 1431
    nop

    .line 1432
    nop

    .line 1418
    const/16 v6, 0x2c

    invoke-virtual {v8, v12, v5, v0, v6}, Lapp/flux/phone/Main;->put(Landroid/widget/LinearLayout;Landroid/view/View;II)Landroid/view/View;

    .line 1433
    if-nez v15, :cond_4

    const/4 v0, 0x6

    invoke-virtual {v8, v12, v0}, Lapp/flux/phone/Main;->gap(Landroid/widget/LinearLayout;I)V

    .line 1416
    :cond_4
    add-int/lit8 v15, v15, 0x1

    move-object/from16 v19, v3

    goto :goto_2

    .line 1386
    :cond_5
    move-object/from16 v3, v19

    const/4 v2, 0x2

    const/4 v4, 0x1

    const/16 v6, 0x2c

    .line 1387
    iget-object v1, v9, Lapp/flux/phone/Main$Sheet;->body:Landroid/widget/LinearLayout;

    invoke-virtual/range {p0 .. p0}, Lapp/flux/phone/Main;->row()Landroid/widget/LinearLayout;

    move-result-object v5

    const/16 v7, 0x38

    const/4 v2, -0x1

    invoke-virtual {v8, v1, v5, v2, v7}, Lapp/flux/phone/Main;->put(Landroid/widget/LinearLayout;Landroid/view/View;II)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/LinearLayout;

    .line 1388
    aget-object v5, v16, v0

    const/16 v7, 0xf

    iget v4, v8, Lapp/flux/phone/Main;->FG:I

    invoke-virtual {v8, v5, v7, v4}, Lapp/flux/phone/Main;->left(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v4

    const/4 v5, 0x0

    invoke-virtual {v8, v1, v4, v5, v2}, Lapp/flux/phone/Main;->put(Landroid/widget/LinearLayout;Landroid/view/View;II)Landroid/view/View;

    .line 1389
    nop

    .line 1390
    nop

    .line 1391
    nop

    .line 1392
    nop

    .line 1393
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v4, "Reduce "

    invoke-direct {v2, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    aget-object v4, v16, v0

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 1394
    iget v4, v8, Lapp/flux/phone/Main;->accent:I

    .line 1395
    new-instance v7, Lapp/flux/phone/Main$$ExternalSyntheticLambda171;

    invoke-direct {v7, v14, v0, v15, v10}, Lapp/flux/phone/Main$$ExternalSyntheticLambda171;-><init>([II[ILjava/lang/Runnable;)V

    .line 1391
    const v5, 0xe15b

    invoke-virtual {v8, v5, v2, v4, v7}, Lapp/flux/phone/Main;->btn(ILjava/lang/String;ILjava/lang/Runnable;)Landroid/widget/TextView;

    move-result-object v2

    .line 1399
    nop

    .line 1400
    nop

    .line 1389
    const/16 v4, 0x30

    invoke-virtual {v8, v1, v2, v4, v4}, Lapp/flux/phone/Main;->put(Landroid/widget/LinearLayout;Landroid/view/View;II)Landroid/view/View;

    .line 1401
    const/16 v2, 0xe

    iget v5, v8, Lapp/flux/phone/Main;->DIM:I

    const-string v7, ""

    invoke-virtual {v8, v7, v2, v5}, Lapp/flux/phone/Main;->txt(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v2

    const/16 v5, 0x3a

    const/4 v7, -0x1

    invoke-virtual {v8, v1, v2, v5, v7}, Lapp/flux/phone/Main;->put(Landroid/widget/LinearLayout;Landroid/view/View;II)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/TextView;

    aput-object v2, v18, v0

    .line 1402
    nop

    .line 1403
    nop

    .line 1404
    nop

    .line 1405
    nop

    .line 1406
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v5, "Increase "

    invoke-direct {v2, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    aget-object v5, v16, v0

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 1407
    iget v5, v8, Lapp/flux/phone/Main;->accent:I

    .line 1408
    new-instance v6, Lapp/flux/phone/Main$$ExternalSyntheticLambda172;

    move-object/from16 v7, v17

    invoke-direct {v6, v14, v0, v7, v10}, Lapp/flux/phone/Main$$ExternalSyntheticLambda172;-><init>([II[ILjava/lang/Runnable;)V

    .line 1404
    const v13, 0xe145

    invoke-virtual {v8, v13, v2, v5, v6}, Lapp/flux/phone/Main;->btn(ILjava/lang/String;ILjava/lang/Runnable;)Landroid/widget/TextView;

    move-result-object v2

    .line 1412
    nop

    .line 1413
    nop

    .line 1402
    invoke-virtual {v8, v1, v2, v4, v4}, Lapp/flux/phone/Main;->put(Landroid/widget/LinearLayout;Landroid/view/View;II)Landroid/view/View;

    .line 1385
    add-int/lit8 v0, v0, 0x1

    const/4 v13, 0x3

    goto/16 :goto_1
.end method

.method speed(Ljava/lang/String;)V
    .locals 3

    .line 1154
    iget-object v0, p0, Lapp/flux/phone/Main;->prefs:Landroid/content/SharedPreferences;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "speed"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, ""

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 1155
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 1156
    invoke-virtual {p0, p1}, Lapp/flux/phone/Main;->assign(Ljava/lang/String;)V

    .line 1157
    return-void

    .line 1159
    :cond_0
    iget-object p1, p0, Lapp/flux/phone/Main;->padDialog:Landroid/app/Dialog;

    if-eqz p1, :cond_1

    iget-object p1, p0, Lapp/flux/phone/Main;->padDialog:Landroid/app/Dialog;

    invoke-virtual {p1}, Landroid/app/Dialog;->dismiss()V

    .line 1160
    :cond_1
    invoke-virtual {p0, v0}, Lapp/flux/phone/Main;->dial(Ljava/lang/String;)V

    .line 1161
    return-void
.end method

.method speedSettings(Lapp/flux/phone/Main$P;)V
    .locals 6

    .line 1165
    new-instance v0, Lapp/flux/phone/Main$Sheet;

    .line 1166
    nop

    .line 1167
    if-nez p1, :cond_0

    const-string v1, "Hold a key from 2 to 9 to call"

    goto :goto_0

    :cond_0
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Choose a key for "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p1, Lapp/flux/phone/Main$P;->name:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 1165
    :goto_0
    const-string v2, "Speed dial"

    invoke-direct {v0, p0, v2, v1}, Lapp/flux/phone/Main$Sheet;-><init>(Lapp/flux/phone/Main;Ljava/lang/String;Ljava/lang/String;)V

    .line 1164
    nop

    .line 1168
    const/4 v1, 0x2

    :goto_1
    const/16 v2, 0x9

    if-le v1, v2, :cond_1

    .line 1193
    invoke-virtual {v0}, Lapp/flux/phone/Main$Sheet;->show()V

    .line 1194
    return-void

    .line 1169
    :cond_1
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    iget-object v3, p0, Lapp/flux/phone/Main;->prefs:Landroid/content/SharedPreferences;

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "label"

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    const-string v5, ""

    invoke-interface {v3, v4, v5}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 1170
    nop

    .line 1171
    nop

    .line 1172
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-static {v2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v5, "     "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    if-eqz v5, :cond_2

    const-string v5, "Unassigned"

    goto :goto_2

    :cond_2
    move-object v5, v3

    :goto_2
    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 1173
    new-instance v5, Lapp/flux/phone/Main$$ExternalSyntheticLambda224;

    invoke-direct {v5, p0, p1, v2, v3}, Lapp/flux/phone/Main$$ExternalSyntheticLambda224;-><init>(Lapp/flux/phone/Main;Lapp/flux/phone/Main$P;Ljava/lang/String;Ljava/lang/String;)V

    .line 1170
    const v2, 0xe0bc

    invoke-virtual {v0, v2, v4, v5}, Lapp/flux/phone/Main$Sheet;->item(ILjava/lang/String;Ljava/lang/Runnable;)V

    .line 1168
    add-int/lit8 v1, v1, 0x1

    goto :goto_1
.end method

.method star(Lapp/flux/phone/Main$P;)V
    .locals 2

    .line 2588
    iput-object p1, p0, Lapp/flux/phone/Main;->favor:Lapp/flux/phone/Main$P;

    .line 2589
    const-string v0, "android.permission.WRITE_CONTACTS"

    invoke-virtual {p0, v0}, Lapp/flux/phone/Main;->ok(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_0

    .line 2590
    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object p1

    const/4 v0, 0x5

    invoke-virtual {p0, p1, v0}, Lapp/flux/phone/Main;->requestPermissions([Ljava/lang/String;I)V

    .line 2591
    return-void

    .line 2593
    :cond_0
    sget-object v0, Lapp/flux/phone/Main;->pool:Ljava/util/concurrent/ExecutorService;

    .line 2594
    new-instance v1, Lapp/flux/phone/Main$$ExternalSyntheticLambda188;

    invoke-direct {v1, p0, p1}, Lapp/flux/phone/Main$$ExternalSyntheticLambda188;-><init>(Lapp/flux/phone/Main;Lapp/flux/phone/Main$P;)V

    .line 2593
    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 2605
    return-void
.end method

.method stats()V
    .locals 10

    .line 4336
    new-instance v0, Lapp/flux/phone/Main$Sheet;

    const-string v1, ""

    const/4 v2, 0x1

    const-string v3, "Call statistics"

    invoke-direct {v0, p0, v3, v1, v2}, Lapp/flux/phone/Main$Sheet;-><init>(Lapp/flux/phone/Main;Ljava/lang/String;Ljava/lang/String;Z)V

    .line 4337
    iget-object v1, v0, Lapp/flux/phone/Main$Sheet;->body:Landroid/widget/LinearLayout;

    iget-object v2, p0, Lapp/flux/phone/Main;->history:Ljava/util/List;

    invoke-virtual {p0, v1, v2}, Lapp/flux/phone/Main;->statsCardLegacy(Landroid/widget/LinearLayout;Ljava/util/List;)V

    .line 4338
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Based on the latest "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lapp/flux/phone/Main;->history:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " call records."

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v0, v1}, Lapp/flux/phone/Main;->description(Lapp/flux/phone/Main$Sheet;Ljava/lang/String;)V

    .line 4339
    const/4 v1, 0x7

    invoke-virtual {p0, v0, v1}, Lapp/flux/phone/Main;->comparePeriods(Lapp/flux/phone/Main$Sheet;I)V

    .line 4340
    const/16 v1, 0x1e

    invoke-virtual {p0, v0, v1}, Lapp/flux/phone/Main;->comparePeriods(Lapp/flux/phone/Main$Sheet;I)V

    .line 4341
    iget-object v1, v0, Lapp/flux/phone/Main$Sheet;->body:Landroid/widget/LinearLayout;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Talk time by number \u00b7 Last "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v3, p0, Lapp/flux/phone/Main;->history:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " calls"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const/16 v3, 0xf

    iget v4, p0, Lapp/flux/phone/Main;->DIM:I

    invoke-virtual {p0, v2, v3, v4}, Lapp/flux/phone/Main;->left(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v2

    const/4 v3, -0x1

    const/16 v4, 0x2a

    invoke-virtual {p0, v1, v2, v3, v4}, Lapp/flux/phone/Main;->put(Landroid/widget/LinearLayout;Landroid/view/View;II)Landroid/view/View;

    .line 4342
    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    .line 4343
    new-instance v2, Ljava/util/HashMap;

    invoke-direct {v2}, Ljava/util/HashMap;-><init>()V

    .line 4344
    iget-object v3, p0, Lapp/flux/phone/Main;->history:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_0
    :goto_0
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-nez v4, :cond_2

    .line 4349
    new-instance v3, Ljava/util/ArrayList;

    invoke-interface {v1}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v4

    invoke-direct {v3, v4}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 4350
    new-instance v4, Lapp/flux/phone/Main$$ExternalSyntheticLambda271;

    invoke-direct {v4, v1}, Lapp/flux/phone/Main$$ExternalSyntheticLambda271;-><init>(Ljava/util/Map;)V

    invoke-interface {v3, v4}, Ljava/util/List;->sort(Ljava/util/Comparator;)V

    .line 4351
    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_1
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-nez v3, :cond_1

    .line 4355
    invoke-virtual {v0}, Lapp/flux/phone/Main$Sheet;->show()V

    .line 4356
    return-void

    .line 4351
    :cond_1
    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    .line 4352
    invoke-interface {v2, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lapp/flux/phone/Main$P;

    .line 4353
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-interface {v1, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Long;

    invoke-virtual {v3}, Ljava/lang/Long;->longValue()J

    move-result-wide v7

    invoke-virtual {p0, v7, v8}, Lapp/flux/phone/Main;->elapsed(J)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-direct {v6, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v3, "   "

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-object v6, v5, Lapp/flux/phone/Main$P;->name:Ljava/lang/String;

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    new-instance v6, Lapp/flux/phone/Main$$ExternalSyntheticLambda272;

    invoke-direct {v6, p0, v5}, Lapp/flux/phone/Main$$ExternalSyntheticLambda272;-><init>(Lapp/flux/phone/Main;Lapp/flux/phone/Main$P;)V

    const v5, 0xe889

    invoke-virtual {v0, v5, v3, v6}, Lapp/flux/phone/Main$Sheet;->item(ILjava/lang/String;Ljava/lang/Runnable;)V

    goto :goto_1

    .line 4344
    :cond_2
    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lapp/flux/phone/Main$P;

    .line 4345
    iget-object v5, v4, Lapp/flux/phone/Main$P;->matchKey:Ljava/lang/String;

    invoke-virtual {v5}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    if-nez v5, :cond_0

    .line 4346
    iget-object v5, v4, Lapp/flux/phone/Main$P;->matchKey:Ljava/lang/String;

    iget-object v6, v4, Lapp/flux/phone/Main$P;->matchKey:Ljava/lang/String;

    const-wide/16 v7, 0x0

    invoke-static {v7, v8}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v7

    invoke-interface {v1, v6, v7}, Ljava/util/Map;->getOrDefault(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/Long;

    invoke-virtual {v6}, Ljava/lang/Long;->longValue()J

    move-result-wide v6

    iget-wide v8, v4, Lapp/flux/phone/Main$P;->duration:J

    add-long/2addr v6, v8

    invoke-static {v6, v7}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v6

    invoke-interface {v1, v5, v6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 4347
    iget-object v5, v4, Lapp/flux/phone/Main$P;->matchKey:Ljava/lang/String;

    invoke-interface {v2, v5, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto/16 :goto_0
.end method

.method statsCard(Landroid/widget/LinearLayout;Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/widget/LinearLayout;",
            "Ljava/util/List<",
            "Lapp/flux/phone/Main$P;",
            ">;)V"
        }
    .end annotation

    invoke-static {p0, p1, p2}, Lapp/flux/phone/CardBridge;->mountStats(Lapp/flux/phone/Main;Landroid/widget/LinearLayout;Ljava/util/List;)V

    return-void
.end method

.method statsCardLegacy(Landroid/widget/LinearLayout;Ljava/util/List;)V
    .locals 18
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/widget/LinearLayout;",
            "Ljava/util/List<",
            "Lapp/flux/phone/Main$P;",
            ">;)V"
        }
    .end annotation

    .line 4301
    move-object/from16 v8, p0

    move-object/from16 v9, p1

    .line 4302
    nop

    .line 4303
    invoke-interface/range {p2 .. p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const-wide/16 v1, 0x0

    const/4 v10, 0x0

    move-wide v11, v1

    move v13, v10

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    const/4 v14, 0x3

    if-nez v1, :cond_1

    .line 4307
    invoke-virtual/range {p0 .. p0}, Lapp/flux/phone/Main;->row()Landroid/widget/LinearLayout;

    move-result-object v0

    const/16 v1, 0x4a

    const/4 v15, -0x1

    invoke-virtual {v8, v9, v0, v15, v1}, Lapp/flux/phone/Main;->put(Landroid/widget/LinearLayout;Landroid/view/View;II)Landroid/view/View;

    move-result-object v0

    move-object v7, v0

    check-cast v7, Landroid/widget/LinearLayout;

    .line 4308
    iget v0, v8, Lapp/flux/phone/Main;->CARD:I

    const/16 v1, 0x18

    invoke-virtual {v8, v7, v0, v1}, Lapp/flux/phone/Main;->bg(Landroid/view/View;II)V

    .line 4309
    const/4 v0, 0x6

    invoke-virtual {v8, v7, v0, v0}, Lapp/flux/phone/Main;->pad(Landroid/view/View;II)V

    .line 4310
    nop

    .line 4311
    nop

    .line 4312
    move v6, v10

    :goto_1
    if-lt v6, v14, :cond_0

    .line 4332
    const/16 v0, 0xa

    invoke-virtual {v8, v9, v0}, Lapp/flux/phone/Main;->gap(Landroid/widget/LinearLayout;I)V

    .line 4333
    return-void

    .line 4313
    :cond_0
    nop

    .line 4314
    invoke-virtual/range {p0 .. p0}, Lapp/flux/phone/Main;->col()Landroid/widget/LinearLayout;

    move-result-object v0

    invoke-virtual {v8, v7, v0, v10, v15}, Lapp/flux/phone/Main;->put(Landroid/widget/LinearLayout;Landroid/view/View;II)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    .line 4315
    const/16 v1, 0x11

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 4316
    const-string v1, ""

    iget v2, v8, Lapp/flux/phone/Main;->accent:I

    const/16 v3, 0x12

    invoke-virtual {v8, v1, v3, v2}, Lapp/flux/phone/Main;->txt(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v1

    const/16 v2, 0x1c

    invoke-virtual {v8, v0, v1, v15, v2}, Lapp/flux/phone/Main;->put(Landroid/widget/LinearLayout;Landroid/view/View;II)Landroid/view/View;

    move-result-object v1

    move-object v2, v1

    check-cast v2, Landroid/widget/TextView;

    .line 4317
    const/16 v1, 0xb

    const/4 v4, 0x1

    const/4 v5, 0x2

    invoke-virtual {v2, v1, v3, v4, v5}, Landroid/widget/TextView;->setAutoSizeTextTypeUniformWithConfiguration(IIII)V

    .line 4318
    const-string v1, "Missed"

    const-string v3, "Talk time"

    const-string v4, "Calls"

    filled-new-array {v4, v1, v3}, [Ljava/lang/String;

    move-result-object v1

    aget-object v1, v1, v6

    const/16 v3, 0xc

    iget v4, v8, Lapp/flux/phone/Main;->DIM:I

    invoke-virtual {v8, v1, v3, v4}, Lapp/flux/phone/Main;->txt(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v1

    const/16 v3, 0x14

    invoke-virtual {v8, v0, v1, v15, v3}, Lapp/flux/phone/Main;->put(Landroid/widget/LinearLayout;Landroid/view/View;II)Landroid/view/View;

    .line 4319
    new-array v0, v5, [F

    fill-array-data v0, :array_0

    invoke-static {v0}, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;

    move-result-object v4

    .line 4320
    const/16 v0, 0x1a4

    invoke-virtual {v8, v0}, Lapp/flux/phone/Main;->ms(I)I

    move-result v0

    int-to-long v0, v0

    invoke-virtual {v4, v0, v1}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    .line 4321
    sget-object v0, Lapp/flux/phone/Main;->ease:Landroid/view/animation/Interpolator;

    invoke-virtual {v4, v0}, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    .line 4322
    nop

    .line 4323
    new-instance v5, Lapp/flux/phone/Main$$ExternalSyntheticLambda159;

    move-object v0, v5

    move-object/from16 v1, p0

    move v3, v6

    move-object v10, v4

    move-object v15, v5

    move-wide v4, v11

    move/from16 v16, v6

    move-object/from16 v6, p2

    move-object/from16 v17, v7

    move v7, v13

    invoke-direct/range {v0 .. v7}, Lapp/flux/phone/Main$$ExternalSyntheticLambda159;-><init>(Lapp/flux/phone/Main;Landroid/widget/TextView;IJLjava/util/List;I)V

    .line 4322
    invoke-virtual {v10, v15}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    .line 4330
    invoke-virtual {v10}, Landroid/animation/ValueAnimator;->start()V

    .line 4312
    add-int/lit8 v6, v16, 0x1

    move-object/from16 v7, v17

    const/4 v10, 0x0

    const/4 v15, -0x1

    goto/16 :goto_1

    .line 4303
    :cond_1
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lapp/flux/phone/Main$P;

    .line 4304
    iget-wide v2, v1, Lapp/flux/phone/Main$P;->duration:J

    add-long/2addr v11, v2

    .line 4305
    iget v1, v1, Lapp/flux/phone/Main$P;->type:I

    if-ne v1, v14, :cond_2

    add-int/lit8 v13, v13, 0x1

    :cond_2
    const/4 v10, 0x0

    goto/16 :goto_0

    :array_0
    .array-data 4
        0x0
        0x3f800000    # 1.0f
    .end array-data
.end method

.method storePoster(Ljava/lang/String;Ljava/lang/String;)V
    .locals 3

    .line 996
    iget-object v0, p0, Lapp/flux/phone/Main;->prefs:Landroid/content/SharedPreferences;

    const/4 v1, 0x0

    invoke-interface {v0, p1, v1}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 997
    iget-object v1, p0, Lapp/flux/phone/Main;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1, p1, p2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 998
    if-eqz v0, :cond_3

    .line 999
    sget-object p1, Lapp/flux/phone/Main;->cache:Landroid/util/LruCache;

    invoke-virtual {p1}, Landroid/util/LruCache;->snapshot()Ljava/util/Map;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_0
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-nez v1, :cond_1

    .line 1002
    invoke-virtual {p0, v0}, Lapp/flux/phone/Main;->release(Ljava/lang/String;)V

    goto :goto_1

    .line 999
    :cond_1
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 1000
    invoke-virtual {v1, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_2

    if-eqz p2, :cond_0

    invoke-virtual {v1, p2}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 1001
    :cond_2
    sget-object v2, Lapp/flux/phone/Main;->cache:Landroid/util/LruCache;

    invoke-virtual {v2, v1}, Landroid/util/LruCache;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    .line 1004
    :cond_3
    :goto_1
    iget p1, p0, Lapp/flux/phone/Main;->posterRevision:I

    add-int/lit8 p1, p1, 0x1

    iput p1, p0, Lapp/flux/phone/Main;->posterRevision:I

    .line 1005
    invoke-virtual {p0}, Lapp/flux/phone/Main;->refresh()V

    .line 1006
    return-void
.end method

.method studio()V
    .locals 19

    .line 4501
    move-object/from16 v10, p0

    new-instance v11, Lapp/flux/phone/Main$Sheet;

    const-string v0, "Appearance Studio"

    const-string v1, ""

    const/4 v12, 0x1

    invoke-direct {v11, v10, v0, v1, v12}, Lapp/flux/phone/Main$Sheet;-><init>(Lapp/flux/phone/Main;Ljava/lang/String;Ljava/lang/String;Z)V

    .line 4502
    nop

    .line 4503
    nop

    .line 4504
    nop

    .line 4505
    new-instance v0, Lapp/flux/phone/Main$$ExternalSyntheticLambda261;

    invoke-direct {v0, v10, v11}, Lapp/flux/phone/Main$$ExternalSyntheticLambda261;-><init>(Lapp/flux/phone/Main;Lapp/flux/phone/Main$Sheet;)V

    .line 4502
    const v13, 0xe5ca

    const-string v1, "Apply appearance"

    invoke-virtual {v11, v13, v1, v0}, Lapp/flux/phone/Main$Sheet;->item(ILjava/lang/String;Ljava/lang/Runnable;)V

    .line 4509
    new-instance v0, Lapp/flux/phone/Main$$ExternalSyntheticLambda262;

    invoke-direct {v0, v10}, Lapp/flux/phone/Main$$ExternalSyntheticLambda262;-><init>(Lapp/flux/phone/Main;)V

    const v1, 0xe0bc

    const-string v2, "Keypad design"

    invoke-virtual {v11, v1, v2, v0}, Lapp/flux/phone/Main$Sheet;->item(ILjava/lang/String;Ljava/lang/Runnable;)V

    .line 4510
    new-instance v0, Lapp/flux/phone/Main$$ExternalSyntheticLambda97;

    invoke-direct {v0, v10}, Lapp/flux/phone/Main$$ExternalSyntheticLambda97;-><init>(Lapp/flux/phone/Main;)V

    const v1, 0xe61d

    const-string v2, "Call appearance"

    invoke-virtual {v11, v1, v2, v0}, Lapp/flux/phone/Main$Sheet;->item(ILjava/lang/String;Ljava/lang/Runnable;)V

    .line 4511
    const-string v0, "Balanced"

    const-string v1, "Minimal"

    const-string v2, "Expressive"

    filled-new-array {v2, v0, v1}, [Ljava/lang/String;

    move-result-object v5

    const-string v2, "Motion style"

    const-string v3, "motionStyle"

    const/4 v4, 0x0

    move-object/from16 v0, p0

    move-object v1, v11

    invoke-virtual/range {v0 .. v5}, Lapp/flux/phone/Main;->choice(Lapp/flux/phone/Main$Sheet;Ljava/lang/String;Ljava/lang/String;I[Ljava/lang/String;)V

    .line 4512
    const-string v0, "Separated"

    const-string v1, "Compact"

    const-string v2, "Connected"

    filled-new-array {v2, v0, v1}, [Ljava/lang/String;

    move-result-object v5

    const-string v2, "Contact cards"

    const-string v3, "rowStyle"

    move-object/from16 v0, p0

    move-object v1, v11

    invoke-virtual/range {v0 .. v5}, Lapp/flux/phone/Main;->choice(Lapp/flux/phone/Main$Sheet;Ljava/lang/String;Ljava/lang/String;I[Ljava/lang/String;)V

    .line 4513
    const-string v0, "Snap favorites"

    const v1, 0xe838

    const-string v2, "snap"

    invoke-virtual {v11, v2, v0, v1}, Lapp/flux/phone/Main$Sheet;->toggle(Ljava/lang/String;Ljava/lang/String;I)V

    .line 4514
    const-string v0, "Sticky day headers"

    const v1, 0xe889

    const-string v2, "sticky"

    invoke-virtual {v11, v2, v0, v1}, Lapp/flux/phone/Main$Sheet;->toggle(Ljava/lang/String;Ljava/lang/String;I)V

    .line 4515
    const-string v0, "Photo-tinted cards"

    const v1, 0xe40a

    const-string v2, "photoTone"

    invoke-virtual {v11, v2, v0, v1}, Lapp/flux/phone/Main$Sheet;->toggle(Ljava/lang/String;Ljava/lang/String;I)V

    .line 4516
    const-string v0, "Compact navigation"

    const v1, 0xe5d2

    const-string v2, "compactNav"

    invoke-virtual {v11, v2, v0, v1}, Lapp/flux/phone/Main$Sheet;->toggle(Ljava/lang/String;Ljava/lang/String;I)V

    .line 4517
    iget-object v0, v11, Lapp/flux/phone/Main$Sheet;->body:Landroid/widget/LinearLayout;

    invoke-virtual/range {p0 .. p0}, Lapp/flux/phone/Main;->row()Landroid/widget/LinearLayout;

    move-result-object v1

    const/16 v2, 0x58

    const/4 v14, -0x1

    invoke-virtual {v10, v0, v1, v14, v2}, Lapp/flux/phone/Main;->put(Landroid/widget/LinearLayout;Landroid/view/View;II)Landroid/view/View;

    move-result-object v0

    move-object v3, v0

    check-cast v3, Landroid/widget/LinearLayout;

    .line 4518
    const/16 v0, 0xc

    const/4 v6, 0x0

    invoke-virtual {v10, v3, v0, v6}, Lapp/flux/phone/Main;->pad(Landroid/view/View;II)V

    .line 4519
    const-string v1, "Ali"

    const/4 v2, 0x0

    const/16 v15, 0x30

    invoke-virtual {v10, v1, v2, v15}, Lapp/flux/phone/Main;->avatar(Ljava/lang/String;Ljava/lang/String;I)Lapp/flux/phone/Monogram;

    move-result-object v1

    invoke-virtual {v10, v3, v1, v15, v15}, Lapp/flux/phone/Main;->put(Landroid/widget/LinearLayout;Landroid/view/View;II)Landroid/view/View;

    .line 4520
    invoke-virtual {v10, v3, v0}, Lapp/flux/phone/Main;->gap(Landroid/widget/LinearLayout;I)V

    .line 4521
    iget v1, v10, Lapp/flux/phone/Main;->FG:I

    const-string v2, "Ali Hassan"

    const/16 v9, 0x13

    invoke-virtual {v10, v2, v9, v1}, Lapp/flux/phone/Main;->left(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v1

    invoke-virtual {v10, v3, v1, v6, v14}, Lapp/flux/phone/Main;->put(Landroid/widget/LinearLayout;Landroid/view/View;II)Landroid/view/View;

    move-result-object v1

    move-object v4, v1

    check-cast v4, Landroid/widget/TextView;

    .line 4522
    const/16 v1, 0x1a

    iget v2, v10, Lapp/flux/phone/Main;->accent:I

    const v5, 0xe0b0

    invoke-virtual {v10, v5, v1, v2}, Lapp/flux/phone/Main;->icon(III)Landroid/widget/TextView;

    move-result-object v1

    invoke-virtual {v10, v3, v1, v15, v15}, Lapp/flux/phone/Main;->put(Landroid/widget/LinearLayout;Landroid/view/View;II)Landroid/view/View;

    move-result-object v1

    move-object v5, v1

    check-cast v5, Landroid/widget/TextView;

    .line 4524
    new-instance v7, Lapp/flux/phone/Main$$ExternalSyntheticLambda263;

    invoke-direct {v7, v10, v3, v4, v5}, Lapp/flux/phone/Main$$ExternalSyntheticLambda263;-><init>(Lapp/flux/phone/Main;Landroid/widget/LinearLayout;Landroid/widget/TextView;Landroid/widget/TextView;)V

    .line 4523
    nop

    .line 4530
    invoke-interface {v7}, Ljava/lang/Runnable;->run()V

    .line 4531
    iget-object v1, v11, Lapp/flux/phone/Main$Sheet;->body:Landroid/widget/LinearLayout;

    invoke-virtual {v10, v1, v0}, Lapp/flux/phone/Main;->gap(Landroid/widget/LinearLayout;I)V

    .line 4532
    iget-object v0, v11, Lapp/flux/phone/Main$Sheet;->body:Landroid/widget/LinearLayout;

    invoke-virtual/range {p0 .. p0}, Lapp/flux/phone/Main;->row()Landroid/widget/LinearLayout;

    move-result-object v1

    const/16 v2, 0x36

    invoke-virtual {v10, v0, v1, v14, v2}, Lapp/flux/phone/Main;->put(Landroid/widget/LinearLayout;Landroid/view/View;II)Landroid/view/View;

    move-result-object v0

    move-object v8, v0

    check-cast v8, Landroid/widget/LinearLayout;

    .line 4533
    const-string v0, "Auto"

    const-string v1, "AMOLED"

    const-string v2, "Dark"

    const-string v12, "Light"

    filled-new-array {v2, v12, v0, v1}, [Ljava/lang/String;

    move-result-object v16

    .line 4534
    const/4 v2, 0x4

    new-array v1, v2, [Landroid/widget/TextView;

    .line 4536
    new-instance v0, Lapp/flux/phone/Main$$ExternalSyntheticLambda264;

    move-object/from16 v17, v0

    move-object/from16 v18, v1

    move-object/from16 v1, p0

    move v9, v2

    move-object/from16 v2, v18

    invoke-direct/range {v0 .. v5}, Lapp/flux/phone/Main$$ExternalSyntheticLambda264;-><init>(Lapp/flux/phone/Main;[Landroid/widget/TextView;Landroid/widget/LinearLayout;Landroid/widget/TextView;Landroid/widget/TextView;)V

    .line 4535
    nop

    .line 4548
    move v0, v6

    :goto_0
    if-lt v0, v9, :cond_0

    .line 4559
    invoke-interface/range {v17 .. v17}, Ljava/lang/Runnable;->run()V

    .line 4560
    iget-object v0, v11, Lapp/flux/phone/Main$Sheet;->body:Landroid/widget/LinearLayout;

    const/16 v1, 0x8

    invoke-virtual {v10, v0, v1}, Lapp/flux/phone/Main;->gap(Landroid/widget/LinearLayout;I)V

    .line 4562
    new-instance v9, Lapp/flux/phone/Main$$ExternalSyntheticLambda266;

    move-object/from16 v1, v17

    invoke-direct {v9, v7, v1}, Lapp/flux/phone/Main$$ExternalSyntheticLambda266;-><init>(Ljava/lang/Runnable;Ljava/lang/Runnable;)V

    .line 4561
    nop

    .line 4566
    const/4 v7, 0x5

    const-string v8, "%"

    const-string v2, "Corner roundness"

    const-string v3, "round"

    const/16 v4, 0x64

    const/16 v5, 0x28

    const/16 v6, 0x8c

    move-object/from16 v0, p0

    move-object v1, v11

    move-object/from16 v16, v9

    const/16 v15, 0x13

    invoke-virtual/range {v0 .. v9}, Lapp/flux/phone/Main;->slider(Lapp/flux/phone/Main$Sheet;Ljava/lang/String;Ljava/lang/String;IIIILjava/lang/String;Ljava/lang/Runnable;)V

    .line 4567
    const/16 v7, 0x14

    const-string v8, ""

    const-string v2, "Font weight"

    const-string v3, "weight"

    const/16 v4, 0x2d0

    const/16 v5, 0x1f4

    const/16 v6, 0x384

    invoke-virtual/range {v0 .. v9}, Lapp/flux/phone/Main;->slider(Lapp/flux/phone/Main$Sheet;Ljava/lang/String;Ljava/lang/String;IIIILjava/lang/String;Ljava/lang/Runnable;)V

    .line 4568
    const/4 v7, 0x5

    const-string v8, "%"

    const-string v2, "Animation duration"

    const-string v3, "motion"

    const/16 v4, 0x64

    const/16 v5, 0x32

    const/16 v6, 0xa0

    invoke-virtual/range {v0 .. v9}, Lapp/flux/phone/Main;->slider(Lapp/flux/phone/Main$Sheet;Ljava/lang/String;Ljava/lang/String;IIIILjava/lang/String;Ljava/lang/Runnable;)V

    .line 4569
    nop

    .line 4570
    iget-object v0, v11, Lapp/flux/phone/Main$Sheet;->body:Landroid/widget/LinearLayout;

    .line 4571
    nop

    .line 4572
    nop

    .line 4573
    nop

    .line 4574
    iget v1, v10, Lapp/flux/phone/Main;->accent:I

    .line 4575
    new-instance v2, Lapp/flux/phone/Main$$ExternalSyntheticLambda267;

    invoke-direct {v2, v10, v11}, Lapp/flux/phone/Main$$ExternalSyntheticLambda267;-><init>(Lapp/flux/phone/Main;Lapp/flux/phone/Main$Sheet;)V

    .line 4571
    const-string v3, "Apply and refresh"

    invoke-virtual {v10, v3, v13, v1, v2}, Lapp/flux/phone/Main;->pill(Ljava/lang/String;IILjava/lang/Runnable;)Landroid/widget/LinearLayout;

    move-result-object v1

    .line 4579
    nop

    .line 4580
    nop

    .line 4569
    const/16 v2, 0x34

    invoke-virtual {v10, v0, v1, v14, v2}, Lapp/flux/phone/Main;->put(Landroid/widget/LinearLayout;Landroid/view/View;II)Landroid/view/View;

    .line 4581
    iget-object v0, v11, Lapp/flux/phone/Main$Sheet;->body:Landroid/widget/LinearLayout;

    const/16 v1, 0xf

    invoke-virtual {v10, v0, v1}, Lapp/flux/phone/Main;->gap(Landroid/widget/LinearLayout;I)V

    .line 4582
    iget-object v0, v11, Lapp/flux/phone/Main$Sheet;->body:Landroid/widget/LinearLayout;

    const-string v1, "Haptic feedback"

    iget v2, v10, Lapp/flux/phone/Main;->FG:I

    invoke-virtual {v10, v1, v15, v2}, Lapp/flux/phone/Main;->left(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v1

    const/16 v2, 0x30

    invoke-virtual {v10, v0, v1, v14, v2}, Lapp/flux/phone/Main;->put(Landroid/widget/LinearLayout;Landroid/view/View;II)Landroid/view/View;

    .line 4583
    const-string v0, "Off"

    const-string v1, "Firm"

    filled-new-array {v0, v12, v1}, [Ljava/lang/String;

    move-result-object v6

    .line 4584
    iget-object v0, v10, Lapp/flux/phone/Main;->prefs:Landroid/content/SharedPreferences;

    const-string v7, "buzz"

    const/4 v1, 0x1

    invoke-interface {v0, v7, v1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v4

    const-string v2, "Keypad"

    const-string v3, "keyBuzz"

    move-object/from16 v0, p0

    move-object v1, v11

    move-object v5, v6

    invoke-virtual/range {v0 .. v5}, Lapp/flux/phone/Main;->choice(Lapp/flux/phone/Main$Sheet;Ljava/lang/String;Ljava/lang/String;I[Ljava/lang/String;)V

    .line 4585
    iget-object v0, v10, Lapp/flux/phone/Main;->prefs:Landroid/content/SharedPreferences;

    const/4 v1, 0x1

    invoke-interface {v0, v7, v1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v4

    const-string v2, "Call controls"

    const-string v3, "callBuzz"

    move-object/from16 v0, p0

    move-object v1, v11

    invoke-virtual/range {v0 .. v5}, Lapp/flux/phone/Main;->choice(Lapp/flux/phone/Main$Sheet;Ljava/lang/String;Ljava/lang/String;I[Ljava/lang/String;)V

    .line 4586
    iget-object v0, v10, Lapp/flux/phone/Main;->prefs:Landroid/content/SharedPreferences;

    const/4 v3, 0x1

    invoke-interface {v0, v7, v3}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v4

    const-string v2, "Swipe gestures"

    const-string v3, "gestureBuzz"

    move-object/from16 v0, p0

    invoke-virtual/range {v0 .. v5}, Lapp/flux/phone/Main;->choice(Lapp/flux/phone/Main$Sheet;Ljava/lang/String;Ljava/lang/String;I[Ljava/lang/String;)V

    .line 4587
    invoke-virtual {v11}, Lapp/flux/phone/Main$Sheet;->show()V

    .line 4588
    return-void

    .line 4549
    :cond_0
    move v2, v15

    move-object/from16 v1, v17

    const/4 v3, 0x1

    const/16 v15, 0x13

    .line 4550
    aget-object v4, v16, v0

    const/16 v5, 0xd

    iget v2, v10, Lapp/flux/phone/Main;->FG:I

    invoke-virtual {v10, v4, v5, v2}, Lapp/flux/phone/Main;->txt(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v2

    const/16 v4, 0x2e

    invoke-virtual {v10, v8, v2, v6, v4}, Lapp/flux/phone/Main;->put(Landroid/widget/LinearLayout;Landroid/view/View;II)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/TextView;

    aput-object v2, v18, v0

    .line 4551
    const/4 v2, 0x3

    if-ge v0, v2, :cond_1

    invoke-virtual {v10, v8, v9}, Lapp/flux/phone/Main;->gap(Landroid/widget/LinearLayout;I)V

    .line 4552
    :cond_1
    nop

    .line 4553
    aget-object v2, v18, v0

    .line 4554
    new-instance v4, Lapp/flux/phone/Main$$ExternalSyntheticLambda265;

    invoke-direct {v4, v10, v0, v1}, Lapp/flux/phone/Main$$ExternalSyntheticLambda265;-><init>(Lapp/flux/phone/Main;ILjava/lang/Runnable;)V

    .line 4552
    invoke-virtual {v10, v2, v4}, Lapp/flux/phone/Main;->click(Landroid/view/View;Ljava/lang/Runnable;)V

    .line 4548
    add-int/lit8 v0, v0, 0x1

    move-object/from16 v17, v1

    const/16 v15, 0x30

    goto/16 :goto_0
.end method

.method suggest()V
    .locals 11

    .line 1270
    iget-object v0, p0, Lapp/flux/phone/Main;->suggestions:Landroid/widget/LinearLayout;

    if-eqz v0, :cond_b

    iget-object v0, p0, Lapp/flux/phone/Main;->keypadNumber:Landroid/widget/EditText;

    if-nez v0, :cond_0

    goto/16 :goto_3

    .line 1271
    :cond_0
    iget-object v0, p0, Lapp/flux/phone/Main;->suggestions:Landroid/widget/LinearLayout;

    .line 1272
    invoke-virtual {v0}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 1273
    iget-object v1, p0, Lapp/flux/phone/Main;->keypadNumber:Landroid/widget/EditText;

    invoke-virtual {v1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    .line 1274
    iget-object v2, p0, Lapp/flux/phone/Main;->prefs:Landroid/content/SharedPreferences;

    const-string v3, "t9"

    const/4 v4, 0x1

    invoke-interface {v2, v3, v4}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v2

    if-nez v2, :cond_1

    return-void

    .line 1275
    :cond_1
    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    const/16 v3, 0xe

    const/16 v4, 0x3e

    const/4 v5, -0x1

    if-nez v2, :cond_a

    const-string v2, "*"

    invoke-virtual {v1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_a

    const-string v2, "#"

    invoke-virtual {v1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_2

    goto/16 :goto_2

    .line 1279
    :cond_2
    invoke-static {v1}, Lapp/flux/phone/Digits;->only(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 1280
    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_3

    return-void

    .line 1281
    :cond_3
    new-instance v2, Ljava/util/TreeMap;

    invoke-static {}, Ljava/util/Collections;->reverseOrder()Ljava/util/Comparator;

    move-result-object v6

    invoke-direct {v2, v6}, Ljava/util/TreeMap;-><init>(Ljava/util/Comparator;)V

    .line 1282
    iget-object v6, p0, Lapp/flux/phone/Main;->contacts:Ljava/util/List;

    invoke-interface {v6}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :cond_4
    :goto_0
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-nez v7, :cond_9

    .line 1286
    invoke-virtual {v2}, Ljava/util/TreeMap;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_5

    .line 1287
    const-string v1, "No matching contacts"

    iget v2, p0, Lapp/flux/phone/Main;->DIM:I

    invoke-virtual {p0, v1, v3, v2}, Lapp/flux/phone/Main;->txt(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v1

    invoke-virtual {p0, v0, v1, v5, v4}, Lapp/flux/phone/Main;->put(Landroid/widget/LinearLayout;Landroid/view/View;II)Landroid/view/View;

    .line 1288
    return-void

    .line 1290
    :cond_5
    new-instance v1, Landroid/widget/HorizontalScrollView;

    invoke-direct {v1, p0}, Landroid/widget/HorizontalScrollView;-><init>(Landroid/content/Context;)V

    invoke-virtual {p0, v0, v1, v5, v4}, Lapp/flux/phone/Main;->put(Landroid/widget/LinearLayout;Landroid/view/View;II)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/HorizontalScrollView;

    .line 1291
    const/4 v7, 0x0

    invoke-virtual {v0, v7}, Landroid/widget/HorizontalScrollView;->setHorizontalScrollBarEnabled(Z)V

    .line 1292
    invoke-virtual {p0}, Lapp/flux/phone/Main;->row()Landroid/widget/LinearLayout;

    move-result-object v8

    .line 1293
    invoke-virtual {v0, v8}, Landroid/widget/HorizontalScrollView;->addView(Landroid/view/View;)V

    .line 1294
    invoke-virtual {v2}, Ljava/util/TreeMap;->values()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v9

    :goto_1
    invoke-interface {v9}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-nez v0, :cond_6

    .line 1313
    return-void

    .line 1294
    :cond_6
    invoke-interface {v9}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    .line 1295
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v10

    :cond_7
    invoke-interface {v10}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-nez v0, :cond_8

    goto :goto_1

    :cond_8
    invoke-interface {v10}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lapp/flux/phone/Main$P;

    .line 1296
    invoke-virtual {p0}, Lapp/flux/phone/Main;->row()Landroid/widget/LinearLayout;

    move-result-object v1

    const/16 v2, 0xce

    const/16 v3, 0x36

    invoke-virtual {p0, v8, v1, v2, v3}, Lapp/flux/phone/Main;->put(Landroid/widget/LinearLayout;Landroid/view/View;II)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/LinearLayout;

    .line 1297
    const/16 v2, 0x9

    invoke-virtual {p0, v1, v2, v7}, Lapp/flux/phone/Main;->pad(Landroid/view/View;II)V

    .line 1298
    iget v2, p0, Lapp/flux/phone/Main;->SOFT:I

    const/16 v3, 0x12

    invoke-virtual {p0, v1, v2, v3}, Lapp/flux/phone/Main;->bg(Landroid/view/View;II)V

    .line 1299
    iget-object v2, v0, Lapp/flux/phone/Main$P;->name:Ljava/lang/String;

    iget-object v3, v0, Lapp/flux/phone/Main$P;->photo:Ljava/lang/String;

    const/16 v4, 0x24

    invoke-virtual {p0, v2, v3, v4}, Lapp/flux/phone/Main;->avatar(Ljava/lang/String;Ljava/lang/String;I)Lapp/flux/phone/Monogram;

    move-result-object v2

    invoke-virtual {p0, v1, v2, v4, v4}, Lapp/flux/phone/Main;->put(Landroid/widget/LinearLayout;Landroid/view/View;II)Landroid/view/View;

    .line 1300
    const/16 v2, 0xa

    invoke-virtual {p0, v1, v2}, Lapp/flux/phone/Main;->gap(Landroid/widget/LinearLayout;I)V

    .line 1301
    invoke-virtual {p0}, Lapp/flux/phone/Main;->col()Landroid/widget/LinearLayout;

    move-result-object v2

    const/4 v3, -0x2

    invoke-virtual {p0, v1, v2, v7, v3}, Lapp/flux/phone/Main;->put(Landroid/widget/LinearLayout;Landroid/view/View;II)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/LinearLayout;

    .line 1302
    iget-object v3, v0, Lapp/flux/phone/Main$P;->name:Ljava/lang/String;

    const/16 v4, 0xf

    iget v6, p0, Lapp/flux/phone/Main;->FG:I

    invoke-virtual {p0, v3, v4, v6}, Lapp/flux/phone/Main;->left(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v3

    const/16 v4, 0x15

    invoke-virtual {p0, v2, v3, v5, v4}, Lapp/flux/phone/Main;->put(Landroid/widget/LinearLayout;Landroid/view/View;II)Landroid/view/View;

    .line 1303
    iget-object v3, v0, Lapp/flux/phone/Main$P;->num:Ljava/lang/String;

    const/16 v4, 0xd

    iget v6, p0, Lapp/flux/phone/Main;->DIM:I

    invoke-virtual {p0, v3, v4, v6}, Lapp/flux/phone/Main;->left(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v3

    const/16 v4, 0x13

    invoke-virtual {p0, v2, v3, v5, v4}, Lapp/flux/phone/Main;->put(Landroid/widget/LinearLayout;Landroid/view/View;II)Landroid/view/View;

    .line 1304
    nop

    .line 1305
    nop

    .line 1306
    new-instance v2, Lapp/flux/phone/Main$$ExternalSyntheticLambda144;

    invoke-direct {v2, p0, v0}, Lapp/flux/phone/Main$$ExternalSyntheticLambda144;-><init>(Lapp/flux/phone/Main;Lapp/flux/phone/Main$P;)V

    .line 1304
    invoke-virtual {p0, v1, v2}, Lapp/flux/phone/Main;->click(Landroid/view/View;Ljava/lang/Runnable;)V

    .line 1310
    const/4 v0, 0x6

    invoke-virtual {p0, v8, v0}, Lapp/flux/phone/Main;->gap(Landroid/widget/LinearLayout;I)V

    .line 1311
    invoke-virtual {v8}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v0

    const/16 v1, 0x14

    if-lt v0, v1, :cond_7

    return-void

    .line 1282
    :cond_9
    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lapp/flux/phone/Main$P;

    .line 1283
    iget-object v8, v7, Lapp/flux/phone/Main$P;->t9:Ljava/lang/String;

    iget-object v9, v7, Lapp/flux/phone/Main$P;->digits:Ljava/lang/String;

    iget-boolean v10, v7, Lapp/flux/phone/Main$P;->star:Z

    invoke-static {v1, v8, v9, v10}, Lapp/flux/phone/Digits;->score(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)I

    move-result v8

    .line 1284
    if-ltz v8, :cond_4

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    new-instance v9, Lapp/flux/phone/Main$$ExternalSyntheticLambda143;

    invoke-direct {v9}, Lapp/flux/phone/Main$$ExternalSyntheticLambda143;-><init>()V

    invoke-virtual {v2, v8, v9}, Ljava/util/TreeMap;->computeIfAbsent(Ljava/lang/Object;Ljava/util/function/Function;)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/util/List;

    invoke-interface {v8, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto/16 :goto_0

    .line 1276
    :cond_a
    :goto_2
    const-string v1, "Hold 2\u20139 for speed dial"

    iget v2, p0, Lapp/flux/phone/Main;->DIM:I

    invoke-virtual {p0, v1, v3, v2}, Lapp/flux/phone/Main;->txt(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v1

    invoke-virtual {p0, v0, v1, v5, v4}, Lapp/flux/phone/Main;->put(Landroid/widget/LinearLayout;Landroid/view/View;II)Landroid/view/View;

    .line 1277
    return-void

    .line 1270
    :cond_b
    :goto_3
    return-void
.end method

.method testAlert(Ljava/lang/String;)V
    .locals 5

    .line 3869
    const-class v0, Landroid/app/NotificationManager;

    invoke-virtual {p0, v0}, Lapp/flux/phone/Main;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/NotificationManager;

    .line 3870
    invoke-virtual {v0}, Landroid/app/NotificationManager;->areNotificationsEnabled()Z

    move-result v1

    if-nez v1, :cond_0

    .line 3871
    invoke-virtual {p0}, Lapp/flux/phone/Main;->alertPermission()V

    .line 3872
    return-void

    .line 3874
    :cond_0
    invoke-virtual {v0, p1}, Landroid/app/NotificationManager;->getNotificationChannel(Ljava/lang/String;)Landroid/app/NotificationChannel;

    move-result-object v1

    invoke-virtual {v1}, Landroid/app/NotificationChannel;->getImportance()I

    move-result v1

    if-nez v1, :cond_1

    .line 3875
    invoke-virtual {p0, p1}, Lapp/flux/phone/Main;->callChannel(Ljava/lang/String;)V

    .line 3876
    return-void

    .line 3878
    :cond_1
    const-string v1, "incoming"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    .line 3879
    if-eqz v1, :cond_2

    const/16 v2, 0x10f

    goto :goto_0

    :cond_2
    const/16 v2, 0x110

    .line 3880
    :goto_0
    nop

    .line 3881
    nop

    .line 3882
    new-instance v3, Landroid/app/Notification$Builder;

    invoke-direct {v3, p0, p1}, Landroid/app/Notification$Builder;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    .line 3883
    const p1, 0x7f020001

    invoke-virtual {v3, p1}, Landroid/app/Notification$Builder;->setSmallIcon(I)Landroid/app/Notification$Builder;

    move-result-object p1

    .line 3884
    if-eqz v1, :cond_3

    const-string v3, "Incoming call test"

    goto :goto_1

    :cond_3
    const-string v3, "Ongoing call test"

    :goto_1
    invoke-virtual {p1, v3}, Landroid/app/Notification$Builder;->setContentTitle(Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;

    move-result-object p1

    .line 3885
    const-string v3, "Flux Phone \u00b7 Notification test only"

    invoke-virtual {p1, v3}, Landroid/app/Notification$Builder;->setContentText(Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;

    move-result-object p1

    .line 3886
    const-wide/16 v3, 0x2710

    invoke-virtual {p1, v3, v4}, Landroid/app/Notification$Builder;->setTimeoutAfter(J)Landroid/app/Notification$Builder;

    move-result-object p1

    .line 3887
    xor-int/lit8 v1, v1, 0x1

    invoke-virtual {p1, v1}, Landroid/app/Notification$Builder;->setUsesChronometer(Z)Landroid/app/Notification$Builder;

    move-result-object p1

    .line 3888
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    invoke-virtual {p1, v3, v4}, Landroid/app/Notification$Builder;->setWhen(J)Landroid/app/Notification$Builder;

    move-result-object p1

    .line 3889
    invoke-virtual {p1}, Landroid/app/Notification$Builder;->build()Landroid/app/Notification;

    move-result-object p1

    .line 3880
    invoke-virtual {v0, v2, p1}, Landroid/app/NotificationManager;->notify(ILandroid/app/Notification;)V

    .line 3890
    const-string p1, "Check the notification shade"

    invoke-virtual {p0, p1}, Lapp/flux/phone/Main;->toast(Ljava/lang/String;)V

    .line 3891
    return-void
.end method

.method timeline(Lapp/flux/phone/Main$P;)V
    .locals 16

    .line 1009
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    new-instance v2, Lapp/flux/phone/Main$Sheet;

    const-string v3, "Call history"

    iget-object v4, v1, Lapp/flux/phone/Main$P;->name:Ljava/lang/String;

    invoke-direct {v2, v0, v3, v4}, Lapp/flux/phone/Main$Sheet;-><init>(Lapp/flux/phone/Main;Ljava/lang/String;Ljava/lang/String;)V

    .line 1010
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    .line 1011
    iget-object v4, v0, Lapp/flux/phone/Main;->history:Ljava/util/List;

    invoke-interface {v4}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :cond_0
    :goto_0
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-nez v5, :cond_a

    .line 1013
    iget-object v4, v2, Lapp/flux/phone/Main$Sheet;->body:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v4, v3}, Lapp/flux/phone/Main;->statsCard(Landroid/widget/LinearLayout;Ljava/util/List;)V

    .line 1014
    iget-object v3, v2, Lapp/flux/phone/Main$Sheet;->body:Landroid/widget/LinearLayout;

    invoke-virtual/range {p0 .. p0}, Lapp/flux/phone/Main;->col()Landroid/widget/LinearLayout;

    move-result-object v4

    const/4 v5, -0x1

    const/4 v6, -0x2

    invoke-virtual {v0, v3, v4, v5, v6}, Lapp/flux/phone/Main;->put(Landroid/widget/LinearLayout;Landroid/view/View;II)Landroid/view/View;

    move-result-object v3

    move-object v7, v3

    check-cast v7, Landroid/widget/LinearLayout;

    .line 1016
    nop

    .line 1017
    nop

    .line 1018
    iget-object v3, v0, Lapp/flux/phone/Main;->history:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v8

    const/4 v9, 0x0

    const-string v3, ""

    move v4, v9

    :goto_1
    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z

    move-result v10

    const/16 v11, 0x10

    if-nez v10, :cond_2

    .line 1062
    if-nez v4, :cond_1

    const-string v1, "No recent calls"

    iget v3, v0, Lapp/flux/phone/Main;->DIM:I

    invoke-virtual {v0, v1, v11, v3}, Lapp/flux/phone/Main;->txt(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v1

    const/16 v3, 0x3e

    invoke-virtual {v0, v7, v1, v5, v3}, Lapp/flux/phone/Main;->put(Landroid/widget/LinearLayout;Landroid/view/View;II)Landroid/view/View;

    .line 1063
    :cond_1
    invoke-virtual {v2}, Lapp/flux/phone/Main$Sheet;->show()V

    .line 1064
    return-void

    .line 1018
    :cond_2
    invoke-interface {v8}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Lapp/flux/phone/Main$P;

    .line 1019
    iget-object v12, v10, Lapp/flux/phone/Main$P;->matchKey:Ljava/lang/String;

    iget-object v13, v1, Lapp/flux/phone/Main$P;->matchKey:Ljava/lang/String;

    invoke-virtual {v12, v13}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v12

    if-nez v12, :cond_3

    goto :goto_1

    .line 1020
    :cond_3
    iget-object v12, v10, Lapp/flux/phone/Main$P;->num:Ljava/lang/String;

    invoke-virtual {v12}, Ljava/lang/String;->isEmpty()Z

    move-result v12

    if-eqz v12, :cond_4

    iget-object v12, v10, Lapp/flux/phone/Main$P;->app:Ljava/lang/String;

    invoke-virtual {v12}, Ljava/lang/String;->isEmpty()Z

    move-result v12

    if-eqz v12, :cond_4

    goto :goto_1

    .line 1021
    :cond_4
    iget-object v12, v10, Lapp/flux/phone/Main$P;->group:Ljava/lang/String;

    invoke-virtual {v3, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v12

    if-nez v12, :cond_5

    .line 1022
    iget-object v3, v10, Lapp/flux/phone/Main$P;->group:Ljava/lang/String;

    iget v12, v0, Lapp/flux/phone/Main;->accent:I

    invoke-virtual {v0, v3, v11, v12}, Lapp/flux/phone/Main;->left(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v3

    const/16 v12, 0x2a

    invoke-virtual {v0, v7, v3, v5, v12}, Lapp/flux/phone/Main;->put(Landroid/widget/LinearLayout;Landroid/view/View;II)Landroid/view/View;

    .line 1023
    iget-object v3, v10, Lapp/flux/phone/Main$P;->group:Ljava/lang/String;

    .line 1025
    :cond_5
    add-int/lit8 v4, v4, 0x1

    .line 1026
    invoke-virtual/range {p0 .. p0}, Lapp/flux/phone/Main;->col()Landroid/widget/LinearLayout;

    move-result-object v12

    invoke-virtual {v0, v7, v12, v5, v6}, Lapp/flux/phone/Main;->put(Landroid/widget/LinearLayout;Landroid/view/View;II)Landroid/view/View;

    move-result-object v12

    check-cast v12, Landroid/widget/LinearLayout;

    .line 1027
    iget v13, v0, Lapp/flux/phone/Main;->SOFT:I

    invoke-virtual {v0, v12, v13, v11}, Lapp/flux/phone/Main;->bg(Landroid/view/View;II)V

    .line 1028
    const/16 v13, 0xc

    invoke-virtual {v0, v12, v11, v13}, Lapp/flux/phone/Main;->pad(Landroid/view/View;II)V

    .line 1029
    const/4 v13, 0x4

    invoke-virtual {v0, v7, v13}, Lapp/flux/phone/Main;->gap(Landroid/widget/LinearLayout;I)V

    .line 1030
    invoke-virtual/range {p0 .. p0}, Lapp/flux/phone/Main;->row()Landroid/widget/LinearLayout;

    move-result-object v13

    const/16 v14, 0x1c

    invoke-virtual {v0, v12, v13, v5, v14}, Lapp/flux/phone/Main;->put(Landroid/widget/LinearLayout;Landroid/view/View;II)Landroid/view/View;

    move-result-object v13

    check-cast v13, Landroid/widget/LinearLayout;

    .line 1031
    nop

    .line 1032
    nop

    .line 1033
    nop

    .line 1034
    iget v14, v10, Lapp/flux/phone/Main$P;->type:I

    const/4 v15, 0x2

    const/4 v6, 0x3

    if-ne v14, v15, :cond_6

    const v14, 0xe0b2

    goto :goto_2

    :cond_6
    iget v14, v10, Lapp/flux/phone/Main$P;->type:I

    if-ne v14, v6, :cond_7

    const v14, 0xe0b4

    goto :goto_2

    :cond_7
    const v14, 0xe0b5

    .line 1035
    :goto_2
    nop

    .line 1036
    iget v15, v10, Lapp/flux/phone/Main$P;->type:I

    if-ne v15, v6, :cond_8

    iget v6, v0, Lapp/flux/phone/Main;->RED:I

    goto :goto_3

    :cond_8
    iget v6, v0, Lapp/flux/phone/Main;->accent:I

    .line 1033
    :goto_3
    const/16 v15, 0x14

    invoke-virtual {v0, v14, v15, v6}, Lapp/flux/phone/Main;->icon(III)Landroid/widget/TextView;

    move-result-object v6

    .line 1037
    nop

    .line 1038
    nop

    .line 1031
    const/16 v14, 0x1a

    invoke-virtual {v0, v13, v6, v14, v5}, Lapp/flux/phone/Main;->put(Landroid/widget/LinearLayout;Landroid/view/View;II)Landroid/view/View;

    .line 1039
    const/16 v6, 0x8

    invoke-virtual {v0, v13, v6}, Lapp/flux/phone/Main;->gap(Landroid/widget/LinearLayout;I)V

    .line 1040
    iget-object v15, v10, Lapp/flux/phone/Main$P;->info:Ljava/lang/String;

    iget v6, v0, Lapp/flux/phone/Main;->FG:I

    invoke-virtual {v0, v15, v11, v6}, Lapp/flux/phone/Main;->left(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v6

    invoke-virtual {v0, v13, v6, v9, v5}, Lapp/flux/phone/Main;->put(Landroid/widget/LinearLayout;Landroid/view/View;II)Landroid/view/View;

    .line 1041
    const/16 v6, 0x16

    iget v11, v0, Lapp/flux/phone/Main;->DIM:I

    const v15, 0xe5cf

    invoke-virtual {v0, v15, v6, v11}, Lapp/flux/phone/Main;->icon(III)Landroid/widget/TextView;

    move-result-object v6

    invoke-virtual {v0, v13, v6, v14, v5}, Lapp/flux/phone/Main;->put(Landroid/widget/LinearLayout;Landroid/view/View;II)Landroid/view/View;

    move-result-object v6

    check-cast v6, Landroid/widget/TextView;

    .line 1043
    nop

    .line 1044
    nop

    .line 1045
    nop

    .line 1046
    new-instance v11, Ljava/lang/StringBuilder;

    iget-object v13, v10, Lapp/flux/phone/Main$P;->app:Ljava/lang/String;

    invoke-virtual {v13}, Ljava/lang/String;->isEmpty()Z

    move-result v13

    if-eqz v13, :cond_9

    iget-object v13, v10, Lapp/flux/phone/Main$P;->num:Ljava/lang/String;

    goto :goto_4

    :cond_9
    iget-object v13, v10, Lapp/flux/phone/Main$P;->app:Ljava/lang/String;

    invoke-static {v13}, Lapp/flux/phone/AppSource;->label(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    :goto_4
    invoke-static {v13}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v13

    invoke-direct {v11, v13}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 1047
    const-string v13, "   \u00b7   "

    invoke-virtual {v11, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    .line 1048
    iget-wide v13, v10, Lapp/flux/phone/Main$P;->duration:J

    invoke-static {v13, v14}, Landroid/text/format/DateUtils;->formatElapsedTime(J)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v11, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    .line 1046
    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    .line 1049
    nop

    .line 1050
    iget v11, v0, Lapp/flux/phone/Main;->DIM:I

    .line 1045
    const/16 v13, 0xf

    invoke-virtual {v0, v10, v13, v11}, Lapp/flux/phone/Main;->left(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v10

    .line 1051
    nop

    .line 1052
    nop

    .line 1043
    const/16 v11, 0x20

    invoke-virtual {v0, v12, v10, v5, v11}, Lapp/flux/phone/Main;->put(Landroid/widget/LinearLayout;Landroid/view/View;II)Landroid/view/View;

    move-result-object v10

    check-cast v10, Landroid/widget/TextView;

    .line 1042
    nop

    .line 1053
    const/16 v11, 0x8

    invoke-virtual {v10, v11}, Landroid/widget/TextView;->setVisibility(I)V

    .line 1054
    nop

    .line 1055
    new-instance v11, Lapp/flux/phone/Main$$ExternalSyntheticLambda122;

    invoke-direct {v11, v0, v10, v6}, Lapp/flux/phone/Main$$ExternalSyntheticLambda122;-><init>(Lapp/flux/phone/Main;Landroid/widget/TextView;Landroid/widget/TextView;)V

    .line 1054
    invoke-virtual {v12, v11}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const/4 v6, -0x2

    goto/16 :goto_1

    .line 1011
    :cond_a
    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lapp/flux/phone/Main$P;

    .line 1012
    iget-object v6, v1, Lapp/flux/phone/Main$P;->matchKey:Ljava/lang/String;

    invoke-virtual {v6}, Ljava/lang/String;->isEmpty()Z

    move-result v6

    if-nez v6, :cond_0

    iget-object v6, v1, Lapp/flux/phone/Main$P;->matchKey:Ljava/lang/String;

    iget-object v7, v5, Lapp/flux/phone/Main$P;->matchKey:Ljava/lang/String;

    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_0

    invoke-interface {v3, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto/16 :goto_0
.end method

.method toolsForRecording(Lapp/flux/phone/Main$Sheet;Ljava/io/File;Lapp/flux/phone/Main$Sheet;)V
    .locals 10

    .line 5322
    invoke-virtual {p2}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v6

    .line 5323
    iget-object v0, p0, Lapp/flux/phone/Main;->prefs:Landroid/content/SharedPreferences;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "pin."

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const/4 v7, 0x0

    invoke-interface {v0, v1, v7}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v3

    .line 5324
    nop

    .line 5325
    nop

    .line 5326
    if-eqz v3, :cond_0

    const-string v0, "Unpin recording"

    goto :goto_0

    :cond_0
    const-string v0, "Pin recording"

    :goto_0
    move-object v8, v0

    .line 5327
    new-instance v9, Lapp/flux/phone/Main$$ExternalSyntheticLambda108;

    move-object v0, v9

    move-object v1, p0

    move-object v2, v6

    move-object v4, p2

    move-object v5, p3

    invoke-direct/range {v0 .. v5}, Lapp/flux/phone/Main$$ExternalSyntheticLambda108;-><init>(Lapp/flux/phone/Main;Ljava/lang/String;ZLjava/io/File;Lapp/flux/phone/Main$Sheet;)V

    .line 5324
    const v0, 0xe838

    invoke-virtual {p1, v0, v8, v9}, Lapp/flux/phone/Main$Sheet;->item(ILjava/lang/String;Ljava/lang/Runnable;)V

    .line 5331
    nop

    .line 5332
    nop

    .line 5333
    nop

    .line 5334
    new-instance v0, Lapp/flux/phone/Main$$ExternalSyntheticLambda109;

    invoke-direct {v0, p0, v6, p2, p3}, Lapp/flux/phone/Main$$ExternalSyntheticLambda109;-><init>(Lapp/flux/phone/Main;Ljava/lang/String;Ljava/io/File;Lapp/flux/phone/Main$Sheet;)V

    .line 5331
    const p3, 0xe3c9

    const-string v1, "Rename"

    invoke-virtual {p1, p3, v1, v0}, Lapp/flux/phone/Main$Sheet;->item(ILjava/lang/String;Ljava/lang/Runnable;)V

    .line 5340
    iget-object p3, p0, Lapp/flux/phone/Main;->prefs:Landroid/content/SharedPreferences;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "text."

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, ""

    invoke-interface {p3, v0, v1}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p3

    .line 5341
    invoke-virtual {p3}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_1

    .line 5342
    iget-object v0, p1, Lapp/flux/phone/Main$Sheet;->body:Landroid/widget/LinearLayout;

    iget v1, p0, Lapp/flux/phone/Main;->FG:I

    const/16 v2, 0xf

    invoke-virtual {p0, p3, v2, v1}, Lapp/flux/phone/Main;->left(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object p3

    const/4 v1, -0x1

    const/4 v3, -0x2

    invoke-virtual {p0, v0, p3, v1, v3}, Lapp/flux/phone/Main;->put(Landroid/widget/LinearLayout;Landroid/view/View;II)Landroid/view/View;

    move-result-object p3

    check-cast p3, Landroid/widget/TextView;

    .line 5343
    invoke-virtual {p3, v7}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 5344
    const/4 v0, 0x1

    invoke-virtual {p3, v0}, Landroid/widget/TextView;->setTextIsSelectable(Z)V

    .line 5345
    const/16 v0, 0xc

    invoke-virtual {p0, p3, v0, v2}, Lapp/flux/phone/Main;->pad(Landroid/view/View;II)V

    .line 5347
    :cond_1
    sget p3, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v0, 0x21

    if-lt p3, v0, :cond_2

    .line 5348
    nop

    .line 5349
    nop

    .line 5350
    nop

    .line 5351
    new-instance p3, Lapp/flux/phone/Main$$ExternalSyntheticLambda110;

    invoke-direct {p3, p0, p2}, Lapp/flux/phone/Main$$ExternalSyntheticLambda110;-><init>(Lapp/flux/phone/Main;Ljava/io/File;)V

    .line 5348
    const p2, 0xe029

    const-string v0, "Transcribe offline"

    invoke-virtual {p1, p2, v0, p3}, Lapp/flux/phone/Main$Sheet;->item(ILjava/lang/String;Ljava/lang/Runnable;)V

    .line 5361
    :cond_2
    return-void
.end method

.method topSurface()I
    .locals 1

    .line 301
    iget-boolean v0, p0, Lapp/flux/phone/Main;->searching:Z

    if-eqz v0, :cond_0

    iget v0, p0, Lapp/flux/phone/Main;->BAR:I

    goto :goto_0

    :cond_0
    iget v0, p0, Lapp/flux/phone/Main;->BG:I

    :goto_0
    return v0
.end method

.method transfer(Landroid/net/Uri;Z)V
    .locals 2

    .line 4958
    sget-object v0, Lapp/flux/phone/Main;->pool:Ljava/util/concurrent/ExecutorService;

    .line 4959
    new-instance v1, Lapp/flux/phone/Main$$ExternalSyntheticLambda270;

    invoke-direct {v1, p0, p2, p1}, Lapp/flux/phone/Main$$ExternalSyntheticLambda270;-><init>(Lapp/flux/phone/Main;ZLandroid/net/Uri;)V

    .line 4958
    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 5029
    return-void
.end method

.method updateBanner()V
    .locals 15

    .line 1716
    iget-object v0, p0, Lapp/flux/phone/Main;->floatingCall:Landroid/widget/LinearLayout;

    if-eqz v0, :cond_0

    .line 1717
    iget-object v0, p0, Lapp/flux/phone/Main;->contentFrame:Landroid/widget/FrameLayout;

    iget-object v1, p0, Lapp/flux/phone/Main;->floatingCall:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->removeView(Landroid/view/View;)V

    .line 1718
    const/4 v0, 0x0

    iput-object v0, p0, Lapp/flux/phone/Main;->floatingCall:Landroid/widget/LinearLayout;

    .line 1720
    :cond_0
    iget-object v0, p0, Lapp/flux/phone/Main;->banner:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 1721
    invoke-static {}, Lapp/flux/phone/Line;->main()Landroid/telecom/Call;

    move-result-object v0

    .line 1722
    const/4 v1, 0x0

    if-eqz v0, :cond_1

    iget-object v2, p0, Lapp/flux/phone/Main;->activeTranscript:Lapp/flux/phone/AudioTools$Transcript;

    if-eqz v2, :cond_1

    iget-object v2, p0, Lapp/flux/phone/Main;->activeTranscript:Lapp/flux/phone/AudioTools$Transcript;

    invoke-virtual {v2, v1}, Lapp/flux/phone/AudioTools$Transcript;->finish(Z)V

    .line 1723
    :cond_1
    if-eqz v0, :cond_2

    iget-object v2, p0, Lapp/flux/phone/Main;->audioPlayback:Lapp/flux/phone/Main$Sheet;

    if-eqz v2, :cond_2

    iget-object v2, p0, Lapp/flux/phone/Main;->audioPlayback:Lapp/flux/phone/Main$Sheet;

    invoke-virtual {v2}, Lapp/flux/phone/Main$Sheet;->dismiss()V

    .line 1724
    :cond_2
    if-nez v0, :cond_3

    return-void

    .line 1725
    :cond_3
    invoke-static {v0}, Lapp/flux/phone/Line;->state(Landroid/telecom/Call;)I

    move-result v2

    const/4 v3, 0x2

    if-ne v2, v3, :cond_4

    const/4 v2, 0x1

    goto :goto_0

    :cond_4
    move v2, v1

    .line 1727
    :goto_0
    const/4 v3, -0x1

    if-nez v2, :cond_5

    iget-object v4, p0, Lapp/flux/phone/Main;->contentFrame:Landroid/widget/FrameLayout;

    if-eqz v4, :cond_5

    .line 1728
    invoke-virtual {p0}, Lapp/flux/phone/Main;->row()Landroid/widget/LinearLayout;

    move-result-object v4

    iput-object v4, p0, Lapp/flux/phone/Main;->floatingCall:Landroid/widget/LinearLayout;

    .line 1729
    new-instance v5, Landroid/widget/FrameLayout$LayoutParams;

    const/high16 v6, 0x42700000    # 60.0f

    invoke-virtual {p0, v6}, Lapp/flux/phone/Main;->d(F)I

    move-result v6

    const/16 v7, 0x30

    invoke-direct {v5, v3, v6, v7}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    .line 1730
    const/high16 v6, 0x41900000    # 18.0f

    invoke-virtual {p0, v6}, Lapp/flux/phone/Main;->d(F)I

    move-result v7

    const/high16 v8, 0x42960000    # 75.0f

    invoke-virtual {p0, v8}, Lapp/flux/phone/Main;->d(F)I

    move-result v8

    invoke-virtual {p0, v6}, Lapp/flux/phone/Main;->d(F)I

    move-result v6

    invoke-virtual {v5, v7, v8, v6, v1}, Landroid/widget/FrameLayout$LayoutParams;->setMargins(IIII)V

    .line 1731
    iget-object v6, p0, Lapp/flux/phone/Main;->contentFrame:Landroid/widget/FrameLayout;

    invoke-virtual {v6, v4, v5}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1732
    const/high16 v5, 0x41000000    # 8.0f

    invoke-virtual {p0, v5}, Lapp/flux/phone/Main;->d(F)I

    move-result v5

    int-to-float v5, v5

    invoke-virtual {v4, v5}, Landroid/widget/LinearLayout;->setElevation(F)V

    .line 1733
    nop

    .line 1734
    new-instance v5, Lapp/flux/phone/Main$9;

    invoke-direct {v5, p0}, Lapp/flux/phone/Main$9;-><init>(Lapp/flux/phone/Main;)V

    .line 1733
    invoke-virtual {v4, v5}, Landroid/widget/LinearLayout;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    .line 1757
    goto :goto_1

    :cond_5
    iget-object v4, p0, Lapp/flux/phone/Main;->banner:Landroid/widget/LinearLayout;

    invoke-virtual {p0}, Lapp/flux/phone/Main;->row()Landroid/widget/LinearLayout;

    move-result-object v5

    const/16 v6, 0x3c

    invoke-virtual {p0, v4, v5, v3, v6}, Lapp/flux/phone/Main;->put(Landroid/widget/LinearLayout;Landroid/view/View;II)Landroid/view/View;

    move-result-object v4

    check-cast v4, Landroid/widget/LinearLayout;

    .line 1758
    :goto_1
    const/16 v5, 0x9

    const/4 v6, 0x4

    invoke-virtual {p0, v4, v5, v6}, Lapp/flux/phone/Main;->pad(Landroid/view/View;II)V

    .line 1759
    iget v5, p0, Lapp/flux/phone/Main;->SOFT:I

    const/16 v7, 0x1a

    invoke-virtual {p0, v4, v5, v7}, Lapp/flux/phone/Main;->bg(Landroid/view/View;II)V

    .line 1760
    const/16 v5, 0x15

    iget v7, p0, Lapp/flux/phone/Main;->GREEN:I

    const v8, 0xe0b0

    invoke-virtual {p0, v8, v5, v7}, Lapp/flux/phone/Main;->icon(III)Landroid/widget/TextView;

    move-result-object v5

    const/16 v7, 0x20

    invoke-virtual {p0, v4, v5, v7, v3}, Lapp/flux/phone/Main;->put(Landroid/widget/LinearLayout;Landroid/view/View;II)Landroid/view/View;

    .line 1761
    const/4 v5, 0x6

    invoke-virtual {p0, v4, v5}, Lapp/flux/phone/Main;->gap(Landroid/widget/LinearLayout;I)V

    .line 1762
    invoke-virtual {p0}, Lapp/flux/phone/Main;->col()Landroid/widget/LinearLayout;

    move-result-object v5

    const/4 v7, -0x2

    invoke-virtual {p0, v4, v5, v1, v7}, Lapp/flux/phone/Main;->put(Landroid/widget/LinearLayout;Landroid/view/View;II)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/LinearLayout;

    .line 1763
    invoke-static {v0}, Lapp/flux/phone/Line;->name(Landroid/telecom/Call;)Ljava/lang/String;

    move-result-object v5

    const/16 v7, 0x10

    iget v9, p0, Lapp/flux/phone/Main;->FG:I

    invoke-virtual {p0, v5, v7, v9}, Lapp/flux/phone/Main;->left(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v5

    const/16 v7, 0x16

    invoke-virtual {p0, v1, v5, v3, v7}, Lapp/flux/phone/Main;->put(Landroid/widget/LinearLayout;Landroid/view/View;II)Landroid/view/View;

    .line 1764
    invoke-virtual {v0}, Landroid/telecom/Call;->getDetails()Landroid/telecom/Call$Details;

    move-result-object v5

    invoke-virtual {v5}, Landroid/telecom/Call$Details;->getConnectTimeMillis()J

    move-result-wide v9

    .line 1765
    invoke-static {v0}, Lapp/flux/phone/Line;->state(Landroid/telecom/Call;)I

    move-result v5

    if-ne v5, v6, :cond_6

    const-wide/16 v5, 0x0

    cmp-long v7, v9, v5

    if-lez v7, :cond_6

    .line 1766
    new-instance v7, Landroid/widget/Chronometer;

    invoke-direct {v7, p0}, Landroid/widget/Chronometer;-><init>(Landroid/content/Context;)V

    const/16 v11, 0x14

    invoke-virtual {p0, v1, v7, v3, v11}, Lapp/flux/phone/Main;->put(Landroid/widget/LinearLayout;Landroid/view/View;II)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/Chronometer;

    .line 1767
    iget v3, p0, Lapp/flux/phone/Main;->GREEN:I

    invoke-virtual {v1, v3}, Landroid/widget/Chronometer;->setTextColor(I)V

    .line 1768
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v11

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v13

    sub-long/2addr v13, v9

    invoke-static {v5, v6, v13, v14}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v5

    sub-long/2addr v11, v5

    invoke-virtual {v1, v11, v12}, Landroid/widget/Chronometer;->setBase(J)V

    .line 1769
    invoke-virtual {v1}, Landroid/widget/Chronometer;->start()V

    .line 1770
    goto :goto_3

    .line 1771
    :cond_6
    nop

    .line 1772
    nop

    .line 1773
    nop

    .line 1774
    if-eqz v2, :cond_7

    .line 1775
    const-string v5, "Incoming call"

    goto :goto_2

    .line 1776
    :cond_7
    invoke-static {v0}, Lapp/flux/phone/Line;->state(Landroid/telecom/Call;)I

    move-result v5

    const/4 v6, 0x3

    if-ne v5, v6, :cond_8

    .line 1777
    const-string v5, "On hold"

    goto :goto_2

    .line 1778
    :cond_8
    const-string v5, "Return to call"

    .line 1779
    :goto_2
    nop

    .line 1780
    iget v6, p0, Lapp/flux/phone/Main;->DIM:I

    .line 1773
    const/16 v7, 0xd

    invoke-virtual {p0, v5, v7, v6}, Lapp/flux/phone/Main;->left(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v5

    .line 1781
    nop

    .line 1782
    nop

    .line 1771
    const/16 v6, 0x13

    invoke-virtual {p0, v1, v5, v3, v6}, Lapp/flux/phone/Main;->put(Landroid/widget/LinearLayout;Landroid/view/View;II)Landroid/view/View;

    .line 1783
    :goto_3
    new-instance v1, Lapp/flux/phone/Main$$ExternalSyntheticLambda251;

    invoke-direct {v1, p0}, Lapp/flux/phone/Main$$ExternalSyntheticLambda251;-><init>(Lapp/flux/phone/Main;)V

    invoke-virtual {p0, v4, v1}, Lapp/flux/phone/Main;->click(Landroid/view/View;Ljava/lang/Runnable;)V

    .line 1785
    nop

    .line 1786
    nop

    .line 1787
    nop

    .line 1788
    nop

    .line 1789
    if-eqz v2, :cond_9

    const-string v1, "Decline"

    goto :goto_4

    :cond_9
    const-string v1, "End call"

    .line 1790
    :goto_4
    iget v3, p0, Lapp/flux/phone/Main;->BG:I

    .line 1791
    new-instance v5, Lapp/flux/phone/Main$$ExternalSyntheticLambda252;

    invoke-direct {v5, v0, v2}, Lapp/flux/phone/Main$$ExternalSyntheticLambda252;-><init>(Landroid/telecom/Call;Z)V

    .line 1787
    const v6, 0xe0b1

    invoke-virtual {p0, v6, v1, v3, v5}, Lapp/flux/phone/Main;->btn(ILjava/lang/String;ILjava/lang/Runnable;)Landroid/widget/TextView;

    move-result-object v1

    .line 1797
    nop

    .line 1798
    nop

    .line 1785
    const/16 v3, 0x2e

    invoke-virtual {p0, v4, v1, v3, v3}, Lapp/flux/phone/Main;->put(Landroid/widget/LinearLayout;Landroid/view/View;II)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    .line 1784
    nop

    .line 1799
    iget v5, p0, Lapp/flux/phone/Main;->RED:I

    const/16 v6, 0x1c

    invoke-virtual {p0, v1, v5, v6}, Lapp/flux/phone/Main;->bg(Landroid/view/View;II)V

    .line 1800
    if-eqz v2, :cond_a

    .line 1801
    const/16 v1, 0x8

    invoke-virtual {p0, v4, v1}, Lapp/flux/phone/Main;->gap(Landroid/widget/LinearLayout;I)V

    .line 1803
    nop

    .line 1804
    nop

    .line 1805
    nop

    .line 1806
    nop

    .line 1807
    nop

    .line 1808
    iget v1, p0, Lapp/flux/phone/Main;->BG:I

    .line 1809
    new-instance v5, Lapp/flux/phone/Main$$ExternalSyntheticLambda253;

    invoke-direct {v5, p0, v0}, Lapp/flux/phone/Main$$ExternalSyntheticLambda253;-><init>(Lapp/flux/phone/Main;Landroid/telecom/Call;)V

    .line 1805
    const-string v0, "Answer"

    invoke-virtual {p0, v8, v0, v1, v5}, Lapp/flux/phone/Main;->btn(ILjava/lang/String;ILjava/lang/Runnable;)Landroid/widget/TextView;

    move-result-object v0

    .line 1815
    nop

    .line 1816
    nop

    .line 1803
    invoke-virtual {p0, v4, v0, v3, v3}, Lapp/flux/phone/Main;->put(Landroid/widget/LinearLayout;Landroid/view/View;II)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    .line 1802
    nop

    .line 1817
    iget v1, p0, Lapp/flux/phone/Main;->GREEN:I

    invoke-virtual {p0, v0, v1, v6}, Lapp/flux/phone/Main;->bg(Landroid/view/View;II)V

    .line 1819
    :cond_a
    if-eqz v2, :cond_b

    iget-object v0, p0, Lapp/flux/phone/Main;->banner:Landroid/widget/LinearLayout;

    const/16 v1, 0xa

    invoke-virtual {p0, v0, v1}, Lapp/flux/phone/Main;->gap(Landroid/widget/LinearLayout;I)V

    .line 1820
    :cond_b
    return-void
.end method

.method updateMe()V
    .locals 4

    .line 76
    iget-object v0, p0, Lapp/flux/phone/Main;->me:Landroid/widget/FrameLayout;

    iget-object v1, p0, Lapp/flux/phone/Main;->prefs:Landroid/content/SharedPreferences;

    const-string v2, "me.name"

    const-string v3, ""

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Lapp/flux/phone/Main;->savedFace:Landroid/graphics/Bitmap;

    const/16 v3, 0x26

    invoke-virtual {p0, v0, v3, v1, v2}, Lapp/flux/phone/Main;->paintMe(Landroid/widget/FrameLayout;ILjava/lang/String;Landroid/graphics/Bitmap;)V

    .line 77
    return-void
.end method

.method updateNav()V
    .locals 4

    .line 4132
    invoke-virtual {p0}, Lapp/flux/phone/Main;->navOrder()Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lapp/flux/phone/Main;->prefs:Landroid/content/SharedPreferences;

    const-string v2, "showRecordings"

    const/4 v3, 0x0

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    invoke-static {v0, v1}, Lapp/flux/phone/Recents;->navigation(Ljava/lang/String;Z)Ljava/lang/String;

    move-result-object v0

    .line 4133
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget v2, p0, Lapp/flux/phone/Main;->tab:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 4134
    iput v3, p0, Lapp/flux/phone/Main;->tab:I

    .line 4135
    invoke-virtual {p0}, Lapp/flux/phone/Main;->refresh()V

    .line 4136
    iget-object v0, p0, Lapp/flux/phone/Main;->list:Landroid/widget/ListView;

    invoke-virtual {v0, v3}, Landroid/widget/ListView;->setSelection(I)V

    .line 4138
    :cond_0
    const/4 v0, -0x1

    invoke-virtual {p0, v0}, Lapp/flux/phone/Main;->navbar(I)V

    .line 4139
    return-void
.end method

.method updatePadding()V
    .locals 6

    .line 333
    iget-boolean v0, p0, Lapp/flux/phone/Main;->floating:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    iget v0, p0, Lapp/flux/phone/Main;->systemBottom:I

    goto :goto_0

    :cond_0
    move v0, v1

    .line 334
    :goto_0
    iget-object v2, p0, Lapp/flux/phone/Main;->list:Landroid/widget/ListView;

    .line 335
    const/high16 v3, 0x41600000    # 14.0f

    invoke-virtual {p0, v3}, Lapp/flux/phone/Main;->d(F)I

    move-result v3

    .line 336
    nop

    .line 337
    iget-object v4, p0, Lapp/flux/phone/Main;->letters:Landroid/widget/TextView;

    if-nez v4, :cond_1

    const/16 v4, 0xe

    goto :goto_1

    :cond_1
    const/16 v4, 0x20

    :goto_1
    int-to-float v4, v4

    invoke-virtual {p0, v4}, Lapp/flux/phone/Main;->d(F)I

    move-result v4

    .line 338
    iget-boolean v5, p0, Lapp/flux/phone/Main;->searching:Z

    if-eqz v5, :cond_2

    const/16 v5, 0xc

    goto :goto_3

    :cond_2
    iget-boolean v5, p0, Lapp/flux/phone/Main;->floating:Z

    if-eqz v5, :cond_3

    const/16 v5, 0xa8

    goto :goto_2

    :cond_3
    const/16 v5, 0x62

    :goto_2
    add-int/lit8 v5, v5, 0x44

    :goto_3
    int-to-float v5, v5

    invoke-virtual {p0, v5}, Lapp/flux/phone/Main;->d(F)I

    move-result v5

    add-int/2addr v0, v5

    .line 334
    invoke-virtual {v2, v3, v1, v4, v0}, Landroid/widget/ListView;->setPadding(IIII)V

    .line 339
    return-void
.end method

.method voiceQuery()V
    .locals 3

    .line 370
    nop

    .line 371
    :try_start_0
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.speech.action.RECOGNIZE_SPEECH"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 373
    const-string v1, "android.speech.extra.LANGUAGE_MODEL"

    const-string v2, "free_form"

    .line 372
    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    .line 374
    const-string v1, "android.speech.extra.LANGUAGE"

    iget-object v2, p0, Lapp/flux/phone/Main;->ai:Lapp/flux/phone/FluxAI;

    invoke-virtual {v2}, Lapp/flux/phone/FluxAI;->lang()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    .line 375
    const-string v1, "android.speech.extra.PREFER_OFFLINE"

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    move-result-object v0

    .line 376
    nop

    .line 370
    const/4 v1, 0x3

    invoke-virtual {p0, v0, v1}, Lapp/flux/phone/Main;->startActivityForResult(Landroid/content/Intent;I)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 377
    goto :goto_0

    :catch_0
    move-exception v0

    .line 378
    const-string v0, "Voice search is unavailable"

    invoke-virtual {p0, v0}, Lapp/flux/phone/Main;->toast(Ljava/lang/String;)V

    .line 380
    :goto_0
    return-void
.end method

.method voiceResults(Ljava/lang/String;)V
    .locals 4

    .line 384
    invoke-static {p1}, Lapp/flux/phone/Insights;->recordings(Ljava/lang/String;)Z

    move-result v0

    const/16 v1, 0x8

    const/4 v2, 0x1

    if-nez v0, :cond_1

    .line 385
    iget v0, p0, Lapp/flux/phone/Main;->tab:I

    if-ne v0, v1, :cond_0

    const-string v0, "(?iu).*(contact|\u062c\u0647\u0627\u062a \u0627\u0644\u0627\u062a\u0635\u0627\u0644).*"

    invoke-virtual {p1, v0}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 383
    :cond_0
    const/4 v0, 0x0

    goto :goto_0

    :cond_1
    move v0, v2

    .line 386
    :goto_0
    if-eqz v0, :cond_2

    invoke-virtual {p0}, Lapp/flux/phone/Main;->locked()Z

    move-result v3

    if-eqz v3, :cond_2

    .line 387
    new-instance v0, Lapp/flux/phone/Main$$ExternalSyntheticLambda22;

    invoke-direct {v0, p0, p1}, Lapp/flux/phone/Main$$ExternalSyntheticLambda22;-><init>(Lapp/flux/phone/Main;Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Lapp/flux/phone/Main;->authenticate(Ljava/lang/Runnable;)V

    .line 388
    return-void

    .line 390
    :cond_2
    if-eqz v0, :cond_3

    goto :goto_1

    :cond_3
    const/4 v1, 0x2

    :goto_1
    iput v1, p0, Lapp/flux/phone/Main;->tab:I

    .line 391
    iget v1, p0, Lapp/flux/phone/Main;->tab:I

    invoke-virtual {p0, v1}, Lapp/flux/phone/Main;->navbar(I)V

    .line 392
    if-eqz v0, :cond_4

    invoke-virtual {p0}, Lapp/flux/phone/Main;->loadClips()V

    .line 393
    :cond_4
    invoke-virtual {p0, v2}, Lapp/flux/phone/Main;->searchMode(Z)V

    .line 394
    iget-object v0, p0, Lapp/flux/phone/Main;->query:Landroid/widget/EditText;

    invoke-static {p1}, Lapp/flux/phone/Insights;->search(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 395
    invoke-virtual {p0}, Lapp/flux/phone/Main;->refresh()V

    .line 396
    return-void
.end method

.method watch(Landroid/widget/EditText;Ljava/lang/Runnable;)V
    .locals 1

    .line 1254
    nop

    .line 1255
    new-instance v0, Lapp/flux/phone/Main$8;

    invoke-direct {v0, p0, p2}, Lapp/flux/phone/Main$8;-><init>(Lapp/flux/phone/Main;Ljava/lang/Runnable;)V

    .line 1254
    invoke-virtual {p1, v0}, Landroid/widget/EditText;->addTextChangedListener(Landroid/text/TextWatcher;)V

    .line 1264
    return-void
.end method
