.class public Lio/github/ybshayu/ns/ui/EdgeFlashView;
.super Landroid/view/View;
.source "EdgeFlashView.java"


# static fields
.field private static final CYCLES:I = 0x5

.field private static final PHASE_MS:J = 0x12cL

.field private static final RED:I = -0xc4d0


# instance fields
.field private bottom:Landroid/graphics/Shader;

.field private bright:Z

.field private brightCount:I

.field private flashing:Z

.field private h:I

.field private left:Landroid/graphics/Shader;

.field private final main:Landroid/os/Handler;

.field private final p:Landroid/graphics/Paint;

.field private right:Landroid/graphics/Shader;

.field private final step:Ljava/lang/Runnable;

.field private top:Landroid/graphics/Shader;

.field private w:I


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    .line 42
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 31
    new-instance p1, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-direct {p1, v0}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object p1, p0, Lio/github/ybshayu/ns/ui/EdgeFlashView;->main:Landroid/os/Handler;

    .line 32
    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1}, Landroid/graphics/Paint;-><init>()V

    iput-object p1, p0, Lio/github/ybshayu/ns/ui/EdgeFlashView;->p:Landroid/graphics/Paint;

    .line 38
    const/4 p1, 0x1

    iput-boolean p1, p0, Lio/github/ybshayu/ns/ui/EdgeFlashView;->bright:Z

    .line 58
    new-instance p1, Lio/github/ybshayu/ns/ui/EdgeFlashView$1;

    invoke-direct {p1, p0}, Lio/github/ybshayu/ns/ui/EdgeFlashView$1;-><init>(Lio/github/ybshayu/ns/ui/EdgeFlashView;)V

    iput-object p1, p0, Lio/github/ybshayu/ns/ui/EdgeFlashView;->step:Ljava/lang/Runnable;

    .line 43
    const/16 p1, 0x8

    invoke-virtual {p0, p1}, Lio/github/ybshayu/ns/ui/EdgeFlashView;->setVisibility(I)V

    .line 44
    return-void
.end method

.method static synthetic access$000(Lio/github/ybshayu/ns/ui/EdgeFlashView;)Z
    .locals 0

    .line 25
    iget-boolean p0, p0, Lio/github/ybshayu/ns/ui/EdgeFlashView;->flashing:Z

    return p0
.end method

.method static synthetic access$002(Lio/github/ybshayu/ns/ui/EdgeFlashView;Z)Z
    .locals 0

    .line 25
    iput-boolean p1, p0, Lio/github/ybshayu/ns/ui/EdgeFlashView;->flashing:Z

    return p1
.end method

.method static synthetic access$100(Lio/github/ybshayu/ns/ui/EdgeFlashView;)Z
    .locals 0

    .line 25
    iget-boolean p0, p0, Lio/github/ybshayu/ns/ui/EdgeFlashView;->bright:Z

    return p0
.end method

.method static synthetic access$102(Lio/github/ybshayu/ns/ui/EdgeFlashView;Z)Z
    .locals 0

    .line 25
    iput-boolean p1, p0, Lio/github/ybshayu/ns/ui/EdgeFlashView;->bright:Z

    return p1
.end method

.method static synthetic access$200(Lio/github/ybshayu/ns/ui/EdgeFlashView;)I
    .locals 0

    .line 25
    iget p0, p0, Lio/github/ybshayu/ns/ui/EdgeFlashView;->brightCount:I

    return p0
.end method

.method static synthetic access$208(Lio/github/ybshayu/ns/ui/EdgeFlashView;)I
    .locals 2

    .line 25
    iget v0, p0, Lio/github/ybshayu/ns/ui/EdgeFlashView;->brightCount:I

    add-int/lit8 v1, v0, 0x1

    iput v1, p0, Lio/github/ybshayu/ns/ui/EdgeFlashView;->brightCount:I

    return v0
.end method

.method static synthetic access$300(Lio/github/ybshayu/ns/ui/EdgeFlashView;)Ljava/lang/Runnable;
    .locals 0

    .line 25
    iget-object p0, p0, Lio/github/ybshayu/ns/ui/EdgeFlashView;->step:Ljava/lang/Runnable;

    return-object p0
.end method

.method static synthetic access$400(Lio/github/ybshayu/ns/ui/EdgeFlashView;)Landroid/os/Handler;
    .locals 0

    .line 25
    iget-object p0, p0, Lio/github/ybshayu/ns/ui/EdgeFlashView;->main:Landroid/os/Handler;

    return-object p0
.end method

.method private edgeDepth()I
    .locals 2

    .line 107
    iget v0, p0, Lio/github/ybshayu/ns/ui/EdgeFlashView;->w:I

    iget v1, p0, Lio/github/ybshayu/ns/ui/EdgeFlashView;->h:I

    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result v0

    int-to-float v0, v0

    const v1, 0x3db851ec    # 0.09f

    mul-float v0, v0, v1

    float-to-int v0, v0

    const/16 v1, 0x18

    invoke-static {v1, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    return v0
.end method


# virtual methods
.method public flash()V
    .locals 4

    .line 48
    iget-boolean v0, p0, Lio/github/ybshayu/ns/ui/EdgeFlashView;->flashing:Z

    if-eqz v0, :cond_0

    return-void

    .line 49
    :cond_0
    const/4 v0, 0x1

    iput-boolean v0, p0, Lio/github/ybshayu/ns/ui/EdgeFlashView;->flashing:Z

    .line 50
    iput-boolean v0, p0, Lio/github/ybshayu/ns/ui/EdgeFlashView;->bright:Z

    .line 51
    iput v0, p0, Lio/github/ybshayu/ns/ui/EdgeFlashView;->brightCount:I

    .line 52
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lio/github/ybshayu/ns/ui/EdgeFlashView;->setVisibility(I)V

    .line 53
    const/high16 v0, 0x3f800000    # 1.0f

    invoke-virtual {p0, v0}, Lio/github/ybshayu/ns/ui/EdgeFlashView;->setAlpha(F)V

    .line 54
    invoke-virtual {p0}, Lio/github/ybshayu/ns/ui/EdgeFlashView;->invalidate()V

    .line 55
    iget-object v0, p0, Lio/github/ybshayu/ns/ui/EdgeFlashView;->main:Landroid/os/Handler;

    iget-object v1, p0, Lio/github/ybshayu/ns/ui/EdgeFlashView;->step:Ljava/lang/Runnable;

    const-wide/16 v2, 0x12c

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 56
    return-void
.end method

.method protected onDetachedFromWindow()V
    .locals 2

    .line 117
    iget-object v0, p0, Lio/github/ybshayu/ns/ui/EdgeFlashView;->main:Landroid/os/Handler;

    iget-object v1, p0, Lio/github/ybshayu/ns/ui/EdgeFlashView;->step:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 118
    invoke-super {p0}, Landroid/view/View;->onDetachedFromWindow()V

    .line 119
    return-void
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 13

    .line 92
    iget v0, p0, Lio/github/ybshayu/ns/ui/EdgeFlashView;->w:I

    if-lez v0, :cond_1

    iget v0, p0, Lio/github/ybshayu/ns/ui/EdgeFlashView;->h:I

    if-gtz v0, :cond_0

    goto :goto_0

    .line 93
    :cond_0
    invoke-direct {p0}, Lio/github/ybshayu/ns/ui/EdgeFlashView;->edgeDepth()I

    move-result v0

    .line 94
    iget-object v1, p0, Lio/github/ybshayu/ns/ui/EdgeFlashView;->p:Landroid/graphics/Paint;

    iget-object v2, p0, Lio/github/ybshayu/ns/ui/EdgeFlashView;->top:Landroid/graphics/Shader;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 95
    const/4 v4, 0x0

    const/4 v5, 0x0

    iget v1, p0, Lio/github/ybshayu/ns/ui/EdgeFlashView;->w:I

    int-to-float v6, v1

    int-to-float v10, v0

    iget-object v8, p0, Lio/github/ybshayu/ns/ui/EdgeFlashView;->p:Landroid/graphics/Paint;

    move-object v3, p1

    move v7, v10

    invoke-virtual/range {v3 .. v8}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 96
    iget-object v1, p0, Lio/github/ybshayu/ns/ui/EdgeFlashView;->p:Landroid/graphics/Paint;

    iget-object v2, p0, Lio/github/ybshayu/ns/ui/EdgeFlashView;->bottom:Landroid/graphics/Shader;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 97
    iget v1, p0, Lio/github/ybshayu/ns/ui/EdgeFlashView;->h:I

    sub-int v2, v1, v0

    int-to-float v5, v2

    iget v2, p0, Lio/github/ybshayu/ns/ui/EdgeFlashView;->w:I

    int-to-float v6, v2

    int-to-float v7, v1

    iget-object v8, p0, Lio/github/ybshayu/ns/ui/EdgeFlashView;->p:Landroid/graphics/Paint;

    invoke-virtual/range {v3 .. v8}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 98
    iget-object v1, p0, Lio/github/ybshayu/ns/ui/EdgeFlashView;->p:Landroid/graphics/Paint;

    iget-object v2, p0, Lio/github/ybshayu/ns/ui/EdgeFlashView;->left:Landroid/graphics/Shader;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 99
    const/4 v8, 0x0

    const/4 v9, 0x0

    iget v1, p0, Lio/github/ybshayu/ns/ui/EdgeFlashView;->h:I

    int-to-float v11, v1

    iget-object v12, p0, Lio/github/ybshayu/ns/ui/EdgeFlashView;->p:Landroid/graphics/Paint;

    move-object v7, p1

    invoke-virtual/range {v7 .. v12}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 100
    iget-object v1, p0, Lio/github/ybshayu/ns/ui/EdgeFlashView;->p:Landroid/graphics/Paint;

    iget-object v2, p0, Lio/github/ybshayu/ns/ui/EdgeFlashView;->right:Landroid/graphics/Shader;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 101
    iget v1, p0, Lio/github/ybshayu/ns/ui/EdgeFlashView;->w:I

    sub-int v0, v1, v0

    int-to-float v3, v0

    int-to-float v5, v1

    iget v0, p0, Lio/github/ybshayu/ns/ui/EdgeFlashView;->h:I

    int-to-float v6, v0

    iget-object v7, p0, Lio/github/ybshayu/ns/ui/EdgeFlashView;->p:Landroid/graphics/Paint;

    move-object v2, p1

    invoke-virtual/range {v2 .. v7}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 102
    iget-object p1, p0, Lio/github/ybshayu/ns/ui/EdgeFlashView;->p:Landroid/graphics/Paint;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 103
    return-void

    .line 92
    :cond_1
    :goto_0
    return-void
.end method

.method protected onSizeChanged(IIII)V
    .locals 22

    .line 80
    move-object/from16 v0, p0

    move/from16 v1, p1

    move/from16 v2, p2

    invoke-super/range {p0 .. p4}, Landroid/view/View;->onSizeChanged(IIII)V

    .line 81
    iput v1, v0, Lio/github/ybshayu/ns/ui/EdgeFlashView;->w:I

    .line 82
    iput v2, v0, Lio/github/ybshayu/ns/ui/EdgeFlashView;->h:I

    .line 83
    invoke-direct/range {p0 .. p0}, Lio/github/ybshayu/ns/ui/EdgeFlashView;->edgeDepth()I

    move-result v3

    .line 84
    new-instance v12, Landroid/graphics/LinearGradient;

    int-to-float v13, v3

    sget-object v11, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const v9, -0xc4d0

    const/4 v10, 0x0

    move-object v4, v12

    move v8, v13

    invoke-direct/range {v4 .. v11}, Landroid/graphics/LinearGradient;-><init>(FFFFIILandroid/graphics/Shader$TileMode;)V

    iput-object v12, v0, Lio/github/ybshayu/ns/ui/EdgeFlashView;->top:Landroid/graphics/Shader;

    .line 85
    new-instance v4, Landroid/graphics/LinearGradient;

    int-to-float v5, v2

    sub-int/2addr v2, v3

    int-to-float v2, v2

    sget-object v21, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/4 v15, 0x0

    const/16 v17, 0x0

    const v19, -0xc4d0

    const/16 v20, 0x0

    move-object v14, v4

    move/from16 v16, v5

    move/from16 v18, v2

    invoke-direct/range {v14 .. v21}, Landroid/graphics/LinearGradient;-><init>(FFFFIILandroid/graphics/Shader$TileMode;)V

    iput-object v4, v0, Lio/github/ybshayu/ns/ui/EdgeFlashView;->bottom:Landroid/graphics/Shader;

    .line 86
    new-instance v2, Landroid/graphics/LinearGradient;

    sget-object v11, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/4 v5, 0x0

    const/4 v8, 0x0

    move-object v4, v2

    move v7, v13

    invoke-direct/range {v4 .. v11}, Landroid/graphics/LinearGradient;-><init>(FFFFIILandroid/graphics/Shader$TileMode;)V

    iput-object v2, v0, Lio/github/ybshayu/ns/ui/EdgeFlashView;->left:Landroid/graphics/Shader;

    .line 87
    new-instance v2, Landroid/graphics/LinearGradient;

    int-to-float v15, v1

    sub-int/2addr v1, v3

    int-to-float v1, v1

    sget-object v21, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/16 v16, 0x0

    const/16 v18, 0x0

    move-object v14, v2

    move/from16 v17, v1

    invoke-direct/range {v14 .. v21}, Landroid/graphics/LinearGradient;-><init>(FFFFIILandroid/graphics/Shader$TileMode;)V

    iput-object v2, v0, Lio/github/ybshayu/ns/ui/EdgeFlashView;->right:Landroid/graphics/Shader;

    .line 88
    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 0

    .line 112
    const/4 p1, 0x0

    return p1
.end method
