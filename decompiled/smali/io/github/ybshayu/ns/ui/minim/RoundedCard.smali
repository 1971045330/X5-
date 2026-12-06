.class public Lio/github/ybshayu/ns/ui/minim/RoundedCard;
.super Landroid/widget/FrameLayout;
.source "RoundedCard.java"


# static fields
.field private static final RADIUS:F = 20.0f


# instance fields
.field private final bounds:Landroid/graphics/RectF;

.field private final clip:Landroid/graphics/Path;

.field private clipH:I

.field private clipW:I


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 0

    .line 30
    invoke-direct {p0, p1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 25
    new-instance p1, Landroid/graphics/Path;

    invoke-direct {p1}, Landroid/graphics/Path;-><init>()V

    iput-object p1, p0, Lio/github/ybshayu/ns/ui/minim/RoundedCard;->clip:Landroid/graphics/Path;

    .line 26
    new-instance p1, Landroid/graphics/RectF;

    invoke-direct {p1}, Landroid/graphics/RectF;-><init>()V

    iput-object p1, p0, Lio/github/ybshayu/ns/ui/minim/RoundedCard;->bounds:Landroid/graphics/RectF;

    .line 27
    const/4 p1, -0x1

    iput p1, p0, Lio/github/ybshayu/ns/ui/minim/RoundedCard;->clipW:I

    iput p1, p0, Lio/github/ybshayu/ns/ui/minim/RoundedCard;->clipH:I

    .line 31
    return-void
.end method


# virtual methods
.method public draw(Landroid/graphics/Canvas;)V
    .locals 4

    .line 35
    invoke-virtual {p0}, Lio/github/ybshayu/ns/ui/minim/RoundedCard;->getWidth()I

    move-result v0

    invoke-virtual {p0}, Lio/github/ybshayu/ns/ui/minim/RoundedCard;->getHeight()I

    move-result v1

    .line 36
    if-lez v0, :cond_3

    if-gtz v1, :cond_0

    goto :goto_0

    .line 41
    :cond_0
    iget v2, p0, Lio/github/ybshayu/ns/ui/minim/RoundedCard;->clipW:I

    if-ne v0, v2, :cond_1

    iget v2, p0, Lio/github/ybshayu/ns/ui/minim/RoundedCard;->clipH:I

    if-eq v1, v2, :cond_2

    .line 42
    :cond_1
    iput v0, p0, Lio/github/ybshayu/ns/ui/minim/RoundedCard;->clipW:I

    .line 43
    iput v1, p0, Lio/github/ybshayu/ns/ui/minim/RoundedCard;->clipH:I

    .line 44
    iget-object v2, p0, Lio/github/ybshayu/ns/ui/minim/RoundedCard;->clip:Landroid/graphics/Path;

    invoke-virtual {v2}, Landroid/graphics/Path;->reset()V

    .line 45
    iget-object v2, p0, Lio/github/ybshayu/ns/ui/minim/RoundedCard;->bounds:Landroid/graphics/RectF;

    int-to-float v0, v0

    int-to-float v1, v1

    const/4 v3, 0x0

    invoke-virtual {v2, v3, v3, v0, v1}, Landroid/graphics/RectF;->set(FFFF)V

    .line 46
    iget-object v0, p0, Lio/github/ybshayu/ns/ui/minim/RoundedCard;->clip:Landroid/graphics/Path;

    iget-object v1, p0, Lio/github/ybshayu/ns/ui/minim/RoundedCard;->bounds:Landroid/graphics/RectF;

    sget-object v2, Landroid/graphics/Path$Direction;->CW:Landroid/graphics/Path$Direction;

    const/high16 v3, 0x41a00000    # 20.0f

    invoke-virtual {v0, v1, v3, v3, v2}, Landroid/graphics/Path;->addRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Path$Direction;)V

    .line 48
    :cond_2
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    .line 49
    iget-object v0, p0, Lio/github/ybshayu/ns/ui/minim/RoundedCard;->clip:Landroid/graphics/Path;

    invoke-virtual {p1, v0}, Landroid/graphics/Canvas;->clipPath(Landroid/graphics/Path;)Z

    .line 50
    invoke-super {p0, p1}, Landroid/widget/FrameLayout;->draw(Landroid/graphics/Canvas;)V

    .line 51
    invoke-virtual {p1}, Landroid/graphics/Canvas;->restore()V

    .line 52
    return-void

    .line 37
    :cond_3
    :goto_0
    invoke-super {p0, p1}, Landroid/widget/FrameLayout;->draw(Landroid/graphics/Canvas;)V

    .line 38
    return-void
.end method
