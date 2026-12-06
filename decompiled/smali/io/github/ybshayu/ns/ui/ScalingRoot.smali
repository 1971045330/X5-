.class public Lio/github/ybshayu/ns/ui/ScalingRoot;
.super Landroid/widget/FrameLayout;
.source "ScalingRoot.java"


# static fields
.field public static final DESIGN_H:F = 720.0f

.field public static final DESIGN_W:F = 1280.0f


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 0

    .line 17
    invoke-direct {p0, p1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 18
    return-void
.end method


# virtual methods
.method protected onLayout(ZIIII)V
    .locals 0

    .line 54
    invoke-virtual {p0}, Lio/github/ybshayu/ns/ui/ScalingRoot;->getChildCount()I

    move-result p1

    const/4 p2, 0x0

    if-lez p1, :cond_0

    invoke-virtual {p0, p2}, Lio/github/ybshayu/ns/ui/ScalingRoot;->getChildAt(I)Landroid/view/View;

    move-result-object p1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    .line 55
    :goto_0
    if-eqz p1, :cond_1

    .line 59
    invoke-virtual {p1}, Landroid/view/View;->getMeasuredWidth()I

    move-result p3

    const/16 p4, 0x2d0

    invoke-virtual {p1, p2, p2, p3, p4}, Landroid/view/View;->layout(IIII)V

    .line 61
    :cond_1
    return-void
.end method

.method protected onMeasure(II)V
    .locals 9

    .line 22
    invoke-static {p1}, Landroid/view/View$MeasureSpec;->getSize(I)I

    move-result p1

    .line 23
    invoke-static {p2}, Landroid/view/View$MeasureSpec;->getSize(I)I

    move-result p2

    .line 24
    invoke-virtual {p0}, Lio/github/ybshayu/ns/ui/ScalingRoot;->getChildCount()I

    move-result v0

    if-lez v0, :cond_0

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lio/github/ybshayu/ns/ui/ScalingRoot;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 25
    :goto_0
    if-eqz v0, :cond_2

    .line 28
    int-to-float v1, p1

    const/high16 v2, 0x44340000    # 720.0f

    mul-float v3, v1, v2

    int-to-float v4, p2

    const/high16 v5, 0x44a00000    # 1280.0f

    mul-float v6, v4, v5

    cmpl-float v3, v3, v6

    # [自适应分辨率修改] 不再按宽高比分流:始终走"按高度缩放 + 宽度自适应铺满"分支,
    # 移除窄屏(<16:9)上下留黑边(letterbox)的行为,使任意分辨率都全屏铺满、不变形。
    nop

    .line 31
    div-float v3, v4, v2

    .line 32
    div-float v5, v1, v3

    invoke-static {v5}, Ljava/lang/Math;->round(F)I

    move-result v5

    goto :goto_1

    .line 36
    :cond_1
    div-float v3, v1, v5

    .line 37
    const/16 v5, 0x500

    .line 39
    :goto_1
    nop

    .line 40
    const/high16 v6, 0x40000000    # 2.0f

    invoke-static {v5, v6}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v7

    const/16 v8, 0x2d0

    .line 41
    invoke-static {v8, v6}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v6

    .line 39
    invoke-virtual {v0, v7, v6}, Landroid/view/View;->measure(II)V

    .line 42
    const/4 v6, 0x0

    invoke-virtual {v0, v6}, Landroid/view/View;->setPivotX(F)V

    .line 43
    invoke-virtual {v0, v6}, Landroid/view/View;->setPivotY(F)V

    .line 44
    invoke-virtual {v0, v3}, Landroid/view/View;->setScaleX(F)V

    .line 45
    invoke-virtual {v0, v3}, Landroid/view/View;->setScaleY(F)V

    .line 46
    int-to-float v5, v5

    mul-float v5, v5, v3

    sub-float/2addr v1, v5

    const/high16 v5, 0x40000000    # 2.0f

    div-float/2addr v1, v5

    invoke-virtual {v0, v1}, Landroid/view/View;->setTranslationX(F)V

    .line 47
    mul-float v3, v3, v2

    sub-float/2addr v4, v3

    div-float/2addr v4, v5

    invoke-virtual {v0, v4}, Landroid/view/View;->setTranslationY(F)V

    .line 49
    :cond_2
    invoke-virtual {p0, p1, p2}, Lio/github/ybshayu/ns/ui/ScalingRoot;->setMeasuredDimension(II)V

    .line 50
    return-void
.end method
