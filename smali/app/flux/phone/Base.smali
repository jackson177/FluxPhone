.class Lapp/flux/phone/Base;
.super Landroid/app/Activity;
.source "Base.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lapp/flux/phone/Base$CardDialog;
    }
.end annotation


# static fields
.field static final cache:Landroid/util/LruCache;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/LruCache<",
            "Ljava/lang/String;",
            "Landroid/graphics/Bitmap;",
            ">;"
        }
    .end annotation
.end field

.field static final ease:Landroid/view/animation/Interpolator;

.field static final pool:Ljava/util/concurrent/ExecutorService;


# instance fields
.field BAR:I

.field BG:I

.field CARD:I

.field DIM:I

.field FG:I

.field GREEN:I

.field RED:I

.field SOFT:I

.field accent:I

.field final ai:Lapp/flux/phone/FluxAI;

.field bold:Landroid/graphics/Typeface;

.field controlSymbols:Landroid/graphics/Typeface;

.field icons:Landroid/graphics/Typeface;

.field mixSeed:I

.field navFill:I

.field navInk:I

.field navSymbols:Landroid/graphics/Typeface;

.field onAccent:I

.field private final pendingPhotos:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Ljava/lang/ref/WeakReference<",
            "Lapp/flux/phone/Monogram;",
            ">;>;>;"
        }
    .end annotation
.end field

.field prefs:Landroid/content/SharedPreferences;

.field privateNote:Landroid/app/Dialog;

.field volatile region:Ljava/lang/String;

.field regular:Landroid/graphics/Typeface;

.field root:Landroid/widget/LinearLayout;

.field selectedSymbols:Landroid/graphics/Typeface;

.field weights:[Landroid/graphics/Typeface;


# direct methods
.method static constructor <clinit>()V
    .locals 4

    .line 58
    const/4 v0, 0x3

    invoke-static {v0}, Ljava/util/concurrent/Executors;->newFixedThreadPool(I)Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    sput-object v0, Lapp/flux/phone/Base;->pool:Ljava/util/concurrent/ExecutorService;

    .line 60
    new-instance v0, Lapp/flux/phone/Base$1;

    const v1, 0x8000

    invoke-direct {v0, v1}, Lapp/flux/phone/Base$1;-><init>(I)V

    .line 59
    sput-object v0, Lapp/flux/phone/Base;->cache:Landroid/util/LruCache;

    .line 274
    new-instance v0, Landroid/view/animation/PathInterpolator;

    const/4 v1, 0x0

    const/high16 v2, 0x3f800000    # 1.0f

    const v3, 0x3e4ccccd    # 0.2f

    invoke-direct {v0, v3, v1, v1, v2}, Landroid/view/animation/PathInterpolator;-><init>(FFFF)V

    .line 273
    sput-object v0, Lapp/flux/phone/Base;->ease:Landroid/view/animation/Interpolator;

    .line 274
    return-void
.end method

.method constructor <init>()V
    .locals 1

    .line 19
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    .line 20
    new-instance v0, Lapp/flux/phone/FluxAI;

    invoke-direct {v0, p0}, Lapp/flux/phone/FluxAI;-><init>(Lapp/flux/phone/Base;)V

    iput-object v0, p0, Lapp/flux/phone/Base;->ai:Lapp/flux/phone/FluxAI;

    .line 21
    new-instance v0, Ljava/util/Random;

    invoke-direct {v0}, Ljava/util/Random;-><init>()V

    invoke-virtual {v0}, Ljava/util/Random;->nextInt()I

    move-result v0

    iput v0, p0, Lapp/flux/phone/Base;->mixSeed:I

    .line 22
    const v0, -0xe6e5e5

    iput v0, p0, Lapp/flux/phone/Base;->BG:I

    .line 23
    const v0, -0xd3d1d0

    iput v0, p0, Lapp/flux/phone/Base;->CARD:I

    .line 24
    const v0, -0x3f3a36

    iput v0, p0, Lapp/flux/phone/Base;->DIM:I

    .line 25
    const v0, -0x90806

    iput v0, p0, Lapp/flux/phone/Base;->FG:I

    .line 26
    const v0, -0xdbd9d9

    iput v0, p0, Lapp/flux/phone/Base;->BAR:I

    .line 27
    const v0, -0xc5c2c0

    iput v0, p0, Lapp/flux/phone/Base;->SOFT:I

    .line 28
    const v0, -0x8e95

    iput v0, p0, Lapp/flux/phone/Base;->RED:I

    .line 29
    const v0, -0x640a45

    iput v0, p0, Lapp/flux/phone/Base;->GREEN:I

    .line 38
    const/16 v0, 0x9

    new-array v0, v0, [Landroid/graphics/Typeface;

    iput-object v0, p0, Lapp/flux/phone/Base;->weights:[Landroid/graphics/Typeface;

    .line 55
    const v0, -0x3e362f

    iput v0, p0, Lapp/flux/phone/Base;->accent:I

    .line 445
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lapp/flux/phone/Base;->pendingPhotos:Ljava/util/Map;

    .line 19
    return-void
.end method

.method static synthetic lambda$12(Ljava/util/function/Consumer;Landroid/view/View;)Z
    .locals 0

    .line 690
    const-string p1, "+"

    invoke-interface {p0, p1}, Ljava/util/function/Consumer;->accept(Ljava/lang/Object;)V

    .line 691
    const/4 p0, 0x1

    return p0
.end method

.method static synthetic lambda$17(ILandroid/graphics/ImageDecoder;Landroid/graphics/ImageDecoder$ImageInfo;Landroid/graphics/ImageDecoder$Source;)V
    .locals 5

    .line 995
    const/4 p3, 0x1

    invoke-virtual {p1, p3}, Landroid/graphics/ImageDecoder;->setAllocator(I)V

    .line 996
    sget-object v0, Landroid/graphics/ColorSpace$Named;->SRGB:Landroid/graphics/ColorSpace$Named;

    invoke-static {v0}, Landroid/graphics/ColorSpace;->get(Landroid/graphics/ColorSpace$Named;)Landroid/graphics/ColorSpace;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/graphics/ImageDecoder;->setTargetColorSpace(Landroid/graphics/ColorSpace;)V

    .line 997
    invoke-virtual {p2}, Landroid/graphics/ImageDecoder$ImageInfo;->getSize()Landroid/util/Size;

    move-result-object v0

    invoke-virtual {v0}, Landroid/util/Size;->getWidth()I

    move-result v0

    invoke-virtual {p2}, Landroid/graphics/ImageDecoder$ImageInfo;->getSize()Landroid/util/Size;

    move-result-object p2

    invoke-virtual {p2}, Landroid/util/Size;->getHeight()I

    move-result p2

    .line 998
    invoke-static {v0, p2, p0}, Lapp/flux/phone/Artwork;->ratio(III)D

    move-result-wide v1

    .line 999
    nop

    .line 1000
    int-to-double v3, v0

    mul-double/2addr v3, v1

    invoke-static {v3, v4}, Ljava/lang/Math;->round(D)J

    move-result-wide v3

    long-to-int p0, v3

    invoke-static {p3, p0}, Ljava/lang/Math;->max(II)I

    move-result p0

    int-to-double v3, p2

    mul-double/2addr v3, v1

    invoke-static {v3, v4}, Ljava/lang/Math;->round(D)J

    move-result-wide v0

    long-to-int p2, v0

    invoke-static {p3, p2}, Ljava/lang/Math;->max(II)I

    move-result p2

    .line 999
    invoke-virtual {p1, p0, p2}, Landroid/graphics/ImageDecoder;->setTargetSize(II)V

    .line 1001
    return-void
.end method

.method static synthetic lambda$3(Ljava/lang/Runnable;Landroid/view/View;)V
    .locals 0

    .line 317
    invoke-interface {p0}, Ljava/lang/Runnable;->run()V

    return-void
.end method

.method static synthetic lambda$4(Landroid/widget/ImageView;Landroid/view/View;IIIIIIII)V
    .locals 0

    .line 366
    invoke-virtual {p0}, Landroid/widget/ImageView;->getWidth()I

    move-result p1

    int-to-float p1, p1

    const p2, 0x3fbeb852    # 1.49f

    mul-float/2addr p1, p2

    invoke-virtual {p0}, Landroid/widget/ImageView;->getDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object p2

    invoke-virtual {p2}, Landroid/graphics/drawable/Drawable;->getIntrinsicWidth()I

    move-result p2

    int-to-float p2, p2

    div-float/2addr p1, p2

    .line 367
    new-instance p2, Landroid/graphics/Matrix;

    invoke-direct {p2}, Landroid/graphics/Matrix;-><init>()V

    .line 368
    invoke-virtual {p2, p1, p1}, Landroid/graphics/Matrix;->setScale(FF)V

    .line 369
    invoke-virtual {p0}, Landroid/widget/ImageView;->getWidth()I

    move-result p1

    neg-int p1, p1

    int-to-float p1, p1

    const p3, 0x3e7ae148    # 0.245f

    mul-float/2addr p1, p3

    invoke-virtual {p0}, Landroid/widget/ImageView;->getHeight()I

    move-result p4

    neg-int p4, p4

    int-to-float p4, p4

    mul-float/2addr p4, p3

    invoke-virtual {p2, p1, p4}, Landroid/graphics/Matrix;->postTranslate(FF)Z

    .line 370
    invoke-virtual {p0, p2}, Landroid/widget/ImageView;->setImageMatrix(Landroid/graphics/Matrix;)V

    .line 371
    return-void
.end method

.method static synthetic lambda$5(ILandroid/graphics/ImageDecoder;Landroid/graphics/ImageDecoder$ImageInfo;Landroid/graphics/ImageDecoder$Source;)V
    .locals 3

    .line 431
    invoke-virtual {p2}, Landroid/graphics/ImageDecoder$ImageInfo;->getSize()Landroid/util/Size;

    move-result-object p3

    invoke-virtual {p3}, Landroid/util/Size;->getWidth()I

    move-result p3

    invoke-virtual {p2}, Landroid/graphics/ImageDecoder$ImageInfo;->getSize()Landroid/util/Size;

    move-result-object p2

    invoke-virtual {p2}, Landroid/util/Size;->getHeight()I

    move-result p2

    .line 433
    int-to-float p0, p0

    invoke-static {p3, p2}, Ljava/lang/Math;->min(II)I

    move-result v0

    int-to-float v0, v0

    div-float/2addr p0, v0

    invoke-static {p3, p2}, Ljava/lang/Math;->max(II)I

    move-result v0

    int-to-float v0, v0

    const/high16 v1, 0x45800000    # 4096.0f

    div-float/2addr v1, v0

    invoke-static {p0, v1}, Ljava/lang/Math;->min(FF)F

    move-result p0

    const/high16 v0, 0x3f800000    # 1.0f

    invoke-static {v0, p0}, Ljava/lang/Math;->min(FF)F

    move-result p0

    .line 432
    nop

    .line 434
    int-to-float p3, p3

    mul-float/2addr p3, p0

    invoke-static {p3}, Ljava/lang/Math;->round(F)I

    move-result p3

    const/4 v0, 0x1

    invoke-static {v0, p3}, Ljava/lang/Math;->max(II)I

    move-result p3

    .line 435
    int-to-float p2, p2

    mul-float/2addr p2, p0

    invoke-static {p2}, Ljava/lang/Math;->round(F)I

    move-result p0

    invoke-static {v0, p0}, Ljava/lang/Math;->max(II)I

    move-result p0

    .line 436
    invoke-static {p3, p0}, Ljava/lang/Math;->min(II)I

    move-result p2

    .line 437
    sub-int v1, p3, p2

    div-int/lit8 v1, v1, 0x2

    sub-int v2, p0, p2

    div-int/lit8 v2, v2, 0x2

    .line 438
    invoke-virtual {p1, v0}, Landroid/graphics/ImageDecoder;->setAllocator(I)V

    .line 439
    invoke-virtual {p1, p3, p0}, Landroid/graphics/ImageDecoder;->setTargetSize(II)V

    .line 440
    new-instance p0, Landroid/graphics/Rect;

    add-int p3, v1, p2

    add-int/2addr p2, v2

    invoke-direct {p0, v1, v2, p3, p2}, Landroid/graphics/Rect;-><init>(IIII)V

    invoke-virtual {p1, p0}, Landroid/graphics/ImageDecoder;->setCrop(Landroid/graphics/Rect;)V

    .line 441
    return-void
.end method

.method static synthetic lambda$6(Ljava/lang/String;)Ljava/util/List;
    .locals 0

    .line 462
    new-instance p0, Ljava/util/ArrayList;

    invoke-direct {p0}, Ljava/util/ArrayList;-><init>()V

    return-object p0
.end method

.method static squarePhoto(Landroid/graphics/ImageDecoder$Source;I)Landroid/graphics/Bitmap;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 429
    nop

    .line 430
    new-instance v0, Lapp/flux/phone/Base$$ExternalSyntheticLambda9;

    invoke-direct {v0, p1}, Lapp/flux/phone/Base$$ExternalSyntheticLambda9;-><init>(I)V

    .line 428
    invoke-static {p0, v0}, Landroid/graphics/ImageDecoder;->decodeBitmap(Landroid/graphics/ImageDecoder$Source;Landroid/graphics/ImageDecoder$OnHeaderDecodedListener;)Landroid/graphics/Bitmap;

    move-result-object p0

    return-object p0
.end method

.method static tone(IIF)I
    .locals 4

    .line 33
    invoke-static {p0}, Landroid/graphics/Color;->red(I)I

    move-result v0

    int-to-float v0, v0

    const/high16 v1, 0x3f800000    # 1.0f

    sub-float/2addr v1, p2

    mul-float/2addr v0, v1

    invoke-static {p1}, Landroid/graphics/Color;->red(I)I

    move-result v2

    int-to-float v2, v2

    mul-float/2addr v2, p2

    add-float/2addr v0, v2

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    .line 34
    invoke-static {p0}, Landroid/graphics/Color;->green(I)I

    move-result v2

    int-to-float v2, v2

    mul-float/2addr v2, v1

    invoke-static {p1}, Landroid/graphics/Color;->green(I)I

    move-result v3

    int-to-float v3, v3

    mul-float/2addr v3, p2

    add-float/2addr v2, v3

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    .line 35
    invoke-static {p0}, Landroid/graphics/Color;->blue(I)I

    move-result p0

    int-to-float p0, p0

    mul-float/2addr p0, v1

    invoke-static {p1}, Landroid/graphics/Color;->blue(I)I

    move-result p1

    int-to-float p1, p1

    mul-float/2addr p1, p2

    add-float/2addr p0, p1

    invoke-static {p0}, Ljava/lang/Math;->round(F)I

    move-result p0

    .line 32
    invoke-static {v0, v2, p0}, Landroid/graphics/Color;->rgb(III)I

    move-result p0

    return p0
.end method


# virtual methods
.method applyBars(Landroid/graphics/Insets;)V
    .locals 4

    .line 177
    iget-object v0, p0, Lapp/flux/phone/Base;->root:Landroid/widget/LinearLayout;

    iget v1, p1, Landroid/graphics/Insets;->left:I

    iget v2, p1, Landroid/graphics/Insets;->top:I

    iget v3, p1, Landroid/graphics/Insets;->right:I

    iget p1, p1, Landroid/graphics/Insets;->bottom:I

    invoke-virtual {p0, p1}, Lapp/flux/phone/Base;->insetBottom(I)I

    move-result p1

    invoke-virtual {v0, v1, v2, v3, p1}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 178
    return-void
.end method

.method avatar(Ljava/lang/String;Ljava/lang/String;I)Lapp/flux/phone/Monogram;
    .locals 3

    .line 448
    iget-object v0, p0, Lapp/flux/phone/Base;->prefs:Landroid/content/SharedPreferences;

    const-string v1, "shape"

    const/4 v2, 0x0

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    invoke-virtual {p0, p1, p2, p3, v0}, Lapp/flux/phone/Base;->avatar(Ljava/lang/String;Ljava/lang/String;II)Lapp/flux/phone/Monogram;

    move-result-object p1

    return-object p1
.end method

.method avatar(Ljava/lang/String;Ljava/lang/String;II)Lapp/flux/phone/Monogram;
    .locals 7

    .line 452
    new-instance v0, Lapp/flux/phone/Monogram;

    invoke-direct {v0, p0, p1, p3, p4}, Lapp/flux/phone/Monogram;-><init>(Lapp/flux/phone/Base;Ljava/lang/String;II)V

    .line 453
    if-eqz p2, :cond_3

    invoke-static {p2}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p1

    invoke-virtual {p1}, Landroid/net/Uri;->getScheme()Ljava/lang/String;

    move-result-object p1

    const-string p4, "content"

    invoke-virtual {p4, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_0

    goto :goto_0

    .line 454
    :cond_0
    int-to-float p1, p3

    invoke-virtual {p0, p1}, Lapp/flux/phone/Base;->d(F)I

    move-result p1

    invoke-static {p1}, Lapp/flux/phone/Artwork;->avatarPixels(I)I

    move-result v4

    .line 455
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p3, "face"

    invoke-direct {p1, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p3, ":"

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    .line 456
    sget-object p1, Lapp/flux/phone/Base;->cache:Landroid/util/LruCache;

    invoke-virtual {p1, v5}, Landroid/util/LruCache;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/graphics/Bitmap;

    .line 457
    if-eqz p1, :cond_1

    .line 458
    invoke-virtual {v0, p1}, Lapp/flux/phone/Monogram;->show(Landroid/graphics/Bitmap;)V

    .line 459
    return-object v0

    .line 462
    :cond_1
    iget-object p1, p0, Lapp/flux/phone/Base;->pendingPhotos:Ljava/util/Map;

    new-instance p3, Lapp/flux/phone/Base$$ExternalSyntheticLambda7;

    invoke-direct {p3}, Lapp/flux/phone/Base$$ExternalSyntheticLambda7;-><init>()V

    invoke-interface {p1, v5, p3}, Ljava/util/Map;->computeIfAbsent(Ljava/lang/Object;Ljava/util/function/Function;)Ljava/lang/Object;

    move-result-object p1

    move-object v6, p1

    check-cast v6, Ljava/util/List;

    .line 461
    nop

    .line 463
    new-instance p1, Ljava/lang/ref/WeakReference;

    invoke-direct {p1, v0}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    invoke-interface {v6, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 464
    invoke-interface {v6}, Ljava/util/List;->size()I

    move-result p1

    const/4 p3, 0x1

    if-ne p1, p3, :cond_2

    .line 465
    sget-object p1, Lapp/flux/phone/Base;->pool:Ljava/util/concurrent/ExecutorService;

    .line 466
    new-instance p3, Lapp/flux/phone/Base$$ExternalSyntheticLambda8;

    move-object v1, p3

    move-object v2, p0

    move-object v3, p2

    invoke-direct/range {v1 .. v6}, Lapp/flux/phone/Base$$ExternalSyntheticLambda8;-><init>(Lapp/flux/phone/Base;Ljava/lang/String;ILjava/lang/String;Ljava/util/List;)V

    .line 465
    invoke-interface {p1, p3}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 486
    :cond_2
    return-object v0

    .line 453
    :cond_3
    :goto_0
    return-object v0
.end method

.method bars(Landroid/view/Window;II)V
    .locals 0

    .line 376
    invoke-virtual {p1}, Landroid/view/Window;->getInsetsController()Landroid/view/WindowInsetsController;

    move-result-object p1

    .line 377
    if-eqz p1, :cond_0

    invoke-interface {p1, p2, p3}, Landroid/view/WindowInsetsController;->setSystemBarsAppearance(II)V

    .line 378
    :cond_0
    return-void
.end method

.method bg(Landroid/view/View;II)V
    .locals 0

    .line 270
    int-to-float p3, p3

    invoke-virtual {p0, p2, p3}, Lapp/flux/phone/Base;->shape(IF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 271
    return-void
.end method

.method bottomSurface()I
    .locals 1

    .line 189
    iget v0, p0, Lapp/flux/phone/Base;->BAR:I

    return v0
.end method

.method bounce(Landroid/view/View;)V
    .locals 2

    .line 256
    invoke-virtual {p1}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->cancel()V

    .line 257
    const v0, 0x3f90a3d7    # 1.13f

    invoke-virtual {p1, v0}, Landroid/view/View;->setScaleX(F)V

    .line 258
    const v0, 0x3f666666    # 0.9f

    invoke-virtual {p1, v0}, Landroid/view/View;->setScaleY(F)V

    .line 259
    invoke-virtual {p1}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    const/high16 v0, 0x3f800000    # 1.0f

    invoke-virtual {p1, v0}, Landroid/view/ViewPropertyAnimator;->scaleX(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    invoke-virtual {p1, v0}, Landroid/view/ViewPropertyAnimator;->scaleY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    sget-object v0, Lapp/flux/phone/Motion;->spring:Landroid/view/animation/Interpolator;

    invoke-virtual {p1, v0}, Landroid/view/ViewPropertyAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    const/16 v0, 0x136

    invoke-virtual {p0, v0}, Lapp/flux/phone/Base;->ms(I)I

    move-result v0

    int-to-long v0, v0

    invoke-virtual {p1, v0, v1}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/ViewPropertyAnimator;->start()V

    .line 260
    return-void
.end method

.method btn(ILjava/lang/String;ILjava/lang/Runnable;)Landroid/widget/TextView;
    .locals 1

    .line 350
    const/16 v0, 0x18

    invoke-virtual {p0, p1, v0, p3}, Lapp/flux/phone/Base;->icon(III)Landroid/widget/TextView;

    move-result-object p1

    .line 351
    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 352
    invoke-virtual {p0, p1, p4}, Lapp/flux/phone/Base;->click(Landroid/view/View;Ljava/lang/Runnable;)V

    .line 353
    return-object p1
.end method

.method buzz(Landroid/view/View;)V
    .locals 1

    .line 523
    const-string v0, "gestureBuzz"

    invoke-virtual {p0, p1, v0}, Lapp/flux/phone/Base;->buzz(Landroid/view/View;Ljava/lang/String;)V

    .line 524
    return-void
.end method

.method buzz(Landroid/view/View;Ljava/lang/String;)V
    .locals 4

    .line 527
    iget-object v0, p0, Lapp/flux/phone/Base;->prefs:Landroid/content/SharedPreferences;

    iget-object v1, p0, Lapp/flux/phone/Base;->prefs:Landroid/content/SharedPreferences;

    const-string v2, "buzz"

    const/4 v3, 0x1

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v1

    invoke-interface {v0, p2, v1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result p2

    .line 528
    if-eqz p2, :cond_1

    .line 529
    nop

    .line 530
    if-ne p2, v3, :cond_0

    const/4 p2, 0x4

    goto :goto_0

    :cond_0
    const/4 p2, 0x6

    .line 529
    :goto_0
    invoke-virtual {p1, p2}, Landroid/view/View;->performHapticFeedback(I)Z

    .line 531
    :cond_1
    return-void
.end method

.method callButton(Landroid/widget/LinearLayout;Landroid/view/View;IZ)V
    .locals 9

    .line 552
    iget-object v0, p0, Lapp/flux/phone/Base;->prefs:Landroid/content/SharedPreferences;

    const-string v1, "callShape"

    const/4 v2, 0x0

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    .line 553
    new-instance v1, Landroid/widget/FrameLayout;

    invoke-direct {v1, p0}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    const/4 v3, -0x1

    if-eqz p4, :cond_0

    goto :goto_0

    :cond_0
    move v2, v3

    :goto_0
    const/16 v4, 0x3c

    const/16 v5, 0x42

    if-eqz p4, :cond_1

    move v6, v4

    goto :goto_1

    :cond_1
    move v6, v5

    :goto_1
    invoke-virtual {p0, p1, v1, v2, v6}, Lapp/flux/phone/Base;->put(Landroid/widget/LinearLayout;Landroid/view/View;II)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/FrameLayout;

    .line 554
    const/4 v2, 0x2

    if-ne v0, v2, :cond_2

    if-eqz p4, :cond_2

    .line 555
    nop

    .line 556
    iget v6, p0, Lapp/flux/phone/Base;->BG:I

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v7, Lapp/flux/phone/Base$$ExternalSyntheticLambda18;

    invoke-direct {v7, p2}, Lapp/flux/phone/Base$$ExternalSyntheticLambda18;-><init>(Landroid/view/View;)V

    const p2, 0xe0b0

    const-string v8, "Call"

    invoke-virtual {p0, p2, v8, v6, v7}, Lapp/flux/phone/Base;->btn(ILjava/lang/String;ILjava/lang/Runnable;)Landroid/widget/TextView;

    move-result-object p2

    .line 558
    :cond_2
    const/4 v6, 0x1

    if-nez v0, :cond_3

    const/16 v7, 0x1e

    goto :goto_2

    :cond_3
    if-ne v0, v6, :cond_4

    const/16 v7, 0xf

    goto :goto_2

    :cond_4
    const/16 v7, 0x14

    :goto_2
    invoke-virtual {p0, p2, p3, v7}, Lapp/flux/phone/Base;->bg(Landroid/view/View;II)V

    .line 559
    nop

    .line 560
    nop

    .line 561
    new-instance p3, Landroid/widget/FrameLayout$LayoutParams;

    .line 562
    if-ne v0, v2, :cond_6

    .line 563
    if-eqz p4, :cond_5

    move p1, v4

    goto :goto_3

    :cond_5
    move p1, v5

    :goto_3
    int-to-float p1, p1

    invoke-virtual {p0, p1}, Lapp/flux/phone/Base;->d(F)I

    move-result v3

    goto :goto_5

    .line 564
    :cond_6
    if-eqz p4, :cond_7

    .line 565
    goto :goto_5

    .line 566
    :cond_7
    nop

    .line 568
    nop

    .line 569
    invoke-virtual {p0}, Lapp/flux/phone/Base;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v3

    iget v3, v3, Landroid/content/res/Configuration;->screenWidthDp:I

    .line 570
    invoke-virtual {p1}, Landroid/widget/LinearLayout;->getParent()Landroid/view/ViewParent;

    move-result-object v7

    instance-of v7, v7, Landroid/widget/LinearLayout;

    if-eqz v7, :cond_8

    .line 571
    invoke-virtual {p1}, Landroid/widget/LinearLayout;->getParent()Landroid/view/ViewParent;

    move-result-object p1

    check-cast p1, Landroid/widget/LinearLayout;

    invoke-virtual {p1}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result p1

    if-le p1, v6, :cond_8

    .line 572
    const/16 p1, 0x90

    goto :goto_4

    .line 573
    :cond_8
    const/16 p1, 0x34

    .line 569
    :goto_4
    sub-int/2addr v3, p1

    .line 567
    const/16 p1, 0xd2

    invoke-static {p1, v3}, Ljava/lang/Math;->min(II)I

    move-result p1

    int-to-float p1, p1

    .line 566
    invoke-virtual {p0, p1}, Lapp/flux/phone/Base;->d(F)I

    move-result v3

    .line 574
    :goto_5
    if-eqz p4, :cond_a

    if-ne v0, v2, :cond_9

    goto :goto_6

    :cond_9
    const/16 v4, 0x38

    goto :goto_6

    :cond_a
    move v4, v5

    :goto_6
    int-to-float p1, v4

    invoke-virtual {p0, p1}, Lapp/flux/phone/Base;->d(F)I

    move-result p1

    .line 575
    nop

    .line 561
    const/16 p4, 0x11

    invoke-direct {p3, v3, p1, p4}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    .line 559
    invoke-virtual {v1, p2, p3}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 576
    return-void
.end method

.method click(Landroid/view/View;Ljava/lang/Runnable;)V
    .locals 3

    .line 316
    invoke-virtual {p0, p1}, Lapp/flux/phone/Base;->spring(Landroid/view/View;)V

    .line 317
    new-instance v0, Lapp/flux/phone/Base$$ExternalSyntheticLambda5;

    invoke-direct {v0, p2}, Lapp/flux/phone/Base$$ExternalSyntheticLambda5;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 318
    invoke-virtual {p1}, Landroid/view/View;->getForeground()Landroid/graphics/drawable/Drawable;

    move-result-object p2

    if-nez p2, :cond_0

    .line 319
    nop

    .line 320
    new-instance p2, Landroid/graphics/drawable/RippleDrawable;

    .line 321
    const v0, 0x447f858c

    invoke-static {v0}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object v0

    const/4 v1, -0x1

    const/high16 v2, 0x41900000    # 18.0f

    invoke-virtual {p0, v1, v2}, Lapp/flux/phone/Base;->shape(IF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v1

    .line 320
    const/4 v2, 0x0

    invoke-direct {p2, v0, v2, v1}, Landroid/graphics/drawable/RippleDrawable;-><init>(Landroid/content/res/ColorStateList;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V

    .line 319
    invoke-virtual {p1, p2}, Landroid/view/View;->setForeground(Landroid/graphics/drawable/Drawable;)V

    .line 322
    :cond_0
    return-void
.end method

.method col()Landroid/widget/LinearLayout;
    .locals 2

    .line 201
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 202
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 203
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 204
    return-object v0
.end method

.method corner(F)F
    .locals 3

    .line 238
    const/high16 v0, 0x42200000    # 40.0f

    cmpl-float v0, p1, v0

    if-ltz v0, :cond_0

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lapp/flux/phone/Base;->prefs:Landroid/content/SharedPreferences;

    const-string v1, "round"

    const/16 v2, 0x64

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    int-to-float v0, v0

    mul-float/2addr p1, v0

    const/high16 v0, 0x42c80000    # 100.0f

    div-float/2addr p1, v0

    :goto_0
    return p1
.end method

.method d(F)I
    .locals 1

    .line 193
    invoke-virtual {p0}, Lapp/flux/phone/Base;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    mul-float/2addr p1, v0

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    return p1
.end method

.method dial(Ljava/lang/String;)V
    .locals 7

    .line 401
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 402
    const-string p1, "No number available"

    invoke-virtual {p0, p1}, Lapp/flux/phone/Base;->toast(Ljava/lang/String;)V

    .line 403
    return-void

    .line 405
    :cond_0
    const-string v0, "tel"

    const/4 v1, 0x0

    invoke-static {v0, p1, v1}, Landroid/net/Uri;->fromParts(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    .line 406
    const-string v2, "android.permission.CALL_PHONE"

    invoke-virtual {p0, v2}, Lapp/flux/phone/Base;->ok(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_1

    .line 407
    filled-new-array {v2}, [Ljava/lang/String;

    move-result-object p1

    const/16 v0, 0x28

    invoke-virtual {p0, p1, v0}, Lapp/flux/phone/Base;->requestPermissions([Ljava/lang/String;I)V

    .line 408
    return-void

    .line 411
    :cond_1
    :try_start_0
    const-class v2, Landroid/telecom/TelecomManager;

    invoke-virtual {p0, v2}, Lapp/flux/phone/Base;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/telecom/TelecomManager;

    .line 412
    new-instance v3, Landroid/os/Bundle;

    invoke-direct {v3}, Landroid/os/Bundle;-><init>()V

    .line 413
    iget-object v4, p0, Lapp/flux/phone/Base;->prefs:Landroid/content/SharedPreferences;

    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "sim."

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Lapp/flux/phone/Base;->phoneKey(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v5, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-interface {v4, p1, v1}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_1

    .line 414
    if-eqz p1, :cond_4

    .line 416
    :try_start_1
    invoke-virtual {v2}, Landroid/telecom/TelecomManager;->getCallCapablePhoneAccounts()Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_2
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-nez v4, :cond_3

    .line 419
    goto :goto_1

    .line 416
    :cond_3
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/telecom/PhoneAccountHandle;

    .line 417
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Landroid/telecom/PhoneAccountHandle;->getComponentName()Landroid/content/ComponentName;

    move-result-object v6

    invoke-virtual {v6}, Landroid/content/ComponentName;->flattenToString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v6}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v6

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v6, "/"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v4}, Landroid/telecom/PhoneAccountHandle;->getId()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {p1, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_2

    .line 418
    const-string v5, "android.telecom.extra.PHONE_ACCOUNT_HANDLE"

    invoke-virtual {v3, v5, v4}, Landroid/os/Bundle;->putParcelable(Ljava/lang/String;Landroid/os/Parcelable;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_0

    .line 419
    :catch_0
    move-exception p1

    .line 421
    :cond_4
    :goto_1
    :try_start_2
    invoke-virtual {v2, v0, v3}, Landroid/telecom/TelecomManager;->placeCall(Landroid/net/Uri;Landroid/os/Bundle;)V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_1

    .line 422
    goto :goto_2

    :catch_1
    move-exception p1

    .line 423
    const-string p1, "Cannot place call. Check SIM and phone permissions."

    invoke-virtual {p0, p1}, Lapp/flux/phone/Base;->toast(Ljava/lang/String;)V

    .line 425
    :goto_2
    return-void
.end method

.method digitPulse(Landroid/widget/TextView;)V
    .locals 2

    .line 242
    invoke-virtual {p1}, Landroid/widget/TextView;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->cancel()V

    .line 243
    const/high16 v0, 0x40400000    # 3.0f

    invoke-virtual {p0, v0}, Lapp/flux/phone/Base;->d(F)I

    move-result v0

    int-to-float v0, v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setTranslationY(F)V

    .line 244
    const v0, 0x3f7c28f6    # 0.985f

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setScaleX(F)V

    .line 245
    const v0, 0x3f70a3d7    # 0.94f

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setScaleY(F)V

    .line 246
    invoke-virtual {p1}, Landroid/widget/TextView;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    .line 247
    const/high16 v0, 0x3f800000    # 1.0f

    invoke-virtual {p1, v0}, Landroid/view/ViewPropertyAnimator;->scaleX(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    .line 248
    invoke-virtual {p1, v0}, Landroid/view/ViewPropertyAnimator;->scaleY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    .line 249
    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/view/ViewPropertyAnimator;->translationY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    .line 250
    sget-object v0, Lapp/flux/phone/Motion;->spring:Landroid/view/animation/Interpolator;

    invoke-virtual {p1, v0}, Landroid/view/ViewPropertyAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    .line 251
    const/16 v0, 0x12c

    invoke-virtual {p0, v0}, Lapp/flux/phone/Base;->ms(I)I

    move-result v0

    int-to-long v0, v0

    invoke-virtual {p1, v0, v1}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    .line 252
    invoke-virtual {p1}, Landroid/view/ViewPropertyAnimator;->start()V

    .line 253
    return-void
.end method

.method enter(Landroid/view/View;II)V
    .locals 1

    .line 277
    invoke-virtual {p1}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->cancel()V

    .line 278
    const v0, 0x3e051eb8    # 0.13f

    invoke-virtual {p1, v0}, Landroid/view/View;->setAlpha(F)V

    .line 279
    int-to-float p2, p2

    invoke-virtual {p0, p2}, Lapp/flux/phone/Base;->d(F)I

    move-result p2

    int-to-float p2, p2

    invoke-virtual {p1, p2}, Landroid/view/View;->setTranslationY(F)V

    .line 280
    invoke-virtual {p1}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    .line 281
    const/high16 p2, 0x3f800000    # 1.0f

    invoke-virtual {p1, p2}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    .line 282
    const/4 p2, 0x0

    invoke-virtual {p1, p2}, Landroid/view/ViewPropertyAnimator;->translationY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    .line 283
    sget-object p2, Lapp/flux/phone/Base;->ease:Landroid/view/animation/Interpolator;

    invoke-virtual {p1, p2}, Landroid/view/ViewPropertyAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    .line 284
    int-to-long p2, p3

    invoke-virtual {p1, p2, p3}, Landroid/view/ViewPropertyAnimator;->setStartDelay(J)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    .line 285
    const/16 p2, 0xe6

    invoke-virtual {p0, p2}, Lapp/flux/phone/Base;->ms(I)I

    move-result p2

    int-to-long p2, p2

    invoke-virtual {p1, p2, p3}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    .line 286
    invoke-virtual {p1}, Landroid/view/ViewPropertyAnimator;->start()V

    .line 287
    return-void
.end method

.method gap(Landroid/widget/LinearLayout;I)V
    .locals 4

    .line 219
    new-instance v0, Landroid/widget/Space;

    invoke-direct {v0, p0}, Landroid/widget/Space;-><init>(Landroid/content/Context;)V

    invoke-virtual {p1}, Landroid/widget/LinearLayout;->getOrientation()I

    move-result v1

    const/4 v2, 0x1

    if-ne v1, v2, :cond_0

    move v1, v2

    goto :goto_0

    :cond_0
    move v1, p2

    :goto_0
    invoke-virtual {p1}, Landroid/widget/LinearLayout;->getOrientation()I

    move-result v3

    if-ne v3, v2, :cond_1

    goto :goto_1

    :cond_1
    move p2, v2

    :goto_1
    invoke-virtual {p0, p1, v0, v1, p2}, Lapp/flux/phone/Base;->put(Landroid/widget/LinearLayout;Landroid/view/View;II)Landroid/view/View;

    .line 220
    return-void
.end method

.method icon(III)Landroid/widget/TextView;
    .locals 1

    .line 344
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    int-to-char p1, p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1, p2, p3}, Lapp/flux/phone/Base;->txt(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object p1

    .line 345
    iget-object p2, p0, Lapp/flux/phone/Base;->icons:Landroid/graphics/Typeface;

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 346
    return-object p1
.end method

.method insetBottom(I)I
    .locals 0

    .line 181
    return p1
.end method

.method synthetic lambda$0$app-flux-phone-Base(Landroid/widget/TextView;Landroid/animation/ValueAnimator;)V
    .locals 4

    .line 47
    invoke-virtual {p2}, Landroid/animation/ValueAnimator;->getAnimatedValue()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/lang/Integer;

    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result p2

    .line 48
    iget-object v0, p0, Lapp/flux/phone/Base;->weights:[Landroid/graphics/Typeface;

    aget-object v0, v0, p2

    if-nez v0, :cond_0

    iget-object v0, p0, Lapp/flux/phone/Base;->weights:[Landroid/graphics/Typeface;

    iget-object v1, p0, Lapp/flux/phone/Base;->regular:Landroid/graphics/Typeface;

    mul-int/lit8 v2, p2, 0x1e

    add-int/lit16 v2, v2, 0x1f4

    const/4 v3, 0x0

    invoke-static {v1, v2, v3}, Landroid/graphics/Typeface;->create(Landroid/graphics/Typeface;IZ)Landroid/graphics/Typeface;

    move-result-object v1

    aput-object v1, v0, p2

    .line 49
    :cond_0
    iget-object v0, p0, Lapp/flux/phone/Base;->weights:[Landroid/graphics/Typeface;

    aget-object p2, v0, p2

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 50
    return-void
.end method

.method synthetic lambda$1$app-flux-phone-Base()V
    .locals 2

    .line 135
    invoke-virtual {p0}, Lapp/flux/phone/Base;->getWindow()Landroid/view/Window;

    move-result-object v0

    const/16 v1, 0x18

    invoke-virtual {p0, v0, v1, v1}, Lapp/flux/phone/Base;->bars(Landroid/view/Window;II)V

    return-void
.end method

.method synthetic lambda$10$app-flux-phone-Base(Ljava/util/function/Consumer;CLandroid/view/View;)V
    .locals 1

    .line 678
    const-string v0, "keyBuzz"

    invoke-virtual {p0, p3, v0}, Lapp/flux/phone/Base;->buzz(Landroid/view/View;Ljava/lang/String;)V

    .line 679
    invoke-static {p2}, Ljava/lang/String;->valueOf(C)Ljava/lang/String;

    move-result-object p2

    invoke-interface {p1, p2}, Ljava/util/function/Consumer;->accept(Ljava/lang/Object;)V

    .line 680
    return-void
.end method

.method synthetic lambda$11$app-flux-phone-Base(CLandroid/view/View;)Z
    .locals 0

    .line 684
    move-object p2, p0

    check-cast p2, Lapp/flux/phone/Main;

    invoke-static {p1}, Ljava/lang/String;->valueOf(C)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Lapp/flux/phone/Main;->speed(Ljava/lang/String;)V

    .line 685
    const/4 p1, 0x1

    return p1
.end method

.method synthetic lambda$14$app-flux-phone-Base(Landroid/widget/EditText;Ljava/lang/String;Lapp/flux/phone/Base$CardDialog;)V
    .locals 2

    .line 958
    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    .line 959
    iget-object v0, p0, Lapp/flux/phone/Base;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    const/4 v1, 0x0

    goto :goto_0

    :cond_0
    move-object v1, p1

    :goto_0
    invoke-interface {v0, p2, v1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p2

    invoke-interface {p2}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 960
    invoke-virtual {p3}, Lapp/flux/phone/Base$CardDialog;->cancel()V

    .line 961
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_1

    const-string p1, "Note cleared"

    goto :goto_1

    :cond_1
    const-string p1, "Note saved"

    :goto_1
    invoke-virtual {p0, p1}, Lapp/flux/phone/Base;->toast(Ljava/lang/String;)V

    .line 962
    instance-of p1, p0, Lapp/flux/phone/Live;

    if-eqz p1, :cond_2

    .line 963
    move-object p1, p0

    check-cast p1, Lapp/flux/phone/Live;

    .line 964
    iget-boolean p2, p1, Lapp/flux/phone/Live;->ended:Z

    if-nez p2, :cond_2

    iget-object p2, p1, Lapp/flux/phone/Live;->current:Landroid/telecom/Call;

    invoke-static {}, Lapp/flux/phone/Line;->main()Landroid/telecom/Call;

    move-result-object p3

    if-ne p2, p3, :cond_2

    invoke-static {}, Lapp/flux/phone/Line;->main()Landroid/telecom/Call;

    move-result-object p2

    if-eqz p2, :cond_2

    .line 965
    const-string p2, ""

    iput-object p2, p1, Lapp/flux/phone/Live;->lastLayout:Ljava/lang/String;

    .line 966
    invoke-virtual {p1}, Lapp/flux/phone/Live;->render()V

    .line 969
    :cond_2
    return-void
.end method

.method synthetic lambda$15$app-flux-phone-Base(Lapp/flux/phone/Base$CardDialog;Landroid/content/DialogInterface;)V
    .locals 0

    .line 974
    iget-object p2, p0, Lapp/flux/phone/Base;->privateNote:Landroid/app/Dialog;

    if-ne p2, p1, :cond_0

    const/4 p1, 0x0

    iput-object p1, p0, Lapp/flux/phone/Base;->privateNote:Landroid/app/Dialog;

    .line 975
    :cond_0
    return-void
.end method

.method synthetic lambda$16$app-flux-phone-Base(Lapp/flux/phone/Base$CardDialog;Landroid/widget/EditText;)V
    .locals 1

    .line 980
    invoke-virtual {p1}, Lapp/flux/phone/Base$CardDialog;->isShowing()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-boolean p1, p1, Lapp/flux/phone/Base$CardDialog;->closing:Z

    if-nez p1, :cond_0

    .line 981
    const-class p1, Landroid/view/inputmethod/InputMethodManager;

    invoke-virtual {p0, p1}, Lapp/flux/phone/Base;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/view/inputmethod/InputMethodManager;

    .line 982
    const/4 v0, 0x0

    invoke-virtual {p1, p2, v0}, Landroid/view/inputmethod/InputMethodManager;->showSoftInput(Landroid/view/View;I)Z

    .line 983
    :cond_0
    return-void
.end method

.method synthetic lambda$18$app-flux-phone-Base(Landroid/view/View;IIIIIIII)V
    .locals 0

    .line 1018
    sub-int/2addr p4, p2

    iget-object p2, p0, Lapp/flux/phone/Base;->prefs:Landroid/content/SharedPreferences;

    const-string p6, "posterX"

    const/4 p7, 0x0

    invoke-interface {p2, p6, p7}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result p2

    mul-int/2addr p4, p2

    int-to-float p2, p4

    const/high16 p4, 0x42c80000    # 100.0f

    div-float/2addr p2, p4

    invoke-virtual {p1, p2}, Landroid/view/View;->setTranslationX(F)V

    .line 1019
    sub-int/2addr p5, p3

    iget-object p2, p0, Lapp/flux/phone/Base;->prefs:Landroid/content/SharedPreferences;

    const-string p3, "posterY"

    invoke-interface {p2, p3, p7}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result p2

    mul-int/2addr p5, p2

    int-to-float p2, p5

    div-float/2addr p2, p4

    invoke-virtual {p1, p2}, Landroid/view/View;->setTranslationY(F)V

    .line 1020
    return-void
.end method

.method synthetic lambda$2$app-flux-phone-Base(Landroid/view/View;Landroid/view/WindowInsets;)Landroid/view/WindowInsets;
    .locals 1

    .line 167
    nop

    .line 168
    invoke-static {}, Landroid/view/WindowInsets$Type;->systemBars()I

    move-result p1

    .line 169
    invoke-static {}, Landroid/view/WindowInsets$Type;->displayCutout()I

    move-result v0

    .line 168
    or-int/2addr p1, v0

    .line 170
    invoke-static {}, Landroid/view/WindowInsets$Type;->ime()I

    move-result v0

    .line 168
    or-int/2addr p1, v0

    .line 167
    invoke-virtual {p2, p1}, Landroid/view/WindowInsets;->getInsets(I)Landroid/graphics/Insets;

    move-result-object p1

    .line 166
    nop

    .line 171
    invoke-virtual {p0, p1}, Lapp/flux/phone/Base;->applyBars(Landroid/graphics/Insets;)V

    .line 172
    sget-object p1, Landroid/view/WindowInsets;->CONSUMED:Landroid/view/WindowInsets;

    return-object p1
.end method

.method synthetic lambda$7$app-flux-phone-Base(Ljava/lang/String;ILjava/lang/String;Ljava/util/List;)V
    .locals 1

    .line 467
    nop

    .line 471
    :try_start_0
    invoke-virtual {p0}, Lapp/flux/phone/Base;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    invoke-static {p1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p1

    invoke-static {v0, p1}, Landroid/graphics/ImageDecoder;->createSource(Landroid/content/ContentResolver;Landroid/net/Uri;)Landroid/graphics/ImageDecoder$Source;

    move-result-object p1

    .line 470
    invoke-static {p1, p2}, Lapp/flux/phone/Base;->squarePhoto(Landroid/graphics/ImageDecoder$Source;I)Landroid/graphics/Bitmap;

    move-result-object p1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_1

    .line 469
    nop

    .line 472
    :try_start_1
    sget-object p2, Lapp/flux/phone/Base;->cache:Landroid/util/LruCache;

    invoke-virtual {p2, p3, p1}, Landroid/util/LruCache;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_0

    .line 473
    :catch_0
    move-exception p2

    goto :goto_0

    :catch_1
    move-exception p1

    const/4 p1, 0x0

    :goto_0
    nop

    .line 475
    nop

    .line 476
    nop

    .line 477
    new-instance p2, Lapp/flux/phone/Base$$ExternalSyntheticLambda6;

    invoke-direct {p2, p0, p3, p1, p4}, Lapp/flux/phone/Base$$ExternalSyntheticLambda6;-><init>(Lapp/flux/phone/Base;Ljava/lang/String;Landroid/graphics/Bitmap;Ljava/util/List;)V

    .line 476
    invoke-virtual {p0, p2}, Lapp/flux/phone/Base;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 485
    return-void
.end method

.method synthetic lambda$8$app-flux-phone-Base(Ljava/lang/String;Landroid/graphics/Bitmap;Ljava/util/List;)V
    .locals 1

    .line 478
    iget-object v0, p0, Lapp/flux/phone/Base;->pendingPhotos:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 479
    if-eqz p2, :cond_3

    invoke-virtual {p0}, Lapp/flux/phone/Base;->isDestroyed()Z

    move-result p1

    if-eqz p1, :cond_0

    goto :goto_1

    .line 480
    :cond_0
    invoke-interface {p3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_1
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p3

    if-nez p3, :cond_2

    .line 484
    return-void

    .line 480
    :cond_2
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Ljava/lang/ref/WeakReference;

    .line 481
    invoke-virtual {p3}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Lapp/flux/phone/Monogram;

    .line 482
    if-eqz p3, :cond_1

    invoke-virtual {p3, p2}, Lapp/flux/phone/Monogram;->show(Landroid/graphics/Bitmap;)V

    goto :goto_0

    .line 479
    :cond_3
    :goto_1
    return-void
.end method

.method left(Ljava/lang/String;II)Landroid/widget/TextView;
    .locals 0

    .line 338
    invoke-virtual {p0, p1, p2, p3}, Lapp/flux/phone/Base;->txt(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object p1

    .line 339
    const/16 p2, 0x13

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setGravity(I)V

    .line 340
    return-object p1
.end method

.method logo()Landroid/widget/ImageView;
    .locals 3

    .line 357
    new-instance v0, Landroid/widget/ImageView;

    invoke-direct {v0, p0}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 358
    invoke-static {p0, v0}, Lapp/flux/phone/UiTweaks;->styleLogo(Lapp/flux/phone/Base;Landroid/widget/ImageView;)V

    .line 361
    sget-object v1, Landroid/widget/ImageView$ScaleType;->CENTER_CROP:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    .line 362
    new-instance v1, Landroid/graphics/Matrix;

    invoke-direct {v1}, Landroid/graphics/Matrix;-><init>()V

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageMatrix(Landroid/graphics/Matrix;)V

    .line 363
    sget-object v1, Landroid/widget/ImageView$ScaleType;->MATRIX:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    .line 364
    nop

    .line 365
    new-instance v1, Lapp/flux/phone/Base$$ExternalSyntheticLambda17;

    invoke-direct {v1, v0}, Lapp/flux/phone/Base$$ExternalSyntheticLambda17;-><init>(Landroid/widget/ImageView;)V

    .line 364
    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->addOnLayoutChangeListener(Landroid/view/View$OnLayoutChangeListener;)V

    .line 372
    return-object v0
.end method

.method ms(I)I
    .locals 4

    .line 227
    iget-object v0, p0, Lapp/flux/phone/Base;->prefs:Landroid/content/SharedPreferences;

    const-string v1, "motionStyle"

    const/4 v2, 0x0

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    .line 229
    nop

    .line 231
    nop

    .line 232
    iget-object v1, p0, Lapp/flux/phone/Base;->prefs:Landroid/content/SharedPreferences;

    const-string v2, "motion"

    const/16 v3, 0x64

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v1

    .line 231
    mul-int/2addr p1, v1

    int-to-float p1, p1

    .line 233
    nop

    .line 231
    const v1, 0x3c23d70a    # 0.01f

    mul-float/2addr p1, v1

    .line 234
    const/4 v1, 0x2

    const/4 v2, 0x1

    if-ne v0, v1, :cond_0

    const v0, 0x3e6b851f    # 0.23f

    goto :goto_0

    :cond_0
    if-ne v0, v2, :cond_1

    const v0, 0x3f59999a    # 0.85f

    goto :goto_0

    :cond_1
    const/high16 v0, 0x3f800000    # 1.0f

    .line 231
    :goto_0
    mul-float/2addr p1, v0

    .line 230
    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    .line 228
    invoke-static {v2, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    return p1
.end method

.method note(Ljava/lang/String;)V
    .locals 8

    .line 920
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 921
    :cond_0
    const-class v0, Landroid/app/KeyguardManager;

    invoke-virtual {p0, v0}, Lapp/flux/phone/Base;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/KeyguardManager;

    invoke-virtual {v0}, Landroid/app/KeyguardManager;->isKeyguardLocked()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 922
    const-string p1, "Unlock to view notes"

    invoke-virtual {p0, p1}, Lapp/flux/phone/Base;->toast(Ljava/lang/String;)V

    .line 923
    return-void

    .line 925
    :cond_1
    iget-object v0, p0, Lapp/flux/phone/Base;->privateNote:Landroid/app/Dialog;

    if-eqz v0, :cond_2

    iget-object v0, p0, Lapp/flux/phone/Base;->privateNote:Landroid/app/Dialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->isShowing()Z

    move-result v0

    if-eqz v0, :cond_2

    return-void

    .line 926
    :cond_2
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "note."

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Lapp/flux/phone/Base;->phoneKey(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 927
    new-instance v1, Lapp/flux/phone/Base$CardDialog;

    const v2, 0xe3c9

    const-string v3, "Call notes"

    invoke-direct {v1, p0, v2, v3, p1}, Lapp/flux/phone/Base$CardDialog;-><init>(Lapp/flux/phone/Base;ILjava/lang/String;Ljava/lang/String;)V

    .line 928
    iput-object v1, p0, Lapp/flux/phone/Base;->privateNote:Landroid/app/Dialog;

    .line 929
    iget-object p1, v1, Lapp/flux/phone/Base$CardDialog;->body:Landroid/widget/LinearLayout;

    new-instance v2, Landroid/widget/EditText;

    invoke-direct {v2, p0}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    const/4 v3, -0x2

    const/4 v4, -0x1

    invoke-virtual {p0, p1, v2, v4, v3}, Lapp/flux/phone/Base;->put(Landroid/widget/LinearLayout;Landroid/view/View;II)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/EditText;

    .line 930
    const/4 v2, 0x4

    invoke-virtual {p1, v2}, Landroid/widget/EditText;->setMinLines(I)V

    .line 931
    const/4 v2, 0x7

    invoke-virtual {p1, v2}, Landroid/widget/EditText;->setMaxLines(I)V

    .line 932
    const v2, 0x800033

    invoke-virtual {p1, v2}, Landroid/widget/EditText;->setGravity(I)V

    .line 933
    const/high16 v2, 0x41880000    # 17.0f

    invoke-virtual {p1, v2}, Landroid/widget/EditText;->setTextSize(F)V

    .line 934
    iget-object v2, p0, Lapp/flux/phone/Base;->regular:Landroid/graphics/Typeface;

    invoke-virtual {p1, v2}, Landroid/widget/EditText;->setTypeface(Landroid/graphics/Typeface;)V

    .line 935
    iget v2, p0, Lapp/flux/phone/Base;->FG:I

    invoke-virtual {p1, v2}, Landroid/widget/EditText;->setTextColor(I)V

    .line 936
    iget v2, p0, Lapp/flux/phone/Base;->DIM:I

    invoke-virtual {p1, v2}, Landroid/widget/EditText;->setHintTextColor(I)V

    .line 937
    const-string v2, "Add a note for this number\u2026"

    invoke-virtual {p1, v2}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    .line 938
    nop

    .line 939
    nop

    .line 938
    const v2, 0x24001

    invoke-virtual {p1, v2}, Landroid/widget/EditText;->setInputType(I)V

    .line 942
    const/high16 v2, 0x1000000

    invoke-virtual {p1, v2}, Landroid/widget/EditText;->setImeOptions(I)V

    .line 943
    iget-object v2, p0, Lapp/flux/phone/Base;->prefs:Landroid/content/SharedPreferences;

    const-string v3, ""

    invoke-interface {v2, v0, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1, v2}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 944
    invoke-virtual {p1}, Landroid/widget/EditText;->length()I

    move-result v2

    invoke-virtual {p1, v2}, Landroid/widget/EditText;->setSelection(I)V

    .line 945
    iget v2, p0, Lapp/flux/phone/Base;->SOFT:I

    const/16 v3, 0x17

    invoke-virtual {p0, p1, v2, v3}, Lapp/flux/phone/Base;->bg(Landroid/view/View;II)V

    .line 946
    const/16 v2, 0x10

    invoke-virtual {p0, p1, v2, v2}, Lapp/flux/phone/Base;->pad(Landroid/view/View;II)V

    .line 947
    iget-object v2, v1, Lapp/flux/phone/Base$CardDialog;->body:Landroid/widget/LinearLayout;

    const/16 v3, 0xe

    invoke-virtual {p0, v2, v3}, Lapp/flux/phone/Base;->gap(Landroid/widget/LinearLayout;I)V

    .line 948
    iget-object v2, v1, Lapp/flux/phone/Base$CardDialog;->body:Landroid/widget/LinearLayout;

    invoke-virtual {p0}, Lapp/flux/phone/Base;->row()Landroid/widget/LinearLayout;

    move-result-object v3

    const/16 v5, 0x36

    invoke-virtual {p0, v2, v3, v4, v5}, Lapp/flux/phone/Base;->put(Landroid/widget/LinearLayout;Landroid/view/View;II)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/LinearLayout;

    .line 949
    iget v3, p0, Lapp/flux/phone/Base;->SOFT:I

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v5, Lapp/flux/phone/Base$$ExternalSyntheticLambda10;

    invoke-direct {v5, v1}, Lapp/flux/phone/Base$$ExternalSyntheticLambda10;-><init>(Lapp/flux/phone/Base$CardDialog;)V

    const-string v6, "Cancel"

    const v7, 0xe5cd

    invoke-virtual {p0, v6, v7, v3, v5}, Lapp/flux/phone/Base;->pill(Ljava/lang/String;IILjava/lang/Runnable;)Landroid/widget/LinearLayout;

    move-result-object v3

    const/4 v5, 0x0

    invoke-virtual {p0, v2, v3, v5, v4}, Lapp/flux/phone/Base;->put(Landroid/widget/LinearLayout;Landroid/view/View;II)Landroid/view/View;

    .line 950
    const/16 v3, 0xa

    invoke-virtual {p0, v2, v3}, Lapp/flux/phone/Base;->gap(Landroid/widget/LinearLayout;I)V

    .line 951
    nop

    .line 952
    nop

    .line 953
    nop

    .line 954
    nop

    .line 955
    nop

    .line 956
    iget v3, p0, Lapp/flux/phone/Base;->accent:I

    .line 957
    new-instance v6, Lapp/flux/phone/Base$$ExternalSyntheticLambda11;

    invoke-direct {v6, p0, p1, v0, v1}, Lapp/flux/phone/Base$$ExternalSyntheticLambda11;-><init>(Lapp/flux/phone/Base;Landroid/widget/EditText;Ljava/lang/String;Lapp/flux/phone/Base$CardDialog;)V

    .line 953
    const-string v0, "Save"

    const v7, 0xe5ca

    invoke-virtual {p0, v0, v7, v3, v6}, Lapp/flux/phone/Base;->pill(Ljava/lang/String;IILjava/lang/Runnable;)Landroid/widget/LinearLayout;

    move-result-object v0

    .line 970
    nop

    .line 971
    nop

    .line 951
    invoke-virtual {p0, v2, v0, v5, v4}, Lapp/flux/phone/Base;->put(Landroid/widget/LinearLayout;Landroid/view/View;II)Landroid/view/View;

    .line 972
    nop

    .line 973
    new-instance v0, Lapp/flux/phone/Base$$ExternalSyntheticLambda12;

    invoke-direct {v0, p0, v1}, Lapp/flux/phone/Base$$ExternalSyntheticLambda12;-><init>(Lapp/flux/phone/Base;Lapp/flux/phone/Base$CardDialog;)V

    .line 972
    invoke-virtual {v1, v0}, Lapp/flux/phone/Base$CardDialog;->setOnDismissListener(Landroid/content/DialogInterface$OnDismissListener;)V

    .line 976
    invoke-virtual {v1}, Lapp/flux/phone/Base$CardDialog;->show()V

    .line 977
    invoke-virtual {p1}, Landroid/widget/EditText;->requestFocus()Z

    .line 978
    nop

    .line 979
    new-instance v0, Lapp/flux/phone/Base$$ExternalSyntheticLambda13;

    invoke-direct {v0, p0, v1, p1}, Lapp/flux/phone/Base$$ExternalSyntheticLambda13;-><init>(Lapp/flux/phone/Base;Lapp/flux/phone/Base$CardDialog;Landroid/widget/EditText;)V

    .line 984
    nop

    .line 978
    const-wide/16 v1, 0xa0

    invoke-virtual {p1, v0, v1, v2}, Landroid/widget/EditText;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 985
    return-void
.end method

.method ok(Ljava/lang/String;)Z
    .locals 0

    .line 393
    invoke-virtual {p0, p1}, Lapp/flux/phone/Base;->checkSelfPermission(Ljava/lang/String;)I

    move-result p1

    if-nez p1, :cond_0

    const/4 p1, 0x1

    return p1

    :cond_0
    const/4 p1, 0x0

    return p1
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 7

    .line 68
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    .line 69
    invoke-virtual {p0}, Lapp/flux/phone/Base;->getWindow()Landroid/view/Window;

    move-result-object p1

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/view/Window;->setDecorFitsSystemWindows(Z)V

    .line 70
    invoke-virtual {p0}, Lapp/flux/phone/Base;->getWindow()Landroid/view/Window;

    move-result-object p1

    invoke-virtual {p1, v0}, Landroid/view/Window;->setStatusBarColor(I)V

    .line 71
    invoke-virtual {p0}, Lapp/flux/phone/Base;->getWindow()Landroid/view/Window;

    move-result-object p1

    invoke-virtual {p1, v0}, Landroid/view/Window;->setStatusBarContrastEnforced(Z)V

    .line 72
    invoke-virtual {p0}, Lapp/flux/phone/Base;->getWindow()Landroid/view/Window;

    move-result-object p1

    invoke-virtual {p1, v0}, Landroid/view/Window;->setNavigationBarColor(I)V

    .line 73
    invoke-virtual {p0}, Lapp/flux/phone/Base;->getWindow()Landroid/view/Window;

    move-result-object p1

    invoke-virtual {p1, v0}, Landroid/view/Window;->setNavigationBarContrastEnforced(Z)V

    .line 74
    invoke-virtual {p0}, Lapp/flux/phone/Base;->getWindow()Landroid/view/Window;

    move-result-object p1

    invoke-virtual {p1, v0}, Landroid/view/Window;->setNavigationBarDividerColor(I)V

    .line 75
    const-string p1, "phone"

    invoke-virtual {p0, p1, v0}, Lapp/flux/phone/Base;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p1

    iput-object p1, p0, Lapp/flux/phone/Base;->prefs:Landroid/content/SharedPreferences;

    .line 76
    iget-object p1, p0, Lapp/flux/phone/Base;->prefs:Landroid/content/SharedPreferences;

    const-string v1, "dynamic"

    const/4 v2, 0x1

    invoke-interface {p1, v1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p1

    if-eqz p1, :cond_0

    const p1, 0x106003b

    invoke-virtual {p0, p1}, Lapp/flux/phone/Base;->getColor(I)I

    move-result p1

    iput p1, p0, Lapp/flux/phone/Base;->accent:I

    goto :goto_0

    .line 77
    :cond_0
    iget-object p1, p0, Lapp/flux/phone/Base;->prefs:Landroid/content/SharedPreferences;

    const-string v3, "accent"

    iget v4, p0, Lapp/flux/phone/Base;->accent:I

    invoke-interface {p1, v3, v4}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result p1

    iput p1, p0, Lapp/flux/phone/Base;->accent:I

    .line 78
    :goto_0
    iget-object p1, p0, Lapp/flux/phone/Base;->prefs:Landroid/content/SharedPreferences;

    const-string v3, "black"

    invoke-interface {p1, v3, v0}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p1

    if-eqz p1, :cond_1

    .line 79
    const/high16 p1, -0x1000000

    iput p1, p0, Lapp/flux/phone/Base;->BG:I

    .line 80
    const p1, -0xe8e7e6

    iput p1, p0, Lapp/flux/phone/Base;->CARD:I

    .line 81
    const p1, -0xefeeed

    iput p1, p0, Lapp/flux/phone/Base;->BAR:I

    .line 82
    const p1, -0xd8d6d3

    iput p1, p0, Lapp/flux/phone/Base;->SOFT:I

    .line 84
    :cond_1
    iget-object p1, p0, Lapp/flux/phone/Base;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {p1, v3, v0}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p1

    if-nez p1, :cond_2

    .line 85
    iget p1, p0, Lapp/flux/phone/Base;->BG:I

    iget v4, p0, Lapp/flux/phone/Base;->accent:I

    const v5, 0x3d0b4396    # 0.034f

    invoke-static {p1, v4, v5}, Lapp/flux/phone/Base;->tone(IIF)I

    move-result p1

    iput p1, p0, Lapp/flux/phone/Base;->BG:I

    .line 86
    iget p1, p0, Lapp/flux/phone/Base;->CARD:I

    iget v4, p0, Lapp/flux/phone/Base;->accent:I

    const v5, 0x3d6d9168    # 0.058f

    invoke-static {p1, v4, v5}, Lapp/flux/phone/Base;->tone(IIF)I

    move-result p1

    iput p1, p0, Lapp/flux/phone/Base;->CARD:I

    .line 87
    iget p1, p0, Lapp/flux/phone/Base;->BAR:I

    iget v4, p0, Lapp/flux/phone/Base;->accent:I

    const v5, 0x3d54fdf4    # 0.052f

    invoke-static {p1, v4, v5}, Lapp/flux/phone/Base;->tone(IIF)I

    move-result p1

    iput p1, p0, Lapp/flux/phone/Base;->BAR:I

    .line 88
    iget p1, p0, Lapp/flux/phone/Base;->SOFT:I

    iget v4, p0, Lapp/flux/phone/Base;->accent:I

    const v5, 0x3da9fbe7    # 0.083f

    invoke-static {p1, v4, v5}, Lapp/flux/phone/Base;->tone(IIF)I

    move-result p1

    iput p1, p0, Lapp/flux/phone/Base;->SOFT:I

    .line 90
    :cond_2
    const p1, -0x3e3832

    iput p1, p0, Lapp/flux/phone/Base;->DIM:I

    .line 91
    const p1, -0xd0c0a

    iput p1, p0, Lapp/flux/phone/Base;->FG:I

    .line 92
    iget p1, p0, Lapp/flux/phone/Base;->accent:I

    const v4, 0x3e0f5c29    # 0.14f

    const v5, -0xdbd8d6

    invoke-static {v5, p1, v4}, Lapp/flux/phone/Base;->tone(IIF)I

    move-result p1

    iput p1, p0, Lapp/flux/phone/Base;->navFill:I

    .line 93
    iget p1, p0, Lapp/flux/phone/Base;->accent:I

    iput p1, p0, Lapp/flux/phone/Base;->navInk:I

    .line 94
    const p1, -0xdfdbd5

    iput p1, p0, Lapp/flux/phone/Base;->onAccent:I

    .line 95
    iget-object p1, p0, Lapp/flux/phone/Base;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {p1, v1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p1

    const/4 v1, 0x2

    if-eqz p1, :cond_5

    .line 96
    nop

    .line 97
    nop

    .line 98
    sget p1, Landroid/os/Build$VERSION;->SDK_INT:I

    const v4, 0x106004d

    const/16 v5, 0x22

    if-lt p1, v5, :cond_3

    .line 99
    const p1, 0x106008d

    goto :goto_1

    .line 100
    :cond_3
    move p1, v4

    .line 97
    :goto_1
    invoke-virtual {p0, p1}, Lapp/flux/phone/Base;->getColor(I)I

    move-result p1

    .line 96
    iput p1, p0, Lapp/flux/phone/Base;->navFill:I

    .line 101
    nop

    .line 102
    nop

    .line 103
    sget p1, Landroid/os/Build$VERSION;->SDK_INT:I

    if-lt p1, v5, :cond_4

    .line 104
    const p1, 0x106008e

    goto :goto_2

    .line 105
    :cond_4
    const p1, 0x1060047

    .line 102
    :goto_2
    invoke-virtual {p0, p1}, Lapp/flux/phone/Base;->getColor(I)I

    move-result p1

    .line 101
    iput p1, p0, Lapp/flux/phone/Base;->navInk:I

    .line 106
    const p1, 0x1060041

    invoke-virtual {p0, p1}, Lapp/flux/phone/Base;->getColor(I)I

    move-result p1

    iput p1, p0, Lapp/flux/phone/Base;->onAccent:I

    .line 107
    iget-object p1, p0, Lapp/flux/phone/Base;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {p1, v3, v0}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p1

    if-nez p1, :cond_5

    .line 108
    const p1, 0x1060028

    invoke-virtual {p0, p1}, Lapp/flux/phone/Base;->getColor(I)I

    move-result p1

    iput p1, p0, Lapp/flux/phone/Base;->BG:I

    .line 109
    const p1, 0x1060034

    invoke-virtual {p0, p1}, Lapp/flux/phone/Base;->getColor(I)I

    move-result p1

    iput p1, p0, Lapp/flux/phone/Base;->CARD:I

    .line 112
    iget p1, p0, Lapp/flux/phone/Base;->BG:I

    invoke-static {p1}, Landroid/graphics/Color;->red(I)I

    move-result p1

    iget v3, p0, Lapp/flux/phone/Base;->CARD:I

    invoke-static {v3}, Landroid/graphics/Color;->red(I)I

    move-result v3

    add-int/2addr p1, v3

    div-int/2addr p1, v1

    .line 113
    iget v3, p0, Lapp/flux/phone/Base;->BG:I

    invoke-static {v3}, Landroid/graphics/Color;->green(I)I

    move-result v3

    iget v5, p0, Lapp/flux/phone/Base;->CARD:I

    invoke-static {v5}, Landroid/graphics/Color;->green(I)I

    move-result v5

    add-int/2addr v3, v5

    div-int/2addr v3, v1

    .line 114
    iget v5, p0, Lapp/flux/phone/Base;->BG:I

    invoke-static {v5}, Landroid/graphics/Color;->blue(I)I

    move-result v5

    iget v6, p0, Lapp/flux/phone/Base;->CARD:I

    invoke-static {v6}, Landroid/graphics/Color;->blue(I)I

    move-result v6

    add-int/2addr v5, v6

    div-int/2addr v5, v1

    .line 111
    invoke-static {p1, v3, v5}, Landroid/graphics/Color;->rgb(III)I

    move-result p1

    .line 110
    nop

    .line 115
    invoke-virtual {p0, v4}, Lapp/flux/phone/Base;->getColor(I)I

    move-result v3

    const v4, 0x3dcccccd    # 0.1f

    invoke-static {p1, v3, v4}, Lapp/flux/phone/Base;->tone(IIF)I

    move-result p1

    iput p1, p0, Lapp/flux/phone/Base;->BAR:I

    .line 116
    iget p1, p0, Lapp/flux/phone/Base;->CARD:I

    iget v3, p0, Lapp/flux/phone/Base;->FG:I

    const v4, 0x3dae147b    # 0.085f

    invoke-static {p1, v3, v4}, Lapp/flux/phone/Base;->tone(IIF)I

    move-result p1

    iput p1, p0, Lapp/flux/phone/Base;->SOFT:I

    .line 119
    :cond_5
    iget-object p1, p0, Lapp/flux/phone/Base;->prefs:Landroid/content/SharedPreferences;

    const-string v3, "theme"

    invoke-interface {p1, v3, v0}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result p1

    .line 121
    if-eq p1, v2, :cond_7

    if-ne p1, v1, :cond_6

    invoke-virtual {p0}, Lapp/flux/phone/Base;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object p1

    iget p1, p1, Landroid/content/res/Configuration;->uiMode:I

    and-int/lit8 p1, p1, 0x30

    const/16 v1, 0x10

    if-eq p1, v1, :cond_7

    .line 120
    :cond_6
    move p1, v0

    goto :goto_3

    :cond_7
    move p1, v2

    .line 122
    :goto_3
    if-eqz p1, :cond_8

    .line 123
    iget p1, p0, Lapp/flux/phone/Base;->accent:I

    const v1, 0x3da3d70a    # 0.08f

    const v3, -0x50501

    invoke-static {v3, p1, v1}, Lapp/flux/phone/Base;->tone(IIF)I

    move-result p1

    iput p1, p0, Lapp/flux/phone/Base;->BG:I

    .line 124
    const p1, -0x13110c

    iget v1, p0, Lapp/flux/phone/Base;->accent:I

    const v3, 0x3df5c28f    # 0.12f

    invoke-static {p1, v1, v3}, Lapp/flux/phone/Base;->tone(IIF)I

    move-result p1

    iput p1, p0, Lapp/flux/phone/Base;->CARD:I

    .line 125
    const p1, -0xd0c08

    iget v1, p0, Lapp/flux/phone/Base;->accent:I

    invoke-static {p1, v1, v3}, Lapp/flux/phone/Base;->tone(IIF)I

    move-result p1

    iput p1, p0, Lapp/flux/phone/Base;->BAR:I

    .line 126
    iget p1, p0, Lapp/flux/phone/Base;->accent:I

    const v1, 0x3e23d70a    # 0.16f

    const v3, -0x201d16

    invoke-static {v3, p1, v1}, Lapp/flux/phone/Base;->tone(IIF)I

    move-result p1

    iput p1, p0, Lapp/flux/phone/Base;->SOFT:I

    .line 127
    const p1, -0xe6e3df

    iput p1, p0, Lapp/flux/phone/Base;->FG:I

    .line 128
    const p1, -0xb8b3ab

    iput p1, p0, Lapp/flux/phone/Base;->DIM:I

    .line 129
    iget p1, p0, Lapp/flux/phone/Base;->accent:I

    const v1, 0x3ecccccd    # 0.4f

    const v3, -0x1f1b11

    invoke-static {v3, p1, v1}, Lapp/flux/phone/Base;->tone(IIF)I

    move-result p1

    iput p1, p0, Lapp/flux/phone/Base;->navFill:I

    .line 130
    iget p1, p0, Lapp/flux/phone/Base;->accent:I

    const v1, 0x3ea3d70a    # 0.32f

    const v3, -0xefe7da

    invoke-static {v3, p1, v1}, Lapp/flux/phone/Base;->tone(IIF)I

    move-result p1

    iput p1, p0, Lapp/flux/phone/Base;->accent:I

    .line 131
    iget p1, p0, Lapp/flux/phone/Base;->accent:I

    iput p1, p0, Lapp/flux/phone/Base;->navInk:I

    .line 132
    const/4 p1, -0x1

    iput p1, p0, Lapp/flux/phone/Base;->onAccent:I

    .line 133
    const p1, -0xed94bf

    iput p1, p0, Lapp/flux/phone/Base;->GREEN:I

    .line 134
    const p1, -0x4bdcce

    iput p1, p0, Lapp/flux/phone/Base;->RED:I

    .line 135
    invoke-virtual {p0}, Lapp/flux/phone/Base;->getWindow()Landroid/view/Window;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object p1

    new-instance v1, Lapp/flux/phone/Base$$ExternalSyntheticLambda2;

    invoke-direct {v1, p0}, Lapp/flux/phone/Base$$ExternalSyntheticLambda2;-><init>(Lapp/flux/phone/Base;)V

    invoke-virtual {p1, v1}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z

    .line 137
    :cond_8
    invoke-virtual {p0}, Lapp/flux/phone/Base;->getAssets()Landroid/content/res/AssetManager;

    move-result-object p1

    const-string v1, "body.ttf"

    invoke-static {p1, v1}, Landroid/graphics/Typeface;->createFromAsset(Landroid/content/res/AssetManager;Ljava/lang/String;)Landroid/graphics/Typeface;

    move-result-object p1

    .line 138
    iget-object v1, p0, Lapp/flux/phone/Base;->prefs:Landroid/content/SharedPreferences;

    const-string v3, "weight"

    const/16 v4, 0x2d0

    invoke-interface {v1, v3, v4}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v1

    invoke-static {p1, v1, v0}, Landroid/graphics/Typeface;->create(Landroid/graphics/Typeface;IZ)Landroid/graphics/Typeface;

    move-result-object v1

    iput-object v1, p0, Lapp/flux/phone/Base;->bold:Landroid/graphics/Typeface;

    .line 139
    iget-object v1, p0, Lapp/flux/phone/Base;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v1, v3, v4}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v1

    add-int/lit16 v1, v1, -0xdc

    const/16 v3, 0x190

    invoke-static {v3, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    invoke-static {p1, v1, v0}, Landroid/graphics/Typeface;->create(Landroid/graphics/Typeface;IZ)Landroid/graphics/Typeface;

    move-result-object p1

    iput-object p1, p0, Lapp/flux/phone/Base;->regular:Landroid/graphics/Typeface;

    .line 140
    invoke-virtual {p0}, Lapp/flux/phone/Base;->getAssets()Landroid/content/res/AssetManager;

    move-result-object p1

    const-string v1, "icons.otf"

    invoke-static {p1, v1}, Landroid/graphics/Typeface;->createFromAsset(Landroid/content/res/AssetManager;Ljava/lang/String;)Landroid/graphics/Typeface;

    move-result-object p1

    iput-object p1, p0, Lapp/flux/phone/Base;->icons:Landroid/graphics/Typeface;

    .line 141
    invoke-virtual {p0}, Lapp/flux/phone/Base;->getAssets()Landroid/content/res/AssetManager;

    move-result-object p1

    const-string v1, "nav.ttf"

    invoke-static {p1, v1}, Landroid/graphics/Typeface;->createFromAsset(Landroid/content/res/AssetManager;Ljava/lang/String;)Landroid/graphics/Typeface;

    move-result-object p1

    iput-object p1, p0, Lapp/flux/phone/Base;->navSymbols:Landroid/graphics/Typeface;

    .line 142
    invoke-virtual {p0}, Lapp/flux/phone/Base;->getAssets()Landroid/content/res/AssetManager;

    move-result-object p1

    const-string v1, "active.ttf"

    invoke-static {p1, v1}, Landroid/graphics/Typeface;->createFromAsset(Landroid/content/res/AssetManager;Ljava/lang/String;)Landroid/graphics/Typeface;

    move-result-object p1

    iput-object p1, p0, Lapp/flux/phone/Base;->selectedSymbols:Landroid/graphics/Typeface;

    .line 143
    invoke-virtual {p0}, Lapp/flux/phone/Base;->getAssets()Landroid/content/res/AssetManager;

    move-result-object p1

    const-string v1, "controls.ttf"

    invoke-static {p1, v1}, Landroid/graphics/Typeface;->createFromAsset(Landroid/content/res/AssetManager;Ljava/lang/String;)Landroid/graphics/Typeface;

    move-result-object p1

    iput-object p1, p0, Lapp/flux/phone/Base;->controlSymbols:Landroid/graphics/Typeface;

    .line 144
    nop

    .line 145
    new-instance p1, Lapp/flux/phone/Base$2;

    invoke-direct {p1, p0, p0}, Lapp/flux/phone/Base$2;-><init>(Lapp/flux/phone/Base;Landroid/content/Context;)V

    .line 144
    iput-object p1, p0, Lapp/flux/phone/Base;->root:Landroid/widget/LinearLayout;

    .line 159
    iget-object p1, p0, Lapp/flux/phone/Base;->root:Landroid/widget/LinearLayout;

    invoke-virtual {p1, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 160
    iget-object p1, p0, Lapp/flux/phone/Base;->root:Landroid/widget/LinearLayout;

    invoke-virtual {p1, v2}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 161
    iget-object p1, p0, Lapp/flux/phone/Base;->root:Landroid/widget/LinearLayout;

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->setWillNotDraw(Z)V

    .line 162
    iget-object p1, p0, Lapp/flux/phone/Base;->root:Landroid/widget/LinearLayout;

    iget v0, p0, Lapp/flux/phone/Base;->BG:I

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    .line 163
    iget-object p1, p0, Lapp/flux/phone/Base;->root:Landroid/widget/LinearLayout;

    invoke-virtual {p0, p1}, Lapp/flux/phone/Base;->setContentView(Landroid/view/View;)V

    .line 164
    iget-object p1, p0, Lapp/flux/phone/Base;->root:Landroid/widget/LinearLayout;

    .line 165
    new-instance v0, Lapp/flux/phone/Base$$ExternalSyntheticLambda3;

    invoke-direct {v0, p0}, Lapp/flux/phone/Base$$ExternalSyntheticLambda3;-><init>(Lapp/flux/phone/Base;)V

    .line 164
    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->setOnApplyWindowInsetsListener(Landroid/view/View$OnApplyWindowInsetsListener;)V

    .line 174
    return-void
.end method

.method open(Landroid/content/Intent;)V
    .locals 0

    .line 386
    :try_start_0
    invoke-virtual {p0, p1}, Lapp/flux/phone/Base;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 387
    goto :goto_0

    :catch_0
    move-exception p1

    .line 388
    const-string p1, "No compatible app available"

    invoke-virtual {p0, p1}, Lapp/flux/phone/Base;->toast(Ljava/lang/String;)V

    .line 390
    :goto_0
    return-void
.end method

.method pad(Landroid/view/View;II)V
    .locals 2

    .line 223
    int-to-float p2, p2

    invoke-virtual {p0, p2}, Lapp/flux/phone/Base;->d(F)I

    move-result v0

    int-to-float p3, p3

    invoke-virtual {p0, p3}, Lapp/flux/phone/Base;->d(F)I

    move-result v1

    invoke-virtual {p0, p2}, Lapp/flux/phone/Base;->d(F)I

    move-result p2

    invoke-virtual {p0, p3}, Lapp/flux/phone/Base;->d(F)I

    move-result p3

    invoke-virtual {p1, v0, v1, p2, p3}, Landroid/view/View;->setPadding(IIII)V

    .line 224
    return-void
.end method

.method phoneKey(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    .line 536
    if-eqz p1, :cond_4

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_1

    .line 537
    :cond_0
    iget-object v0, p0, Lapp/flux/phone/Base;->region:Ljava/lang/String;

    if-nez v0, :cond_2

    .line 538
    nop

    .line 541
    :try_start_0
    const-class v0, Landroid/telephony/TelephonyManager;

    invoke-virtual {p0, v0}, Lapp/flux/phone/Base;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/telephony/TelephonyManager;

    invoke-virtual {v0}, Landroid/telephony/TelephonyManager;->getNetworkCountryIso()Ljava/lang/String;

    move-result-object v0

    .line 540
    nop

    .line 542
    if-eqz v0, :cond_1

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_1

    sget-object v1, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v0, v1}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 543
    goto :goto_0

    :catch_0
    move-exception v0

    .line 545
    :cond_1
    const-string v0, "IQ"

    :goto_0
    iput-object v0, p0, Lapp/flux/phone/Base;->region:Ljava/lang/String;

    .line 547
    :cond_2
    iget-object v0, p0, Lapp/flux/phone/Base;->region:Ljava/lang/String;

    invoke-static {p1, v0}, Landroid/telephony/PhoneNumberUtils;->formatNumberToE164(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 548
    if-nez v0, :cond_3

    invoke-static {p1}, Landroid/telephony/PhoneNumberUtils;->normalizeNumber(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    :cond_3
    return-object v0

    .line 536
    :cond_4
    :goto_1
    const-string p1, ""

    return-object p1
.end method

.method pill(Ljava/lang/String;IILjava/lang/Runnable;)Landroid/widget/LinearLayout;
    .locals 3

    .line 510
    invoke-virtual {p0}, Lapp/flux/phone/Base;->row()Landroid/widget/LinearLayout;

    move-result-object v0

    .line 511
    const/16 v1, 0x28

    invoke-virtual {p0, v0, p3, v1}, Lapp/flux/phone/Base;->bg(Landroid/view/View;II)V

    .line 512
    iget v1, p0, Lapp/flux/phone/Base;->accent:I

    if-eq p3, v1, :cond_1

    iget v1, p0, Lapp/flux/phone/Base;->RED:I

    if-eq p3, v1, :cond_1

    iget v1, p0, Lapp/flux/phone/Base;->GREEN:I

    if-ne p3, v1, :cond_0

    goto :goto_0

    :cond_0
    iget p3, p0, Lapp/flux/phone/Base;->FG:I

    goto :goto_1

    :cond_1
    :goto_0
    iget p3, p0, Lapp/flux/phone/Base;->BG:I

    .line 513
    :goto_1
    const/4 v1, -0x1

    if-lez p2, :cond_2

    .line 514
    const/16 v2, 0x16

    invoke-virtual {p0, p2, v2, p3}, Lapp/flux/phone/Base;->icon(III)Landroid/widget/TextView;

    move-result-object p2

    const/16 v2, 0x1a

    invoke-virtual {p0, v0, p2, v2, v1}, Lapp/flux/phone/Base;->put(Landroid/widget/LinearLayout;Landroid/view/View;II)Landroid/view/View;

    .line 515
    const/16 p2, 0x8

    invoke-virtual {p0, v0, p2}, Lapp/flux/phone/Base;->gap(Landroid/widget/LinearLayout;I)V

    .line 517
    :cond_2
    const/16 p2, 0x10

    invoke-virtual {p0, p1, p2, p3}, Lapp/flux/phone/Base;->txt(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object p1

    const/4 p2, -0x2

    invoke-virtual {p0, v0, p1, p2, v1}, Lapp/flux/phone/Base;->put(Landroid/widget/LinearLayout;Landroid/view/View;II)Landroid/view/View;

    .line 518
    invoke-virtual {p0, v0, p4}, Lapp/flux/phone/Base;->click(Landroid/view/View;Ljava/lang/Runnable;)V

    .line 519
    return-object v0
.end method

.method put(Landroid/widget/LinearLayout;Landroid/view/View;II)Landroid/view/View;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Landroid/view/View;",
            ">(",
            "Landroid/widget/LinearLayout;",
            "TT;II)TT;"
        }
    .end annotation

    .line 214
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    invoke-virtual {p0, p3}, Lapp/flux/phone/Base;->px(I)I

    move-result v1

    invoke-virtual {p0, p4}, Lapp/flux/phone/Base;->px(I)I

    move-result v2

    if-eqz p3, :cond_1

    if-nez p4, :cond_0

    goto :goto_0

    :cond_0
    const/4 p3, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 p3, 0x1

    :goto_1
    int-to-float p3, p3

    invoke-direct {v0, v1, v2, p3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {p1, p2, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 215
    return-object p2
.end method

.method px(I)I
    .locals 0

    .line 197
    if-gez p1, :cond_0

    goto :goto_0

    :cond_0
    int-to-float p1, p1

    invoke-virtual {p0, p1}, Lapp/flux/phone/Base;->d(F)I

    move-result p1

    :goto_0
    return p1
.end method

.method readCover(Ljava/lang/String;Z)Landroid/graphics/Bitmap;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 989
    if-eqz p2, :cond_0

    .line 990
    const/16 p2, 0x4b0

    goto :goto_0

    .line 991
    :cond_0
    invoke-virtual {p0}, Lapp/flux/phone/Base;->getResources()Landroid/content/res/Resources;

    move-result-object p2

    invoke-virtual {p2}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p2

    iget p2, p2, Landroid/util/DisplayMetrics;->heightPixels:I

    const/16 v0, 0x800

    invoke-static {v0, p2}, Ljava/lang/Math;->max(II)I

    move-result p2

    const/16 v0, 0xc80

    invoke-static {v0, p2}, Ljava/lang/Math;->min(II)I

    move-result p2

    .line 988
    :goto_0
    nop

    .line 993
    invoke-virtual {p0}, Lapp/flux/phone/Base;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    invoke-static {p1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p1

    invoke-static {v0, p1}, Landroid/graphics/ImageDecoder;->createSource(Landroid/content/ContentResolver;Landroid/net/Uri;)Landroid/graphics/ImageDecoder$Source;

    move-result-object p1

    .line 994
    new-instance v0, Lapp/flux/phone/Base$$ExternalSyntheticLambda0;

    invoke-direct {v0, p2}, Lapp/flux/phone/Base$$ExternalSyntheticLambda0;-><init>(I)V

    .line 992
    invoke-static {p1, v0}, Landroid/graphics/ImageDecoder;->decodeBitmap(Landroid/graphics/ImageDecoder$Source;Landroid/graphics/ImageDecoder$OnHeaderDecodedListener;)Landroid/graphics/Bitmap;

    move-result-object p1

    return-object p1
.end method

.method reply(I)Ljava/lang/String;
    .locals 5

    .line 841
    iget-object v0, p0, Lapp/flux/phone/Base;->prefs:Landroid/content/SharedPreferences;

    .line 842
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "reply"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 843
    const-string v2, "I\u2019m in a meeting."

    const-string v3, "Can you text me?"

    const-string v4, "I\u2019ll call you back soon."

    filled-new-array {v4, v2, v3}, [Ljava/lang/String;

    move-result-object v2

    aget-object p1, v2, p1

    .line 841
    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method reveal(Landroid/view/View;)V
    .locals 3

    .line 306
    const v0, 0x3ecccccd    # 0.4f

    invoke-virtual {p1, v0}, Landroid/view/View;->setScaleX(F)V

    .line 307
    nop

    .line 308
    invoke-virtual {p1}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    .line 309
    const/high16 v0, 0x3f800000    # 1.0f

    invoke-virtual {p1, v0}, Landroid/view/ViewPropertyAnimator;->scaleX(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    .line 310
    sget-object v0, Lapp/flux/phone/Base;->ease:Landroid/view/animation/Interpolator;

    invoke-virtual {p1, v0}, Landroid/view/ViewPropertyAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    .line 311
    iget-object v0, p0, Lapp/flux/phone/Base;->prefs:Landroid/content/SharedPreferences;

    const-string v1, "slowPill"

    const/4 v2, 0x0

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0x15e

    goto :goto_0

    :cond_0
    const/16 v0, 0x118

    :goto_0
    invoke-virtual {p0, v0}, Lapp/flux/phone/Base;->ms(I)I

    move-result v0

    int-to-long v0, v0

    invoke-virtual {p1, v0, v1}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    .line 312
    invoke-virtual {p1}, Landroid/view/ViewPropertyAnimator;->start()V

    .line 313
    return-void
.end method

.method ringActions(Landroid/widget/LinearLayout;ILjava/lang/Runnable;Ljava/lang/Runnable;)V
    .locals 16

    .line 714
    move-object/from16 v1, p0

    move/from16 v6, p2

    move-object/from16 v8, p3

    invoke-virtual/range {p0 .. p0}, Lapp/flux/phone/Base;->col()Landroid/widget/LinearLayout;

    move-result-object v0

    const/4 v2, -0x2

    const/4 v3, -0x1

    move-object/from16 v4, p1

    invoke-virtual {v1, v4, v0, v3, v2}, Lapp/flux/phone/Base;->put(Landroid/widget/LinearLayout;Landroid/view/View;II)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    .line 715
    iget v2, v1, Lapp/flux/phone/Base;->BAR:I

    const/16 v4, 0x20

    invoke-virtual {v1, v0, v2, v4}, Lapp/flux/phone/Base;->bg(Landroid/view/View;II)V

    .line 716
    const/16 v2, 0xc

    invoke-virtual {v1, v0, v2, v2}, Lapp/flux/phone/Base;->pad(Landroid/view/View;II)V

    .line 717
    const/4 v2, 0x0

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setLayoutDirection(I)V

    .line 718
    const/4 v5, 0x1

    const/4 v7, 0x2

    if-ne v6, v7, :cond_0

    move v9, v5

    goto :goto_0

    :cond_0
    move v9, v2

    :goto_0
    const/4 v10, 0x3

    if-ne v6, v10, :cond_1

    move v11, v5

    goto :goto_1

    :cond_1
    move v11, v2

    .line 720
    :goto_1
    const-class v12, Landroid/view/accessibility/AccessibilityManager;

    invoke-virtual {v1, v12}, Lapp/flux/phone/Base;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Landroid/view/accessibility/AccessibilityManager;

    .line 721
    invoke-virtual {v12}, Landroid/view/accessibility/AccessibilityManager;->isTouchExplorationEnabled()Z

    move-result v12

    .line 719
    nop

    .line 722
    const/16 v14, 0x16

    const-string v15, "Decline"

    const v13, 0xe0b1

    const/16 v10, 0x40

    if-eqz v6, :cond_18

    if-eqz v12, :cond_2

    goto/16 :goto_e

    .line 730
    :cond_2
    if-nez v9, :cond_3

    if-eqz v11, :cond_4

    :cond_3
    sget-object v12, Lapp/flux/phone/Ring;->hints:[Ljava/lang/String;

    aget-object v12, v12, v6

    const/16 v7, 0xe

    iget v2, v1, Lapp/flux/phone/Base;->FG:I

    invoke-virtual {v1, v12, v7, v2}, Lapp/flux/phone/Base;->txt(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v2

    invoke-virtual {v1, v0, v2, v3, v4}, Lapp/flux/phone/Base;->put(Landroid/widget/LinearLayout;Landroid/view/View;II)Landroid/view/View;

    .line 731
    :cond_4
    invoke-virtual/range {p0 .. p0}, Lapp/flux/phone/Base;->row()Landroid/widget/LinearLayout;

    move-result-object v2

    if-eqz v11, :cond_5

    const/16 v7, 0x8a

    goto :goto_2

    :cond_5
    const/16 v7, 0x4a

    :goto_2
    invoke-virtual {v1, v0, v2, v3, v7}, Lapp/flux/phone/Base;->put(Landroid/widget/LinearLayout;Landroid/view/View;II)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    .line 732
    const/16 v2, 0x1c

    if-nez v9, :cond_7

    .line 733
    iget v7, v1, Lapp/flux/phone/Base;->RED:I

    invoke-virtual {v1, v13, v15, v7, v8}, Lapp/flux/phone/Base;->btn(ILjava/lang/String;ILjava/lang/Runnable;)Landroid/widget/TextView;

    move-result-object v7

    invoke-virtual {v1, v0, v7, v10, v10}, Lapp/flux/phone/Base;->put(Landroid/widget/LinearLayout;Landroid/view/View;II)Landroid/view/View;

    move-result-object v7

    check-cast v7, Landroid/widget/TextView;

    .line 734
    const/high16 v10, 0x41f00000    # 30.0f

    invoke-virtual {v7, v10}, Landroid/widget/TextView;->setTextSize(F)V

    .line 735
    iget v10, v1, Lapp/flux/phone/Base;->BAR:I

    iget v12, v1, Lapp/flux/phone/Base;->RED:I

    const v15, 0x3e3851ec    # 0.18f

    invoke-static {v10, v12, v15}, Lapp/flux/phone/Base;->tone(IIF)I

    move-result v10

    invoke-virtual {v1, v7, v10, v14}, Lapp/flux/phone/Base;->bg(Landroid/view/View;II)V

    .line 736
    if-eqz v11, :cond_6

    move v7, v2

    goto :goto_3

    :cond_6
    const/16 v7, 0xa

    :goto_3
    invoke-virtual {v1, v0, v7}, Lapp/flux/phone/Base;->gap(Landroid/widget/LinearLayout;I)V

    .line 738
    :cond_7
    new-instance v7, Landroid/widget/FrameLayout;

    invoke-direct {v7, v1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    if-eqz v11, :cond_8

    const/16 v10, 0x4c

    goto :goto_4

    :cond_8
    const/4 v10, 0x0

    :goto_4
    invoke-virtual {v1, v0, v7, v10, v3}, Lapp/flux/phone/Base;->put(Landroid/widget/LinearLayout;Landroid/view/View;II)Landroid/view/View;

    move-result-object v7

    move-object v10, v7

    check-cast v10, Landroid/widget/FrameLayout;

    .line 739
    if-eqz v9, :cond_9

    iget v7, v1, Lapp/flux/phone/Base;->SOFT:I

    goto :goto_5

    :cond_9
    iget v7, v1, Lapp/flux/phone/Base;->BAR:I

    iget v12, v1, Lapp/flux/phone/Base;->GREEN:I

    const v14, 0x3df5c28f    # 0.12f

    invoke-static {v7, v12, v14}, Lapp/flux/phone/Base;->tone(IIF)I

    move-result v7

    :goto_5
    const/16 v12, 0x28

    invoke-virtual {v1, v10, v7, v12}, Lapp/flux/phone/Base;->bg(Landroid/view/View;II)V

    .line 740
    if-eqz v11, :cond_a

    new-instance v7, Landroid/widget/Space;

    invoke-direct {v7, v1}, Landroid/widget/Space;-><init>(Landroid/content/Context;)V

    const/16 v12, 0x5c

    invoke-virtual {v1, v0, v7, v12, v5}, Lapp/flux/phone/Base;->put(Landroid/widget/LinearLayout;Landroid/view/View;II)Landroid/view/View;

    .line 742
    :cond_a
    const/16 v0, 0xf

    if-eqz v9, :cond_b

    .line 743
    iget v7, v1, Lapp/flux/phone/Base;->RED:I

    invoke-virtual {v1, v13, v2, v7}, Lapp/flux/phone/Base;->icon(III)Landroid/widget/TextView;

    move-result-object v7

    goto :goto_6

    .line 744
    :cond_b
    if-eqz v11, :cond_c

    const/16 v7, 0x1d

    iget v12, v1, Lapp/flux/phone/Base;->GREEN:I

    const v13, 0xe5d8

    invoke-virtual {v1, v13, v7, v12}, Lapp/flux/phone/Base;->icon(III)Landroid/widget/TextView;

    move-result-object v7

    goto :goto_6

    :cond_c
    const-string v7, "Slide to answer  \u203a"

    iget v12, v1, Lapp/flux/phone/Base;->GREEN:I

    invoke-virtual {v1, v7, v0, v12}, Lapp/flux/phone/Base;->txt(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v7

    .line 741
    :goto_6
    nop

    .line 745
    if-ne v6, v5, :cond_d

    .line 746
    const/high16 v12, 0x42840000    # 66.0f

    invoke-virtual {v1, v12}, Lapp/flux/phone/Base;->d(F)I

    move-result v12

    const/high16 v13, 0x41000000    # 8.0f

    invoke-virtual {v1, v13}, Lapp/flux/phone/Base;->d(F)I

    move-result v13

    const/4 v14, 0x0

    invoke-virtual {v7, v12, v14, v13, v14}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 747
    const/16 v12, 0xb

    const/4 v13, 0x2

    invoke-virtual {v7, v12, v0, v5, v13}, Landroid/widget/TextView;->setAutoSizeTextTypeUniformWithConfiguration(IIII)V

    .line 749
    :cond_d
    nop

    .line 750
    nop

    .line 751
    new-instance v0, Landroid/widget/FrameLayout$LayoutParams;

    .line 752
    const/high16 v5, 0x428c0000    # 70.0f

    if-eqz v9, :cond_e

    invoke-virtual {v1, v5}, Lapp/flux/phone/Base;->d(F)I

    move-result v12

    goto :goto_7

    :cond_e
    move v12, v3

    :goto_7
    const/high16 v13, 0x42780000    # 62.0f

    if-eqz v11, :cond_f

    invoke-virtual {v1, v13}, Lapp/flux/phone/Base;->d(F)I

    move-result v14

    goto :goto_8

    :cond_f
    move v14, v3

    :goto_8
    if-eqz v9, :cond_10

    const/4 v15, 0x3

    goto :goto_9

    :cond_10
    const/16 v15, 0x30

    .line 751
    :goto_9
    invoke-direct {v0, v12, v14, v15}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    .line 749
    invoke-virtual {v10, v7, v0}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 753
    if-eqz v9, :cond_11

    .line 754
    nop

    .line 755
    iget v0, v1, Lapp/flux/phone/Base;->GREEN:I

    const v12, 0xe0b0

    invoke-virtual {v1, v12, v2, v0}, Lapp/flux/phone/Base;->icon(III)Landroid/widget/TextView;

    move-result-object v0

    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;

    invoke-virtual {v1, v5}, Lapp/flux/phone/Base;->d(F)I

    move-result v5

    const/4 v12, 0x5

    invoke-direct {v2, v5, v3, v12}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    .line 754
    invoke-virtual {v10, v0, v2}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 757
    :cond_11
    if-eqz v9, :cond_12

    const v0, 0xe61d

    goto :goto_a

    :cond_12
    const v0, 0xe0b0

    :goto_a
    const/16 v2, 0x1e

    iget v3, v1, Lapp/flux/phone/Base;->BG:I

    invoke-virtual {v1, v0, v2, v3}, Lapp/flux/phone/Base;->icon(III)Landroid/widget/TextView;

    move-result-object v2

    .line 758
    if-eqz v9, :cond_13

    iget v0, v1, Lapp/flux/phone/Base;->accent:I

    goto :goto_b

    :cond_13
    iget v0, v1, Lapp/flux/phone/Base;->GREEN:I

    :goto_b
    invoke-virtual {v1, v2, v0, v4}, Lapp/flux/phone/Base;->bg(Landroid/view/View;II)V

    .line 760
    new-instance v0, Landroid/widget/FrameLayout$LayoutParams;

    .line 761
    invoke-virtual {v1, v13}, Lapp/flux/phone/Base;->d(F)I

    move-result v3

    .line 762
    invoke-virtual {v1, v13}, Lapp/flux/phone/Base;->d(F)I

    move-result v4

    .line 763
    if-eqz v9, :cond_14

    .line 764
    const/16 v5, 0x11

    goto :goto_c

    .line 765
    :cond_14
    if-eqz v11, :cond_15

    .line 766
    const/16 v5, 0x51

    goto :goto_c

    .line 767
    :cond_15
    const/16 v5, 0x13

    .line 760
    :goto_c
    invoke-direct {v0, v3, v4, v5}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    .line 759
    nop

    .line 768
    const/high16 v3, 0x40c00000    # 6.0f

    if-eqz v11, :cond_16

    invoke-virtual {v1, v3}, Lapp/flux/phone/Base;->d(F)I

    move-result v3

    iput v3, v0, Landroid/widget/FrameLayout$LayoutParams;->bottomMargin:I

    goto :goto_d

    .line 769
    :cond_16
    if-nez v9, :cond_17

    invoke-virtual {v1, v3}, Lapp/flux/phone/Base;->d(F)I

    move-result v3

    iput v3, v0, Landroid/widget/FrameLayout$LayoutParams;->leftMargin:I

    .line 770
    :cond_17
    :goto_d
    invoke-virtual {v10, v2, v0}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 771
    sget-object v0, Lapp/flux/phone/Ring;->hints:[Ljava/lang/String;

    aget-object v0, v0, v6

    invoke-virtual {v10, v0}, Landroid/widget/FrameLayout;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 772
    nop

    .line 773
    new-instance v12, Lapp/flux/phone/Base$4;

    move-object v0, v12

    move-object/from16 v1, p0

    move v3, v11

    move v4, v9

    move-object v5, v7

    move/from16 v6, p2

    move-object/from16 v7, p4

    move-object/from16 v8, p3

    invoke-direct/range {v0 .. v8}, Lapp/flux/phone/Base$4;-><init>(Lapp/flux/phone/Base;Landroid/widget/TextView;ZZLandroid/widget/TextView;ILjava/lang/Runnable;Ljava/lang/Runnable;)V

    .line 772
    invoke-virtual {v10, v12}, Landroid/widget/FrameLayout;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    .line 838
    return-void

    .line 723
    :cond_18
    :goto_e
    invoke-virtual/range {p0 .. p0}, Lapp/flux/phone/Base;->row()Landroid/widget/LinearLayout;

    move-result-object v2

    const/16 v4, 0x44

    invoke-virtual {v1, v0, v2, v3, v4}, Lapp/flux/phone/Base;->put(Landroid/widget/LinearLayout;Landroid/view/View;II)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    .line 724
    iget v2, v1, Lapp/flux/phone/Base;->RED:I

    invoke-virtual {v1, v15, v13, v2, v8}, Lapp/flux/phone/Base;->pill(Ljava/lang/String;IILjava/lang/Runnable;)Landroid/widget/LinearLayout;

    move-result-object v2

    const/4 v3, 0x0

    invoke-virtual {v1, v0, v2, v3, v10}, Lapp/flux/phone/Base;->put(Landroid/widget/LinearLayout;Landroid/view/View;II)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/LinearLayout;

    .line 725
    iget v4, v1, Lapp/flux/phone/Base;->RED:I

    invoke-virtual {v1, v2, v4, v14}, Lapp/flux/phone/Base;->bg(Landroid/view/View;II)V

    .line 726
    const/16 v2, 0xa

    invoke-virtual {v1, v0, v2}, Lapp/flux/phone/Base;->gap(Landroid/widget/LinearLayout;I)V

    .line 727
    const-string v2, "Answer"

    iget v4, v1, Lapp/flux/phone/Base;->GREEN:I

    move-object/from16 v5, p4

    const v6, 0xe0b0

    invoke-virtual {v1, v2, v6, v4, v5}, Lapp/flux/phone/Base;->pill(Ljava/lang/String;IILjava/lang/Runnable;)Landroid/widget/LinearLayout;

    move-result-object v2

    invoke-virtual {v1, v0, v2, v3, v10}, Lapp/flux/phone/Base;->put(Landroid/widget/LinearLayout;Landroid/view/View;II)Landroid/view/View;

    .line 728
    return-void
.end method

.method ringMode()I
    .locals 4

    .line 709
    iget-object v0, p0, Lapp/flux/phone/Base;->prefs:Landroid/content/SharedPreferences;

    iget-object v1, p0, Lapp/flux/phone/Base;->prefs:Landroid/content/SharedPreferences;

    const-string v2, "slide"

    const/4 v3, 0x1

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    const-string v2, "ringMode"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    .line 710
    if-ltz v0, :cond_0

    const/4 v1, 0x4

    if-ge v0, v1, :cond_0

    move v3, v0

    :cond_0
    return v3
.end method

.method row()Landroid/widget/LinearLayout;
    .locals 2

    .line 208
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 209
    const/16 v1, 0x11

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 210
    return-object v0
.end method

.method setCover(Landroid/widget/ImageView;Landroid/graphics/Bitmap;Z)V
    .locals 3

    .line 1005
    if-nez p3, :cond_0

    iget-object v0, p0, Lapp/flux/phone/Base;->prefs:Landroid/content/SharedPreferences;

    const-string v1, "cropCover"

    const/4 v2, 0x0

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v2, 0x1

    .line 1006
    :goto_0
    if-eqz v2, :cond_1

    sget-object v0, Landroid/widget/ImageView$ScaleType;->CENTER_CROP:Landroid/widget/ImageView$ScaleType;

    goto :goto_1

    :cond_1
    sget-object v0, Landroid/widget/ImageView$ScaleType;->FIT_CENTER:Landroid/widget/ImageView$ScaleType;

    :goto_1
    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    .line 1007
    if-nez v2, :cond_2

    .line 1008
    invoke-virtual {p2}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v0

    div-int/lit8 v0, v0, 0x2

    invoke-virtual {p2}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v1

    div-int/lit8 v1, v1, 0x5

    invoke-virtual {p2, v0, v1}, Landroid/graphics/Bitmap;->getPixel(II)I

    move-result v0

    .line 1009
    const v1, -0xefede9

    const v2, 0x3ea3d70a    # 0.32f

    invoke-static {v1, v0, v2}, Lapp/flux/phone/Base;->tone(IIF)I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setBackgroundColor(I)V

    .line 1011
    :cond_2
    invoke-virtual {p1, p2}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    .line 1012
    const/high16 p2, 0x42c80000    # 100.0f

    const/16 v0, 0x64

    if-nez p3, :cond_3

    .line 1013
    iget-object v1, p0, Lapp/flux/phone/Base;->prefs:Landroid/content/SharedPreferences;

    const-string v2, "posterZoom"

    invoke-interface {v1, v2, v0}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v1

    int-to-float v1, v1

    div-float/2addr v1, p2

    .line 1014
    invoke-virtual {p1, v1}, Landroid/widget/ImageView;->setScaleX(F)V

    .line 1015
    invoke-virtual {p1, v1}, Landroid/widget/ImageView;->setScaleY(F)V

    .line 1016
    nop

    .line 1017
    new-instance v1, Lapp/flux/phone/Base$$ExternalSyntheticLambda1;

    invoke-direct {v1, p0}, Lapp/flux/phone/Base$$ExternalSyntheticLambda1;-><init>(Lapp/flux/phone/Base;)V

    .line 1016
    invoke-virtual {p1, v1}, Landroid/widget/ImageView;->addOnLayoutChangeListener(Landroid/view/View$OnLayoutChangeListener;)V

    .line 1022
    :cond_3
    if-eqz p3, :cond_4

    .line 1023
    iget-object p3, p0, Lapp/flux/phone/Base;->prefs:Landroid/content/SharedPreferences;

    const-string v1, "blurRadius"

    const/16 v2, 0x1a

    invoke-interface {p3, v1, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result p3

    int-to-float p3, p3

    invoke-virtual {p0, p3}, Lapp/flux/phone/Base;->d(F)I

    move-result p3

    int-to-float p3, p3

    .line 1024
    sget-object v1, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    invoke-static {p3, p3, v1}, Landroid/graphics/RenderEffect;->createBlurEffect(FFLandroid/graphics/Shader$TileMode;)Landroid/graphics/RenderEffect;

    move-result-object p3

    invoke-virtual {p1, p3}, Landroid/widget/ImageView;->setRenderEffect(Landroid/graphics/RenderEffect;)V

    .line 1026
    :cond_4
    iget-object p3, p0, Lapp/flux/phone/Base;->prefs:Landroid/content/SharedPreferences;

    const-string v1, "brightness"

    invoke-interface {p3, v1, v0}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result p3

    int-to-float p3, p3

    div-float/2addr p3, p2

    invoke-virtual {p1, p3}, Landroid/widget/ImageView;->setAlpha(F)V

    .line 1027
    return-void
.end method

.method shape(IF)Landroid/graphics/drawable/GradientDrawable;
    .locals 1

    .line 263
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 264
    invoke-virtual {v0, p1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 265
    invoke-virtual {p0, p2}, Lapp/flux/phone/Base;->corner(F)F

    move-result p1

    invoke-virtual {p0, p1}, Lapp/flux/phone/Base;->d(F)I

    move-result p1

    int-to-float p1, p1

    invoke-virtual {v0, p1}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 266
    return-object v0
.end method

.method sheetSurface(Landroid/view/View;)V
    .locals 5

    .line 503
    iget v0, p0, Lapp/flux/phone/Base;->BAR:I

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Lapp/flux/phone/Base;->shape(IF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v0

    .line 504
    const/high16 v2, 0x41f00000    # 30.0f

    invoke-virtual {p0, v2}, Lapp/flux/phone/Base;->corner(F)F

    move-result v2

    invoke-virtual {p0, v2}, Lapp/flux/phone/Base;->d(F)I

    move-result v2

    int-to-float v2, v2

    .line 505
    const/16 v3, 0x8

    new-array v3, v3, [F

    const/4 v4, 0x0

    aput v2, v3, v4

    const/4 v4, 0x1

    aput v2, v3, v4

    const/4 v4, 0x2

    aput v2, v3, v4

    const/4 v4, 0x3

    aput v2, v3, v4

    const/4 v2, 0x4

    aput v1, v3, v2

    const/4 v2, 0x5

    aput v1, v3, v2

    const/4 v2, 0x6

    aput v1, v3, v2

    const/4 v2, 0x7

    aput v1, v3, v2

    invoke-virtual {v0, v3}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadii([F)V

    .line 506
    invoke-virtual {p1, v0}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 507
    return-void
.end method

.method sheetWindow(Landroid/view/Window;)V
    .locals 2

    .line 490
    const v0, 0x106000d

    invoke-virtual {p1, v0}, Landroid/view/Window;->setBackgroundDrawableResource(I)V

    .line 491
    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/view/Window;->setDecorFitsSystemWindows(Z)V

    .line 492
    invoke-virtual {p1, v0}, Landroid/view/Window;->setStatusBarColor(I)V

    .line 493
    invoke-virtual {p1, v0}, Landroid/view/Window;->setStatusBarContrastEnforced(Z)V

    .line 494
    invoke-virtual {p1, v0}, Landroid/view/Window;->setNavigationBarColor(I)V

    .line 495
    const/4 v1, 0x2

    invoke-virtual {p1, v1}, Landroid/view/Window;->clearFlags(I)V

    .line 496
    invoke-virtual {p1, v0}, Landroid/view/Window;->setNavigationBarContrastEnforced(Z)V

    .line 497
    invoke-virtual {p1, v0}, Landroid/view/Window;->setNavigationBarDividerColor(I)V

    .line 498
    const/16 v1, 0x50

    invoke-virtual {p1, v1}, Landroid/view/Window;->setGravity(I)V

    .line 499
    invoke-virtual {p1, v0}, Landroid/view/Window;->setWindowAnimations(I)V

    .line 500
    return-void
.end method

.method showPad(Landroid/widget/LinearLayout;Ljava/util/function/Consumer;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/widget/LinearLayout;",
            "Ljava/util/function/Consumer<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    invoke-static {p0, p1, p2}, Lapp/flux/phone/UiTweaks;->mountSquishPad(Lapp/flux/phone/Base;Landroid/widget/LinearLayout;Ljava/util/function/Consumer;)V

    return-void
.end method

.method showPadLegacy(Landroid/widget/LinearLayout;Ljava/util/function/Consumer;)V
    .locals 32
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/widget/LinearLayout;",
            "Ljava/util/function/Consumer<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 580
    move-object/from16 v9, p0

    move-object/from16 v10, p1

    move-object/from16 v11, p2

    iget-object v0, v9, Lapp/flux/phone/Base;->prefs:Landroid/content/SharedPreferences;

    invoke-virtual/range {p0 .. p0}, Lapp/flux/phone/Base;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v1

    iget v1, v1, Landroid/content/res/Configuration;->screenHeightDp:I

    invoke-static {v1}, Lapp/flux/phone/Travel;->keyHeight(I)I

    move-result v1

    const-string v2, "keySize"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v12

    .line 579
    nop

    .line 581
    iget-object v0, v9, Lapp/flux/phone/Base;->prefs:Landroid/content/SharedPreferences;

    const-string v1, "keyStyle"

    const/4 v13, 0x0

    invoke-interface {v0, v1, v13}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v14

    .line 582
    iget-object v0, v9, Lapp/flux/phone/Base;->prefs:Landroid/content/SharedPreferences;

    const-string v1, "keyGap"

    const/4 v15, 0x5

    invoke-interface {v0, v1, v15}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v8

    .line 583
    iget-object v0, v9, Lapp/flux/phone/Base;->prefs:Landroid/content/SharedPreferences;

    const-string v1, "hand"

    invoke-interface {v0, v1, v13}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v7

    .line 584
    invoke-virtual/range {p0 .. p0}, Lapp/flux/phone/Base;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v0

    iget v0, v0, Landroid/content/res/Configuration;->screenWidthDp:I

    add-int/lit16 v0, v0, -0x145

    const/16 v1, 0x3c

    invoke-static {v1, v0}, Ljava/lang/Math;->min(II)I

    move-result v0

    invoke-static {v13, v0}, Ljava/lang/Math;->max(II)I

    move-result v6

    .line 585
    const/16 v5, 0xc

    new-array v4, v5, [Ljava/lang/String;

    const-string v16, ""

    aput-object v16, v4, v13

    const-string v0, "ABC"

    const/4 v3, 0x1

    aput-object v0, v4, v3

    const-string v0, "DEF"

    const/4 v2, 0x2

    aput-object v0, v4, v2

    const-string v0, "GHI"

    const/16 v17, 0x3

    aput-object v0, v4, v17

    const-string v0, "JKL"

    const/16 v18, 0x4

    aput-object v0, v4, v18

    const-string v0, "MNO"

    aput-object v0, v4, v15

    const-string v0, "PQRS"

    const/4 v1, 0x6

    aput-object v0, v4, v1

    const-string v0, "TUV"

    const/16 v19, 0x7

    aput-object v0, v4, v19

    const-string v0, "WXYZ"

    const/16 v1, 0x8

    aput-object v0, v4, v1

    const/16 v0, 0x9

    aput-object v16, v4, v0

    const/16 v15, 0xa

    aput-object v16, v4, v15

    const/16 v15, 0xb

    aput-object v16, v4, v15

    .line 586
    move v1, v13

    :goto_0
    if-lt v1, v5, :cond_0

    .line 706
    return-void

    .line 587
    :cond_0
    invoke-virtual/range {p0 .. p0}, Lapp/flux/phone/Base;->row()Landroid/widget/LinearLayout;

    move-result-object v5

    const/4 v15, -0x1

    invoke-virtual {v9, v10, v5, v15, v12}, Lapp/flux/phone/Base;->put(Landroid/widget/LinearLayout;Landroid/view/View;II)Landroid/view/View;

    move-result-object v5

    check-cast v5, Landroid/widget/LinearLayout;

    .line 588
    if-eqz v7, :cond_3

    if-ne v7, v2, :cond_1

    int-to-float v0, v6

    invoke-virtual {v9, v0}, Lapp/flux/phone/Base;->d(F)I

    move-result v0

    goto :goto_1

    :cond_1
    move v0, v13

    :goto_1
    if-ne v7, v3, :cond_2

    int-to-float v3, v6

    invoke-virtual {v9, v3}, Lapp/flux/phone/Base;->d(F)I

    move-result v3

    goto :goto_2

    :cond_2
    move v3, v13

    :goto_2
    invoke-virtual {v5, v0, v13, v3, v13}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 589
    :cond_3
    move v3, v1

    :goto_3
    add-int/lit8 v0, v1, 0x3

    if-lt v3, v0, :cond_4

    .line 704
    invoke-virtual {v9, v10, v8}, Lapp/flux/phone/Base;->gap(Landroid/widget/LinearLayout;I)V

    .line 586
    move v1, v0

    const/16 v0, 0x9

    const/4 v3, 0x1

    const/16 v5, 0xc

    const/16 v15, 0xb

    goto :goto_0

    .line 590
    :cond_4
    const-string v0, "123456789*0#"

    invoke-virtual {v0, v3}, Ljava/lang/String;->charAt(I)C

    move-result v0

    .line 591
    invoke-virtual/range {p0 .. p0}, Lapp/flux/phone/Base;->row()Landroid/widget/LinearLayout;

    move-result-object v2

    invoke-virtual {v9, v5, v2, v13, v15}, Lapp/flux/phone/Base;->put(Landroid/widget/LinearLayout;Landroid/view/View;II)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/LinearLayout;

    .line 592
    const/high16 v15, 0x41200000    # 10.0f

    invoke-virtual {v9, v15}, Lapp/flux/phone/Base;->corner(F)F

    move-result v15

    invoke-virtual {v9, v15}, Lapp/flux/phone/Base;->d(F)I

    move-result v15

    int-to-float v15, v15

    const/high16 v13, 0x41c00000    # 24.0f

    invoke-virtual {v9, v13}, Lapp/flux/phone/Base;->corner(F)F

    move-result v13

    invoke-virtual {v9, v13}, Lapp/flux/phone/Base;->d(F)I

    move-result v13

    int-to-float v13, v13

    .line 593
    if-nez v3, :cond_5

    move/from16 v27, v13

    goto :goto_4

    :cond_5
    move/from16 v27, v15

    .line 594
    :goto_4
    move/from16 v28, v1

    const/4 v1, 0x2

    if-ne v3, v1, :cond_6

    move v1, v13

    goto :goto_5

    :cond_6
    move v1, v15

    .line 595
    :goto_5
    move-object/from16 v29, v4

    const/16 v4, 0x9

    if-ne v3, v4, :cond_7

    move/from16 v23, v13

    goto :goto_6

    :cond_7
    move/from16 v23, v15

    .line 596
    :goto_6
    const/16 v10, 0xb

    if-ne v3, v10, :cond_8

    move v15, v13

    .line 597
    :cond_8
    iget v13, v9, Lapp/flux/phone/Base;->SOFT:I

    const/4 v10, 0x0

    invoke-virtual {v9, v13, v10}, Lapp/flux/phone/Base;->shape(IF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v13

    .line 598
    const/16 v4, 0x8

    new-array v10, v4, [F

    const/16 v26, 0x0

    aput v27, v10, v26

    const/4 v4, 0x1

    aput v27, v10, v4

    const/16 v24, 0x2

    aput v1, v10, v24

    aput v1, v10, v17

    aput v15, v10, v18

    const/16 v21, 0x5

    aput v15, v10, v21

    const/4 v1, 0x6

    aput v23, v10, v1

    aput v23, v10, v19

    invoke-virtual {v10}, [F->clone()Ljava/lang/Object;

    move-result-object v15

    check-cast v15, [F

    .line 599
    if-ne v14, v4, :cond_9

    .line 600
    int-to-float v1, v12

    const/high16 v23, 0x40000000    # 2.0f

    div-float v1, v1, v23

    invoke-virtual {v9, v1}, Lapp/flux/phone/Base;->d(F)I

    move-result v1

    int-to-float v1, v1

    invoke-static {v10, v1}, Ljava/util/Arrays;->fill([FF)V

    .line 601
    const/16 v1, 0x11

    invoke-virtual {v2, v1}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 602
    goto :goto_7

    :cond_9
    const/4 v1, 0x2

    if-ne v14, v1, :cond_a

    const/high16 v1, 0x41500000    # 13.0f

    invoke-virtual {v9, v1}, Lapp/flux/phone/Base;->d(F)I

    move-result v1

    int-to-float v1, v1

    invoke-static {v10, v1}, Ljava/util/Arrays;->fill([FF)V

    .line 603
    :cond_a
    :goto_7
    invoke-virtual {v13, v10}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadii([F)V

    .line 604
    invoke-virtual {v2, v13}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 605
    invoke-static {v0}, Ljava/lang/String;->valueOf(C)Ljava/lang/String;

    move-result-object v1

    const/16 v4, 0x1a

    move/from16 v23, v0

    iget v0, v9, Lapp/flux/phone/Base;->FG:I

    invoke-virtual {v9, v1, v4, v0}, Lapp/flux/phone/Base;->txt(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v0

    const/4 v4, -0x2

    const/4 v1, -0x1

    invoke-virtual {v9, v2, v0, v4, v1}, Lapp/flux/phone/Base;->put(Landroid/widget/LinearLayout;Landroid/view/View;II)Landroid/view/View;

    move-result-object v0

    move-object/from16 v27, v0

    check-cast v27, Landroid/widget/TextView;

    .line 606
    nop

    .line 607
    new-instance v1, Lapp/flux/phone/Base$3;

    move/from16 v31, v23

    const/16 v23, 0x9

    move-object v0, v1

    move/from16 v25, v12

    move/from16 v20, v28

    const/4 v11, 0x6

    const/16 v28, 0x2

    move-object v12, v1

    move-object/from16 v1, p0

    move-object/from16 v30, v2

    move v2, v14

    move v11, v3

    move-object/from16 v3, v30

    move-object/from16 v24, v29

    move-object v4, v15

    move-object v15, v5

    const/16 v22, 0xc

    move-object v5, v10

    move v10, v6

    move-object v6, v13

    move v13, v7

    move-object v7, v15

    move/from16 v29, v10

    move v10, v8

    move-object/from16 v8, v27

    invoke-direct/range {v0 .. v8}, Lapp/flux/phone/Base$3;-><init>(Lapp/flux/phone/Base;ILandroid/widget/LinearLayout;[F[FLandroid/graphics/drawable/GradientDrawable;Landroid/widget/LinearLayout;Landroid/widget/TextView;)V

    .line 606
    move-object/from16 v2, v30

    invoke-virtual {v2, v12}, Landroid/widget/LinearLayout;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    .line 659
    instance-of v0, v9, Lapp/flux/phone/Main;

    if-eqz v0, :cond_b

    const/16 v1, 0xa

    if-ne v11, v1, :cond_b

    const-string v1, "+"

    aput-object v1, v24, v11

    .line 660
    :cond_b
    aget-object v1, v24, v11

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_e

    const/4 v1, 0x1

    if-eq v14, v1, :cond_f

    .line 661
    const/4 v3, 0x6

    invoke-virtual {v9, v2, v3}, Lapp/flux/phone/Base;->gap(Landroid/widget/LinearLayout;I)V

    .line 662
    nop

    .line 663
    nop

    .line 664
    nop

    .line 665
    new-instance v4, Ljava/lang/StringBuilder;

    aget-object v5, v24, v11

    invoke-static {v5}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 666
    if-eqz v0, :cond_c

    if-lt v11, v1, :cond_c

    const/16 v5, 0x8

    if-gt v11, v5, :cond_d

    .line 667
    new-instance v6, Ljava/lang/StringBuilder;

    const-string v7, " "

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v7, Lapp/flux/phone/Digits;->arabic:[Ljava/lang/String;

    add-int/lit8 v8, v11, 0x1

    aget-object v7, v7, v8

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    goto :goto_8

    .line 666
    :cond_c
    const/16 v5, 0x8

    .line 668
    :cond_d
    move-object/from16 v6, v16

    .line 666
    :goto_8
    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    .line 665
    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 669
    nop

    .line 670
    iget v6, v9, Lapp/flux/phone/Base;->DIM:I

    .line 664
    const/16 v7, 0xa

    invoke-virtual {v9, v4, v7, v6}, Lapp/flux/phone/Base;->txt(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v4

    .line 671
    nop

    .line 672
    nop

    .line 662
    const/4 v6, -0x2

    const/4 v7, -0x1

    invoke-virtual {v9, v2, v4, v6, v7}, Lapp/flux/phone/Base;->put(Landroid/widget/LinearLayout;Landroid/view/View;II)Landroid/view/View;

    goto :goto_9

    .line 660
    :cond_e
    const/4 v1, 0x1

    :cond_f
    const/4 v3, 0x6

    const/16 v5, 0x8

    const/4 v7, -0x1

    .line 674
    :goto_9
    invoke-static/range {v31 .. v31}, Ljava/lang/String;->valueOf(C)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Landroid/widget/LinearLayout;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 676
    nop

    .line 677
    new-instance v4, Lapp/flux/phone/Base$$ExternalSyntheticLambda14;

    move v8, v3

    move/from16 v6, v31

    move-object/from16 v3, p2

    invoke-direct {v4, v9, v3, v6}, Lapp/flux/phone/Base$$ExternalSyntheticLambda14;-><init>(Lapp/flux/phone/Base;Ljava/util/function/Consumer;C)V

    .line 676
    invoke-virtual {v2, v4}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 681
    if-eqz v0, :cond_10

    invoke-virtual/range {p1 .. p1}, Landroid/widget/LinearLayout;->getTag()Ljava/lang/Object;

    move-result-object v4

    if-nez v4, :cond_10

    if-lt v11, v1, :cond_10

    if-gt v11, v5, :cond_10

    .line 682
    nop

    .line 683
    new-instance v4, Lapp/flux/phone/Base$$ExternalSyntheticLambda15;

    invoke-direct {v4, v9, v6}, Lapp/flux/phone/Base$$ExternalSyntheticLambda15;-><init>(Lapp/flux/phone/Base;C)V

    .line 682
    invoke-virtual {v2, v4}, Landroid/widget/LinearLayout;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V

    .line 687
    :cond_10
    if-eqz v0, :cond_11

    const/16 v0, 0xa

    if-ne v11, v0, :cond_12

    .line 688
    nop

    .line 689
    new-instance v4, Lapp/flux/phone/Base$$ExternalSyntheticLambda16;

    invoke-direct {v4, v3}, Lapp/flux/phone/Base$$ExternalSyntheticLambda16;-><init>(Ljava/util/function/Consumer;)V

    .line 688
    invoke-virtual {v2, v4}, Landroid/widget/LinearLayout;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V

    goto :goto_a

    .line 687
    :cond_11
    const/16 v0, 0xa

    .line 693
    :cond_12
    :goto_a
    if-ne v14, v1, :cond_13

    .line 695
    invoke-virtual {v2}, Landroid/widget/LinearLayout;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v2

    check-cast v2, Landroid/widget/LinearLayout$LayoutParams;

    .line 694
    nop

    .line 696
    move/from16 v4, v25

    int-to-float v6, v4

    invoke-virtual {v9, v6}, Lapp/flux/phone/Base;->d(F)I

    move-result v6

    iput v6, v2, Landroid/widget/LinearLayout$LayoutParams;->width:I

    .line 697
    const/4 v6, 0x0

    iput v6, v2, Landroid/widget/LinearLayout$LayoutParams;->weight:F

    goto :goto_b

    .line 693
    :cond_13
    move/from16 v4, v25

    .line 699
    :goto_b
    add-int/lit8 v2, v20, 0x2

    if-ge v11, v2, :cond_15

    .line 700
    if-ne v14, v1, :cond_14

    new-instance v2, Landroid/widget/Space;

    invoke-direct {v2, v9}, Landroid/widget/Space;-><init>(Landroid/content/Context;)V

    const/4 v6, 0x0

    invoke-virtual {v9, v15, v2, v6, v1}, Lapp/flux/phone/Base;->put(Landroid/widget/LinearLayout;Landroid/view/View;II)Landroid/view/View;

    goto :goto_c

    .line 701
    :cond_14
    const/4 v6, 0x0

    invoke-virtual {v9, v15, v10}, Lapp/flux/phone/Base;->gap(Landroid/widget/LinearLayout;I)V

    goto :goto_c

    .line 699
    :cond_15
    const/4 v6, 0x0

    .line 589
    :goto_c
    add-int/lit8 v2, v11, 0x1

    move-object v11, v3

    move v12, v4

    move v8, v10

    move-object v5, v15

    move/from16 v1, v20

    move-object/from16 v4, v24

    move-object/from16 v10, p1

    move v3, v2

    move v15, v7

    move v7, v13

    move/from16 v2, v28

    move v13, v6

    move/from16 v6, v29

    goto/16 :goto_3
.end method

.method sms(Ljava/lang/String;)V
    .locals 3

    .line 397
    new-instance v0, Landroid/content/Intent;

    const-string v1, "smsto"

    const/4 v2, 0x0

    invoke-static {v1, p1, v2}, Landroid/net/Uri;->fromParts(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p1

    const-string v1, "android.intent.action.SENDTO"

    invoke-direct {v0, v1, p1}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    invoke-virtual {p0, v0}, Lapp/flux/phone/Base;->open(Landroid/content/Intent;)V

    .line 398
    return-void
.end method

.method spring(Landroid/view/View;)V
    .locals 11

    .line 290
    new-instance v0, Landroid/animation/StateListAnimator;

    invoke-direct {v0}, Landroid/animation/StateListAnimator;-><init>()V

    .line 291
    const/4 v1, 0x2

    new-array v2, v1, [Z

    const/4 v3, 0x0

    const/4 v4, 0x1

    aput-boolean v4, v2, v3

    move v5, v3

    :goto_0
    if-lt v5, v1, :cond_0

    .line 302
    invoke-virtual {p1, v0}, Landroid/view/View;->setStateListAnimator(Landroid/animation/StateListAnimator;)V

    .line 303
    return-void

    .line 291
    :cond_0
    aget-boolean v6, v2, v5

    .line 292
    if-eqz v6, :cond_2

    iget-object v7, p0, Lapp/flux/phone/Base;->prefs:Landroid/content/SharedPreferences;

    const-string v8, "motionStyle"

    invoke-interface {v7, v8, v3}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v7

    if-nez v7, :cond_1

    const v7, 0x3f6f5c29    # 0.935f

    goto :goto_1

    :cond_1
    const v7, 0x3f7ae148    # 0.98f

    goto :goto_1

    :cond_2
    const/high16 v7, 0x3f800000    # 1.0f

    .line 295
    :goto_1
    nop

    .line 296
    sget-object v8, Landroid/view/View;->SCALE_X:Landroid/util/Property;

    new-array v9, v4, [F

    aput v7, v9, v3

    invoke-static {v8, v9}, Landroid/animation/PropertyValuesHolder;->ofFloat(Landroid/util/Property;[F)Landroid/animation/PropertyValuesHolder;

    move-result-object v8

    .line 297
    sget-object v9, Landroid/view/View;->SCALE_Y:Landroid/util/Property;

    new-array v10, v4, [F

    aput v7, v10, v3

    invoke-static {v9, v10}, Landroid/animation/PropertyValuesHolder;->ofFloat(Landroid/util/Property;[F)Landroid/animation/PropertyValuesHolder;

    move-result-object v7

    filled-new-array {v8, v7}, [Landroid/animation/PropertyValuesHolder;

    move-result-object v7

    .line 294
    invoke-static {p1, v7}, Landroid/animation/ObjectAnimator;->ofPropertyValuesHolder(Ljava/lang/Object;[Landroid/animation/PropertyValuesHolder;)Landroid/animation/ObjectAnimator;

    move-result-object v7

    .line 293
    nop

    .line 298
    if-eqz v6, :cond_3

    sget-object v8, Lapp/flux/phone/Motion;->fast:Landroid/view/animation/Interpolator;

    goto :goto_2

    :cond_3
    sget-object v8, Lapp/flux/phone/Motion;->spring:Landroid/view/animation/Interpolator;

    :goto_2
    invoke-virtual {v7, v8}, Landroid/animation/ObjectAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    .line 299
    if-eqz v6, :cond_4

    const/16 v8, 0x50

    goto :goto_3

    :cond_4
    const/16 v8, 0xe6

    :goto_3
    invoke-virtual {p0, v8}, Lapp/flux/phone/Base;->ms(I)I

    move-result v8

    int-to-long v8, v8

    invoke-virtual {v7, v8, v9}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    .line 300
    if-eqz v6, :cond_5

    new-array v6, v4, [I

    const v8, 0x10100a7

    aput v8, v6, v3

    goto :goto_4

    :cond_5
    new-array v6, v3, [I

    :goto_4
    invoke-virtual {v0, v6, v7}, Landroid/animation/StateListAnimator;->addState([ILandroid/animation/Animator;)V

    .line 291
    add-int/lit8 v5, v5, 0x1

    goto :goto_0
.end method

.method toast(Ljava/lang/String;)V
    .locals 1

    .line 381
    const/4 v0, 0x0

    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 382
    return-void
.end method

.method topSurface()I
    .locals 1

    .line 185
    iget v0, p0, Lapp/flux/phone/Base;->BG:I

    return v0
.end method

.method txt(Ljava/lang/String;II)Landroid/widget/TextView;
    .locals 1

    .line 325
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 326
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 327
    iget-object p1, p0, Lapp/flux/phone/Base;->bold:Landroid/graphics/Typeface;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 328
    invoke-virtual {v0, p3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 329
    int-to-float p1, p2

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextSize(F)V

    .line 330
    const/16 p1, 0x11

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setGravity(I)V

    .line 331
    invoke-virtual {v0}, Landroid/widget/TextView;->setSingleLine()V

    .line 332
    sget-object p1, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 333
    const/4 p1, 0x0

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setIncludeFontPadding(Z)V

    .line 334
    return-object v0
.end method

.method weight(Landroid/widget/TextView;Z)V
    .locals 3

    .line 41
    nop

    .line 42
    const/4 v0, 0x0

    const/16 v1, 0x8

    if-eqz p2, :cond_0

    move v2, v0

    goto :goto_0

    :cond_0
    move v2, v1

    :goto_0
    if-eqz p2, :cond_1

    move v0, v1

    :cond_1
    filled-new-array {v2, v0}, [I

    move-result-object p2

    invoke-static {p2}, Landroid/animation/ValueAnimator;->ofInt([I)Landroid/animation/ValueAnimator;

    move-result-object p2

    .line 43
    sget-object v0, Lapp/flux/phone/Motion;->fast:Landroid/view/animation/Interpolator;

    invoke-virtual {p2, v0}, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    .line 44
    const/16 v0, 0x9b

    invoke-virtual {p0, v0}, Lapp/flux/phone/Base;->ms(I)I

    move-result v0

    int-to-long v0, v0

    invoke-virtual {p2, v0, v1}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    .line 45
    nop

    .line 46
    new-instance v0, Lapp/flux/phone/Base$$ExternalSyntheticLambda4;

    invoke-direct {v0, p0, p1}, Lapp/flux/phone/Base$$ExternalSyntheticLambda4;-><init>(Lapp/flux/phone/Base;Landroid/widget/TextView;)V

    .line 45
    invoke-virtual {p2, v0}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    .line 51
    invoke-virtual {p2}, Landroid/animation/ValueAnimator;->start()V

    .line 52
    return-void
.end method
