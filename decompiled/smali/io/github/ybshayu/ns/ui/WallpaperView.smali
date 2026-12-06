.class public Lio/github/ybshayu/ns/ui/WallpaperView;
.super Landroid/view/View;
.source "WallpaperView.java"


# static fields
.field public static final DAY_CLEAR:I = 0x1

.field public static final DAY_DAWN:I = 0x2

.field public static final DAY_PRESETS:[I

.field public static final DAY_SUNSET:I = 0x0

.field public static final NAMES:[Ljava/lang/String;

.field public static final NIGHT_DEEP:I = 0x3

.field public static final NIGHT_PRESETS:[I

.field public static final NIGHT_PURPLE:I = 0x4

.field private static final STARS:I = 0x5a


# instance fields
.field private final bmpM:Landroid/graphics/Matrix;

.field private custom:Landroid/graphics/Bitmap;

.field private final dst:Landroid/graphics/RectF;

.field private final p:Landroid/graphics/Paint;

.field private final path:Landroid/graphics/Path;

.field private preset:I

.field private final rect:Landroid/graphics/RectF;

.field private final scrimP:Landroid/graphics/Paint;

.field private starR:[F

.field private starX:[F

.field private starY:[F

.field private topScrim:F


# direct methods
.method static constructor <clinit>()V
    .locals 5

    .line 32
    const/4 v0, 0x5

    new-array v0, v0, [Ljava/lang/String;

    const/4 v1, 0x0

    const-string v2, "\u65e5\u843d"

    aput-object v2, v0, v1

    const/4 v1, 0x1

    const-string v2, "\u6674\u7a7a"

    aput-object v2, v0, v1

    const-string v1, "\u6668\u96fe"

    const/4 v2, 0x2

    aput-object v1, v0, v2

    const-string v1, "\u6df1\u591c"

    const/4 v3, 0x3

    aput-object v1, v0, v3

    const/4 v1, 0x4

    const-string v4, "\u7d2b\u591c"

    aput-object v4, v0, v1

    sput-object v0, Lio/github/ybshayu/ns/ui/WallpaperView;->NAMES:[Ljava/lang/String;

    .line 35
    new-array v0, v3, [I

    fill-array-data v0, :array_0

    sput-object v0, Lio/github/ybshayu/ns/ui/WallpaperView;->DAY_PRESETS:[I

    .line 37
    new-array v0, v2, [I

    fill-array-data v0, :array_1

    sput-object v0, Lio/github/ybshayu/ns/ui/WallpaperView;->NIGHT_PRESETS:[I

    return-void

    nop

    :array_0
    .array-data 4
        0x0
        0x1
        0x2
    .end array-data

    :array_1
    .array-data 4
        0x3
        0x4
    .end array-data
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 6

    .line 59
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 39
    new-instance p1, Landroid/graphics/Paint;

    const/4 v0, 0x1

    invoke-direct {p1, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lio/github/ybshayu/ns/ui/WallpaperView;->p:Landroid/graphics/Paint;

    .line 40
    new-instance p1, Landroid/graphics/Path;

    invoke-direct {p1}, Landroid/graphics/Path;-><init>()V

    iput-object p1, p0, Lio/github/ybshayu/ns/ui/WallpaperView;->path:Landroid/graphics/Path;

    .line 41
    new-instance p1, Landroid/graphics/RectF;

    invoke-direct {p1}, Landroid/graphics/RectF;-><init>()V

    iput-object p1, p0, Lio/github/ybshayu/ns/ui/WallpaperView;->rect:Landroid/graphics/RectF;

    .line 43
    const/4 p1, 0x0

    iput p1, p0, Lio/github/ybshayu/ns/ui/WallpaperView;->preset:I

    .line 50
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0}, Landroid/graphics/Paint;-><init>()V

    iput-object v0, p0, Lio/github/ybshayu/ns/ui/WallpaperView;->scrimP:Landroid/graphics/Paint;

    .line 51
    new-instance v0, Landroid/graphics/Matrix;

    invoke-direct {v0}, Landroid/graphics/Matrix;-><init>()V

    iput-object v0, p0, Lio/github/ybshayu/ns/ui/WallpaperView;->bmpM:Landroid/graphics/Matrix;

    .line 52
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Lio/github/ybshayu/ns/ui/WallpaperView;->dst:Landroid/graphics/RectF;

    .line 60
    new-instance v0, Ljava/util/Random;

    const-wide/32 v1, 0x1352896

    invoke-direct {v0, v1, v2}, Ljava/util/Random;-><init>(J)V

    .line 61
    const/16 v1, 0x5a

    new-array v2, v1, [F

    iput-object v2, p0, Lio/github/ybshayu/ns/ui/WallpaperView;->starX:[F

    .line 62
    new-array v2, v1, [F

    iput-object v2, p0, Lio/github/ybshayu/ns/ui/WallpaperView;->starY:[F

    .line 63
    new-array v2, v1, [F

    iput-object v2, p0, Lio/github/ybshayu/ns/ui/WallpaperView;->starR:[F

    .line 64
    nop

    :goto_0
    if-ge p1, v1, :cond_0

    .line 65
    iget-object v2, p0, Lio/github/ybshayu/ns/ui/WallpaperView;->starX:[F

    invoke-virtual {v0}, Ljava/util/Random;->nextFloat()F

    move-result v3

    aput v3, v2, p1

    .line 66
    iget-object v2, p0, Lio/github/ybshayu/ns/ui/WallpaperView;->starY:[F

    invoke-virtual {v0}, Ljava/util/Random;->nextFloat()F

    move-result v3

    const v4, 0x3f1eb852    # 0.62f

    mul-float v3, v3, v4

    aput v3, v2, p1

    .line 67
    iget-object v2, p0, Lio/github/ybshayu/ns/ui/WallpaperView;->starR:[F

    const v3, 0x3f666666    # 0.9f

    invoke-virtual {v0}, Ljava/util/Random;->nextFloat()F

    move-result v4

    const v5, 0x3ff33333    # 1.9f

    mul-float v4, v4, v5

    add-float/2addr v4, v3

    aput v4, v2, p1

    .line 64
    add-int/lit8 p1, p1, 0x1

    goto :goto_0

    .line 69
    :cond_0
    return-void
.end method

.method private drawBg(Landroid/graphics/Canvas;)V
    .locals 13

    .line 138
    invoke-virtual {p0}, Lio/github/ybshayu/ns/ui/WallpaperView;->getWidth()I

    move-result v10

    invoke-virtual {p0}, Lio/github/ybshayu/ns/ui/WallpaperView;->getHeight()I

    move-result v11

    .line 139
    if-eqz v10, :cond_6

    if-nez v11, :cond_0

    goto/16 :goto_1

    .line 141
    :cond_0
    iget-object v0, p0, Lio/github/ybshayu/ns/ui/WallpaperView;->custom:Landroid/graphics/Bitmap;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v0

    if-nez v0, :cond_1

    .line 142
    invoke-direct {p0, p1, v10, v11}, Lio/github/ybshayu/ns/ui/WallpaperView;->drawCustom(Landroid/graphics/Canvas;II)V

    .line 143
    return-void

    .line 146
    :cond_1
    iget v0, p0, Lio/github/ybshayu/ns/ui/WallpaperView;->preset:I

    const/4 v1, 0x1

    const v12, 0x3dcccccd    # 0.1f

    const/4 v2, 0x4

    if-eq v0, v1, :cond_5

    const/4 v1, 0x2

    if-eq v0, v1, :cond_4

    const/4 v1, 0x3

    const v12, 0x3df5c28f    # 0.12f

    if-eq v0, v1, :cond_3

    if-eq v0, v2, :cond_2

    .line 180
    const/4 v0, 0x7

    new-array v4, v0, [I

    fill-array-data v4, :array_0

    new-array v5, v0, [F

    fill-array-data v5, :array_1

    move-object v0, p0

    move-object v1, p1

    move v2, v10

    move v3, v11

    invoke-direct/range {v0 .. v5}, Lio/github/ybshayu/ns/ui/WallpaperView;->drawSky(Landroid/graphics/Canvas;II[I[F)V

    .line 183
    const v4, 0x3f25e354    # 0.648f

    const v5, 0x3f3374bc    # 0.701f

    const v6, 0x3dd0e560    # 0.102f

    const/16 v7, -0x1953

    const v8, -0x33003083

    const/4 v9, 0x1

    invoke-direct/range {v0 .. v9}, Lio/github/ybshayu/ns/ui/WallpaperView;->drawSun(Landroid/graphics/Canvas;IIFFFIIZ)V

    .line 184
    const v4, 0x3f41cac1    # 0.757f

    const v5, -0x75b59d

    const v6, -0xb5cfa0

    const v7, -0xefebd6

    invoke-direct/range {v0 .. v7}, Lio/github/ybshayu/ns/ui/WallpaperView;->drawSea(Landroid/graphics/Canvas;IIFIII)V

    .line 185
    const v0, -0xdcd5b3

    invoke-direct {p0, p1, v10, v11, v0}, Lio/github/ybshayu/ns/ui/WallpaperView;->drawRidgeOverSea(Landroid/graphics/Canvas;III)V

    .line 186
    const v4, 0x3f25e354    # 0.648f

    const v5, 0x3f3374bc    # 0.701f

    const v6, 0x3f547ae1    # 0.83f

    move-object v0, p0

    invoke-direct/range {v0 .. v6}, Lio/github/ybshayu/ns/ui/WallpaperView;->drawSunReflection(Landroid/graphics/Canvas;IIFFF)V

    .line 187
    const v0, 0x3e3851ec    # 0.18f

    invoke-direct {p0, p1, v10, v11, v0}, Lio/github/ybshayu/ns/ui/WallpaperView;->drawScrim(Landroid/graphics/Canvas;IIF)V

    goto/16 :goto_0

    .line 171
    :cond_2
    new-array v4, v2, [I

    fill-array-data v4, :array_2

    new-array v5, v2, [F

    fill-array-data v5, :array_3

    move-object v0, p0

    move-object v1, p1

    move v2, v10

    move v3, v11

    invoke-direct/range {v0 .. v5}, Lio/github/ybshayu/ns/ui/WallpaperView;->drawSky(Landroid/graphics/Canvas;II[I[F)V

    .line 173
    invoke-direct {p0, p1, v10, v11}, Lio/github/ybshayu/ns/ui/WallpaperView;->drawStars(Landroid/graphics/Canvas;II)V

    .line 174
    const v4, 0x3e99999a    # 0.3f

    const v5, 0x3e75c28f    # 0.24f

    const v6, 0x3d23d70a    # 0.04f

    const v7, -0xd1701

    const v8, 0x33b48cff

    const/4 v9, 0x0

    invoke-direct/range {v0 .. v9}, Lio/github/ybshayu/ns/ui/WallpaperView;->drawSun(Landroid/graphics/Canvas;IIFFFIIZ)V

    .line 175
    const v4, 0x3f3851ec    # 0.72f

    const v5, 0x3de147ae    # 0.11f

    const v6, -0xeaf0da

    const/high16 v7, 0x3f800000    # 1.0f

    invoke-direct/range {v0 .. v7}, Lio/github/ybshayu/ns/ui/WallpaperView;->drawRidge(Landroid/graphics/Canvas;IIFFIF)V

    .line 176
    invoke-direct {p0, p1, v10, v11, v12}, Lio/github/ybshayu/ns/ui/WallpaperView;->drawScrim(Landroid/graphics/Canvas;IIF)V

    .line 177
    goto/16 :goto_0

    .line 163
    :cond_3
    new-array v4, v2, [I

    fill-array-data v4, :array_4

    new-array v5, v2, [F

    fill-array-data v5, :array_5

    move-object v0, p0

    move-object v1, p1

    move v2, v10

    move v3, v11

    invoke-direct/range {v0 .. v5}, Lio/github/ybshayu/ns/ui/WallpaperView;->drawSky(Landroid/graphics/Canvas;II[I[F)V

    .line 165
    invoke-direct {p0, p1, v10, v11}, Lio/github/ybshayu/ns/ui/WallpaperView;->drawStars(Landroid/graphics/Canvas;II)V

    .line 166
    const v4, 0x3f47ae14    # 0.78f

    const v5, 0x3e4ccccd    # 0.2f

    const v6, 0x3d3851ec    # 0.045f

    const v7, -0x150d01

    const v8, 0x33afc8ff

    const/4 v9, 0x0

    invoke-direct/range {v0 .. v9}, Lio/github/ybshayu/ns/ui/WallpaperView;->drawSun(Landroid/graphics/Canvas;IIFFFIIZ)V

    .line 167
    const v4, 0x3f333333    # 0.7f

    const v5, 0x3dcccccd    # 0.1f

    const v6, -0xf5edde

    const/high16 v7, 0x3f800000    # 1.0f

    invoke-direct/range {v0 .. v7}, Lio/github/ybshayu/ns/ui/WallpaperView;->drawRidge(Landroid/graphics/Canvas;IIFFIF)V

    .line 168
    invoke-direct {p0, p1, v10, v11, v12}, Lio/github/ybshayu/ns/ui/WallpaperView;->drawScrim(Landroid/graphics/Canvas;IIF)V

    .line 169
    goto/16 :goto_0

    .line 156
    :cond_4
    new-array v4, v2, [I

    fill-array-data v4, :array_6

    new-array v5, v2, [F

    fill-array-data v5, :array_7

    move-object v0, p0

    move-object v1, p1

    move v2, v10

    move v3, v11

    invoke-direct/range {v0 .. v5}, Lio/github/ybshayu/ns/ui/WallpaperView;->drawSky(Landroid/graphics/Canvas;II[I[F)V

    .line 158
    const v4, 0x3f333333    # 0.7f

    const v5, 0x3f051eb8    # 0.52f

    const v6, 0x3d6147ae    # 0.055f

    const/4 v7, -0x1

    const v8, 0x44ffffff    # 2047.9999f

    const/4 v9, 0x0

    invoke-direct/range {v0 .. v9}, Lio/github/ybshayu/ns/ui/WallpaperView;->drawSun(Landroid/graphics/Canvas;IIFFFIIZ)V

    .line 159
    const v4, 0x3f2e147b    # 0.68f

    const v5, 0x3db851ec    # 0.09f

    const v6, -0xb5b59d

    const/high16 v7, 0x3f800000    # 1.0f

    invoke-direct/range {v0 .. v7}, Lio/github/ybshayu/ns/ui/WallpaperView;->drawRidge(Landroid/graphics/Canvas;IIFFIF)V

    .line 160
    invoke-direct {p0, p1, v10, v11, v12}, Lio/github/ybshayu/ns/ui/WallpaperView;->drawScrim(Landroid/graphics/Canvas;IIF)V

    .line 161
    goto :goto_0

    .line 148
    :cond_5
    new-array v4, v2, [I

    fill-array-data v4, :array_8

    new-array v5, v2, [F

    fill-array-data v5, :array_9

    move-object v0, p0

    move-object v1, p1

    move v2, v10

    move v3, v11

    invoke-direct/range {v0 .. v5}, Lio/github/ybshayu/ns/ui/WallpaperView;->drawSky(Landroid/graphics/Canvas;II[I[F)V

    .line 150
    const v4, 0x3e75c28f    # 0.24f

    const v5, 0x3e851eb8    # 0.26f

    const v6, 0x3d99999a    # 0.075f

    const/16 v7, -0x928

    const v8, 0x66ffe9a8

    const/4 v9, 0x0

    invoke-direct/range {v0 .. v9}, Lio/github/ybshayu/ns/ui/WallpaperView;->drawSun(Landroid/graphics/Canvas;IIFFFIIZ)V

    .line 151
    const v4, 0x3f1eb852    # 0.62f

    const v5, 0x3e0f5c29    # 0.14f

    const v6, -0xd1a37a

    const/high16 v7, 0x3f800000    # 1.0f

    invoke-direct/range {v0 .. v7}, Lio/github/ybshayu/ns/ui/WallpaperView;->drawRidge(Landroid/graphics/Canvas;IIFFIF)V

    .line 152
    const v4, 0x3f3851ec    # 0.72f

    const v5, 0x3dcccccd    # 0.1f

    const v6, -0xe0bc98

    invoke-direct/range {v0 .. v7}, Lio/github/ybshayu/ns/ui/WallpaperView;->drawRidge(Landroid/graphics/Canvas;IIFFIF)V

    .line 153
    invoke-direct {p0, p1, v10, v11, v12}, Lio/github/ybshayu/ns/ui/WallpaperView;->drawScrim(Landroid/graphics/Canvas;IIF)V

    .line 154
    nop

    .line 190
    :goto_0
    return-void

    .line 139
    :cond_6
    :goto_1
    return-void

    nop

    :array_0
    .array-data 4
        -0xf5ebc0
        -0xd5d592
        -0x83bb7d
        -0x2695a2
        -0xd5ba2
        -0xc5d3ae
        -0xebe5cd
    .end array-data

    :array_1
    .array-data 4
        0x0
        0x3eae147b    # 0.34f
        0x3f0ccccd    # 0.55f
        0x3f2e147b    # 0.68f
        0x3f3d70a4    # 0.74f
        0x3f47ae14    # 0.78f
        0x3f800000    # 1.0f
    .end array-data

    :array_2
    .array-data 4
        -0xf5f5e8
        -0xe1e4c2
        -0xc5d1a2
        -0xb5c595
    .end array-data

    :array_3
    .array-data 4
        0x0
        0x3ed70a3d    # 0.42f
        0x3f428f5c    # 0.76f
        0x3f800000    # 1.0f
    .end array-data

    :array_4
    .array-data 4
        -0xfaf8f1
        -0xf2eada
        -0xe9dcc3
        -0xe4d4b6
    .end array-data

    :array_5
    .array-data 4
        0x0
        0x3ee66666    # 0.45f
        0x3f47ae14    # 0.78f
        0x3f800000    # 1.0f
    .end array-data

    :array_6
    .array-data 4
        -0xd4d4c3
        -0xa2a286
        -0x56563c
        -0x272718
    .end array-data

    :array_7
    .array-data 4
        0x0
        0x3ecccccd    # 0.4f
        0x3f3851ec    # 0.72f
        0x3f800000    # 1.0f
    .end array-data

    :array_8
    .array-data 4
        -0xe4b076
        -0xb57030
        -0x633412
        -0x190d01
    .end array-data

    :array_9
    .array-data 4
        0x0
        0x3ed70a3d    # 0.42f
        0x3f3d70a4    # 0.74f
        0x3f800000    # 1.0f
    .end array-data
.end method

.method private drawCustom(Landroid/graphics/Canvas;II)V
    .locals 8

    .line 309
    iget-object v0, p0, Lio/github/ybshayu/ns/ui/WallpaperView;->custom:Landroid/graphics/Bitmap;

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v0

    iget-object v1, p0, Lio/github/ybshayu/ns/ui/WallpaperView;->custom:Landroid/graphics/Bitmap;

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v1

    .line 310
    int-to-float v2, p2

    int-to-float v0, v0

    div-float v3, v2, v0

    int-to-float v4, p3

    int-to-float v1, v1

    div-float v5, v4, v1

    invoke-static {v3, v5}, Ljava/lang/Math;->max(FF)F

    move-result v3

    .line 311
    mul-float v0, v0, v3

    mul-float v1, v1, v3

    .line 312
    iget-object v3, p0, Lio/github/ybshayu/ns/ui/WallpaperView;->dst:Landroid/graphics/RectF;

    sub-float v5, v2, v0

    const/high16 v6, 0x40000000    # 2.0f

    div-float/2addr v5, v6

    sub-float v7, v4, v1

    div-float/2addr v7, v6

    add-float/2addr v2, v0

    div-float/2addr v2, v6

    add-float/2addr v4, v1

    div-float/2addr v4, v6

    invoke-virtual {v3, v5, v7, v2, v4}, Landroid/graphics/RectF;->set(FFFF)V

    .line 313
    iget-object v0, p0, Lio/github/ybshayu/ns/ui/WallpaperView;->p:Landroid/graphics/Paint;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 314
    iget-object v0, p0, Lio/github/ybshayu/ns/ui/WallpaperView;->p:Landroid/graphics/Paint;

    const/4 v2, 0x1

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setFilterBitmap(Z)V

    .line 315
    iget-object v0, p0, Lio/github/ybshayu/ns/ui/WallpaperView;->custom:Landroid/graphics/Bitmap;

    iget-object v2, p0, Lio/github/ybshayu/ns/ui/WallpaperView;->dst:Landroid/graphics/RectF;

    iget-object v3, p0, Lio/github/ybshayu/ns/ui/WallpaperView;->p:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1, v2, v3}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 316
    const v0, 0x3e6147ae    # 0.22f

    invoke-direct {p0, p1, p2, p3, v0}, Lio/github/ybshayu/ns/ui/WallpaperView;->drawScrim(Landroid/graphics/Canvas;IIF)V

    .line 317
    return-void
.end method

.method private drawRidge(Landroid/graphics/Canvas;IIFFIF)V
    .locals 5

    .line 213
    iget-object v0, p0, Lio/github/ybshayu/ns/ui/WallpaperView;->p:Landroid/graphics/Paint;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 214
    iget-object v0, p0, Lio/github/ybshayu/ns/ui/WallpaperView;->p:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 215
    iget-object v0, p0, Lio/github/ybshayu/ns/ui/WallpaperView;->p:Landroid/graphics/Paint;

    invoke-virtual {v0, p6}, Landroid/graphics/Paint;->setColor(I)V

    .line 216
    iget-object p6, p0, Lio/github/ybshayu/ns/ui/WallpaperView;->p:Landroid/graphics/Paint;

    const/high16 v0, 0x437f0000    # 255.0f

    mul-float p7, p7, v0

    float-to-int p7, p7

    invoke-virtual {p6, p7}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 217
    nop

    .line 218
    iget-object p6, p0, Lio/github/ybshayu/ns/ui/WallpaperView;->path:Landroid/graphics/Path;

    invoke-virtual {p6}, Landroid/graphics/Path;->reset()V

    .line 219
    iget-object p6, p0, Lio/github/ybshayu/ns/ui/WallpaperView;->path:Landroid/graphics/Path;

    int-to-float p3, p3

    add-float p7, p4, p5

    mul-float p7, p7, p3

    const/4 v0, 0x0

    invoke-virtual {p6, v0, p7}, Landroid/graphics/Path;->moveTo(FF)V

    .line 220
    const/4 p6, 0x0

    :goto_0
    const/16 v1, 0x9

    if-ge p6, v1, :cond_0

    .line 221
    int-to-float v2, p2

    int-to-float v3, p6

    const/high16 v4, 0x3f000000    # 0.5f

    add-float/2addr v3, v4

    mul-float v2, v2, v3

    int-to-float v1, v1

    div-float/2addr v2, v1

    .line 222
    mul-int/lit8 v1, p6, 0x7

    rem-int/lit8 v1, v1, 0x5

    add-int/lit8 v1, v1, -0x2

    int-to-float v1, v1

    mul-float v1, v1, p5

    const/high16 v3, 0x40000000    # 2.0f

    div-float/2addr v1, v3

    sub-float v1, p4, v1

    mul-float v1, v1, p3

    .line 223
    iget-object v3, p0, Lio/github/ybshayu/ns/ui/WallpaperView;->path:Landroid/graphics/Path;

    invoke-virtual {v3, v2, v1}, Landroid/graphics/Path;->lineTo(FF)V

    .line 220
    add-int/lit8 p6, p6, 0x1

    goto :goto_0

    .line 225
    :cond_0
    iget-object p4, p0, Lio/github/ybshayu/ns/ui/WallpaperView;->path:Landroid/graphics/Path;

    int-to-float p2, p2

    invoke-virtual {p4, p2, p7}, Landroid/graphics/Path;->lineTo(FF)V

    .line 226
    iget-object p4, p0, Lio/github/ybshayu/ns/ui/WallpaperView;->path:Landroid/graphics/Path;

    invoke-virtual {p4, p2, p3}, Landroid/graphics/Path;->lineTo(FF)V

    .line 227
    iget-object p2, p0, Lio/github/ybshayu/ns/ui/WallpaperView;->path:Landroid/graphics/Path;

    invoke-virtual {p2, v0, p3}, Landroid/graphics/Path;->lineTo(FF)V

    .line 228
    iget-object p2, p0, Lio/github/ybshayu/ns/ui/WallpaperView;->path:Landroid/graphics/Path;

    invoke-virtual {p2}, Landroid/graphics/Path;->close()V

    .line 229
    iget-object p2, p0, Lio/github/ybshayu/ns/ui/WallpaperView;->path:Landroid/graphics/Path;

    iget-object p3, p0, Lio/github/ybshayu/ns/ui/WallpaperView;->p:Landroid/graphics/Paint;

    invoke-virtual {p1, p2, p3}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 230
    iget-object p1, p0, Lio/github/ybshayu/ns/ui/WallpaperView;->p:Landroid/graphics/Paint;

    const/16 p2, 0xff

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 231
    return-void
.end method

.method private drawRidgeOverSea(Landroid/graphics/Canvas;III)V
    .locals 3

    .line 235
    iget-object v0, p0, Lio/github/ybshayu/ns/ui/WallpaperView;->p:Landroid/graphics/Paint;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 236
    iget-object v0, p0, Lio/github/ybshayu/ns/ui/WallpaperView;->p:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 237
    iget-object v0, p0, Lio/github/ybshayu/ns/ui/WallpaperView;->p:Landroid/graphics/Paint;

    invoke-virtual {v0, p4}, Landroid/graphics/Paint;->setColor(I)V

    .line 238
    iget-object p4, p0, Lio/github/ybshayu/ns/ui/WallpaperView;->path:Landroid/graphics/Path;

    invoke-virtual {p4}, Landroid/graphics/Path;->reset()V

    .line 239
    iget-object p4, p0, Lio/github/ybshayu/ns/ui/WallpaperView;->path:Landroid/graphics/Path;

    int-to-float p3, p3

    const v0, 0x3f3374bc    # 0.701f

    mul-float v0, v0, p3

    const/4 v1, 0x0

    invoke-virtual {p4, v1, v0}, Landroid/graphics/Path;->moveTo(FF)V

    .line 240
    iget-object p4, p0, Lio/github/ybshayu/ns/ui/WallpaperView;->path:Landroid/graphics/Path;

    int-to-float p2, p2

    const v0, 0x3e10624e    # 0.141f

    mul-float v0, v0, p2

    const v2, 0x3f072b02    # 0.528f

    mul-float v2, v2, p3

    invoke-virtual {p4, v0, v2}, Landroid/graphics/Path;->lineTo(FF)V

    .line 241
    iget-object p4, p0, Lio/github/ybshayu/ns/ui/WallpaperView;->path:Landroid/graphics/Path;

    const v0, 0x3e883127    # 0.266f

    mul-float v0, v0, p2

    const v2, 0x3f272b02    # 0.653f

    mul-float v2, v2, p3

    invoke-virtual {p4, v0, v2}, Landroid/graphics/Path;->lineTo(FF)V

    .line 242
    iget-object p4, p0, Lio/github/ybshayu/ns/ui/WallpaperView;->path:Landroid/graphics/Path;

    const v0, 0x3ecfdf3b    # 0.406f

    mul-float v0, v0, p2

    const/high16 v2, 0x3f000000    # 0.5f

    mul-float v2, v2, p3

    invoke-virtual {p4, v0, v2}, Landroid/graphics/Path;->lineTo(FF)V

    .line 243
    iget-object p4, p0, Lio/github/ybshayu/ns/ui/WallpaperView;->path:Landroid/graphics/Path;

    const v0, 0x3f0c0831    # 0.547f

    mul-float v0, v0, p2

    const v2, 0x3f2ac083    # 0.667f

    mul-float v2, v2, p3

    invoke-virtual {p4, v0, v2}, Landroid/graphics/Path;->lineTo(FF)V

    .line 244
    iget-object p4, p0, Lio/github/ybshayu/ns/ui/WallpaperView;->path:Landroid/graphics/Path;

    const v0, 0x3f3020c5    # 0.688f

    mul-float v0, v0, p2

    const v2, 0x3f0e5604    # 0.556f

    mul-float v2, v2, p3

    invoke-virtual {p4, v0, v2}, Landroid/graphics/Path;->lineTo(FF)V

    .line 245
    iget-object p4, p0, Lio/github/ybshayu/ns/ui/WallpaperView;->path:Landroid/graphics/Path;

    const v0, 0x3f53f7cf    # 0.828f

    mul-float v0, v0, p2

    const v2, 0x3f2e5604    # 0.681f

    mul-float v2, v2, p3

    invoke-virtual {p4, v0, v2}, Landroid/graphics/Path;->lineTo(FF)V

    .line 246
    iget-object p4, p0, Lio/github/ybshayu/ns/ui/WallpaperView;->path:Landroid/graphics/Path;

    const v0, 0x3f153f7d    # 0.583f

    mul-float v0, v0, p3

    invoke-virtual {p4, p2, v0}, Landroid/graphics/Path;->lineTo(FF)V

    .line 247
    iget-object p4, p0, Lio/github/ybshayu/ns/ui/WallpaperView;->path:Landroid/graphics/Path;

    const v0, 0x3f472b02    # 0.778f

    mul-float p3, p3, v0

    invoke-virtual {p4, p2, p3}, Landroid/graphics/Path;->lineTo(FF)V

    .line 248
    iget-object p2, p0, Lio/github/ybshayu/ns/ui/WallpaperView;->path:Landroid/graphics/Path;

    invoke-virtual {p2, v1, p3}, Landroid/graphics/Path;->lineTo(FF)V

    .line 249
    iget-object p2, p0, Lio/github/ybshayu/ns/ui/WallpaperView;->path:Landroid/graphics/Path;

    invoke-virtual {p2}, Landroid/graphics/Path;->close()V

    .line 250
    iget-object p2, p0, Lio/github/ybshayu/ns/ui/WallpaperView;->path:Landroid/graphics/Path;

    iget-object p3, p0, Lio/github/ybshayu/ns/ui/WallpaperView;->p:Landroid/graphics/Paint;

    invoke-virtual {p1, p2, p3}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 251
    return-void
.end method

.method private drawScrim(Landroid/graphics/Canvas;IIF)V
    .locals 7

    .line 299
    iget-object v0, p0, Lio/github/ybshayu/ns/ui/WallpaperView;->p:Landroid/graphics/Paint;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 300
    iget-object v0, p0, Lio/github/ybshayu/ns/ui/WallpaperView;->p:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 301
    iget-object v0, p0, Lio/github/ybshayu/ns/ui/WallpaperView;->p:Landroid/graphics/Paint;

    const/high16 v1, -0x1000000

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 302
    iget-object v0, p0, Lio/github/ybshayu/ns/ui/WallpaperView;->p:Landroid/graphics/Paint;

    const/high16 v1, 0x437f0000    # 255.0f

    mul-float p4, p4, v1

    float-to-int p4, p4

    invoke-virtual {v0, p4}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 303
    int-to-float v4, p2

    int-to-float v5, p3

    iget-object v6, p0, Lio/github/ybshayu/ns/ui/WallpaperView;->p:Landroid/graphics/Paint;

    const/4 v2, 0x0

    const/4 v3, 0x0

    move-object v1, p1

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 304
    iget-object p1, p0, Lio/github/ybshayu/ns/ui/WallpaperView;->p:Landroid/graphics/Paint;

    const/16 p2, 0xff

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 305
    return-void
.end method

.method private drawSea(Landroid/graphics/Canvas;IIFIII)V
    .locals 13

    .line 203
    move-object v0, p0

    move/from16 v1, p3

    int-to-float v9, v1

    mul-float v10, p4, v9

    .line 204
    iget-object v11, v0, Lio/github/ybshayu/ns/ui/WallpaperView;->p:Landroid/graphics/Paint;

    new-instance v12, Landroid/graphics/LinearGradient;

    const/4 v1, 0x3

    new-array v6, v1, [I

    const/4 v2, 0x0

    aput p5, v6, v2

    const/4 v2, 0x1

    aput p6, v6, v2

    const/4 v2, 0x2

    aput p7, v6, v2

    new-array v7, v1, [F

    fill-array-data v7, :array_0

    sget-object v8, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/4 v2, 0x0

    const/4 v4, 0x0

    move-object v1, v12

    move v3, v10

    move v5, v9

    invoke-direct/range {v1 .. v8}, Landroid/graphics/LinearGradient;-><init>(FFFF[I[FLandroid/graphics/Shader$TileMode;)V

    invoke-virtual {v11, v12}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 206
    iget-object v1, v0, Lio/github/ybshayu/ns/ui/WallpaperView;->p:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 207
    move v1, p2

    int-to-float v1, v1

    iget-object v2, v0, Lio/github/ybshayu/ns/ui/WallpaperView;->p:Landroid/graphics/Paint;

    const/4 v3, 0x0

    move p2, v3

    move/from16 p3, v10

    move/from16 p4, v1

    move/from16 p5, v9

    move-object/from16 p6, v2

    invoke-virtual/range {p1 .. p6}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 208
    iget-object v1, v0, Lio/github/ybshayu/ns/ui/WallpaperView;->p:Landroid/graphics/Paint;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 209
    return-void

    nop

    :array_0
    .array-data 4
        0x0
        0x3e99999a    # 0.3f
        0x3f800000    # 1.0f
    .end array-data
.end method

.method private drawSky(Landroid/graphics/Canvas;II[I[F)V
    .locals 10

    .line 195
    iget-object v0, p0, Lio/github/ybshayu/ns/ui/WallpaperView;->p:Landroid/graphics/Paint;

    new-instance v9, Landroid/graphics/LinearGradient;

    int-to-float p3, p3

    sget-object v8, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    move-object v1, v9

    move v5, p3

    move-object v6, p4

    move-object v7, p5

    invoke-direct/range {v1 .. v8}, Landroid/graphics/LinearGradient;-><init>(FFFF[I[FLandroid/graphics/Shader$TileMode;)V

    invoke-virtual {v0, v9}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 196
    iget-object p4, p0, Lio/github/ybshayu/ns/ui/WallpaperView;->p:Landroid/graphics/Paint;

    sget-object p5, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {p4, p5}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 197
    int-to-float v4, p2

    iget-object v6, p0, Lio/github/ybshayu/ns/ui/WallpaperView;->p:Landroid/graphics/Paint;

    move-object v1, p1

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 198
    iget-object p1, p0, Lio/github/ybshayu/ns/ui/WallpaperView;->p:Landroid/graphics/Paint;

    const/4 p2, 0x0

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 199
    return-void
.end method

.method private drawStars(Landroid/graphics/Canvas;II)V
    .locals 7

    .line 286
    int-to-float p3, p3

    const/high16 v0, 0x44340000    # 720.0f

    div-float v0, p3, v0

    const v1, 0x3eb33333    # 0.35f

    invoke-static {v1, v0}, Ljava/lang/Math;->max(FF)F

    move-result v0

    .line 287
    iget-object v1, p0, Lio/github/ybshayu/ns/ui/WallpaperView;->p:Landroid/graphics/Paint;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 288
    iget-object v1, p0, Lio/github/ybshayu/ns/ui/WallpaperView;->p:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 289
    const/4 v1, 0x0

    :goto_0
    const/16 v2, 0x5a

    if-ge v1, v2, :cond_0

    .line 290
    iget-object v2, p0, Lio/github/ybshayu/ns/ui/WallpaperView;->starX:[F

    aget v2, v2, v1

    int-to-float v3, p2

    mul-float v2, v2, v3

    iget-object v3, p0, Lio/github/ybshayu/ns/ui/WallpaperView;->starY:[F

    aget v3, v3, v1

    mul-float v3, v3, p3

    iget-object v4, p0, Lio/github/ybshayu/ns/ui/WallpaperView;->starR:[F

    aget v4, v4, v1

    mul-float v4, v4, v0

    .line 291
    iget-object v5, p0, Lio/github/ybshayu/ns/ui/WallpaperView;->p:Landroid/graphics/Paint;

    const v6, 0x28ffffff

    invoke-virtual {v5, v6}, Landroid/graphics/Paint;->setColor(I)V

    .line 292
    const v5, 0x4019999a    # 2.4f

    mul-float v5, v5, v4

    iget-object v6, p0, Lio/github/ybshayu/ns/ui/WallpaperView;->p:Landroid/graphics/Paint;

    invoke-virtual {p1, v2, v3, v5, v6}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 293
    iget-object v5, p0, Lio/github/ybshayu/ns/ui/WallpaperView;->p:Landroid/graphics/Paint;

    const v6, -0x5f000001

    invoke-virtual {v5, v6}, Landroid/graphics/Paint;->setColor(I)V

    .line 294
    iget-object v5, p0, Lio/github/ybshayu/ns/ui/WallpaperView;->p:Landroid/graphics/Paint;

    invoke-virtual {p1, v2, v3, v4, v5}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 289
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 296
    :cond_0
    return-void
.end method

.method private drawSun(Landroid/graphics/Canvas;IIFFFIIZ)V
    .locals 16

    .line 254
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v2, p8

    move/from16 v3, p2

    int-to-float v3, v3

    mul-float v11, p4, v3

    move/from16 v4, p3

    int-to-float v4, v4

    mul-float v12, p5, v4

    mul-float v3, v3, p6

    .line 255
    iget-object v4, v0, Lio/github/ybshayu/ns/ui/WallpaperView;->p:Landroid/graphics/Paint;

    const/4 v13, 0x0

    invoke-virtual {v4, v13}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 256
    iget-object v4, v0, Lio/github/ybshayu/ns/ui/WallpaperView;->p:Landroid/graphics/Paint;

    sget-object v5, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 257
    if-eqz p9, :cond_0

    .line 258
    iget-object v14, v0, Lio/github/ybshayu/ns/ui/WallpaperView;->p:Landroid/graphics/Paint;

    new-instance v15, Landroid/graphics/RadialGradient;

    const v4, 0x40733333    # 3.8f

    mul-float v10, v3, v4

    const/4 v4, 0x3

    new-array v8, v4, [I

    const/4 v5, 0x0

    aput v2, v8, v5

    const/4 v6, 0x1

    const v7, 0xffffff

    and-int/2addr v2, v7

    aput v2, v8, v6

    const/4 v2, 0x2

    aput v5, v8, v2

    new-array v9, v4, [F

    fill-array-data v9, :array_0

    sget-object v2, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    move-object v4, v15

    move v5, v11

    move v6, v12

    move v7, v10

    move v13, v10

    move-object v10, v2

    invoke-direct/range {v4 .. v10}, Landroid/graphics/RadialGradient;-><init>(FFF[I[FLandroid/graphics/Shader$TileMode;)V

    invoke-virtual {v14, v15}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 261
    iget-object v2, v0, Lio/github/ybshayu/ns/ui/WallpaperView;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v11, v12, v13, v2}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 262
    iget-object v2, v0, Lio/github/ybshayu/ns/ui/WallpaperView;->p:Landroid/graphics/Paint;

    const/4 v4, 0x0

    invoke-virtual {v2, v4}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    goto :goto_0

    .line 264
    :cond_0
    iget-object v4, v0, Lio/github/ybshayu/ns/ui/WallpaperView;->p:Landroid/graphics/Paint;

    invoke-virtual {v4, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 265
    const v2, 0x40266666    # 2.6f

    mul-float v2, v2, v3

    iget-object v4, v0, Lio/github/ybshayu/ns/ui/WallpaperView;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v11, v12, v2, v4}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 267
    :goto_0
    iget-object v2, v0, Lio/github/ybshayu/ns/ui/WallpaperView;->p:Landroid/graphics/Paint;

    move/from16 v4, p7

    invoke-virtual {v2, v4}, Landroid/graphics/Paint;->setColor(I)V

    .line 268
    if-eqz p9, :cond_1

    const v2, 0x3e851eb8    # 0.26f

    goto :goto_1

    :cond_1
    const/high16 v2, 0x3f800000    # 1.0f

    :goto_1
    mul-float v3, v3, v2

    iget-object v2, v0, Lio/github/ybshayu/ns/ui/WallpaperView;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v11, v12, v3, v2}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 269
    return-void

    nop

    :array_0
    .array-data 4
        0x0
        0x3eb33333    # 0.35f
        0x3f800000    # 1.0f
    .end array-data
.end method

.method private drawSunReflection(Landroid/graphics/Canvas;IIFFF)V
    .locals 5

    .line 272
    iget-object v0, p0, Lio/github/ybshayu/ns/ui/WallpaperView;->p:Landroid/graphics/Paint;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 273
    iget-object v0, p0, Lio/github/ybshayu/ns/ui/WallpaperView;->p:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 274
    int-to-float p2, p2

    mul-float p4, p4, p2

    .line 275
    iget-object v0, p0, Lio/github/ybshayu/ns/ui/WallpaperView;->p:Landroid/graphics/Paint;

    const v1, 0x59ffbf78

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 276
    iget-object v0, p0, Lio/github/ybshayu/ns/ui/WallpaperView;->rect:Landroid/graphics/RectF;

    const v1, 0x3d8f5c29    # 0.07f

    mul-float v1, v1, p2

    sub-float v2, p4, v1

    int-to-float p3, p3

    mul-float v3, p3, p6

    mul-float p5, p5, p3

    sub-float/2addr p5, v3

    const v4, 0x3ee66666    # 0.45f

    mul-float p5, p5, v4

    add-float/2addr v3, p5

    add-float/2addr v1, p4

    const p5, 0x3d75c28f    # 0.06f

    add-float/2addr p5, p6

    mul-float p5, p5, p3

    invoke-virtual {v0, v2, v3, v1, p5}, Landroid/graphics/RectF;->set(FFFF)V

    .line 278
    iget-object p5, p0, Lio/github/ybshayu/ns/ui/WallpaperView;->rect:Landroid/graphics/RectF;

    iget-object v0, p0, Lio/github/ybshayu/ns/ui/WallpaperView;->p:Landroid/graphics/Paint;

    invoke-virtual {p1, p5, v0}, Landroid/graphics/Canvas;->drawOval(Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 279
    iget-object p5, p0, Lio/github/ybshayu/ns/ui/WallpaperView;->p:Landroid/graphics/Paint;

    const v0, 0x2eff9d5c

    invoke-virtual {p5, v0}, Landroid/graphics/Paint;->setColor(I)V

    .line 280
    iget-object p5, p0, Lio/github/ybshayu/ns/ui/WallpaperView;->rect:Landroid/graphics/RectF;

    const v0, 0x3dd0e560    # 0.102f

    mul-float p2, p2, v0

    sub-float v0, p4, p2

    const v1, 0x3db851ec    # 0.09f

    add-float/2addr v1, p6

    mul-float v1, v1, p3

    add-float/2addr p4, p2

    const p2, 0x3e19999a    # 0.15f

    add-float/2addr p6, p2

    mul-float p3, p3, p6

    invoke-virtual {p5, v0, v1, p4, p3}, Landroid/graphics/RectF;->set(FFFF)V

    .line 281
    iget-object p2, p0, Lio/github/ybshayu/ns/ui/WallpaperView;->rect:Landroid/graphics/RectF;

    iget-object p3, p0, Lio/github/ybshayu/ns/ui/WallpaperView;->p:Landroid/graphics/Paint;

    invoke-virtual {p1, p2, p3}, Landroid/graphics/Canvas;->drawOval(Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 282
    return-void
.end method

.method public static isNightPreset(I)Z
    .locals 1

    .line 114
    const/4 v0, 0x3

    if-lt p0, v0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method


# virtual methods
.method public isCustom()Z
    .locals 1

    .line 91
    iget-object v0, p0, Lio/github/ybshayu/ns/ui/WallpaperView;->custom:Landroid/graphics/Bitmap;

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 13

    .line 119
    invoke-direct {p0, p1}, Lio/github/ybshayu/ns/ui/WallpaperView;->drawBg(Landroid/graphics/Canvas;)V

    .line 120
    invoke-virtual {p0}, Lio/github/ybshayu/ns/ui/WallpaperView;->getWidth()I

    move-result v0

    invoke-virtual {p0}, Lio/github/ybshayu/ns/ui/WallpaperView;->getHeight()I

    move-result v1

    .line 121
    iget v2, p0, Lio/github/ybshayu/ns/ui/WallpaperView;->topScrim:F

    const v3, 0x3c75c28f    # 0.015f

    cmpl-float v3, v2, v3

    if-lez v3, :cond_0

    if-lez v0, :cond_0

    if-lez v1, :cond_0

    .line 124
    int-to-float v1, v1

    const/high16 v3, 0x42c00000    # 96.0f

    mul-float v1, v1, v3

    const/high16 v3, 0x44340000    # 720.0f

    div-float/2addr v1, v3

    .line 125
    const/high16 v3, 0x437f0000    # 255.0f

    mul-float v2, v2, v3

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    .line 126
    iget-object v3, p0, Lio/github/ybshayu/ns/ui/WallpaperView;->scrimP:Landroid/graphics/Paint;

    new-instance v12, Landroid/graphics/LinearGradient;

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v4, 0x3

    new-array v9, v4, [I

    .line 127
    const/4 v8, 0x0

    invoke-static {v2, v8, v8, v8}, Landroid/graphics/Color;->argb(IIII)I

    move-result v10

    aput v10, v9, v8

    const/4 v10, 0x1

    invoke-static {v2, v8, v8, v8}, Landroid/graphics/Color;->argb(IIII)I

    move-result v2

    aput v2, v9, v10

    const/4 v2, 0x2

    .line 128
    invoke-static {v8, v8, v8, v8}, Landroid/graphics/Color;->argb(IIII)I

    move-result v8

    aput v8, v9, v2

    new-array v10, v4, [F

    fill-array-data v10, :array_0

    sget-object v11, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    move-object v4, v12

    move v8, v1

    invoke-direct/range {v4 .. v11}, Landroid/graphics/LinearGradient;-><init>(FFFF[I[FLandroid/graphics/Shader$TileMode;)V

    .line 126
    invoke-virtual {v3, v12}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 131
    int-to-float v7, v0

    iget-object v9, p0, Lio/github/ybshayu/ns/ui/WallpaperView;->scrimP:Landroid/graphics/Paint;

    move-object v4, p1

    invoke-virtual/range {v4 .. v9}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 132
    iget-object p1, p0, Lio/github/ybshayu/ns/ui/WallpaperView;->scrimP:Landroid/graphics/Paint;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 134
    :cond_0
    return-void

    :array_0
    .array-data 4
        0x0
        0x3f1eb852    # 0.62f
        0x3f800000    # 1.0f
    .end array-data
.end method

.method public preset()I
    .locals 1

    .line 81
    iget v0, p0, Lio/github/ybshayu/ns/ui/WallpaperView;->preset:I

    return v0
.end method

.method public setCustom(Landroid/graphics/Bitmap;)V
    .locals 0

    .line 86
    iput-object p1, p0, Lio/github/ybshayu/ns/ui/WallpaperView;->custom:Landroid/graphics/Bitmap;

    .line 87
    invoke-virtual {p0}, Lio/github/ybshayu/ns/ui/WallpaperView;->invalidate()V

    .line 88
    return-void
.end method

.method public setPreset(I)V
    .locals 1

    .line 73
    if-ltz p1, :cond_2

    const/4 v0, 0x4

    if-le p1, v0, :cond_0

    goto :goto_0

    .line 74
    :cond_0
    iget v0, p0, Lio/github/ybshayu/ns/ui/WallpaperView;->preset:I

    if-ne v0, p1, :cond_1

    iget-object v0, p0, Lio/github/ybshayu/ns/ui/WallpaperView;->custom:Landroid/graphics/Bitmap;

    if-nez v0, :cond_1

    return-void

    .line 75
    :cond_1
    iput p1, p0, Lio/github/ybshayu/ns/ui/WallpaperView;->preset:I

    .line 76
    const/4 p1, 0x0

    iput-object p1, p0, Lio/github/ybshayu/ns/ui/WallpaperView;->custom:Landroid/graphics/Bitmap;

    .line 77
    invoke-virtual {p0}, Lio/github/ybshayu/ns/ui/WallpaperView;->invalidate()V

    .line 78
    return-void

    .line 73
    :cond_2
    :goto_0
    return-void
.end method

.method public setTopScrim(F)V
    .locals 2

    .line 106
    const/4 v0, 0x0

    cmpg-float v1, p1, v0

    if-gez v1, :cond_0

    const/4 p1, 0x0

    .line 107
    :cond_0
    const v0, 0x3f19999a    # 0.6f

    cmpl-float v1, p1, v0

    if-lez v1, :cond_1

    const p1, 0x3f19999a    # 0.6f

    .line 108
    :cond_1
    iget v0, p0, Lio/github/ybshayu/ns/ui/WallpaperView;->topScrim:F

    sub-float v0, p1, v0

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    const v1, 0x3ba3d70a    # 0.005f

    cmpg-float v0, v0, v1

    if-gez v0, :cond_2

    return-void

    .line 109
    :cond_2
    iput p1, p0, Lio/github/ybshayu/ns/ui/WallpaperView;->topScrim:F

    .line 110
    invoke-virtual {p0}, Lio/github/ybshayu/ns/ui/WallpaperView;->invalidate()V

    .line 111
    return-void
.end method
