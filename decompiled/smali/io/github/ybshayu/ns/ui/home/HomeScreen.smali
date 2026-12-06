.class public Lio/github/ybshayu/ns/ui/home/HomeScreen;
.super Landroid/widget/FrameLayout;
.source "HomeScreen.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lio/github/ybshayu/ns/ui/home/HomeScreen$Listener;
    }
.end annotation


# static fields
.field private static final CARDS_BOTTOM:I = 0x1a

.field private static final CARDS_HEIGHT:I = 0xbc

.field private static final MARGIN:I = 0x1a

.field private static final W_APP_ACTIVE:F = 0.62f

.field private static final W_APP_IDLE:F = 1.4f

.field private static final W_MUSIC_ACTIVE:F = 1.85f

.field private static final W_MUSIC_IDLE:F = 0.85f

.field private static final W_TRAVEL:F = 1.0f


# instance fields
.field private final appCard:Lio/github/ybshayu/ns/ui/home/AppCard;

.field private final appCardRef:Lio/github/ybshayu/ns/ui/home/AppCard;

.field private listener:Lio/github/ybshayu/ns/ui/home/HomeScreen$Listener;

.field private final minimPaper:Lio/github/ybshayu/ns/ui/minim/MinimPaperView;

.field private final musicCard:Lio/github/ybshayu/ns/ui/home/MusicCard;

.field private musicWide:Z

.field private final navZone:Lio/github/ybshayu/ns/ui/home/NavZone;

.field private final pageHome:Landroid/view/View;

.field private pageIndex:I

.field private final pageMinim:Lio/github/ybshayu/ns/ui/minim/MinimHome;

.field private final pageNav:Lio/github/ybshayu/ns/ui/home/NavPanels;

.field private final prefs:Lio/github/ybshayu/ns/data/Prefs;

.field private final statusBar:Lio/github/ybshayu/ns/ui/home/StatusBar;

.field private final travelCard:Lio/github/ybshayu/ns/ui/home/TravelCard;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lio/github/ybshayu/ns/data/AppRepo;Lio/github/ybshayu/ns/data/Prefs;)V
    .locals 1

    .line 111
    new-instance v0, Lio/github/ybshayu/ns/ui/home/StatusBar;

    invoke-direct {v0, p1}, Lio/github/ybshayu/ns/ui/home/StatusBar;-><init>(Landroid/content/Context;)V

    invoke-direct {p0, p1, p2, p3, v0}, Lio/github/ybshayu/ns/ui/home/HomeScreen;-><init>(Landroid/content/Context;Lio/github/ybshayu/ns/data/AppRepo;Lio/github/ybshayu/ns/data/Prefs;Lio/github/ybshayu/ns/ui/home/StatusBar;)V

    .line 112
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Lio/github/ybshayu/ns/data/AppRepo;Lio/github/ybshayu/ns/data/Prefs;Lio/github/ybshayu/ns/ui/home/StatusBar;)V
    .locals 17

    .line 116
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    move-object/from16 v3, p3

    invoke-direct/range {p0 .. p1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 91
    const/4 v4, 0x1

    iput-boolean v4, v0, Lio/github/ybshayu/ns/ui/home/HomeScreen;->musicWide:Z

    .line 117
    move-object/from16 v5, p4

    iput-object v5, v0, Lio/github/ybshayu/ns/ui/home/HomeScreen;->statusBar:Lio/github/ybshayu/ns/ui/home/StatusBar;

    .line 118
    iput-object v3, v0, Lio/github/ybshayu/ns/ui/home/HomeScreen;->prefs:Lio/github/ybshayu/ns/data/Prefs;

    .line 123
    new-instance v5, Lio/github/ybshayu/ns/ui/minim/MinimPaperView;

    invoke-direct {v5, v1}, Lio/github/ybshayu/ns/ui/minim/MinimPaperView;-><init>(Landroid/content/Context;)V

    iput-object v5, v0, Lio/github/ybshayu/ns/ui/home/HomeScreen;->minimPaper:Lio/github/ybshayu/ns/ui/minim/MinimPaperView;

    .line 124
    const/16 v6, 0x8

    invoke-virtual {v5, v6}, Lio/github/ybshayu/ns/ui/minim/MinimPaperView;->setVisibility(I)V

    .line 125
    iget-object v5, v0, Lio/github/ybshayu/ns/ui/home/HomeScreen;->minimPaper:Lio/github/ybshayu/ns/ui/minim/MinimPaperView;

    const/4 v6, -0x1

    const/4 v7, -0x1

    const/16 v8, 0x30

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    invoke-static/range {v6 .. v12}, Lio/github/ybshayu/ns/ui/Ui;->flpm(IIIIIII)Landroid/widget/FrameLayout$LayoutParams;

    move-result-object v6

    invoke-virtual {v0, v5, v6}, Lio/github/ybshayu/ns/ui/home/HomeScreen;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 131
    invoke-static/range {p1 .. p1}, Lio/github/ybshayu/ns/ui/Ui;->row(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v5

    .line 132
    new-instance v6, Lio/github/ybshayu/ns/ui/home/TravelCard;

    invoke-direct {v6, v1}, Lio/github/ybshayu/ns/ui/home/TravelCard;-><init>(Landroid/content/Context;)V

    iput-object v6, v0, Lio/github/ybshayu/ns/ui/home/HomeScreen;->travelCard:Lio/github/ybshayu/ns/ui/home/TravelCard;

    .line 133
    new-instance v6, Lio/github/ybshayu/ns/ui/home/MusicCard;

    invoke-direct {v6, v1}, Lio/github/ybshayu/ns/ui/home/MusicCard;-><init>(Landroid/content/Context;)V

    iput-object v6, v0, Lio/github/ybshayu/ns/ui/home/HomeScreen;->musicCard:Lio/github/ybshayu/ns/ui/home/MusicCard;

    .line 134
    new-instance v6, Lio/github/ybshayu/ns/ui/home/AppCard;

    invoke-direct {v6, v1, v2, v3}, Lio/github/ybshayu/ns/ui/home/AppCard;-><init>(Landroid/content/Context;Lio/github/ybshayu/ns/data/AppRepo;Lio/github/ybshayu/ns/data/Prefs;)V

    iput-object v6, v0, Lio/github/ybshayu/ns/ui/home/HomeScreen;->appCard:Lio/github/ybshayu/ns/ui/home/AppCard;

    .line 135
    iput-object v6, v0, Lio/github/ybshayu/ns/ui/home/HomeScreen;->appCardRef:Lio/github/ybshayu/ns/ui/home/AppCard;

    .line 139
    iget-object v6, v0, Lio/github/ybshayu/ns/ui/home/HomeScreen;->travelCard:Lio/github/ybshayu/ns/ui/home/TravelCard;

    const/4 v7, 0x0

    const/4 v8, -0x1

    const/high16 v9, 0x3f800000    # 1.0f

    invoke-static {v7, v8, v9}, Lio/github/ybshayu/ns/ui/Ui;->lp(IIF)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v8

    invoke-virtual {v5, v6, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 140
    iget-object v6, v0, Lio/github/ybshayu/ns/ui/home/HomeScreen;->musicCard:Lio/github/ybshayu/ns/ui/home/MusicCard;

    const/4 v8, 0x0

    const/4 v9, -0x1

    const v10, 0x3feccccd    # 1.85f

    const/16 v11, 0x12

    const/4 v13, 0x0

    const/4 v14, 0x0

    invoke-static/range {v8 .. v14}, Lio/github/ybshayu/ns/ui/Ui;->lpm(IIFIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v8

    invoke-virtual {v5, v6, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 141
    iget-object v6, v0, Lio/github/ybshayu/ns/ui/home/HomeScreen;->appCard:Lio/github/ybshayu/ns/ui/home/AppCard;

    const/4 v8, 0x0

    const v10, 0x3f1eb852    # 0.62f

    invoke-static/range {v8 .. v14}, Lio/github/ybshayu/ns/ui/Ui;->lpm(IIFIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v8

    invoke-virtual {v5, v6, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 145
    new-instance v6, Landroid/widget/FrameLayout;

    invoke-direct {v6, v1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 146
    new-instance v8, Lio/github/ybshayu/ns/ui/home/NavZone;

    invoke-direct {v8, v1}, Lio/github/ybshayu/ns/ui/home/NavZone;-><init>(Landroid/content/Context;)V

    iput-object v8, v0, Lio/github/ybshayu/ns/ui/home/HomeScreen;->navZone:Lio/github/ybshayu/ns/ui/home/NavZone;

    .line 147
    const/4 v10, -0x1

    const/16 v11, 0x30

    const/4 v15, 0x0

    invoke-static/range {v9 .. v15}, Lio/github/ybshayu/ns/ui/Ui;->flpm(IIIIIII)Landroid/widget/FrameLayout$LayoutParams;

    move-result-object v9

    invoke-virtual {v6, v8, v9}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 149
    const/16 v11, 0xbc

    const/16 v12, 0x50

    const/16 v13, 0x1a

    const/16 v15, 0x1a

    const/16 v16, 0x1a

    invoke-static/range {v10 .. v16}, Lio/github/ybshayu/ns/ui/Ui;->flpm(IIIIIII)Landroid/widget/FrameLayout$LayoutParams;

    move-result-object v8

    invoke-virtual {v6, v5, v8}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 151
    iput-object v6, v0, Lio/github/ybshayu/ns/ui/home/HomeScreen;->pageHome:Landroid/view/View;

    .line 154
    new-instance v5, Lio/github/ybshayu/ns/ui/home/NavPanels;

    invoke-direct {v5, v1}, Lio/github/ybshayu/ns/ui/home/NavPanels;-><init>(Landroid/content/Context;)V

    iput-object v5, v0, Lio/github/ybshayu/ns/ui/home/HomeScreen;->pageNav:Lio/github/ybshayu/ns/ui/home/NavPanels;

    .line 157
    new-instance v5, Lio/github/ybshayu/ns/ui/minim/MinimHome;

    invoke-direct {v5, v1, v2, v3}, Lio/github/ybshayu/ns/ui/minim/MinimHome;-><init>(Landroid/content/Context;Lio/github/ybshayu/ns/data/AppRepo;Lio/github/ybshayu/ns/data/Prefs;)V

    iput-object v5, v0, Lio/github/ybshayu/ns/ui/home/HomeScreen;->pageMinim:Lio/github/ybshayu/ns/ui/minim/MinimHome;

    .line 159
    iget-object v1, v0, Lio/github/ybshayu/ns/ui/home/HomeScreen;->pageHome:Landroid/view/View;

    const/4 v8, -0x1

    const/4 v9, -0x1

    const/16 v10, 0x30

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    invoke-static/range {v8 .. v14}, Lio/github/ybshayu/ns/ui/Ui;->flpm(IIIIIII)Landroid/widget/FrameLayout$LayoutParams;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lio/github/ybshayu/ns/ui/home/HomeScreen;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 161
    iget-object v1, v0, Lio/github/ybshayu/ns/ui/home/HomeScreen;->pageNav:Lio/github/ybshayu/ns/ui/home/NavPanels;

    invoke-static/range {v8 .. v14}, Lio/github/ybshayu/ns/ui/Ui;->flpm(IIIIIII)Landroid/widget/FrameLayout$LayoutParams;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lio/github/ybshayu/ns/ui/home/HomeScreen;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 165
    iget-object v1, v0, Lio/github/ybshayu/ns/ui/home/HomeScreen;->pageMinim:Lio/github/ybshayu/ns/ui/minim/MinimHome;

    const/16 v11, 0x10

    const/16 v12, 0x10

    const/16 v13, 0x10

    const/16 v14, 0x10

    invoke-static/range {v8 .. v14}, Lio/github/ybshayu/ns/ui/Ui;->flpm(IIIIIII)Landroid/widget/FrameLayout$LayoutParams;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lio/github/ybshayu/ns/ui/home/HomeScreen;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 167
    iget-object v1, v0, Lio/github/ybshayu/ns/ui/home/HomeScreen;->pageNav:Lio/github/ybshayu/ns/ui/home/NavPanels;

    const/4 v2, 0x4

    invoke-virtual {v1, v2}, Lio/github/ybshayu/ns/ui/home/NavPanels;->setVisibility(I)V

    .line 168
    iget-object v1, v0, Lio/github/ybshayu/ns/ui/home/HomeScreen;->pageMinim:Lio/github/ybshayu/ns/ui/minim/MinimHome;

    invoke-virtual {v1, v2}, Lio/github/ybshayu/ns/ui/minim/MinimHome;->setVisibility(I)V

    .line 169
    iput v7, v0, Lio/github/ybshayu/ns/ui/home/HomeScreen;->pageIndex:I

    .line 170
    iget-object v1, v0, Lio/github/ybshayu/ns/ui/home/HomeScreen;->statusBar:Lio/github/ybshayu/ns/ui/home/StatusBar;

    invoke-virtual {v1, v4}, Lio/github/ybshayu/ns/ui/home/StatusBar;->setClockVisible(Z)V

    .line 173
    invoke-virtual/range {p0 .. p0}, Lio/github/ybshayu/ns/ui/home/HomeScreen;->applyNavInfoSwitches()V

    .line 174
    return-void
.end method

.method private applyMusicWidth(Z)V
    .locals 2

    .line 323
    iget-boolean v0, p0, Lio/github/ybshayu/ns/ui/home/HomeScreen;->musicWide:Z

    if-ne p1, v0, :cond_0

    return-void

    .line 324
    :cond_0
    iput-boolean p1, p0, Lio/github/ybshayu/ns/ui/home/HomeScreen;->musicWide:Z

    .line 325
    iget-object v0, p0, Lio/github/ybshayu/ns/ui/home/HomeScreen;->musicCard:Lio/github/ybshayu/ns/ui/home/MusicCard;

    xor-int/lit8 v1, p1, 0x1

    invoke-virtual {v0, v1}, Lio/github/ybshayu/ns/ui/home/MusicCard;->setCompact(Z)V

    .line 326
    iget-object v0, p0, Lio/github/ybshayu/ns/ui/home/HomeScreen;->musicCard:Lio/github/ybshayu/ns/ui/home/MusicCard;

    if-eqz p1, :cond_1

    const v1, 0x3feccccd    # 1.85f

    goto :goto_0

    :cond_1
    const v1, 0x3f59999a    # 0.85f

    :goto_0
    invoke-static {v0, v1}, Lio/github/ybshayu/ns/ui/home/HomeScreen;->setWeight(Landroid/view/View;F)V

    .line 327
    iget-object v0, p0, Lio/github/ybshayu/ns/ui/home/HomeScreen;->appCard:Lio/github/ybshayu/ns/ui/home/AppCard;

    if-eqz p1, :cond_2

    const p1, 0x3f1eb852    # 0.62f

    goto :goto_1

    :cond_2
    const p1, 0x3fb33333    # 1.4f

    :goto_1
    invoke-static {v0, p1}, Lio/github/ybshayu/ns/ui/home/HomeScreen;->setWeight(Landroid/view/View;F)V

    .line 328
    return-void
.end method

.method private bindConn(Lio/github/ybshayu/ns/data/DataHub;)V
    .locals 5

    .line 379
    iget-object v0, p1, Lio/github/ybshayu/ns/data/DataHub;->conn:Lio/github/ybshayu/ns/data/DataHub$Conn;

    .line 380
    iget-boolean v1, v0, Lio/github/ybshayu/ns/data/DataHub$Conn;->phoneConnected:Z

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-nez v1, :cond_1

    invoke-virtual {p1}, Lio/github/ybshayu/ns/data/DataHub;->isBtMusicConnected()Z

    move-result p1

    if-eqz p1, :cond_0

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 p1, 0x1

    .line 381
    :goto_1
    iget-object v1, p0, Lio/github/ybshayu/ns/ui/home/HomeScreen;->statusBar:Lio/github/ybshayu/ns/ui/home/StatusBar;

    iget-boolean v4, v0, Lio/github/ybshayu/ns/data/DataHub$Conn;->wifi:Z

    invoke-virtual {v1, v2, v4}, Lio/github/ybshayu/ns/ui/home/StatusBar;->setToggle(IZ)V

    .line 382
    iget-object v1, p0, Lio/github/ybshayu/ns/ui/home/HomeScreen;->statusBar:Lio/github/ybshayu/ns/ui/home/StatusBar;

    iget-boolean v4, v0, Lio/github/ybshayu/ns/data/DataHub$Conn;->hotspot:Z

    invoke-virtual {v1, v3, v4}, Lio/github/ybshayu/ns/ui/home/StatusBar;->setToggle(IZ)V

    .line 383
    iget-object v1, p0, Lio/github/ybshayu/ns/ui/home/HomeScreen;->statusBar:Lio/github/ybshayu/ns/ui/home/StatusBar;

    const/4 v4, 0x2

    iget-boolean v0, v0, Lio/github/ybshayu/ns/data/DataHub$Conn;->bluetooth:Z

    if-nez v0, :cond_2

    if-eqz p1, :cond_3

    :cond_2
    const/4 v2, 0x1

    :cond_3
    invoke-virtual {v1, v4, v2}, Lio/github/ybshayu/ns/ui/home/StatusBar;->setToggle(IZ)V

    .line 384
    return-void
.end method

.method private musicActive(Lio/github/ybshayu/ns/data/DataHub;)Z
    .locals 1

    .line 312
    iget-object v0, p1, Lio/github/ybshayu/ns/data/DataHub;->now:Lio/github/ybshayu/ns/data/DataHub$Music;

    .line 313
    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lio/github/ybshayu/ns/data/DataHub$Music;->hasData()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p1}, Lio/github/ybshayu/ns/data/DataHub;->currentSource()I

    move-result p1

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method private pageAt(I)Landroid/view/View;
    .locals 1

    .line 461
    const/4 v0, 0x2

    if-ne p1, v0, :cond_0

    iget-object p1, p0, Lio/github/ybshayu/ns/ui/home/HomeScreen;->pageMinim:Lio/github/ybshayu/ns/ui/minim/MinimHome;

    goto :goto_0

    :cond_0
    const/4 v0, 0x1

    if-ne p1, v0, :cond_1

    iget-object p1, p0, Lio/github/ybshayu/ns/ui/home/HomeScreen;->pageNav:Lio/github/ybshayu/ns/ui/home/NavPanels;

    goto :goto_0

    :cond_1
    iget-object p1, p0, Lio/github/ybshayu/ns/ui/home/HomeScreen;->pageHome:Landroid/view/View;

    :goto_0
    return-object p1
.end method

.method private static setWeight(Landroid/view/View;F)V
    .locals 1

    .line 331
    invoke-virtual {p0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout$LayoutParams;

    .line 332
    iput p1, v0, Landroid/widget/LinearLayout$LayoutParams;->weight:F

    .line 333
    invoke-virtual {p0, v0}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 334
    return-void
.end method


# virtual methods
.method public applyNavInfoSwitches()V
    .locals 3

    .line 288
    iget-object v0, p0, Lio/github/ybshayu/ns/ui/home/HomeScreen;->prefs:Lio/github/ybshayu/ns/data/Prefs;

    if-nez v0, :cond_0

    return-void

    .line 289
    :cond_0
    iget-object v1, p0, Lio/github/ybshayu/ns/ui/home/HomeScreen;->navZone:Lio/github/ybshayu/ns/ui/home/NavZone;

    const/4 v2, 0x0

    invoke-virtual {v0, v2}, Lio/github/ybshayu/ns/data/Prefs;->getNavInfoOn(I)Z

    move-result v0

    invoke-virtual {v1, v0}, Lio/github/ybshayu/ns/ui/home/NavZone;->setUserEnabled(Z)V

    .line 290
    iget-object v0, p0, Lio/github/ybshayu/ns/ui/home/HomeScreen;->pageNav:Lio/github/ybshayu/ns/ui/home/NavPanels;

    iget-object v1, p0, Lio/github/ybshayu/ns/ui/home/HomeScreen;->prefs:Lio/github/ybshayu/ns/data/Prefs;

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Lio/github/ybshayu/ns/data/Prefs;->getNavInfoOn(I)Z

    move-result v1

    invoke-virtual {v0, v1}, Lio/github/ybshayu/ns/ui/home/NavPanels;->setNavInfoEnabled(Z)V

    .line 291
    return-void
.end method

.method public canSwipeAppsAt(FI)Z
    .locals 1

    .line 456
    iget v0, p0, Lio/github/ybshayu/ns/ui/home/HomeScreen;->pageIndex:I

    if-nez v0, :cond_0

    iget-object v0, p0, Lio/github/ybshayu/ns/ui/home/HomeScreen;->appCard:Lio/github/ybshayu/ns/ui/home/AppCard;

    invoke-virtual {v0, p1, p2}, Lio/github/ybshayu/ns/ui/home/AppCard;->canSwipeAppsAt(FI)Z

    move-result p1

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method public isPickingUpCard()Z
    .locals 2

    .line 447
    iget v0, p0, Lio/github/ybshayu/ns/ui/home/HomeScreen;->pageIndex:I

    const/4 v1, 0x2

    if-ne v0, v1, :cond_0

    iget-object v0, p0, Lio/github/ybshayu/ns/ui/home/HomeScreen;->pageMinim:Lio/github/ybshayu/ns/ui/minim/MinimHome;

    invoke-virtual {v0}, Lio/github/ybshayu/ns/ui/minim/MinimHome;->isPickingUp()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public pageIndex()I
    .locals 1

    .line 436
    iget v0, p0, Lio/github/ybshayu/ns/ui/home/HomeScreen;->pageIndex:I

    return v0
.end method

.method public refreshApps()V
    .locals 1

    .line 295
    iget-object v0, p0, Lio/github/ybshayu/ns/ui/home/HomeScreen;->appCardRef:Lio/github/ybshayu/ns/ui/home/AppCard;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lio/github/ybshayu/ns/ui/home/AppCard;->refresh()V

    .line 296
    :cond_0
    iget-object v0, p0, Lio/github/ybshayu/ns/ui/home/HomeScreen;->pageMinim:Lio/github/ybshayu/ns/ui/minim/MinimHome;

    invoke-virtual {v0}, Lio/github/ybshayu/ns/ui/minim/MinimHome;->refreshApps()V

    .line 297
    return-void
.end method

.method public refreshMinimTheme()V
    .locals 2

    .line 301
    iget-object v0, p0, Lio/github/ybshayu/ns/ui/home/HomeScreen;->pageMinim:Lio/github/ybshayu/ns/ui/minim/MinimHome;

    invoke-virtual {v0}, Lio/github/ybshayu/ns/ui/minim/MinimHome;->rebuild()V

    .line 302
    iget v0, p0, Lio/github/ybshayu/ns/ui/home/HomeScreen;->pageIndex:I

    const/4 v1, 0x2

    if-ne v0, v1, :cond_0

    iget-object v0, p0, Lio/github/ybshayu/ns/ui/home/HomeScreen;->pageMinim:Lio/github/ybshayu/ns/ui/minim/MinimHome;

    invoke-virtual {v0}, Lio/github/ybshayu/ns/ui/minim/MinimHome;->onShown()V

    .line 303
    :cond_0
    iget-object v0, p0, Lio/github/ybshayu/ns/ui/home/HomeScreen;->minimPaper:Lio/github/ybshayu/ns/ui/minim/MinimPaperView;

    invoke-virtual {v0}, Lio/github/ybshayu/ns/ui/minim/MinimPaperView;->invalidate()V

    .line 304
    return-void
.end method

.method public setListener(Lio/github/ybshayu/ns/ui/home/HomeScreen$Listener;)V
    .locals 2

    .line 177
    iput-object p1, p0, Lio/github/ybshayu/ns/ui/home/HomeScreen;->listener:Lio/github/ybshayu/ns/ui/home/HomeScreen$Listener;

    .line 178
    iget-object v0, p0, Lio/github/ybshayu/ns/ui/home/HomeScreen;->pageNav:Lio/github/ybshayu/ns/ui/home/NavPanels;

    new-instance v1, Lio/github/ybshayu/ns/ui/home/HomeScreen$1;

    invoke-direct {v1, p0, p1}, Lio/github/ybshayu/ns/ui/home/HomeScreen$1;-><init>(Lio/github/ybshayu/ns/ui/home/HomeScreen;Lio/github/ybshayu/ns/ui/home/HomeScreen$Listener;)V

    invoke-virtual {v0, v1}, Lio/github/ybshayu/ns/ui/home/NavPanels;->setListener(Lio/github/ybshayu/ns/ui/home/NavPanels$Listener;)V

    .line 183
    iget-object v0, p0, Lio/github/ybshayu/ns/ui/home/HomeScreen;->pageMinim:Lio/github/ybshayu/ns/ui/minim/MinimHome;

    new-instance v1, Lio/github/ybshayu/ns/ui/home/HomeScreen$2;

    invoke-direct {v1, p0, p1}, Lio/github/ybshayu/ns/ui/home/HomeScreen$2;-><init>(Lio/github/ybshayu/ns/ui/home/HomeScreen;Lio/github/ybshayu/ns/ui/home/HomeScreen$Listener;)V

    invoke-virtual {v0, v1}, Lio/github/ybshayu/ns/ui/minim/MinimHome;->setListener(Lio/github/ybshayu/ns/ui/minim/MinimHome$Listener;)V

    .line 216
    iget-object v0, p0, Lio/github/ybshayu/ns/ui/home/HomeScreen;->statusBar:Lio/github/ybshayu/ns/ui/home/StatusBar;

    new-instance v1, Lio/github/ybshayu/ns/ui/home/HomeScreen$3;

    invoke-direct {v1, p0, p1}, Lio/github/ybshayu/ns/ui/home/HomeScreen$3;-><init>(Lio/github/ybshayu/ns/ui/home/HomeScreen;Lio/github/ybshayu/ns/ui/home/HomeScreen$Listener;)V

    invoke-virtual {v0, v1}, Lio/github/ybshayu/ns/ui/home/StatusBar;->setListener(Lio/github/ybshayu/ns/ui/home/StatusBar$Listener;)V

    .line 225
    iget-object v0, p0, Lio/github/ybshayu/ns/ui/home/HomeScreen;->travelCard:Lio/github/ybshayu/ns/ui/home/TravelCard;

    new-instance v1, Lio/github/ybshayu/ns/ui/home/HomeScreen$4;

    invoke-direct {v1, p0, p1}, Lio/github/ybshayu/ns/ui/home/HomeScreen$4;-><init>(Lio/github/ybshayu/ns/ui/home/HomeScreen;Lio/github/ybshayu/ns/ui/home/HomeScreen$Listener;)V

    invoke-virtual {v0, v1}, Lio/github/ybshayu/ns/ui/home/TravelCard;->setListener(Lio/github/ybshayu/ns/ui/home/TravelCard$Listener;)V

    .line 242
    iget-object v0, p0, Lio/github/ybshayu/ns/ui/home/HomeScreen;->navZone:Lio/github/ybshayu/ns/ui/home/NavZone;

    new-instance v1, Lio/github/ybshayu/ns/ui/home/HomeScreen$5;

    invoke-direct {v1, p0, p1}, Lio/github/ybshayu/ns/ui/home/HomeScreen$5;-><init>(Lio/github/ybshayu/ns/ui/home/HomeScreen;Lio/github/ybshayu/ns/ui/home/HomeScreen$Listener;)V

    invoke-virtual {v0, v1}, Lio/github/ybshayu/ns/ui/home/NavZone;->setListener(Lio/github/ybshayu/ns/ui/home/NavZone$Listener;)V

    .line 247
    iget-object v0, p0, Lio/github/ybshayu/ns/ui/home/HomeScreen;->musicCard:Lio/github/ybshayu/ns/ui/home/MusicCard;

    new-instance v1, Lio/github/ybshayu/ns/ui/home/HomeScreen$6;

    invoke-direct {v1, p0, p1}, Lio/github/ybshayu/ns/ui/home/HomeScreen$6;-><init>(Lio/github/ybshayu/ns/ui/home/HomeScreen;Lio/github/ybshayu/ns/ui/home/HomeScreen$Listener;)V

    invoke-virtual {v0, v1}, Lio/github/ybshayu/ns/ui/home/MusicCard;->setListener(Lio/github/ybshayu/ns/ui/home/MusicCard$Listener;)V

    .line 260
    iget-object v0, p0, Lio/github/ybshayu/ns/ui/home/HomeScreen;->appCard:Lio/github/ybshayu/ns/ui/home/AppCard;

    new-instance v1, Lio/github/ybshayu/ns/ui/home/HomeScreen$7;

    invoke-direct {v1, p0, p1}, Lio/github/ybshayu/ns/ui/home/HomeScreen$7;-><init>(Lio/github/ybshayu/ns/ui/home/HomeScreen;Lio/github/ybshayu/ns/ui/home/HomeScreen$Listener;)V

    invoke-virtual {v0, v1}, Lio/github/ybshayu/ns/ui/home/AppCard;->setListener(Lio/github/ybshayu/ns/ui/home/AppCard$Listener;)V

    .line 269
    return-void
.end method

.method public setNavTextLight(Z)V
    .locals 1

    .line 279
    iget-object v0, p0, Lio/github/ybshayu/ns/ui/home/HomeScreen;->navZone:Lio/github/ybshayu/ns/ui/home/NavZone;

    invoke-virtual {v0, p1}, Lio/github/ybshayu/ns/ui/home/NavZone;->setTextLight(Z)V

    .line 280
    iget-object v0, p0, Lio/github/ybshayu/ns/ui/home/HomeScreen;->pageNav:Lio/github/ybshayu/ns/ui/home/NavPanels;

    invoke-virtual {v0, p1}, Lio/github/ybshayu/ns/ui/home/NavPanels;->setNavTextLight(Z)V

    .line 281
    return-void
.end method

.method public setPage(IZ)V
    .locals 7

    .line 466
    const/4 p2, 0x2

    const/4 v0, 0x0

    if-ltz p1, :cond_0

    if-le p1, p2, :cond_1

    :cond_0
    const/4 p1, 0x0

    .line 467
    :cond_1
    iget v1, p0, Lio/github/ybshayu/ns/ui/home/HomeScreen;->pageIndex:I

    const/4 v2, 0x1

    if-ne p1, v1, :cond_3

    .line 468
    invoke-direct {p0, p1}, Lio/github/ybshayu/ns/ui/home/HomeScreen;->pageAt(I)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/View;->getVisibility()I

    move-result v1

    if-eqz v1, :cond_2

    goto :goto_0

    :cond_2
    const/4 v1, 0x0

    goto :goto_1

    :cond_3
    :goto_0
    const/4 v1, 0x1

    .line 478
    :goto_1
    const/4 v3, 0x0

    :goto_2
    const/4 v4, 0x3

    const/high16 v5, 0x3f800000    # 1.0f

    if-ge v3, v4, :cond_5

    .line 479
    invoke-direct {p0, v3}, Lio/github/ybshayu/ns/ui/home/HomeScreen;->pageAt(I)Landroid/view/View;

    move-result-object v4

    .line 480
    invoke-virtual {v4}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v6

    invoke-virtual {v6}, Landroid/view/ViewPropertyAnimator;->cancel()V

    .line 481
    invoke-virtual {v4, v5}, Landroid/view/View;->setAlpha(F)V

    .line 482
    if-ne v3, p1, :cond_4

    const/4 v5, 0x0

    goto :goto_3

    :cond_4
    const/4 v5, 0x4

    :goto_3
    invoke-virtual {v4, v5}, Landroid/view/View;->setVisibility(I)V

    .line 478
    add-int/lit8 v3, v3, 0x1

    goto :goto_2

    .line 484
    :cond_5
    iput p1, p0, Lio/github/ybshayu/ns/ui/home/HomeScreen;->pageIndex:I

    .line 488
    iget-object v3, p0, Lio/github/ybshayu/ns/ui/home/HomeScreen;->minimPaper:Lio/github/ybshayu/ns/ui/minim/MinimPaperView;

    if-ne p1, p2, :cond_6

    goto :goto_4

    :cond_6
    const/16 v0, 0x8

    :goto_4
    invoke-virtual {v3, v0}, Lio/github/ybshayu/ns/ui/minim/MinimPaperView;->setVisibility(I)V

    .line 489
    iget-object v0, p0, Lio/github/ybshayu/ns/ui/home/HomeScreen;->minimPaper:Lio/github/ybshayu/ns/ui/minim/MinimPaperView;

    invoke-virtual {v0, v5}, Lio/github/ybshayu/ns/ui/minim/MinimPaperView;->setAlpha(F)V

    .line 492
    iget-object v0, p0, Lio/github/ybshayu/ns/ui/home/HomeScreen;->statusBar:Lio/github/ybshayu/ns/ui/home/StatusBar;

    invoke-virtual {v0, v2}, Lio/github/ybshayu/ns/ui/home/StatusBar;->setClockVisible(Z)V

    .line 495
    if-ne p1, p2, :cond_7

    iget-object p1, p0, Lio/github/ybshayu/ns/ui/home/HomeScreen;->pageMinim:Lio/github/ybshayu/ns/ui/minim/MinimHome;

    invoke-virtual {p1}, Lio/github/ybshayu/ns/ui/minim/MinimHome;->onShown()V

    .line 497
    :cond_7
    iget-object p1, p0, Lio/github/ybshayu/ns/ui/home/HomeScreen;->listener:Lio/github/ybshayu/ns/ui/home/HomeScreen$Listener;

    if-eqz p1, :cond_8

    if-eqz v1, :cond_8

    iget p2, p0, Lio/github/ybshayu/ns/ui/home/HomeScreen;->pageIndex:I

    invoke-interface {p1, p2}, Lio/github/ybshayu/ns/ui/home/HomeScreen$Listener;->onPageChanged(I)V

    .line 498
    :cond_8
    return-void
.end method

.method public status()Lio/github/ybshayu/ns/ui/home/StatusBar;
    .locals 1

    .line 274
    iget-object v0, p0, Lio/github/ybshayu/ns/ui/home/HomeScreen;->statusBar:Lio/github/ybshayu/ns/ui/home/StatusBar;

    return-object v0
.end method

.method public togglePage()V
    .locals 2

    .line 502
    iget v0, p0, Lio/github/ybshayu/ns/ui/home/HomeScreen;->pageIndex:I

    const/4 v1, 0x1

    add-int/2addr v0, v1

    rem-int/lit8 v0, v0, 0x3

    invoke-virtual {p0, v0, v1}, Lio/github/ybshayu/ns/ui/home/HomeScreen;->setPage(IZ)V

    .line 503
    return-void
.end method

.method public updateCapsule(Lio/github/ybshayu/ns/data/DataHub;)V
    .locals 2

    .line 414
    iget-object v0, p0, Lio/github/ybshayu/ns/ui/home/HomeScreen;->statusBar:Lio/github/ybshayu/ns/ui/home/StatusBar;

    invoke-virtual {p1}, Lio/github/ybshayu/ns/data/DataHub;->navigating()Z

    move-result v1

    if-eqz v1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    invoke-virtual {p1}, Lio/github/ybshayu/ns/data/DataHub;->cruising()Z

    move-result p1

    if-eqz p1, :cond_1

    const/4 p1, 0x2

    goto :goto_0

    :cond_1
    const/4 p1, 0x0

    :goto_0
    invoke-virtual {v0, p1}, Lio/github/ybshayu/ns/ui/home/StatusBar;->setCapsule(I)V

    .line 415
    return-void
.end method

.method public updateCar(Lio/github/ybshayu/ns/data/DataHub;)V
    .locals 5

    .line 359
    iget-object v0, p1, Lio/github/ybshayu/ns/data/DataHub;->car:Lio/github/ybshayu/ns/data/DataHub$Car;

    .line 361
    iget v1, v0, Lio/github/ybshayu/ns/data/DataHub$Car;->parkState:I

    const/4 v2, -0x1

    const/4 v3, 0x3

    const/4 v4, 0x1

    if-ne v1, v4, :cond_0

    const/4 v3, 0x0

    goto :goto_0

    .line 362
    :cond_0
    iget v1, v0, Lio/github/ybshayu/ns/data/DataHub$Car;->speed:I

    if-lt v1, v3, :cond_1

    goto :goto_0

    .line 363
    :cond_1
    iget-boolean v1, v0, Lio/github/ybshayu/ns/data/DataHub$Car;->acc:Z

    if-eqz v1, :cond_2

    const/4 v3, 0x2

    goto :goto_0

    .line 364
    :cond_2
    const/4 v3, -0x1

    .line 365
    :goto_0
    iget v1, v0, Lio/github/ybshayu/ns/data/DataHub$Car;->speed:I

    if-ltz v1, :cond_3

    iget v2, v0, Lio/github/ybshayu/ns/data/DataHub$Car;->speed:I

    goto :goto_1

    .line 366
    :cond_3
    iget-object v0, p1, Lio/github/ybshayu/ns/data/DataHub;->guide:Lio/github/ybshayu/ns/data/DataHub$Guide;

    invoke-virtual {v0}, Lio/github/ybshayu/ns/data/DataHub$Guide;->fresh()Z

    move-result v0

    if-eqz v0, :cond_4

    iget-object v0, p1, Lio/github/ybshayu/ns/data/DataHub;->guide:Lio/github/ybshayu/ns/data/DataHub$Guide;

    iget v2, v0, Lio/github/ybshayu/ns/data/DataHub$Guide;->curSpeed:I

    .line 367
    :cond_4
    :goto_1
    iget-object v0, p0, Lio/github/ybshayu/ns/ui/home/HomeScreen;->statusBar:Lio/github/ybshayu/ns/ui/home/StatusBar;

    invoke-virtual {v0, v2}, Lio/github/ybshayu/ns/ui/home/StatusBar;->setSpeed(I)V

    .line 368
    iget-object v0, p0, Lio/github/ybshayu/ns/ui/home/HomeScreen;->statusBar:Lio/github/ybshayu/ns/ui/home/StatusBar;

    invoke-virtual {v0, v3}, Lio/github/ybshayu/ns/ui/home/StatusBar;->setGear(I)V

    .line 369
    invoke-direct {p0, p1}, Lio/github/ybshayu/ns/ui/home/HomeScreen;->bindConn(Lio/github/ybshayu/ns/data/DataHub;)V

    .line 370
    return-void
.end method

.method public updateClock(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 3

    .line 341
    iget-object v0, p0, Lio/github/ybshayu/ns/ui/home/HomeScreen;->statusBar:Lio/github/ybshayu/ns/ui/home/StatusBar;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, p1, v1}, Lio/github/ybshayu/ns/ui/home/StatusBar;->setClock(Ljava/lang/String;Ljava/lang/String;)V

    .line 343
    iget v0, p0, Lio/github/ybshayu/ns/ui/home/HomeScreen;->pageIndex:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    iget-object v0, p0, Lio/github/ybshayu/ns/ui/home/HomeScreen;->pageNav:Lio/github/ybshayu/ns/ui/home/NavPanels;

    invoke-virtual {v0, p1, p3, p2}, Lio/github/ybshayu/ns/ui/home/NavPanels;->setClock(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    .line 344
    :cond_0
    const/4 v1, 0x2

    if-ne v0, v1, :cond_1

    iget-object v0, p0, Lio/github/ybshayu/ns/ui/home/HomeScreen;->pageMinim:Lio/github/ybshayu/ns/ui/minim/MinimHome;

    invoke-virtual {v0, p1, p2, p3}, Lio/github/ybshayu/ns/ui/minim/MinimHome;->updateClock(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 345
    :cond_1
    :goto_0
    return-void
.end method

.method public updateLocation(Lio/github/ybshayu/ns/data/DataHub;)V
    .locals 2

    .line 407
    iget-object p1, p1, Lio/github/ybshayu/ns/data/DataHub;->weather:Lio/github/ybshayu/ns/data/DataHub$Weather;

    .line 408
    iget-object v0, p0, Lio/github/ybshayu/ns/ui/home/HomeScreen;->statusBar:Lio/github/ybshayu/ns/ui/home/StatusBar;

    invoke-virtual {p1}, Lio/github/ybshayu/ns/data/DataHub$Weather;->usable()Z

    move-result v1

    if-eqz v1, :cond_0

    iget-object p1, p1, Lio/github/ybshayu/ns/data/DataHub$Weather;->city:Ljava/lang/String;

    goto :goto_0

    :cond_0
    const-string p1, ""

    :goto_0
    invoke-virtual {v0, p1}, Lio/github/ybshayu/ns/ui/home/StatusBar;->setLocation(Ljava/lang/String;)V

    .line 409
    return-void
.end method

.method public updateMusic(Lio/github/ybshayu/ns/data/DataHub;)V
    .locals 2

    .line 397
    iget v0, p0, Lio/github/ybshayu/ns/ui/home/HomeScreen;->pageIndex:I

    if-nez v0, :cond_0

    .line 398
    iget-object v0, p0, Lio/github/ybshayu/ns/ui/home/HomeScreen;->musicCard:Lio/github/ybshayu/ns/ui/home/MusicCard;

    invoke-virtual {v0, p1}, Lio/github/ybshayu/ns/ui/home/MusicCard;->update(Lio/github/ybshayu/ns/data/DataHub;)V

    .line 399
    invoke-direct {p0, p1}, Lio/github/ybshayu/ns/ui/home/HomeScreen;->musicActive(Lio/github/ybshayu/ns/data/DataHub;)Z

    move-result p1

    invoke-direct {p0, p1}, Lio/github/ybshayu/ns/ui/home/HomeScreen;->applyMusicWidth(Z)V

    goto :goto_0

    .line 400
    :cond_0
    const/4 v1, 0x2

    if-ne v0, v1, :cond_1

    .line 401
    iget-object v0, p0, Lio/github/ybshayu/ns/ui/home/HomeScreen;->pageMinim:Lio/github/ybshayu/ns/ui/minim/MinimHome;

    invoke-virtual {v0, p1}, Lio/github/ybshayu/ns/ui/minim/MinimHome;->updateMusic(Lio/github/ybshayu/ns/data/DataHub;)V

    .line 403
    :cond_1
    :goto_0
    return-void
.end method

.method public updateNav(Lio/github/ybshayu/ns/data/DataHub;)V
    .locals 2

    .line 421
    iget v0, p0, Lio/github/ybshayu/ns/ui/home/HomeScreen;->pageIndex:I

    if-nez v0, :cond_0

    .line 422
    iget-object v0, p0, Lio/github/ybshayu/ns/ui/home/HomeScreen;->navZone:Lio/github/ybshayu/ns/ui/home/NavZone;

    invoke-virtual {v0, p1}, Lio/github/ybshayu/ns/ui/home/NavZone;->updateNav(Lio/github/ybshayu/ns/data/DataHub;)V

    goto :goto_0

    .line 423
    :cond_0
    const/4 v1, 0x1

    if-ne v0, v1, :cond_1

    .line 424
    iget-object v0, p0, Lio/github/ybshayu/ns/ui/home/HomeScreen;->pageNav:Lio/github/ybshayu/ns/ui/home/NavPanels;

    invoke-virtual {v0, p1}, Lio/github/ybshayu/ns/ui/home/NavPanels;->updateNav(Lio/github/ybshayu/ns/data/DataHub;)V

    goto :goto_0

    .line 426
    :cond_1
    iget-object v0, p0, Lio/github/ybshayu/ns/ui/home/HomeScreen;->pageMinim:Lio/github/ybshayu/ns/ui/minim/MinimHome;

    invoke-virtual {v0, p1}, Lio/github/ybshayu/ns/ui/minim/MinimHome;->updateNav(Lio/github/ybshayu/ns/data/DataHub;)V

    .line 428
    :goto_0
    return-void
.end method

.method public updateWeather(Lio/github/ybshayu/ns/data/DataHub;)V
    .locals 2

    .line 389
    iget-object v0, p0, Lio/github/ybshayu/ns/ui/home/HomeScreen;->pageNav:Lio/github/ybshayu/ns/ui/home/NavPanels;

    iget-object v1, p1, Lio/github/ybshayu/ns/data/DataHub;->weather:Lio/github/ybshayu/ns/data/DataHub$Weather;

    invoke-virtual {v0, v1}, Lio/github/ybshayu/ns/ui/home/NavPanels;->setWeather(Lio/github/ybshayu/ns/data/DataHub$Weather;)V

    .line 390
    iget v0, p0, Lio/github/ybshayu/ns/ui/home/HomeScreen;->pageIndex:I

    if-nez v0, :cond_0

    iget-object v0, p0, Lio/github/ybshayu/ns/ui/home/HomeScreen;->travelCard:Lio/github/ybshayu/ns/ui/home/TravelCard;

    invoke-virtual {v0, p1}, Lio/github/ybshayu/ns/ui/home/TravelCard;->update(Lio/github/ybshayu/ns/data/DataHub;)V

    goto :goto_0

    .line 391
    :cond_0
    const/4 v1, 0x2

    if-ne v0, v1, :cond_1

    iget-object v0, p0, Lio/github/ybshayu/ns/ui/home/HomeScreen;->pageMinim:Lio/github/ybshayu/ns/ui/minim/MinimHome;

    invoke-virtual {v0, p1}, Lio/github/ybshayu/ns/ui/minim/MinimHome;->updateWeather(Lio/github/ybshayu/ns/data/DataHub;)V

    .line 392
    :cond_1
    :goto_0
    return-void
.end method
