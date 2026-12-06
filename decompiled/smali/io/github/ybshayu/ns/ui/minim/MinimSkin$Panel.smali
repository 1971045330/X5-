.class final Lio/github/ybshayu/ns/ui/minim/MinimSkin$Panel;
.super Landroid/graphics/drawable/Drawable;
.source "MinimSkin.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lio/github/ybshayu/ns/ui/minim/MinimSkin;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Panel"
.end annotation


# instance fields
.field private final m:Landroid/graphics/Paint;

.field private final p:Landroid/graphics/Paint;

.field private final path:Landroid/graphics/Path;


# direct methods
.method private constructor <init>()V
    .locals 2

    .line 160
    invoke-direct {p0}, Landroid/graphics/drawable/Drawable;-><init>()V

    .line 162
    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lio/github/ybshayu/ns/ui/minim/MinimSkin$Panel;->p:Landroid/graphics/Paint;

    .line 163
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lio/github/ybshayu/ns/ui/minim/MinimSkin$Panel;->m:Landroid/graphics/Paint;

    .line 164
    new-instance v0, Landroid/graphics/Path;

    invoke-direct {v0}, Landroid/graphics/Path;-><init>()V

    iput-object v0, p0, Lio/github/ybshayu/ns/ui/minim/MinimSkin$Panel;->path:Landroid/graphics/Path;

    return-void
.end method

.method synthetic constructor <init>(Lio/github/ybshayu/ns/ui/minim/MinimSkin$1;)V
    .locals 0

    .line 160
    invoke-direct {p0}, Lio/github/ybshayu/ns/ui/minim/MinimSkin$Panel;-><init>()V

    return-void
.end method


# virtual methods
.method public draw(Landroid/graphics/Canvas;)V
    .locals 14

    .line 168
    invoke-virtual {p0}, Lio/github/ybshayu/ns/ui/minim/MinimSkin$Panel;->getBounds()Landroid/graphics/Rect;

    move-result-object v0

    .line 169
    invoke-virtual {v0}, Landroid/graphics/Rect;->width()I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {v0}, Landroid/graphics/Rect;->height()I

    move-result v2

    int-to-float v2, v2

    .line 170
    const/4 v3, 0x0

    cmpg-float v4, v1, v3

    if-lez v4, :cond_6

    cmpg-float v3, v2, v3

    if-gtz v3, :cond_0

    goto/16 :goto_5

    .line 171
    :cond_0
    invoke-static {}, Lio/github/ybshayu/ns/ui/minim/MinimSkin;->night()Z

    move-result v3

    .line 178
    iget-object v4, p0, Lio/github/ybshayu/ns/ui/minim/MinimSkin$Panel;->p:Landroid/graphics/Paint;

    new-instance v13, Landroid/graphics/LinearGradient;

    const/4 v6, 0x0

    iget v5, v0, Landroid/graphics/Rect;->top:I

    int-to-float v7, v5

    const/4 v8, 0x0

    iget v5, v0, Landroid/graphics/Rect;->top:I

    int-to-float v5, v5

    add-float v9, v5, v2

    const/4 v5, 0x3

    new-array v10, v5, [I

    const/4 v11, 0x0

    .line 180
    if-eqz v3, :cond_1

    const v12, -0xebe4d9

    goto :goto_0

    :cond_1
    const v12, -0x381b150e

    :goto_0
    aput v12, v10, v11

    const/4 v11, 0x1

    .line 181
    if-eqz v3, :cond_2

    const v12, -0xede7dc

    goto :goto_1

    :cond_2
    const v12, -0x2e1b150e

    :goto_1
    aput v12, v10, v11

    const/4 v11, 0x2

    .line 182
    if-eqz v3, :cond_3

    const v12, -0xf0ebe2

    goto :goto_2

    :cond_3
    const v12, -0x261b150e

    :goto_2
    aput v12, v10, v11

    new-array v11, v5, [F

    fill-array-data v11, :array_0

    sget-object v12, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    move-object v5, v13

    invoke-direct/range {v5 .. v12}, Landroid/graphics/LinearGradient;-><init>(FFFF[I[FLandroid/graphics/Shader$TileMode;)V

    .line 178
    invoke-virtual {v4, v13}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 185
    iget v4, v0, Landroid/graphics/Rect;->left:I

    int-to-float v6, v4

    iget v4, v0, Landroid/graphics/Rect;->top:I

    int-to-float v7, v4

    iget v4, v0, Landroid/graphics/Rect;->right:I

    int-to-float v8, v4

    iget v4, v0, Landroid/graphics/Rect;->bottom:I

    int-to-float v9, v4

    iget-object v10, p0, Lio/github/ybshayu/ns/ui/minim/MinimSkin$Panel;->p:Landroid/graphics/Paint;

    move-object v5, p1

    invoke-virtual/range {v5 .. v10}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 186
    iget-object v4, p0, Lio/github/ybshayu/ns/ui/minim/MinimSkin$Panel;->p:Landroid/graphics/Paint;

    const/4 v5, 0x0

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 188
    const v4, 0x3e851eb8    # 0.26f

    mul-float v2, v2, v4

    .line 191
    iget-object v4, p0, Lio/github/ybshayu/ns/ui/minim/MinimSkin$Panel;->m:Landroid/graphics/Paint;

    if-eqz v3, :cond_4

    const v5, 0x1fffffff

    goto :goto_3

    :cond_4
    const v5, 0x38ffffff

    :goto_3
    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setColor(I)V

    .line 192
    iget-object v4, p0, Lio/github/ybshayu/ns/ui/minim/MinimSkin$Panel;->path:Landroid/graphics/Path;

    invoke-virtual {v4}, Landroid/graphics/Path;->reset()V

    .line 193
    iget-object v4, p0, Lio/github/ybshayu/ns/ui/minim/MinimSkin$Panel;->path:Landroid/graphics/Path;

    iget v5, v0, Landroid/graphics/Rect;->left:I

    int-to-float v5, v5

    iget v6, v0, Landroid/graphics/Rect;->top:I

    int-to-float v6, v6

    const v7, 0x3f0f5c29    # 0.56f

    mul-float v8, v2, v7

    add-float/2addr v6, v8

    invoke-virtual {v4, v5, v6}, Landroid/graphics/Path;->moveTo(FF)V

    .line 194
    iget-object v4, p0, Lio/github/ybshayu/ns/ui/minim/MinimSkin$Panel;->path:Landroid/graphics/Path;

    iget v5, v0, Landroid/graphics/Rect;->left:I

    int-to-float v5, v5

    const v6, 0x3e428f5c    # 0.19f

    mul-float v6, v6, v1

    add-float/2addr v5, v6

    iget v6, v0, Landroid/graphics/Rect;->top:I

    int-to-float v6, v6

    const v8, 0x3e8f5c29    # 0.28f

    mul-float v9, v2, v8

    add-float/2addr v6, v9

    iget v9, v0, Landroid/graphics/Rect;->left:I

    int-to-float v9, v9

    const v10, 0x3ed1eb85    # 0.41f

    mul-float v11, v1, v10

    add-float/2addr v9, v11

    iget v11, v0, Landroid/graphics/Rect;->top:I

    int-to-float v11, v11

    const v12, 0x3efae148    # 0.49f

    mul-float v12, v12, v2

    add-float/2addr v11, v12

    invoke-virtual {v4, v5, v6, v9, v11}, Landroid/graphics/Path;->quadTo(FFFF)V

    .line 196
    iget-object v4, p0, Lio/github/ybshayu/ns/ui/minim/MinimSkin$Panel;->path:Landroid/graphics/Path;

    iget v5, v0, Landroid/graphics/Rect;->left:I

    int-to-float v5, v5

    const v6, 0x3f28f5c3    # 0.66f

    mul-float v6, v6, v1

    add-float/2addr v5, v6

    iget v6, v0, Landroid/graphics/Rect;->top:I

    int-to-float v6, v6

    const v9, 0x3f3851ec    # 0.72f

    mul-float v9, v9, v2

    add-float/2addr v6, v9

    iget v9, v0, Landroid/graphics/Rect;->right:I

    int-to-float v9, v9

    iget v11, v0, Landroid/graphics/Rect;->top:I

    int-to-float v11, v11

    mul-float v10, v10, v2

    add-float/2addr v11, v10

    invoke-virtual {v4, v5, v6, v9, v11}, Landroid/graphics/Path;->quadTo(FFFF)V

    .line 198
    iget-object v4, p0, Lio/github/ybshayu/ns/ui/minim/MinimSkin$Panel;->path:Landroid/graphics/Path;

    iget v5, v0, Landroid/graphics/Rect;->right:I

    int-to-float v5, v5

    iget v6, v0, Landroid/graphics/Rect;->top:I

    int-to-float v6, v6

    invoke-virtual {v4, v5, v6}, Landroid/graphics/Path;->lineTo(FF)V

    .line 199
    iget-object v4, p0, Lio/github/ybshayu/ns/ui/minim/MinimSkin$Panel;->path:Landroid/graphics/Path;

    iget v5, v0, Landroid/graphics/Rect;->left:I

    int-to-float v5, v5

    iget v6, v0, Landroid/graphics/Rect;->top:I

    int-to-float v6, v6

    invoke-virtual {v4, v5, v6}, Landroid/graphics/Path;->lineTo(FF)V

    .line 200
    iget-object v4, p0, Lio/github/ybshayu/ns/ui/minim/MinimSkin$Panel;->path:Landroid/graphics/Path;

    invoke-virtual {v4}, Landroid/graphics/Path;->close()V

    .line 201
    iget-object v4, p0, Lio/github/ybshayu/ns/ui/minim/MinimSkin$Panel;->path:Landroid/graphics/Path;

    iget-object v5, p0, Lio/github/ybshayu/ns/ui/minim/MinimSkin$Panel;->m:Landroid/graphics/Paint;

    invoke-virtual {p1, v4, v5}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 204
    iget-object v4, p0, Lio/github/ybshayu/ns/ui/minim/MinimSkin$Panel;->m:Landroid/graphics/Paint;

    if-eqz v3, :cond_5

    const v3, 0xfa0b9d7

    goto :goto_4

    :cond_5
    const v3, 0x1aa0b9d7

    :goto_4
    invoke-virtual {v4, v3}, Landroid/graphics/Paint;->setColor(I)V

    .line 205
    iget-object v3, p0, Lio/github/ybshayu/ns/ui/minim/MinimSkin$Panel;->path:Landroid/graphics/Path;

    invoke-virtual {v3}, Landroid/graphics/Path;->reset()V

    .line 206
    iget-object v3, p0, Lio/github/ybshayu/ns/ui/minim/MinimSkin$Panel;->path:Landroid/graphics/Path;

    iget v4, v0, Landroid/graphics/Rect;->left:I

    int-to-float v4, v4

    iget v5, v0, Landroid/graphics/Rect;->top:I

    int-to-float v5, v5

    const v6, 0x3f47ae14    # 0.78f

    mul-float v6, v6, v2

    add-float/2addr v5, v6

    invoke-virtual {v3, v4, v5}, Landroid/graphics/Path;->moveTo(FF)V

    .line 207
    iget-object v3, p0, Lio/github/ybshayu/ns/ui/minim/MinimSkin$Panel;->path:Landroid/graphics/Path;

    iget v4, v0, Landroid/graphics/Rect;->left:I

    int-to-float v4, v4

    mul-float v8, v8, v1

    add-float/2addr v4, v8

    iget v5, v0, Landroid/graphics/Rect;->top:I

    int-to-float v5, v5

    const v6, 0x3f051eb8    # 0.52f

    mul-float v6, v6, v2

    add-float/2addr v5, v6

    iget v6, v0, Landroid/graphics/Rect;->left:I

    int-to-float v6, v6

    mul-float v7, v7, v1

    add-float/2addr v6, v7

    iget v7, v0, Landroid/graphics/Rect;->top:I

    int-to-float v7, v7

    const v8, 0x3f2e147b    # 0.68f

    mul-float v8, v8, v2

    add-float/2addr v7, v8

    invoke-virtual {v3, v4, v5, v6, v7}, Landroid/graphics/Path;->quadTo(FFFF)V

    .line 209
    iget-object v3, p0, Lio/github/ybshayu/ns/ui/minim/MinimSkin$Panel;->path:Landroid/graphics/Path;

    iget v4, v0, Landroid/graphics/Rect;->left:I

    int-to-float v4, v4

    const v5, 0x3f4ccccd    # 0.8f

    mul-float v1, v1, v5

    add-float/2addr v4, v1

    iget v1, v0, Landroid/graphics/Rect;->top:I

    int-to-float v1, v1

    const v5, 0x3f570a3d    # 0.84f

    mul-float v5, v5, v2

    add-float/2addr v1, v5

    iget v5, v0, Landroid/graphics/Rect;->right:I

    int-to-float v5, v5

    iget v6, v0, Landroid/graphics/Rect;->top:I

    int-to-float v6, v6

    const v7, 0x3f147ae1    # 0.58f

    mul-float v2, v2, v7

    add-float/2addr v6, v2

    invoke-virtual {v3, v4, v1, v5, v6}, Landroid/graphics/Path;->quadTo(FFFF)V

    .line 211
    iget-object v1, p0, Lio/github/ybshayu/ns/ui/minim/MinimSkin$Panel;->path:Landroid/graphics/Path;

    iget v2, v0, Landroid/graphics/Rect;->right:I

    int-to-float v2, v2

    iget v3, v0, Landroid/graphics/Rect;->top:I

    int-to-float v3, v3

    invoke-virtual {v1, v2, v3}, Landroid/graphics/Path;->lineTo(FF)V

    .line 212
    iget-object v1, p0, Lio/github/ybshayu/ns/ui/minim/MinimSkin$Panel;->path:Landroid/graphics/Path;

    iget v2, v0, Landroid/graphics/Rect;->left:I

    int-to-float v2, v2

    iget v0, v0, Landroid/graphics/Rect;->top:I

    int-to-float v0, v0

    invoke-virtual {v1, v2, v0}, Landroid/graphics/Path;->lineTo(FF)V

    .line 213
    iget-object v0, p0, Lio/github/ybshayu/ns/ui/minim/MinimSkin$Panel;->path:Landroid/graphics/Path;

    invoke-virtual {v0}, Landroid/graphics/Path;->close()V

    .line 214
    iget-object v0, p0, Lio/github/ybshayu/ns/ui/minim/MinimSkin$Panel;->path:Landroid/graphics/Path;

    iget-object v1, p0, Lio/github/ybshayu/ns/ui/minim/MinimSkin$Panel;->m:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 215
    return-void

    .line 170
    :cond_6
    :goto_5
    return-void

    :array_0
    .array-data 4
        0x0
        0x3e75c28f    # 0.24f
        0x3f0ccccd    # 0.55f
    .end array-data
.end method

.method public getOpacity()I
    .locals 1

    .line 227
    const/4 v0, -0x3

    return v0
.end method

.method public setAlpha(I)V
    .locals 0

    .line 219
    return-void
.end method

.method public setColorFilter(Landroid/graphics/ColorFilter;)V
    .locals 0

    .line 223
    return-void
.end method
