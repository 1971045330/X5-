.class final Lio/github/ybshayu/ns/ui/LanePainter$G;
.super Ljava/lang/Object;
.source "LanePainter.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lio/github/ybshayu/ns/ui/LanePainter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "G"
.end annotation


# instance fields
.field private final cv:Landroid/graphics/Canvas;

.field private final ox:F

.field private final oy:F

.field private final paint:Landroid/graphics/Paint;

.field private final sc:F


# direct methods
.method constructor <init>(Landroid/graphics/Canvas;Landroid/graphics/Paint;FFFF)V
    .locals 2

    .line 619
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 620
    iput-object p1, p0, Lio/github/ybshayu/ns/ui/LanePainter$G;->cv:Landroid/graphics/Canvas;

    .line 621
    iput-object p2, p0, Lio/github/ybshayu/ns/ui/LanePainter$G;->paint:Landroid/graphics/Paint;

    .line 623
    const/high16 p1, 0x42200000    # 40.0f

    div-float p2, p5, p1

    const/high16 v0, 0x425c0000    # 55.0f

    div-float v1, p6, v0

    invoke-static {p2, v1}, Ljava/lang/Math;->min(FF)F

    move-result p2

    .line 624
    iput p2, p0, Lio/github/ybshayu/ns/ui/LanePainter$G;->sc:F

    .line 625
    mul-float p1, p1, p2

    sub-float/2addr p5, p1

    const/high16 p1, 0x40000000    # 2.0f

    div-float/2addr p5, p1

    add-float/2addr p3, p5

    iput p3, p0, Lio/github/ybshayu/ns/ui/LanePainter$G;->ox:F

    .line 626
    mul-float p2, p2, v0

    sub-float/2addr p6, p2

    div-float/2addr p6, p1

    add-float/2addr p4, p6

    iput p4, p0, Lio/github/ybshayu/ns/ui/LanePainter$G;->oy:F

    .line 627
    return-void
.end method

.method private L(F)F
    .locals 1

    .line 631
    iget v0, p0, Lio/github/ybshayu/ns/ui/LanePainter$G;->sc:F

    mul-float p1, p1, v0

    return p1
.end method

.method private X(F)F
    .locals 2

    .line 629
    iget v0, p0, Lio/github/ybshayu/ns/ui/LanePainter$G;->ox:F

    iget v1, p0, Lio/github/ybshayu/ns/ui/LanePainter$G;->sc:F

    mul-float p1, p1, v1

    add-float/2addr v0, p1

    return v0
.end method

.method private Y(F)F
    .locals 2

    .line 630
    iget v0, p0, Lio/github/ybshayu/ns/ui/LanePainter$G;->oy:F

    iget v1, p0, Lio/github/ybshayu/ns/ui/LanePainter$G;->sc:F

    mul-float p1, p1, v1

    add-float/2addr v0, p1

    return v0
.end method


# virtual methods
.method fillOval(FFFF)V
    .locals 1

    .line 676
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {p0, p1}, Lio/github/ybshayu/ns/ui/LanePainter$G;->X(F)F

    move-result p1

    invoke-direct {p0, p2}, Lio/github/ybshayu/ns/ui/LanePainter$G;->Y(F)F

    move-result p2

    invoke-direct {p0, p3}, Lio/github/ybshayu/ns/ui/LanePainter$G;->X(F)F

    move-result p3

    invoke-direct {p0, p4}, Lio/github/ybshayu/ns/ui/LanePainter$G;->Y(F)F

    move-result p4

    invoke-direct {v0, p1, p2, p3, p4}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 677
    iget-object p1, p0, Lio/github/ybshayu/ns/ui/LanePainter$G;->cv:Landroid/graphics/Canvas;

    iget-object p2, p0, Lio/github/ybshayu/ns/ui/LanePainter$G;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, p2}, Landroid/graphics/Canvas;->drawOval(Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 678
    return-void
.end method

.method fillPoly([F)V
    .locals 5

    .line 668
    new-instance v0, Landroid/graphics/Path;

    invoke-direct {v0}, Landroid/graphics/Path;-><init>()V

    .line 669
    const/4 v1, 0x0

    aget v1, p1, v1

    invoke-direct {p0, v1}, Lio/github/ybshayu/ns/ui/LanePainter$G;->X(F)F

    move-result v1

    const/4 v2, 0x1

    aget v3, p1, v2

    invoke-direct {p0, v3}, Lio/github/ybshayu/ns/ui/LanePainter$G;->Y(F)F

    move-result v3

    invoke-virtual {v0, v1, v3}, Landroid/graphics/Path;->moveTo(FF)V

    .line 670
    const/4 v1, 0x1

    :goto_0
    array-length v3, p1

    div-int/lit8 v3, v3, 0x2

    if-ge v1, v3, :cond_0

    mul-int/lit8 v3, v1, 0x2

    aget v4, p1, v3

    invoke-direct {p0, v4}, Lio/github/ybshayu/ns/ui/LanePainter$G;->X(F)F

    move-result v4

    add-int/2addr v3, v2

    aget v3, p1, v3

    invoke-direct {p0, v3}, Lio/github/ybshayu/ns/ui/LanePainter$G;->Y(F)F

    move-result v3

    invoke-virtual {v0, v4, v3}, Landroid/graphics/Path;->lineTo(FF)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 671
    :cond_0
    invoke-virtual {v0}, Landroid/graphics/Path;->close()V

    .line 672
    iget-object p1, p0, Lio/github/ybshayu/ns/ui/LanePainter$G;->cv:Landroid/graphics/Canvas;

    iget-object v1, p0, Lio/github/ybshayu/ns/ui/LanePainter$G;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 673
    return-void
.end method

.method fillRoundRect(FFFFF)V
    .locals 1

    .line 681
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {p0, p1}, Lio/github/ybshayu/ns/ui/LanePainter$G;->X(F)F

    move-result p1

    invoke-direct {p0, p2}, Lio/github/ybshayu/ns/ui/LanePainter$G;->Y(F)F

    move-result p2

    invoke-direct {p0, p3}, Lio/github/ybshayu/ns/ui/LanePainter$G;->X(F)F

    move-result p3

    invoke-direct {p0, p4}, Lio/github/ybshayu/ns/ui/LanePainter$G;->Y(F)F

    move-result p4

    invoke-direct {v0, p1, p2, p3, p4}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 682
    iget-object p1, p0, Lio/github/ybshayu/ns/ui/LanePainter$G;->cv:Landroid/graphics/Canvas;

    invoke-direct {p0, p5}, Lio/github/ybshayu/ns/ui/LanePainter$G;->L(F)F

    move-result p2

    invoke-direct {p0, p5}, Lio/github/ybshayu/ns/ui/LanePainter$G;->L(F)F

    move-result p3

    iget-object p4, p0, Lio/github/ybshayu/ns/ui/LanePainter$G;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, p2, p3, p4}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 683
    return-void
.end method

.method strokePoly([FFF)V
    .locals 16

    .line 635
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    new-instance v2, Landroid/graphics/Path;

    invoke-direct {v2}, Landroid/graphics/Path;-><init>()V

    .line 636
    array-length v3, v1

    const/4 v4, 0x2

    div-int/2addr v3, v4

    .line 637
    const/4 v5, 0x0

    const/4 v6, 0x1

    if-ne v3, v4, :cond_0

    .line 638
    aget v3, v1, v5

    invoke-direct {v0, v3}, Lio/github/ybshayu/ns/ui/LanePainter$G;->X(F)F

    move-result v3

    aget v5, v1, v6

    invoke-direct {v0, v5}, Lio/github/ybshayu/ns/ui/LanePainter$G;->Y(F)F

    move-result v5

    invoke-virtual {v2, v3, v5}, Landroid/graphics/Path;->moveTo(FF)V

    .line 639
    aget v3, v1, v4

    invoke-direct {v0, v3}, Lio/github/ybshayu/ns/ui/LanePainter$G;->X(F)F

    move-result v3

    const/4 v4, 0x3

    aget v1, v1, v4

    invoke-direct {v0, v1}, Lio/github/ybshayu/ns/ui/LanePainter$G;->Y(F)F

    move-result v1

    invoke-virtual {v2, v3, v1}, Landroid/graphics/Path;->lineTo(FF)V

    goto/16 :goto_3

    .line 641
    :cond_0
    new-array v7, v4, [I

    aput v4, v7, v6

    aput v3, v7, v5

    const-class v4, F

    invoke-static {v4, v7}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, [[F

    .line 642
    const/4 v7, 0x0

    :goto_0
    if-ge v7, v3, :cond_1

    aget-object v8, v4, v7

    mul-int/lit8 v9, v7, 0x2

    aget v10, v1, v9

    invoke-direct {v0, v10}, Lio/github/ybshayu/ns/ui/LanePainter$G;->X(F)F

    move-result v10

    aput v10, v8, v5

    aget-object v8, v4, v7

    add-int/2addr v9, v6

    aget v9, v1, v9

    invoke-direct {v0, v9}, Lio/github/ybshayu/ns/ui/LanePainter$G;->Y(F)F

    move-result v9

    aput v9, v8, v6

    add-int/lit8 v7, v7, 0x1

    goto :goto_0

    .line 643
    :cond_1
    aget-object v1, v4, v5

    aget v1, v1, v5

    aget-object v7, v4, v5

    aget v7, v7, v6

    invoke-virtual {v2, v1, v7}, Landroid/graphics/Path;->moveTo(FF)V

    .line 644
    const/4 v1, 0x1

    :goto_1
    add-int/lit8 v7, v3, -0x1

    if-ge v1, v7, :cond_4

    .line 645
    add-int/lit8 v7, v1, -0x1

    aget-object v7, v4, v7

    aget-object v8, v4, v1

    add-int/lit8 v1, v1, 0x1

    aget-object v9, v4, v1

    .line 646
    aget v10, v8, v5

    aget v11, v7, v5

    sub-float/2addr v10, v11

    aget v11, v8, v6

    aget v7, v7, v6

    sub-float/2addr v11, v7

    .line 647
    aget v7, v9, v5

    aget v12, v8, v5

    sub-float/2addr v7, v12

    aget v9, v9, v6

    aget v12, v8, v6

    sub-float/2addr v9, v12

    .line 648
    float-to-double v12, v10

    float-to-double v14, v11

    invoke-static {v12, v13, v14, v15}, Ljava/lang/Math;->hypot(DD)D

    move-result-wide v12

    double-to-float v12, v12

    float-to-double v13, v7

    float-to-double v5, v9

    invoke-static {v13, v14, v5, v6}, Ljava/lang/Math;->hypot(DD)D

    move-result-wide v5

    double-to-float v5, v5

    .line 649
    iget v6, v0, Lio/github/ybshayu/ns/ui/LanePainter$G;->sc:F

    mul-float v6, v6, p3

    const v13, 0x400ccccd    # 2.2f

    div-float v14, v12, v13

    div-float v13, v5, v13

    invoke-static {v14, v13}, Ljava/lang/Math;->min(FF)F

    move-result v13

    invoke-static {v6, v13}, Ljava/lang/Math;->min(FF)F

    move-result v6

    .line 650
    const v13, 0x3a83126f    # 0.001f

    cmpg-float v14, v12, v13

    if-ltz v14, :cond_3

    cmpg-float v13, v5, v13

    if-gez v13, :cond_2

    const/4 v5, 0x0

    const/4 v10, 0x1

    goto :goto_2

    .line 651
    :cond_2
    div-float/2addr v10, v12

    div-float/2addr v11, v12

    div-float/2addr v7, v5

    div-float/2addr v9, v5

    .line 652
    const/4 v5, 0x0

    aget v12, v8, v5

    mul-float v10, v10, v6

    sub-float/2addr v12, v10

    const/4 v10, 0x1

    aget v13, v8, v10

    mul-float v11, v11, v6

    sub-float/2addr v13, v11

    .line 653
    aget v11, v8, v5

    mul-float v7, v7, v6

    add-float/2addr v11, v7

    aget v7, v8, v10

    mul-float v9, v9, v6

    add-float/2addr v7, v9

    .line 654
    invoke-virtual {v2, v12, v13}, Landroid/graphics/Path;->lineTo(FF)V

    .line 655
    aget v6, v8, v5

    aget v8, v8, v10

    invoke-virtual {v2, v6, v8, v11, v7}, Landroid/graphics/Path;->quadTo(FFFF)V

    goto :goto_2

    .line 650
    :cond_3
    const/4 v5, 0x0

    const/4 v10, 0x1

    .line 644
    :goto_2
    const/4 v6, 0x1

    goto :goto_1

    .line 657
    :cond_4
    const/4 v10, 0x1

    aget-object v1, v4, v7

    aget v1, v1, v5

    aget-object v3, v4, v7

    aget v3, v3, v10

    invoke-virtual {v2, v1, v3}, Landroid/graphics/Path;->lineTo(FF)V

    .line 659
    :goto_3
    iget-object v1, v0, Lio/github/ybshayu/ns/ui/LanePainter$G;->paint:Landroid/graphics/Paint;

    sget-object v3, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v1, v3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 660
    iget-object v1, v0, Lio/github/ybshayu/ns/ui/LanePainter$G;->paint:Landroid/graphics/Paint;

    move/from16 v3, p2

    invoke-direct {v0, v3}, Lio/github/ybshayu/ns/ui/LanePainter$G;->L(F)F

    move-result v3

    invoke-virtual {v1, v3}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 661
    iget-object v1, v0, Lio/github/ybshayu/ns/ui/LanePainter$G;->paint:Landroid/graphics/Paint;

    sget-object v3, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    invoke-virtual {v1, v3}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    .line 662
    iget-object v1, v0, Lio/github/ybshayu/ns/ui/LanePainter$G;->paint:Landroid/graphics/Paint;

    sget-object v3, Landroid/graphics/Paint$Join;->ROUND:Landroid/graphics/Paint$Join;

    invoke-virtual {v1, v3}, Landroid/graphics/Paint;->setStrokeJoin(Landroid/graphics/Paint$Join;)V

    .line 663
    iget-object v1, v0, Lio/github/ybshayu/ns/ui/LanePainter$G;->cv:Landroid/graphics/Canvas;

    iget-object v3, v0, Lio/github/ybshayu/ns/ui/LanePainter$G;->paint:Landroid/graphics/Paint;

    invoke-virtual {v1, v2, v3}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 664
    iget-object v1, v0, Lio/github/ybshayu/ns/ui/LanePainter$G;->paint:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 665
    return-void
.end method

.method text(Ljava/lang/String;FFF)V
    .locals 2

    .line 686
    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    .line 687
    iget-object v1, p0, Lio/github/ybshayu/ns/ui/LanePainter$G;->paint:Landroid/graphics/Paint;

    invoke-virtual {v1}, Landroid/graphics/Paint;->getColor()I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 688
    invoke-direct {p0, p4}, Lio/github/ybshayu/ns/ui/LanePainter$G;->L(F)F

    move-result p4

    invoke-virtual {v0, p4}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 689
    sget-object p4, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    invoke-virtual {v0, p4}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 690
    sget-object p4, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v0, p4}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 691
    invoke-direct {p0, p3}, Lio/github/ybshayu/ns/ui/LanePainter$G;->Y(F)F

    move-result p3

    invoke-virtual {v0}, Landroid/graphics/Paint;->descent()F

    move-result p4

    invoke-virtual {v0}, Landroid/graphics/Paint;->ascent()F

    move-result v1

    add-float/2addr p4, v1

    const/high16 v1, 0x40000000    # 2.0f

    div-float/2addr p4, v1

    sub-float/2addr p3, p4

    .line 692
    iget-object p4, p0, Lio/github/ybshayu/ns/ui/LanePainter$G;->cv:Landroid/graphics/Canvas;

    invoke-direct {p0, p2}, Lio/github/ybshayu/ns/ui/LanePainter$G;->X(F)F

    move-result p2

    invoke-virtual {p4, p1, p2, p3, v0}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 693
    return-void
.end method
