.class public Lio/github/ybshayu/ns/ui/page/AppsPage;
.super Lio/github/ybshayu/ns/ui/page/Page;
.source "AppsPage.java"

# interfaces
.implements Lio/github/ybshayu/ns/data/AppRepo$Listener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lio/github/ybshayu/ns/ui/page/AppsPage$Listener;
    }
.end annotation


# static fields
.field private static final COLS:I = 0x6


# instance fields
.field private arrangeBar:Landroid/widget/LinearLayout;

.field private arrangeFab:Landroid/widget/TextView;

.field private arrangeHint:Landroid/widget/TextView;

.field private arrangeMode:Z

.field private filter:Ljava/lang/String;

.field private final grid:Landroid/widget/LinearLayout;

.field private hiddenOverlay:Landroid/view/View;

.field private listener:Lio/github/ybshayu/ns/ui/page/AppsPage$Listener;

.field private final main:Landroid/os/Handler;

.field private final prefs:Lio/github/ybshayu/ns/data/Prefs;

.field private final repo:Lio/github/ybshayu/ns/data/AppRepo;

.field private selectedPkg:Ljava/lang/String;

.field private svFade:Landroid/view/View;

.field private svScroll:Landroid/widget/ScrollView;

.field private uninstallAutoHide:Ljava/lang/Runnable;

.field private uninstallOverlay:Landroid/view/View;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lio/github/ybshayu/ns/data/AppRepo;Lio/github/ybshayu/ns/data/Prefs;)V
    .locals 9

    .line 88
    const-string v0, "\u5e94\u7528"

    const-string v1, "\u70b9\u6309\u6253\u5f00 \u00b7 \u957f\u6309\u5378\u8f7d"

    invoke-direct {p0, p1, v0, v1}, Lio/github/ybshayu/ns/ui/page/Page;-><init>(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    .line 54
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lio/github/ybshayu/ns/ui/page/AppsPage;->main:Landroid/os/Handler;

    .line 59
    const-string v0, ""

    iput-object v0, p0, Lio/github/ybshayu/ns/ui/page/AppsPage;->filter:Ljava/lang/String;

    .line 89
    iput-object p2, p0, Lio/github/ybshayu/ns/ui/page/AppsPage;->repo:Lio/github/ybshayu/ns/data/AppRepo;

    .line 90
    iput-object p3, p0, Lio/github/ybshayu/ns/ui/page/AppsPage;->prefs:Lio/github/ybshayu/ns/data/Prefs;

    .line 94
    new-instance p3, Landroid/widget/ScrollView;

    invoke-direct {p3, p1}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    .line 95
    const/4 v0, 0x0

    invoke-virtual {p3, v0}, Landroid/widget/ScrollView;->setVerticalScrollBarEnabled(Z)V

    .line 96
    const/4 v1, 0x2

    invoke-virtual {p3, v1}, Landroid/widget/ScrollView;->setOverScrollMode(I)V

    .line 97
    invoke-static {p1}, Lio/github/ybshayu/ns/ui/Ui;->col(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v1

    iput-object v1, p0, Lio/github/ybshayu/ns/ui/page/AppsPage;->grid:Landroid/widget/LinearLayout;

    .line 101
    const/16 v2, 0x3c

    invoke-virtual {v1, v0, v0, v0, v2}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 102
    iget-object v1, p0, Lio/github/ybshayu/ns/ui/page/AppsPage;->grid:Landroid/widget/LinearLayout;

    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v3, -0x1

    const/4 v4, -0x2

    invoke-direct {v2, v3, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p3, v1, v2}, Landroid/widget/ScrollView;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 104
    iput-object p3, p0, Lio/github/ybshayu/ns/ui/page/AppsPage;->svScroll:Landroid/widget/ScrollView;

    .line 108
    invoke-static {p1}, Lio/github/ybshayu/ns/ui/Ui;->frame(Landroid/content/Context;)Landroid/widget/FrameLayout;

    move-result-object v1

    .line 109
    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v2, v3, v3}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, p3, v2}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 111
    new-instance v2, Landroid/view/View;

    invoke-direct {v2, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    iput-object v2, p0, Lio/github/ybshayu/ns/ui/page/AppsPage;->svFade:Landroid/view/View;

    .line 112
    new-instance p1, Landroid/graphics/drawable/GradientDrawable;

    sget-object v3, Landroid/graphics/drawable/GradientDrawable$Orientation;->TOP_BOTTOM:Landroid/graphics/drawable/GradientDrawable$Orientation;

    const/4 v4, 0x3

    new-array v4, v4, [I

    fill-array-data v4, :array_0

    invoke-direct {p1, v3, v4}, Landroid/graphics/drawable/GradientDrawable;-><init>(Landroid/graphics/drawable/GradientDrawable$Orientation;[I)V

    invoke-virtual {v2, p1}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 114
    iget-object p1, p0, Lio/github/ybshayu/ns/ui/page/AppsPage;->svFade:Landroid/view/View;

    invoke-virtual {p1, v0}, Landroid/view/View;->setClickable(Z)V

    .line 115
    iget-object p1, p0, Lio/github/ybshayu/ns/ui/page/AppsPage;->svFade:Landroid/view/View;

    invoke-virtual {p1, v0}, Landroid/view/View;->setFocusable(Z)V

    .line 116
    iget-object p1, p0, Lio/github/ybshayu/ns/ui/page/AppsPage;->svFade:Landroid/view/View;

    const/4 v2, -0x1

    const/16 v3, 0x38

    const/16 v4, 0x50

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    invoke-static/range {v2 .. v8}, Lio/github/ybshayu/ns/ui/Ui;->flpm(IIIIIII)Landroid/widget/FrameLayout$LayoutParams;

    move-result-object v0

    invoke-virtual {v1, p1, v0}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 117
    invoke-virtual {p3}, Landroid/widget/ScrollView;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object p1

    new-instance v0, Lio/github/ybshayu/ns/ui/page/AppsPage$1;

    invoke-direct {v0, p0}, Lio/github/ybshayu/ns/ui/page/AppsPage$1;-><init>(Lio/github/ybshayu/ns/ui/page/AppsPage;)V

    invoke-virtual {p1, v0}, Landroid/view/ViewTreeObserver;->addOnScrollChangedListener(Landroid/view/ViewTreeObserver$OnScrollChangedListener;)V

    .line 124
    invoke-virtual {p3}, Landroid/widget/ScrollView;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object p1

    new-instance v0, Lio/github/ybshayu/ns/ui/page/AppsPage$2;

    invoke-direct {v0, p0}, Lio/github/ybshayu/ns/ui/page/AppsPage$2;-><init>(Lio/github/ybshayu/ns/ui/page/AppsPage;)V

    invoke-virtual {p1, v0}, Landroid/view/ViewTreeObserver;->addOnGlobalLayoutListener(Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;)V

    .line 130
    new-instance p1, Lio/github/ybshayu/ns/ui/page/AppsPage$3;

    invoke-direct {p1, p0}, Lio/github/ybshayu/ns/ui/page/AppsPage$3;-><init>(Lio/github/ybshayu/ns/ui/page/AppsPage;)V

    invoke-virtual {p3, p1}, Landroid/widget/ScrollView;->post(Ljava/lang/Runnable;)Z

    .line 135
    iget-object p1, p0, Lio/github/ybshayu/ns/ui/page/AppsPage;->body:Landroid/widget/LinearLayout;

    const/4 v3, 0x0

    const/high16 v4, 0x3f800000    # 1.0f

    const/16 v6, 0xe

    invoke-static/range {v2 .. v8}, Lio/github/ybshayu/ns/ui/Ui;->lpm(IIFIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object p3

    invoke-virtual {p1, v1, p3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 137
    invoke-virtual {p2, p0}, Lio/github/ybshayu/ns/data/AppRepo;->addListener(Lio/github/ybshayu/ns/data/AppRepo$Listener;)V

    .line 138
    invoke-direct {p0}, Lio/github/ybshayu/ns/ui/page/AppsPage;->buildGrid()V

    .line 139
    invoke-direct {p0}, Lio/github/ybshayu/ns/ui/page/AppsPage;->buildArrangeBar()V

    .line 140
    invoke-direct {p0}, Lio/github/ybshayu/ns/ui/page/AppsPage;->buildArrangeFab()V

    .line 141
    return-void

    :array_0
    .array-data 4
        0x5070a
        0x6605070a
        -0x19faf8f6
    .end array-data
.end method

.method static synthetic access$000(Lio/github/ybshayu/ns/ui/page/AppsPage;)V
    .locals 0

    .line 41
    invoke-direct {p0}, Lio/github/ybshayu/ns/ui/page/AppsPage;->updateFade()V

    return-void
.end method

.method static synthetic access$100(Lio/github/ybshayu/ns/ui/page/AppsPage;Ljava/lang/String;)V
    .locals 0

    .line 41
    invoke-direct {p0, p1}, Lio/github/ybshayu/ns/ui/page/AppsPage;->hideApp(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$1000(Lio/github/ybshayu/ns/ui/page/AppsPage;)Landroid/os/Handler;
    .locals 0

    .line 41
    iget-object p0, p0, Lio/github/ybshayu/ns/ui/page/AppsPage;->main:Landroid/os/Handler;

    return-object p0
.end method

.method static synthetic access$1100(Lio/github/ybshayu/ns/ui/page/AppsPage;)V
    .locals 0

    .line 41
    invoke-direct {p0}, Lio/github/ybshayu/ns/ui/page/AppsPage;->showHiddenOverlay()V

    return-void
.end method

.method static synthetic access$1200(Lio/github/ybshayu/ns/ui/page/AppsPage;)V
    .locals 0

    .line 41
    invoke-direct {p0}, Lio/github/ybshayu/ns/ui/page/AppsPage;->dismissHiddenOverlay()V

    return-void
.end method

.method static synthetic access$1300(Lio/github/ybshayu/ns/ui/page/AppsPage;Ljava/lang/String;)V
    .locals 0

    .line 41
    invoke-direct {p0, p1}, Lio/github/ybshayu/ns/ui/page/AppsPage;->restoreApp(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$200(Lio/github/ybshayu/ns/ui/page/AppsPage;)Z
    .locals 0

    .line 41
    iget-boolean p0, p0, Lio/github/ybshayu/ns/ui/page/AppsPage;->arrangeMode:Z

    return p0
.end method

.method static synthetic access$300(Lio/github/ybshayu/ns/ui/page/AppsPage;Ljava/lang/String;)V
    .locals 0

    .line 41
    invoke-direct {p0, p1}, Lio/github/ybshayu/ns/ui/page/AppsPage;->onTileClick(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$400(Lio/github/ybshayu/ns/ui/page/AppsPage;)Lio/github/ybshayu/ns/ui/page/AppsPage$Listener;
    .locals 0

    .line 41
    iget-object p0, p0, Lio/github/ybshayu/ns/ui/page/AppsPage;->listener:Lio/github/ybshayu/ns/ui/page/AppsPage$Listener;

    return-object p0
.end method

.method static synthetic access$500(Lio/github/ybshayu/ns/ui/page/AppsPage;Lio/github/ybshayu/ns/data/AppRepo$Entry;)V
    .locals 0

    .line 41
    invoke-direct {p0, p1}, Lio/github/ybshayu/ns/ui/page/AppsPage;->showUninstallOverlay(Lio/github/ybshayu/ns/data/AppRepo$Entry;)V

    return-void
.end method

.method static synthetic access$600(Lio/github/ybshayu/ns/ui/page/AppsPage;)Lio/github/ybshayu/ns/data/Prefs;
    .locals 0

    .line 41
    iget-object p0, p0, Lio/github/ybshayu/ns/ui/page/AppsPage;->prefs:Lio/github/ybshayu/ns/data/Prefs;

    return-object p0
.end method

.method static synthetic access$700(Lio/github/ybshayu/ns/ui/page/AppsPage;Lio/github/ybshayu/ns/data/AppRepo$Entry;)V
    .locals 0

    .line 41
    invoke-direct {p0, p1}, Lio/github/ybshayu/ns/ui/page/AppsPage;->performUninstall(Lio/github/ybshayu/ns/data/AppRepo$Entry;)V

    return-void
.end method

.method static synthetic access$800(Lio/github/ybshayu/ns/ui/page/AppsPage;)Lio/github/ybshayu/ns/data/AppRepo;
    .locals 0

    .line 41
    iget-object p0, p0, Lio/github/ybshayu/ns/ui/page/AppsPage;->repo:Lio/github/ybshayu/ns/data/AppRepo;

    return-object p0
.end method

.method static synthetic access$900(Lio/github/ybshayu/ns/ui/page/AppsPage;)V
    .locals 0

    .line 41
    invoke-direct {p0}, Lio/github/ybshayu/ns/ui/page/AppsPage;->buildGrid()V

    return-void
.end method

.method private buildArrangeBar()V
    .locals 15

    .line 467
    iget-object v0, p0, Lio/github/ybshayu/ns/ui/page/AppsPage;->arrangeBar:Landroid/widget/LinearLayout;

    if-eqz v0, :cond_0

    return-void

    .line 468
    :cond_0
    invoke-virtual {p0}, Lio/github/ybshayu/ns/ui/page/AppsPage;->getContext()Landroid/content/Context;

    move-result-object v0

    .line 469
    invoke-static {v0}, Lio/github/ybshayu/ns/ui/Ui;->row(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v1

    iput-object v1, p0, Lio/github/ybshayu/ns/ui/page/AppsPage;->arrangeBar:Landroid/widget/LinearLayout;

    .line 470
    const/16 v2, 0x10

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 471
    iget-object v1, p0, Lio/github/ybshayu/ns/ui/page/AppsPage;->arrangeBar:Landroid/widget/LinearLayout;

    const/high16 v3, 0x41400000    # 12.0f

    const v4, 0x382e6bf0

    const v5, 0x552e6bf0

    invoke-static {v3, v4, v5}, Lio/github/ybshayu/ns/ui/Ui;->glass(FII)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v3

    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 472
    iget-object v1, p0, Lio/github/ybshayu/ns/ui/page/AppsPage;->arrangeBar:Landroid/widget/LinearLayout;

    const/16 v3, 0xc

    const/16 v4, 0xa

    invoke-virtual {v1, v2, v4, v3, v4}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 474
    const-string v1, ""

    const/high16 v3, 0x41500000    # 13.0f

    const v4, -0xd0a07

    const/4 v5, 0x0

    invoke-static {v0, v1, v3, v4, v5}, Lio/github/ybshayu/ns/ui/Ui;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v1

    iput-object v1, p0, Lio/github/ybshayu/ns/ui/page/AppsPage;->arrangeHint:Landroid/widget/TextView;

    .line 475
    const v6, 0x3f59999a    # 0.85f

    invoke-virtual {v1, v6}, Landroid/widget/TextView;->setAlpha(F)V

    .line 476
    iget-object v1, p0, Lio/github/ybshayu/ns/ui/page/AppsPage;->arrangeBar:Landroid/widget/LinearLayout;

    iget-object v6, p0, Lio/github/ybshayu/ns/ui/page/AppsPage;->arrangeHint:Landroid/widget/TextView;

    invoke-virtual {v1, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 477
    iget-object v1, p0, Lio/github/ybshayu/ns/ui/page/AppsPage;->arrangeBar:Landroid/widget/LinearLayout;

    invoke-static {v0}, Lio/github/ybshayu/ns/ui/Ui;->spacer(Landroid/content/Context;)Landroid/view/View;

    move-result-object v6

    invoke-virtual {v1, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 479
    const-string v1, "\u5df2\u9690\u85cf 0"

    const/4 v6, 0x1

    invoke-static {v0, v1, v3, v4, v6}, Lio/github/ybshayu/ns/ui/Ui;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v1

    .line 480
    const-string v4, "hid"

    invoke-virtual {v1, v4}, Landroid/widget/TextView;->setTag(Ljava/lang/Object;)V

    .line 481
    const v4, 0x22ffffff

    const v7, 0x33ffffff

    invoke-static {v3, v4, v7}, Lio/github/ybshayu/ns/ui/Ui;->glass(FII)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v4

    invoke-virtual {v1, v4}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 482
    const/16 v4, 0xe

    const/4 v7, 0x7

    invoke-virtual {v1, v4, v7, v4, v7}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 483
    new-instance v4, Lio/github/ybshayu/ns/ui/page/AppsPage$13;

    invoke-direct {v4, p0}, Lio/github/ybshayu/ns/ui/page/AppsPage$13;-><init>(Lio/github/ybshayu/ns/ui/page/AppsPage;)V

    invoke-virtual {v1, v4}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 488
    iget-object v4, p0, Lio/github/ybshayu/ns/ui/page/AppsPage;->arrangeBar:Landroid/widget/LinearLayout;

    const/4 v8, -0x2

    const/4 v9, -0x2

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/16 v14, 0xa

    invoke-static/range {v8 .. v14}, Lio/github/ybshayu/ns/ui/Ui;->lpm(IIFIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v8

    invoke-virtual {v4, v1, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 491
    const/4 v1, -0x1

    const-string v4, "\u5b8c\u6210"

    invoke-static {v0, v4, v3, v1, v6}, Lio/github/ybshayu/ns/ui/Ui;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v0

    .line 492
    const v1, -0xd19410

    invoke-static {v3, v1, v5}, Lio/github/ybshayu/ns/ui/Ui;->glass(FII)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 493
    invoke-virtual {v0, v2, v7, v2, v7}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 494
    new-instance v1, Lio/github/ybshayu/ns/ui/page/AppsPage$14;

    invoke-direct {v1, p0}, Lio/github/ybshayu/ns/ui/page/AppsPage$14;-><init>(Lio/github/ybshayu/ns/ui/page/AppsPage;)V

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 499
    iget-object v1, p0, Lio/github/ybshayu/ns/ui/page/AppsPage;->arrangeBar:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 501
    iget-object v0, p0, Lio/github/ybshayu/ns/ui/page/AppsPage;->arrangeBar:Landroid/widget/LinearLayout;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 502
    iget-object v0, p0, Lio/github/ybshayu/ns/ui/page/AppsPage;->body:Landroid/widget/LinearLayout;

    iget-object v1, p0, Lio/github/ybshayu/ns/ui/page/AppsPage;->arrangeBar:Landroid/widget/LinearLayout;

    const/4 v6, -0x1

    const/4 v7, -0x2

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/16 v11, 0x8

    invoke-static/range {v6 .. v12}, Lio/github/ybshayu/ns/ui/Ui;->lpm(IIFIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v2

    invoke-virtual {v0, v1, v5, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)V

    .line 504
    return-void
.end method

.method private buildArrangeFab()V
    .locals 8

    .line 444
    invoke-virtual {p0}, Lio/github/ybshayu/ns/ui/page/AppsPage;->getContext()Landroid/content/Context;

    move-result-object v0

    .line 445
    const-string v1, "\u7f16\u8f91"

    const/high16 v2, 0x41700000    # 15.0f

    const v3, -0xd0a07

    const/4 v4, 0x1

    invoke-static {v0, v1, v2, v3, v4}, Lio/github/ybshayu/ns/ui/Ui;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v0

    iput-object v0, p0, Lio/github/ybshayu/ns/ui/page/AppsPage;->arrangeFab:Landroid/widget/TextView;

    .line 446
    const/16 v1, 0x11

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setGravity(I)V

    .line 447
    iget-object v0, p0, Lio/github/ybshayu/ns/ui/page/AppsPage;->arrangeFab:Landroid/widget/TextView;

    new-instance v1, Lio/github/ybshayu/ns/ui/page/AppsPage$12;

    invoke-direct {v1, p0}, Lio/github/ybshayu/ns/ui/page/AppsPage$12;-><init>(Lio/github/ybshayu/ns/ui/page/AppsPage;)V

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 454
    iget-object v0, p0, Lio/github/ybshayu/ns/ui/page/AppsPage;->arrangeFab:Landroid/widget/TextView;

    const/16 v1, 0x56

    const/16 v2, 0x34

    const v3, 0x800055

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/16 v6, 0x22

    const/16 v7, 0x60

    invoke-static/range {v1 .. v7}, Lio/github/ybshayu/ns/ui/Ui;->flpm(IIIIIII)Landroid/widget/FrameLayout$LayoutParams;

    move-result-object v1

    invoke-virtual {p0, v0, v1}, Lio/github/ybshayu/ns/ui/page/AppsPage;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 455
    invoke-direct {p0}, Lio/github/ybshayu/ns/ui/page/AppsPage;->updateArrangeFab()V

    .line 456
    return-void
.end method

.method private buildGrid()V
    .locals 15

    .line 168
    invoke-virtual {p0}, Lio/github/ybshayu/ns/ui/page/AppsPage;->dismissUninstallOverlay()V

    .line 169
    iget-object v0, p0, Lio/github/ybshayu/ns/ui/page/AppsPage;->grid:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 170
    invoke-virtual {p0}, Lio/github/ybshayu/ns/ui/page/AppsPage;->getContext()Landroid/content/Context;

    move-result-object v0

    .line 172
    iget-object v1, p0, Lio/github/ybshayu/ns/ui/page/AppsPage;->repo:Lio/github/ybshayu/ns/data/AppRepo;

    invoke-virtual {v1}, Lio/github/ybshayu/ns/data/AppRepo;->apps()Ljava/util/List;

    move-result-object v1

    .line 174
    iget-object v2, p0, Lio/github/ybshayu/ns/ui/page/AppsPage;->prefs:Lio/github/ybshayu/ns/data/Prefs;

    if-eqz v2, :cond_0

    invoke-virtual {v2}, Lio/github/ybshayu/ns/data/Prefs;->getHiddenApps()Ljava/util/ArrayList;

    move-result-object v2

    goto :goto_0

    :cond_0
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 175
    :goto_0
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    .line 176
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_1
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_2

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lio/github/ybshayu/ns/data/AppRepo$Entry;

    .line 177
    iget-object v5, v4, Lio/github/ybshayu/ns/data/AppRepo$Entry;->pkg:Ljava/lang/String;

    invoke-interface {v2, v5}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_1

    invoke-interface {v3, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 178
    :cond_1
    goto :goto_1

    .line 179
    :cond_2
    iget-object v1, p0, Lio/github/ybshayu/ns/ui/page/AppsPage;->prefs:Lio/github/ybshayu/ns/data/Prefs;

    if-eqz v1, :cond_3

    invoke-virtual {v1}, Lio/github/ybshayu/ns/data/Prefs;->getAppOrder()Ljava/util/ArrayList;

    move-result-object v1

    goto :goto_2

    :cond_3
    const/4 v1, 0x0

    :goto_2
    invoke-static {v3, v1}, Lio/github/ybshayu/ns/ui/page/AppsPage;->sortByOrder(Ljava/util/List;Ljava/util/List;)V

    .line 181
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 182
    iget-object v4, p0, Lio/github/ybshayu/ns/ui/page/AppsPage;->filter:Ljava/lang/String;

    invoke-virtual {v4}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v4

    .line 183
    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :goto_3
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_6

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lio/github/ybshayu/ns/data/AppRepo$Entry;

    .line 184
    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v7

    if-eqz v7, :cond_4

    iget-object v7, v6, Lio/github/ybshayu/ns/data/AppRepo$Entry;->label:Ljava/lang/String;

    .line 185
    invoke-virtual {v7}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v7, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v7

    if-nez v7, :cond_4

    iget-object v7, v6, Lio/github/ybshayu/ns/data/AppRepo$Entry;->pkg:Ljava/lang/String;

    .line 186
    invoke-virtual {v7}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v7, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v7

    if-eqz v7, :cond_5

    .line 187
    :cond_4
    invoke-interface {v1, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 189
    :cond_5
    goto :goto_3

    .line 191
    :cond_6
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "\u5171 "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, " \u4e2a\u5e94\u7528 \u00b7 \u70b9\u6309\u6253\u5f00 \u00b7 \u957f\u6309\u5378\u8f7d"

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p0, v3}, Lio/github/ybshayu/ns/ui/page/AppsPage;->setChip(Ljava/lang/String;)V

    .line 192
    invoke-direct {p0}, Lio/github/ybshayu/ns/ui/page/AppsPage;->updateArrangeBar()V

    .line 193
    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v3

    const/4 v4, 0x0

    if-eqz v3, :cond_9

    .line 195
    iget-object v1, p0, Lio/github/ybshayu/ns/ui/page/AppsPage;->filter:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    if-lez v1, :cond_7

    .line 196
    const-string v1, "\u6ca1\u6709\u5339\u914d\u7684\u5e94\u7528"

    goto :goto_4

    .line 197
    :cond_7
    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v1

    if-lez v1, :cond_8

    .line 198
    const-string v1, "\u5e94\u7528\u90fd\u88ab\u9690\u85cf\u4e86 \u00b7 \u70b9\u53f3\u4e0b\u89d2\u300c\u7f16\u8f91\u300d\uff0c\u518d\u7528\u9876\u90e8\u300c\u5df2\u9690\u85cf\u300d\u6062\u590d"

    goto :goto_4

    .line 200
    :cond_8
    const-string v1, "\u6ca1\u6709\u627e\u5230\u53ef\u542f\u52a8\u7684\u5e94\u7528"

    .line 202
    :goto_4
    const/high16 v2, 0x41600000    # 14.0f

    const v3, -0xd0a07

    invoke-static {v0, v1, v2, v3, v4}, Lio/github/ybshayu/ns/ui/Ui;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v0

    .line 203
    const/high16 v1, 0x3f000000    # 0.5f

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setAlpha(F)V

    .line 204
    const/16 v1, 0x11

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setGravity(I)V

    .line 205
    iget-object v1, p0, Lio/github/ybshayu/ns/ui/page/AppsPage;->grid:Landroid/widget/LinearLayout;

    const/4 v2, -0x1

    const/4 v3, -0x2

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/16 v6, 0x3c

    const/4 v7, 0x0

    const/4 v8, 0x0

    invoke-static/range {v2 .. v8}, Lio/github/ybshayu/ns/ui/Ui;->lpm(IIFIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v2

    invoke-virtual {v1, v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 207
    return-void

    .line 210
    :cond_9
    const/4 v2, 0x0

    :goto_5
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v3

    if-ge v2, v3, :cond_f

    .line 211
    invoke-static {v0}, Lio/github/ybshayu/ns/ui/Ui;->row(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v3

    .line 212
    const/4 v5, 0x0

    :goto_6
    const/4 v6, 0x6

    const/16 v7, 0xe

    if-ge v5, v6, :cond_d

    .line 213
    add-int v6, v2, v5

    .line 214
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v8

    if-ge v6, v8, :cond_b

    .line 215
    invoke-interface {v1, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lio/github/ybshayu/ns/data/AppRepo$Entry;

    invoke-direct {p0, v0, v6}, Lio/github/ybshayu/ns/ui/page/AppsPage;->item(Landroid/content/Context;Lio/github/ybshayu/ns/data/AppRepo$Entry;)Landroid/view/View;

    move-result-object v6

    const/4 v8, 0x0

    const/4 v9, -0x2

    const/high16 v10, 0x3f800000    # 1.0f

    .line 216
    if-nez v5, :cond_a

    const/4 v11, 0x0

    goto :goto_7

    :cond_a
    const/16 v11, 0xe

    :goto_7
    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    invoke-static/range {v8 .. v14}, Lio/github/ybshayu/ns/ui/Ui;->lpm(IIFIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v7

    .line 215
    invoke-virtual {v3, v6, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    goto :goto_9

    .line 218
    :cond_b
    invoke-static {v0}, Lio/github/ybshayu/ns/ui/Ui;->spacer(Landroid/content/Context;)Landroid/view/View;

    move-result-object v6

    const/4 v8, 0x0

    const/4 v9, 0x1

    const/high16 v10, 0x3f800000    # 1.0f

    if-nez v5, :cond_c

    const/4 v11, 0x0

    goto :goto_8

    :cond_c
    const/16 v11, 0xe

    :goto_8
    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    invoke-static/range {v8 .. v14}, Lio/github/ybshayu/ns/ui/Ui;->lpm(IIFIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v7

    invoke-virtual {v3, v6, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 212
    :goto_9
    add-int/lit8 v5, v5, 0x1

    goto :goto_6

    .line 221
    :cond_d
    iget-object v5, p0, Lio/github/ybshayu/ns/ui/page/AppsPage;->grid:Landroid/widget/LinearLayout;

    const/4 v8, -0x1

    const/4 v9, -0x2

    const/4 v10, 0x0

    const/4 v11, 0x0

    .line 222
    if-nez v2, :cond_e

    const/4 v12, 0x0

    goto :goto_a

    :cond_e
    const/16 v12, 0xe

    :goto_a
    const/4 v13, 0x0

    const/4 v14, 0x0

    .line 221
    invoke-static/range {v8 .. v14}, Lio/github/ybshayu/ns/ui/Ui;->lpm(IIFIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v6

    invoke-virtual {v5, v3, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 210
    add-int/lit8 v2, v2, 0x6

    goto :goto_5

    .line 224
    :cond_f
    return-void
.end method

.method private buildHiddenList()V
    .locals 19

    .line 646
    move-object/from16 v0, p0

    iget-object v1, v0, Lio/github/ybshayu/ns/ui/page/AppsPage;->hiddenOverlay:Landroid/view/View;

    instance-of v2, v1, Landroid/widget/FrameLayout;

    if-nez v2, :cond_0

    return-void

    .line 647
    :cond_0
    check-cast v1, Landroid/widget/FrameLayout;

    .line 648
    invoke-virtual {v1}, Landroid/widget/FrameLayout;->removeAllViews()V

    .line 649
    invoke-virtual/range {p0 .. p0}, Lio/github/ybshayu/ns/ui/page/AppsPage;->getContext()Landroid/content/Context;

    move-result-object v2

    .line 651
    invoke-static {v2}, Lio/github/ybshayu/ns/ui/Ui;->col(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v3

    .line 653
    const/16 v4, 0x38

    const/16 v5, 0x30

    const/16 v6, 0x40

    invoke-virtual {v3, v6, v4, v6, v5}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 655
    invoke-static {v2}, Lio/github/ybshayu/ns/ui/Ui;->row(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v4

    .line 656
    const/16 v5, 0x10

    invoke-virtual {v4, v5}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 657
    const/high16 v5, 0x41a00000    # 20.0f

    const-string v6, "\u5df2\u9690\u85cf\u7684\u5e94\u7528"

    const v7, -0xd0a07

    const/4 v8, 0x1

    invoke-static {v2, v6, v5, v7, v8}, Lio/github/ybshayu/ns/ui/Ui;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v5

    invoke-virtual {v4, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 658
    iget-object v5, v0, Lio/github/ybshayu/ns/ui/page/AppsPage;->prefs:Lio/github/ybshayu/ns/data/Prefs;

    if-eqz v5, :cond_1

    invoke-virtual {v5}, Lio/github/ybshayu/ns/data/Prefs;->getHiddenApps()Ljava/util/ArrayList;

    move-result-object v5

    goto :goto_0

    :cond_1
    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    .line 659
    :goto_0
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5}, Ljava/util/ArrayList;->size()I

    move-result v9

    invoke-virtual {v6, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v9, " \u4e2a \u00b7 \u6062\u590d\u540e\u653e\u56de\u7f51\u683c\u672b\u5c3e"

    invoke-virtual {v6, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    const/high16 v9, 0x41500000    # 13.0f

    const/4 v10, 0x0

    invoke-static {v2, v6, v9, v7, v10}, Lio/github/ybshayu/ns/ui/Ui;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v6

    .line 660
    const/high16 v9, 0x3f000000    # 0.5f

    invoke-virtual {v6, v9}, Landroid/widget/TextView;->setAlpha(F)V

    .line 661
    const/4 v11, -0x2

    const/4 v12, -0x2

    const/4 v13, 0x0

    const/16 v14, 0xc

    const/4 v15, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x0

    invoke-static/range {v11 .. v17}, Lio/github/ybshayu/ns/ui/Ui;->lpm(IIFIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v11

    invoke-virtual {v4, v6, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 663
    invoke-static {v2}, Lio/github/ybshayu/ns/ui/Ui;->spacer(Landroid/content/Context;)Landroid/view/View;

    move-result-object v6

    invoke-virtual {v4, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 664
    const-string v6, "\u5173\u95ed"

    const/high16 v11, 0x41600000    # 14.0f

    invoke-static {v2, v6, v11, v7, v8}, Lio/github/ybshayu/ns/ui/Ui;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v6

    .line 665
    const v8, 0x22ffffff

    const v12, 0x33ffffff

    invoke-static {v11, v8, v12}, Lio/github/ybshayu/ns/ui/Ui;->glass(FII)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v8

    invoke-virtual {v6, v8}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 666
    const/16 v8, 0x12

    const/16 v12, 0x8

    invoke-virtual {v6, v8, v12, v8, v12}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 667
    new-instance v8, Lio/github/ybshayu/ns/ui/page/AppsPage$17;

    invoke-direct {v8, v0}, Lio/github/ybshayu/ns/ui/page/AppsPage$17;-><init>(Lio/github/ybshayu/ns/ui/page/AppsPage;)V

    invoke-virtual {v6, v8}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 672
    invoke-virtual {v4, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 673
    const/4 v12, -0x1

    const/4 v13, -0x2

    const/4 v14, 0x0

    const/16 v18, 0x12

    invoke-static/range {v12 .. v18}, Lio/github/ybshayu/ns/ui/Ui;->lpm(IIFIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v6

    invoke-virtual {v3, v4, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 676
    invoke-static {v2}, Lio/github/ybshayu/ns/ui/Ui;->col(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v4

    .line 677
    invoke-virtual {v5}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v6

    if-eqz v6, :cond_2

    .line 678
    const-string v5, "\u6ca1\u6709\u9690\u85cf\u7684\u5e94\u7528"

    invoke-static {v2, v5, v11, v7, v10}, Lio/github/ybshayu/ns/ui/Ui;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v5

    .line 679
    invoke-virtual {v5, v9}, Landroid/widget/TextView;->setAlpha(F)V

    .line 680
    const/4 v11, -0x1

    const/4 v12, -0x2

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/16 v15, 0x18

    const/16 v16, 0x0

    const/16 v17, 0x0

    invoke-static/range {v11 .. v17}, Lio/github/ybshayu/ns/ui/Ui;->lpm(IIFIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v6

    invoke-virtual {v4, v5, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 682
    goto :goto_2

    .line 683
    :cond_2
    invoke-virtual {v5}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :goto_1
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_3

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    .line 684
    invoke-direct {v0, v2, v6}, Lio/github/ybshayu/ns/ui/page/AppsPage;->hiddenRow(Landroid/content/Context;Ljava/lang/String;)Landroid/view/View;

    move-result-object v6

    const/4 v11, -0x1

    const/4 v12, -0x2

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x0

    const/16 v17, 0xa

    invoke-static/range {v11 .. v17}, Lio/github/ybshayu/ns/ui/Ui;->lpm(IIFIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v7

    invoke-virtual {v4, v6, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 686
    goto :goto_1

    .line 688
    :cond_3
    :goto_2
    new-instance v5, Landroid/widget/ScrollView;

    invoke-direct {v5, v2}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    .line 689
    invoke-virtual {v5, v10}, Landroid/widget/ScrollView;->setVerticalScrollBarEnabled(Z)V

    .line 690
    const/4 v2, 0x2

    invoke-virtual {v5, v2}, Landroid/widget/ScrollView;->setOverScrollMode(I)V

    .line 691
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v6, -0x2

    const/4 v7, -0x1

    invoke-direct {v2, v7, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v5, v4, v2}, Landroid/widget/ScrollView;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 693
    const/4 v8, -0x1

    const/4 v9, 0x0

    const/high16 v10, 0x3f800000    # 1.0f

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    invoke-static/range {v8 .. v14}, Lio/github/ybshayu/ns/ui/Ui;->lpm(IIFIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v2

    invoke-virtual {v3, v5, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 695
    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v2, v7, v7}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v3, v2}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 697
    return-void
.end method

.method private currentOrderList()Ljava/util/ArrayList;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 535
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 536
    iget-object v1, p0, Lio/github/ybshayu/ns/ui/page/AppsPage;->prefs:Lio/github/ybshayu/ns/data/Prefs;

    if-eqz v1, :cond_0

    invoke-virtual {v1}, Lio/github/ybshayu/ns/data/Prefs;->getHiddenApps()Ljava/util/ArrayList;

    move-result-object v1

    goto :goto_0

    :cond_0
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 537
    :goto_0
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 538
    iget-object v3, p0, Lio/github/ybshayu/ns/ui/page/AppsPage;->repo:Lio/github/ybshayu/ns/data/AppRepo;

    invoke-virtual {v3}, Lio/github/ybshayu/ns/data/AppRepo;->apps()Ljava/util/List;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_1
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_2

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lio/github/ybshayu/ns/data/AppRepo$Entry;

    .line 539
    iget-object v5, v4, Lio/github/ybshayu/ns/data/AppRepo$Entry;->pkg:Ljava/lang/String;

    invoke-interface {v1, v5}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_1

    invoke-interface {v2, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 540
    :cond_1
    goto :goto_1

    .line 541
    :cond_2
    iget-object v1, p0, Lio/github/ybshayu/ns/ui/page/AppsPage;->prefs:Lio/github/ybshayu/ns/data/Prefs;

    if-eqz v1, :cond_3

    invoke-virtual {v1}, Lio/github/ybshayu/ns/data/Prefs;->getAppOrder()Ljava/util/ArrayList;

    move-result-object v1

    goto :goto_2

    :cond_3
    const/4 v1, 0x0

    :goto_2
    invoke-static {v2, v1}, Lio/github/ybshayu/ns/ui/page/AppsPage;->sortByOrder(Ljava/util/List;Ljava/util/List;)V

    .line 542
    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_3
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_4

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lio/github/ybshayu/ns/data/AppRepo$Entry;

    iget-object v2, v2, Lio/github/ybshayu/ns/data/AppRepo$Entry;->pkg:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_3

    .line 543
    :cond_4
    return-object v0
.end method

.method private dismissHiddenOverlay()V
    .locals 2

    .line 638
    iget-object v0, p0, Lio/github/ybshayu/ns/ui/page/AppsPage;->hiddenOverlay:Landroid/view/View;

    if-nez v0, :cond_0

    return-void

    .line 639
    :cond_0
    invoke-virtual {v0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    .line 640
    if-eqz v0, :cond_1

    iget-object v1, p0, Lio/github/ybshayu/ns/ui/page/AppsPage;->hiddenOverlay:Landroid/view/View;

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    .line 641
    :cond_1
    const/4 v0, 0x0

    iput-object v0, p0, Lio/github/ybshayu/ns/ui/page/AppsPage;->hiddenOverlay:Landroid/view/View;

    .line 642
    return-void
.end method

.method private hiddenRow(Landroid/content/Context;Ljava/lang/String;)Landroid/view/View;
    .locals 13

    .line 700
    invoke-static {p1}, Lio/github/ybshayu/ns/ui/Ui;->row(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v0

    .line 701
    const/16 v1, 0x10

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 702
    const/high16 v2, 0x41400000    # 12.0f

    const v3, 0x14ffffff

    const v4, 0x22ffffff

    invoke-static {v2, v3, v4}, Lio/github/ybshayu/ns/ui/Ui;->glass(FII)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 703
    const/16 v2, 0x12

    const/16 v3, 0xc

    const/16 v4, 0xe

    invoke-virtual {v0, v2, v3, v4, v3}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 705
    invoke-direct {p0, p2}, Lio/github/ybshayu/ns/ui/page/AppsPage;->labelOf(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const/high16 v3, 0x41700000    # 15.0f

    const v4, -0xd0a07

    const/4 v5, 0x1

    invoke-static {p1, v2, v3, v4, v5}, Lio/github/ybshayu/ns/ui/Ui;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 706
    const/high16 v2, 0x41300000    # 11.0f

    const/4 v3, 0x0

    invoke-static {p1, p2, v2, v4, v3}, Lio/github/ybshayu/ns/ui/Ui;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v2

    .line 707
    const v3, 0x3eb33333    # 0.35f

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setAlpha(F)V

    .line 708
    const/4 v6, -0x2

    const/4 v7, -0x2

    const/4 v8, 0x0

    const/16 v9, 0xc

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    invoke-static/range {v6 .. v12}, Lio/github/ybshayu/ns/ui/Ui;->lpm(IIFIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v3

    invoke-virtual {v0, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 710
    invoke-static {p1}, Lio/github/ybshayu/ns/ui/Ui;->spacer(Landroid/content/Context;)Landroid/view/View;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 712
    const-string v2, "\u6062\u590d"

    const/high16 v3, 0x41500000    # 13.0f

    const v4, -0x811d60

    invoke-static {p1, v2, v3, v4, v5}, Lio/github/ybshayu/ns/ui/Ui;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object p1

    .line 713
    const v2, 0x1a22c55e

    const v4, 0x6622c55e

    invoke-static {v3, v2, v4}, Lio/github/ybshayu/ns/ui/Ui;->glass(FII)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v2

    invoke-virtual {p1, v2}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 714
    const/4 v2, 0x7

    invoke-virtual {p1, v1, v2, v1, v2}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 715
    new-instance v1, Lio/github/ybshayu/ns/ui/page/AppsPage$18;

    invoke-direct {v1, p0, p2}, Lio/github/ybshayu/ns/ui/page/AppsPage$18;-><init>(Lio/github/ybshayu/ns/ui/page/AppsPage;Ljava/lang/String;)V

    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 720
    invoke-virtual {v0, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 721
    return-object v0
.end method

.method private hideApp(Ljava/lang/String;)V
    .locals 3

    .line 575
    iget-object v0, p0, Lio/github/ybshayu/ns/ui/page/AppsPage;->prefs:Lio/github/ybshayu/ns/data/Prefs;

    if-nez v0, :cond_0

    return-void

    .line 576
    :cond_0
    invoke-direct {p0}, Lio/github/ybshayu/ns/ui/page/AppsPage;->currentOrderList()Ljava/util/ArrayList;

    move-result-object v0

    .line 577
    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    .line 578
    iget-object v1, p0, Lio/github/ybshayu/ns/ui/page/AppsPage;->prefs:Lio/github/ybshayu/ns/data/Prefs;

    invoke-virtual {v1, v0}, Lio/github/ybshayu/ns/data/Prefs;->setAppOrder(Ljava/util/ArrayList;)V

    .line 580
    iget-object v0, p0, Lio/github/ybshayu/ns/ui/page/AppsPage;->prefs:Lio/github/ybshayu/ns/data/Prefs;

    invoke-virtual {v0}, Lio/github/ybshayu/ns/data/Prefs;->getHiddenApps()Ljava/util/ArrayList;

    move-result-object v0

    .line 581
    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 582
    :cond_1
    iget-object v1, p0, Lio/github/ybshayu/ns/ui/page/AppsPage;->prefs:Lio/github/ybshayu/ns/data/Prefs;

    invoke-virtual {v1, v0}, Lio/github/ybshayu/ns/data/Prefs;->setHiddenApps(Ljava/util/ArrayList;)V

    .line 584
    iget-object v0, p0, Lio/github/ybshayu/ns/ui/page/AppsPage;->selectedPkg:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    const/4 v0, 0x0

    iput-object v0, p0, Lio/github/ybshayu/ns/ui/page/AppsPage;->selectedPkg:Ljava/lang/String;

    .line 585
    :cond_2
    invoke-direct {p0}, Lio/github/ybshayu/ns/ui/page/AppsPage;->buildGrid()V

    .line 586
    iget-object v0, p0, Lio/github/ybshayu/ns/ui/page/AppsPage;->hiddenOverlay:Landroid/view/View;

    if-eqz v0, :cond_3

    invoke-direct {p0}, Lio/github/ybshayu/ns/ui/page/AppsPage;->buildHiddenList()V

    .line 587
    :cond_3
    iget-object v0, p0, Lio/github/ybshayu/ns/ui/page/AppsPage;->host:Lio/github/ybshayu/ns/ui/page/Page$Host;

    if-eqz v0, :cond_4

    iget-object v0, p0, Lio/github/ybshayu/ns/ui/page/AppsPage;->host:Lio/github/ybshayu/ns/ui/page/Page$Host;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u5df2\u9690\u85cf "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-direct {p0, p1}, Lio/github/ybshayu/ns/ui/page/AppsPage;->labelOf(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-interface {v0, p1}, Lio/github/ybshayu/ns/ui/page/Page$Host;->toast(Ljava/lang/String;)V

    .line 588
    :cond_4
    return-void
.end method

.method private item(Landroid/content/Context;Lio/github/ybshayu/ns/data/AppRepo$Entry;)Landroid/view/View;
    .locals 20

    .line 227
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    invoke-static/range {p1 .. p1}, Lio/github/ybshayu/ns/ui/Ui;->frame(Landroid/content/Context;)Landroid/widget/FrameLayout;

    move-result-object v3

    .line 228
    sget v4, Lio/github/ybshayu/ns/ui/Ui;->TAG_CARD:I

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/widget/FrameLayout;->setTag(Ljava/lang/Object;)V

    .line 230
    iget-boolean v4, v0, Lio/github/ybshayu/ns/ui/page/AppsPage;->arrangeMode:Z

    const/4 v5, 0x0

    const/4 v6, 0x1

    if-eqz v4, :cond_0

    iget-object v4, v2, Lio/github/ybshayu/ns/data/AppRepo$Entry;->pkg:Ljava/lang/String;

    iget-object v7, v0, Lio/github/ybshayu/ns/ui/page/AppsPage;->selectedPkg:Ljava/lang/String;

    invoke-virtual {v4, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_0

    const/4 v4, 0x1

    goto :goto_0

    :cond_0
    const/4 v4, 0x0

    .line 231
    :goto_0
    const/high16 v7, 0x41900000    # 18.0f

    .line 232
    if-eqz v4, :cond_1

    const v8, 0x552e6bf0

    goto :goto_1

    :cond_1
    invoke-static {}, Lio/github/ybshayu/ns/ui/Palette;->card()I

    move-result v8

    .line 233
    :goto_1
    if-eqz v4, :cond_2

    const v4, -0xd19410

    goto :goto_2

    :cond_2
    iget-boolean v4, v0, Lio/github/ybshayu/ns/ui/page/AppsPage;->arrangeMode:Z

    if-eqz v4, :cond_3

    const v4, 0x66ffffff

    goto :goto_2

    :cond_3
    const v4, 0x21ffffff

    .line 231
    :goto_2
    invoke-static {v7, v8, v4}, Lio/github/ybshayu/ns/ui/Ui;->glass(FII)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/widget/FrameLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 234
    const/16 v4, 0x8

    const/16 v7, 0x10

    invoke-virtual {v3, v4, v7, v4, v7}, Landroid/widget/FrameLayout;->setPadding(IIII)V

    .line 236
    invoke-static/range {p1 .. p1}, Lio/github/ybshayu/ns/ui/Ui;->col(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v4

    .line 237
    const/16 v7, 0x11

    invoke-virtual {v4, v7}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 238
    new-instance v8, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v9, -0x2

    const/4 v10, -0x1

    invoke-direct {v8, v10, v9}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v3, v4, v8}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 242
    invoke-static/range {p1 .. p1}, Lio/github/ybshayu/ns/ui/Ui;->frame(Landroid/content/Context;)Landroid/widget/FrameLayout;

    move-result-object v8

    .line 243
    const/high16 v9, 0x41600000    # 14.0f

    const v11, 0x1fffffff

    const v12, 0x14ffffff

    invoke-static {v9, v11, v12}, Lio/github/ybshayu/ns/ui/Ui;->glass(FII)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v9

    invoke-virtual {v8, v9}, Landroid/widget/FrameLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 244
    iget-object v9, v0, Lio/github/ybshayu/ns/ui/page/AppsPage;->repo:Lio/github/ybshayu/ns/data/AppRepo;

    invoke-virtual {v9, v2}, Lio/github/ybshayu/ns/data/AppRepo;->iconOf(Lio/github/ybshayu/ns/data/AppRepo$Entry;)Landroid/graphics/drawable/Drawable;

    move-result-object v9

    .line 245
    const v11, -0xd0a07

    if-eqz v9, :cond_4

    .line 246
    new-instance v12, Landroid/widget/ImageView;

    invoke-direct {v12, v1}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 247
    invoke-virtual {v12, v9}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 248
    sget-object v9, Landroid/widget/ImageView$ScaleType;->FIT_CENTER:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v12, v9}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    .line 249
    const/16 v13, 0x22

    const/16 v14, 0x22

    const/16 v15, 0x11

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    invoke-static/range {v13 .. v19}, Lio/github/ybshayu/ns/ui/Ui;->flpm(IIIIIII)Landroid/widget/FrameLayout$LayoutParams;

    move-result-object v9

    invoke-virtual {v8, v12, v9}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 250
    goto :goto_4

    .line 251
    :cond_4
    iget-object v9, v2, Lio/github/ybshayu/ns/data/AppRepo$Entry;->iconPath:Ljava/lang/String;

    if-eqz v9, :cond_5

    iget-object v9, v2, Lio/github/ybshayu/ns/data/AppRepo$Entry;->iconPath:Ljava/lang/String;

    goto :goto_3

    :cond_5
    sget-object v9, Lio/github/ybshayu/ns/ui/IconPaths;->GRID:Ljava/lang/String;

    :goto_3
    const/high16 v12, 0x42080000    # 34.0f

    invoke-static {v1, v9, v12, v11}, Lio/github/ybshayu/ns/ui/Ui;->icon(Landroid/content/Context;Ljava/lang/String;FI)Lio/github/ybshayu/ns/ui/IconView;

    move-result-object v9

    .line 253
    const/16 v12, 0x22

    invoke-static {v12, v12, v7}, Lio/github/ybshayu/ns/ui/Ui;->flGravity(III)Landroid/widget/FrameLayout$LayoutParams;

    move-result-object v12

    invoke-virtual {v8, v9, v12}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 255
    :goto_4
    const/16 v9, 0x32

    invoke-static {v9, v9}, Lio/github/ybshayu/ns/ui/Ui;->lp(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v9

    invoke-virtual {v4, v8, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 257
    iget-object v8, v2, Lio/github/ybshayu/ns/data/AppRepo$Entry;->label:Ljava/lang/String;

    const/high16 v9, 0x41500000    # 13.0f

    invoke-static {v1, v8, v9, v11, v6}, Lio/github/ybshayu/ns/ui/Ui;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v8

    .line 258
    invoke-virtual {v8, v6}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 259
    sget-object v9, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v8, v9}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 260
    invoke-virtual {v8, v7}, Landroid/widget/TextView;->setGravity(I)V

    .line 261
    const/4 v12, -0x1

    const/4 v13, -0x2

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x8

    const/16 v17, 0x0

    const/16 v18, 0x0

    invoke-static/range {v12 .. v18}, Lio/github/ybshayu/ns/ui/Ui;->lpm(IIFIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v9

    invoke-virtual {v4, v8, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 263
    iget-object v8, v2, Lio/github/ybshayu/ns/data/AppRepo$Entry;->desc:Ljava/lang/String;

    if-eqz v8, :cond_6

    iget-object v8, v2, Lio/github/ybshayu/ns/data/AppRepo$Entry;->desc:Ljava/lang/String;

    invoke-virtual {v8}, Ljava/lang/String;->length()I

    move-result v8

    if-lez v8, :cond_6

    iget-object v8, v2, Lio/github/ybshayu/ns/data/AppRepo$Entry;->desc:Ljava/lang/String;

    goto :goto_5

    :cond_6
    iget-object v8, v2, Lio/github/ybshayu/ns/data/AppRepo$Entry;->pkg:Ljava/lang/String;

    invoke-static {v8}, Lio/github/ybshayu/ns/ui/page/AppsPage;->shortPkg(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    :goto_5
    const/high16 v9, 0x41300000    # 11.0f

    invoke-static {v1, v8, v9, v11, v5}, Lio/github/ybshayu/ns/ui/Ui;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v5

    .line 265
    const v8, 0x3ee66666    # 0.45f

    invoke-virtual {v5, v8}, Landroid/widget/TextView;->setAlpha(F)V

    .line 266
    invoke-virtual {v5, v7}, Landroid/widget/TextView;->setGravity(I)V

    .line 267
    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 268
    sget-object v8, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v5, v8}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 269
    const/4 v11, -0x1

    const/4 v12, -0x2

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x3

    const/16 v16, 0x0

    const/16 v17, 0x0

    invoke-static/range {v11 .. v17}, Lio/github/ybshayu/ns/ui/Ui;->lpm(IIFIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v8

    invoke-virtual {v4, v5, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 272
    iget-boolean v4, v0, Lio/github/ybshayu/ns/ui/page/AppsPage;->arrangeMode:Z

    if-eqz v4, :cond_7

    .line 273
    const/high16 v4, 0x41700000    # 15.0f

    const-string v5, "\u00d7"

    invoke-static {v1, v5, v4, v10, v6}, Lio/github/ybshayu/ns/ui/Ui;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v1

    .line 274
    invoke-virtual {v1, v7}, Landroid/widget/TextView;->setGravity(I)V

    .line 275
    const v4, -0x4cd9e2

    const v5, -0xfaf8f6

    invoke-static {v4, v5}, Lio/github/ybshayu/ns/ui/Ui;->oval(II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v4

    invoke-virtual {v1, v4}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 276
    new-instance v4, Lio/github/ybshayu/ns/ui/page/AppsPage$4;

    invoke-direct {v4, v0, v2}, Lio/github/ybshayu/ns/ui/page/AppsPage$4;-><init>(Lio/github/ybshayu/ns/ui/page/AppsPage;Lio/github/ybshayu/ns/data/AppRepo$Entry;)V

    invoke-virtual {v1, v4}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 281
    const/16 v5, 0x18

    const/16 v6, 0x18

    const v7, 0x800035

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    invoke-static/range {v5 .. v11}, Lio/github/ybshayu/ns/ui/Ui;->flpm(IIIIIII)Landroid/widget/FrameLayout$LayoutParams;

    move-result-object v4

    invoke-virtual {v3, v1, v4}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 284
    :cond_7
    new-instance v1, Lio/github/ybshayu/ns/ui/page/AppsPage$5;

    invoke-direct {v1, v0, v2}, Lio/github/ybshayu/ns/ui/page/AppsPage$5;-><init>(Lio/github/ybshayu/ns/ui/page/AppsPage;Lio/github/ybshayu/ns/data/AppRepo$Entry;)V

    invoke-virtual {v3, v1}, Landroid/widget/FrameLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 293
    new-instance v1, Lio/github/ybshayu/ns/ui/page/AppsPage$6;

    invoke-direct {v1, v0, v2}, Lio/github/ybshayu/ns/ui/page/AppsPage$6;-><init>(Lio/github/ybshayu/ns/ui/page/AppsPage;Lio/github/ybshayu/ns/data/AppRepo$Entry;)V

    invoke-virtual {v3, v1}, Landroid/widget/FrameLayout;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V

    .line 300
    return-object v3
.end method

.method private labelOf(Ljava/lang/String;)Ljava/lang/String;
    .locals 3

    .line 606
    iget-object v0, p0, Lio/github/ybshayu/ns/ui/page/AppsPage;->repo:Lio/github/ybshayu/ns/data/AppRepo;

    invoke-virtual {v0}, Lio/github/ybshayu/ns/data/AppRepo;->apps()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lio/github/ybshayu/ns/data/AppRepo$Entry;

    .line 607
    iget-object v2, v1, Lio/github/ybshayu/ns/data/AppRepo$Entry;->pkg:Ljava/lang/String;

    invoke-virtual {p1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    iget-object p1, v1, Lio/github/ybshayu/ns/data/AppRepo$Entry;->label:Ljava/lang/String;

    return-object p1

    .line 608
    :cond_0
    goto :goto_0

    .line 609
    :cond_1
    return-object p1
.end method

.method private static menuBtn(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;II)Landroid/widget/LinearLayout;
    .locals 8

    .line 374
    invoke-static {p0}, Lio/github/ybshayu/ns/ui/Ui;->row(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v0

    .line 375
    const/16 v1, 0x11

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 376
    new-instance v1, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v1}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 377
    const/high16 v2, 0x41a00000    # 20.0f

    invoke-virtual {v1, v2}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 378
    invoke-virtual {v1, p3}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 379
    const/4 p3, 0x2

    const v3, 0x33ffffff

    invoke-virtual {v1, p3, v3}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 380
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 381
    const/16 p3, 0x18

    const/16 v1, 0xd

    invoke-virtual {v0, p3, v1, p3, v1}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 382
    invoke-static {p0, p1, v2, p4}, Lio/github/ybshayu/ns/ui/Ui;->icon(Landroid/content/Context;Ljava/lang/String;FI)Lio/github/ybshayu/ns/ui/IconView;

    move-result-object p1

    const/16 v1, 0x14

    const/16 v2, 0x14

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/16 v6, 0x8

    const/4 v7, 0x0

    invoke-static/range {v1 .. v7}, Lio/github/ybshayu/ns/ui/Ui;->lpm(IIFIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object p3

    invoke-virtual {v0, p1, p3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 383
    const/high16 p1, 0x41980000    # 19.0f

    const/4 p3, 0x1

    invoke-static {p0, p2, p1, p4, p3}, Lio/github/ybshayu/ns/ui/Ui;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object p0

    invoke-virtual {v0, p0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 384
    return-object v0
.end method

.method private onTileClick(Ljava/lang/String;)V
    .locals 2

    .line 547
    iget-object v0, p0, Lio/github/ybshayu/ns/ui/page/AppsPage;->selectedPkg:Ljava/lang/String;

    if-nez v0, :cond_0

    .line 548
    iput-object p1, p0, Lio/github/ybshayu/ns/ui/page/AppsPage;->selectedPkg:Ljava/lang/String;

    .line 549
    invoke-direct {p0}, Lio/github/ybshayu/ns/ui/page/AppsPage;->buildGrid()V

    .line 550
    return-void

    .line 552
    :cond_0
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    .line 553
    iput-object v1, p0, Lio/github/ybshayu/ns/ui/page/AppsPage;->selectedPkg:Ljava/lang/String;

    .line 554
    invoke-direct {p0}, Lio/github/ybshayu/ns/ui/page/AppsPage;->buildGrid()V

    .line 555
    return-void

    .line 557
    :cond_1
    iget-object v0, p0, Lio/github/ybshayu/ns/ui/page/AppsPage;->selectedPkg:Ljava/lang/String;

    invoke-direct {p0, v0, p1}, Lio/github/ybshayu/ns/ui/page/AppsPage;->swapOrder(Ljava/lang/String;Ljava/lang/String;)V

    .line 558
    iput-object v1, p0, Lio/github/ybshayu/ns/ui/page/AppsPage;->selectedPkg:Ljava/lang/String;

    .line 559
    invoke-direct {p0}, Lio/github/ybshayu/ns/ui/page/AppsPage;->buildGrid()V

    .line 560
    return-void
.end method

.method private performUninstall(Lio/github/ybshayu/ns/data/AppRepo$Entry;)V
    .locals 3

    .line 388
    iget-object v0, p0, Lio/github/ybshayu/ns/ui/page/AppsPage;->host:Lio/github/ybshayu/ns/ui/page/Page$Host;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lio/github/ybshayu/ns/ui/page/AppsPage;->host:Lio/github/ybshayu/ns/ui/page/Page$Host;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u6b63\u5728\u5378\u8f7d "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p1, Lio/github/ybshayu/ns/data/AppRepo$Entry;->label:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Lio/github/ybshayu/ns/ui/page/Page$Host;->toast(Ljava/lang/String;)V

    .line 389
    :cond_0
    invoke-virtual {p0}, Lio/github/ybshayu/ns/ui/page/AppsPage;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    .line 390
    new-instance v1, Ljava/lang/Thread;

    new-instance v2, Lio/github/ybshayu/ns/ui/page/AppsPage$11;

    invoke-direct {v2, p0, v0, p1}, Lio/github/ybshayu/ns/ui/page/AppsPage$11;-><init>(Lio/github/ybshayu/ns/ui/page/AppsPage;Landroid/content/Context;Lio/github/ybshayu/ns/data/AppRepo$Entry;)V

    const-string p1, "uninstall"

    invoke-direct {v1, v2, p1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 414
    invoke-virtual {v1}, Ljava/lang/Thread;->start()V

    .line 415
    return-void
.end method

.method private restoreApp(Ljava/lang/String;)V
    .locals 2

    .line 591
    iget-object v0, p0, Lio/github/ybshayu/ns/ui/page/AppsPage;->prefs:Lio/github/ybshayu/ns/data/Prefs;

    if-nez v0, :cond_0

    return-void

    .line 592
    :cond_0
    invoke-virtual {v0}, Lio/github/ybshayu/ns/data/Prefs;->getHiddenApps()Ljava/util/ArrayList;

    move-result-object v0

    .line 593
    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    .line 594
    iget-object v1, p0, Lio/github/ybshayu/ns/ui/page/AppsPage;->prefs:Lio/github/ybshayu/ns/data/Prefs;

    invoke-virtual {v1, v0}, Lio/github/ybshayu/ns/data/Prefs;->setHiddenApps(Ljava/util/ArrayList;)V

    .line 597
    iget-object v0, p0, Lio/github/ybshayu/ns/ui/page/AppsPage;->prefs:Lio/github/ybshayu/ns/data/Prefs;

    invoke-virtual {v0}, Lio/github/ybshayu/ns/data/Prefs;->getAppOrder()Ljava/util/ArrayList;

    move-result-object v0

    .line 598
    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 599
    :cond_1
    iget-object p1, p0, Lio/github/ybshayu/ns/ui/page/AppsPage;->prefs:Lio/github/ybshayu/ns/data/Prefs;

    invoke-virtual {p1, v0}, Lio/github/ybshayu/ns/data/Prefs;->setAppOrder(Ljava/util/ArrayList;)V

    .line 601
    invoke-direct {p0}, Lio/github/ybshayu/ns/ui/page/AppsPage;->buildGrid()V

    .line 602
    invoke-direct {p0}, Lio/github/ybshayu/ns/ui/page/AppsPage;->buildHiddenList()V

    .line 603
    return-void
.end method

.method private static shortPkg(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    .line 304
    if-nez p0, :cond_0

    const-string p0, ""

    return-object p0

    .line 305
    :cond_0
    const/16 v0, 0x2e

    invoke-virtual {p0, v0}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v0

    .line 306
    if-ltz v0, :cond_1

    add-int/lit8 v0, v0, 0x1

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    if-ge v0, v1, :cond_1

    invoke-virtual {p0, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    :cond_1
    return-object p0
.end method

.method private showHiddenOverlay()V
    .locals 4

    .line 615
    iget-object v0, p0, Lio/github/ybshayu/ns/ui/page/AppsPage;->hiddenOverlay:Landroid/view/View;

    if-eqz v0, :cond_0

    return-void

    .line 616
    :cond_0
    invoke-virtual {p0}, Lio/github/ybshayu/ns/ui/page/AppsPage;->getContext()Landroid/content/Context;

    move-result-object v0

    .line 617
    invoke-static {v0}, Lio/github/ybshayu/ns/ui/Ui;->frame(Landroid/content/Context;)Landroid/widget/FrameLayout;

    move-result-object v0

    .line 618
    const v1, -0x5faf8f6

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->setBackgroundColor(I)V

    .line 619
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->setClickable(Z)V

    .line 620
    new-instance v1, Lio/github/ybshayu/ns/ui/page/AppsPage$16;

    invoke-direct {v1, p0}, Lio/github/ybshayu/ns/ui/page/AppsPage$16;-><init>(Lio/github/ybshayu/ns/ui/page/AppsPage;)V

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 625
    iput-object v0, p0, Lio/github/ybshayu/ns/ui/page/AppsPage;->hiddenOverlay:Landroid/view/View;

    .line 626
    invoke-direct {p0}, Lio/github/ybshayu/ns/ui/page/AppsPage;->buildHiddenList()V

    .line 631
    iget-object v1, p0, Lio/github/ybshayu/ns/ui/page/AppsPage;->host:Lio/github/ybshayu/ns/ui/page/Page$Host;

    if-eqz v1, :cond_1

    iget-object v1, p0, Lio/github/ybshayu/ns/ui/page/AppsPage;->host:Lio/github/ybshayu/ns/ui/page/Page$Host;

    invoke-interface {v1}, Lio/github/ybshayu/ns/ui/page/Page$Host;->overlayHost()Landroid/view/ViewGroup;

    move-result-object v1

    if-eqz v1, :cond_1

    iget-object v1, p0, Lio/github/ybshayu/ns/ui/page/AppsPage;->host:Lio/github/ybshayu/ns/ui/page/Page$Host;

    invoke-interface {v1}, Lio/github/ybshayu/ns/ui/page/Page$Host;->overlayHost()Landroid/view/ViewGroup;

    move-result-object v1

    goto :goto_0

    :cond_1
    move-object v1, p0

    .line 632
    :goto_0
    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v3, -0x1

    invoke-direct {v2, v3, v3}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v0, v2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 634
    invoke-virtual {v0}, Landroid/widget/FrameLayout;->bringToFront()V

    .line 635
    return-void
.end method

.method private showUninstallOverlay(Lio/github/ybshayu/ns/data/AppRepo$Entry;)V
    .locals 17

    .line 312
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-virtual/range {p0 .. p0}, Lio/github/ybshayu/ns/ui/page/AppsPage;->dismissUninstallOverlay()V

    .line 313
    invoke-virtual/range {p0 .. p0}, Lio/github/ybshayu/ns/ui/page/AppsPage;->getContext()Landroid/content/Context;

    move-result-object v2

    .line 315
    new-instance v3, Landroid/widget/FrameLayout;

    invoke-direct {v3, v2}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 316
    const/high16 v4, -0x67000000

    invoke-virtual {v3, v4}, Landroid/widget/FrameLayout;->setBackgroundColor(I)V

    .line 317
    const/4 v4, 0x1

    invoke-virtual {v3, v4}, Landroid/widget/FrameLayout;->setClickable(Z)V

    .line 319
    invoke-static {v2}, Lio/github/ybshayu/ns/ui/Ui;->row(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v5

    .line 320
    const/16 v6, 0x11

    invoke-virtual {v5, v6}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 323
    iget-object v7, v0, Lio/github/ybshayu/ns/ui/page/AppsPage;->prefs:Lio/github/ybshayu/ns/data/Prefs;

    if-eqz v7, :cond_0

    iget-object v8, v1, Lio/github/ybshayu/ns/data/AppRepo$Entry;->pkg:Ljava/lang/String;

    invoke-virtual {v7, v8}, Lio/github/ybshayu/ns/data/Prefs;->isFav(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_0

    goto :goto_0

    :cond_0
    const/4 v4, 0x0

    .line 324
    :goto_0
    if-eqz v4, :cond_1

    const-string v7, "M4.5 12.5l5 5 10-11"

    goto :goto_1

    :cond_1
    const-string v7, "M9 3h6l-1 6 3 3v2H7v-2l3-3-1-6ZM12 14v7"

    .line 325
    :goto_1
    if-eqz v4, :cond_2

    const-string v8, "\u53d6\u6d88\u5e38\u7528"

    goto :goto_2

    :cond_2
    const-string v8, "\u8bbe\u4e3a\u5e38\u7528"

    :goto_2
    if-eqz v4, :cond_3

    const v4, -0x1ad19410

    goto :goto_3

    :cond_3
    const v4, -0x1ac5bbb0

    .line 324
    :goto_3
    const/4 v9, -0x1

    invoke-static {v2, v7, v8, v4, v9}, Lio/github/ybshayu/ns/ui/page/AppsPage;->menuBtn(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;II)Landroid/widget/LinearLayout;

    move-result-object v4

    .line 326
    new-instance v7, Lio/github/ybshayu/ns/ui/page/AppsPage$7;

    invoke-direct {v7, v0, v1}, Lio/github/ybshayu/ns/ui/page/AppsPage$7;-><init>(Lio/github/ybshayu/ns/ui/page/AppsPage;Lio/github/ybshayu/ns/data/AppRepo$Entry;)V

    invoke-virtual {v4, v7}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 337
    const/4 v10, -0x2

    const/4 v11, -0x2

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/16 v15, 0xa

    const/16 v16, 0x0

    invoke-static/range {v10 .. v16}, Lio/github/ybshayu/ns/ui/Ui;->lpm(IIFIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v7

    invoke-virtual {v5, v4, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 340
    const v4, -0x1a4cd9e2

    const-string v7, "M4 7h16M9 7V4h6v3M6 7l1 13h10l1-13M10 11v6M14 11v6"

    const-string v8, "\u5378\u8f7d"

    invoke-static {v2, v7, v8, v4, v9}, Lio/github/ybshayu/ns/ui/page/AppsPage;->menuBtn(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;II)Landroid/widget/LinearLayout;

    move-result-object v2

    .line 341
    new-instance v4, Lio/github/ybshayu/ns/ui/page/AppsPage$8;

    invoke-direct {v4, v0, v1}, Lio/github/ybshayu/ns/ui/page/AppsPage$8;-><init>(Lio/github/ybshayu/ns/ui/page/AppsPage;Lio/github/ybshayu/ns/data/AppRepo$Entry;)V

    invoke-virtual {v2, v4}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 347
    invoke-virtual {v5, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 349
    new-instance v1, Lio/github/ybshayu/ns/ui/page/AppsPage$9;

    invoke-direct {v1, v0}, Lio/github/ybshayu/ns/ui/page/AppsPage$9;-><init>(Lio/github/ybshayu/ns/ui/page/AppsPage;)V

    invoke-virtual {v3, v1}, Landroid/widget/FrameLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 355
    const/4 v1, -0x2

    invoke-static {v1, v1, v6}, Lio/github/ybshayu/ns/ui/Ui;->flGravity(III)Landroid/widget/FrameLayout$LayoutParams;

    move-result-object v1

    invoke-virtual {v3, v5, v1}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 359
    new-instance v1, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v1, v9, v9}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v3, v1}, Lio/github/ybshayu/ns/ui/page/AppsPage;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 361
    iput-object v3, v0, Lio/github/ybshayu/ns/ui/page/AppsPage;->uninstallOverlay:Landroid/view/View;

    .line 363
    new-instance v1, Lio/github/ybshayu/ns/ui/page/AppsPage$10;

    invoke-direct {v1, v0}, Lio/github/ybshayu/ns/ui/page/AppsPage$10;-><init>(Lio/github/ybshayu/ns/ui/page/AppsPage;)V

    iput-object v1, v0, Lio/github/ybshayu/ns/ui/page/AppsPage;->uninstallAutoHide:Ljava/lang/Runnable;

    .line 368
    iget-object v2, v0, Lio/github/ybshayu/ns/ui/page/AppsPage;->main:Landroid/os/Handler;

    const-wide/16 v3, 0x1388

    invoke-virtual {v2, v1, v3, v4}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 369
    return-void
.end method

.method private static sortByOrder(Ljava/util/List;Ljava/util/List;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lio/github/ybshayu/ns/data/AppRepo$Entry;",
            ">;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 520
    if-eqz p1, :cond_1

    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 521
    :cond_0
    new-instance v0, Lio/github/ybshayu/ns/ui/page/AppsPage$15;

    invoke-direct {v0, p1}, Lio/github/ybshayu/ns/ui/page/AppsPage$15;-><init>(Ljava/util/List;)V

    invoke-static {p0, v0}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    .line 531
    return-void

    .line 520
    :cond_1
    :goto_0
    return-void
.end method

.method private swapOrder(Ljava/lang/String;Ljava/lang/String;)V
    .locals 3

    .line 563
    iget-object v0, p0, Lio/github/ybshayu/ns/ui/page/AppsPage;->prefs:Lio/github/ybshayu/ns/data/Prefs;

    if-nez v0, :cond_0

    return-void

    .line 564
    :cond_0
    invoke-direct {p0}, Lio/github/ybshayu/ns/ui/page/AppsPage;->currentOrderList()Ljava/util/ArrayList;

    move-result-object v0

    .line 565
    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->indexOf(Ljava/lang/Object;)I

    move-result v1

    .line 566
    invoke-virtual {v0, p2}, Ljava/util/ArrayList;->indexOf(Ljava/lang/Object;)I

    move-result v2

    .line 567
    if-ltz v1, :cond_3

    if-gez v2, :cond_1

    goto :goto_0

    .line 568
    :cond_1
    invoke-virtual {v0, v1, p2}, Ljava/util/ArrayList;->set(ILjava/lang/Object;)Ljava/lang/Object;

    .line 569
    invoke-virtual {v0, v2, p1}, Ljava/util/ArrayList;->set(ILjava/lang/Object;)Ljava/lang/Object;

    .line 570
    iget-object p1, p0, Lio/github/ybshayu/ns/ui/page/AppsPage;->prefs:Lio/github/ybshayu/ns/data/Prefs;

    invoke-virtual {p1, v0}, Lio/github/ybshayu/ns/data/Prefs;->setAppOrder(Ljava/util/ArrayList;)V

    .line 571
    iget-object p1, p0, Lio/github/ybshayu/ns/ui/page/AppsPage;->host:Lio/github/ybshayu/ns/ui/page/Page$Host;

    if-eqz p1, :cond_2

    iget-object p1, p0, Lio/github/ybshayu/ns/ui/page/AppsPage;->host:Lio/github/ybshayu/ns/ui/page/Page$Host;

    const-string p2, "\u5df2\u4ea4\u6362\u4f4d\u7f6e"

    invoke-interface {p1, p2}, Lio/github/ybshayu/ns/ui/page/Page$Host;->toast(Ljava/lang/String;)V

    .line 572
    :cond_2
    return-void

    .line 567
    :cond_3
    :goto_0
    return-void
.end method

.method private updateArrangeBar()V
    .locals 4

    .line 507
    iget-object v0, p0, Lio/github/ybshayu/ns/ui/page/AppsPage;->arrangeBar:Landroid/widget/LinearLayout;

    if-nez v0, :cond_0

    return-void

    .line 508
    :cond_0
    iget-object v0, p0, Lio/github/ybshayu/ns/ui/page/AppsPage;->prefs:Lio/github/ybshayu/ns/data/Prefs;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Lio/github/ybshayu/ns/data/Prefs;->getHiddenApps()Ljava/util/ArrayList;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    .line 509
    :goto_0
    iget-object v1, p0, Lio/github/ybshayu/ns/ui/page/AppsPage;->arrangeHint:Landroid/widget/TextView;

    if-eqz v1, :cond_3

    .line 510
    iget-object v2, p0, Lio/github/ybshayu/ns/ui/page/AppsPage;->selectedPkg:Ljava/lang/String;

    if-eqz v2, :cond_2

    .line 511
    const-string v2, "\u5df2\u9009\u4e2d\u4e00\u4e2a \u00b7 \u518d\u70b9\u53e6\u4e00\u4e2a\u6362\u4f4d"

    goto :goto_1

    .line 512
    :cond_2
    const-string v2, "\u70b9\u4e24\u4e2a\u56fe\u6807\u4ea4\u6362\u4f4d\u7f6e \u00b7 \u70b9 \u00d7 \u9690\u85cf"

    .line 510
    :goto_1
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 514
    :cond_3
    iget-object v1, p0, Lio/github/ybshayu/ns/ui/page/AppsPage;->arrangeBar:Landroid/widget/LinearLayout;

    const-string v2, "hid"

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    .line 515
    if-eqz v1, :cond_4

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\u5df2\u9690\u85cf "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 516
    :cond_4
    return-void
.end method

.method private updateArrangeFab()V
    .locals 4

    .line 459
    iget-object v0, p0, Lio/github/ybshayu/ns/ui/page/AppsPage;->arrangeFab:Landroid/widget/TextView;

    if-nez v0, :cond_0

    return-void

    .line 460
    :cond_0
    iget-boolean v1, p0, Lio/github/ybshayu/ns/ui/page/AppsPage;->arrangeMode:Z

    if-eqz v1, :cond_1

    const-string v1, "\u5b8c\u6210"

    goto :goto_0

    :cond_1
    const-string v1, "\u7f16\u8f91"

    :goto_0
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 461
    iget-object v0, p0, Lio/github/ybshayu/ns/ui/page/AppsPage;->arrangeFab:Landroid/widget/TextView;

    const/high16 v1, 0x41d00000    # 26.0f

    .line 462
    iget-boolean v2, p0, Lio/github/ybshayu/ns/ui/page/AppsPage;->arrangeMode:Z

    if-eqz v2, :cond_2

    const v2, -0x1ad19410

    goto :goto_1

    :cond_2
    const v2, -0x33ebe5de    # -3.8824072E7f

    .line 463
    :goto_1
    iget-boolean v3, p0, Lio/github/ybshayu/ns/ui/page/AppsPage;->arrangeMode:Z

    if-eqz v3, :cond_3

    const v3, -0x7fd19410

    goto :goto_2

    :cond_3
    const v3, 0x40ffffff    # 7.9999995f

    .line 461
    :goto_2
    invoke-static {v1, v2, v3}, Lio/github/ybshayu/ns/ui/Ui;->glass(FII)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 464
    return-void
.end method

.method private updateFade()V
    .locals 3

    .line 80
    iget-object v0, p0, Lio/github/ybshayu/ns/ui/page/AppsPage;->svScroll:Landroid/widget/ScrollView;

    if-eqz v0, :cond_4

    iget-object v1, p0, Lio/github/ybshayu/ns/ui/page/AppsPage;->svFade:Landroid/view/View;

    if-nez v1, :cond_0

    goto :goto_2

    .line 81
    :cond_0
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/ScrollView;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    .line 82
    if-eqz v0, :cond_3

    invoke-virtual {v0}, Landroid/view/View;->getHeight()I

    move-result v1

    if-gtz v1, :cond_1

    goto :goto_1

    .line 83
    :cond_1
    invoke-virtual {v0}, Landroid/view/View;->getBottom()I

    move-result v0

    iget-object v1, p0, Lio/github/ybshayu/ns/ui/page/AppsPage;->svScroll:Landroid/widget/ScrollView;

    invoke-virtual {v1}, Landroid/widget/ScrollView;->getHeight()I

    move-result v1

    sub-int/2addr v0, v1

    iget-object v1, p0, Lio/github/ybshayu/ns/ui/page/AppsPage;->svScroll:Landroid/widget/ScrollView;

    invoke-virtual {v1}, Landroid/widget/ScrollView;->getScrollY()I

    move-result v1

    sub-int/2addr v0, v1

    .line 84
    iget-object v1, p0, Lio/github/ybshayu/ns/ui/page/AppsPage;->svFade:Landroid/view/View;

    const/16 v2, 0x8

    if-le v0, v2, :cond_2

    const/high16 v0, 0x3f800000    # 1.0f

    goto :goto_0

    :cond_2
    const/4 v0, 0x0

    :goto_0
    invoke-virtual {v1, v0}, Landroid/view/View;->setAlpha(F)V

    .line 85
    return-void

    .line 82
    :cond_3
    :goto_1
    return-void

    .line 80
    :cond_4
    :goto_2
    return-void
.end method


# virtual methods
.method public dismissUninstallOverlay()V
    .locals 3

    .line 149
    iget-object v0, p0, Lio/github/ybshayu/ns/ui/page/AppsPage;->uninstallAutoHide:Ljava/lang/Runnable;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 150
    iget-object v2, p0, Lio/github/ybshayu/ns/ui/page/AppsPage;->main:Landroid/os/Handler;

    invoke-virtual {v2, v0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 151
    iput-object v1, p0, Lio/github/ybshayu/ns/ui/page/AppsPage;->uninstallAutoHide:Ljava/lang/Runnable;

    .line 153
    :cond_0
    iget-object v0, p0, Lio/github/ybshayu/ns/ui/page/AppsPage;->uninstallOverlay:Landroid/view/View;

    if-eqz v0, :cond_2

    .line 154
    invoke-virtual {v0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    .line 155
    if-eqz v0, :cond_1

    iget-object v2, p0, Lio/github/ybshayu/ns/ui/page/AppsPage;->uninstallOverlay:Landroid/view/View;

    invoke-virtual {v0, v2}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    .line 156
    :cond_1
    iput-object v1, p0, Lio/github/ybshayu/ns/ui/page/AppsPage;->uninstallOverlay:Landroid/view/View;

    .line 158
    :cond_2
    return-void
.end method

.method public exitArrange()V
    .locals 1

    .line 439
    invoke-direct {p0}, Lio/github/ybshayu/ns/ui/page/AppsPage;->dismissHiddenOverlay()V

    .line 440
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lio/github/ybshayu/ns/ui/page/AppsPage;->setArrangeMode(Z)V

    .line 441
    return-void
.end method

.method public onAppsChanged()V
    .locals 0

    .line 162
    invoke-direct {p0}, Lio/github/ybshayu/ns/ui/page/AppsPage;->buildGrid()V

    .line 163
    return-void
.end method

.method public setArrangeMode(Z)V
    .locals 1

    .line 429
    iget-boolean v0, p0, Lio/github/ybshayu/ns/ui/page/AppsPage;->arrangeMode:Z

    if-ne v0, p1, :cond_0

    return-void

    .line 430
    :cond_0
    iput-boolean p1, p0, Lio/github/ybshayu/ns/ui/page/AppsPage;->arrangeMode:Z

    .line 431
    const/4 v0, 0x0

    iput-object v0, p0, Lio/github/ybshayu/ns/ui/page/AppsPage;->selectedPkg:Ljava/lang/String;

    .line 432
    invoke-direct {p0}, Lio/github/ybshayu/ns/ui/page/AppsPage;->updateArrangeFab()V

    .line 433
    iget-object v0, p0, Lio/github/ybshayu/ns/ui/page/AppsPage;->arrangeBar:Landroid/widget/LinearLayout;

    if-eqz v0, :cond_2

    if-eqz p1, :cond_1

    const/4 p1, 0x0

    goto :goto_0

    :cond_1
    const/16 p1, 0x8

    :goto_0
    invoke-virtual {v0, p1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 434
    :cond_2
    invoke-direct {p0}, Lio/github/ybshayu/ns/ui/page/AppsPage;->buildGrid()V

    .line 435
    return-void
.end method

.method public setListener(Lio/github/ybshayu/ns/ui/page/AppsPage$Listener;)V
    .locals 0

    .line 144
    iput-object p1, p0, Lio/github/ybshayu/ns/ui/page/AppsPage;->listener:Lio/github/ybshayu/ns/ui/page/AppsPage$Listener;

    .line 145
    return-void
.end method
