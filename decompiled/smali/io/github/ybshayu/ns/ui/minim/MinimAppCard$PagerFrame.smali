.class Lio/github/ybshayu/ns/ui/minim/MinimAppCard$PagerFrame;
.super Landroid/widget/FrameLayout;
.source "MinimAppCard.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lio/github/ybshayu/ns/ui/minim/MinimAppCard;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "PagerFrame"
.end annotation


# instance fields
.field private dx0:F

.field private dy0:F

.field final synthetic this$0:Lio/github/ybshayu/ns/ui/minim/MinimAppCard;


# direct methods
.method constructor <init>(Lio/github/ybshayu/ns/ui/minim/MinimAppCard;Landroid/content/Context;)V
    .locals 0

    .line 460
    iput-object p1, p0, Lio/github/ybshayu/ns/ui/minim/MinimAppCard$PagerFrame;->this$0:Lio/github/ybshayu/ns/ui/minim/MinimAppCard;

    .line 461
    invoke-direct {p0, p2}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 462
    return-void
.end method


# virtual methods
.method public onInterceptTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 4

    .line 466
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_2

    const/4 v2, 0x2

    if-eq v0, v2, :cond_0

    .line 475
    return v1

    .line 472
    :cond_0
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    iget v2, p0, Lio/github/ybshayu/ns/ui/minim/MinimAppCard$PagerFrame;->dx0:F

    sub-float/2addr v0, v2

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    iget v2, p0, Lio/github/ybshayu/ns/ui/minim/MinimAppCard$PagerFrame;->dy0:F

    sub-float/2addr p1, v2

    .line 473
    invoke-static {p1}, Ljava/lang/Math;->abs(F)F

    move-result v2

    const/high16 v3, 0x41800000    # 16.0f

    cmpl-float v2, v2, v3

    if-lez v2, :cond_1

    invoke-static {p1}, Ljava/lang/Math;->abs(F)F

    move-result p1

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    const v2, 0x3fa66666    # 1.3f

    mul-float v0, v0, v2

    cmpl-float p1, p1, v0

    if-lez p1, :cond_1

    const/4 v1, 0x1

    :cond_1
    return v1

    .line 468
    :cond_2
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    iput v0, p0, Lio/github/ybshayu/ns/ui/minim/MinimAppCard$PagerFrame;->dx0:F

    .line 469
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    iput p1, p0, Lio/github/ybshayu/ns/ui/minim/MinimAppCard$PagerFrame;->dy0:F

    .line 470
    return v1
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 5

    .line 481
    invoke-virtual {p0}, Lio/github/ybshayu/ns/ui/minim/MinimAppCard$PagerFrame;->getHeight()I

    move-result v0

    .line 482
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v1

    const/4 v2, 0x1

    if-eqz v1, :cond_4

    if-eq v1, v2, :cond_1

    const/4 v3, 0x2

    if-eq v1, v3, :cond_0

    const/4 v0, 0x3

    if-eq v1, v0, :cond_1

    .line 501
    const/4 p1, 0x0

    return p1

    .line 487
    :cond_0
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    iget v1, p0, Lio/github/ybshayu/ns/ui/minim/MinimAppCard$PagerFrame;->dy0:F

    sub-float/2addr p1, v1

    .line 488
    iget-object v1, p0, Lio/github/ybshayu/ns/ui/minim/MinimAppCard$PagerFrame;->this$0:Lio/github/ybshayu/ns/ui/minim/MinimAppCard;

    invoke-static {v1}, Lio/github/ybshayu/ns/ui/minim/MinimAppCard;->access$200(Lio/github/ybshayu/ns/ui/minim/MinimAppCard;)I

    move-result v1

    neg-int v1, v1

    mul-int v1, v1, v0

    int-to-float v1, v1

    .line 489
    iget-object v3, p0, Lio/github/ybshayu/ns/ui/minim/MinimAppCard$PagerFrame;->this$0:Lio/github/ybshayu/ns/ui/minim/MinimAppCard;

    invoke-static {v3}, Lio/github/ybshayu/ns/ui/minim/MinimAppCard;->access$300(Lio/github/ybshayu/ns/ui/minim/MinimAppCard;)I

    move-result v3

    sub-int/2addr v3, v2

    mul-int v3, v3, v0

    add-int/lit8 v3, v3, 0x3c

    int-to-float v0, v3

    .line 490
    iget-object v3, p0, Lio/github/ybshayu/ns/ui/minim/MinimAppCard$PagerFrame;->this$0:Lio/github/ybshayu/ns/ui/minim/MinimAppCard;

    invoke-static {v3}, Lio/github/ybshayu/ns/ui/minim/MinimAppCard;->access$400(Lio/github/ybshayu/ns/ui/minim/MinimAppCard;)Landroid/widget/LinearLayout;

    move-result-object v3

    neg-float v0, v0

    const/high16 v4, 0x42700000    # 60.0f

    add-float/2addr v1, p1

    invoke-static {v4, v1}, Ljava/lang/Math;->min(FF)F

    move-result p1

    invoke-static {v0, p1}, Ljava/lang/Math;->max(FF)F

    move-result p1

    invoke-virtual {v3, p1}, Landroid/widget/LinearLayout;->setTranslationY(F)V

    .line 491
    return v2

    .line 495
    :cond_1
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    iget v0, p0, Lio/github/ybshayu/ns/ui/minim/MinimAppCard$PagerFrame;->dy0:F

    sub-float/2addr p1, v0

    .line 496
    invoke-static {p1}, Ljava/lang/Math;->abs(F)F

    move-result v0

    const/high16 v1, 0x42300000    # 44.0f

    cmpl-float v0, v0, v1

    if-lez v0, :cond_3

    iget-object v0, p0, Lio/github/ybshayu/ns/ui/minim/MinimAppCard$PagerFrame;->this$0:Lio/github/ybshayu/ns/ui/minim/MinimAppCard;

    invoke-static {v0}, Lio/github/ybshayu/ns/ui/minim/MinimAppCard;->access$200(Lio/github/ybshayu/ns/ui/minim/MinimAppCard;)I

    move-result v1

    const/4 v3, 0x0

    cmpg-float p1, p1, v3

    if-gez p1, :cond_2

    const/4 p1, 0x1

    goto :goto_0

    :cond_2
    const/4 p1, -0x1

    :goto_0
    add-int/2addr v1, p1

    invoke-static {v0, v1}, Lio/github/ybshayu/ns/ui/minim/MinimAppCard;->access$500(Lio/github/ybshayu/ns/ui/minim/MinimAppCard;I)I

    move-result p1

    invoke-static {v0, p1}, Lio/github/ybshayu/ns/ui/minim/MinimAppCard;->access$202(Lio/github/ybshayu/ns/ui/minim/MinimAppCard;I)I

    .line 497
    :cond_3
    iget-object p1, p0, Lio/github/ybshayu/ns/ui/minim/MinimAppCard$PagerFrame;->this$0:Lio/github/ybshayu/ns/ui/minim/MinimAppCard;

    invoke-static {p1}, Lio/github/ybshayu/ns/ui/minim/MinimAppCard;->access$600(Lio/github/ybshayu/ns/ui/minim/MinimAppCard;)V

    .line 498
    return v2

    .line 484
    :cond_4
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    iput p1, p0, Lio/github/ybshayu/ns/ui/minim/MinimAppCard$PagerFrame;->dy0:F

    .line 485
    return v2
.end method
