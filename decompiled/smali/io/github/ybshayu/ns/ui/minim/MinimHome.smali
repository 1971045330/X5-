.class public Lio/github/ybshayu/ns/ui/minim/MinimHome;
.super Landroid/widget/FrameLayout;
.source "MinimHome.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lio/github/ybshayu/ns/ui/minim/MinimHome$Listener;,
        Lio/github/ybshayu/ns/ui/minim/MinimHome$GripPill;
    }
.end annotation


# static fields
.field private static final GRIP_W:I = 0x1e

.field private static final IDLE:I = 0x0

.field public static final MUSIC:I = 0x1

.field public static final NAV:I = 0x0

.field private static final PILL_H:I = 0x50

.field private static final PILL_W:I = 0x6

.field private static final SWAP:I = 0x2

.field public static final WAPP:I = 0x2


# instance fields
.field private appCard:Lio/github/ybshayu/ns/ui/minim/MinimAppCard;

.field private final cardViews:[Landroid/view/View;

.field private downCard:I

.field private downX:F

.field private downY:F

.field private expanded:I

.field private listener:Lio/github/ybshayu/ns/ui/minim/MinimHome$Listener;

.field private mode:I

.field private musicCard:Lio/github/ybshayu/ns/ui/minim/MinimMusicCard;

.field private navCard:Lio/github/ybshayu/ns/ui/minim/MinimNavCard;

.field private pickedUp:Z

.field private final prefs:Lio/github/ybshayu/ns/data/Prefs;

.field private final repo:Lio/github/ybshayu/ns/data/AppRepo;

.field private final row:Landroid/widget/LinearLayout;

.field private final slots:[I

.field private swapTo:I


# direct methods
.method public constructor <init>(Landroid/content/Context;Lio/github/ybshayu/ns/data/AppRepo;Lio/github/ybshayu/ns/data/Prefs;)V
    .locals 2

    .line 94
    invoke-direct {p0, p1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 75
    const/4 v0, 0x3

    new-array v1, v0, [Landroid/view/View;

    iput-object v1, p0, Lio/github/ybshayu/ns/ui/minim/MinimHome;->cardViews:[Landroid/view/View;

    .line 78
    new-array v0, v0, [I

    iput-object v0, p0, Lio/github/ybshayu/ns/ui/minim/MinimHome;->slots:[I

    .line 80
    const/4 v0, -0x1

    iput v0, p0, Lio/github/ybshayu/ns/ui/minim/MinimHome;->expanded:I

    .line 86
    const/4 v1, 0x0

    iput v1, p0, Lio/github/ybshayu/ns/ui/minim/MinimHome;->mode:I

    .line 88
    iput v0, p0, Lio/github/ybshayu/ns/ui/minim/MinimHome;->downCard:I

    .line 89
    iput v0, p0, Lio/github/ybshayu/ns/ui/minim/MinimHome;->swapTo:I

    .line 95
    iput-object p3, p0, Lio/github/ybshayu/ns/ui/minim/MinimHome;->prefs:Lio/github/ybshayu/ns/data/Prefs;

    .line 96
    iput-object p2, p0, Lio/github/ybshayu/ns/ui/minim/MinimHome;->repo:Lio/github/ybshayu/ns/data/AppRepo;

    .line 98
    invoke-direct {p0}, Lio/github/ybshayu/ns/ui/minim/MinimHome;->loadSlots()V

    .line 100
    invoke-static {p1}, Lio/github/ybshayu/ns/ui/Ui;->row(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object p2

    iput-object p2, p0, Lio/github/ybshayu/ns/ui/minim/MinimHome;->row:Landroid/widget/LinearLayout;

    .line 105
    new-instance p3, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {p3, v0, v0}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p0, p2, p3}, Lio/github/ybshayu/ns/ui/minim/MinimHome;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 107
    invoke-direct {p0, p1}, Lio/github/ybshayu/ns/ui/minim/MinimHome;->buildCards(Landroid/content/Context;)V

    .line 108
    return-void
.end method

.method static synthetic access$000(Lio/github/ybshayu/ns/ui/minim/MinimHome;)Lio/github/ybshayu/ns/ui/minim/MinimHome$Listener;
    .locals 0

    .line 44
    iget-object p0, p0, Lio/github/ybshayu/ns/ui/minim/MinimHome;->listener:Lio/github/ybshayu/ns/ui/minim/MinimHome$Listener;

    return-object p0
.end method

.method static synthetic access$100(Lio/github/ybshayu/ns/ui/minim/MinimHome;)Z
    .locals 0

    .line 44
    iget-boolean p0, p0, Lio/github/ybshayu/ns/ui/minim/MinimHome;->pickedUp:Z

    return p0
.end method

.method static synthetic access$102(Lio/github/ybshayu/ns/ui/minim/MinimHome;Z)Z
    .locals 0

    .line 44
    iput-boolean p1, p0, Lio/github/ybshayu/ns/ui/minim/MinimHome;->pickedUp:Z

    return p1
.end method

.method static synthetic access$200(Lio/github/ybshayu/ns/ui/minim/MinimHome;Landroid/view/View;)I
    .locals 0

    .line 44
    invoke-direct {p0, p1}, Lio/github/ybshayu/ns/ui/minim/MinimHome;->indexOf(Landroid/view/View;)I

    move-result p0

    return p0
.end method

.method static synthetic access$300(Lio/github/ybshayu/ns/ui/minim/MinimHome;)I
    .locals 0

    .line 44
    iget p0, p0, Lio/github/ybshayu/ns/ui/minim/MinimHome;->expanded:I

    return p0
.end method

.method static synthetic access$400(Lio/github/ybshayu/ns/ui/minim/MinimHome;I)V
    .locals 0

    .line 44
    invoke-direct {p0, p1}, Lio/github/ybshayu/ns/ui/minim/MinimHome;->setExpanded(I)V

    return-void
.end method

.method static synthetic access$502(Lio/github/ybshayu/ns/ui/minim/MinimHome;I)I
    .locals 0

    .line 44
    iput p1, p0, Lio/github/ybshayu/ns/ui/minim/MinimHome;->downCard:I

    return p1
.end method

.method private applyCardExpandedStates()V
    .locals 5

    .line 261
    const/4 v0, 0x0

    const/4 v1, 0x0

    :goto_0
    const/4 v2, 0x3

    if-ge v1, v2, :cond_4

    .line 262
    iget-object v2, p0, Lio/github/ybshayu/ns/ui/minim/MinimHome;->cardViews:[Landroid/view/View;

    iget-object v3, p0, Lio/github/ybshayu/ns/ui/minim/MinimHome;->slots:[I

    aget v3, v3, v1

    aget-object v2, v2, v3

    .line 263
    iget v3, p0, Lio/github/ybshayu/ns/ui/minim/MinimHome;->expanded:I

    if-ne v3, v1, :cond_0

    const/4 v3, 0x1

    goto :goto_1

    :cond_0
    const/4 v3, 0x0

    .line 264
    :goto_1
    iget-object v4, p0, Lio/github/ybshayu/ns/ui/minim/MinimHome;->navCard:Lio/github/ybshayu/ns/ui/minim/MinimNavCard;

    if-ne v2, v4, :cond_1

    invoke-virtual {v4, v3}, Lio/github/ybshayu/ns/ui/minim/MinimNavCard;->setExpanded(Z)V

    goto :goto_2

    .line 265
    :cond_1
    iget-object v4, p0, Lio/github/ybshayu/ns/ui/minim/MinimHome;->musicCard:Lio/github/ybshayu/ns/ui/minim/MinimMusicCard;

    if-ne v2, v4, :cond_2

    invoke-virtual {v4, v3}, Lio/github/ybshayu/ns/ui/minim/MinimMusicCard;->setExpanded(Z)V

    goto :goto_2

    .line 266
    :cond_2
    iget-object v4, p0, Lio/github/ybshayu/ns/ui/minim/MinimHome;->appCard:Lio/github/ybshayu/ns/ui/minim/MinimAppCard;

    if-ne v2, v4, :cond_3

    invoke-virtual {v4, v3}, Lio/github/ybshayu/ns/ui/minim/MinimAppCard;->setExpanded(Z)V

    .line 261
    :cond_3
    :goto_2
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 268
    :cond_4
    return-void
.end method

.method private bindCardTap(Landroid/view/View;)V
    .locals 1

    .line 310
    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Landroid/view/View;->setClickable(Z)V

    .line 311
    invoke-virtual {p1, v0}, Landroid/view/View;->setLongClickable(Z)V

    .line 312
    new-instance v0, Lio/github/ybshayu/ns/ui/minim/MinimHome$4;

    invoke-direct {v0, p0, p1}, Lio/github/ybshayu/ns/ui/minim/MinimHome$4;-><init>(Lio/github/ybshayu/ns/ui/minim/MinimHome;Landroid/view/View;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 319
    new-instance v0, Lio/github/ybshayu/ns/ui/minim/MinimHome$5;

    invoke-direct {v0, p0, p1}, Lio/github/ybshayu/ns/ui/minim/MinimHome$5;-><init>(Lio/github/ybshayu/ns/ui/minim/MinimHome;Landroid/view/View;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V

    .line 329
    return-void
.end method

.method private buildCards(Landroid/content/Context;)V
    .locals 4

    .line 113
    new-instance v0, Lio/github/ybshayu/ns/ui/minim/MinimNavCard;

    invoke-direct {v0, p1}, Lio/github/ybshayu/ns/ui/minim/MinimNavCard;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lio/github/ybshayu/ns/ui/minim/MinimHome;->navCard:Lio/github/ybshayu/ns/ui/minim/MinimNavCard;

    .line 114
    new-instance v0, Lio/github/ybshayu/ns/ui/minim/MinimMusicCard;

    invoke-direct {v0, p1}, Lio/github/ybshayu/ns/ui/minim/MinimMusicCard;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lio/github/ybshayu/ns/ui/minim/MinimHome;->musicCard:Lio/github/ybshayu/ns/ui/minim/MinimMusicCard;

    .line 115
    new-instance v0, Lio/github/ybshayu/ns/ui/minim/MinimAppCard;

    iget-object v1, p0, Lio/github/ybshayu/ns/ui/minim/MinimHome;->repo:Lio/github/ybshayu/ns/data/AppRepo;

    iget-object v2, p0, Lio/github/ybshayu/ns/ui/minim/MinimHome;->prefs:Lio/github/ybshayu/ns/data/Prefs;

    invoke-direct {v0, p1, v1, v2}, Lio/github/ybshayu/ns/ui/minim/MinimAppCard;-><init>(Landroid/content/Context;Lio/github/ybshayu/ns/data/AppRepo;Lio/github/ybshayu/ns/data/Prefs;)V

    iput-object v0, p0, Lio/github/ybshayu/ns/ui/minim/MinimHome;->appCard:Lio/github/ybshayu/ns/ui/minim/MinimAppCard;

    .line 116
    iget-object p1, p0, Lio/github/ybshayu/ns/ui/minim/MinimHome;->cardViews:[Landroid/view/View;

    iget-object v1, p0, Lio/github/ybshayu/ns/ui/minim/MinimHome;->navCard:Lio/github/ybshayu/ns/ui/minim/MinimNavCard;

    const/4 v2, 0x0

    aput-object v1, p1, v2

    .line 117
    iget-object v2, p0, Lio/github/ybshayu/ns/ui/minim/MinimHome;->musicCard:Lio/github/ybshayu/ns/ui/minim/MinimMusicCard;

    const/4 v3, 0x1

    aput-object v2, p1, v3

    .line 118
    const/4 v2, 0x2

    aput-object v0, p1, v2

    .line 120
    new-instance p1, Lio/github/ybshayu/ns/ui/minim/MinimHome$1;

    invoke-direct {p1, p0}, Lio/github/ybshayu/ns/ui/minim/MinimHome$1;-><init>(Lio/github/ybshayu/ns/ui/minim/MinimHome;)V

    invoke-virtual {v1, p1}, Lio/github/ybshayu/ns/ui/minim/MinimNavCard;->setListener(Lio/github/ybshayu/ns/ui/minim/MinimNavCard$Listener;)V

    .line 141
    iget-object p1, p0, Lio/github/ybshayu/ns/ui/minim/MinimHome;->musicCard:Lio/github/ybshayu/ns/ui/minim/MinimMusicCard;

    new-instance v0, Lio/github/ybshayu/ns/ui/minim/MinimHome$2;

    invoke-direct {v0, p0}, Lio/github/ybshayu/ns/ui/minim/MinimHome$2;-><init>(Lio/github/ybshayu/ns/ui/minim/MinimHome;)V

    invoke-virtual {p1, v0}, Lio/github/ybshayu/ns/ui/minim/MinimMusicCard;->setListener(Lio/github/ybshayu/ns/ui/minim/MinimMusicCard$Listener;)V

    .line 154
    iget-object p1, p0, Lio/github/ybshayu/ns/ui/minim/MinimHome;->appCard:Lio/github/ybshayu/ns/ui/minim/MinimAppCard;

    new-instance v0, Lio/github/ybshayu/ns/ui/minim/MinimHome$3;

    invoke-direct {v0, p0}, Lio/github/ybshayu/ns/ui/minim/MinimHome$3;-><init>(Lio/github/ybshayu/ns/ui/minim/MinimHome;)V

    invoke-virtual {p1, v0}, Lio/github/ybshayu/ns/ui/minim/MinimAppCard;->setListener(Lio/github/ybshayu/ns/ui/minim/MinimAppCard$Listener;)V

    .line 163
    iget-object p1, p0, Lio/github/ybshayu/ns/ui/minim/MinimHome;->navCard:Lio/github/ybshayu/ns/ui/minim/MinimNavCard;

    invoke-direct {p0, p1}, Lio/github/ybshayu/ns/ui/minim/MinimHome;->bindCardTap(Landroid/view/View;)V

    .line 164
    iget-object p1, p0, Lio/github/ybshayu/ns/ui/minim/MinimHome;->musicCard:Lio/github/ybshayu/ns/ui/minim/MinimMusicCard;

    invoke-direct {p0, p1}, Lio/github/ybshayu/ns/ui/minim/MinimHome;->bindCardTap(Landroid/view/View;)V

    .line 165
    iget-object p1, p0, Lio/github/ybshayu/ns/ui/minim/MinimHome;->appCard:Lio/github/ybshayu/ns/ui/minim/MinimAppCard;

    invoke-direct {p0, p1}, Lio/github/ybshayu/ns/ui/minim/MinimHome;->bindCardTap(Landroid/view/View;)V

    .line 167
    invoke-direct {p0}, Lio/github/ybshayu/ns/ui/minim/MinimHome;->buildRow()V

    .line 168
    return-void
.end method

.method private buildRow()V
    .locals 8

    .line 219
    iget-object v0, p0, Lio/github/ybshayu/ns/ui/minim/MinimHome;->row:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 220
    invoke-direct {p0}, Lio/github/ybshayu/ns/ui/minim/MinimHome;->visibleSlots()[I

    move-result-object v0

    .line 221
    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_0
    array-length v3, v0

    const/4 v4, 0x1

    if-ge v2, v3, :cond_2

    .line 222
    aget v3, v0, v2

    .line 223
    iget-object v5, p0, Lio/github/ybshayu/ns/ui/minim/MinimHome;->cardViews:[Landroid/view/View;

    iget-object v6, p0, Lio/github/ybshayu/ns/ui/minim/MinimHome;->slots:[I

    aget v6, v6, v3

    aget-object v5, v5, v6

    .line 224
    invoke-virtual {v5, v1}, Landroid/view/View;->setVisibility(I)V

    .line 225
    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    .line 226
    iget v7, p0, Lio/github/ybshayu/ns/ui/minim/MinimHome;->expanded:I

    if-ne v7, v3, :cond_0

    const/high16 v3, 0x40000000    # 2.0f

    goto :goto_1

    :cond_0
    const/high16 v3, 0x3f800000    # 1.0f

    :goto_1
    const/4 v7, -0x1

    invoke-direct {v6, v1, v7, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 227
    iget-object v3, p0, Lio/github/ybshayu/ns/ui/minim/MinimHome;->row:Landroid/widget/LinearLayout;

    invoke-virtual {v3, v5, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 228
    array-length v3, v0

    sub-int/2addr v3, v4

    if-ge v2, v3, :cond_1

    .line 229
    iget-object v3, p0, Lio/github/ybshayu/ns/ui/minim/MinimHome;->row:Landroid/widget/LinearLayout;

    invoke-virtual {p0}, Lio/github/ybshayu/ns/ui/minim/MinimHome;->getContext()Landroid/content/Context;

    move-result-object v4

    invoke-direct {p0, v4}, Lio/github/ybshayu/ns/ui/minim/MinimHome;->makeGrip(Landroid/content/Context;)Landroid/view/View;

    move-result-object v4

    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v6, 0x1e

    invoke-direct {v5, v6, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v3, v4, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 221
    :cond_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 234
    :cond_2
    const/4 v2, 0x0

    :goto_2
    const/4 v3, 0x3

    if-ge v2, v3, :cond_6

    .line 235
    nop

    .line 236
    array-length v3, v0

    const/4 v5, 0x0

    :goto_3
    if-ge v5, v3, :cond_4

    aget v6, v0, v5

    if-ne v6, v2, :cond_3

    const/4 v3, 0x1

    goto :goto_4

    :cond_3
    add-int/lit8 v5, v5, 0x1

    goto :goto_3

    :cond_4
    const/4 v3, 0x0

    .line 237
    :goto_4
    if-nez v3, :cond_5

    iget-object v3, p0, Lio/github/ybshayu/ns/ui/minim/MinimHome;->cardViews:[Landroid/view/View;

    iget-object v5, p0, Lio/github/ybshayu/ns/ui/minim/MinimHome;->slots:[I

    aget v5, v5, v2

    aget-object v3, v3, v5

    const/16 v5, 0x8

    invoke-virtual {v3, v5}, Landroid/view/View;->setVisibility(I)V

    .line 234
    :cond_5
    add-int/lit8 v2, v2, 0x1

    goto :goto_2

    .line 239
    :cond_6
    invoke-direct {p0}, Lio/github/ybshayu/ns/ui/minim/MinimHome;->applyCardExpandedStates()V

    .line 241
    iget-object v0, p0, Lio/github/ybshayu/ns/ui/minim/MinimHome;->appCard:Lio/github/ybshayu/ns/ui/minim/MinimAppCard;

    if-eqz v0, :cond_7

    invoke-virtual {v0}, Lio/github/ybshayu/ns/ui/minim/MinimAppCard;->getVisibility()I

    move-result v0

    if-nez v0, :cond_7

    iget-object v0, p0, Lio/github/ybshayu/ns/ui/minim/MinimHome;->appCard:Lio/github/ybshayu/ns/ui/minim/MinimAppCard;

    invoke-virtual {v0}, Lio/github/ybshayu/ns/ui/minim/MinimAppCard;->onShown()V

    .line 242
    :cond_7
    return-void
.end method

.method private cardAt(FF)I
    .locals 5

    .line 395
    const/4 v0, 0x0

    :goto_0
    const/4 v1, 0x3

    const/4 v2, -0x1

    if-ge v0, v1, :cond_3

    .line 396
    iget-object v1, p0, Lio/github/ybshayu/ns/ui/minim/MinimHome;->cardViews:[Landroid/view/View;

    iget-object v3, p0, Lio/github/ybshayu/ns/ui/minim/MinimHome;->slots:[I

    aget v3, v3, v0

    aget-object v1, v1, v3

    .line 397
    if-eqz v1, :cond_2

    invoke-virtual {v1}, Landroid/view/View;->getVisibility()I

    move-result v3

    if-eqz v3, :cond_0

    goto :goto_1

    .line 398
    :cond_0
    invoke-virtual {v1}, Landroid/view/View;->getLeft()I

    move-result v3

    int-to-float v3, v3

    cmpl-float v3, p1, v3

    if-ltz v3, :cond_2

    invoke-virtual {v1}, Landroid/view/View;->getRight()I

    move-result v3

    int-to-float v3, v3

    cmpg-float v3, p1, v3

    if-gtz v3, :cond_2

    invoke-virtual {v1}, Landroid/view/View;->getTop()I

    move-result v3

    int-to-float v3, v3

    cmpl-float v3, p2, v3

    if-ltz v3, :cond_2

    invoke-virtual {v1}, Landroid/view/View;->getBottom()I

    move-result v3

    int-to-float v3, v3

    cmpg-float v3, p2, v3

    if-gtz v3, :cond_2

    .line 399
    iget-object v3, p0, Lio/github/ybshayu/ns/ui/minim/MinimHome;->appCard:Lio/github/ybshayu/ns/ui/minim/MinimAppCard;

    if-ne v1, v3, :cond_1

    invoke-virtual {v1}, Landroid/view/View;->getLeft()I

    move-result v4

    int-to-float v4, v4

    sub-float/2addr p1, v4

    float-to-int p1, p1

    invoke-virtual {v1}, Landroid/view/View;->getTop()I

    move-result v1

    int-to-float v1, v1

    sub-float/2addr p2, v1

    float-to-int p2, p2

    invoke-virtual {v3, p1, p2}, Lio/github/ybshayu/ns/ui/minim/MinimAppCard;->handlesHorizontal(II)Z

    move-result p1

    if-eqz p1, :cond_1

    .line 400
    return v2

    .line 402
    :cond_1
    return v0

    .line 395
    :cond_2
    :goto_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 405
    :cond_3
    return v2
.end method

.method private indexOf(Landroid/view/View;)I
    .locals 3

    .line 337
    const/4 v0, 0x0

    :goto_0
    const/4 v1, 0x3

    if-ge v0, v1, :cond_1

    iget-object v1, p0, Lio/github/ybshayu/ns/ui/minim/MinimHome;->cardViews:[Landroid/view/View;

    iget-object v2, p0, Lio/github/ybshayu/ns/ui/minim/MinimHome;->slots:[I

    aget v2, v2, v0

    aget-object v1, v1, v2

    if-ne v1, p1, :cond_0

    return v0

    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 338
    :cond_1
    const/4 p1, -0x1

    return p1
.end method

.method private loadSlots()V
    .locals 8

    .line 187
    iget-object v0, p0, Lio/github/ybshayu/ns/ui/minim/MinimHome;->prefs:Lio/github/ybshayu/ns/data/Prefs;

    invoke-virtual {v0}, Lio/github/ybshayu/ns/data/Prefs;->getMinimSlots()Ljava/lang/String;

    move-result-object v0

    .line 188
    const/4 v1, 0x3

    new-array v2, v1, [I

    fill-array-data v2, :array_0

    .line 189
    const/4 v3, 0x2

    const/4 v4, 0x0

    if-eqz v0, :cond_2

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v5

    if-nez v5, :cond_0

    goto :goto_2

    .line 194
    :cond_0
    const-string v5, ","

    invoke-virtual {v0, v5}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    .line 195
    nop

    :goto_0
    if-ge v4, v1, :cond_3

    .line 196
    iget-object v5, p0, Lio/github/ybshayu/ns/ui/minim/MinimHome;->slots:[I

    array-length v6, v0

    if-ge v4, v6, :cond_1

    aget-object v6, v0, v4

    aget v7, v2, v4

    invoke-static {v6, v7}, Lio/github/ybshayu/ns/ui/minim/MinimHome;->parseInt(Ljava/lang/String;I)I

    move-result v6

    goto :goto_1

    :cond_1
    aget v6, v2, v4

    :goto_1
    aput v6, v5, v4

    .line 195
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 190
    :cond_2
    :goto_2
    iget-object v0, p0, Lio/github/ybshayu/ns/ui/minim/MinimHome;->slots:[I

    aget v1, v2, v4

    aput v1, v0, v4

    .line 191
    const/4 v1, 0x1

    aget v4, v2, v1

    aput v4, v0, v1

    .line 192
    aget v1, v2, v3

    aput v1, v0, v3

    .line 199
    :cond_3
    iget-object v0, p0, Lio/github/ybshayu/ns/ui/minim/MinimHome;->prefs:Lio/github/ybshayu/ns/data/Prefs;

    invoke-virtual {v0}, Lio/github/ybshayu/ns/data/Prefs;->getMinimExpand()I

    move-result v0

    iput v0, p0, Lio/github/ybshayu/ns/ui/minim/MinimHome;->expanded:I

    .line 200
    const/4 v1, -0x1

    if-lt v0, v1, :cond_4

    if-le v0, v3, :cond_5

    :cond_4
    iput v1, p0, Lio/github/ybshayu/ns/ui/minim/MinimHome;->expanded:I

    .line 201
    :cond_5
    return-void

    :array_0
    .array-data 4
        0x0
        0x1
        0x2
    .end array-data
.end method

.method private makeGrip(Landroid/content/Context;)Landroid/view/View;
    .locals 9

    .line 272
    new-instance v0, Landroid/widget/FrameLayout;

    invoke-direct {v0, p1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 274
    new-instance v1, Lio/github/ybshayu/ns/ui/minim/MinimHome$GripPill;

    invoke-direct {v1, p1}, Lio/github/ybshayu/ns/ui/minim/MinimHome$GripPill;-><init>(Landroid/content/Context;)V

    .line 275
    const/16 v2, 0x1a

    const/16 v3, 0x64

    const/16 v4, 0x11

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    invoke-static/range {v2 .. v8}, Lio/github/ybshayu/ns/ui/Ui;->flpm(IIIIIII)Landroid/widget/FrameLayout$LayoutParams;

    move-result-object p1

    .line 274
    invoke-virtual {v0, v1, p1}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 276
    return-object v0
.end method

.method private static parseInt(Ljava/lang/String;I)I
    .locals 0

    .line 205
    :try_start_0
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return p0

    .line 206
    :catch_0
    move-exception p0

    .line 207
    return p1
.end method

.method private resetPickup()V
    .locals 3

    .line 417
    const/4 v0, 0x0

    iput-boolean v0, p0, Lio/github/ybshayu/ns/ui/minim/MinimHome;->pickedUp:Z

    .line 418
    iput v0, p0, Lio/github/ybshayu/ns/ui/minim/MinimHome;->mode:I

    .line 419
    const/4 v1, -0x1

    iput v1, p0, Lio/github/ybshayu/ns/ui/minim/MinimHome;->downCard:I

    .line 420
    iput v1, p0, Lio/github/ybshayu/ns/ui/minim/MinimHome;->swapTo:I

    .line 421
    nop

    :goto_0
    const/4 v1, 0x3

    if-ge v0, v1, :cond_1

    iget-object v1, p0, Lio/github/ybshayu/ns/ui/minim/MinimHome;->cardViews:[Landroid/view/View;

    aget-object v2, v1, v0

    if-eqz v2, :cond_0

    aget-object v1, v1, v0

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-virtual {v1, v2}, Landroid/view/View;->setAlpha(F)V

    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 422
    :cond_1
    return-void
.end method

.method private saveSlots()V
    .locals 5

    .line 212
    iget-object v0, p0, Lio/github/ybshayu/ns/ui/minim/MinimHome;->prefs:Lio/github/ybshayu/ns/data/Prefs;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lio/github/ybshayu/ns/ui/minim/MinimHome;->slots:[I

    const/4 v3, 0x0

    aget v2, v2, v3

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ","

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lio/github/ybshayu/ns/ui/minim/MinimHome;->slots:[I

    const/4 v4, 0x1

    aget v3, v3, v4

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lio/github/ybshayu/ns/ui/minim/MinimHome;->slots:[I

    const/4 v3, 0x2

    aget v2, v2, v3

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lio/github/ybshayu/ns/data/Prefs;->setMinimSlots(Ljava/lang/String;)V

    .line 213
    iget-object v0, p0, Lio/github/ybshayu/ns/ui/minim/MinimHome;->prefs:Lio/github/ybshayu/ns/data/Prefs;

    iget v1, p0, Lio/github/ybshayu/ns/ui/minim/MinimHome;->expanded:I

    invoke-virtual {v0, v1}, Lio/github/ybshayu/ns/data/Prefs;->setMinimExpand(I)V

    .line 214
    return-void
.end method

.method private setExpanded(I)V
    .locals 0

    .line 344
    iput p1, p0, Lio/github/ybshayu/ns/ui/minim/MinimHome;->expanded:I

    .line 345
    invoke-direct {p0}, Lio/github/ybshayu/ns/ui/minim/MinimHome;->saveSlots()V

    .line 346
    invoke-direct {p0}, Lio/github/ybshayu/ns/ui/minim/MinimHome;->buildRow()V

    .line 347
    return-void
.end method

.method private startSwap()V
    .locals 3

    .line 409
    const/4 v0, 0x2

    iput v0, p0, Lio/github/ybshayu/ns/ui/minim/MinimHome;->mode:I

    .line 410
    iget-object v0, p0, Lio/github/ybshayu/ns/ui/minim/MinimHome;->cardViews:[Landroid/view/View;

    iget-object v1, p0, Lio/github/ybshayu/ns/ui/minim/MinimHome;->slots:[I

    iget v2, p0, Lio/github/ybshayu/ns/ui/minim/MinimHome;->downCard:I

    aget v1, v1, v2

    aget-object v0, v0, v1

    .line 411
    const v1, 0x3f0ccccd    # 0.55f

    invoke-virtual {v0, v1}, Landroid/view/View;->setAlpha(F)V

    .line 412
    iget v0, p0, Lio/github/ybshayu/ns/ui/minim/MinimHome;->downCard:I

    iput v0, p0, Lio/github/ybshayu/ns/ui/minim/MinimHome;->swapTo:I

    .line 413
    return-void
.end method

.method private swapEnd()V
    .locals 5

    .line 441
    iget-object v0, p0, Lio/github/ybshayu/ns/ui/minim/MinimHome;->cardViews:[Landroid/view/View;

    iget-object v1, p0, Lio/github/ybshayu/ns/ui/minim/MinimHome;->slots:[I

    iget v2, p0, Lio/github/ybshayu/ns/ui/minim/MinimHome;->downCard:I

    aget v1, v1, v2

    aget-object v0, v0, v1

    .line 442
    const/high16 v1, 0x3f800000    # 1.0f

    invoke-virtual {v0, v1}, Landroid/view/View;->setAlpha(F)V

    .line 443
    iget v0, p0, Lio/github/ybshayu/ns/ui/minim/MinimHome;->swapTo:I

    if-ltz v0, :cond_2

    iget v1, p0, Lio/github/ybshayu/ns/ui/minim/MinimHome;->downCard:I

    if-eq v0, v1, :cond_2

    .line 444
    iget-object v2, p0, Lio/github/ybshayu/ns/ui/minim/MinimHome;->slots:[I

    aget v3, v2, v1

    .line 445
    aget v4, v2, v0

    aput v4, v2, v1

    .line 446
    aput v3, v2, v0

    .line 447
    iget v2, p0, Lio/github/ybshayu/ns/ui/minim/MinimHome;->expanded:I

    if-ne v2, v1, :cond_0

    iput v0, p0, Lio/github/ybshayu/ns/ui/minim/MinimHome;->expanded:I

    goto :goto_0

    .line 448
    :cond_0
    if-ne v2, v0, :cond_1

    iput v1, p0, Lio/github/ybshayu/ns/ui/minim/MinimHome;->expanded:I

    .line 449
    :cond_1
    :goto_0
    invoke-direct {p0}, Lio/github/ybshayu/ns/ui/minim/MinimHome;->saveSlots()V

    .line 450
    invoke-direct {p0}, Lio/github/ybshayu/ns/ui/minim/MinimHome;->buildRow()V

    .line 452
    :cond_2
    const/4 v0, -0x1

    iput v0, p0, Lio/github/ybshayu/ns/ui/minim/MinimHome;->swapTo:I

    .line 453
    return-void
.end method

.method private swapMove(F)V
    .locals 5

    .line 425
    iget v0, p0, Lio/github/ybshayu/ns/ui/minim/MinimHome;->downCard:I

    .line 426
    nop

    .line 427
    const v1, 0x7f7fffff    # Float.MAX_VALUE

    const/4 v2, 0x0

    :goto_0
    const/4 v3, 0x3

    if-ge v2, v3, :cond_2

    .line 428
    iget-object v3, p0, Lio/github/ybshayu/ns/ui/minim/MinimHome;->cardViews:[Landroid/view/View;

    iget-object v4, p0, Lio/github/ybshayu/ns/ui/minim/MinimHome;->slots:[I

    aget v4, v4, v2

    aget-object v3, v3, v4

    .line 429
    if-eqz v3, :cond_1

    invoke-virtual {v3}, Landroid/view/View;->getVisibility()I

    move-result v4

    if-eqz v4, :cond_0

    goto :goto_1

    .line 430
    :cond_0
    invoke-virtual {v3}, Landroid/view/View;->getLeft()I

    move-result v4

    invoke-virtual {v3}, Landroid/view/View;->getRight()I

    move-result v3

    add-int/2addr v4, v3

    int-to-float v3, v4

    const/high16 v4, 0x40000000    # 2.0f

    div-float/2addr v3, v4

    .line 431
    sub-float v3, p1, v3

    invoke-static {v3}, Ljava/lang/Math;->abs(F)F

    move-result v3

    .line 432
    cmpg-float v4, v3, v1

    if-gez v4, :cond_1

    .line 433
    nop

    .line 434
    move v0, v2

    move v1, v3

    .line 427
    :cond_1
    :goto_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 437
    :cond_2
    iput v0, p0, Lio/github/ybshayu/ns/ui/minim/MinimHome;->swapTo:I

    .line 438
    return-void
.end method

.method private visibleSlots()[I
    .locals 3

    .line 254
    iget v0, p0, Lio/github/ybshayu/ns/ui/minim/MinimHome;->expanded:I

    const/4 v1, 0x2

    if-nez v0, :cond_0

    new-array v0, v1, [I

    fill-array-data v0, :array_0

    return-object v0

    .line 255
    :cond_0
    const/4 v2, 0x1

    if-ne v0, v2, :cond_1

    new-array v0, v1, [I

    fill-array-data v0, :array_1

    return-object v0

    .line 256
    :cond_1
    if-ne v0, v1, :cond_2

    new-array v0, v1, [I

    fill-array-data v0, :array_2

    return-object v0

    .line 257
    :cond_2
    const/4 v0, 0x3

    new-array v0, v0, [I

    fill-array-data v0, :array_3

    return-object v0

    nop

    :array_0
    .array-data 4
        0x0
        0x2
    .end array-data

    :array_1
    .array-data 4
        0x0
        0x1
    .end array-data

    :array_2
    .array-data 4
        0x0
        0x2
    .end array-data

    :array_3
    .array-data 4
        0x0
        0x1
        0x2
    .end array-data
.end method


# virtual methods
.method public isPickingUp()Z
    .locals 1

    .line 333
    iget-boolean v0, p0, Lio/github/ybshayu/ns/ui/minim/MinimHome;->pickedUp:Z

    return v0
.end method

.method public onInterceptTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 5

    .line 353
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_3

    const/4 v2, 0x1

    if-eq v0, v2, :cond_2

    const/4 v3, 0x2

    if-eq v0, v3, :cond_0

    const/4 p1, 0x3

    if-eq v0, p1, :cond_2

    .line 374
    return v1

    .line 361
    :cond_0
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    iget v3, p0, Lio/github/ybshayu/ns/ui/minim/MinimHome;->downX:F

    sub-float/2addr v0, v3

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    iget v3, p0, Lio/github/ybshayu/ns/ui/minim/MinimHome;->downY:F

    sub-float/2addr p1, v3

    .line 363
    iget-boolean v3, p0, Lio/github/ybshayu/ns/ui/minim/MinimHome;->pickedUp:Z

    if-eqz v3, :cond_1

    iget v3, p0, Lio/github/ybshayu/ns/ui/minim/MinimHome;->downCard:I

    if-ltz v3, :cond_1

    .line 364
    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v3

    const/high16 v4, 0x41c00000    # 24.0f

    cmpl-float v3, v3, v4

    if-lez v3, :cond_1

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    invoke-static {p1}, Ljava/lang/Math;->abs(F)F

    move-result p1

    const v3, 0x3f99999a    # 1.2f

    mul-float p1, p1, v3

    cmpl-float p1, v0, p1

    if-lez p1, :cond_1

    .line 365
    invoke-direct {p0}, Lio/github/ybshayu/ns/ui/minim/MinimHome;->startSwap()V

    .line 366
    return v2

    .line 368
    :cond_1
    return v1

    .line 371
    :cond_2
    invoke-direct {p0}, Lio/github/ybshayu/ns/ui/minim/MinimHome;->resetPickup()V

    .line 372
    return v1

    .line 355
    :cond_3
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    iput v0, p0, Lio/github/ybshayu/ns/ui/minim/MinimHome;->downX:F

    .line 356
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v0

    iput v0, p0, Lio/github/ybshayu/ns/ui/minim/MinimHome;->downY:F

    .line 357
    invoke-direct {p0}, Lio/github/ybshayu/ns/ui/minim/MinimHome;->resetPickup()V

    .line 358
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    invoke-direct {p0, v0, p1}, Lio/github/ybshayu/ns/ui/minim/MinimHome;->cardAt(FF)I

    move-result p1

    iput p1, p0, Lio/github/ybshayu/ns/ui/minim/MinimHome;->downCard:I

    .line 359
    return v1
.end method

.method public onShown()V
    .locals 1

    .line 181
    iget-object v0, p0, Lio/github/ybshayu/ns/ui/minim/MinimHome;->appCard:Lio/github/ybshayu/ns/ui/minim/MinimAppCard;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lio/github/ybshayu/ns/ui/minim/MinimAppCard;->onShown()V

    .line 182
    :cond_0
    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 3

    .line 380
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    const/4 v1, 0x2

    const/4 v2, 0x1

    if-eq v0, v2, :cond_3

    if-eq v0, v1, :cond_0

    const/4 p1, 0x3

    if-eq v0, p1, :cond_3

    .line 390
    return v2

    .line 382
    :cond_0
    iget v0, p0, Lio/github/ybshayu/ns/ui/minim/MinimHome;->mode:I

    if-ne v0, v1, :cond_1

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result p1

    invoke-direct {p0, p1}, Lio/github/ybshayu/ns/ui/minim/MinimHome;->swapMove(F)V

    .line 383
    :cond_1
    iget p1, p0, Lio/github/ybshayu/ns/ui/minim/MinimHome;->mode:I

    if-eqz p1, :cond_2

    goto :goto_0

    :cond_2
    const/4 v2, 0x0

    :goto_0
    return v2

    .line 386
    :cond_3
    iget p1, p0, Lio/github/ybshayu/ns/ui/minim/MinimHome;->mode:I

    if-ne p1, v1, :cond_4

    invoke-direct {p0}, Lio/github/ybshayu/ns/ui/minim/MinimHome;->swapEnd()V

    .line 387
    :cond_4
    invoke-direct {p0}, Lio/github/ybshayu/ns/ui/minim/MinimHome;->resetPickup()V

    .line 388
    return v2
.end method

.method public rebuild()V
    .locals 2

    .line 174
    iget-object v0, p0, Lio/github/ybshayu/ns/ui/minim/MinimHome;->appCard:Lio/github/ybshayu/ns/ui/minim/MinimAppCard;

    if-eqz v0, :cond_0

    iget-object v1, p0, Lio/github/ybshayu/ns/ui/minim/MinimHome;->repo:Lio/github/ybshayu/ns/data/AppRepo;

    invoke-virtual {v1, v0}, Lio/github/ybshayu/ns/data/AppRepo;->removeListener(Lio/github/ybshayu/ns/data/AppRepo$Listener;)V

    .line 175
    :cond_0
    iget-object v0, p0, Lio/github/ybshayu/ns/ui/minim/MinimHome;->row:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 176
    invoke-virtual {p0}, Lio/github/ybshayu/ns/ui/minim/MinimHome;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-direct {p0, v0}, Lio/github/ybshayu/ns/ui/minim/MinimHome;->buildCards(Landroid/content/Context;)V

    .line 177
    return-void
.end method

.method public refreshApps()V
    .locals 1

    .line 479
    iget-object v0, p0, Lio/github/ybshayu/ns/ui/minim/MinimHome;->appCard:Lio/github/ybshayu/ns/ui/minim/MinimAppCard;

    invoke-virtual {v0}, Lio/github/ybshayu/ns/ui/minim/MinimAppCard;->refresh()V

    .line 480
    return-void
.end method

.method public setListener(Lio/github/ybshayu/ns/ui/minim/MinimHome$Listener;)V
    .locals 0

    .line 458
    iput-object p1, p0, Lio/github/ybshayu/ns/ui/minim/MinimHome;->listener:Lio/github/ybshayu/ns/ui/minim/MinimHome$Listener;

    .line 459
    return-void
.end method

.method public updateClock(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 2

    .line 474
    iget-object v0, p0, Lio/github/ybshayu/ns/ui/minim/MinimHome;->appCard:Lio/github/ybshayu/ns/ui/minim/MinimAppCard;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, " "

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0, p2}, Lio/github/ybshayu/ns/ui/minim/MinimAppCard;->setDate(Ljava/lang/String;)V

    .line 475
    iget-object p2, p0, Lio/github/ybshayu/ns/ui/minim/MinimHome;->appCard:Lio/github/ybshayu/ns/ui/minim/MinimAppCard;

    invoke-virtual {p2, p1}, Lio/github/ybshayu/ns/ui/minim/MinimAppCard;->setClock(Ljava/lang/String;)V

    .line 476
    return-void
.end method

.method public updateMusic(Lio/github/ybshayu/ns/data/DataHub;)V
    .locals 1

    .line 466
    iget-object v0, p0, Lio/github/ybshayu/ns/ui/minim/MinimHome;->musicCard:Lio/github/ybshayu/ns/ui/minim/MinimMusicCard;

    invoke-virtual {v0, p1}, Lio/github/ybshayu/ns/ui/minim/MinimMusicCard;->update(Lio/github/ybshayu/ns/data/DataHub;)V

    .line 467
    return-void
.end method

.method public updateNav(Lio/github/ybshayu/ns/data/DataHub;)V
    .locals 1

    .line 462
    iget-object v0, p0, Lio/github/ybshayu/ns/ui/minim/MinimHome;->navCard:Lio/github/ybshayu/ns/ui/minim/MinimNavCard;

    invoke-virtual {v0, p1}, Lio/github/ybshayu/ns/ui/minim/MinimNavCard;->update(Lio/github/ybshayu/ns/data/DataHub;)V

    .line 463
    return-void
.end method

.method public updateWeather(Lio/github/ybshayu/ns/data/DataHub;)V
    .locals 1

    .line 470
    iget-object v0, p0, Lio/github/ybshayu/ns/ui/minim/MinimHome;->appCard:Lio/github/ybshayu/ns/ui/minim/MinimAppCard;

    invoke-virtual {v0, p1}, Lio/github/ybshayu/ns/ui/minim/MinimAppCard;->update(Lio/github/ybshayu/ns/data/DataHub;)V

    .line 471
    return-void
.end method
