.class public Lio/github/ybshayu/ns/ui/minim/MinimCarView;
.super Landroid/view/View;
.source "MinimCarView.java"


# static fields
.field private static final CAR_H_FRAC:F = 0.61333334f

.field private static final CAR_W_FRAC:F = 0.41333333f

.field private static final FALLBACK_H_OVER_W:F = 1.4444444f


# instance fields
.field private final bbox:Landroid/graphics/Rect;

.field private final car:Landroid/graphics/Bitmap;

.field private final dst:Landroid/graphics/RectF;

.field private final paint:Landroid/graphics/Paint;

.field private final src:Landroid/graphics/Rect;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    .line 48
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 42
    new-instance p1, Landroid/graphics/Rect;

    invoke-direct {p1}, Landroid/graphics/Rect;-><init>()V

    iput-object p1, p0, Lio/github/ybshayu/ns/ui/minim/MinimCarView;->bbox:Landroid/graphics/Rect;

    .line 43
    new-instance p1, Landroid/graphics/Paint;

    const/4 v0, 0x3

    invoke-direct {p1, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lio/github/ybshayu/ns/ui/minim/MinimCarView;->paint:Landroid/graphics/Paint;

    .line 44
    new-instance p1, Landroid/graphics/Rect;

    invoke-direct {p1}, Landroid/graphics/Rect;-><init>()V

    iput-object p1, p0, Lio/github/ybshayu/ns/ui/minim/MinimCarView;->src:Landroid/graphics/Rect;

    .line 45
    new-instance p1, Landroid/graphics/RectF;

    invoke-direct {p1}, Landroid/graphics/RectF;-><init>()V

    iput-object p1, p0, Lio/github/ybshayu/ns/ui/minim/MinimCarView;->dst:Landroid/graphics/RectF;

    .line 49
    invoke-virtual {p0}, Lio/github/ybshayu/ns/ui/minim/MinimCarView;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    .line 50
    invoke-static {}, Lio/github/ybshayu/ns/ui/minim/MinimSkin;->night()Z

    move-result v0

    if-eqz v0, :cond_0

    const v0, 0x7f010073

    goto :goto_0

    :cond_0
    const v0, 0x7f010072

    .line 49
    :goto_0
    invoke-static {p1, v0}, Landroid/graphics/BitmapFactory;->decodeResource(Landroid/content/res/Resources;I)Landroid/graphics/Bitmap;

    move-result-object p1

    iput-object p1, p0, Lio/github/ybshayu/ns/ui/minim/MinimCarView;->car:Landroid/graphics/Bitmap;

    .line 51
    invoke-direct {p0}, Lio/github/ybshayu/ns/ui/minim/MinimCarView;->scanBbox()V

    .line 52
    return-void
.end method

.method private scanBbox()V
    .locals 13

    .line 56
    iget-object v0, p0, Lio/github/ybshayu/ns/ui/minim/MinimCarView;->car:Landroid/graphics/Bitmap;

    if-nez v0, :cond_0

    return-void

    .line 57
    :cond_0
    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v0

    iget-object v1, p0, Lio/github/ybshayu/ns/ui/minim/MinimCarView;->car:Landroid/graphics/Bitmap;

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v9

    .line 58
    mul-int v1, v0, v9

    new-array v10, v1, [I

    .line 59
    iget-object v1, p0, Lio/github/ybshayu/ns/ui/minim/MinimCarView;->car:Landroid/graphics/Bitmap;

    const/4 v3, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    move-object v2, v10

    move v4, v0

    move v7, v0

    move v8, v9

    invoke-virtual/range {v1 .. v8}, Landroid/graphics/Bitmap;->getPixels([IIIIIII)V

    .line 60
    nop

    .line 61
    const/4 v1, 0x0

    const/4 v2, -0x1

    move v5, v0

    move v6, v9

    const/4 v3, -0x1

    const/4 v4, 0x0

    :goto_0
    if-ge v4, v9, :cond_6

    .line 62
    mul-int v7, v4, v0

    .line 63
    const/4 v8, 0x0

    :goto_1
    if-ge v8, v0, :cond_5

    .line 64
    add-int v11, v7, v8

    aget v11, v10, v11

    ushr-int/lit8 v11, v11, 0x18

    const/16 v12, 0x8

    if-le v11, v12, :cond_4

    .line 65
    if-ge v8, v5, :cond_1

    move v5, v8

    .line 66
    :cond_1
    if-le v8, v2, :cond_2

    move v2, v8

    .line 67
    :cond_2
    if-ge v4, v6, :cond_3

    move v6, v4

    .line 68
    :cond_3
    if-le v4, v3, :cond_4

    move v3, v4

    .line 63
    :cond_4
    add-int/lit8 v8, v8, 0x1

    goto :goto_1

    .line 61
    :cond_5
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 72
    :cond_6
    if-lt v2, v5, :cond_8

    if-ge v3, v6, :cond_7

    goto :goto_2

    .line 73
    :cond_7
    iget-object v0, p0, Lio/github/ybshayu/ns/ui/minim/MinimCarView;->bbox:Landroid/graphics/Rect;

    add-int/lit8 v2, v2, 0x1

    add-int/lit8 v3, v3, 0x1

    invoke-virtual {v0, v5, v6, v2, v3}, Landroid/graphics/Rect;->set(IIII)V

    .line 74
    return-void

    .line 72
    :cond_8
    :goto_2
    return-void
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 8

    .line 78
    invoke-virtual {p0}, Lio/github/ybshayu/ns/ui/minim/MinimCarView;->getWidth()I

    move-result v0

    int-to-float v0, v0

    invoke-virtual {p0}, Lio/github/ybshayu/ns/ui/minim/MinimCarView;->getHeight()I

    move-result v1

    int-to-float v1, v1

    .line 79
    const/high16 v2, 0x41200000    # 10.0f

    cmpg-float v3, v0, v2

    if-ltz v3, :cond_3

    cmpg-float v2, v1, v2

    if-ltz v2, :cond_3

    iget-object v2, p0, Lio/github/ybshayu/ns/ui/minim/MinimCarView;->car:Landroid/graphics/Bitmap;

    if-nez v2, :cond_0

    goto/16 :goto_2

    .line 83
    :cond_0
    iget-object v2, p0, Lio/github/ybshayu/ns/ui/minim/MinimCarView;->bbox:Landroid/graphics/Rect;

    invoke-virtual {v2}, Landroid/graphics/Rect;->width()I

    move-result v2

    if-lez v2, :cond_1

    iget-object v2, p0, Lio/github/ybshayu/ns/ui/minim/MinimCarView;->bbox:Landroid/graphics/Rect;

    invoke-virtual {v2}, Landroid/graphics/Rect;->height()I

    move-result v2

    if-lez v2, :cond_1

    .line 84
    iget-object v2, p0, Lio/github/ybshayu/ns/ui/minim/MinimCarView;->bbox:Landroid/graphics/Rect;

    invoke-virtual {v2}, Landroid/graphics/Rect;->height()I

    move-result v2

    int-to-float v2, v2

    iget-object v3, p0, Lio/github/ybshayu/ns/ui/minim/MinimCarView;->bbox:Landroid/graphics/Rect;

    invoke-virtual {v3}, Landroid/graphics/Rect;->width()I

    move-result v3

    int-to-float v3, v3

    div-float/2addr v2, v3

    goto :goto_0

    :cond_1
    const v2, 0x3fb8e38e

    .line 85
    :goto_0
    const v3, 0x3ed3a06d

    mul-float v3, v3, v0

    const v4, 0x3f1d036a

    mul-float v4, v4, v1

    div-float/2addr v4, v2

    invoke-static {v3, v4}, Ljava/lang/Math;->min(FF)F

    move-result v3

    .line 86
    mul-float v2, v2, v3

    .line 88
    iget-object v4, p0, Lio/github/ybshayu/ns/ui/minim/MinimCarView;->bbox:Landroid/graphics/Rect;

    invoke-virtual {v4}, Landroid/graphics/Rect;->width()I

    move-result v4

    if-lez v4, :cond_2

    iget-object v4, p0, Lio/github/ybshayu/ns/ui/minim/MinimCarView;->bbox:Landroid/graphics/Rect;

    invoke-virtual {v4}, Landroid/graphics/Rect;->height()I

    move-result v4

    if-lez v4, :cond_2

    .line 89
    iget-object v4, p0, Lio/github/ybshayu/ns/ui/minim/MinimCarView;->src:Landroid/graphics/Rect;

    iget-object v5, p0, Lio/github/ybshayu/ns/ui/minim/MinimCarView;->bbox:Landroid/graphics/Rect;

    invoke-virtual {v4, v5}, Landroid/graphics/Rect;->set(Landroid/graphics/Rect;)V

    goto :goto_1

    .line 91
    :cond_2
    iget-object v4, p0, Lio/github/ybshayu/ns/ui/minim/MinimCarView;->src:Landroid/graphics/Rect;

    iget-object v5, p0, Lio/github/ybshayu/ns/ui/minim/MinimCarView;->car:Landroid/graphics/Bitmap;

    invoke-virtual {v5}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v5

    iget-object v6, p0, Lio/github/ybshayu/ns/ui/minim/MinimCarView;->car:Landroid/graphics/Bitmap;

    invoke-virtual {v6}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v6

    const/4 v7, 0x0

    invoke-virtual {v4, v7, v7, v5, v6}, Landroid/graphics/Rect;->set(IIII)V

    .line 94
    :goto_1
    iget-object v4, p0, Lio/github/ybshayu/ns/ui/minim/MinimCarView;->dst:Landroid/graphics/RectF;

    sub-float v5, v0, v3

    const/high16 v6, 0x40000000    # 2.0f

    div-float/2addr v5, v6

    sub-float v2, v1, v2

    add-float/2addr v0, v3

    div-float/2addr v0, v6

    invoke-virtual {v4, v5, v2, v0, v1}, Landroid/graphics/RectF;->set(FFFF)V

    .line 95
    iget-object v0, p0, Lio/github/ybshayu/ns/ui/minim/MinimCarView;->car:Landroid/graphics/Bitmap;

    iget-object v1, p0, Lio/github/ybshayu/ns/ui/minim/MinimCarView;->src:Landroid/graphics/Rect;

    iget-object v2, p0, Lio/github/ybshayu/ns/ui/minim/MinimCarView;->dst:Landroid/graphics/RectF;

    iget-object v3, p0, Lio/github/ybshayu/ns/ui/minim/MinimCarView;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1, v2, v3}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 96
    return-void

    .line 79
    :cond_3
    :goto_2
    return-void
.end method
