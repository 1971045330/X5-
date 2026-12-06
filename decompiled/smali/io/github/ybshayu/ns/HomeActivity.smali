.class public Lio/github/ybshayu/ns/HomeActivity;
.super Landroid/app/Activity;
.source "HomeActivity.java"

# interfaces
.implements Lio/github/ybshayu/ns/ThemeState$Listener;


# static fields
.field private static final CUSTOM_SCRIM:D = 0.78

.field private static final DARK_TEXT_V:D = 128.0

.field private static final DOCK_BOTTOM:I = 0x10

.field private static final DOCK_HEIGHT:I = 0x48

.field private static final DOCK_MARGIN:I = 0x1a

.field private static final EDGE_PX:I = 0x30

.field private static final PAGE_APPS:I = 0x0

.field private static final PAGE_COUNT:I = 0x4

.field private static final PAGE_SCENARIO:I = 0x2

.field private static final PAGE_SETTINGS:I = 0x3

.field private static final PAGE_WALLPAPER:I = 0x1

.field private static final SCRIM_MAX:D = 0.55

.field private static final SCRIM_TARGET_V:D = 118.0

.field private static final SWIPE_MIN:I = 0x5a


# instance fields
.field private appRepo:Lio/github/ybshayu/ns/data/AppRepo;

.field private final bootReassertTask:Ljava/lang/Runnable;

.field private current:I

.field private dayBmp:Landroid/graphics/Bitmap;

.field private dock:Lio/github/ybshayu/ns/ui/home/DockBar;

.field private final dockHit:Landroid/graphics/Rect;

.field private downOnDock:Z

.field private edgeDownX:F

.field private edgeDownY:F

.field private edgeFired:Z

.field private edgeFlash:Lio/github/ybshayu/ns/ui/EdgeFlashView;

.field private edgeSide:I

.field private gestureW:F

.field private home:Lio/github/ybshayu/ns/ui/home/HomeScreen;

.field private hub:Lio/github/ybshayu/ns/data/DataHub;

.field private lastHomeTxt:I

.field private lastLightsForManual:I

.field private lastMinimNight:Ljava/lang/Boolean;

.field private lastPageTxt:I

.field private lastRoutePressMs:J

.field private lastUserJumpMs:J

.field private loadedDayPath:Ljava/lang/String;

.field private loadedNightPath:Ljava/lang/String;

.field private final main:Landroid/os/Handler;

.field private manualNight:Ljava/lang/Boolean;

.field private final memTask:Ljava/lang/Runnable;

.field private navDimLayer:Landroid/view/View;

.field private navDimShown:Z

.field private nightBmp:Landroid/graphics/Bitmap;

.field private pageDownX:F

.field private pageDownY:F

.field private pageFired:Z

.field private final pages:[Lio/github/ybshayu/ns/ui/page/Page;

.field private perfCount:J

.field private perfLastLog:J

.field private perfMax:J

.field private perfSum:J

.field private prefs:Lio/github/ybshayu/ns/data/Prefs;

.field private rawDownX:F

.field private refreshPending:Z

.field private final refreshTask:Ljava/lang/Runnable;

.field private routeToken:I

.field private scalingRoot:Lio/github/ybshayu/ns/ui/ScalingRoot;

.field private scenarios:Lio/github/ybshayu/ns/data/ScenarioEngine;

.field private stage:Landroid/widget/FrameLayout;

.field private statusBar:Lio/github/ybshayu/ns/ui/home/StatusBar;

.field private final tick:Ljava/lang/Runnable;

.field private toast:Landroid/widget/TextView;

.field private toastHide:Ljava/lang/Runnable;

.field private topBright:Z

.field private topLum:D

.field private wallpaper:Lio/github/ybshayu/ns/ui/WallpaperView;


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 46
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    .line 97
    const/4 v0, 0x4

    new-array v0, v0, [Lio/github/ybshayu/ns/ui/page/Page;

    iput-object v0, p0, Lio/github/ybshayu/ns/HomeActivity;->pages:[Lio/github/ybshayu/ns/ui/page/Page;

    .line 98
    const/4 v0, -0x1

    iput v0, p0, Lio/github/ybshayu/ns/HomeActivity;->current:I

    .line 100
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lio/github/ybshayu/ns/HomeActivity;->main:Landroid/os/Handler;

    .line 115
    new-instance v0, Lio/github/ybshayu/ns/HomeActivity$1;

    invoke-direct {v0, p0}, Lio/github/ybshayu/ns/HomeActivity$1;-><init>(Lio/github/ybshayu/ns/HomeActivity;)V

    iput-object v0, p0, Lio/github/ybshayu/ns/HomeActivity;->memTask:Ljava/lang/Runnable;

    .line 158
    new-instance v0, Lio/github/ybshayu/ns/HomeActivity$2;

    invoke-direct {v0, p0}, Lio/github/ybshayu/ns/HomeActivity$2;-><init>(Lio/github/ybshayu/ns/HomeActivity;)V

    iput-object v0, p0, Lio/github/ybshayu/ns/HomeActivity;->refreshTask:Ljava/lang/Runnable;

    .line 178
    new-instance v0, Lio/github/ybshayu/ns/HomeActivity$3;

    invoke-direct {v0, p0}, Lio/github/ybshayu/ns/HomeActivity$3;-><init>(Lio/github/ybshayu/ns/HomeActivity;)V

    iput-object v0, p0, Lio/github/ybshayu/ns/HomeActivity;->bootReassertTask:Ljava/lang/Runnable;

    .line 195
    const-string v0, ""

    iput-object v0, p0, Lio/github/ybshayu/ns/HomeActivity;->loadedDayPath:Ljava/lang/String;

    iput-object v0, p0, Lio/github/ybshayu/ns/HomeActivity;->loadedNightPath:Ljava/lang/String;

    .line 204
    const/high16 v0, -0x80000000

    iput v0, p0, Lio/github/ybshayu/ns/HomeActivity;->lastLightsForManual:I

    .line 209
    new-instance v0, Lio/github/ybshayu/ns/HomeActivity$4;

    invoke-direct {v0, p0}, Lio/github/ybshayu/ns/HomeActivity$4;-><init>(Lio/github/ybshayu/ns/HomeActivity;)V

    iput-object v0, p0, Lio/github/ybshayu/ns/HomeActivity;->tick:Ljava/lang/Runnable;

    .line 1317
    const v0, -0xd0a07

    iput v0, p0, Lio/github/ybshayu/ns/HomeActivity;->lastHomeTxt:I

    .line 1318
    iput v0, p0, Lio/github/ybshayu/ns/HomeActivity;->lastPageTxt:I

    .line 1435
    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    iput-object v0, p0, Lio/github/ybshayu/ns/HomeActivity;->dockHit:Landroid/graphics/Rect;

    return-void
.end method

.method static synthetic access$000(Lio/github/ybshayu/ns/HomeActivity;)V
    .locals 0

    .line 46
    invoke-direct {p0}, Lio/github/ybshayu/ns/HomeActivity;->sampleMemory()V

    return-void
.end method

.method static synthetic access$100(Lio/github/ybshayu/ns/HomeActivity;)Landroid/os/Handler;
    .locals 0

    .line 46
    iget-object p0, p0, Lio/github/ybshayu/ns/HomeActivity;->main:Landroid/os/Handler;

    return-object p0
.end method

.method static synthetic access$1000(Lio/github/ybshayu/ns/HomeActivity;I)V
    .locals 0

    .line 46
    invoke-direct {p0, p1}, Lio/github/ybshayu/ns/HomeActivity;->showPage(I)V

    return-void
.end method

.method static synthetic access$1100(Lio/github/ybshayu/ns/HomeActivity;)Lio/github/ybshayu/ns/ui/EdgeFlashView;
    .locals 0

    .line 46
    iget-object p0, p0, Lio/github/ybshayu/ns/HomeActivity;->edgeFlash:Lio/github/ybshayu/ns/ui/EdgeFlashView;

    return-object p0
.end method

.method static synthetic access$1200(Lio/github/ybshayu/ns/HomeActivity;Z)V
    .locals 0

    .line 46
    invoke-direct {p0, p1}, Lio/github/ybshayu/ns/HomeActivity;->startAmapRoute(Z)V

    return-void
.end method

.method static synthetic access$1300(Lio/github/ybshayu/ns/HomeActivity;)I
    .locals 0

    .line 46
    iget p0, p0, Lio/github/ybshayu/ns/HomeActivity;->lastLightsForManual:I

    return p0
.end method

.method static synthetic access$1302(Lio/github/ybshayu/ns/HomeActivity;I)I
    .locals 0

    .line 46
    iput p1, p0, Lio/github/ybshayu/ns/HomeActivity;->lastLightsForManual:I

    return p1
.end method

.method static synthetic access$1402(Lio/github/ybshayu/ns/HomeActivity;Ljava/lang/Boolean;)Ljava/lang/Boolean;
    .locals 0

    .line 46
    iput-object p1, p0, Lio/github/ybshayu/ns/HomeActivity;->manualNight:Ljava/lang/Boolean;

    return-object p1
.end method

.method static synthetic access$1500(Lio/github/ybshayu/ns/HomeActivity;Z)V
    .locals 0

    .line 46
    invoke-direct {p0, p1}, Lio/github/ybshayu/ns/HomeActivity;->applyWallpaper(Z)V

    return-void
.end method

.method static synthetic access$1600(Lio/github/ybshayu/ns/HomeActivity;)V
    .locals 0

    .line 46
    invoke-direct {p0}, Lio/github/ybshayu/ns/HomeActivity;->applyColors()V

    return-void
.end method

.method static synthetic access$1700(Lio/github/ybshayu/ns/HomeActivity;Lio/github/ybshayu/ns/data/Apps$App;)V
    .locals 0

    .line 46
    invoke-direct {p0, p1}, Lio/github/ybshayu/ns/HomeActivity;->openApp(Lio/github/ybshayu/ns/data/Apps$App;)V

    return-void
.end method

.method static synthetic access$1800(Lio/github/ybshayu/ns/HomeActivity;)V
    .locals 0

    .line 46
    invoke-direct {p0}, Lio/github/ybshayu/ns/HomeActivity;->toggleDayNight()V

    return-void
.end method

.method static synthetic access$1900(Lio/github/ybshayu/ns/HomeActivity;)I
    .locals 0

    .line 46
    iget p0, p0, Lio/github/ybshayu/ns/HomeActivity;->current:I

    return p0
.end method

.method static synthetic access$2000(Lio/github/ybshayu/ns/HomeActivity;)Lio/github/ybshayu/ns/ui/home/HomeScreen;
    .locals 0

    .line 46
    iget-object p0, p0, Lio/github/ybshayu/ns/HomeActivity;->home:Lio/github/ybshayu/ns/ui/home/HomeScreen;

    return-object p0
.end method

.method static synthetic access$202(Lio/github/ybshayu/ns/HomeActivity;Z)Z
    .locals 0

    .line 46
    iput-boolean p1, p0, Lio/github/ybshayu/ns/HomeActivity;->refreshPending:Z

    return p1
.end method

.method static synthetic access$2100(Lio/github/ybshayu/ns/HomeActivity;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 46
    invoke-direct {p0, p1, p2}, Lio/github/ybshayu/ns/HomeActivity;->launchPkg(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$2200(Lio/github/ybshayu/ns/HomeActivity;Z)V
    .locals 0

    .line 46
    invoke-direct {p0, p1}, Lio/github/ybshayu/ns/HomeActivity;->refreshWeather(Z)V

    return-void
.end method

.method static synthetic access$2300(Lio/github/ybshayu/ns/HomeActivity;IZ)V
    .locals 0

    .line 46
    invoke-direct {p0, p1, p2}, Lio/github/ybshayu/ns/HomeActivity;->onConnToggle(IZ)V

    return-void
.end method

.method static synthetic access$2400(Lio/github/ybshayu/ns/HomeActivity;)Lio/github/ybshayu/ns/data/Prefs;
    .locals 0

    .line 46
    iget-object p0, p0, Lio/github/ybshayu/ns/HomeActivity;->prefs:Lio/github/ybshayu/ns/data/Prefs;

    return-object p0
.end method

.method static synthetic access$2500(Lio/github/ybshayu/ns/HomeActivity;)V
    .locals 0

    .line 46
    invoke-direct {p0}, Lio/github/ybshayu/ns/HomeActivity;->updateDockVisibility()V

    return-void
.end method

.method static synthetic access$2600(Lio/github/ybshayu/ns/HomeActivity;)V
    .locals 0

    .line 46
    invoke-direct {p0}, Lio/github/ybshayu/ns/HomeActivity;->updateTopbarTheme()V

    return-void
.end method

.method static synthetic access$2700(Lio/github/ybshayu/ns/HomeActivity;)Landroid/widget/FrameLayout;
    .locals 0

    .line 46
    iget-object p0, p0, Lio/github/ybshayu/ns/HomeActivity;->stage:Landroid/widget/FrameLayout;

    return-object p0
.end method

.method static synthetic access$2800(Lio/github/ybshayu/ns/HomeActivity;)Z
    .locals 0

    .line 46
    iget-boolean p0, p0, Lio/github/ybshayu/ns/HomeActivity;->navDimShown:Z

    return p0
.end method

.method static synthetic access$2900(Lio/github/ybshayu/ns/HomeActivity;)Landroid/view/View;
    .locals 0

    .line 46
    iget-object p0, p0, Lio/github/ybshayu/ns/HomeActivity;->navDimLayer:Landroid/view/View;

    return-object p0
.end method

.method static synthetic access$300(Lio/github/ybshayu/ns/HomeActivity;)V
    .locals 0

    .line 46
    invoke-direct {p0}, Lio/github/ybshayu/ns/HomeActivity;->refresh()V

    return-void
.end method

.method static synthetic access$3000(Lio/github/ybshayu/ns/HomeActivity;)I
    .locals 0

    .line 46
    iget p0, p0, Lio/github/ybshayu/ns/HomeActivity;->routeToken:I

    return p0
.end method

.method static synthetic access$3100(Lio/github/ybshayu/ns/HomeActivity;)Landroid/widget/TextView;
    .locals 0

    .line 46
    iget-object p0, p0, Lio/github/ybshayu/ns/HomeActivity;->toast:Landroid/widget/TextView;

    return-object p0
.end method

.method static synthetic access$400(Lio/github/ybshayu/ns/HomeActivity;)V
    .locals 0

    .line 46
    invoke-direct {p0}, Lio/github/ybshayu/ns/HomeActivity;->bringToFront()V

    return-void
.end method

.method static synthetic access$500(Lio/github/ybshayu/ns/HomeActivity;)V
    .locals 0

    .line 46
    invoke-direct {p0}, Lio/github/ybshayu/ns/HomeActivity;->updateClock()V

    return-void
.end method

.method static synthetic access$600(Lio/github/ybshayu/ns/HomeActivity;)V
    .locals 0

    .line 46
    invoke-direct {p0}, Lio/github/ybshayu/ns/HomeActivity;->requestRefresh()V

    return-void
.end method

.method static synthetic access$700(Lio/github/ybshayu/ns/HomeActivity;)Lio/github/ybshayu/ns/data/ScenarioEngine;
    .locals 0

    .line 46
    iget-object p0, p0, Lio/github/ybshayu/ns/HomeActivity;->scenarios:Lio/github/ybshayu/ns/data/ScenarioEngine;

    return-object p0
.end method

.method static synthetic access$800(Lio/github/ybshayu/ns/HomeActivity;)Lio/github/ybshayu/ns/data/DataHub;
    .locals 0

    .line 46
    iget-object p0, p0, Lio/github/ybshayu/ns/HomeActivity;->hub:Lio/github/ybshayu/ns/data/DataHub;

    return-object p0
.end method

.method static synthetic access$900(Lio/github/ybshayu/ns/HomeActivity;)[Lio/github/ybshayu/ns/ui/page/Page;
    .locals 0

    .line 46
    iget-object p0, p0, Lio/github/ybshayu/ns/HomeActivity;->pages:[Lio/github/ybshayu/ns/ui/page/Page;

    return-object p0
.end method

.method private applyColors()V
    .locals 7

    .line 1327
    iget-object v0, p0, Lio/github/ybshayu/ns/HomeActivity;->home:Lio/github/ybshayu/ns/ui/home/HomeScreen;

    if-nez v0, :cond_0

    return-void

    .line 1328
    :cond_0
    invoke-static {}, Lio/github/ybshayu/ns/ui/Palette;->homeTxt()I

    move-result v0

    .line 1329
    invoke-static {}, Lio/github/ybshayu/ns/ui/Palette;->pageTxt()I

    move-result v1

    .line 1330
    iget-object v2, p0, Lio/github/ybshayu/ns/HomeActivity;->home:Lio/github/ybshayu/ns/ui/home/HomeScreen;

    iget v3, p0, Lio/github/ybshayu/ns/HomeActivity;->lastHomeTxt:I

    invoke-static {v2, v3, v0}, Lio/github/ybshayu/ns/ui/Ui;->retintText(Landroid/view/View;II)V

    .line 1332
    iget-object v2, p0, Lio/github/ybshayu/ns/HomeActivity;->dock:Lio/github/ybshayu/ns/ui/home/DockBar;

    if-eqz v2, :cond_1

    iget v3, p0, Lio/github/ybshayu/ns/HomeActivity;->lastHomeTxt:I

    invoke-static {v2, v3, v0}, Lio/github/ybshayu/ns/ui/Ui;->retintText(Landroid/view/View;II)V

    .line 1333
    :cond_1
    iput v0, p0, Lio/github/ybshayu/ns/HomeActivity;->lastHomeTxt:I

    .line 1334
    iget-object v0, p0, Lio/github/ybshayu/ns/HomeActivity;->pages:[Lio/github/ybshayu/ns/ui/page/Page;

    array-length v2, v0

    const/4 v3, 0x0

    const/4 v4, 0x0

    :goto_0
    if-ge v4, v2, :cond_3

    aget-object v5, v0, v4

    .line 1335
    if-eqz v5, :cond_2

    iget v6, p0, Lio/github/ybshayu/ns/HomeActivity;->lastPageTxt:I

    invoke-static {v5, v6, v1}, Lio/github/ybshayu/ns/ui/Ui;->retintText(Landroid/view/View;II)V

    .line 1334
    :cond_2
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 1337
    :cond_3
    iput v1, p0, Lio/github/ybshayu/ns/HomeActivity;->lastPageTxt:I

    .line 1339
    iget-object v0, p0, Lio/github/ybshayu/ns/HomeActivity;->home:Lio/github/ybshayu/ns/ui/home/HomeScreen;

    invoke-static {}, Lio/github/ybshayu/ns/ui/Palette;->card()I

    move-result v1

    const v2, 0x21ffffff

    invoke-static {v0, v1, v2}, Lio/github/ybshayu/ns/ui/Ui;->retintCards(Landroid/view/View;II)V

    .line 1340
    iget-object v0, p0, Lio/github/ybshayu/ns/HomeActivity;->pages:[Lio/github/ybshayu/ns/ui/page/Page;

    array-length v1, v0

    :goto_1
    if-ge v3, v1, :cond_5

    aget-object v4, v0, v3

    .line 1341
    if-eqz v4, :cond_4

    invoke-static {}, Lio/github/ybshayu/ns/ui/Palette;->card()I

    move-result v5

    invoke-static {v4, v5, v2}, Lio/github/ybshayu/ns/ui/Ui;->retintCards(Landroid/view/View;II)V

    .line 1340
    :cond_4
    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    .line 1343
    :cond_5
    return-void
.end method

.method private applyNavDim()V
    .locals 5

    .line 967
    iget-object v0, p0, Lio/github/ybshayu/ns/HomeActivity;->navDimLayer:Landroid/view/View;

    if-nez v0, :cond_0

    return-void

    .line 968
    :cond_0
    iget-object v0, p0, Lio/github/ybshayu/ns/HomeActivity;->hub:Lio/github/ybshayu/ns/data/DataHub;

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Lio/github/ybshayu/ns/data/DataHub;->navigating()Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lio/github/ybshayu/ns/HomeActivity;->prefs:Lio/github/ybshayu/ns/data/Prefs;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Lio/github/ybshayu/ns/data/Prefs;->getNavDim()Z

    move-result v0

    if-eqz v0, :cond_1

    const/4 v0, 0x1

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    .line 969
    :goto_0
    iget-boolean v2, p0, Lio/github/ybshayu/ns/HomeActivity;->navDimShown:Z

    if-ne v0, v2, :cond_2

    return-void

    .line 970
    :cond_2
    iput-boolean v0, p0, Lio/github/ybshayu/ns/HomeActivity;->navDimShown:Z

    .line 971
    iget-object v2, p0, Lio/github/ybshayu/ns/HomeActivity;->navDimLayer:Landroid/view/View;

    invoke-virtual {v2}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v2

    invoke-virtual {v2}, Landroid/view/ViewPropertyAnimator;->cancel()V

    .line 972
    const-wide/16 v2, 0x118

    const/4 v4, 0x0

    if-eqz v0, :cond_3

    .line 973
    iget-object v0, p0, Lio/github/ybshayu/ns/HomeActivity;->navDimLayer:Landroid/view/View;

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 974
    iget-object v0, p0, Lio/github/ybshayu/ns/HomeActivity;->navDimLayer:Landroid/view/View;

    invoke-virtual {v0, v4}, Landroid/view/View;->setAlpha(F)V

    .line 975
    iget-object v0, p0, Lio/github/ybshayu/ns/HomeActivity;->navDimLayer:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0, v2, v3}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->start()V

    goto :goto_1

    .line 977
    :cond_3
    iget-object v0, p0, Lio/github/ybshayu/ns/HomeActivity;->navDimLayer:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0, v4}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0, v2, v3}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    new-instance v1, Lio/github/ybshayu/ns/HomeActivity$26;

    invoke-direct {v1, p0}, Lio/github/ybshayu/ns/HomeActivity$26;-><init>(Lio/github/ybshayu/ns/HomeActivity;)V

    .line 978
    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->withEndAction(Ljava/lang/Runnable;)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    .line 982
    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->start()V

    .line 984
    :goto_1
    return-void
.end method

.method private applyTopLuma(D)V
    .locals 9

    .line 936
    iput-wide p1, p0, Lio/github/ybshayu/ns/HomeActivity;->topLum:D

    .line 937
    iget-object v0, p0, Lio/github/ybshayu/ns/HomeActivity;->wallpaper:Lio/github/ybshayu/ns/ui/WallpaperView;

    if-nez v0, :cond_0

    return-void

    .line 938
    :cond_0
    invoke-virtual {v0}, Lio/github/ybshayu/ns/ui/WallpaperView;->isCustom()Z

    move-result v0

    .line 941
    if-eqz v0, :cond_1

    const-wide v0, 0x3fe8f5c28f5c28f6L    # 0.78

    mul-double v0, v0, p1

    goto :goto_0

    :cond_1
    invoke-direct {p0}, Lio/github/ybshayu/ns/HomeActivity;->presetTopV()D

    move-result-wide v0

    .line 944
    :goto_0
    nop

    .line 945
    const-wide v2, 0x405d800000000000L    # 118.0

    const-wide/16 v4, 0x0

    cmpl-double v6, v0, v2

    if-lez v6, :cond_2

    const-wide/high16 v6, 0x3ff0000000000000L    # 1.0

    div-double/2addr v2, v0

    sub-double/2addr v6, v2

    goto :goto_1

    :cond_2
    move-wide v6, v4

    .line 946
    :goto_1
    const-wide v2, 0x3fe199999999999aL    # 0.55

    cmpl-double v8, v6, v2

    if-lez v8, :cond_3

    move-wide v6, v2

    .line 947
    :cond_3
    const-wide v2, 0x3f947ae147ae147bL    # 0.02

    cmpg-double v8, v6, v2

    if-gez v8, :cond_4

    goto :goto_2

    :cond_4
    move-wide v4, v6

    .line 948
    :goto_2
    iget-object v2, p0, Lio/github/ybshayu/ns/HomeActivity;->wallpaper:Lio/github/ybshayu/ns/ui/WallpaperView;

    if-eqz v2, :cond_5

    double-to-float v3, v4

    invoke-virtual {v2, v3}, Lio/github/ybshayu/ns/ui/WallpaperView;->setTopScrim(F)V

    .line 951
    :cond_5
    const-wide/high16 v2, 0x4060000000000000L    # 128.0

    const/4 v6, 0x1

    const/4 v7, 0x0

    cmpl-double v8, v0, v2

    if-lez v8, :cond_6

    const/4 v2, 0x1

    goto :goto_3

    :cond_6
    const/4 v2, 0x0

    :goto_3
    iput-boolean v2, p0, Lio/github/ybshayu/ns/HomeActivity;->topBright:Z

    .line 953
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "raw="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v3, Ljava/util/Locale;->US:Ljava/util/Locale;

    new-array v8, v6, [Ljava/lang/Object;

    invoke-static {p1, p2}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object p1

    aput-object p1, v8, v7

    const-string p1, "%.0f"

    invoke-static {v3, p1, v8}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, " seen="

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object p2, Ljava/util/Locale;->US:Ljava/util/Locale;

    new-array v3, v6, [Ljava/lang/Object;

    .line 954
    invoke-static {v0, v1}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v0

    aput-object v0, v3, v7

    invoke-static {p2, p1, v3}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " scrim="

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object p1, Ljava/util/Locale;->US:Ljava/util/Locale;

    new-array p2, v6, [Ljava/lang/Object;

    .line 955
    invoke-static {v4, v5}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v0

    aput-object v0, p2, v7

    const-string v0, "%.2f"

    invoke-static {p1, v0, p2}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " navDark="

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean p1, p0, Lio/github/ybshayu/ns/HomeActivity;->topBright:Z

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 953
    const-string p2, "TOPLUMA"

    invoke-static {p2, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 957
    return-void
.end method

.method private applyWallpaper(Z)V
    .locals 5

    .line 1246
    invoke-direct {p0}, Lio/github/ybshayu/ns/HomeActivity;->effectiveNight()Z

    move-result v0

    .line 1250
    iget-object v1, p0, Lio/github/ybshayu/ns/HomeActivity;->lastMinimNight:Ljava/lang/Boolean;

    if-eqz v1, :cond_0

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    if-eq v1, v0, :cond_1

    .line 1251
    :cond_0
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    iput-object v1, p0, Lio/github/ybshayu/ns/HomeActivity;->lastMinimNight:Ljava/lang/Boolean;

    .line 1252
    invoke-static {v0}, Lio/github/ybshayu/ns/ui/minim/MinimSkin;->setNight(Z)V

    .line 1253
    iget-object v1, p0, Lio/github/ybshayu/ns/HomeActivity;->home:Lio/github/ybshayu/ns/ui/home/HomeScreen;

    if-eqz v1, :cond_1

    invoke-virtual {v1}, Lio/github/ybshayu/ns/ui/home/HomeScreen;->refreshMinimTheme()V

    .line 1256
    :cond_1
    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eqz p1, :cond_3

    .line 1257
    iget-object p1, p0, Lio/github/ybshayu/ns/HomeActivity;->prefs:Lio/github/ybshayu/ns/data/Prefs;

    invoke-virtual {p1, v2}, Lio/github/ybshayu/ns/data/Prefs;->getWallpaperImage(Z)Ljava/lang/String;

    move-result-object p1

    .line 1258
    iget-object v3, p0, Lio/github/ybshayu/ns/HomeActivity;->prefs:Lio/github/ybshayu/ns/data/Prefs;

    invoke-virtual {v3, v1}, Lio/github/ybshayu/ns/data/Prefs;->getWallpaperImage(Z)Ljava/lang/String;

    move-result-object v3

    .line 1259
    iget-object v4, p0, Lio/github/ybshayu/ns/HomeActivity;->loadedDayPath:Ljava/lang/String;

    invoke-virtual {p1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_2

    .line 1260
    iput-object p1, p0, Lio/github/ybshayu/ns/HomeActivity;->loadedDayPath:Ljava/lang/String;

    .line 1261
    invoke-static {p1}, Lio/github/ybshayu/ns/HomeActivity;->decode(Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object p1

    iput-object p1, p0, Lio/github/ybshayu/ns/HomeActivity;->dayBmp:Landroid/graphics/Bitmap;

    .line 1263
    :cond_2
    iget-object p1, p0, Lio/github/ybshayu/ns/HomeActivity;->loadedNightPath:Ljava/lang/String;

    invoke-virtual {v3, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_3

    .line 1264
    iput-object v3, p0, Lio/github/ybshayu/ns/HomeActivity;->loadedNightPath:Ljava/lang/String;

    .line 1265
    invoke-static {v3}, Lio/github/ybshayu/ns/HomeActivity;->decode(Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object p1

    iput-object p1, p0, Lio/github/ybshayu/ns/HomeActivity;->nightBmp:Landroid/graphics/Bitmap;

    .line 1272
    :cond_3
    if-eqz v0, :cond_4

    iget-object p1, p0, Lio/github/ybshayu/ns/HomeActivity;->nightBmp:Landroid/graphics/Bitmap;

    goto :goto_0

    :cond_4
    iget-object p1, p0, Lio/github/ybshayu/ns/HomeActivity;->dayBmp:Landroid/graphics/Bitmap;

    .line 1273
    :goto_0
    iget-object v3, p0, Lio/github/ybshayu/ns/HomeActivity;->prefs:Lio/github/ybshayu/ns/data/Prefs;

    invoke-virtual {v3, v0}, Lio/github/ybshayu/ns/data/Prefs;->getWallpaperPreset(Z)I

    move-result v0

    .line 1274
    if-eqz p1, :cond_5

    invoke-virtual {p1}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v3

    if-nez v3, :cond_5

    goto :goto_1

    :cond_5
    const/4 v1, 0x0

    .line 1275
    :goto_1
    if-eqz v1, :cond_6

    .line 1276
    iget-object v0, p0, Lio/github/ybshayu/ns/HomeActivity;->wallpaper:Lio/github/ybshayu/ns/ui/WallpaperView;

    invoke-virtual {v0, p1}, Lio/github/ybshayu/ns/ui/WallpaperView;->setCustom(Landroid/graphics/Bitmap;)V

    goto :goto_2

    .line 1278
    :cond_6
    iget-object v2, p0, Lio/github/ybshayu/ns/HomeActivity;->wallpaper:Lio/github/ybshayu/ns/ui/WallpaperView;

    invoke-virtual {v2, v0}, Lio/github/ybshayu/ns/ui/WallpaperView;->setPreset(I)V

    .line 1282
    :goto_2
    if-eqz v1, :cond_7

    invoke-direct {p0, p1}, Lio/github/ybshayu/ns/HomeActivity;->topBandV(Landroid/graphics/Bitmap;)D

    move-result-wide v0

    goto :goto_3

    :cond_7
    const-wide/16 v0, 0x0

    :goto_3
    invoke-direct {p0, v0, v1}, Lio/github/ybshayu/ns/HomeActivity;->applyTopLuma(D)V

    .line 1283
    invoke-direct {p0}, Lio/github/ybshayu/ns/HomeActivity;->updateTopbarTheme()V

    .line 1284
    return-void
.end method

.method private bringToFront()V
    .locals 5

    .line 1069
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    iget-wide v2, p0, Lio/github/ybshayu/ns/HomeActivity;->lastUserJumpMs:J

    sub-long/2addr v0, v2

    const-wide/32 v2, 0x15f90

    cmp-long v4, v0, v2

    if-gez v4, :cond_0

    return-void

    .line 1071
    :cond_0
    :try_start_0
    const-string v0, "activity"

    .line 1072
    invoke-virtual {p0, v0}, Lio/github/ybshayu/ns/HomeActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/ActivityManager;

    .line 1073
    if-eqz v0, :cond_1

    invoke-virtual {p0}, Lio/github/ybshayu/ns/HomeActivity;->getTaskId()I

    move-result v1

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/app/ActivityManager;->moveTaskToFront(II)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1075
    :cond_1
    goto :goto_0

    .line 1074
    :catchall_0
    move-exception v0

    .line 1077
    :goto_0
    :try_start_1
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lio/github/ybshayu/ns/HomeActivity;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 1078
    const/high16 v1, 0x30020000

    invoke-virtual {v0, v1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 1081
    invoke-virtual {p0, v0}, Lio/github/ybshayu/ns/HomeActivity;->startActivity(Landroid/content/Intent;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 1083
    goto :goto_1

    .line 1082
    :catchall_1
    move-exception v0

    .line 1084
    :goto_1
    return-void
.end method

.method private buildDock()V
    .locals 9

    .line 663
    new-instance v0, Lio/github/ybshayu/ns/ui/home/DockBar;

    invoke-direct {v0, p0}, Lio/github/ybshayu/ns/ui/home/DockBar;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lio/github/ybshayu/ns/HomeActivity;->dock:Lio/github/ybshayu/ns/ui/home/DockBar;

    .line 664
    new-instance v1, Lio/github/ybshayu/ns/HomeActivity$21;

    invoke-direct {v1, p0}, Lio/github/ybshayu/ns/HomeActivity$21;-><init>(Lio/github/ybshayu/ns/HomeActivity;)V

    invoke-virtual {v0, v1}, Lio/github/ybshayu/ns/ui/home/DockBar;->setListener(Lio/github/ybshayu/ns/ui/home/DockBar$Listener;)V

    .line 694
    iget-object v0, p0, Lio/github/ybshayu/ns/HomeActivity;->stage:Landroid/widget/FrameLayout;

    iget-object v1, p0, Lio/github/ybshayu/ns/HomeActivity;->dock:Lio/github/ybshayu/ns/ui/home/DockBar;

    const/4 v2, -0x1

    const/16 v3, 0x48

    const/16 v4, 0x50

    const/16 v5, 0x1a

    const/4 v6, 0x0

    const/16 v7, 0x1a

    const/16 v8, 0x10

    invoke-static/range {v2 .. v8}, Lio/github/ybshayu/ns/ui/Ui;->flpm(IIIIIII)Landroid/widget/FrameLayout$LayoutParams;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 696
    return-void
.end method

.method private buildPages()V
    .locals 8

    .line 699
    new-instance v0, Lio/github/ybshayu/ns/HomeActivity$22;

    invoke-direct {v0, p0}, Lio/github/ybshayu/ns/HomeActivity$22;-><init>(Lio/github/ybshayu/ns/HomeActivity;)V

    .line 713
    new-instance v1, Lio/github/ybshayu/ns/ui/page/AppsPage;

    iget-object v2, p0, Lio/github/ybshayu/ns/HomeActivity;->appRepo:Lio/github/ybshayu/ns/data/AppRepo;

    iget-object v3, p0, Lio/github/ybshayu/ns/HomeActivity;->prefs:Lio/github/ybshayu/ns/data/Prefs;

    invoke-direct {v1, p0, v2, v3}, Lio/github/ybshayu/ns/ui/page/AppsPage;-><init>(Landroid/content/Context;Lio/github/ybshayu/ns/data/AppRepo;Lio/github/ybshayu/ns/data/Prefs;)V

    .line 714
    new-instance v2, Lio/github/ybshayu/ns/ui/page/WallpaperPage;

    invoke-direct {v2, p0}, Lio/github/ybshayu/ns/ui/page/WallpaperPage;-><init>(Landroid/content/Context;)V

    .line 715
    new-instance v3, Lio/github/ybshayu/ns/ui/page/ScenarioPage;

    invoke-direct {v3, p0}, Lio/github/ybshayu/ns/ui/page/ScenarioPage;-><init>(Landroid/content/Context;)V

    .line 716
    new-instance v4, Lio/github/ybshayu/ns/ui/page/SettingsPage;

    invoke-direct {v4, p0}, Lio/github/ybshayu/ns/ui/page/SettingsPage;-><init>(Landroid/content/Context;)V

    .line 718
    iget-object v5, p0, Lio/github/ybshayu/ns/HomeActivity;->pages:[Lio/github/ybshayu/ns/ui/page/Page;

    const/4 v6, 0x0

    aput-object v1, v5, v6

    .line 719
    const/4 v7, 0x1

    aput-object v2, v5, v7

    .line 720
    const/4 v7, 0x2

    aput-object v3, v5, v7

    .line 721
    const/4 v7, 0x3

    aput-object v4, v5, v7

    .line 723
    new-instance v5, Lio/github/ybshayu/ns/HomeActivity$23;

    invoke-direct {v5, p0}, Lio/github/ybshayu/ns/HomeActivity$23;-><init>(Lio/github/ybshayu/ns/HomeActivity;)V

    invoke-virtual {v1, v5}, Lio/github/ybshayu/ns/ui/page/AppsPage;->setListener(Lio/github/ybshayu/ns/ui/page/AppsPage$Listener;)V

    .line 733
    iget-object v1, p0, Lio/github/ybshayu/ns/HomeActivity;->prefs:Lio/github/ybshayu/ns/data/Prefs;

    invoke-virtual {v2, v1}, Lio/github/ybshayu/ns/ui/page/WallpaperPage;->bind(Lio/github/ybshayu/ns/data/Prefs;)V

    .line 734
    new-instance v1, Lio/github/ybshayu/ns/HomeActivity$24;

    invoke-direct {v1, p0}, Lio/github/ybshayu/ns/HomeActivity$24;-><init>(Lio/github/ybshayu/ns/HomeActivity;)V

    invoke-virtual {v2, v1}, Lio/github/ybshayu/ns/ui/page/WallpaperPage;->setListener(Lio/github/ybshayu/ns/ui/page/WallpaperPage$Listener;)V

    .line 748
    iget-object v1, p0, Lio/github/ybshayu/ns/HomeActivity;->prefs:Lio/github/ybshayu/ns/data/Prefs;

    invoke-virtual {v3, v1}, Lio/github/ybshayu/ns/ui/page/ScenarioPage;->bind(Lio/github/ybshayu/ns/data/Prefs;)V

    .line 750
    iget-object v1, p0, Lio/github/ybshayu/ns/HomeActivity;->prefs:Lio/github/ybshayu/ns/data/Prefs;

    invoke-virtual {v4, v1}, Lio/github/ybshayu/ns/ui/page/SettingsPage;->bind(Lio/github/ybshayu/ns/data/Prefs;)V

    .line 751
    new-instance v1, Lio/github/ybshayu/ns/HomeActivity$25;

    invoke-direct {v1, p0}, Lio/github/ybshayu/ns/HomeActivity$25;-><init>(Lio/github/ybshayu/ns/HomeActivity;)V

    invoke-virtual {v4, v1}, Lio/github/ybshayu/ns/ui/page/SettingsPage;->setListener(Lio/github/ybshayu/ns/ui/page/SettingsPage$Listener;)V

    .line 792
    iget-object v1, p0, Lio/github/ybshayu/ns/HomeActivity;->pages:[Lio/github/ybshayu/ns/ui/page/Page;

    array-length v2, v1

    :goto_0
    if-ge v6, v2, :cond_0

    aget-object v3, v1, v6

    .line 793
    invoke-virtual {v3, v0}, Lio/github/ybshayu/ns/ui/page/Page;->setHost(Lio/github/ybshayu/ns/ui/page/Page$Host;)V

    .line 794
    const/16 v4, 0x8

    invoke-virtual {v3, v4}, Lio/github/ybshayu/ns/ui/page/Page;->setVisibility(I)V

    .line 795
    iget-object v4, p0, Lio/github/ybshayu/ns/HomeActivity;->stage:Landroid/widget/FrameLayout;

    new-instance v5, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v7, -0x1

    invoke-direct {v5, v7, v7}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v4, v3, v5}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 792
    add-int/lit8 v6, v6, 0x1

    goto :goto_0

    .line 800
    :cond_0
    iget-object v0, p0, Lio/github/ybshayu/ns/HomeActivity;->toast:Landroid/widget/TextView;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Landroid/widget/TextView;->bringToFront()V

    .line 801
    :cond_1
    return-void
.end method

.method private buildUi()V
    .locals 12

    .line 494
    new-instance v0, Lio/github/ybshayu/ns/ui/ScalingRoot;

    invoke-direct {v0, p0}, Lio/github/ybshayu/ns/ui/ScalingRoot;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lio/github/ybshayu/ns/HomeActivity;->scalingRoot:Lio/github/ybshayu/ns/ui/ScalingRoot;

    .line 495
    invoke-virtual {p0, v0}, Lio/github/ybshayu/ns/HomeActivity;->setContentView(Landroid/view/View;)V

    .line 497
    new-instance v0, Landroid/widget/FrameLayout;

    invoke-direct {v0, p0}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lio/github/ybshayu/ns/HomeActivity;->stage:Landroid/widget/FrameLayout;

    .line 498
    iget-object v1, p0, Lio/github/ybshayu/ns/HomeActivity;->scalingRoot:Lio/github/ybshayu/ns/ui/ScalingRoot;

    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v3, -0x1

    invoke-direct {v2, v3, v3}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v0, v2}, Lio/github/ybshayu/ns/ui/ScalingRoot;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 502
    new-instance v0, Lio/github/ybshayu/ns/ui/WallpaperView;

    invoke-direct {v0, p0}, Lio/github/ybshayu/ns/ui/WallpaperView;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lio/github/ybshayu/ns/HomeActivity;->wallpaper:Lio/github/ybshayu/ns/ui/WallpaperView;

    .line 503
    iget-object v1, p0, Lio/github/ybshayu/ns/HomeActivity;->stage:Landroid/widget/FrameLayout;

    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v2, v3, v3}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v0, v2}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 510
    new-instance v0, Landroid/view/View;

    invoke-direct {v0, p0}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lio/github/ybshayu/ns/HomeActivity;->navDimLayer:Landroid/view/View;

    .line 511
    const/high16 v1, 0x4d000000    # 1.34217728E8f

    invoke-virtual {v0, v1}, Landroid/view/View;->setBackgroundColor(I)V

    .line 512
    iget-object v0, p0, Lio/github/ybshayu/ns/HomeActivity;->navDimLayer:Landroid/view/View;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/View;->setClickable(Z)V

    .line 513
    iget-object v0, p0, Lio/github/ybshayu/ns/HomeActivity;->navDimLayer:Landroid/view/View;

    invoke-virtual {v0, v1}, Landroid/view/View;->setFocusable(Z)V

    .line 514
    iget-object v0, p0, Lio/github/ybshayu/ns/HomeActivity;->navDimLayer:Landroid/view/View;

    const/16 v2, 0x8

    invoke-virtual {v0, v2}, Landroid/view/View;->setVisibility(I)V

    .line 515
    iget-object v0, p0, Lio/github/ybshayu/ns/HomeActivity;->stage:Landroid/widget/FrameLayout;

    iget-object v4, p0, Lio/github/ybshayu/ns/HomeActivity;->navDimLayer:Landroid/view/View;

    new-instance v5, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v5, v3, v3}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v4, v5}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 520
    iget-wide v4, p0, Lio/github/ybshayu/ns/HomeActivity;->topLum:D

    invoke-direct {p0, v4, v5}, Lio/github/ybshayu/ns/HomeActivity;->applyTopLuma(D)V

    .line 523
    new-instance v0, Lio/github/ybshayu/ns/ui/home/StatusBar;

    invoke-direct {v0, p0}, Lio/github/ybshayu/ns/ui/home/StatusBar;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lio/github/ybshayu/ns/HomeActivity;->statusBar:Lio/github/ybshayu/ns/ui/home/StatusBar;

    .line 524
    new-instance v4, Lio/github/ybshayu/ns/ui/home/HomeScreen;

    iget-object v5, p0, Lio/github/ybshayu/ns/HomeActivity;->appRepo:Lio/github/ybshayu/ns/data/AppRepo;

    iget-object v6, p0, Lio/github/ybshayu/ns/HomeActivity;->prefs:Lio/github/ybshayu/ns/data/Prefs;

    invoke-direct {v4, p0, v5, v6, v0}, Lio/github/ybshayu/ns/ui/home/HomeScreen;-><init>(Landroid/content/Context;Lio/github/ybshayu/ns/data/AppRepo;Lio/github/ybshayu/ns/data/Prefs;Lio/github/ybshayu/ns/ui/home/StatusBar;)V

    iput-object v4, p0, Lio/github/ybshayu/ns/HomeActivity;->home:Lio/github/ybshayu/ns/ui/home/HomeScreen;

    .line 526
    iget-object v0, p0, Lio/github/ybshayu/ns/HomeActivity;->prefs:Lio/github/ybshayu/ns/data/Prefs;

    invoke-virtual {v0}, Lio/github/ybshayu/ns/data/Prefs;->getHomePage()I

    move-result v0

    invoke-virtual {v4, v0, v1}, Lio/github/ybshayu/ns/ui/home/HomeScreen;->setPage(IZ)V

    .line 527
    iget-object v0, p0, Lio/github/ybshayu/ns/HomeActivity;->home:Lio/github/ybshayu/ns/ui/home/HomeScreen;

    new-instance v4, Lio/github/ybshayu/ns/HomeActivity$20;

    invoke-direct {v4, p0}, Lio/github/ybshayu/ns/HomeActivity$20;-><init>(Lio/github/ybshayu/ns/HomeActivity;)V

    invoke-virtual {v0, v4}, Lio/github/ybshayu/ns/ui/home/HomeScreen;->setListener(Lio/github/ybshayu/ns/ui/home/HomeScreen$Listener;)V

    .line 624
    iget-object v0, p0, Lio/github/ybshayu/ns/HomeActivity;->stage:Landroid/widget/FrameLayout;

    iget-object v4, p0, Lio/github/ybshayu/ns/HomeActivity;->home:Lio/github/ybshayu/ns/ui/home/HomeScreen;

    new-instance v5, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v5, v3, v3}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v4, v5}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 628
    invoke-direct {p0}, Lio/github/ybshayu/ns/HomeActivity;->buildPages()V

    .line 632
    iget-object v0, p0, Lio/github/ybshayu/ns/HomeActivity;->stage:Landroid/widget/FrameLayout;

    iget-object v4, p0, Lio/github/ybshayu/ns/HomeActivity;->statusBar:Lio/github/ybshayu/ns/ui/home/StatusBar;

    const/4 v5, -0x1

    const/16 v6, 0x3c

    const/16 v7, 0x30

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    invoke-static/range {v5 .. v11}, Lio/github/ybshayu/ns/ui/Ui;->flpm(IIIIIII)Landroid/widget/FrameLayout$LayoutParams;

    move-result-object v5

    invoke-virtual {v0, v4, v5}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 637
    invoke-direct {p0}, Lio/github/ybshayu/ns/HomeActivity;->buildDock()V

    .line 640
    new-instance v0, Lio/github/ybshayu/ns/ui/EdgeFlashView;

    invoke-direct {v0, p0}, Lio/github/ybshayu/ns/ui/EdgeFlashView;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lio/github/ybshayu/ns/HomeActivity;->edgeFlash:Lio/github/ybshayu/ns/ui/EdgeFlashView;

    .line 641
    iget-object v4, p0, Lio/github/ybshayu/ns/HomeActivity;->stage:Landroid/widget/FrameLayout;

    new-instance v5, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v5, v3, v3}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v4, v0, v5}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 645
    const-string v0, ""

    const/high16 v3, 0x41700000    # 15.0f

    const v4, -0xd0a07

    invoke-static {p0, v0, v3, v4, v1}, Lio/github/ybshayu/ns/ui/Ui;->shadowText(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v0

    iput-object v0, p0, Lio/github/ybshayu/ns/HomeActivity;->toast:Landroid/widget/TextView;

    .line 646
    const/high16 v1, 0x41500000    # 13.0f

    const v3, -0x14f7f5f1

    const v4, 0x28ffffff

    invoke-static {v1, v3, v4}, Lio/github/ybshayu/ns/ui/Ui;->glass(FII)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 647
    iget-object v0, p0, Lio/github/ybshayu/ns/HomeActivity;->toast:Landroid/widget/TextView;

    const/16 v1, 0x18

    const/16 v3, 0xb

    invoke-virtual {v0, v1, v3, v1, v3}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 648
    iget-object v0, p0, Lio/github/ybshayu/ns/HomeActivity;->toast:Landroid/widget/TextView;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setAlpha(F)V

    .line 649
    iget-object v0, p0, Lio/github/ybshayu/ns/HomeActivity;->toast:Landroid/widget/TextView;

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setVisibility(I)V

    .line 650
    iget-object v0, p0, Lio/github/ybshayu/ns/HomeActivity;->stage:Landroid/widget/FrameLayout;

    iget-object v1, p0, Lio/github/ybshayu/ns/HomeActivity;->toast:Landroid/widget/TextView;

    const/4 v2, -0x2

    const/4 v3, -0x2

    const/16 v4, 0x51

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/16 v8, 0xc8

    invoke-static/range {v2 .. v8}, Lio/github/ybshayu/ns/ui/Ui;->flpm(IIIIIII)Landroid/widget/FrameLayout$LayoutParams;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 653
    return-void
.end method

.method private static dateOnlyOf(Ljava/util/Calendar;)Ljava/lang/String;
    .locals 2

    .line 1190
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v1, 0x2

    invoke-virtual {p0, v1}, Ljava/util/Calendar;->get(I)I

    move-result v1

    add-int/lit8 v1, v1, 0x1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, "\u6708"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v1, 0x5

    invoke-virtual {p0, v1}, Ljava/util/Calendar;->get(I)I

    move-result p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p0, "\u65e5"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static decode(Ljava/lang/String;)Landroid/graphics/Bitmap;
    .locals 6

    .line 1287
    const/4 v0, 0x0

    if-eqz p0, :cond_3

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    if-nez v1, :cond_0

    goto :goto_1

    .line 1289
    :cond_0
    :try_start_0
    new-instance v1, Landroid/graphics/BitmapFactory$Options;

    invoke-direct {v1}, Landroid/graphics/BitmapFactory$Options;-><init>()V

    .line 1290
    const/4 v2, 0x1

    iput-boolean v2, v1, Landroid/graphics/BitmapFactory$Options;->inJustDecodeBounds:Z

    .line 1291
    invoke-static {p0, v1}, Landroid/graphics/BitmapFactory;->decodeFile(Ljava/lang/String;Landroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    .line 1292
    iget v3, v1, Landroid/graphics/BitmapFactory$Options;->outWidth:I

    if-gtz v3, :cond_1

    return-object v0

    .line 1293
    :cond_1
    nop

    .line 1294
    :goto_0
    iget v3, v1, Landroid/graphics/BitmapFactory$Options;->outWidth:I

    mul-int/lit8 v4, v2, 0x2

    div-int/2addr v3, v4

    const/16 v5, 0x780

    if-lt v3, v5, :cond_2

    move v2, v4

    goto :goto_0

    .line 1295
    :cond_2
    new-instance v1, Landroid/graphics/BitmapFactory$Options;

    invoke-direct {v1}, Landroid/graphics/BitmapFactory$Options;-><init>()V

    .line 1296
    iput v2, v1, Landroid/graphics/BitmapFactory$Options;->inSampleSize:I

    .line 1297
    invoke-static {p0, v1}, Landroid/graphics/BitmapFactory;->decodeFile(Ljava/lang/String;Landroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p0

    .line 1298
    :catchall_0
    move-exception p0

    .line 1299
    return-object v0

    .line 1287
    :cond_3
    :goto_1
    return-object v0
.end method

.method private effectiveNight()Z
    .locals 4

    .line 1236
    iget-object v0, p0, Lio/github/ybshayu/ns/HomeActivity;->prefs:Lio/github/ybshayu/ns/data/Prefs;

    invoke-virtual {v0}, Lio/github/ybshayu/ns/data/Prefs;->getWallpaperMode()I

    move-result v0

    .line 1237
    const/4 v1, 0x0

    const/4 v2, 0x1

    if-ne v0, v2, :cond_0

    return v1

    .line 1238
    :cond_0
    const/4 v3, 0x2

    if-ne v0, v3, :cond_1

    return v2

    .line 1239
    :cond_1
    iget-object v0, p0, Lio/github/ybshayu/ns/HomeActivity;->manualNight:Ljava/lang/Boolean;

    if-eqz v0, :cond_2

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    return v0

    .line 1240
    :cond_2
    iget-object v0, p0, Lio/github/ybshayu/ns/HomeActivity;->hub:Lio/github/ybshayu/ns/data/DataHub;

    iget-object v0, v0, Lio/github/ybshayu/ns/data/DataHub;->car:Lio/github/ybshayu/ns/data/DataHub$Car;

    iget v0, v0, Lio/github/ybshayu/ns/data/DataHub$Car;->lights:I

    if-gez v0, :cond_6

    iget-object v0, p0, Lio/github/ybshayu/ns/HomeActivity;->hub:Lio/github/ybshayu/ns/data/DataHub;

    iget-object v0, v0, Lio/github/ybshayu/ns/data/DataHub;->car:Lio/github/ybshayu/ns/data/DataHub$Car;

    iget-boolean v0, v0, Lio/github/ybshayu/ns/data/DataHub$Car;->illKnown:Z

    if-eqz v0, :cond_3

    goto :goto_0

    .line 1241
    :cond_3
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v0

    const/16 v3, 0xb

    invoke-virtual {v0, v3}, Ljava/util/Calendar;->get(I)I

    move-result v0

    .line 1242
    const/16 v3, 0x12

    if-ge v0, v3, :cond_4

    const/4 v3, 0x6

    if-ge v0, v3, :cond_5

    :cond_4
    const/4 v1, 0x1

    :cond_5
    return v1

    .line 1240
    :cond_6
    :goto_0
    invoke-static {}, Lio/github/ybshayu/ns/ThemeState;->isNight()Z

    move-result v0

    return v0
.end method

.method private launchApp(Lio/github/ybshayu/ns/data/Apps$App;)V
    .locals 1

    .line 1381
    iget-object v0, p1, Lio/github/ybshayu/ns/data/Apps$App;->pkg:Ljava/lang/String;

    iget-object p1, p1, Lio/github/ybshayu/ns/data/Apps$App;->name:Ljava/lang/String;

    invoke-direct {p0, v0, p1}, Lio/github/ybshayu/ns/HomeActivity;->launchPkg(Ljava/lang/String;Ljava/lang/String;)V

    .line 1382
    return-void
.end method

.method private launchPkg(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    .line 1367
    if-eqz p1, :cond_3

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 1371
    :cond_0
    invoke-virtual {p0}, Lio/github/ybshayu/ns/HomeActivity;->getPackageName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 1372
    const/4 p1, 0x3

    invoke-direct {p0, p1}, Lio/github/ybshayu/ns/HomeActivity;->showPage(I)V

    .line 1373
    return-void

    .line 1375
    :cond_1
    invoke-static {p0, p1}, Lio/github/ybshayu/ns/data/AppRepo;->launch(Landroid/content/Context;Ljava/lang/String;)Z

    move-result p1

    if-nez p1, :cond_2

    .line 1376
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "\u6253\u5f00 "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, " \u5931\u8d25"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lio/github/ybshayu/ns/HomeActivity;->toast(Ljava/lang/String;)V

    .line 1378
    :cond_2
    return-void

    .line 1368
    :cond_3
    :goto_0
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, " \u672a\u5b89\u88c5\uff08\u5f00\u53d1\u4e2d\uff09"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lio/github/ybshayu/ns/HomeActivity;->toast(Ljava/lang/String;)V

    .line 1369
    return-void
.end method

.method private static mb(J)Ljava/lang/String;
    .locals 3

    .line 150
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-wide/32 v1, 0x100000

    div-long/2addr p0, v1

    invoke-virtual {v0, p0, p1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string p0, "MB"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private onConnToggle(IZ)V
    .locals 4

    .line 1350
    iget-object v0, p0, Lio/github/ybshayu/ns/HomeActivity;->hub:Lio/github/ybshayu/ns/data/DataHub;

    if-eqz v0, :cond_9

    invoke-virtual {v0}, Lio/github/ybshayu/ns/data/DataHub;->connectivity()Lio/github/ybshayu/ns/data/ConnectivityProvider;

    move-result-object v0

    if-nez v0, :cond_0

    goto/16 :goto_5

    .line 1351
    :cond_0
    const/4 v0, 0x1

    if-nez p1, :cond_1

    const-string v1, "WiFi"

    goto :goto_0

    .line 1352
    :cond_1
    if-ne p1, v0, :cond_2

    const-string v1, "\u70ed\u70b9"

    goto :goto_0

    :cond_2
    const-string v1, "\u84dd\u7259"

    .line 1354
    :goto_0
    if-nez p1, :cond_3

    iget-object p1, p0, Lio/github/ybshayu/ns/HomeActivity;->hub:Lio/github/ybshayu/ns/data/DataHub;

    invoke-virtual {p1}, Lio/github/ybshayu/ns/data/DataHub;->connectivity()Lio/github/ybshayu/ns/data/ConnectivityProvider;

    move-result-object p1

    invoke-virtual {p1, p2}, Lio/github/ybshayu/ns/data/ConnectivityProvider;->setWifi(Z)Z

    move-result p1

    goto :goto_1

    .line 1355
    :cond_3
    if-ne p1, v0, :cond_4

    iget-object p1, p0, Lio/github/ybshayu/ns/HomeActivity;->hub:Lio/github/ybshayu/ns/data/DataHub;

    invoke-virtual {p1}, Lio/github/ybshayu/ns/data/DataHub;->connectivity()Lio/github/ybshayu/ns/data/ConnectivityProvider;

    move-result-object p1

    invoke-virtual {p1, p2}, Lio/github/ybshayu/ns/data/ConnectivityProvider;->setHotspot(Z)Z

    move-result p1

    goto :goto_1

    .line 1356
    :cond_4
    iget-object p1, p0, Lio/github/ybshayu/ns/HomeActivity;->hub:Lio/github/ybshayu/ns/data/DataHub;

    invoke-virtual {p1}, Lio/github/ybshayu/ns/data/DataHub;->connectivity()Lio/github/ybshayu/ns/data/ConnectivityProvider;

    move-result-object p1

    invoke-virtual {p1, p2}, Lio/github/ybshayu/ns/data/ConnectivityProvider;->setBluetooth(Z)Z

    move-result p1

    .line 1357
    :goto_1
    iget-object v0, p0, Lio/github/ybshayu/ns/HomeActivity;->hub:Lio/github/ybshayu/ns/data/DataHub;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\u7528\u6237\u5f00\u5173 "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, " \u2192 "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-eqz p2, :cond_5

    const-string v3, "\u5f00"

    goto :goto_2

    :cond_5
    const-string v3, "\u5173"

    :goto_2
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1358
    if-eqz p1, :cond_6

    const-string v3, ""

    goto :goto_3

    :cond_6
    const-string v3, "\uff08\u7cfb\u7edf\u62d2\u7edd\uff09"

    :goto_3
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 1357
    const-string v3, "CONN"

    invoke-virtual {v0, v3, v2}, Lio/github/ybshayu/ns/data/DataHub;->logPublic(Ljava/lang/String;Ljava/lang/String;)V

    .line 1359
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-eqz p1, :cond_8

    if-eqz p2, :cond_7

    const-string p1, " \u5df2\u6253\u5f00"

    goto :goto_4

    :cond_7
    const-string p1, " \u5df2\u5173\u95ed"

    goto :goto_4

    :cond_8
    const-string p1, " \u5207\u6362\u88ab\u7cfb\u7edf\u62d2\u7edd"

    :goto_4
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lio/github/ybshayu/ns/HomeActivity;->toast(Ljava/lang/String;)V

    .line 1360
    invoke-direct {p0}, Lio/github/ybshayu/ns/HomeActivity;->refresh()V

    .line 1361
    return-void

    .line 1350
    :cond_9
    :goto_5
    return-void
.end method

.method private openApp(Lio/github/ybshayu/ns/data/Apps$App;)V
    .locals 2

    .line 1386
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    iput-wide v0, p0, Lio/github/ybshayu/ns/HomeActivity;->lastUserJumpMs:J

    .line 1387
    invoke-direct {p0, p1}, Lio/github/ybshayu/ns/HomeActivity;->launchApp(Lio/github/ybshayu/ns/data/Apps$App;)V

    .line 1388
    return-void
.end method

.method private static pad(I)Ljava/lang/String;
    .locals 2

    .line 1200
    const/16 v0, 0xa

    if-ge p0, v0, :cond_0

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "0"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    goto :goto_0

    :cond_0
    invoke-static {p0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p0

    :goto_0
    return-object p0
.end method

.method private presetTopV()D
    .locals 7

    .line 910
    iget-object v0, p0, Lio/github/ybshayu/ns/HomeActivity;->wallpaper:Lio/github/ybshayu/ns/ui/WallpaperView;

    invoke-virtual {v0}, Lio/github/ybshayu/ns/ui/WallpaperView;->preset()I

    move-result v0

    const/4 v1, 0x1

    if-eq v0, v1, :cond_3

    const/4 v1, 0x2

    if-eq v0, v1, :cond_2

    const/4 v1, 0x3

    if-eq v0, v1, :cond_1

    const/4 v1, 0x4

    if-eq v0, v1, :cond_0

    .line 916
    const v0, 0xa1440

    goto :goto_0

    .line 914
    :cond_0
    const v0, 0xa0a18

    goto :goto_0

    .line 913
    :cond_1
    const v0, 0x5070f

    goto :goto_0

    .line 912
    :cond_2
    const v0, 0x2b2b3d

    goto :goto_0

    .line 911
    :cond_3
    const v0, 0x1b4f8a

    .line 918
    :goto_0
    const-wide v1, 0x3fcb367a0f9096bcL    # 0.2126

    shr-int/lit8 v3, v0, 0x10

    and-int/lit16 v3, v3, 0xff

    int-to-double v3, v3

    invoke-static {v3, v4}, Ljava/lang/Double;->isNaN(D)Z

    mul-double v3, v3, v1

    const-wide v1, 0x3fe6e2eb1c432ca5L    # 0.7152

    shr-int/lit8 v5, v0, 0x8

    and-int/lit16 v5, v5, 0xff

    int-to-double v5, v5

    invoke-static {v5, v6}, Ljava/lang/Double;->isNaN(D)Z

    mul-double v5, v5, v1

    add-double/2addr v3, v5

    const-wide v1, 0x3fb27bb2fec56d5dL    # 0.0722

    and-int/lit16 v0, v0, 0xff

    int-to-double v5, v0

    invoke-static {v5, v6}, Ljava/lang/Double;->isNaN(D)Z

    mul-double v5, v5, v1

    add-double/2addr v3, v5

    .line 921
    const-wide v0, 0x3feccccccccccccdL    # 0.9

    mul-double v3, v3, v0

    return-wide v3
.end method

.method private refresh()V
    .locals 10

    .line 1087
    iget-object v0, p0, Lio/github/ybshayu/ns/HomeActivity;->home:Lio/github/ybshayu/ns/ui/home/HomeScreen;

    if-nez v0, :cond_0

    return-void

    .line 1088
    :cond_0
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    .line 1089
    iget-object v2, p0, Lio/github/ybshayu/ns/HomeActivity;->home:Lio/github/ybshayu/ns/ui/home/HomeScreen;

    iget-object v3, p0, Lio/github/ybshayu/ns/HomeActivity;->hub:Lio/github/ybshayu/ns/data/DataHub;

    invoke-virtual {v2, v3}, Lio/github/ybshayu/ns/ui/home/HomeScreen;->updateNav(Lio/github/ybshayu/ns/data/DataHub;)V

    .line 1090
    iget-object v2, p0, Lio/github/ybshayu/ns/HomeActivity;->home:Lio/github/ybshayu/ns/ui/home/HomeScreen;

    iget-object v3, p0, Lio/github/ybshayu/ns/HomeActivity;->hub:Lio/github/ybshayu/ns/data/DataHub;

    invoke-virtual {v2, v3}, Lio/github/ybshayu/ns/ui/home/HomeScreen;->updateCar(Lio/github/ybshayu/ns/data/DataHub;)V

    .line 1091
    iget-object v2, p0, Lio/github/ybshayu/ns/HomeActivity;->home:Lio/github/ybshayu/ns/ui/home/HomeScreen;

    iget-object v3, p0, Lio/github/ybshayu/ns/HomeActivity;->hub:Lio/github/ybshayu/ns/data/DataHub;

    invoke-virtual {v2, v3}, Lio/github/ybshayu/ns/ui/home/HomeScreen;->updateWeather(Lio/github/ybshayu/ns/data/DataHub;)V

    .line 1092
    iget-object v2, p0, Lio/github/ybshayu/ns/HomeActivity;->home:Lio/github/ybshayu/ns/ui/home/HomeScreen;

    iget-object v3, p0, Lio/github/ybshayu/ns/HomeActivity;->hub:Lio/github/ybshayu/ns/data/DataHub;

    invoke-virtual {v2, v3}, Lio/github/ybshayu/ns/ui/home/HomeScreen;->updateCapsule(Lio/github/ybshayu/ns/data/DataHub;)V

    .line 1093
    iget-object v2, p0, Lio/github/ybshayu/ns/HomeActivity;->home:Lio/github/ybshayu/ns/ui/home/HomeScreen;

    iget-object v3, p0, Lio/github/ybshayu/ns/HomeActivity;->hub:Lio/github/ybshayu/ns/data/DataHub;

    invoke-virtual {v2, v3}, Lio/github/ybshayu/ns/ui/home/HomeScreen;->updateLocation(Lio/github/ybshayu/ns/data/DataHub;)V

    .line 1094
    iget-object v2, p0, Lio/github/ybshayu/ns/HomeActivity;->home:Lio/github/ybshayu/ns/ui/home/HomeScreen;

    iget-object v3, p0, Lio/github/ybshayu/ns/HomeActivity;->hub:Lio/github/ybshayu/ns/data/DataHub;

    invoke-virtual {v2, v3}, Lio/github/ybshayu/ns/ui/home/HomeScreen;->updateMusic(Lio/github/ybshayu/ns/data/DataHub;)V

    .line 1095
    invoke-direct {p0}, Lio/github/ybshayu/ns/HomeActivity;->updateDock()V

    .line 1096
    invoke-direct {p0}, Lio/github/ybshayu/ns/HomeActivity;->applyNavDim()V

    .line 1098
    iget-object v2, p0, Lio/github/ybshayu/ns/HomeActivity;->pages:[Lio/github/ybshayu/ns/ui/page/Page;

    const/4 v3, 0x3

    aget-object v4, v2, v3

    if-eqz v4, :cond_1

    aget-object v2, v2, v3

    invoke-virtual {v2}, Lio/github/ybshayu/ns/ui/page/Page;->getVisibility()I

    move-result v2

    if-nez v2, :cond_1

    .line 1099
    iget-object v2, p0, Lio/github/ybshayu/ns/HomeActivity;->pages:[Lio/github/ybshayu/ns/ui/page/Page;

    aget-object v2, v2, v3

    check-cast v2, Lio/github/ybshayu/ns/ui/page/SettingsPage;

    invoke-direct {p0}, Lio/github/ybshayu/ns/HomeActivity;->weatherStateText()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Lio/github/ybshayu/ns/ui/page/SettingsPage;->setWeatherState(Ljava/lang/String;)V

    .line 1103
    :cond_1
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v2

    sub-long/2addr v2, v0

    .line 1104
    iget-wide v0, p0, Lio/github/ybshayu/ns/HomeActivity;->perfCount:J

    const-wide/16 v4, 0x1

    add-long/2addr v0, v4

    iput-wide v0, p0, Lio/github/ybshayu/ns/HomeActivity;->perfCount:J

    .line 1105
    iget-wide v0, p0, Lio/github/ybshayu/ns/HomeActivity;->perfSum:J

    add-long/2addr v0, v2

    iput-wide v0, p0, Lio/github/ybshayu/ns/HomeActivity;->perfSum:J

    .line 1106
    iget-wide v0, p0, Lio/github/ybshayu/ns/HomeActivity;->perfMax:J

    cmp-long v4, v2, v0

    if-lez v4, :cond_2

    iput-wide v2, p0, Lio/github/ybshayu/ns/HomeActivity;->perfMax:J

    .line 1107
    :cond_2
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    .line 1108
    iget-wide v2, p0, Lio/github/ybshayu/ns/HomeActivity;->perfLastLog:J

    const-wide/16 v4, 0x0

    cmp-long v6, v2, v4

    if-nez v6, :cond_3

    iput-wide v0, p0, Lio/github/ybshayu/ns/HomeActivity;->perfLastLog:J

    .line 1109
    :cond_3
    iget-wide v2, p0, Lio/github/ybshayu/ns/HomeActivity;->perfLastLog:J

    sub-long v2, v0, v2

    const-wide/32 v6, 0xea60

    cmp-long v8, v2, v6

    if-ltz v8, :cond_5

    .line 1110
    iget-object v2, p0, Lio/github/ybshayu/ns/HomeActivity;->hub:Lio/github/ybshayu/ns/data/DataHub;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "refresh "

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v6, p0, Lio/github/ybshayu/ns/HomeActivity;->perfCount:J

    invoke-virtual {v3, v6, v7}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v6, " \u6b21 \u00b7 \u5e73\u5747 "

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1111
    iget-wide v6, p0, Lio/github/ybshayu/ns/HomeActivity;->perfCount:J

    cmp-long v8, v6, v4

    if-lez v8, :cond_4

    iget-wide v8, p0, Lio/github/ybshayu/ns/HomeActivity;->perfSum:J

    div-long/2addr v8, v6

    goto :goto_0

    :cond_4
    move-wide v8, v4

    :goto_0
    invoke-virtual {v3, v8, v9}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v6, "ms \u00b7 \u6700\u5927 "

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v6, p0, Lio/github/ybshayu/ns/HomeActivity;->perfMax:J

    invoke-virtual {v3, v6, v7}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v6, "ms"

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 1110
    const-string v6, "PERF"

    invoke-virtual {v2, v6, v3}, Lio/github/ybshayu/ns/data/DataHub;->logPublic(Ljava/lang/String;Ljava/lang/String;)V

    .line 1112
    iput-wide v0, p0, Lio/github/ybshayu/ns/HomeActivity;->perfLastLog:J

    .line 1113
    iput-wide v4, p0, Lio/github/ybshayu/ns/HomeActivity;->perfCount:J

    .line 1114
    iput-wide v4, p0, Lio/github/ybshayu/ns/HomeActivity;->perfSum:J

    .line 1115
    iput-wide v4, p0, Lio/github/ybshayu/ns/HomeActivity;->perfMax:J

    .line 1117
    :cond_5
    return-void
.end method

.method private refreshWeather(Z)V
    .locals 1

    .line 1163
    iget-object v0, p0, Lio/github/ybshayu/ns/HomeActivity;->hub:Lio/github/ybshayu/ns/data/DataHub;

    invoke-virtual {v0}, Lio/github/ybshayu/ns/data/DataHub;->weather()Lio/github/ybshayu/ns/data/WeatherProvider;

    move-result-object v0

    if-nez v0, :cond_0

    return-void

    .line 1164
    :cond_0
    iget-object v0, p0, Lio/github/ybshayu/ns/HomeActivity;->hub:Lio/github/ybshayu/ns/data/DataHub;

    invoke-virtual {v0}, Lio/github/ybshayu/ns/data/DataHub;->weather()Lio/github/ybshayu/ns/data/WeatherProvider;

    move-result-object v0

    if-eqz p1, :cond_1

    new-instance p1, Lio/github/ybshayu/ns/HomeActivity$29;

    invoke-direct {p1, p0}, Lio/github/ybshayu/ns/HomeActivity$29;-><init>(Lio/github/ybshayu/ns/HomeActivity;)V

    goto :goto_0

    .line 1169
    :cond_1
    const/4 p1, 0x0

    .line 1164
    :goto_0
    invoke-virtual {v0, p1}, Lio/github/ybshayu/ns/data/WeatherProvider;->refreshNow(Lio/github/ybshayu/ns/data/WeatherProvider$Done;)V

    .line 1170
    return-void
.end method

.method private requestRefresh()V
    .locals 4

    .line 1015
    iget-boolean v0, p0, Lio/github/ybshayu/ns/HomeActivity;->refreshPending:Z

    if-eqz v0, :cond_0

    return-void

    .line 1016
    :cond_0
    const/4 v0, 0x1

    iput-boolean v0, p0, Lio/github/ybshayu/ns/HomeActivity;->refreshPending:Z

    .line 1017
    iget-object v0, p0, Lio/github/ybshayu/ns/HomeActivity;->main:Landroid/os/Handler;

    iget-object v1, p0, Lio/github/ybshayu/ns/HomeActivity;->refreshTask:Ljava/lang/Runnable;

    const-wide/16 v2, 0x50

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 1018
    return-void
.end method

.method private sampleMemory()V
    .locals 14

    .line 124
    const-string v0, "/"

    const-string v1, "MEM"

    :try_start_0
    invoke-static {}, Ljava/lang/Runtime;->getRuntime()Ljava/lang/Runtime;

    move-result-object v2

    .line 125
    invoke-virtual {v2}, Ljava/lang/Runtime;->maxMemory()J

    move-result-wide v3

    .line 126
    invoke-virtual {v2}, Ljava/lang/Runtime;->totalMemory()J

    move-result-wide v5

    invoke-virtual {v2}, Ljava/lang/Runtime;->freeMemory()J

    move-result-wide v7

    sub-long/2addr v5, v7

    .line 127
    invoke-static {}, Landroid/os/Debug;->getNativeHeapAllocatedSize()J

    move-result-wide v7

    .line 128
    nop

    .line 129
    nop

    .line 130
    nop

    .line 131
    const-string v2, "activity"

    .line 132
    invoke-virtual {p0, v2}, Lio/github/ybshayu/ns/HomeActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/app/ActivityManager;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 133
    const-string v9, ""

    const-string v10, "?"

    if-eqz v2, :cond_1

    .line 134
    :try_start_1
    new-instance v10, Landroid/app/ActivityManager$MemoryInfo;

    invoke-direct {v10}, Landroid/app/ActivityManager$MemoryInfo;-><init>()V

    .line 135
    invoke-virtual {v2, v10}, Landroid/app/ActivityManager;->getMemoryInfo(Landroid/app/ActivityManager$MemoryInfo;)V

    .line 136
    iget-wide v11, v10, Landroid/app/ActivityManager$MemoryInfo;->availMem:J

    invoke-static {v11, v12}, Lio/github/ybshayu/ns/HomeActivity;->mb(J)Ljava/lang/String;

    move-result-object v2

    .line 137
    iget-wide v11, v10, Landroid/app/ActivityManager$MemoryInfo;->totalMem:J

    invoke-static {v11, v12}, Lio/github/ybshayu/ns/HomeActivity;->mb(J)Ljava/lang/String;

    move-result-object v11

    .line 138
    iget-boolean v10, v10, Landroid/app/ActivityManager$MemoryInfo;->lowMemory:Z

    if-eqz v10, :cond_0

    const-string v9, " \u2605\u4f4e\u5185\u5b58"

    :cond_0
    move-object v10, v2

    goto :goto_0

    .line 133
    :cond_1
    move-object v11, v10

    .line 140
    :goto_0
    invoke-static {p0}, Lio/github/ybshayu/ns/diag/FlightLog;->get(Landroid/content/Context;)Lio/github/ybshayu/ns/diag/FlightLog;

    move-result-object v2

    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    const-string v13, "java "

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 141
    invoke-static {v5, v6}, Lio/github/ybshayu/ns/HomeActivity;->mb(J)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v12, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v3, v4}, Lio/github/ybshayu/ns/HomeActivity;->mb(J)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v12, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, " \u00b7 native "

    invoke-virtual {v12, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 142
    invoke-static {v7, v8}, Lio/github/ybshayu/ns/HomeActivity;->mb(J)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v12, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, " \u00b7 \u7cfb\u7edf\u53ef\u7528 "

    invoke-virtual {v12, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 140
    invoke-virtual {v2, v1, v0}, Lio/github/ybshayu/ns/diag/FlightLog;->log(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 146
    goto :goto_1

    .line 144
    :catchall_0
    move-exception v0

    .line 145
    invoke-static {p0}, Lio/github/ybshayu/ns/diag/FlightLog;->get(Landroid/content/Context;)Lio/github/ybshayu/ns/diag/FlightLog;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "\u91c7\u6837\u5931\u8d25 "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v1, v0}, Lio/github/ybshayu/ns/diag/FlightLog;->log(Ljava/lang/String;Ljava/lang/String;)V

    .line 147
    :goto_1
    return-void
.end method

.method private showPage(I)V
    .locals 5

    .line 824
    iput p1, p0, Lio/github/ybshayu/ns/HomeActivity;->current:I

    .line 825
    const/4 v0, 0x0

    const/4 v1, 0x0

    :goto_0
    iget-object v2, p0, Lio/github/ybshayu/ns/HomeActivity;->pages:[Lio/github/ybshayu/ns/ui/page/Page;

    array-length v3, v2

    const/16 v4, 0x8

    if-ge v1, v3, :cond_1

    .line 826
    aget-object v2, v2, v1

    if-ne v1, p1, :cond_0

    const/4 v4, 0x0

    :cond_0
    invoke-virtual {v2, v4}, Lio/github/ybshayu/ns/ui/page/Page;->setVisibility(I)V

    .line 825
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 828
    :cond_1
    iget-object v1, p0, Lio/github/ybshayu/ns/HomeActivity;->home:Lio/github/ybshayu/ns/ui/home/HomeScreen;

    if-gez p1, :cond_2

    const/4 v4, 0x0

    :cond_2
    invoke-virtual {v1, v4}, Lio/github/ybshayu/ns/ui/home/HomeScreen;->setVisibility(I)V

    .line 829
    invoke-direct {p0}, Lio/github/ybshayu/ns/HomeActivity;->updateDockVisibility()V

    .line 831
    invoke-direct {p0}, Lio/github/ybshayu/ns/HomeActivity;->updateTopbarTheme()V

    .line 833
    if-eqz p1, :cond_3

    iget-object v1, p0, Lio/github/ybshayu/ns/HomeActivity;->pages:[Lio/github/ybshayu/ns/ui/page/Page;

    aget-object v2, v1, v0

    instance-of v2, v2, Lio/github/ybshayu/ns/ui/page/AppsPage;

    if-eqz v2, :cond_3

    .line 834
    aget-object v1, v1, v0

    check-cast v1, Lio/github/ybshayu/ns/ui/page/AppsPage;

    invoke-virtual {v1}, Lio/github/ybshayu/ns/ui/page/AppsPage;->dismissUninstallOverlay()V

    .line 836
    iget-object v1, p0, Lio/github/ybshayu/ns/HomeActivity;->pages:[Lio/github/ybshayu/ns/ui/page/Page;

    aget-object v0, v1, v0

    check-cast v0, Lio/github/ybshayu/ns/ui/page/AppsPage;

    invoke-virtual {v0}, Lio/github/ybshayu/ns/ui/page/AppsPage;->exitArrange()V

    .line 839
    :cond_3
    const/4 v0, 0x1

    if-eq p1, v0, :cond_4

    iget-object v1, p0, Lio/github/ybshayu/ns/HomeActivity;->pages:[Lio/github/ybshayu/ns/ui/page/Page;

    aget-object v2, v1, v0

    instance-of v2, v2, Lio/github/ybshayu/ns/ui/page/WallpaperPage;

    if-eqz v2, :cond_4

    .line 840
    aget-object v0, v1, v0

    check-cast v0, Lio/github/ybshayu/ns/ui/page/WallpaperPage;

    invoke-virtual {v0}, Lio/github/ybshayu/ns/ui/page/WallpaperPage;->dismissOverlays()V

    .line 843
    :cond_4
    const/4 v0, 0x3

    if-eq p1, v0, :cond_5

    iget-object v1, p0, Lio/github/ybshayu/ns/HomeActivity;->pages:[Lio/github/ybshayu/ns/ui/page/Page;

    aget-object v2, v1, v0

    instance-of v2, v2, Lio/github/ybshayu/ns/ui/page/SettingsPage;

    if-eqz v2, :cond_5

    .line 844
    aget-object v0, v1, v0

    check-cast v0, Lio/github/ybshayu/ns/ui/page/SettingsPage;

    invoke-virtual {v0}, Lio/github/ybshayu/ns/ui/page/SettingsPage;->dismissOverlays()V

    .line 846
    :cond_5
    if-ltz p1, :cond_6

    iget-object p1, p0, Lio/github/ybshayu/ns/HomeActivity;->toast:Landroid/widget/TextView;

    if-eqz p1, :cond_6

    invoke-virtual {p1}, Landroid/widget/TextView;->bringToFront()V

    .line 847
    :cond_6
    invoke-direct {p0}, Lio/github/ybshayu/ns/HomeActivity;->refresh()V

    .line 848
    return-void
.end method

.method private showToast(Ljava/lang/String;Z)V
    .locals 7

    .line 1582
    iget-object v0, p0, Lio/github/ybshayu/ns/HomeActivity;->toast:Landroid/widget/TextView;

    if-eqz v0, :cond_b

    if-nez p1, :cond_0

    goto/16 :goto_8

    .line 1583
    :cond_0
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1584
    iget-object p1, p0, Lio/github/ybshayu/ns/HomeActivity;->toast:Landroid/widget/TextView;

    if-eqz p2, :cond_1

    const/high16 v0, 0x41f00000    # 30.0f

    goto :goto_0

    :cond_1
    const/high16 v0, 0x41880000    # 17.0f

    :goto_0
    const/4 v1, 0x0

    invoke-virtual {p1, v1, v0}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 1585
    iget-object p1, p0, Lio/github/ybshayu/ns/HomeActivity;->toast:Landroid/widget/TextView;

    const/16 v0, 0x2c

    const/16 v2, 0x18

    if-eqz p2, :cond_2

    const/16 v3, 0x2c

    goto :goto_1

    :cond_2
    const/16 v3, 0x18

    :goto_1
    const/16 v4, 0x14

    const/16 v5, 0xb

    if-eqz p2, :cond_3

    const/16 v6, 0x14

    goto :goto_2

    :cond_3
    const/16 v6, 0xb

    :goto_2
    if-eqz p2, :cond_4

    goto :goto_3

    :cond_4
    const/16 v0, 0x18

    :goto_3
    if-eqz p2, :cond_5

    goto :goto_4

    :cond_5
    const/16 v4, 0xb

    :goto_4
    invoke-virtual {p1, v3, v6, v0, v4}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 1586
    iget-object p1, p0, Lio/github/ybshayu/ns/HomeActivity;->toast:Landroid/widget/TextView;

    invoke-virtual {p1}, Landroid/widget/TextView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p1

    check-cast p1, Landroid/widget/FrameLayout$LayoutParams;

    .line 1587
    if-eqz p1, :cond_8

    .line 1588
    if-eqz p2, :cond_6

    const/16 v0, 0x11

    goto :goto_5

    .line 1589
    :cond_6
    const/16 v0, 0x51

    :goto_5
    iput v0, p1, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    .line 1590
    if-eqz p2, :cond_7

    const/4 v0, 0x0

    goto :goto_6

    :cond_7
    const/16 v0, 0xc8

    :goto_6
    iput v0, p1, Landroid/widget/FrameLayout$LayoutParams;->bottomMargin:I

    .line 1591
    iget-object v0, p0, Lio/github/ybshayu/ns/HomeActivity;->toast:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 1593
    :cond_8
    iget-object p1, p0, Lio/github/ybshayu/ns/HomeActivity;->toast:Landroid/widget/TextView;

    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 1594
    iget-object p1, p0, Lio/github/ybshayu/ns/HomeActivity;->toast:Landroid/widget/TextView;

    invoke-virtual {p1}, Landroid/widget/TextView;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/ViewPropertyAnimator;->cancel()V

    .line 1595
    iget-object p1, p0, Lio/github/ybshayu/ns/HomeActivity;->toast:Landroid/widget/TextView;

    invoke-virtual {p1}, Landroid/widget/TextView;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    const/high16 v0, 0x3f800000    # 1.0f

    invoke-virtual {p1, v0}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    const-wide/16 v0, 0xa0

    invoke-virtual {p1, v0, v1}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/ViewPropertyAnimator;->start()V

    .line 1596
    iget-object p1, p0, Lio/github/ybshayu/ns/HomeActivity;->toastHide:Ljava/lang/Runnable;

    if-eqz p1, :cond_9

    iget-object v0, p0, Lio/github/ybshayu/ns/HomeActivity;->main:Landroid/os/Handler;

    invoke-virtual {v0, p1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 1597
    :cond_9
    new-instance p1, Lio/github/ybshayu/ns/HomeActivity$30;

    invoke-direct {p1, p0}, Lio/github/ybshayu/ns/HomeActivity$30;-><init>(Lio/github/ybshayu/ns/HomeActivity;)V

    iput-object p1, p0, Lio/github/ybshayu/ns/HomeActivity;->toastHide:Ljava/lang/Runnable;

    .line 1607
    iget-object v0, p0, Lio/github/ybshayu/ns/HomeActivity;->main:Landroid/os/Handler;

    if-eqz p2, :cond_a

    const-wide/16 v1, 0x960

    goto :goto_7

    :cond_a
    const-wide/16 v1, 0x5dc

    :goto_7
    invoke-virtual {v0, p1, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 1608
    return-void

    .line 1582
    :cond_b
    :goto_8
    return-void
.end method

.method private startAmapRoute(Z)V
    .locals 7

    .line 1032
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    .line 1033
    iget-wide v2, p0, Lio/github/ybshayu/ns/HomeActivity;->lastRoutePressMs:J

    sub-long v2, v0, v2

    const-wide/16 v4, 0x5dc

    cmp-long v6, v2, v4

    if-gez v6, :cond_0

    return-void

    .line 1034
    :cond_0
    iput-wide v0, p0, Lio/github/ybshayu/ns/HomeActivity;->lastRoutePressMs:J

    .line 1035
    iget v0, p0, Lio/github/ybshayu/ns/HomeActivity;->routeToken:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lio/github/ybshayu/ns/HomeActivity;->routeToken:I

    .line 1036
    iget-object v1, p0, Lio/github/ybshayu/ns/HomeActivity;->hub:Lio/github/ybshayu/ns/data/DataHub;

    iget-object v1, v1, Lio/github/ybshayu/ns/data/DataHub;->guide:Lio/github/ybshayu/ns/data/DataHub$Guide;

    iget-wide v1, v1, Lio/github/ybshayu/ns/data/DataHub$Guide;->updatedMs:J

    .line 1037
    if-eqz p1, :cond_1

    const-string v3, "\u6b63\u5728\u5bfc\u822a\u56de\u5bb6"

    goto :goto_0

    :cond_1
    const-string v3, "\u6b63\u5728\u5bfc\u822a\u53bb\u516c\u53f8"

    :goto_0
    invoke-virtual {p0, v3}, Lio/github/ybshayu/ns/HomeActivity;->toast(Ljava/lang/String;)V

    .line 1038
    iget-object v3, p0, Lio/github/ybshayu/ns/HomeActivity;->hub:Lio/github/ybshayu/ns/data/DataHub;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    if-eqz p1, :cond_2

    const-string v5, "\u56de\u5bb6"

    goto :goto_1

    :cond_2
    const-string v5, "\u516c\u53f8"

    :goto_1
    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, " \u2192 \u62c9\u8d77\u9ad8\u5fb7\u8f66\u673a\u7248 + 900ms \u540e\u53d1 10045/10040"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    const-string v5, "NAV"

    invoke-virtual {v3, v5, v4}, Lio/github/ybshayu/ns/data/DataHub;->logPublic(Ljava/lang/String;Ljava/lang/String;)V

    .line 1040
    sget-object v3, Lio/github/ybshayu/ns/data/Apps;->ALL:[Lio/github/ybshayu/ns/data/Apps$App;

    const/4 v4, 0x0

    aget-object v3, v3, v4

    invoke-direct {p0, v3}, Lio/github/ybshayu/ns/HomeActivity;->openApp(Lio/github/ybshayu/ns/data/Apps$App;)V

    .line 1041
    iget-object v3, p0, Lio/github/ybshayu/ns/HomeActivity;->main:Landroid/os/Handler;

    new-instance v4, Lio/github/ybshayu/ns/HomeActivity$27;

    invoke-direct {v4, p0, v0, p1}, Lio/github/ybshayu/ns/HomeActivity$27;-><init>(Lio/github/ybshayu/ns/HomeActivity;IZ)V

    const-wide/16 v5, 0x384

    invoke-virtual {v3, v4, v5, v6}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 1048
    iget-object p1, p0, Lio/github/ybshayu/ns/HomeActivity;->main:Landroid/os/Handler;

    new-instance v3, Lio/github/ybshayu/ns/HomeActivity$28;

    invoke-direct {v3, p0, v0, v1, v2}, Lio/github/ybshayu/ns/HomeActivity$28;-><init>(Lio/github/ybshayu/ns/HomeActivity;IJ)V

    const-wide/16 v0, 0x61a8

    invoke-virtual {p1, v3, v0, v1}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 1058
    return-void
.end method

.method private toggleDayNight()V
    .locals 3

    .line 1219
    invoke-direct {p0}, Lio/github/ybshayu/ns/HomeActivity;->effectiveNight()Z

    move-result v0

    .line 1220
    xor-int/lit8 v0, v0, 0x1

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    iput-object v1, p0, Lio/github/ybshayu/ns/HomeActivity;->manualNight:Ljava/lang/Boolean;

    .line 1221
    iget-object v1, p0, Lio/github/ybshayu/ns/HomeActivity;->prefs:Lio/github/ybshayu/ns/data/Prefs;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Lio/github/ybshayu/ns/data/Prefs;->setWallpaperMode(I)V

    .line 1222
    invoke-static {v0}, Lio/github/ybshayu/ns/ThemeState;->setNight(Z)V

    .line 1223
    iget-object v1, p0, Lio/github/ybshayu/ns/HomeActivity;->statusBar:Lio/github/ybshayu/ns/ui/home/StatusBar;

    invoke-virtual {v1}, Lio/github/ybshayu/ns/ui/home/StatusBar;->pulseDayNight()V

    .line 1224
    if-eqz v0, :cond_0

    const-string v0, "\u5df2\u5207\u6362\uff1a\u591c\u95f4\u6a21\u5f0f"

    goto :goto_0

    :cond_0
    const-string v0, "\u5df2\u5207\u6362\uff1a\u65e5\u95f4\u6a21\u5f0f"

    :goto_0
    invoke-virtual {p0, v0}, Lio/github/ybshayu/ns/HomeActivity;->toast(Ljava/lang/String;)V

    .line 1225
    return-void
.end method

.method private topBandV(Landroid/graphics/Bitmap;)D
    .locals 19

    .line 879
    move-object/from16 v0, p1

    if-eqz v0, :cond_5

    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v3

    if-lez v3, :cond_5

    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v3

    if-gtz v3, :cond_0

    goto/16 :goto_2

    .line 880
    :cond_0
    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v3

    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v4

    .line 881
    int-to-float v4, v4

    const/high16 v5, 0x42900000    # 72.0f

    mul-float v4, v4, v5

    const/high16 v5, 0x44340000    # 720.0f

    div-float/2addr v4, v5

    float-to-int v4, v4

    const/4 v5, 0x1

    invoke-static {v5, v4}, Ljava/lang/Math;->max(II)I

    move-result v4

    .line 882
    div-int/lit8 v6, v3, 0x40

    invoke-static {v5, v6}, Ljava/lang/Math;->max(II)I

    move-result v6

    div-int/lit8 v7, v4, 0x8

    invoke-static {v5, v7}, Ljava/lang/Math;->max(II)I

    move-result v7

    .line 883
    const/16 v8, 0x320

    new-array v9, v8, [D

    .line 884
    nop

    .line 885
    const/4 v11, 0x0

    const/4 v12, 0x0

    :goto_0
    if-ge v11, v4, :cond_2

    if-ge v12, v8, :cond_2

    .line 886
    const/4 v13, 0x0

    :goto_1
    if-ge v13, v3, :cond_1

    if-ge v12, v8, :cond_1

    .line 887
    invoke-virtual {v0, v13, v11}, Landroid/graphics/Bitmap;->getPixel(II)I

    move-result v14

    .line 890
    add-int/lit8 v15, v12, 0x1

    const-wide v16, 0x3fcb367a0f9096bcL    # 0.2126

    shr-int/lit8 v8, v14, 0x10

    and-int/lit16 v8, v8, 0xff

    int-to-double v1, v8

    invoke-static {v1, v2}, Ljava/lang/Double;->isNaN(D)Z

    mul-double v1, v1, v16

    const-wide v16, 0x3fe6e2eb1c432ca5L    # 0.7152

    shr-int/lit8 v8, v14, 0x8

    and-int/lit16 v8, v8, 0xff

    move/from16 v18, v11

    int-to-double v10, v8

    invoke-static {v10, v11}, Ljava/lang/Double;->isNaN(D)Z

    mul-double v10, v10, v16

    add-double/2addr v1, v10

    const-wide v10, 0x3fb27bb2fec56d5dL    # 0.0722

    and-int/lit16 v8, v14, 0xff

    move/from16 v16, v6

    int-to-double v5, v8

    invoke-static {v5, v6}, Ljava/lang/Double;->isNaN(D)Z

    mul-double v5, v5, v10

    add-double/2addr v1, v5

    aput-wide v1, v9, v12

    .line 886
    add-int v13, v13, v16

    move v12, v15

    move/from16 v6, v16

    move/from16 v11, v18

    const/4 v5, 0x1

    const/16 v8, 0x320

    goto :goto_1

    :cond_1
    move/from16 v16, v6

    move/from16 v18, v11

    .line 885
    add-int v11, v18, v7

    move/from16 v6, v16

    const/4 v5, 0x1

    const/16 v8, 0x320

    goto :goto_0

    .line 895
    :cond_2
    if-nez v12, :cond_3

    const-wide/16 v0, 0x0

    return-wide v0

    .line 896
    :cond_3
    const/4 v0, 0x0

    invoke-static {v9, v0, v12}, Ljava/util/Arrays;->sort([DII)V

    .line 897
    int-to-double v0, v12

    const-wide v2, 0x3fee666666666666L    # 0.95

    invoke-static {v0, v1}, Ljava/lang/Double;->isNaN(D)Z

    mul-double v0, v0, v2

    double-to-int v0, v0

    .line 898
    if-lt v0, v12, :cond_4

    const/4 v0, 0x1

    add-int/lit8 v0, v12, -0x1

    .line 899
    :cond_4
    aget-wide v0, v9, v0

    return-wide v0

    .line 879
    :cond_5
    :goto_2
    const-wide/16 v0, 0x0

    return-wide v0
.end method

.method private updateClock()V
    .locals 5

    .line 1173
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v0

    .line 1174
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const/16 v2, 0xb

    invoke-virtual {v0, v2}, Ljava/util/Calendar;->get(I)I

    move-result v2

    invoke-static {v2}, Lio/github/ybshayu/ns/HomeActivity;->pad(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ":"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v2, 0xc

    invoke-virtual {v0, v2}, Ljava/util/Calendar;->get(I)I

    move-result v2

    invoke-static {v2}, Lio/github/ybshayu/ns/HomeActivity;->pad(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 1175
    iget-object v2, p0, Lio/github/ybshayu/ns/HomeActivity;->home:Lio/github/ybshayu/ns/ui/home/HomeScreen;

    invoke-static {v0}, Lio/github/ybshayu/ns/HomeActivity;->dateOnlyOf(Ljava/util/Calendar;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v0}, Lio/github/ybshayu/ns/HomeActivity;->weekOf(Ljava/util/Calendar;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v1, v3, v0}, Lio/github/ybshayu/ns/ui/home/HomeScreen;->updateClock(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 1176
    iget-object v0, p0, Lio/github/ybshayu/ns/HomeActivity;->pages:[Lio/github/ybshayu/ns/ui/page/Page;

    array-length v2, v0

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v2, :cond_1

    aget-object v4, v0, v3

    .line 1177
    if-eqz v4, :cond_0

    invoke-virtual {v4, v1}, Lio/github/ybshayu/ns/ui/page/Page;->setClock(Ljava/lang/String;)V

    .line 1176
    :cond_0
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 1179
    :cond_1
    return-void
.end method

.method private updateDock()V
    .locals 7

    .line 1137
    iget-object v0, p0, Lio/github/ybshayu/ns/HomeActivity;->dock:Lio/github/ybshayu/ns/ui/home/DockBar;

    if-nez v0, :cond_0

    return-void

    .line 1138
    :cond_0
    iget-object v0, p0, Lio/github/ybshayu/ns/HomeActivity;->hub:Lio/github/ybshayu/ns/data/DataHub;

    iget-object v0, v0, Lio/github/ybshayu/ns/data/DataHub;->now:Lio/github/ybshayu/ns/data/DataHub$Music;

    .line 1141
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 1142
    iget-object v2, v0, Lio/github/ybshayu/ns/data/DataHub$Music;->artist:Ljava/lang/String;

    if-eqz v2, :cond_1

    iget-object v2, v0, Lio/github/ybshayu/ns/data/DataHub$Music;->artist:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v2

    if-lez v2, :cond_1

    iget-object v2, v0, Lio/github/ybshayu/ns/data/DataHub$Music;->artist:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1143
    :cond_1
    iget-object v2, v0, Lio/github/ybshayu/ns/data/DataHub$Music;->album:Ljava/lang/String;

    if-eqz v2, :cond_3

    iget-object v2, v0, Lio/github/ybshayu/ns/data/DataHub$Music;->album:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v2

    if-lez v2, :cond_3

    .line 1144
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->length()I

    move-result v2

    if-lez v2, :cond_2

    const-string v2, " \u00b7 "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1145
    :cond_2
    iget-object v2, v0, Lio/github/ybshayu/ns/data/DataHub$Music;->album:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1147
    :cond_3
    iget-object v2, p0, Lio/github/ybshayu/ns/HomeActivity;->dock:Lio/github/ybshayu/ns/ui/home/DockBar;

    iget-object v3, v0, Lio/github/ybshayu/ns/data/DataHub$Music;->title:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    iget-boolean v4, v0, Lio/github/ybshayu/ns/data/DataHub$Music;->playing:Z

    invoke-virtual {v2, v3, v1, v4}, Lio/github/ybshayu/ns/ui/home/DockBar;->setMusic(Ljava/lang/String;Ljava/lang/String;Z)V

    .line 1148
    iget-object v1, p0, Lio/github/ybshayu/ns/HomeActivity;->dock:Lio/github/ybshayu/ns/ui/home/DockBar;

    iget-object v2, v0, Lio/github/ybshayu/ns/data/DataHub$Music;->lyricLine:Ljava/lang/String;

    invoke-virtual {v1, v2}, Lio/github/ybshayu/ns/ui/home/DockBar;->setLyric(Ljava/lang/String;)V

    .line 1151
    iget v1, v0, Lio/github/ybshayu/ns/data/DataHub$Music;->source:I

    const/4 v2, 0x1

    if-ne v1, v2, :cond_4

    .line 1152
    iget-object v1, p0, Lio/github/ybshayu/ns/HomeActivity;->dock:Lio/github/ybshayu/ns/ui/home/DockBar;

    const/high16 v3, -0x40800000    # -1.0f

    invoke-virtual {v1, v3}, Lio/github/ybshayu/ns/ui/home/DockBar;->setProgress(F)V

    goto :goto_1

    .line 1154
    :cond_4
    iget-wide v3, v0, Lio/github/ybshayu/ns/data/DataHub$Music;->durationMs:J

    const-wide/16 v5, 0x3e8

    div-long/2addr v3, v5

    long-to-int v1, v3

    .line 1155
    invoke-virtual {v0}, Lio/github/ybshayu/ns/data/DataHub$Music;->progressSec()I

    move-result v3

    .line 1156
    iget-object v4, p0, Lio/github/ybshayu/ns/HomeActivity;->dock:Lio/github/ybshayu/ns/ui/home/DockBar;

    if-lez v1, :cond_5

    const/high16 v5, 0x3f800000    # 1.0f

    int-to-float v3, v3

    int-to-float v1, v1

    div-float/2addr v3, v1

    invoke-static {v5, v3}, Ljava/lang/Math;->min(FF)F

    move-result v1

    goto :goto_0

    :cond_5
    const/4 v1, 0x0

    :goto_0
    invoke-virtual {v4, v1}, Lio/github/ybshayu/ns/ui/home/DockBar;->setProgress(F)V

    .line 1158
    :goto_1
    iget-object v1, p0, Lio/github/ybshayu/ns/HomeActivity;->dock:Lio/github/ybshayu/ns/ui/home/DockBar;

    invoke-virtual {v0}, Lio/github/ybshayu/ns/data/DataHub$Music;->hasData()Z

    move-result v0

    if-nez v0, :cond_7

    iget-object v0, p0, Lio/github/ybshayu/ns/HomeActivity;->hub:Lio/github/ybshayu/ns/data/DataHub;

    invoke-virtual {v0}, Lio/github/ybshayu/ns/data/DataHub;->isBtMusicConnected()Z

    move-result v0

    if-eqz v0, :cond_6

    goto :goto_2

    :cond_6
    const/4 v2, 0x0

    :cond_7
    :goto_2
    invoke-virtual {v1, v2}, Lio/github/ybshayu/ns/ui/home/DockBar;->setMusicConnected(Z)V

    .line 1159
    return-void
.end method

.method private updateDockVisibility()V
    .locals 4

    .line 817
    iget-object v0, p0, Lio/github/ybshayu/ns/HomeActivity;->dock:Lio/github/ybshayu/ns/ui/home/DockBar;

    if-nez v0, :cond_0

    return-void

    .line 818
    :cond_0
    iget v0, p0, Lio/github/ybshayu/ns/HomeActivity;->current:I

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-ltz v0, :cond_1

    const/4 v0, 0x1

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    .line 819
    :goto_0
    iget-object v3, p0, Lio/github/ybshayu/ns/HomeActivity;->home:Lio/github/ybshayu/ns/ui/home/HomeScreen;

    if-eqz v3, :cond_2

    invoke-virtual {v3}, Lio/github/ybshayu/ns/ui/home/HomeScreen;->pageIndex()I

    move-result v3

    if-ne v3, v1, :cond_2

    goto :goto_1

    :cond_2
    const/4 v1, 0x0

    .line 820
    :goto_1
    iget-object v3, p0, Lio/github/ybshayu/ns/HomeActivity;->dock:Lio/github/ybshayu/ns/ui/home/DockBar;

    if-nez v0, :cond_4

    if-eqz v1, :cond_3

    goto :goto_2

    :cond_3
    const/16 v2, 0x8

    :cond_4
    :goto_2
    invoke-virtual {v3, v2}, Lio/github/ybshayu/ns/ui/home/DockBar;->setVisibility(I)V

    .line 821
    return-void
.end method

.method private updateTopbarTheme()V
    .locals 5

    .line 987
    iget-object v0, p0, Lio/github/ybshayu/ns/HomeActivity;->statusBar:Lio/github/ybshayu/ns/ui/home/StatusBar;

    if-nez v0, :cond_0

    return-void

    .line 988
    :cond_0
    iget v1, p0, Lio/github/ybshayu/ns/HomeActivity;->current:I

    invoke-virtual {v0, v1}, Lio/github/ybshayu/ns/ui/home/StatusBar;->setActive(I)V

    .line 989
    iget v0, p0, Lio/github/ybshayu/ns/HomeActivity;->current:I

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-gez v0, :cond_1

    iget-object v0, p0, Lio/github/ybshayu/ns/HomeActivity;->home:Lio/github/ybshayu/ns/ui/home/HomeScreen;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Lio/github/ybshayu/ns/ui/home/HomeScreen;->pageIndex()I

    move-result v0

    const/4 v3, 0x2

    if-ne v0, v3, :cond_1

    const/4 v0, 0x1

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    .line 992
    :goto_0
    iget-object v3, p0, Lio/github/ybshayu/ns/HomeActivity;->statusBar:Lio/github/ybshayu/ns/ui/home/StatusBar;

    if-eqz v0, :cond_2

    const/16 v4, 0x8

    goto :goto_1

    :cond_2
    const/4 v4, 0x0

    :goto_1
    invoke-virtual {v3, v4}, Lio/github/ybshayu/ns/ui/home/StatusBar;->setVisibility(I)V

    .line 996
    invoke-direct {p0}, Lio/github/ybshayu/ns/HomeActivity;->effectiveNight()Z

    move-result v3

    .line 1000
    iget-object v4, p0, Lio/github/ybshayu/ns/HomeActivity;->statusBar:Lio/github/ybshayu/ns/ui/home/StatusBar;

    if-eqz v0, :cond_3

    if-nez v3, :cond_3

    goto :goto_2

    :cond_3
    const/4 v1, 0x0

    :goto_2
    invoke-virtual {v4, v1}, Lio/github/ybshayu/ns/ui/home/StatusBar;->setLightMode(Z)V

    .line 1001
    iget-object v0, p0, Lio/github/ybshayu/ns/HomeActivity;->statusBar:Lio/github/ybshayu/ns/ui/home/StatusBar;

    invoke-virtual {v0, v3}, Lio/github/ybshayu/ns/ui/home/StatusBar;->setNight(Z)V

    .line 1003
    iget-object v0, p0, Lio/github/ybshayu/ns/HomeActivity;->home:Lio/github/ybshayu/ns/ui/home/HomeScreen;

    if-eqz v0, :cond_4

    iget-boolean v1, p0, Lio/github/ybshayu/ns/HomeActivity;->topBright:Z

    invoke-virtual {v0, v1}, Lio/github/ybshayu/ns/ui/home/HomeScreen;->setNavTextLight(Z)V

    .line 1004
    :cond_4
    return-void
.end method

.method private weatherStateText()Ljava/lang/String;
    .locals 6

    .line 1121
    iget-object v0, p0, Lio/github/ybshayu/ns/HomeActivity;->hub:Lio/github/ybshayu/ns/data/DataHub;

    iget-object v0, v0, Lio/github/ybshayu/ns/data/DataHub;->weather:Lio/github/ybshayu/ns/data/DataHub$Weather;

    .line 1122
    invoke-virtual {v0}, Lio/github/ybshayu/ns/data/DataHub$Weather;->usable()Z

    move-result v1

    const-string v2, ""

    if-eqz v1, :cond_0

    iget-object v1, v0, Lio/github/ybshayu/ns/data/DataHub$Weather;->city:Ljava/lang/String;

    goto :goto_0

    :cond_0
    move-object v1, v2

    .line 1123
    :goto_0
    iget-object v3, p0, Lio/github/ybshayu/ns/HomeActivity;->prefs:Lio/github/ybshayu/ns/data/Prefs;

    invoke-virtual {v3}, Lio/github/ybshayu/ns/data/Prefs;->getWeatherManualAdcode()I

    move-result v3

    if-lez v3, :cond_1

    .line 1124
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\u624b\u52a8 \u00b7 "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lio/github/ybshayu/ns/HomeActivity;->prefs:Lio/github/ybshayu/ns/data/Prefs;

    invoke-virtual {v3}, Lio/github/ybshayu/ns/data/Prefs;->getWeatherManualName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    goto :goto_1

    .line 1125
    :cond_1
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v3

    if-lez v3, :cond_2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "\u81ea\u52a8\u5b9a\u4f4d \u00b7 "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    goto :goto_1

    :cond_2
    const-string v1, "\u81ea\u52a8\u5b9a\u4f4d"

    .line 1126
    :goto_1
    invoke-virtual {v0}, Lio/github/ybshayu/ns/data/DataHub$Weather;->usable()Z

    move-result v3

    if-eqz v3, :cond_5

    .line 1127
    iget-object v3, v0, Lio/github/ybshayu/ns/data/DataHub$Weather;->reportTime:Ljava/lang/String;

    if-eqz v3, :cond_3

    iget-object v3, v0, Lio/github/ybshayu/ns/data/DataHub$Weather;->reportTime:Ljava/lang/String;

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v3

    const/16 v4, 0x10

    if-lt v3, v4, :cond_3

    .line 1128
    iget-object v3, v0, Lio/github/ybshayu/ns/data/DataHub$Weather;->reportTime:Ljava/lang/String;

    const/16 v5, 0xb

    invoke-virtual {v3, v5, v4}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v3

    goto :goto_2

    :cond_3
    move-object v3, v2

    .line 1129
    :goto_2
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " \u00b7 "

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v5, v0, Lio/github/ybshayu/ns/data/DataHub$Weather;->temp:I

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v5, "\u00b0 "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, v0, Lio/github/ybshayu/ns/data/DataHub$Weather;->text:Ljava/lang/String;

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_4

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " \u66f4\u65b0"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    :cond_4
    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 1131
    :cond_5
    iget-boolean v0, v0, Lio/github/ybshayu/ns/data/DataHub$Weather;->loading:Z

    if-eqz v0, :cond_6

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " \u00b7 \u83b7\u53d6\u4e2d\u2026"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 1132
    :cond_6
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " \u00b7 \u6682\u65e0\u6570\u636e\uff08\u70b9\u5f00\u53ef\u624b\u52a8\u9009\u57ce\u5e02\uff09"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private static weekOf(Ljava/util/Calendar;)Ljava/lang/String;
    .locals 5

    .line 1195
    const/4 v0, 0x7

    new-array v1, v0, [Ljava/lang/String;

    const/4 v2, 0x0

    const-string v3, "\u65e5"

    aput-object v3, v1, v2

    const-string v2, "\u4e00"

    const/4 v3, 0x1

    aput-object v2, v1, v3

    const/4 v2, 0x2

    const-string v4, "\u4e8c"

    aput-object v4, v1, v2

    const/4 v2, 0x3

    const-string v4, "\u4e09"

    aput-object v4, v1, v2

    const/4 v2, 0x4

    const-string v4, "\u56db"

    aput-object v4, v1, v2

    const/4 v2, 0x5

    const-string v4, "\u4e94"

    aput-object v4, v1, v2

    const/4 v2, 0x6

    const-string v4, "\u516d"

    aput-object v4, v1, v2

    .line 1196
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "\u5468"

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v0}, Ljava/util/Calendar;->get(I)I

    move-result p0

    sub-int/2addr p0, v3

    aget-object p0, v1, p0

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static weekdayOf(Ljava/util/Calendar;)Ljava/lang/String;
    .locals 7

    .line 1183
    const/4 v0, 0x7

    new-array v1, v0, [Ljava/lang/String;

    const/4 v2, 0x0

    const-string v3, "\u65e5"

    aput-object v3, v1, v2

    const-string v2, "\u4e00"

    const/4 v3, 0x1

    aput-object v2, v1, v3

    const-string v2, "\u4e8c"

    const/4 v4, 0x2

    aput-object v2, v1, v4

    const/4 v2, 0x3

    const-string v5, "\u4e09"

    aput-object v5, v1, v2

    const/4 v2, 0x4

    const-string v5, "\u56db"

    aput-object v5, v1, v2

    const-string v2, "\u4e94"

    const/4 v5, 0x5

    aput-object v2, v1, v5

    const/4 v2, 0x6

    const-string v6, "\u516d"

    aput-object v6, v1, v2

    .line 1184
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0, v4}, Ljava/util/Calendar;->get(I)I

    move-result v4

    add-int/2addr v4, v3

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, "\u6708"

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v5}, Ljava/util/Calendar;->get(I)I

    move-result v4

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, "\u65e5 \u5468"

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1185
    invoke-virtual {p0, v0}, Ljava/util/Calendar;->get(I)I

    move-result p0

    sub-int/2addr p0, v3

    aget-object p0, v1, p0

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 1184
    return-object p0
.end method


# virtual methods
.method public dispatchKeyEvent(Landroid/view/KeyEvent;)Z
    .locals 3

    .line 1401
    invoke-virtual {p1}, Landroid/view/KeyEvent;->getAction()I

    move-result v0

    if-nez v0, :cond_3

    .line 1402
    invoke-virtual {p1}, Landroid/view/KeyEvent;->getKeyCode()I

    move-result v0

    const/4 v1, 0x4

    const/4 v2, 0x1

    if-eq v0, v1, :cond_1

    const/16 v1, 0x52

    if-eq v0, v1, :cond_0

    goto :goto_0

    .line 1407
    :cond_0
    const/4 p1, 0x3

    invoke-direct {p0, p1}, Lio/github/ybshayu/ns/HomeActivity;->showPage(I)V

    .line 1408
    return v2

    .line 1404
    :cond_1
    iget p1, p0, Lio/github/ybshayu/ns/HomeActivity;->current:I

    if-ltz p1, :cond_2

    const/4 p1, -0x1

    invoke-direct {p0, p1}, Lio/github/ybshayu/ns/HomeActivity;->showPage(I)V

    .line 1405
    :cond_2
    return v2

    .line 1413
    :cond_3
    :goto_0
    invoke-super {p0, p1}, Landroid/app/Activity;->dispatchKeyEvent(Landroid/view/KeyEvent;)Z

    move-result p1

    return p1
.end method

.method public dispatchTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 10

    .line 1442
    invoke-virtual {p0}, Lio/github/ybshayu/ns/HomeActivity;->getWindow()Landroid/view/Window;

    move-result-object v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lio/github/ybshayu/ns/HomeActivity;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 1443
    invoke-virtual {p0}, Lio/github/ybshayu/ns/HomeActivity;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/View;->getWidth()I

    move-result v0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 1444
    :goto_0
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v2

    const/4 v3, 0x1

    if-eqz v2, :cond_16

    if-eq v2, v3, :cond_13

    const/4 v0, 0x2

    const/4 v4, 0x3

    if-eq v2, v0, :cond_1

    if-eq v2, v4, :cond_13

    goto/16 :goto_a

    .line 1498
    :cond_1
    iget-boolean v2, p0, Lio/github/ybshayu/ns/HomeActivity;->edgeFired:Z

    if-nez v2, :cond_4

    iget-boolean v2, p0, Lio/github/ybshayu/ns/HomeActivity;->pageFired:Z

    if-nez v2, :cond_4

    iget v2, p0, Lio/github/ybshayu/ns/HomeActivity;->edgeSide:I

    if-nez v2, :cond_4

    iget v2, p0, Lio/github/ybshayu/ns/HomeActivity;->current:I

    if-gez v2, :cond_4

    .line 1499
    iget v2, p0, Lio/github/ybshayu/ns/HomeActivity;->pageDownX:F

    const/high16 v5, 0x40c00000    # 6.0f

    cmpg-float v6, v2, v5

    if-gtz v6, :cond_2

    iput v3, p0, Lio/github/ybshayu/ns/HomeActivity;->edgeSide:I

    goto :goto_1

    .line 1500
    :cond_2
    iget v6, p0, Lio/github/ybshayu/ns/HomeActivity;->gestureW:F

    sub-float/2addr v6, v5

    cmpl-float v2, v2, v6

    if-ltz v2, :cond_3

    iput v0, p0, Lio/github/ybshayu/ns/HomeActivity;->edgeSide:I

    .line 1501
    :cond_3
    :goto_1
    iget v0, p0, Lio/github/ybshayu/ns/HomeActivity;->edgeSide:I

    if-eqz v0, :cond_4

    .line 1502
    iget v0, p0, Lio/github/ybshayu/ns/HomeActivity;->pageDownX:F

    iput v0, p0, Lio/github/ybshayu/ns/HomeActivity;->edgeDownX:F

    .line 1503
    iget v0, p0, Lio/github/ybshayu/ns/HomeActivity;->pageDownY:F

    iput v0, p0, Lio/github/ybshayu/ns/HomeActivity;->edgeDownY:F

    .line 1506
    :cond_4
    iget v0, p0, Lio/github/ybshayu/ns/HomeActivity;->edgeSide:I

    const/high16 v2, 0x42b40000    # 90.0f

    if-eqz v0, :cond_9

    iget-boolean v0, p0, Lio/github/ybshayu/ns/HomeActivity;->edgeFired:Z

    if-nez v0, :cond_9

    .line 1507
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    iget v5, p0, Lio/github/ybshayu/ns/HomeActivity;->edgeDownX:F

    sub-float/2addr v0, v5

    .line 1508
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v5

    iget v6, p0, Lio/github/ybshayu/ns/HomeActivity;->edgeDownY:F

    sub-float/2addr v5, v6

    .line 1509
    iget v6, p0, Lio/github/ybshayu/ns/HomeActivity;->edgeSide:I

    if-ne v6, v3, :cond_5

    cmpl-float v2, v0, v2

    if-lez v2, :cond_6

    goto :goto_2

    :cond_5
    const/high16 v2, -0x3d4c0000    # -90.0f

    cmpg-float v2, v0, v2

    if-gez v2, :cond_6

    :goto_2
    const/4 v2, 0x1

    goto :goto_3

    :cond_6
    const/4 v2, 0x0

    .line 1510
    :goto_3
    if-eqz v2, :cond_8

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    invoke-static {v5}, Ljava/lang/Math;->abs(F)F

    move-result v2

    const/high16 v5, 0x3fc00000    # 1.5f

    mul-float v2, v2, v5

    cmpl-float v0, v0, v2

    if-lez v0, :cond_8

    .line 1511
    iput-boolean v3, p0, Lio/github/ybshayu/ns/HomeActivity;->edgeFired:Z

    .line 1512
    iget p1, p0, Lio/github/ybshayu/ns/HomeActivity;->edgeSide:I

    if-ne p1, v3, :cond_7

    goto :goto_4

    :cond_7
    const/4 v1, 0x3

    :goto_4
    invoke-direct {p0, v1}, Lio/github/ybshayu/ns/HomeActivity;->showPage(I)V

    .line 1513
    return v3

    .line 1515
    :cond_8
    goto/16 :goto_a

    :cond_9
    iget v0, p0, Lio/github/ybshayu/ns/HomeActivity;->current:I

    const v1, 0x3fcccccd    # 1.6f

    const/4 v5, -0x1

    const/4 v6, 0x0

    if-gez v0, :cond_d

    iget-boolean v0, p0, Lio/github/ybshayu/ns/HomeActivity;->pageFired:Z

    if-nez v0, :cond_d

    iget v0, p0, Lio/github/ybshayu/ns/HomeActivity;->edgeSide:I

    if-nez v0, :cond_d

    iget-boolean v0, p0, Lio/github/ybshayu/ns/HomeActivity;->downOnDock:Z

    if-nez v0, :cond_d

    iget-object v0, p0, Lio/github/ybshayu/ns/HomeActivity;->home:Lio/github/ybshayu/ns/ui/home/HomeScreen;

    .line 1516
    invoke-virtual {v0}, Lio/github/ybshayu/ns/ui/home/HomeScreen;->isPickingUpCard()Z

    move-result v0

    if-nez v0, :cond_d

    .line 1528
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    iget v7, p0, Lio/github/ybshayu/ns/HomeActivity;->pageDownX:F

    sub-float/2addr v0, v7

    .line 1529
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v7

    iget v8, p0, Lio/github/ybshayu/ns/HomeActivity;->pageDownY:F

    sub-float/2addr v7, v8

    .line 1530
    iget v8, p0, Lio/github/ybshayu/ns/HomeActivity;->gestureW:F

    cmpl-float v9, v8, v6

    if-lez v9, :cond_a

    const v2, 0x3dcccccd    # 0.1f

    mul-float v2, v2, v8

    .line 1531
    :cond_a
    cmpg-float v8, v0, v6

    if-gez v8, :cond_b

    const/4 v8, -0x1

    goto :goto_5

    :cond_b
    const/4 v8, 0x1

    .line 1532
    :goto_5
    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v9

    cmpl-float v2, v9, v2

    if-lez v2, :cond_12

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v2

    invoke-static {v7}, Ljava/lang/Math;->abs(F)F

    move-result v7

    mul-float v7, v7, v1

    cmpl-float v1, v2, v7

    if-lez v1, :cond_12

    iget-object v1, p0, Lio/github/ybshayu/ns/HomeActivity;->home:Lio/github/ybshayu/ns/ui/home/HomeScreen;

    iget v2, p0, Lio/github/ybshayu/ns/HomeActivity;->rawDownX:F

    .line 1533
    invoke-virtual {v1, v2, v8}, Lio/github/ybshayu/ns/ui/home/HomeScreen;->canSwipeAppsAt(FI)Z

    move-result v1

    if-nez v1, :cond_12

    .line 1534
    iput-boolean v3, p0, Lio/github/ybshayu/ns/HomeActivity;->pageFired:Z

    .line 1536
    iget-object p1, p0, Lio/github/ybshayu/ns/HomeActivity;->home:Lio/github/ybshayu/ns/ui/home/HomeScreen;

    invoke-virtual {p1}, Lio/github/ybshayu/ns/ui/home/HomeScreen;->pageIndex()I

    move-result p1

    cmpg-float v0, v0, v6

    if-gez v0, :cond_c

    const/4 v5, 0x1

    :cond_c
    add-int/2addr p1, v5

    add-int/2addr p1, v4

    rem-int/2addr p1, v4

    .line 1537
    iget-object v0, p0, Lio/github/ybshayu/ns/HomeActivity;->home:Lio/github/ybshayu/ns/ui/home/HomeScreen;

    invoke-virtual {v0, p1, v3}, Lio/github/ybshayu/ns/ui/home/HomeScreen;->setPage(IZ)V

    .line 1538
    return v3

    .line 1540
    :cond_d
    iget v0, p0, Lio/github/ybshayu/ns/HomeActivity;->current:I

    if-ltz v0, :cond_12

    iget-boolean v0, p0, Lio/github/ybshayu/ns/HomeActivity;->pageFired:Z

    if-nez v0, :cond_12

    iget v0, p0, Lio/github/ybshayu/ns/HomeActivity;->edgeSide:I

    if-nez v0, :cond_12

    iget-boolean v0, p0, Lio/github/ybshayu/ns/HomeActivity;->downOnDock:Z

    if-nez v0, :cond_12

    .line 1542
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    iget v4, p0, Lio/github/ybshayu/ns/HomeActivity;->pageDownX:F

    sub-float/2addr v0, v4

    .line 1543
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v4

    iget v7, p0, Lio/github/ybshayu/ns/HomeActivity;->pageDownY:F

    sub-float/2addr v4, v7

    .line 1544
    iget v7, p0, Lio/github/ybshayu/ns/HomeActivity;->gestureW:F

    cmpl-float v8, v7, v6

    if-lez v8, :cond_e

    const v2, 0x3df5c28f    # 0.12f

    mul-float v2, v2, v7

    .line 1545
    :cond_e
    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v7

    cmpl-float v2, v7, v2

    if-lez v2, :cond_11

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v2

    invoke-static {v4}, Ljava/lang/Math;->abs(F)F

    move-result v4

    mul-float v4, v4, v1

    cmpl-float v1, v2, v4

    if-lez v1, :cond_11

    .line 1546
    iput-boolean v3, p0, Lio/github/ybshayu/ns/HomeActivity;->pageFired:Z

    .line 1547
    iget p1, p0, Lio/github/ybshayu/ns/HomeActivity;->current:I

    cmpg-float v0, v0, v6

    if-gez v0, :cond_f

    const/4 v5, 0x1

    :cond_f
    add-int/2addr p1, v5

    .line 1548
    if-ltz p1, :cond_10

    const/4 v0, 0x4

    if-ge p1, v0, :cond_10

    invoke-direct {p0, p1}, Lio/github/ybshayu/ns/HomeActivity;->showPage(I)V

    .line 1549
    :cond_10
    return v3

    .line 1551
    :cond_11
    goto/16 :goto_a

    .line 1540
    :cond_12
    goto/16 :goto_a

    .line 1555
    :cond_13
    iget-boolean v0, p0, Lio/github/ybshayu/ns/HomeActivity;->edgeFired:Z

    if-nez v0, :cond_15

    iget-boolean v0, p0, Lio/github/ybshayu/ns/HomeActivity;->pageFired:Z

    if-eqz v0, :cond_14

    goto :goto_6

    :cond_14
    const/4 v0, 0x0

    goto :goto_7

    :cond_15
    :goto_6
    const/4 v0, 0x1

    .line 1556
    :goto_7
    iput v1, p0, Lio/github/ybshayu/ns/HomeActivity;->edgeSide:I

    .line 1557
    iput-boolean v1, p0, Lio/github/ybshayu/ns/HomeActivity;->edgeFired:Z

    .line 1558
    iput-boolean v1, p0, Lio/github/ybshayu/ns/HomeActivity;->pageFired:Z

    .line 1559
    if-eqz v0, :cond_19

    return v3

    .line 1446
    :cond_16
    iput v1, p0, Lio/github/ybshayu/ns/HomeActivity;->edgeSide:I

    .line 1447
    iput-boolean v1, p0, Lio/github/ybshayu/ns/HomeActivity;->edgeFired:Z

    .line 1448
    iput-boolean v1, p0, Lio/github/ybshayu/ns/HomeActivity;->pageFired:Z

    .line 1449
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v2

    iput v2, p0, Lio/github/ybshayu/ns/HomeActivity;->pageDownX:F

    .line 1450
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v2

    iput v2, p0, Lio/github/ybshayu/ns/HomeActivity;->pageDownY:F

    .line 1451
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawX()F

    move-result v2

    iput v2, p0, Lio/github/ybshayu/ns/HomeActivity;->rawDownX:F

    .line 1452
    iget-object v2, p0, Lio/github/ybshayu/ns/HomeActivity;->dock:Lio/github/ybshayu/ns/ui/home/DockBar;

    if-eqz v2, :cond_17

    invoke-virtual {v2}, Lio/github/ybshayu/ns/ui/home/DockBar;->getVisibility()I

    move-result v2

    if-nez v2, :cond_17

    iget-object v2, p0, Lio/github/ybshayu/ns/HomeActivity;->dock:Lio/github/ybshayu/ns/ui/home/DockBar;

    iget-object v4, p0, Lio/github/ybshayu/ns/HomeActivity;->dockHit:Landroid/graphics/Rect;

    .line 1453
    invoke-virtual {v2, v4}, Lio/github/ybshayu/ns/ui/home/DockBar;->getGlobalVisibleRect(Landroid/graphics/Rect;)Z

    move-result v2

    if-eqz v2, :cond_17

    iget-object v2, p0, Lio/github/ybshayu/ns/HomeActivity;->dockHit:Landroid/graphics/Rect;

    .line 1454
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawX()F

    move-result v4

    float-to-int v4, v4

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawY()F

    move-result v5

    float-to-int v5, v5

    invoke-virtual {v2, v4, v5}, Landroid/graphics/Rect;->contains(II)Z

    move-result v2

    if-eqz v2, :cond_17

    const/4 v1, 0x1

    goto :goto_8

    :cond_17
    nop

    :goto_8
    iput-boolean v1, p0, Lio/github/ybshayu/ns/HomeActivity;->downOnDock:Z

    .line 1481
    if-lez v0, :cond_18

    int-to-float v0, v0

    goto :goto_9

    :cond_18
    const/high16 v0, 0x44f00000    # 1920.0f

    :goto_9
    iput v0, p0, Lio/github/ybshayu/ns/HomeActivity;->gestureW:F

    .line 1487
    iget v0, p0, Lio/github/ybshayu/ns/HomeActivity;->edgeSide:I

    if-eqz v0, :cond_19

    .line 1488
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    iput v0, p0, Lio/github/ybshayu/ns/HomeActivity;->edgeDownX:F

    .line 1489
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v0

    iput v0, p0, Lio/github/ybshayu/ns/HomeActivity;->edgeDownY:F

    .line 1564
    :cond_19
    :goto_a
    invoke-super {p0, p1}, Landroid/app/Activity;->dispatchTouchEvent(Landroid/view/MotionEvent;)Z

    move-result p1

    return p1
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 7

    .line 220
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    .line 221
    const/4 p1, 0x1

    invoke-virtual {p0, p1}, Lio/github/ybshayu/ns/HomeActivity;->requestWindowFeature(I)Z

    .line 222
    invoke-virtual {p0}, Lio/github/ybshayu/ns/HomeActivity;->getWindow()Landroid/view/Window;

    move-result-object v0

    const/16 v1, 0x400

    invoke-virtual {v0, v1, v1}, Landroid/view/Window;->setFlags(II)V

    .line 224
    invoke-virtual {p0}, Lio/github/ybshayu/ns/HomeActivity;->getWindow()Landroid/view/Window;

    move-result-object v0

    const/16 v1, 0x80

    invoke-virtual {v0, v1}, Landroid/view/Window;->addFlags(I)V

    .line 226
    invoke-static {p0}, Lio/github/ybshayu/ns/data/DataHub;->get(Landroid/content/Context;)Lio/github/ybshayu/ns/data/DataHub;

    move-result-object v0

    iput-object v0, p0, Lio/github/ybshayu/ns/HomeActivity;->hub:Lio/github/ybshayu/ns/data/DataHub;

    .line 227
    invoke-virtual {v0}, Lio/github/ybshayu/ns/data/DataHub;->prefs()Lio/github/ybshayu/ns/data/Prefs;

    move-result-object v0

    iput-object v0, p0, Lio/github/ybshayu/ns/HomeActivity;->prefs:Lio/github/ybshayu/ns/data/Prefs;

    .line 228
    iget-object v0, p0, Lio/github/ybshayu/ns/HomeActivity;->hub:Lio/github/ybshayu/ns/data/DataHub;

    invoke-virtual {v0}, Lio/github/ybshayu/ns/data/DataHub;->start()V

    .line 232
    invoke-virtual {p0}, Lio/github/ybshayu/ns/HomeActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    invoke-virtual {p0}, Lio/github/ybshayu/ns/HomeActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    const-string v2, "demo"

    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 233
    invoke-virtual {p0}, Lio/github/ybshayu/ns/HomeActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    const-string v2, "demoStopSec"

    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v0

    .line 234
    invoke-virtual {p0}, Lio/github/ybshayu/ns/HomeActivity;->getIntent()Landroid/content/Intent;

    move-result-object v2

    const-string v3, "demoParkSec"

    invoke-virtual {v2, v3, v1}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v2

    .line 235
    iget-object v3, p0, Lio/github/ybshayu/ns/HomeActivity;->hub:Lio/github/ybshayu/ns/data/DataHub;

    invoke-static {v3, v0, v2}, Lio/github/ybshayu/ns/data/DemoInject;->start(Lio/github/ybshayu/ns/data/DataHub;II)V

    .line 236
    iget-object v2, p0, Lio/github/ybshayu/ns/HomeActivity;->hub:Lio/github/ybshayu/ns/data/DataHub;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "\u6f14\u793a\u6570\u636e\u5df2\u6ce8\u5165\uff08\u4ec5\u672c\u6b21\u8fdb\u7a0b\uff0c\u91cd\u542f\u5373\u6062\u590d\u771f\u5b9e\u6570\u636e\uff09"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 237
    if-lez v0, :cond_0

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "\uff1b"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, " \u79d2\u540e\u6a21\u62df\u5e7f\u64ad\u65ad\u6d41\uff08\u8f66\u901f\u4fdd\u6301\uff09"

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_0
    const-string v0, ""

    :goto_0
    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 236
    const-string v3, "DEMO"

    invoke-virtual {v2, v3, v0}, Lio/github/ybshayu/ns/data/DataHub;->logPublic(Ljava/lang/String;Ljava/lang/String;)V

    .line 242
    :cond_1
    invoke-virtual {p0}, Lio/github/ybshayu/ns/HomeActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    const-wide/16 v2, 0x384

    if-eqz v0, :cond_2

    invoke-virtual {p0}, Lio/github/ybshayu/ns/HomeActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    const-string v4, "resetColors"

    invoke-virtual {v0, v4, v1}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 243
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v4

    invoke-direct {v0, v4}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    new-instance v4, Lio/github/ybshayu/ns/HomeActivity$5;

    invoke-direct {v4, p0}, Lio/github/ybshayu/ns/HomeActivity$5;-><init>(Lio/github/ybshayu/ns/HomeActivity;)V

    invoke-virtual {v0, v4, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 255
    :cond_2
    invoke-virtual {p0}, Lio/github/ybshayu/ns/HomeActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    if-eqz v0, :cond_3

    invoke-virtual {p0}, Lio/github/ybshayu/ns/HomeActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    const-string v4, "openChangelog"

    invoke-virtual {v0, v4, v1}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 256
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v4

    invoke-direct {v0, v4}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    new-instance v4, Lio/github/ybshayu/ns/HomeActivity$6;

    invoke-direct {v4, p0}, Lio/github/ybshayu/ns/HomeActivity$6;-><init>(Lio/github/ybshayu/ns/HomeActivity;)V

    invoke-virtual {v0, v4, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 270
    :cond_3
    invoke-virtual {p0}, Lio/github/ybshayu/ns/HomeActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    const/4 v4, -0x1

    if-eqz v0, :cond_5

    invoke-virtual {p0}, Lio/github/ybshayu/ns/HomeActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    const-string v5, "openPage"

    invoke-virtual {v0, v5}, Landroid/content/Intent;->hasExtra(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_5

    .line 271
    invoke-virtual {p0}, Lio/github/ybshayu/ns/HomeActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    invoke-virtual {v0, v5, v4}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v0

    .line 272
    if-ltz v0, :cond_4

    const/4 v5, 0x4

    if-ge v0, v5, :cond_4

    .line 274
    new-instance v5, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v6

    invoke-direct {v5, v6}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    new-instance v6, Lio/github/ybshayu/ns/HomeActivity$7;

    invoke-direct {v6, p0, v0}, Lio/github/ybshayu/ns/HomeActivity$7;-><init>(Lio/github/ybshayu/ns/HomeActivity;I)V

    invoke-virtual {v5, v6, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    goto :goto_1

    .line 280
    :cond_4
    const/16 v5, 0x63

    if-ne v0, v5, :cond_5

    .line 282
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v5

    invoke-direct {v0, v5}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    new-instance v5, Lio/github/ybshayu/ns/HomeActivity$8;

    invoke-direct {v5, p0}, Lio/github/ybshayu/ns/HomeActivity$8;-><init>(Lio/github/ybshayu/ns/HomeActivity;)V

    invoke-virtual {v0, v5, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 296
    :cond_5
    :goto_1
    invoke-virtual {p0}, Lio/github/ybshayu/ns/HomeActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    if-eqz v0, :cond_6

    invoke-virtual {p0}, Lio/github/ybshayu/ns/HomeActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    const-string v5, "arrangeMode"

    invoke-virtual {v0, v5, v1}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v0

    if-eqz v0, :cond_6

    .line 297
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v5

    invoke-direct {v0, v5}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    new-instance v5, Lio/github/ybshayu/ns/HomeActivity$9;

    invoke-direct {v5, p0}, Lio/github/ybshayu/ns/HomeActivity$9;-><init>(Lio/github/ybshayu/ns/HomeActivity;)V

    invoke-virtual {v0, v5, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 309
    :cond_6
    new-instance v0, Lio/github/ybshayu/ns/data/AppRepo;

    invoke-direct {v0, p0}, Lio/github/ybshayu/ns/data/AppRepo;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lio/github/ybshayu/ns/HomeActivity;->appRepo:Lio/github/ybshayu/ns/data/AppRepo;

    .line 310
    invoke-virtual {v0}, Lio/github/ybshayu/ns/data/AppRepo;->start()V

    .line 314
    :try_start_0
    new-instance v0, Landroid/content/Intent;

    const-class v2, Lio/github/ybshayu/ns/data/KeepAliveService;

    invoke-direct {v0, p0, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {p0, v0}, Lio/github/ybshayu/ns/HomeActivity;->startService(Landroid/content/Intent;)Landroid/content/ComponentName;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 316
    goto :goto_2

    .line 315
    :catchall_0
    move-exception v0

    .line 318
    :goto_2
    invoke-direct {p0}, Lio/github/ybshayu/ns/HomeActivity;->buildUi()V

    .line 321
    invoke-virtual {p0}, Lio/github/ybshayu/ns/HomeActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    if-eqz v0, :cond_7

    invoke-virtual {p0}, Lio/github/ybshayu/ns/HomeActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    const-string v2, "page"

    invoke-virtual {v0, v2, v4}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v0

    goto :goto_3

    :cond_7
    const/4 v0, -0x1

    .line 322
    :goto_3
    if-ltz v0, :cond_8

    const/4 v2, 0x2

    if-gt v0, v2, :cond_8

    .line 323
    iget-object v2, p0, Lio/github/ybshayu/ns/HomeActivity;->home:Lio/github/ybshayu/ns/ui/home/HomeScreen;

    invoke-virtual {v2, v0, v1}, Lio/github/ybshayu/ns/ui/home/HomeScreen;->setPage(IZ)V

    .line 324
    iget-object v2, p0, Lio/github/ybshayu/ns/HomeActivity;->prefs:Lio/github/ybshayu/ns/data/Prefs;

    invoke-virtual {v2, v0}, Lio/github/ybshayu/ns/data/Prefs;->setHomePage(I)V

    .line 328
    invoke-direct {p0}, Lio/github/ybshayu/ns/HomeActivity;->updateDockVisibility()V

    .line 333
    :cond_8
    invoke-virtual {p0}, Lio/github/ybshayu/ns/HomeActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    if-eqz v0, :cond_9

    invoke-virtual {p0}, Lio/github/ybshayu/ns/HomeActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    const-string v2, "fakeSource"

    invoke-virtual {v0, v2, v4}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v0

    goto :goto_4

    :cond_9
    const/4 v0, -0x1

    .line 334
    :goto_4
    if-ltz v0, :cond_a

    .line 335
    iget-object v2, p0, Lio/github/ybshayu/ns/HomeActivity;->hub:Lio/github/ybshayu/ns/data/DataHub;

    invoke-virtual {v2, v0}, Lio/github/ybshayu/ns/data/DataHub;->debugForceSource(I)V

    .line 336
    invoke-direct {p0}, Lio/github/ybshayu/ns/HomeActivity;->refresh()V

    .line 340
    :cond_a
    invoke-direct {p0}, Lio/github/ybshayu/ns/HomeActivity;->updateTopbarTheme()V

    .line 344
    iget-object v0, p0, Lio/github/ybshayu/ns/HomeActivity;->main:Landroid/os/Handler;

    iget-object v2, p0, Lio/github/ybshayu/ns/HomeActivity;->memTask:Ljava/lang/Runnable;

    const-wide/16 v5, 0xbb8

    invoke-virtual {v0, v2, v5, v6}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 348
    invoke-virtual {p0}, Lio/github/ybshayu/ns/HomeActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    const-wide/16 v2, 0x9c4

    if-eqz v0, :cond_b

    invoke-virtual {p0}, Lio/github/ybshayu/ns/HomeActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    const-string v5, "edgeflash"

    invoke-virtual {v0, v5, v1}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_b

    .line 349
    iget-object v0, p0, Lio/github/ybshayu/ns/HomeActivity;->main:Landroid/os/Handler;

    new-instance v5, Lio/github/ybshayu/ns/HomeActivity$10;

    invoke-direct {v5, p0}, Lio/github/ybshayu/ns/HomeActivity$10;-><init>(Lio/github/ybshayu/ns/HomeActivity;)V

    invoke-virtual {v0, v5, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 358
    :cond_b
    invoke-virtual {p0}, Lio/github/ybshayu/ns/HomeActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    if-eqz v0, :cond_c

    invoke-virtual {p0}, Lio/github/ybshayu/ns/HomeActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    const-string v5, "route"

    invoke-virtual {v0, v5, v1}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_c

    .line 359
    iget-object v0, p0, Lio/github/ybshayu/ns/HomeActivity;->main:Landroid/os/Handler;

    new-instance v5, Lio/github/ybshayu/ns/HomeActivity$11;

    invoke-direct {v5, p0}, Lio/github/ybshayu/ns/HomeActivity$11;-><init>(Lio/github/ybshayu/ns/HomeActivity;)V

    invoke-virtual {v0, v5, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 364
    iget-object v0, p0, Lio/github/ybshayu/ns/HomeActivity;->main:Landroid/os/Handler;

    new-instance v2, Lio/github/ybshayu/ns/HomeActivity$12;

    invoke-direct {v2, p0}, Lio/github/ybshayu/ns/HomeActivity$12;-><init>(Lio/github/ybshayu/ns/HomeActivity;)V

    const-wide/16 v5, 0xa8c

    invoke-virtual {v0, v2, v5, v6}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 371
    :cond_c
    invoke-static {p0}, Lio/github/ybshayu/ns/ThemeState;->addListener(Lio/github/ybshayu/ns/ThemeState$Listener;)V

    .line 372
    iget-object v0, p0, Lio/github/ybshayu/ns/HomeActivity;->hub:Lio/github/ybshayu/ns/data/DataHub;

    new-instance v2, Lio/github/ybshayu/ns/HomeActivity$13;

    invoke-direct {v2, p0}, Lio/github/ybshayu/ns/HomeActivity$13;-><init>(Lio/github/ybshayu/ns/HomeActivity;)V

    invoke-virtual {v0, v2}, Lio/github/ybshayu/ns/data/DataHub;->addNavListener(Lio/github/ybshayu/ns/data/DataHub$NavListener;)V

    .line 377
    iget-object v0, p0, Lio/github/ybshayu/ns/HomeActivity;->hub:Lio/github/ybshayu/ns/data/DataHub;

    new-instance v2, Lio/github/ybshayu/ns/HomeActivity$14;

    invoke-direct {v2, p0}, Lio/github/ybshayu/ns/HomeActivity$14;-><init>(Lio/github/ybshayu/ns/HomeActivity;)V

    invoke-virtual {v0, v2}, Lio/github/ybshayu/ns/data/DataHub;->addMusicListener(Lio/github/ybshayu/ns/data/DataHub$MusicListener;)V

    .line 382
    iget-object v0, p0, Lio/github/ybshayu/ns/HomeActivity;->hub:Lio/github/ybshayu/ns/data/DataHub;

    new-instance v2, Lio/github/ybshayu/ns/HomeActivity$15;

    invoke-direct {v2, p0}, Lio/github/ybshayu/ns/HomeActivity$15;-><init>(Lio/github/ybshayu/ns/HomeActivity;)V

    invoke-virtual {v0, v2}, Lio/github/ybshayu/ns/data/DataHub;->addCarListener(Lio/github/ybshayu/ns/data/DataHub$CarListener;)V

    .line 395
    iget-object v0, p0, Lio/github/ybshayu/ns/HomeActivity;->hub:Lio/github/ybshayu/ns/data/DataHub;

    new-instance v2, Lio/github/ybshayu/ns/HomeActivity$16;

    invoke-direct {v2, p0}, Lio/github/ybshayu/ns/HomeActivity$16;-><init>(Lio/github/ybshayu/ns/HomeActivity;)V

    invoke-virtual {v0, v2}, Lio/github/ybshayu/ns/data/DataHub;->addConnListener(Lio/github/ybshayu/ns/data/DataHub$ConnListener;)V

    .line 400
    iget-object v0, p0, Lio/github/ybshayu/ns/HomeActivity;->hub:Lio/github/ybshayu/ns/data/DataHub;

    new-instance v2, Lio/github/ybshayu/ns/HomeActivity$17;

    invoke-direct {v2, p0}, Lio/github/ybshayu/ns/HomeActivity$17;-><init>(Lio/github/ybshayu/ns/HomeActivity;)V

    invoke-virtual {v0, v2}, Lio/github/ybshayu/ns/data/DataHub;->addAirListener(Lio/github/ybshayu/ns/data/DataHub$AirListener;)V

    .line 405
    iget-object v0, p0, Lio/github/ybshayu/ns/HomeActivity;->hub:Lio/github/ybshayu/ns/data/DataHub;

    new-instance v2, Lio/github/ybshayu/ns/HomeActivity$18;

    invoke-direct {v2, p0}, Lio/github/ybshayu/ns/HomeActivity$18;-><init>(Lio/github/ybshayu/ns/HomeActivity;)V

    invoke-virtual {v0, v2}, Lio/github/ybshayu/ns/data/DataHub;->addWeatherListener(Lio/github/ybshayu/ns/data/DataHub$WeatherListener;)V

    .line 413
    iget-object v0, p0, Lio/github/ybshayu/ns/HomeActivity;->prefs:Lio/github/ybshayu/ns/data/Prefs;

    invoke-virtual {v0}, Lio/github/ybshayu/ns/data/Prefs;->getUserColors()[I

    move-result-object v0

    invoke-static {v0}, Lio/github/ybshayu/ns/ui/Palette;->loadUserColors([I)V

    .line 419
    new-instance v0, Lio/github/ybshayu/ns/data/ScenarioEngine;

    iget-object v2, p0, Lio/github/ybshayu/ns/HomeActivity;->prefs:Lio/github/ybshayu/ns/data/Prefs;

    new-instance v3, Lio/github/ybshayu/ns/HomeActivity$19;

    invoke-direct {v3, p0}, Lio/github/ybshayu/ns/HomeActivity$19;-><init>(Lio/github/ybshayu/ns/HomeActivity;)V

    invoke-direct {v0, v2, v3}, Lio/github/ybshayu/ns/data/ScenarioEngine;-><init>(Lio/github/ybshayu/ns/data/Prefs;Lio/github/ybshayu/ns/data/ScenarioEngine$Ui;)V

    iput-object v0, p0, Lio/github/ybshayu/ns/HomeActivity;->scenarios:Lio/github/ybshayu/ns/data/ScenarioEngine;

    .line 445
    invoke-direct {p0, p1}, Lio/github/ybshayu/ns/HomeActivity;->applyWallpaper(Z)V

    .line 446
    invoke-direct {p0, v4}, Lio/github/ybshayu/ns/HomeActivity;->showPage(I)V

    .line 447
    invoke-direct {p0}, Lio/github/ybshayu/ns/HomeActivity;->updateClock()V

    .line 448
    invoke-direct {p0}, Lio/github/ybshayu/ns/HomeActivity;->applyColors()V

    .line 452
    invoke-virtual {p0}, Lio/github/ybshayu/ns/HomeActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    if-eqz v0, :cond_d

    .line 453
    invoke-virtual {p0}, Lio/github/ybshayu/ns/HomeActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    const-string v2, "fromBoot"

    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result v0

    if-nez v0, :cond_e

    .line 454
    :cond_d
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v2

    const-wide/32 v4, 0xea60

    cmp-long v0, v2, v4

    if-gez v0, :cond_f

    :cond_e
    goto :goto_5

    :cond_f
    const/4 p1, 0x0

    .line 455
    :goto_5
    if-eqz p1, :cond_10

    .line 456
    iget-object p1, p0, Lio/github/ybshayu/ns/HomeActivity;->main:Landroid/os/Handler;

    iget-object v0, p0, Lio/github/ybshayu/ns/HomeActivity;->bootReassertTask:Ljava/lang/Runnable;

    const-wide/16 v1, 0x1f40

    invoke-virtual {p1, v0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 457
    iget-object p1, p0, Lio/github/ybshayu/ns/HomeActivity;->main:Landroid/os/Handler;

    iget-object v0, p0, Lio/github/ybshayu/ns/HomeActivity;->bootReassertTask:Ljava/lang/Runnable;

    const-wide/16 v1, 0x4e20

    invoke-virtual {p1, v0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 458
    iget-object p1, p0, Lio/github/ybshayu/ns/HomeActivity;->main:Landroid/os/Handler;

    iget-object v0, p0, Lio/github/ybshayu/ns/HomeActivity;->bootReassertTask:Ljava/lang/Runnable;

    const-wide/32 v1, 0x88b8

    invoke-virtual {p1, v0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 460
    :cond_10
    return-void
.end method

.method protected onDestroy()V
    .locals 2

    .line 485
    invoke-static {p0}, Lio/github/ybshayu/ns/ThemeState;->removeListener(Lio/github/ybshayu/ns/ThemeState$Listener;)V

    .line 486
    iget-object v0, p0, Lio/github/ybshayu/ns/HomeActivity;->appRepo:Lio/github/ybshayu/ns/data/AppRepo;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lio/github/ybshayu/ns/data/AppRepo;->stop()V

    .line 487
    :cond_0
    iget-object v0, p0, Lio/github/ybshayu/ns/HomeActivity;->main:Landroid/os/Handler;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    .line 488
    invoke-super {p0}, Landroid/app/Activity;->onDestroy()V

    .line 489
    return-void
.end method

.method protected onPause()V
    .locals 2

    .line 475
    invoke-super {p0}, Landroid/app/Activity;->onPause()V

    .line 476
    invoke-static {}, Lio/github/ybshayu/ns/data/Heading;->stop()V

    .line 477
    iget-object v0, p0, Lio/github/ybshayu/ns/HomeActivity;->hub:Lio/github/ybshayu/ns/data/DataHub;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lio/github/ybshayu/ns/data/DataHub;->setUiMuted(Z)V

    .line 478
    iget-object v0, p0, Lio/github/ybshayu/ns/HomeActivity;->main:Landroid/os/Handler;

    iget-object v1, p0, Lio/github/ybshayu/ns/HomeActivity;->tick:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 479
    iget-object v0, p0, Lio/github/ybshayu/ns/HomeActivity;->main:Landroid/os/Handler;

    iget-object v1, p0, Lio/github/ybshayu/ns/HomeActivity;->refreshTask:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 480
    const/4 v0, 0x0

    iput-boolean v0, p0, Lio/github/ybshayu/ns/HomeActivity;->refreshPending:Z

    .line 481
    return-void
.end method

.method protected onResume()V
    .locals 2

    .line 464
    invoke-super {p0}, Landroid/app/Activity;->onResume()V

    .line 465
    iget-object v0, p0, Lio/github/ybshayu/ns/HomeActivity;->hub:Lio/github/ybshayu/ns/data/DataHub;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lio/github/ybshayu/ns/data/DataHub;->setUiMuted(Z)V

    .line 466
    iget-object v0, p0, Lio/github/ybshayu/ns/HomeActivity;->hub:Lio/github/ybshayu/ns/data/DataHub;

    invoke-virtual {v0}, Lio/github/ybshayu/ns/data/DataHub;->notifyAllUi()V

    .line 467
    invoke-static {p0}, Lio/github/ybshayu/ns/data/Heading;->start(Landroid/content/Context;)V

    .line 468
    invoke-direct {p0}, Lio/github/ybshayu/ns/HomeActivity;->refresh()V

    .line 469
    iget-object v0, p0, Lio/github/ybshayu/ns/HomeActivity;->main:Landroid/os/Handler;

    iget-object v1, p0, Lio/github/ybshayu/ns/HomeActivity;->tick:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 470
    iget-object v0, p0, Lio/github/ybshayu/ns/HomeActivity;->main:Landroid/os/Handler;

    iget-object v1, p0, Lio/github/ybshayu/ns/HomeActivity;->tick:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 471
    return-void
.end method

.method public onThemeChanged(Z)V
    .locals 1

    .line 1307
    iget-object v0, p0, Lio/github/ybshayu/ns/HomeActivity;->manualNight:Ljava/lang/Boolean;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eq v0, p1, :cond_0

    .line 1308
    const/4 p1, 0x0

    iput-object p1, p0, Lio/github/ybshayu/ns/HomeActivity;->manualNight:Ljava/lang/Boolean;

    .line 1310
    :cond_0
    const/4 p1, 0x0

    invoke-direct {p0, p1}, Lio/github/ybshayu/ns/HomeActivity;->applyWallpaper(Z)V

    .line 1311
    invoke-direct {p0}, Lio/github/ybshayu/ns/HomeActivity;->applyColors()V

    .line 1312
    invoke-direct {p0}, Lio/github/ybshayu/ns/HomeActivity;->updateTopbarTheme()V

    .line 1313
    return-void
.end method

.method public toast(Ljava/lang/String;)V
    .locals 1

    .line 1573
    const/4 v0, 0x0

    invoke-direct {p0, p1, v0}, Lio/github/ybshayu/ns/HomeActivity;->showToast(Ljava/lang/String;Z)V

    .line 1574
    return-void
.end method

.method public toastBig(Ljava/lang/String;)V
    .locals 1

    .line 1578
    const/4 v0, 0x1

    invoke-direct {p0, p1, v0}, Lio/github/ybshayu/ns/HomeActivity;->showToast(Ljava/lang/String;Z)V

    .line 1579
    return-void
.end method
