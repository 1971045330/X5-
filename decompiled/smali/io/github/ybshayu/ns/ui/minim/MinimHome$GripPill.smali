.class final Lio/github/ybshayu/ns/ui/minim/MinimHome$GripPill;
.super Landroid/view/View;
.source "MinimHome.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lio/github/ybshayu/ns/ui/minim/MinimHome;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "GripPill"
.end annotation


# instance fields
.field private final p:Landroid/graphics/Paint;

.field private final rect:Landroid/graphics/RectF;


# direct methods
.method constructor <init>(Landroid/content/Context;)V
    .locals 1

    .line 288
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 284
    new-instance p1, Landroid/graphics/Paint;

    const/4 v0, 0x1

    invoke-direct {p1, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lio/github/ybshayu/ns/ui/minim/MinimHome$GripPill;->p:Landroid/graphics/Paint;

    .line 285
    new-instance p1, Landroid/graphics/RectF;

    invoke-direct {p1}, Landroid/graphics/RectF;-><init>()V

    iput-object p1, p0, Lio/github/ybshayu/ns/ui/minim/MinimHome$GripPill;->rect:Landroid/graphics/RectF;

    .line 289
    const/4 p1, 0x0

    invoke-virtual {p0, v0, p1}, Lio/github/ybshayu/ns/ui/minim/MinimHome$GripPill;->setLayerType(ILandroid/graphics/Paint;)V

    .line 290
    return-void
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 7

    .line 294
    nop

    .line 295
    invoke-virtual {p0}, Lio/github/ybshayu/ns/ui/minim/MinimHome$GripPill;->getWidth()I

    move-result v0

    int-to-float v0, v0

    const/high16 v1, 0x41a00000    # 20.0f

    sub-float/2addr v0, v1

    invoke-virtual {p0}, Lio/github/ybshayu/ns/ui/minim/MinimHome$GripPill;->getHeight()I

    move-result v2

    int-to-float v2, v2

    sub-float/2addr v2, v1

    const/high16 v1, 0x40000000    # 2.0f

    div-float v1, v0, v1

    .line 296
    iget-object v3, p0, Lio/github/ybshayu/ns/ui/minim/MinimHome$GripPill;->p:Landroid/graphics/Paint;

    invoke-static {}, Lio/github/ybshayu/ns/ui/minim/MinimSkin;->pill()I

    move-result v4

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setColor(I)V

    .line 297
    invoke-static {}, Lio/github/ybshayu/ns/ui/minim/MinimSkin;->night()Z

    move-result v3

    if-eqz v3, :cond_0

    .line 298
    iget-object v3, p0, Lio/github/ybshayu/ns/ui/minim/MinimHome$GripPill;->p:Landroid/graphics/Paint;

    invoke-virtual {v3}, Landroid/graphics/Paint;->clearShadowLayer()V

    goto :goto_0

    .line 301
    :cond_0
    iget-object v3, p0, Lio/github/ybshayu/ns/ui/minim/MinimHome$GripPill;->p:Landroid/graphics/Paint;

    const/high16 v4, 0x41000000    # 8.0f

    const v5, 0x402b3442

    const/4 v6, 0x0

    invoke-virtual {v3, v4, v6, v6, v5}, Landroid/graphics/Paint;->setShadowLayer(FFFI)V

    .line 303
    :goto_0
    iget-object v3, p0, Lio/github/ybshayu/ns/ui/minim/MinimHome$GripPill;->rect:Landroid/graphics/RectF;

    const/high16 v4, 0x41200000    # 10.0f

    add-float/2addr v0, v4

    add-float/2addr v2, v4

    invoke-virtual {v3, v4, v4, v0, v2}, Landroid/graphics/RectF;->set(FFFF)V

    .line 304
    iget-object v0, p0, Lio/github/ybshayu/ns/ui/minim/MinimHome$GripPill;->rect:Landroid/graphics/RectF;

    iget-object v2, p0, Lio/github/ybshayu/ns/ui/minim/MinimHome$GripPill;->p:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1, v1, v2}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 305
    return-void
.end method
