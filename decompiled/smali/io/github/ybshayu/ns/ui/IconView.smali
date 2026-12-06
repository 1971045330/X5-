.class public Lio/github/ybshayu/ns/ui/IconView;
.super Landroid/view/View;
.source "IconView.java"


# instance fields
.field private final paint:Landroid/graphics/Paint;

.field private final path:Landroid/graphics/Path;

.field private strokeW:F

.field private vh:F

.field private vw:F


# direct methods
.method public constructor <init>(Landroid/content/Context;Ljava/lang/String;FFF)V
    .locals 1

    .line 16
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 11
    new-instance p1, Landroid/graphics/Path;

    invoke-direct {p1}, Landroid/graphics/Path;-><init>()V

    iput-object p1, p0, Lio/github/ybshayu/ns/ui/IconView;->path:Landroid/graphics/Path;

    .line 12
    new-instance p1, Landroid/graphics/Paint;

    const/4 v0, 0x1

    invoke-direct {p1, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lio/github/ybshayu/ns/ui/IconView;->paint:Landroid/graphics/Paint;

    .line 17
    if-eqz p2, :cond_0

    .line 18
    iget-object p1, p0, Lio/github/ybshayu/ns/ui/IconView;->path:Landroid/graphics/Path;

    invoke-static {p2}, Lio/github/ybshayu/ns/ui/PathParser;->parse(Ljava/lang/String;)Landroid/graphics/Path;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/graphics/Path;->set(Landroid/graphics/Path;)V

    .line 20
    :cond_0
    iput p3, p0, Lio/github/ybshayu/ns/ui/IconView;->vw:F

    .line 21
    iput p4, p0, Lio/github/ybshayu/ns/ui/IconView;->vh:F

    .line 22
    iput p5, p0, Lio/github/ybshayu/ns/ui/IconView;->strokeW:F

    .line 23
    iget-object p1, p0, Lio/github/ybshayu/ns/ui/IconView;->paint:Landroid/graphics/Paint;

    sget-object p2, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 24
    iget-object p1, p0, Lio/github/ybshayu/ns/ui/IconView;->paint:Landroid/graphics/Paint;

    sget-object p2, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    .line 25
    iget-object p1, p0, Lio/github/ybshayu/ns/ui/IconView;->paint:Landroid/graphics/Paint;

    sget-object p2, Landroid/graphics/Paint$Join;->ROUND:Landroid/graphics/Paint$Join;

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setStrokeJoin(Landroid/graphics/Paint$Join;)V

    .line 26
    iget-object p1, p0, Lio/github/ybshayu/ns/ui/IconView;->paint:Landroid/graphics/Paint;

    const/high16 p2, -0x1000000

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setColor(I)V

    .line 27
    return-void
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 5

    .line 49
    iget v0, p0, Lio/github/ybshayu/ns/ui/IconView;->vw:F

    const/4 v1, 0x0

    cmpg-float v0, v0, v1

    if-lez v0, :cond_1

    iget v0, p0, Lio/github/ybshayu/ns/ui/IconView;->vh:F

    cmpg-float v0, v0, v1

    if-gtz v0, :cond_0

    goto :goto_0

    .line 50
    :cond_0
    invoke-virtual {p0}, Lio/github/ybshayu/ns/ui/IconView;->getWidth()I

    move-result v0

    int-to-float v0, v0

    iget v1, p0, Lio/github/ybshayu/ns/ui/IconView;->vw:F

    div-float/2addr v0, v1

    invoke-virtual {p0}, Lio/github/ybshayu/ns/ui/IconView;->getHeight()I

    move-result v1

    int-to-float v1, v1

    iget v2, p0, Lio/github/ybshayu/ns/ui/IconView;->vh:F

    div-float/2addr v1, v2

    invoke-static {v0, v1}, Ljava/lang/Math;->min(FF)F

    move-result v0

    .line 51
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    .line 52
    invoke-virtual {p0}, Lio/github/ybshayu/ns/ui/IconView;->getWidth()I

    move-result v1

    int-to-float v1, v1

    iget v2, p0, Lio/github/ybshayu/ns/ui/IconView;->vw:F

    mul-float v2, v2, v0

    sub-float/2addr v1, v2

    const/high16 v2, 0x40000000    # 2.0f

    div-float/2addr v1, v2

    invoke-virtual {p0}, Lio/github/ybshayu/ns/ui/IconView;->getHeight()I

    move-result v3

    int-to-float v3, v3

    iget v4, p0, Lio/github/ybshayu/ns/ui/IconView;->vh:F

    mul-float v4, v4, v0

    sub-float/2addr v3, v4

    div-float/2addr v3, v2

    invoke-virtual {p1, v1, v3}, Landroid/graphics/Canvas;->translate(FF)V

    .line 53
    invoke-virtual {p1, v0, v0}, Landroid/graphics/Canvas;->scale(FF)V

    .line 54
    iget-object v0, p0, Lio/github/ybshayu/ns/ui/IconView;->paint:Landroid/graphics/Paint;

    iget v1, p0, Lio/github/ybshayu/ns/ui/IconView;->strokeW:F

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 55
    iget-object v0, p0, Lio/github/ybshayu/ns/ui/IconView;->path:Landroid/graphics/Path;

    iget-object v1, p0, Lio/github/ybshayu/ns/ui/IconView;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 56
    invoke-virtual {p1}, Landroid/graphics/Canvas;->restore()V

    .line 57
    return-void

    .line 49
    :cond_1
    :goto_0
    return-void
.end method

.method public setColor(I)V
    .locals 1

    .line 43
    iget-object v0, p0, Lio/github/ybshayu/ns/ui/IconView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setColor(I)V

    .line 44
    invoke-virtual {p0}, Lio/github/ybshayu/ns/ui/IconView;->invalidate()V

    .line 45
    return-void
.end method

.method public setFillMode(Z)V
    .locals 1

    .line 38
    iget-object v0, p0, Lio/github/ybshayu/ns/ui/IconView;->paint:Landroid/graphics/Paint;

    if-eqz p1, :cond_0

    sget-object p1, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    goto :goto_0

    :cond_0
    sget-object p1, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    :goto_0
    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 39
    invoke-virtual {p0}, Lio/github/ybshayu/ns/ui/IconView;->invalidate()V

    .line 40
    return-void
.end method

.method public setPath(Ljava/lang/String;FFF)V
    .locals 1

    .line 30
    iget-object v0, p0, Lio/github/ybshayu/ns/ui/IconView;->path:Landroid/graphics/Path;

    invoke-static {p1}, Lio/github/ybshayu/ns/ui/PathParser;->parse(Ljava/lang/String;)Landroid/graphics/Path;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/graphics/Path;->set(Landroid/graphics/Path;)V

    .line 31
    iput p2, p0, Lio/github/ybshayu/ns/ui/IconView;->vw:F

    .line 32
    iput p3, p0, Lio/github/ybshayu/ns/ui/IconView;->vh:F

    .line 33
    iput p4, p0, Lio/github/ybshayu/ns/ui/IconView;->strokeW:F

    .line 34
    invoke-virtual {p0}, Lio/github/ybshayu/ns/ui/IconView;->invalidate()V

    .line 35
    return-void
.end method
