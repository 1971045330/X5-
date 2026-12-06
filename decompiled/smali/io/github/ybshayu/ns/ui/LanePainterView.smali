.class public final Lio/github/ybshayu/ns/ui/LanePainterView;
.super Landroid/view/View;
.source "LanePainterView.java"


# instance fields
.field private color:I

.field private laneIdx:I


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 0

    .line 20
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 16
    const/4 p1, 0x0

    iput p1, p0, Lio/github/ybshayu/ns/ui/LanePainterView;->laneIdx:I

    .line 17
    const/4 p1, -0x1

    iput p1, p0, Lio/github/ybshayu/ns/ui/LanePainterView;->color:I

    .line 21
    return-void
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 8

    .line 32
    invoke-super {p0, p1}, Landroid/view/View;->onDraw(Landroid/graphics/Canvas;)V

    .line 33
    invoke-virtual {p0}, Lio/github/ybshayu/ns/ui/LanePainterView;->getWidth()I

    move-result v0

    if-lez v0, :cond_1

    invoke-virtual {p0}, Lio/github/ybshayu/ns/ui/LanePainterView;->getHeight()I

    move-result v0

    if-gtz v0, :cond_0

    goto :goto_0

    .line 34
    :cond_0
    iget v2, p0, Lio/github/ybshayu/ns/ui/LanePainterView;->laneIdx:I

    const/4 v3, 0x0

    const/4 v4, 0x0

    invoke-virtual {p0}, Lio/github/ybshayu/ns/ui/LanePainterView;->getWidth()I

    move-result v0

    int-to-float v5, v0

    invoke-virtual {p0}, Lio/github/ybshayu/ns/ui/LanePainterView;->getHeight()I

    move-result v0

    int-to-float v6, v0

    iget v7, p0, Lio/github/ybshayu/ns/ui/LanePainterView;->color:I

    move-object v1, p1

    invoke-static/range {v1 .. v7}, Lio/github/ybshayu/ns/ui/LanePainter;->draw(Landroid/graphics/Canvas;IFFFFI)V

    .line 35
    return-void

    .line 33
    :cond_1
    :goto_0
    return-void
.end method

.method public setLane(II)V
    .locals 0

    .line 25
    iput p1, p0, Lio/github/ybshayu/ns/ui/LanePainterView;->laneIdx:I

    .line 26
    iput p2, p0, Lio/github/ybshayu/ns/ui/LanePainterView;->color:I

    .line 27
    invoke-virtual {p0}, Lio/github/ybshayu/ns/ui/LanePainterView;->invalidate()V

    .line 28
    return-void
.end method
