.class public final Lio/github/ybshayu/ns/ui/RoundaboutPainter;
.super Ljava/lang/Object;
.source "RoundaboutPainter.java"


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 15
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 16
    return-void
.end method

.method public static bitmap(III)Landroid/graphics/Bitmap;
    .locals 16

    .line 20
    move/from16 v0, p1

    sget-object v1, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v0, v0, v1}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v1

    .line 21
    new-instance v2, Landroid/graphics/Canvas;

    invoke-direct {v2, v1}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    .line 22
    new-instance v3, Landroid/graphics/Paint;

    const/4 v4, 0x1

    invoke-direct {v3, v4}, Landroid/graphics/Paint;-><init>(I)V

    .line 23
    move/from16 v5, p2

    invoke-virtual {v3, v5}, Landroid/graphics/Paint;->setColor(I)V

    .line 24
    sget-object v5, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v3, v5}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 25
    int-to-float v0, v0

    const/high16 v5, 0x41e00000    # 28.0f

    mul-float v5, v5, v0

    const/high16 v6, 0x43480000    # 200.0f

    div-float/2addr v5, v6

    invoke-virtual {v3, v5}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 26
    sget-object v5, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    invoke-virtual {v3, v5}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    .line 28
    nop

    .line 29
    div-float/2addr v0, v6

    .line 30
    invoke-virtual {v2, v0, v0}, Landroid/graphics/Canvas;->scale(FF)V

    .line 31
    const/4 v0, 0x0

    invoke-virtual {v2, v0, v0}, Landroid/graphics/Canvas;->translate(FF)V

    .line 33
    new-instance v0, Landroid/graphics/Path;

    invoke-direct {v0}, Landroid/graphics/Path;-><init>()V

    .line 35
    const/4 v0, 0x3

    new-array v5, v0, [[F

    const/4 v6, 0x2

    new-array v7, v6, [F

    fill-array-data v7, :array_0

    const/4 v8, 0x0

    aput-object v7, v5, v8

    new-array v7, v6, [F

    fill-array-data v7, :array_1

    aput-object v7, v5, v4

    new-array v7, v6, [F

    fill-array-data v7, :array_2

    aput-object v7, v5, v6

    .line 36
    const/4 v6, 0x0

    :goto_0
    const/high16 v7, 0x42c80000    # 100.0f

    const/high16 v9, 0x42800000    # 64.0f

    if-ge v6, v0, :cond_2

    aget-object v10, v5, v6

    .line 37
    new-instance v11, Landroid/graphics/Path;

    invoke-direct {v11}, Landroid/graphics/Path;-><init>()V

    .line 38
    aget v12, v10, v8

    aget v10, v10, v4

    .line 39
    const/16 v13, 0x1e

    .line 40
    const/4 v14, 0x0

    :goto_1
    if-gt v14, v13, :cond_1

    .line 41
    sub-float v15, v10, v12

    int-to-float v4, v14

    mul-float v15, v15, v4

    int-to-float v4, v13

    div-float/2addr v15, v4

    add-float/2addr v15, v12

    move-object v4, v1

    float-to-double v0, v15

    invoke-static {v0, v1}, Ljava/lang/Math;->toRadians(D)D

    move-result-wide v0

    .line 42
    move v15, v14

    invoke-static {v0, v1}, Ljava/lang/Math;->cos(D)D

    move-result-wide v13

    double-to-float v13, v13

    mul-float v13, v13, v9

    add-float/2addr v13, v7

    .line 43
    invoke-static {v0, v1}, Ljava/lang/Math;->sin(D)D

    move-result-wide v0

    double-to-float v0, v0

    mul-float v0, v0, v9

    add-float/2addr v0, v7

    .line 44
    if-nez v15, :cond_0

    invoke-virtual {v11, v13, v0}, Landroid/graphics/Path;->moveTo(FF)V

    goto :goto_2

    :cond_0
    invoke-virtual {v11, v13, v0}, Landroid/graphics/Path;->lineTo(FF)V

    .line 40
    :goto_2
    add-int/lit8 v14, v15, 0x1

    move-object v1, v4

    const/4 v0, 0x3

    const/4 v4, 0x1

    const/16 v13, 0x1e

    goto :goto_1

    .line 46
    :cond_1
    move-object v4, v1

    invoke-virtual {v2, v11, v3}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 36
    add-int/lit8 v6, v6, 0x1

    const/4 v0, 0x3

    const/4 v4, 0x1

    goto :goto_0

    .line 49
    :cond_2
    move-object v4, v1

    const/4 v0, 0x3

    new-array v1, v0, [F

    fill-array-data v1, :array_3

    .line 50
    nop

    :goto_3
    if-ge v8, v0, :cond_3

    aget v5, v1, v8

    .line 51
    float-to-double v5, v5

    invoke-static {v5, v6}, Ljava/lang/Math;->toRadians(D)D

    move-result-wide v5

    .line 52
    invoke-static {v5, v6}, Ljava/lang/Math;->cos(D)D

    move-result-wide v10

    double-to-float v10, v10

    mul-float v10, v10, v9

    add-float/2addr v10, v7

    .line 53
    invoke-static {v5, v6}, Ljava/lang/Math;->sin(D)D

    move-result-wide v11

    double-to-float v11, v11

    mul-float v11, v11, v9

    add-float/2addr v11, v7

    .line 54
    invoke-static {v5, v6}, Ljava/lang/Math;->cos(D)D

    move-result-wide v12

    double-to-float v12, v12

    invoke-static {v5, v6}, Ljava/lang/Math;->sin(D)D

    move-result-wide v5

    double-to-float v5, v5

    .line 55
    neg-float v6, v5

    .line 56
    new-instance v13, Landroid/graphics/Path;

    invoke-direct {v13}, Landroid/graphics/Path;-><init>()V

    .line 57
    const/high16 v14, 0x41d00000    # 26.0f

    mul-float v15, v12, v14

    add-float/2addr v15, v10

    mul-float v5, v5, v14

    add-float/2addr v5, v11

    invoke-virtual {v13, v15, v5}, Landroid/graphics/Path;->moveTo(FF)V

    .line 58
    const/high16 v5, 0x41900000    # 18.0f

    mul-float v6, v6, v5

    add-float v14, v10, v6

    mul-float v12, v12, v5

    add-float v5, v11, v12

    invoke-virtual {v13, v14, v5}, Landroid/graphics/Path;->lineTo(FF)V

    .line 59
    sub-float/2addr v10, v6

    sub-float/2addr v11, v12

    invoke-virtual {v13, v10, v11}, Landroid/graphics/Path;->lineTo(FF)V

    .line 60
    invoke-virtual {v13}, Landroid/graphics/Path;->close()V

    .line 61
    sget-object v5, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v3, v5}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 62
    invoke-virtual {v2, v13, v3}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 63
    sget-object v5, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v3, v5}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 50
    add-int/lit8 v8, v8, 0x1

    goto :goto_3

    .line 67
    :cond_3
    sget-object v0, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v3, v0}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 68
    const/high16 v0, 0x43060000    # 134.0f

    invoke-virtual {v3, v0}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 69
    sget-object v0, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    invoke-virtual {v3, v0}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 70
    invoke-virtual {v3}, Landroid/graphics/Paint;->getFontMetrics()Landroid/graphics/Paint$FontMetrics;

    move-result-object v0

    .line 71
    const/high16 v1, 0x42e80000    # 116.0f

    iget v5, v0, Landroid/graphics/Paint$FontMetrics;->descent:F

    iget v0, v0, Landroid/graphics/Paint$FontMetrics;->ascent:F

    add-float/2addr v5, v0

    const/high16 v0, 0x40000000    # 2.0f

    div-float/2addr v5, v0

    sub-float/2addr v1, v5

    .line 72
    invoke-static/range {p0 .. p0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0, v7, v1, v3}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 73
    return-object v4

    :array_0
    .array-data 4
        0x437f0000    # 255.0f
        0x43a50000    # 330.0f
    .end array-data

    :array_1
    .array-data 4
        0x43af0000    # 350.0f
        0x43e88000    # 465.0f
    .end array-data

    :array_2
    .array-data 4
        0x43f00000    # 480.0f
        0x44160000    # 600.0f
    .end array-data

    :array_3
    .array-data 4
        0x43a50000    # 330.0f
        0x42d20000    # 105.0f
        0x43700000    # 240.0f
    .end array-data
.end method
