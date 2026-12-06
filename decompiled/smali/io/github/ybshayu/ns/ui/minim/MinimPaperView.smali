.class public Lio/github/ybshayu/ns/ui/minim/MinimPaperView;
.super Landroid/view/View;
.source "MinimPaperView.java"


# static fields
.field private static final SKY_DAY:I = -0x4b4032

.field private static final SKY_NIGHT:I = -0xebe0cd


# instance fields
.field private final p:Landroid/graphics/Paint;

.field private final path:Landroid/graphics/Path;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    .line 44
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 26
    new-instance p1, Landroid/graphics/Paint;

    const/4 v0, 0x1

    invoke-direct {p1, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lio/github/ybshayu/ns/ui/minim/MinimPaperView;->p:Landroid/graphics/Paint;

    .line 27
    new-instance p1, Landroid/graphics/Path;

    invoke-direct {p1}, Landroid/graphics/Path;-><init>()V

    iput-object p1, p0, Lio/github/ybshayu/ns/ui/minim/MinimPaperView;->path:Landroid/graphics/Path;

    .line 45
    return-void
.end method

.method private drawDay(Landroid/graphics/Canvas;II)V
    .locals 6

    .line 63
    const v0, -0x4b4032

    invoke-virtual {p1, v0}, Landroid/graphics/Canvas;->drawColor(I)V

    .line 66
    iget-object v0, p0, Lio/github/ybshayu/ns/ui/minim/MinimPaperView;->p:Landroid/graphics/Paint;

    const v1, 0x73fff6df

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 67
    int-to-float p2, p2

    const v0, 0x3f4c0831    # 0.797f

    mul-float v0, v0, p2

    int-to-float p3, p3

    const v1, 0x3e2b020c    # 0.167f

    mul-float v1, v1, p3

    const v2, 0x3daa9931    # 0.0833f

    mul-float v2, v2, p3

    iget-object v3, p0, Lio/github/ybshayu/ns/ui/minim/MinimPaperView;->p:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1, v2, v3}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 70
    iget-object v0, p0, Lio/github/ybshayu/ns/ui/minim/MinimPaperView;->p:Landroid/graphics/Paint;

    const v1, 0x2e96a6ba

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 71
    iget-object v0, p0, Lio/github/ybshayu/ns/ui/minim/MinimPaperView;->path:Landroid/graphics/Path;

    invoke-virtual {v0}, Landroid/graphics/Path;->reset()V

    .line 72
    iget-object v0, p0, Lio/github/ybshayu/ns/ui/minim/MinimPaperView;->path:Landroid/graphics/Path;

    const v1, 0x3f272b02    # 0.653f

    mul-float v1, v1, p3

    const/4 v2, 0x0

    invoke-virtual {v0, v2, v1}, Landroid/graphics/Path;->moveTo(FF)V

    .line 73
    iget-object v0, p0, Lio/github/ybshayu/ns/ui/minim/MinimPaperView;->path:Landroid/graphics/Path;

    const v1, 0x3e4fdf3b    # 0.203f

    mul-float v1, v1, p2

    const v3, 0x3f0e5604    # 0.556f

    mul-float v3, v3, p3

    const v4, 0x3ecfdf3b    # 0.406f

    mul-float v4, v4, p2

    const v5, 0x3f1f3b64    # 0.622f

    mul-float v5, v5, p3

    invoke-virtual {v0, v1, v3, v4, v5}, Landroid/graphics/Path;->quadTo(FFFF)V

    .line 74
    iget-object v0, p0, Lio/github/ybshayu/ns/ui/minim/MinimPaperView;->path:Landroid/graphics/Path;

    const v1, 0x3f1be76d    # 0.609f

    mul-float v1, v1, p2

    const v3, 0x3f3020c5    # 0.688f

    mul-float v3, v3, p3

    const v4, 0x3f18d4fe    # 0.597f

    mul-float v4, v4, p3

    invoke-virtual {v0, v1, v3, p2, v4}, Landroid/graphics/Path;->quadTo(FFFF)V

    .line 75
    iget-object v0, p0, Lio/github/ybshayu/ns/ui/minim/MinimPaperView;->path:Landroid/graphics/Path;

    invoke-virtual {v0, p2, p3}, Landroid/graphics/Path;->lineTo(FF)V

    .line 76
    iget-object v0, p0, Lio/github/ybshayu/ns/ui/minim/MinimPaperView;->path:Landroid/graphics/Path;

    invoke-virtual {v0, v2, p3}, Landroid/graphics/Path;->lineTo(FF)V

    .line 77
    iget-object v0, p0, Lio/github/ybshayu/ns/ui/minim/MinimPaperView;->path:Landroid/graphics/Path;

    invoke-virtual {v0}, Landroid/graphics/Path;->close()V

    .line 78
    iget-object v0, p0, Lio/github/ybshayu/ns/ui/minim/MinimPaperView;->path:Landroid/graphics/Path;

    iget-object v1, p0, Lio/github/ybshayu/ns/ui/minim/MinimPaperView;->p:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 81
    iget-object v0, p0, Lio/github/ybshayu/ns/ui/minim/MinimPaperView;->p:Landroid/graphics/Paint;

    const v1, 0x1f7896be

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 82
    iget-object v0, p0, Lio/github/ybshayu/ns/ui/minim/MinimPaperView;->path:Landroid/graphics/Path;

    invoke-virtual {v0}, Landroid/graphics/Path;->reset()V

    .line 83
    iget-object v0, p0, Lio/github/ybshayu/ns/ui/minim/MinimPaperView;->path:Landroid/graphics/Path;

    const v1, 0x3f472b02    # 0.778f

    mul-float v1, v1, p3

    invoke-virtual {v0, v2, v1}, Landroid/graphics/Path;->moveTo(FF)V

    .line 84
    iget-object v0, p0, Lio/github/ybshayu/ns/ui/minim/MinimPaperView;->path:Landroid/graphics/Path;

    const v1, 0x3e981062    # 0.297f

    mul-float v1, v1, p2

    const v3, 0x3f2e5604    # 0.681f

    mul-float v3, v3, p3

    const v4, 0x3f181062    # 0.594f

    mul-float v4, v4, p2

    const v5, 0x3f41cac1    # 0.757f

    mul-float v5, v5, p3

    invoke-virtual {v0, v1, v3, v4, v5}, Landroid/graphics/Path;->quadTo(FFFF)V

    .line 85
    iget-object v0, p0, Lio/github/ybshayu/ns/ui/minim/MinimPaperView;->path:Landroid/graphics/Path;

    const v1, 0x3f641893    # 0.891f

    mul-float v1, v1, p2

    const v3, 0x3f553f7d    # 0.833f

    mul-float v3, v3, p3

    const v4, 0x3f38d4fe    # 0.722f

    mul-float v4, v4, p3

    invoke-virtual {v0, v1, v3, p2, v4}, Landroid/graphics/Path;->quadTo(FFFF)V

    .line 86
    iget-object v0, p0, Lio/github/ybshayu/ns/ui/minim/MinimPaperView;->path:Landroid/graphics/Path;

    invoke-virtual {v0, p2, p3}, Landroid/graphics/Path;->lineTo(FF)V

    .line 87
    iget-object p2, p0, Lio/github/ybshayu/ns/ui/minim/MinimPaperView;->path:Landroid/graphics/Path;

    invoke-virtual {p2, v2, p3}, Landroid/graphics/Path;->lineTo(FF)V

    .line 88
    iget-object p2, p0, Lio/github/ybshayu/ns/ui/minim/MinimPaperView;->path:Landroid/graphics/Path;

    invoke-virtual {p2}, Landroid/graphics/Path;->close()V

    .line 89
    iget-object p2, p0, Lio/github/ybshayu/ns/ui/minim/MinimPaperView;->path:Landroid/graphics/Path;

    iget-object p3, p0, Lio/github/ybshayu/ns/ui/minim/MinimPaperView;->p:Landroid/graphics/Paint;

    invoke-virtual {p1, p2, p3}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 90
    return-void
.end method

.method private drawNight(Landroid/graphics/Canvas;II)V
    .locals 6

    .line 95
    const v0, -0xebe0cd

    invoke-virtual {p1, v0}, Landroid/graphics/Canvas;->drawColor(I)V

    .line 98
    iget-object v1, p0, Lio/github/ybshayu/ns/ui/minim/MinimPaperView;->p:Landroid/graphics/Paint;

    const v2, -0x1920170b

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 99
    int-to-float p2, p2

    const v1, 0x3f44fdf4    # 0.7695f

    mul-float v1, v1, p2

    int-to-float p3, p3

    const v2, 0x3e4e3bcd    # 0.2014f

    mul-float v2, v2, p3

    const v3, 0x3d6ecbfb    # 0.0583f

    mul-float v3, v3, p3

    iget-object v4, p0, Lio/github/ybshayu/ns/ui/minim/MinimPaperView;->p:Landroid/graphics/Paint;

    invoke-virtual {p1, v1, v2, v3, v4}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 100
    iget-object v1, p0, Lio/github/ybshayu/ns/ui/minim/MinimPaperView;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v0}, Landroid/graphics/Paint;->setColor(I)V

    .line 101
    const v0, 0x3f419ce0    # 0.7563f

    mul-float v0, v0, p2

    const v1, 0x3e3bb2ff    # 0.1833f

    mul-float v1, v1, p3

    const v2, 0x3d4154ca    # 0.0472f

    mul-float v2, v2, p3

    iget-object v3, p0, Lio/github/ybshayu/ns/ui/minim/MinimPaperView;->p:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1, v2, v3}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 104
    iget-object v0, p0, Lio/github/ybshayu/ns/ui/minim/MinimPaperView;->p:Landroid/graphics/Paint;

    const v1, -0x33000001    # -1.3421772E8f

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 105
    const/high16 v0, 0x3e000000    # 0.125f

    mul-float v1, p2, v0

    mul-float v0, v0, p3

    const v2, 0x3b102de0    # 0.0022f

    mul-float v2, v2, p3

    iget-object v3, p0, Lio/github/ybshayu/ns/ui/minim/MinimPaperView;->p:Landroid/graphics/Paint;

    invoke-virtual {p1, v1, v0, v2, v3}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 106
    const v0, 0x3ed81062    # 0.422f

    mul-float v0, v0, p2

    const v1, 0x3de353f8    # 0.111f

    mul-float v1, v1, p3

    const v2, 0x3b23d70a    # 0.0025f

    mul-float v2, v2, p3

    iget-object v3, p0, Lio/github/ybshayu/ns/ui/minim/MinimPaperView;->p:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1, v2, v3}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 107
    const/high16 v0, 0x3f600000    # 0.875f

    mul-float v0, v0, p2

    const v1, 0x3da9fbe7    # 0.083f

    mul-float v1, v1, p3

    const v2, 0x3b09a027    # 0.0021f

    mul-float v2, v2, p3

    iget-object v3, p0, Lio/github/ybshayu/ns/ui/minim/MinimPaperView;->p:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1, v2, v3}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 110
    iget-object v0, p0, Lio/github/ybshayu/ns/ui/minim/MinimPaperView;->p:Landroid/graphics/Paint;

    const v1, -0x33f2eada    # -3.698396E7f

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 111
    iget-object v0, p0, Lio/github/ybshayu/ns/ui/minim/MinimPaperView;->path:Landroid/graphics/Path;

    invoke-virtual {v0}, Landroid/graphics/Path;->reset()V

    .line 112
    iget-object v0, p0, Lio/github/ybshayu/ns/ui/minim/MinimPaperView;->path:Landroid/graphics/Path;

    const v1, 0x3f472b02    # 0.778f

    mul-float v1, v1, p3

    const/4 v2, 0x0

    invoke-virtual {v0, v2, v1}, Landroid/graphics/Path;->moveTo(FF)V

    .line 113
    iget-object v0, p0, Lio/github/ybshayu/ns/ui/minim/MinimPaperView;->path:Landroid/graphics/Path;

    const/high16 v1, 0x3e800000    # 0.25f

    mul-float v1, v1, p2

    const v3, 0x3f31a9fc    # 0.694f

    mul-float v3, v3, p3

    const/high16 v4, 0x3f000000    # 0.5f

    mul-float v4, v4, p2

    const v5, 0x3f41cac1    # 0.757f

    mul-float v5, v5, p3

    invoke-virtual {v0, v1, v3, v4, v5}, Landroid/graphics/Path;->quadTo(FFFF)V

    .line 114
    iget-object v0, p0, Lio/github/ybshayu/ns/ui/minim/MinimPaperView;->path:Landroid/graphics/Path;

    const/high16 v1, 0x3f400000    # 0.75f

    mul-float v1, v1, p2

    const v3, 0x3f51a9fc    # 0.819f

    mul-float v3, v3, p3

    const v4, 0x3f3c6a7f    # 0.736f

    mul-float v4, v4, p3

    invoke-virtual {v0, v1, v3, p2, v4}, Landroid/graphics/Path;->quadTo(FFFF)V

    .line 115
    iget-object v0, p0, Lio/github/ybshayu/ns/ui/minim/MinimPaperView;->path:Landroid/graphics/Path;

    invoke-virtual {v0, p2, p3}, Landroid/graphics/Path;->lineTo(FF)V

    .line 116
    iget-object p2, p0, Lio/github/ybshayu/ns/ui/minim/MinimPaperView;->path:Landroid/graphics/Path;

    invoke-virtual {p2, v2, p3}, Landroid/graphics/Path;->lineTo(FF)V

    .line 117
    iget-object p2, p0, Lio/github/ybshayu/ns/ui/minim/MinimPaperView;->path:Landroid/graphics/Path;

    invoke-virtual {p2}, Landroid/graphics/Path;->close()V

    .line 118
    iget-object p2, p0, Lio/github/ybshayu/ns/ui/minim/MinimPaperView;->path:Landroid/graphics/Path;

    iget-object p3, p0, Lio/github/ybshayu/ns/ui/minim/MinimPaperView;->p:Landroid/graphics/Paint;

    invoke-virtual {p1, p2, p3}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 119
    return-void
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 5

    .line 49
    invoke-virtual {p0}, Lio/github/ybshayu/ns/ui/minim/MinimPaperView;->getWidth()I

    move-result v0

    invoke-virtual {p0}, Lio/github/ybshayu/ns/ui/minim/MinimPaperView;->getHeight()I

    move-result v1

    .line 50
    if-lez v0, :cond_2

    if-gtz v1, :cond_0

    goto :goto_2

    .line 52
    :cond_0
    :try_start_0
    invoke-static {}, Lio/github/ybshayu/ns/ui/minim/MinimSkin;->night()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-direct {p0, p1, v0, v1}, Lio/github/ybshayu/ns/ui/minim/MinimPaperView;->drawNight(Landroid/graphics/Canvas;II)V

    goto :goto_0

    .line 53
    :cond_1
    invoke-direct {p0, p1, v0, v1}, Lio/github/ybshayu/ns/ui/minim/MinimPaperView;->drawDay(Landroid/graphics/Canvas;II)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 57
    :goto_0
    goto :goto_1

    .line 54
    :catchall_0
    move-exception v2

    .line 55
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "draw fail w="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, " h="

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "MMPAPER"

    invoke-static {v1, v0, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 56
    const v0, -0x3d3327

    invoke-virtual {p1, v0}, Landroid/graphics/Canvas;->drawColor(I)V

    .line 58
    :goto_1
    return-void

    .line 50
    :cond_2
    :goto_2
    return-void
.end method
