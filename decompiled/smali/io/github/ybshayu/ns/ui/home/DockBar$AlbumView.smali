.class Lio/github/ybshayu/ns/ui/home/DockBar$AlbumView;
.super Landroid/view/View;
.source "DockBar.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lio/github/ybshayu/ns/ui/home/DockBar;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "AlbumView"
.end annotation


# instance fields
.field private final p:Landroid/graphics/Paint;

.field private final r:Landroid/graphics/RectF;


# direct methods
.method constructor <init>(Landroid/content/Context;)V
    .locals 1

    .line 241
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 237
    new-instance p1, Landroid/graphics/Paint;

    const/4 v0, 0x1

    invoke-direct {p1, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lio/github/ybshayu/ns/ui/home/DockBar$AlbumView;->p:Landroid/graphics/Paint;

    .line 238
    new-instance p1, Landroid/graphics/RectF;

    invoke-direct {p1}, Landroid/graphics/RectF;-><init>()V

    iput-object p1, p0, Lio/github/ybshayu/ns/ui/home/DockBar$AlbumView;->r:Landroid/graphics/RectF;

    .line 242
    return-void
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 12

    .line 246
    invoke-virtual {p0}, Lio/github/ybshayu/ns/ui/home/DockBar$AlbumView;->getWidth()I

    move-result v0

    invoke-virtual {p0}, Lio/github/ybshayu/ns/ui/home/DockBar$AlbumView;->getHeight()I

    move-result v1

    .line 247
    iget-object v2, p0, Lio/github/ybshayu/ns/ui/home/DockBar$AlbumView;->r:Landroid/graphics/RectF;

    int-to-float v0, v0

    int-to-float v1, v1

    const/4 v3, 0x0

    invoke-virtual {v2, v3, v3, v0, v1}, Landroid/graphics/RectF;->set(FFFF)V

    .line 248
    iget-object v2, p0, Lio/github/ybshayu/ns/ui/home/DockBar$AlbumView;->p:Landroid/graphics/Paint;

    new-instance v11, Landroid/graphics/LinearGradient;

    const/4 v3, 0x3

    new-array v8, v3, [I

    fill-array-data v8, :array_0

    new-array v9, v3, [F

    fill-array-data v9, :array_1

    sget-object v10, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/4 v4, 0x0

    const/4 v5, 0x0

    move-object v3, v11

    move v6, v0

    move v7, v1

    invoke-direct/range {v3 .. v10}, Landroid/graphics/LinearGradient;-><init>(FFFF[I[FLandroid/graphics/Shader$TileMode;)V

    invoke-virtual {v2, v11}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 251
    iget-object v2, p0, Lio/github/ybshayu/ns/ui/home/DockBar$AlbumView;->r:Landroid/graphics/RectF;

    iget-object v3, p0, Lio/github/ybshayu/ns/ui/home/DockBar$AlbumView;->p:Landroid/graphics/Paint;

    const/high16 v4, 0x41400000    # 12.0f

    invoke-virtual {p1, v2, v4, v4, v3}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 252
    iget-object v2, p0, Lio/github/ybshayu/ns/ui/home/DockBar$AlbumView;->p:Landroid/graphics/Paint;

    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 253
    iget-object v2, p0, Lio/github/ybshayu/ns/ui/home/DockBar$AlbumView;->p:Landroid/graphics/Paint;

    sget-object v3, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 254
    iget-object v2, p0, Lio/github/ybshayu/ns/ui/home/DockBar$AlbumView;->p:Landroid/graphics/Paint;

    const/high16 v3, 0x40000000    # 2.0f

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 255
    iget-object v2, p0, Lio/github/ybshayu/ns/ui/home/DockBar$AlbumView;->p:Landroid/graphics/Paint;

    const v4, 0x40ffffff    # 7.9999995f

    invoke-virtual {v2, v4}, Landroid/graphics/Paint;->setColor(I)V

    .line 256
    div-float v2, v0, v3

    div-float/2addr v1, v3

    .line 257
    const v3, 0x3e570a3d    # 0.21f

    mul-float v3, v3, v0

    iget-object v4, p0, Lio/github/ybshayu/ns/ui/home/DockBar$AlbumView;->p:Landroid/graphics/Paint;

    invoke-virtual {p1, v2, v1, v3, v4}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 258
    iget-object v3, p0, Lio/github/ybshayu/ns/ui/home/DockBar$AlbumView;->p:Landroid/graphics/Paint;

    const v4, 0x2effffff

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setColor(I)V

    .line 259
    const v3, 0x3eae147b    # 0.34f

    mul-float v0, v0, v3

    iget-object v3, p0, Lio/github/ybshayu/ns/ui/home/DockBar$AlbumView;->p:Landroid/graphics/Paint;

    invoke-virtual {p1, v2, v1, v0, v3}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 260
    iget-object p1, p0, Lio/github/ybshayu/ns/ui/home/DockBar$AlbumView;->p:Landroid/graphics/Paint;

    sget-object v0, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 261
    return-void

    :array_0
    .array-data 4
        -0xe2c5a1
        -0xb3e26b
        -0x608516
    .end array-data

    :array_1
    .array-data 4
        0x0
        0x3f0ccccd    # 0.55f
        0x3f800000    # 1.0f
    .end array-data
.end method
