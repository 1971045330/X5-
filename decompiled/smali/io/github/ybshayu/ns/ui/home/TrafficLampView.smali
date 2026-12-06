.class public Lio/github/ybshayu/ns/ui/home/TrafficLampView;
.super Landroid/view/View;
.source "TrafficLampView.java"


# instance fields
.field private final house:Landroid/graphics/RectF;

.field private final paint:Landroid/graphics/Paint;

.field private red:Z

.field private seconds:I

.field private visible:Z


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    .line 36
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 28
    new-instance p1, Landroid/graphics/Paint;

    const/4 v0, 0x1

    invoke-direct {p1, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lio/github/ybshayu/ns/ui/home/TrafficLampView;->paint:Landroid/graphics/Paint;

    .line 29
    new-instance p1, Landroid/graphics/RectF;

    invoke-direct {p1}, Landroid/graphics/RectF;-><init>()V

    iput-object p1, p0, Lio/github/ybshayu/ns/ui/home/TrafficLampView;->house:Landroid/graphics/RectF;

    .line 37
    return-void
.end method

.method private drawBead(Landroid/graphics/Canvas;FFFIZ)V
    .locals 17

    .line 103
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v9, p2

    move/from16 v10, p3

    move/from16 v11, p4

    iget-object v2, v0, Lio/github/ybshayu/ns/ui/home/TrafficLampView;->paint:Landroid/graphics/Paint;

    const/4 v12, 0x0

    invoke-virtual {v2, v12}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 104
    const v13, 0xffffff

    if-eqz p6, :cond_0

    .line 105
    iget-object v14, v0, Lio/github/ybshayu/ns/ui/home/TrafficLampView;->paint:Landroid/graphics/Paint;

    new-instance v15, Landroid/graphics/RadialGradient;

    const v2, 0x40333333    # 2.8f

    mul-float v8, v11, v2

    const/4 v2, 0x2

    new-array v6, v2, [I

    and-int v3, p5, v13

    const/high16 v4, -0x67000000

    or-int/2addr v3, v4

    const/4 v4, 0x0

    aput v3, v6, v4

    const/4 v3, 0x1

    aput v4, v6, v3

    new-array v7, v2, [F

    fill-array-data v7, :array_0

    sget-object v16, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    move-object v2, v15

    move/from16 v3, p2

    move/from16 v4, p3

    move v5, v8

    move v13, v8

    move-object/from16 v8, v16

    invoke-direct/range {v2 .. v8}, Landroid/graphics/RadialGradient;-><init>(FFF[I[FLandroid/graphics/Shader$TileMode;)V

    invoke-virtual {v14, v15}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 108
    iget-object v2, v0, Lio/github/ybshayu/ns/ui/home/TrafficLampView;->paint:Landroid/graphics/Paint;

    sget-object v3, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 109
    iget-object v2, v0, Lio/github/ybshayu/ns/ui/home/TrafficLampView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v1, v9, v10, v13, v2}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 110
    iget-object v2, v0, Lio/github/ybshayu/ns/ui/home/TrafficLampView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v2, v12}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 112
    :cond_0
    iget-object v2, v0, Lio/github/ybshayu/ns/ui/home/TrafficLampView;->paint:Landroid/graphics/Paint;

    sget-object v3, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 113
    iget-object v2, v0, Lio/github/ybshayu/ns/ui/home/TrafficLampView;->paint:Landroid/graphics/Paint;

    if-eqz p6, :cond_1

    move/from16 v3, p5

    goto :goto_0

    :cond_1
    const v3, 0xffffff

    and-int v3, p5, v3

    const/high16 v4, 0x33000000

    or-int/2addr v3, v4

    :goto_0
    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setColor(I)V

    .line 114
    iget-object v2, v0, Lio/github/ybshayu/ns/ui/home/TrafficLampView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v1, v9, v10, v11, v2}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 115
    if-eqz p6, :cond_2

    .line 116
    iget-object v2, v0, Lio/github/ybshayu/ns/ui/home/TrafficLampView;->paint:Landroid/graphics/Paint;

    sget-object v3, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 117
    iget-object v2, v0, Lio/github/ybshayu/ns/ui/home/TrafficLampView;->paint:Landroid/graphics/Paint;

    const v3, 0x3e23d70a    # 0.16f

    mul-float v3, v3, v11

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 118
    iget-object v2, v0, Lio/github/ybshayu/ns/ui/home/TrafficLampView;->paint:Landroid/graphics/Paint;

    const/4 v3, -0x1

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setColor(I)V

    .line 119
    const v2, 0x3f51eb85    # 0.82f

    mul-float v2, v2, v11

    iget-object v3, v0, Lio/github/ybshayu/ns/ui/home/TrafficLampView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v1, v9, v10, v2, v3}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 121
    :cond_2
    iget-object v1, v0, Lio/github/ybshayu/ns/ui/home/TrafficLampView;->paint:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 122
    return-void

    :array_0
    .array-data 4
        0x3eb33333    # 0.35f
        0x3f800000    # 1.0f
    .end array-data
.end method


# virtual methods
.method public hide()V
    .locals 1

    .line 47
    const/4 v0, 0x0

    iput-boolean v0, p0, Lio/github/ybshayu/ns/ui/home/TrafficLampView;->visible:Z

    .line 48
    invoke-virtual {p0}, Lio/github/ybshayu/ns/ui/home/TrafficLampView;->invalidate()V

    .line 49
    return-void
.end method

.method public isVisible()Z
    .locals 1

    .line 52
    iget-boolean v0, p0, Lio/github/ybshayu/ns/ui/home/TrafficLampView;->visible:Z

    return v0
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 13

    .line 57
    invoke-super {p0, p1}, Landroid/view/View;->onDraw(Landroid/graphics/Canvas;)V

    .line 58
    invoke-virtual {p0}, Lio/github/ybshayu/ns/ui/home/TrafficLampView;->getWidth()I

    move-result v0

    int-to-float v0, v0

    invoke-virtual {p0}, Lio/github/ybshayu/ns/ui/home/TrafficLampView;->getHeight()I

    move-result v1

    int-to-float v1, v1

    .line 59
    const/4 v2, 0x0

    cmpg-float v3, v0, v2

    if-lez v3, :cond_5

    cmpg-float v3, v1, v2

    if-lez v3, :cond_5

    iget-boolean v3, p0, Lio/github/ybshayu/ns/ui/home/TrafficLampView;->visible:Z

    if-nez v3, :cond_0

    goto/16 :goto_3

    .line 61
    :cond_0
    iget-boolean v3, p0, Lio/github/ybshayu/ns/ui/home/TrafficLampView;->red:Z

    if-eqz v3, :cond_1

    const v3, -0xa2a3

    goto :goto_0

    :cond_1
    const v3, -0xb52180

    .line 65
    :goto_0
    iget-object v4, p0, Lio/github/ybshayu/ns/ui/home/TrafficLampView;->paint:Landroid/graphics/Paint;

    const/4 v5, 0x0

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 66
    iget-object v4, p0, Lio/github/ybshayu/ns/ui/home/TrafficLampView;->paint:Landroid/graphics/Paint;

    sget-object v6, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v4, v6}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 67
    iget-object v4, p0, Lio/github/ybshayu/ns/ui/home/TrafficLampView;->paint:Landroid/graphics/Paint;

    invoke-static {}, Lio/github/ybshayu/ns/ui/Palette;->card()I

    move-result v6

    invoke-virtual {v4, v6}, Landroid/graphics/Paint;->setColor(I)V

    .line 68
    iget-object v4, p0, Lio/github/ybshayu/ns/ui/home/TrafficLampView;->house:Landroid/graphics/RectF;

    invoke-virtual {v4, v2, v2, v0, v1}, Landroid/graphics/RectF;->set(FFFF)V

    .line 69
    iget-object v2, p0, Lio/github/ybshayu/ns/ui/home/TrafficLampView;->house:Landroid/graphics/RectF;

    iget-object v4, p0, Lio/github/ybshayu/ns/ui/home/TrafficLampView;->paint:Landroid/graphics/Paint;

    const/high16 v6, 0x41980000    # 19.0f

    invoke-virtual {p1, v2, v6, v6, v4}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 70
    iget-object v2, p0, Lio/github/ybshayu/ns/ui/home/TrafficLampView;->paint:Landroid/graphics/Paint;

    sget-object v4, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v2, v4}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 71
    iget-object v2, p0, Lio/github/ybshayu/ns/ui/home/TrafficLampView;->paint:Landroid/graphics/Paint;

    const/high16 v4, 0x40000000    # 2.0f

    invoke-virtual {v2, v4}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 72
    iget-object v2, p0, Lio/github/ybshayu/ns/ui/home/TrafficLampView;->paint:Landroid/graphics/Paint;

    const v4, 0x21ffffff

    invoke-virtual {v2, v4}, Landroid/graphics/Paint;->setColor(I)V

    .line 73
    iget-object v2, p0, Lio/github/ybshayu/ns/ui/home/TrafficLampView;->house:Landroid/graphics/RectF;

    iget-object v4, p0, Lio/github/ybshayu/ns/ui/home/TrafficLampView;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, v2, v6, v6, v4}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 74
    iget-object v2, p0, Lio/github/ybshayu/ns/ui/home/TrafficLampView;->paint:Landroid/graphics/Paint;

    sget-object v4, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v2, v4}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 77
    const v2, 0x3e23d70a    # 0.16f

    mul-float v2, v2, v0

    .line 78
    const v4, 0x3e0f5c29    # 0.14f

    mul-float v4, v4, v1

    const v6, 0x3db851ec    # 0.09f

    mul-float v6, v6, v0

    invoke-static {v4, v6}, Ljava/lang/Math;->min(FF)F

    move-result v4

    .line 79
    const v6, 0x3e9eb852    # 0.31f

    mul-float v9, v1, v6

    const v11, -0xa2a3

    iget-boolean v12, p0, Lio/github/ybshayu/ns/ui/home/TrafficLampView;->red:Z

    move-object v6, p0

    move-object v7, p1

    move v8, v2

    move v10, v4

    invoke-direct/range {v6 .. v12}, Lio/github/ybshayu/ns/ui/home/TrafficLampView;->drawBead(Landroid/graphics/Canvas;FFFIZ)V

    .line 80
    const v6, 0x3f30a3d7    # 0.69f

    mul-float v9, v1, v6

    const v11, -0xb52180

    iget-boolean v6, p0, Lio/github/ybshayu/ns/ui/home/TrafficLampView;->red:Z

    xor-int/lit8 v12, v6, 0x1

    move-object v6, p0

    move-object v7, p1

    move v8, v2

    move v10, v4

    invoke-direct/range {v6 .. v12}, Lio/github/ybshayu/ns/ui/home/TrafficLampView;->drawBead(Landroid/graphics/Canvas;FFFIZ)V

    .line 83
    iget-object v2, p0, Lio/github/ybshayu/ns/ui/home/TrafficLampView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v2, v5}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 84
    iget-object v2, p0, Lio/github/ybshayu/ns/ui/home/TrafficLampView;->paint:Landroid/graphics/Paint;

    sget-object v4, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    invoke-virtual {v2, v4}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 85
    iget-object v2, p0, Lio/github/ybshayu/ns/ui/home/TrafficLampView;->paint:Landroid/graphics/Paint;

    sget-object v4, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v2, v4}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 86
    iget v2, p0, Lio/github/ybshayu/ns/ui/home/TrafficLampView;->seconds:I

    if-lez v2, :cond_2

    invoke-static {v2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v2

    goto :goto_1

    :cond_2
    const-string v2, "--"

    .line 87
    :goto_1
    const v4, 0x3f147ae1    # 0.58f

    mul-float v4, v4, v1

    .line 88
    const v5, 0x3ea3d70a    # 0.32f

    mul-float v5, v5, v0

    sub-float v5, v0, v5

    const v6, 0x3d4ccccd    # 0.05f

    mul-float v6, v6, v0

    sub-float/2addr v5, v6

    .line 89
    iget-object v6, p0, Lio/github/ybshayu/ns/ui/home/TrafficLampView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v6, v4}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 90
    iget-object v6, p0, Lio/github/ybshayu/ns/ui/home/TrafficLampView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v6, v2}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result v6

    .line 91
    cmpl-float v7, v6, v5

    if-lez v7, :cond_3

    .line 92
    div-float/2addr v5, v6

    mul-float v4, v4, v5

    .line 93
    iget-object v5, p0, Lio/github/ybshayu/ns/ui/home/TrafficLampView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v5, v4}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 95
    :cond_3
    iget-object v4, p0, Lio/github/ybshayu/ns/ui/home/TrafficLampView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v4, v3}, Landroid/graphics/Paint;->setColor(I)V

    .line 96
    const v3, 0x3f2147ae    # 0.63f

    mul-float v0, v0, v3

    const v3, 0x3f19999a    # 0.6f

    mul-float v3, v3, v1

    iget-object v4, p0, Lio/github/ybshayu/ns/ui/home/TrafficLampView;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, v2, v0, v3, v4}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 97
    iget-object v2, p0, Lio/github/ybshayu/ns/ui/home/TrafficLampView;->paint:Landroid/graphics/Paint;

    const v3, 0x3e3851ec    # 0.18f

    mul-float v3, v3, v1

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 98
    iget-boolean v2, p0, Lio/github/ybshayu/ns/ui/home/TrafficLampView;->red:Z

    if-eqz v2, :cond_4

    const-string v2, "\u7ea2\u706f"

    goto :goto_2

    :cond_4
    const-string v2, "\u7eff\u706f"

    :goto_2
    const v3, 0x3f666666    # 0.9f

    mul-float v1, v1, v3

    iget-object v3, p0, Lio/github/ybshayu/ns/ui/home/TrafficLampView;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, v2, v0, v1, v3}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 99
    return-void

    .line 59
    :cond_5
    :goto_3
    return-void
.end method

.method public setLamp(ZI)V
    .locals 0

    .line 40
    iput-boolean p1, p0, Lio/github/ybshayu/ns/ui/home/TrafficLampView;->red:Z

    .line 41
    const/4 p1, 0x0

    invoke-static {p1, p2}, Ljava/lang/Math;->max(II)I

    move-result p1

    iput p1, p0, Lio/github/ybshayu/ns/ui/home/TrafficLampView;->seconds:I

    .line 42
    const/4 p1, 0x1

    iput-boolean p1, p0, Lio/github/ybshayu/ns/ui/home/TrafficLampView;->visible:Z

    .line 43
    invoke-virtual {p0}, Lio/github/ybshayu/ns/ui/home/TrafficLampView;->invalidate()V

    .line 44
    return-void
.end method
