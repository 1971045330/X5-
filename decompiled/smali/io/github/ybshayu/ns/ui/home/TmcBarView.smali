.class public Lio/github/ybshayu/ns/ui/home/TmcBarView;
.super Landroid/view/View;
.source "TmcBarView.java"


# instance fields
.field private final paint:Landroid/graphics/Paint;

.field private final r:Landroid/graphics/RectF;

.field private ratios:[F

.field private states:[I

.field private tip:Ljava/lang/String;

.field private visible:Z


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    .line 40
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 31
    new-instance p1, Landroid/graphics/Paint;

    const/4 v0, 0x1

    invoke-direct {p1, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lio/github/ybshayu/ns/ui/home/TmcBarView;->paint:Landroid/graphics/Paint;

    .line 32
    new-instance p1, Landroid/graphics/RectF;

    invoke-direct {p1}, Landroid/graphics/RectF;-><init>()V

    iput-object p1, p0, Lio/github/ybshayu/ns/ui/home/TmcBarView;->r:Landroid/graphics/RectF;

    .line 35
    const/4 p1, 0x0

    new-array v0, p1, [I

    iput-object v0, p0, Lio/github/ybshayu/ns/ui/home/TmcBarView;->states:[I

    .line 36
    new-array p1, p1, [F

    iput-object p1, p0, Lio/github/ybshayu/ns/ui/home/TmcBarView;->ratios:[F

    .line 37
    const-string p1, ""

    iput-object p1, p0, Lio/github/ybshayu/ns/ui/home/TmcBarView;->tip:Ljava/lang/String;

    .line 41
    return-void
.end method

.method private static colorFor(I)I
    .locals 1

    .line 97
    const/4 v0, 0x1

    if-eq p0, v0, :cond_3

    const/4 v0, 0x2

    if-eq p0, v0, :cond_2

    const/4 v0, 0x3

    if-eq p0, v0, :cond_1

    const/4 v0, 0x4

    if-eq p0, v0, :cond_0

    .line 102
    const p0, -0x655b4e

    return p0

    .line 101
    :cond_0
    const p0, -0x74e5e6

    return p0

    .line 100
    :cond_1
    const p0, -0xa2a3

    return p0

    .line 99
    :cond_2
    const/16 p0, -0x4ec3

    return p0

    .line 98
    :cond_3
    const p0, -0xcb3885

    return p0
.end method


# virtual methods
.method public hide()V
    .locals 1

    .line 57
    const/4 v0, 0x0

    iput-boolean v0, p0, Lio/github/ybshayu/ns/ui/home/TmcBarView;->visible:Z

    .line 58
    return-void
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 11

    .line 62
    iget-boolean v0, p0, Lio/github/ybshayu/ns/ui/home/TmcBarView;->visible:Z

    if-nez v0, :cond_0

    return-void

    .line 63
    :cond_0
    invoke-virtual {p0}, Lio/github/ybshayu/ns/ui/home/TmcBarView;->getWidth()I

    move-result v0

    int-to-float v0, v0

    invoke-virtual {p0}, Lio/github/ybshayu/ns/ui/home/TmcBarView;->getHeight()I

    move-result v1

    int-to-float v1, v1

    .line 64
    const/4 v2, 0x0

    cmpg-float v3, v0, v2

    if-lez v3, :cond_4

    cmpg-float v3, v1, v2

    if-gtz v3, :cond_1

    goto/16 :goto_1

    .line 67
    :cond_1
    const/high16 v3, 0x41000000    # 8.0f

    const v4, 0x3ecccccd    # 0.4f

    mul-float v4, v4, v1

    invoke-static {v3, v4}, Ljava/lang/Math;->max(FF)F

    move-result v3

    .line 68
    nop

    .line 69
    iget-object v4, p0, Lio/github/ybshayu/ns/ui/home/TmcBarView;->states:[I

    array-length v4, v4

    iget-object v5, p0, Lio/github/ybshayu/ns/ui/home/TmcBarView;->ratios:[F

    array-length v5, v5

    invoke-static {v4, v5}, Ljava/lang/Math;->min(II)I

    move-result v4

    .line 70
    const/4 v5, 0x0

    const/4 v6, 0x0

    :goto_0
    const/high16 v7, 0x40000000    # 2.0f

    if-ge v5, v4, :cond_2

    .line 71
    iget-object v8, p0, Lio/github/ybshayu/ns/ui/home/TmcBarView;->ratios:[F

    aget v8, v8, v5

    mul-float v8, v8, v0

    .line 72
    iget-object v9, p0, Lio/github/ybshayu/ns/ui/home/TmcBarView;->paint:Landroid/graphics/Paint;

    const/4 v10, 0x0

    invoke-virtual {v9, v10}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 73
    iget-object v9, p0, Lio/github/ybshayu/ns/ui/home/TmcBarView;->paint:Landroid/graphics/Paint;

    sget-object v10, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v9, v10}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 74
    iget-object v9, p0, Lio/github/ybshayu/ns/ui/home/TmcBarView;->paint:Landroid/graphics/Paint;

    iget-object v10, p0, Lio/github/ybshayu/ns/ui/home/TmcBarView;->states:[I

    aget v10, v10, v5

    invoke-static {v10}, Lio/github/ybshayu/ns/ui/home/TmcBarView;->colorFor(I)I

    move-result v10

    invoke-virtual {v9, v10}, Landroid/graphics/Paint;->setColor(I)V

    .line 75
    iget-object v9, p0, Lio/github/ybshayu/ns/ui/home/TmcBarView;->paint:Landroid/graphics/Paint;

    const/16 v10, 0xdc

    invoke-virtual {v9, v10}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 76
    iget-object v9, p0, Lio/github/ybshayu/ns/ui/home/TmcBarView;->r:Landroid/graphics/RectF;

    add-float/2addr v8, v6

    sub-float v10, v8, v7

    invoke-virtual {v9, v6, v2, v10, v3}, Landroid/graphics/RectF;->set(FFFF)V

    .line 77
    iget-object v6, p0, Lio/github/ybshayu/ns/ui/home/TmcBarView;->r:Landroid/graphics/RectF;

    div-float v7, v3, v7

    iget-object v9, p0, Lio/github/ybshayu/ns/ui/home/TmcBarView;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, v6, v7, v7, v9}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 78
    nop

    .line 70
    add-int/lit8 v5, v5, 0x1

    move v6, v8

    goto :goto_0

    .line 80
    :cond_2
    iget-object v2, p0, Lio/github/ybshayu/ns/ui/home/TmcBarView;->paint:Landroid/graphics/Paint;

    const/16 v3, 0xff

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 83
    iget-object v2, p0, Lio/github/ybshayu/ns/ui/home/TmcBarView;->tip:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v2

    if-lez v2, :cond_3

    .line 84
    iget-object v2, p0, Lio/github/ybshayu/ns/ui/home/TmcBarView;->paint:Landroid/graphics/Paint;

    sget-object v4, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v2, v4}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 85
    iget-object v2, p0, Lio/github/ybshayu/ns/ui/home/TmcBarView;->paint:Landroid/graphics/Paint;

    sget-object v4, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    invoke-virtual {v2, v4}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 86
    iget-object v2, p0, Lio/github/ybshayu/ns/ui/home/TmcBarView;->paint:Landroid/graphics/Paint;

    sget-object v4, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v2, v4}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 87
    iget-object v2, p0, Lio/github/ybshayu/ns/ui/home/TmcBarView;->paint:Landroid/graphics/Paint;

    const/high16 v4, 0x41300000    # 11.0f

    const v5, 0x3ee147ae    # 0.44f

    mul-float v5, v5, v1

    invoke-static {v4, v5}, Ljava/lang/Math;->max(FF)F

    move-result v4

    invoke-virtual {v2, v4}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 88
    iget-object v2, p0, Lio/github/ybshayu/ns/ui/home/TmcBarView;->paint:Landroid/graphics/Paint;

    const v4, -0xd0a07

    invoke-virtual {v2, v4}, Landroid/graphics/Paint;->setColor(I)V

    .line 89
    iget-object v2, p0, Lio/github/ybshayu/ns/ui/home/TmcBarView;->paint:Landroid/graphics/Paint;

    const/16 v4, 0xb4

    invoke-virtual {v2, v4}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 90
    iget-object v2, p0, Lio/github/ybshayu/ns/ui/home/TmcBarView;->tip:Ljava/lang/String;

    div-float/2addr v0, v7

    const v4, 0x3f75c28f    # 0.96f

    mul-float v1, v1, v4

    iget-object v4, p0, Lio/github/ybshayu/ns/ui/home/TmcBarView;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, v2, v0, v1, v4}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 91
    iget-object p1, p0, Lio/github/ybshayu/ns/ui/home/TmcBarView;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, v3}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 93
    :cond_3
    return-void

    .line 64
    :cond_4
    :goto_1
    return-void
.end method

.method public setSegments([I[FLjava/lang/String;)V
    .locals 5

    .line 45
    const/4 v0, 0x0

    if-nez p1, :cond_0

    new-array p1, v0, [I

    goto :goto_0

    :cond_0
    invoke-virtual {p1}, [I->clone()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [I

    :goto_0
    iput-object p1, p0, Lio/github/ybshayu/ns/ui/home/TmcBarView;->states:[I

    .line 46
    if-nez p2, :cond_1

    new-array p1, v0, [F

    goto :goto_1

    :cond_1
    invoke-virtual {p2}, [F->clone()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [F

    .line 47
    :goto_1
    const/4 p2, 0x0

    .line 48
    array-length v1, p1

    const/4 v2, 0x0

    :goto_2
    const v3, 0x3c23d70a    # 0.01f

    if-ge v2, v1, :cond_2

    aget v4, p1, v2

    invoke-static {v3, v4}, Ljava/lang/Math;->max(FF)F

    move-result v3

    add-float/2addr p2, v3

    add-int/lit8 v2, v2, 0x1

    goto :goto_2

    .line 49
    :cond_2
    array-length v1, p1

    new-array v1, v1, [F

    iput-object v1, p0, Lio/github/ybshayu/ns/ui/home/TmcBarView;->ratios:[F

    .line 50
    const/4 v1, 0x0

    :goto_3
    array-length v2, p1

    if-ge v1, v2, :cond_3

    iget-object v2, p0, Lio/github/ybshayu/ns/ui/home/TmcBarView;->ratios:[F

    aget v4, p1, v1

    invoke-static {v3, v4}, Ljava/lang/Math;->max(FF)F

    move-result v4

    div-float/2addr v4, p2

    aput v4, v2, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_3

    .line 51
    :cond_3
    if-nez p3, :cond_4

    const-string p3, ""

    :cond_4
    iput-object p3, p0, Lio/github/ybshayu/ns/ui/home/TmcBarView;->tip:Ljava/lang/String;

    .line 52
    iget-object p1, p0, Lio/github/ybshayu/ns/ui/home/TmcBarView;->states:[I

    array-length p1, p1

    if-lez p1, :cond_5

    const/4 v0, 0x1

    :cond_5
    iput-boolean v0, p0, Lio/github/ybshayu/ns/ui/home/TmcBarView;->visible:Z

    .line 53
    invoke-virtual {p0}, Lio/github/ybshayu/ns/ui/home/TmcBarView;->invalidate()V

    .line 54
    return-void
.end method
