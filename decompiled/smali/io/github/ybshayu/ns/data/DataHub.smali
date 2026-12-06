.class public final Lio/github/ybshayu/ns/data/DataHub;
.super Ljava/lang/Object;
.source "DataHub.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lio/github/ybshayu/ns/data/DataHub$TrafficLight;,
        Lio/github/ybshayu/ns/data/DataHub$Tmc;,
        Lio/github/ybshayu/ns/data/DataHub$Guide;,
        Lio/github/ybshayu/ns/data/DataHub$Lane;,
        Lio/github/ybshayu/ns/data/DataHub$CarPos;,
        Lio/github/ybshayu/ns/data/DataHub$Music;,
        Lio/github/ybshayu/ns/data/DataHub$Car;,
        Lio/github/ybshayu/ns/data/DataHub$Conn;,
        Lio/github/ybshayu/ns/data/DataHub$Weather;,
        Lio/github/ybshayu/ns/data/DataHub$DiagCallback;,
        Lio/github/ybshayu/ns/data/DataHub$TmcSeg;,
        Lio/github/ybshayu/ns/data/DataHub$WeatherListener;,
        Lio/github/ybshayu/ns/data/DataHub$AirListener;,
        Lio/github/ybshayu/ns/data/DataHub$ConnListener;,
        Lio/github/ybshayu/ns/data/DataHub$CarListener;,
        Lio/github/ybshayu/ns/data/DataHub$MusicListener;,
        Lio/github/ybshayu/ns/data/DataHub$NavListener;
    }
.end annotation


# static fields
.field private static final ARB_MS:J = 0x3e8L

.field private static final BT_RETRY_DELAYS:[J

.field private static final HEALTH_MS:J = 0x7530L

.field public static final NAV_CRUISE:I = 0x2

.field public static final NAV_IDLE:I = 0x0

.field public static final NAV_ROUTE:I = 0x1

.field private static final RECONNECT_MS:J = 0x2710L

.field private static final REPAIR_GAP_MS:J = 0xea60L

.field private static final TL_COOLDOWN_MS:J = 0x3e8L

.field private static sInstance:Lio/github/ybshayu/ns/data/DataHub;


# instance fields
.field private a2dpReceiver:Lio/github/ybshayu/ns/recv/A2dpMusicReceiver;

.field private final airLs:Ljava/util/concurrent/CopyOnWriteArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/CopyOnWriteArrayList<",
            "Lio/github/ybshayu/ns/data/DataHub$AirListener;",
            ">;"
        }
    .end annotation
.end field

.field private airProvider:Lio/github/ybshayu/ns/data/AirProvider;

.field private final airRepair:Ljava/lang/Runnable;

.field private anaviTotal:I

.field private final arbTick:Ljava/lang/Runnable;

.field private final boundBinder:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Landroid/os/IBinder;",
            ">;"
        }
    .end annotation
.end field

.field private btMusic:Lio/github/ybshayu/ns/binder/BtMusicClient;

.field private final btRepair:Ljava/lang/Runnable;

.field private btRetryIdx:I

.field private final btRetryTask:Ljava/lang/Runnable;

.field public final car:Lio/github/ybshayu/ns/data/DataHub$Car;

.field private final carLs:Ljava/util/concurrent/CopyOnWriteArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/CopyOnWriteArrayList<",
            "Lio/github/ybshayu/ns/data/DataHub$CarListener;",
            ">;"
        }
    .end annotation
.end field

.field public final carPos:Lio/github/ybshayu/ns/data/DataHub$CarPos;

.field public final conn:Lio/github/ybshayu/ns/data/DataHub$Conn;

.field private final connLs:Ljava/util/concurrent/CopyOnWriteArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/CopyOnWriteArrayList<",
            "Lio/github/ybshayu/ns/data/DataHub$ConnListener;",
            ">;"
        }
    .end annotation
.end field

.field private connectivity:Lio/github/ybshayu/ns/data/ConnectivityProvider;

.field private final ctx:Landroid/content/Context;

.field private curSource:I

.field private diagnoseProvider:Lio/github/ybshayu/ns/data/DiagnoseProvider;

.field private final diagnoseRepair:Ljava/lang/Runnable;

.field private fullGuideAt:J

.field private fullLaneAt:J

.field private fullTlAt:J

.field public final guide:Lio/github/ybshayu/ns/data/DataHub$Guide;

.field private final healthTick:Ljava/lang/Runnable;

.field private final keyTypeCounts:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/Integer;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private final keyTypeDump:Ljava/lang/Runnable;

.field public volatile laneCurRoad:Ljava/lang/String;

.field public volatile laneNextRoad:Ljava/lang/String;

.field public volatile lanes:[Lio/github/ybshayu/ns/data/DataHub$Lane;

.field private lastBtLogAt:J

.field private lastLyricLine:Ljava/lang/String;

.field private lastReconnectMs:J

.field private final lastRepairMs:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation
.end field

.field private lastTmcHash:I

.field private lastTmcLogAt:J

.field private lastTrackChangeAt:J

.field private lightNight:Z

.field private lightNightKnown:Z

.field private final main:Landroid/os/Handler;

.field public final music:Lio/github/ybshayu/ns/data/DataHub$Music;

.field private final musicLs:Ljava/util/concurrent/CopyOnWriteArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/CopyOnWriteArrayList<",
            "Lio/github/ybshayu/ns/data/DataHub$MusicListener;",
            ">;"
        }
    .end annotation
.end field

.field private final navLs:Ljava/util/concurrent/CopyOnWriteArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/CopyOnWriteArrayList<",
            "Lio/github/ybshayu/ns/data/DataHub$NavListener;",
            ">;"
        }
    .end annotation
.end field

.field private naviReceiver:Lio/github/ybshayu/ns/recv/ANaviReceiver;

.field public volatile now:Lio/github/ybshayu/ns/data/DataHub$Music;

.field private prefs:Lio/github/ybshayu/ns/data/Prefs;

.field private prevTitle:Ljava/lang/String;

.field private radioClient:Lio/github/ybshayu/ns/binder/RadioClient;

.field private radioPlaying:Z

.field public final radioSlot:Lio/github/ybshayu/ns/data/DataHub$Music;

.field private settingsProvider:Lio/github/ybshayu/ns/data/SettingsProvider;

.field private final settingsRepair:Ljava/lang/Runnable;

.field private sourceClient:Lio/github/ybshayu/ns/binder/SourceClient;

.field private started:Z

.field public final tl:Lio/github/ybshayu/ns/data/DataHub$TrafficLight;

.field private tlChangedAt:J

.field private tlPrevStatus:I

.field public final tmc:Lio/github/ybshayu/ns/data/DataHub$Tmc;

.field private volatile uiMuted:Z

.field private usbClient:Lio/github/ybshayu/ns/binder/UsbMusicClient;

.field public final usbSlot:Lio/github/ybshayu/ns/data/DataHub$Music;

.field private vehicleProvider:Lio/github/ybshayu/ns/data/VehicleProvider;

.field private final vehicleRepair:Ljava/lang/Runnable;

.field public final weather:Lio/github/ybshayu/ns/data/DataHub$Weather;

.field private final weatherLs:Ljava/util/concurrent/CopyOnWriteArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/CopyOnWriteArrayList<",
            "Lio/github/ybshayu/ns/data/DataHub$WeatherListener;",
            ">;"
        }
    .end annotation
.end field

.field private weatherProvider:Lio/github/ybshayu/ns/data/WeatherProvider;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 480
    const/4 v0, 0x5

    new-array v0, v0, [J

    fill-array-data v0, :array_0

    sput-object v0, Lio/github/ybshayu/ns/data/DataHub;->BT_RETRY_DELAYS:[J

    return-void

    nop

    :array_0
    .array-data 8
        0x7d0
        0x1388
        0x2710
        0x7530
        0xea60
    .end array-data
.end method

.method private constructor <init>(Landroid/content/Context;)V
    .locals 2

    .line 370
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 36
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lio/github/ybshayu/ns/data/DataHub;->main:Landroid/os/Handler;

    .line 289
    new-instance v0, Lio/github/ybshayu/ns/data/DataHub$TrafficLight;

    invoke-direct {v0}, Lio/github/ybshayu/ns/data/DataHub$TrafficLight;-><init>()V

    iput-object v0, p0, Lio/github/ybshayu/ns/data/DataHub;->tl:Lio/github/ybshayu/ns/data/DataHub$TrafficLight;

    .line 290
    new-instance v0, Lio/github/ybshayu/ns/data/DataHub$Tmc;

    invoke-direct {v0}, Lio/github/ybshayu/ns/data/DataHub$Tmc;-><init>()V

    iput-object v0, p0, Lio/github/ybshayu/ns/data/DataHub;->tmc:Lio/github/ybshayu/ns/data/DataHub$Tmc;

    .line 291
    new-instance v0, Lio/github/ybshayu/ns/data/DataHub$Guide;

    invoke-direct {v0}, Lio/github/ybshayu/ns/data/DataHub$Guide;-><init>()V

    iput-object v0, p0, Lio/github/ybshayu/ns/data/DataHub;->guide:Lio/github/ybshayu/ns/data/DataHub$Guide;

    .line 292
    const/4 v0, 0x0

    new-array v0, v0, [Lio/github/ybshayu/ns/data/DataHub$Lane;

    iput-object v0, p0, Lio/github/ybshayu/ns/data/DataHub;->lanes:[Lio/github/ybshayu/ns/data/DataHub$Lane;

    .line 294
    const-string v0, ""

    iput-object v0, p0, Lio/github/ybshayu/ns/data/DataHub;->laneCurRoad:Ljava/lang/String;

    iput-object v0, p0, Lio/github/ybshayu/ns/data/DataHub;->laneNextRoad:Ljava/lang/String;

    .line 310
    new-instance v1, Lio/github/ybshayu/ns/data/DataHub$CarPos;

    invoke-direct {v1}, Lio/github/ybshayu/ns/data/DataHub$CarPos;-><init>()V

    iput-object v1, p0, Lio/github/ybshayu/ns/data/DataHub;->carPos:Lio/github/ybshayu/ns/data/DataHub$CarPos;

    .line 311
    new-instance v1, Lio/github/ybshayu/ns/data/DataHub$Music;

    invoke-direct {v1}, Lio/github/ybshayu/ns/data/DataHub$Music;-><init>()V

    iput-object v1, p0, Lio/github/ybshayu/ns/data/DataHub;->music:Lio/github/ybshayu/ns/data/DataHub$Music;

    .line 316
    new-instance v1, Lio/github/ybshayu/ns/data/DataHub$Music;

    invoke-direct {v1}, Lio/github/ybshayu/ns/data/DataHub$Music;-><init>()V

    iput-object v1, p0, Lio/github/ybshayu/ns/data/DataHub;->usbSlot:Lio/github/ybshayu/ns/data/DataHub$Music;

    .line 318
    new-instance v1, Lio/github/ybshayu/ns/data/DataHub$Music;

    invoke-direct {v1}, Lio/github/ybshayu/ns/data/DataHub$Music;-><init>()V

    iput-object v1, p0, Lio/github/ybshayu/ns/data/DataHub;->radioSlot:Lio/github/ybshayu/ns/data/DataHub$Music;

    .line 327
    iget-object v1, p0, Lio/github/ybshayu/ns/data/DataHub;->music:Lio/github/ybshayu/ns/data/DataHub$Music;

    iput-object v1, p0, Lio/github/ybshayu/ns/data/DataHub;->now:Lio/github/ybshayu/ns/data/DataHub$Music;

    .line 329
    const/4 v1, 0x4

    iput v1, p0, Lio/github/ybshayu/ns/data/DataHub;->curSource:I

    .line 330
    new-instance v1, Lio/github/ybshayu/ns/data/DataHub$Car;

    invoke-direct {v1}, Lio/github/ybshayu/ns/data/DataHub$Car;-><init>()V

    iput-object v1, p0, Lio/github/ybshayu/ns/data/DataHub;->car:Lio/github/ybshayu/ns/data/DataHub$Car;

    .line 331
    new-instance v1, Lio/github/ybshayu/ns/data/DataHub$Conn;

    invoke-direct {v1}, Lio/github/ybshayu/ns/data/DataHub$Conn;-><init>()V

    iput-object v1, p0, Lio/github/ybshayu/ns/data/DataHub;->conn:Lio/github/ybshayu/ns/data/DataHub$Conn;

    .line 332
    new-instance v1, Lio/github/ybshayu/ns/data/DataHub$Weather;

    invoke-direct {v1}, Lio/github/ybshayu/ns/data/DataHub$Weather;-><init>()V

    iput-object v1, p0, Lio/github/ybshayu/ns/data/DataHub;->weather:Lio/github/ybshayu/ns/data/DataHub$Weather;

    .line 341
    new-instance v1, Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-direct {v1}, Ljava/util/concurrent/CopyOnWriteArrayList;-><init>()V

    iput-object v1, p0, Lio/github/ybshayu/ns/data/DataHub;->navLs:Ljava/util/concurrent/CopyOnWriteArrayList;

    .line 342
    new-instance v1, Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-direct {v1}, Ljava/util/concurrent/CopyOnWriteArrayList;-><init>()V

    iput-object v1, p0, Lio/github/ybshayu/ns/data/DataHub;->musicLs:Ljava/util/concurrent/CopyOnWriteArrayList;

    .line 343
    new-instance v1, Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-direct {v1}, Ljava/util/concurrent/CopyOnWriteArrayList;-><init>()V

    iput-object v1, p0, Lio/github/ybshayu/ns/data/DataHub;->carLs:Ljava/util/concurrent/CopyOnWriteArrayList;

    .line 344
    new-instance v1, Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-direct {v1}, Ljava/util/concurrent/CopyOnWriteArrayList;-><init>()V

    iput-object v1, p0, Lio/github/ybshayu/ns/data/DataHub;->connLs:Ljava/util/concurrent/CopyOnWriteArrayList;

    .line 359
    iput-object v0, p0, Lio/github/ybshayu/ns/data/DataHub;->lastLyricLine:Ljava/lang/String;

    .line 360
    iput-object v0, p0, Lio/github/ybshayu/ns/data/DataHub;->prevTitle:Ljava/lang/String;

    .line 366
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lio/github/ybshayu/ns/data/DataHub;->keyTypeCounts:Ljava/util/HashMap;

    .line 419
    new-instance v0, Lio/github/ybshayu/ns/data/DataHub$1;

    invoke-direct {v0, p0}, Lio/github/ybshayu/ns/data/DataHub$1;-><init>(Lio/github/ybshayu/ns/data/DataHub;)V

    iput-object v0, p0, Lio/github/ybshayu/ns/data/DataHub;->keyTypeDump:Ljava/lang/Runnable;

    .line 469
    const/4 v0, 0x1

    iput-boolean v0, p0, Lio/github/ybshayu/ns/data/DataHub;->radioPlaying:Z

    .line 482
    new-instance v0, Lio/github/ybshayu/ns/data/DataHub$2;

    invoke-direct {v0, p0}, Lio/github/ybshayu/ns/data/DataHub$2;-><init>(Lio/github/ybshayu/ns/data/DataHub;)V

    iput-object v0, p0, Lio/github/ybshayu/ns/data/DataHub;->btRetryTask:Ljava/lang/Runnable;

    .line 596
    new-instance v0, Lio/github/ybshayu/ns/data/DataHub$5;

    invoke-direct {v0, p0}, Lio/github/ybshayu/ns/data/DataHub$5;-><init>(Lio/github/ybshayu/ns/data/DataHub;)V

    iput-object v0, p0, Lio/github/ybshayu/ns/data/DataHub;->arbTick:Ljava/lang/Runnable;

    .line 852
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lio/github/ybshayu/ns/data/DataHub;->boundBinder:Ljava/util/Map;

    .line 854
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lio/github/ybshayu/ns/data/DataHub;->lastRepairMs:Ljava/util/Map;

    .line 856
    new-instance v0, Lio/github/ybshayu/ns/data/DataHub$7;

    invoke-direct {v0, p0}, Lio/github/ybshayu/ns/data/DataHub$7;-><init>(Lio/github/ybshayu/ns/data/DataHub;)V

    iput-object v0, p0, Lio/github/ybshayu/ns/data/DataHub;->healthTick:Ljava/lang/Runnable;

    .line 876
    new-instance v0, Lio/github/ybshayu/ns/data/DataHub$8;

    invoke-direct {v0, p0}, Lio/github/ybshayu/ns/data/DataHub$8;-><init>(Lio/github/ybshayu/ns/data/DataHub;)V

    iput-object v0, p0, Lio/github/ybshayu/ns/data/DataHub;->vehicleRepair:Ljava/lang/Runnable;

    .line 883
    new-instance v0, Lio/github/ybshayu/ns/data/DataHub$9;

    invoke-direct {v0, p0}, Lio/github/ybshayu/ns/data/DataHub$9;-><init>(Lio/github/ybshayu/ns/data/DataHub;)V

    iput-object v0, p0, Lio/github/ybshayu/ns/data/DataHub;->airRepair:Ljava/lang/Runnable;

    .line 890
    new-instance v0, Lio/github/ybshayu/ns/data/DataHub$10;

    invoke-direct {v0, p0}, Lio/github/ybshayu/ns/data/DataHub$10;-><init>(Lio/github/ybshayu/ns/data/DataHub;)V

    iput-object v0, p0, Lio/github/ybshayu/ns/data/DataHub;->diagnoseRepair:Ljava/lang/Runnable;

    .line 897
    new-instance v0, Lio/github/ybshayu/ns/data/DataHub$11;

    invoke-direct {v0, p0}, Lio/github/ybshayu/ns/data/DataHub$11;-><init>(Lio/github/ybshayu/ns/data/DataHub;)V

    iput-object v0, p0, Lio/github/ybshayu/ns/data/DataHub;->settingsRepair:Ljava/lang/Runnable;

    .line 904
    new-instance v0, Lio/github/ybshayu/ns/data/DataHub$12;

    invoke-direct {v0, p0}, Lio/github/ybshayu/ns/data/DataHub$12;-><init>(Lio/github/ybshayu/ns/data/DataHub;)V

    iput-object v0, p0, Lio/github/ybshayu/ns/data/DataHub;->btRepair:Ljava/lang/Runnable;

    .line 1266
    const/16 v0, -0x63

    iput v0, p0, Lio/github/ybshayu/ns/data/DataHub;->tlPrevStatus:I

    .line 1339
    const/high16 v0, -0x80000000

    iput v0, p0, Lio/github/ybshayu/ns/data/DataHub;->lastTmcHash:I

    .line 1804
    new-instance v0, Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-direct {v0}, Ljava/util/concurrent/CopyOnWriteArrayList;-><init>()V

    iput-object v0, p0, Lio/github/ybshayu/ns/data/DataHub;->airLs:Ljava/util/concurrent/CopyOnWriteArrayList;

    .line 1817
    new-instance v0, Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-direct {v0}, Ljava/util/concurrent/CopyOnWriteArrayList;-><init>()V

    iput-object v0, p0, Lio/github/ybshayu/ns/data/DataHub;->weatherLs:Ljava/util/concurrent/CopyOnWriteArrayList;

    .line 371
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    iput-object p1, p0, Lio/github/ybshayu/ns/data/DataHub;->ctx:Landroid/content/Context;

    .line 372
    new-instance p1, Lio/github/ybshayu/ns/data/Prefs;

    iget-object v0, p0, Lio/github/ybshayu/ns/data/DataHub;->ctx:Landroid/content/Context;

    invoke-direct {p1, v0}, Lio/github/ybshayu/ns/data/Prefs;-><init>(Landroid/content/Context;)V

    iput-object p1, p0, Lio/github/ybshayu/ns/data/DataHub;->prefs:Lio/github/ybshayu/ns/data/Prefs;

    .line 373
    return-void
.end method

.method static synthetic access$000(Lio/github/ybshayu/ns/data/DataHub;)Z
    .locals 0

    .line 31
    iget-boolean p0, p0, Lio/github/ybshayu/ns/data/DataHub;->started:Z

    return p0
.end method

.method static synthetic access$100(Lio/github/ybshayu/ns/data/DataHub;)Ljava/util/HashMap;
    .locals 0

    .line 31
    iget-object p0, p0, Lio/github/ybshayu/ns/data/DataHub;->keyTypeCounts:Ljava/util/HashMap;

    return-object p0
.end method

.method static synthetic access$1000(Lio/github/ybshayu/ns/data/DataHub;)Lio/github/ybshayu/ns/data/AirProvider;
    .locals 0

    .line 31
    iget-object p0, p0, Lio/github/ybshayu/ns/data/DataHub;->airProvider:Lio/github/ybshayu/ns/data/AirProvider;

    return-object p0
.end method

.method static synthetic access$1100(Lio/github/ybshayu/ns/data/DataHub;)Lio/github/ybshayu/ns/data/DiagnoseProvider;
    .locals 0

    .line 31
    iget-object p0, p0, Lio/github/ybshayu/ns/data/DataHub;->diagnoseProvider:Lio/github/ybshayu/ns/data/DiagnoseProvider;

    return-object p0
.end method

.method static synthetic access$1200(Lio/github/ybshayu/ns/data/DataHub;)Lio/github/ybshayu/ns/data/SettingsProvider;
    .locals 0

    .line 31
    iget-object p0, p0, Lio/github/ybshayu/ns/data/DataHub;->settingsProvider:Lio/github/ybshayu/ns/data/SettingsProvider;

    return-object p0
.end method

.method static synthetic access$1300(Lio/github/ybshayu/ns/data/DataHub;)Lio/github/ybshayu/ns/binder/BtMusicClient;
    .locals 0

    .line 31
    iget-object p0, p0, Lio/github/ybshayu/ns/data/DataHub;->btMusic:Lio/github/ybshayu/ns/binder/BtMusicClient;

    return-object p0
.end method

.method static synthetic access$1302(Lio/github/ybshayu/ns/data/DataHub;Lio/github/ybshayu/ns/binder/BtMusicClient;)Lio/github/ybshayu/ns/binder/BtMusicClient;
    .locals 0

    .line 31
    iput-object p1, p0, Lio/github/ybshayu/ns/data/DataHub;->btMusic:Lio/github/ybshayu/ns/binder/BtMusicClient;

    return-object p1
.end method

.method static synthetic access$1402(Lio/github/ybshayu/ns/data/DataHub;I)I
    .locals 0

    .line 31
    iput p1, p0, Lio/github/ybshayu/ns/data/DataHub;->btRetryIdx:I

    return p1
.end method

.method static synthetic access$1500(Lio/github/ybshayu/ns/data/DataHub;)Ljava/lang/Runnable;
    .locals 0

    .line 31
    iget-object p0, p0, Lio/github/ybshayu/ns/data/DataHub;->btRetryTask:Ljava/lang/Runnable;

    return-object p0
.end method

.method static synthetic access$1600(Lio/github/ybshayu/ns/data/DataHub;)Z
    .locals 0

    .line 31
    iget-boolean p0, p0, Lio/github/ybshayu/ns/data/DataHub;->uiMuted:Z

    return p0
.end method

.method static synthetic access$1700(Lio/github/ybshayu/ns/data/DataHub;)Ljava/util/concurrent/CopyOnWriteArrayList;
    .locals 0

    .line 31
    iget-object p0, p0, Lio/github/ybshayu/ns/data/DataHub;->navLs:Ljava/util/concurrent/CopyOnWriteArrayList;

    return-object p0
.end method

.method static synthetic access$1800(Lio/github/ybshayu/ns/data/DataHub;)Ljava/util/concurrent/CopyOnWriteArrayList;
    .locals 0

    .line 31
    iget-object p0, p0, Lio/github/ybshayu/ns/data/DataHub;->musicLs:Ljava/util/concurrent/CopyOnWriteArrayList;

    return-object p0
.end method

.method static synthetic access$1900(Lio/github/ybshayu/ns/data/DataHub;)Ljava/util/concurrent/CopyOnWriteArrayList;
    .locals 0

    .line 31
    iget-object p0, p0, Lio/github/ybshayu/ns/data/DataHub;->carLs:Ljava/util/concurrent/CopyOnWriteArrayList;

    return-object p0
.end method

.method static synthetic access$200(Lio/github/ybshayu/ns/data/DataHub;)I
    .locals 0

    .line 31
    iget p0, p0, Lio/github/ybshayu/ns/data/DataHub;->anaviTotal:I

    return p0
.end method

.method static synthetic access$2000(Lio/github/ybshayu/ns/data/DataHub;)Ljava/util/concurrent/CopyOnWriteArrayList;
    .locals 0

    .line 31
    iget-object p0, p0, Lio/github/ybshayu/ns/data/DataHub;->connLs:Ljava/util/concurrent/CopyOnWriteArrayList;

    return-object p0
.end method

.method static synthetic access$202(Lio/github/ybshayu/ns/data/DataHub;I)I
    .locals 0

    .line 31
    iput p1, p0, Lio/github/ybshayu/ns/data/DataHub;->anaviTotal:I

    return p1
.end method

.method static synthetic access$2100(Lio/github/ybshayu/ns/data/DataHub;)Ljava/util/concurrent/CopyOnWriteArrayList;
    .locals 0

    .line 31
    iget-object p0, p0, Lio/github/ybshayu/ns/data/DataHub;->airLs:Ljava/util/concurrent/CopyOnWriteArrayList;

    return-object p0
.end method

.method static synthetic access$2200(Lio/github/ybshayu/ns/data/DataHub;)Ljava/util/concurrent/CopyOnWriteArrayList;
    .locals 0

    .line 31
    iget-object p0, p0, Lio/github/ybshayu/ns/data/DataHub;->weatherLs:Ljava/util/concurrent/CopyOnWriteArrayList;

    return-object p0
.end method

.method static synthetic access$300(Lio/github/ybshayu/ns/data/DataHub;)Landroid/os/Handler;
    .locals 0

    .line 31
    iget-object p0, p0, Lio/github/ybshayu/ns/data/DataHub;->main:Landroid/os/Handler;

    return-object p0
.end method

.method static synthetic access$400(Lio/github/ybshayu/ns/data/DataHub;)V
    .locals 0

    .line 31
    invoke-direct {p0}, Lio/github/ybshayu/ns/data/DataHub;->connectBtMusic()V

    return-void
.end method

.method static synthetic access$500(Lio/github/ybshayu/ns/data/DataHub;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 31
    invoke-direct {p0, p1, p2}, Lio/github/ybshayu/ns/data/DataHub;->handleBtEvent(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$600(Lio/github/ybshayu/ns/data/DataHub;Lio/github/ybshayu/ns/binder/RadioClient$RadioInfo;)V
    .locals 0

    .line 31
    invoke-direct {p0, p1}, Lio/github/ybshayu/ns/data/DataHub;->applyRadio(Lio/github/ybshayu/ns/binder/RadioClient$RadioInfo;)V

    return-void
.end method

.method static synthetic access$700(Lio/github/ybshayu/ns/data/DataHub;)V
    .locals 0

    .line 31
    invoke-direct {p0}, Lio/github/ybshayu/ns/data/DataHub;->arbitrate()V

    return-void
.end method

.method static synthetic access$800(Lio/github/ybshayu/ns/data/DataHub;)V
    .locals 0

    .line 31
    invoke-direct {p0}, Lio/github/ybshayu/ns/data/DataHub;->healthCheck()V

    return-void
.end method

.method static synthetic access$900(Lio/github/ybshayu/ns/data/DataHub;)Lio/github/ybshayu/ns/data/VehicleProvider;
    .locals 0

    .line 31
    iget-object p0, p0, Lio/github/ybshayu/ns/data/DataHub;->vehicleProvider:Lio/github/ybshayu/ns/data/VehicleProvider;

    return-object p0
.end method

.method private applyRadio(Lio/github/ybshayu/ns/binder/RadioClient$RadioInfo;)V
    .locals 5

    .line 675
    iget-object v0, p0, Lio/github/ybshayu/ns/data/DataHub;->radioSlot:Lio/github/ybshayu/ns/data/DataHub$Music;

    const/4 v1, 0x1

    iput v1, v0, Lio/github/ybshayu/ns/data/DataHub$Music;->source:I

    .line 676
    iget-object v0, p0, Lio/github/ybshayu/ns/data/DataHub;->radioSlot:Lio/github/ybshayu/ns/data/DataHub$Music;

    iget v2, p1, Lio/github/ybshayu/ns/binder/RadioClient$RadioInfo;->band:I

    iput v2, v0, Lio/github/ybshayu/ns/data/DataHub$Music;->band:I

    .line 677
    iget-object v0, p0, Lio/github/ybshayu/ns/data/DataHub;->radioSlot:Lio/github/ybshayu/ns/data/DataHub$Music;

    iget-wide v2, p1, Lio/github/ybshayu/ns/binder/RadioClient$RadioInfo;->freq:D

    iput-wide v2, v0, Lio/github/ybshayu/ns/data/DataHub$Music;->freq:D

    .line 678
    iget-object v0, p0, Lio/github/ybshayu/ns/data/DataHub;->radioSlot:Lio/github/ybshayu/ns/data/DataHub$Music;

    iget-boolean v2, p1, Lio/github/ybshayu/ns/binder/RadioClient$RadioInfo;->stereo:Z

    iput-boolean v2, v0, Lio/github/ybshayu/ns/data/DataHub$Music;->stereo:Z

    .line 679
    iget-object v0, p0, Lio/github/ybshayu/ns/data/DataHub;->radioSlot:Lio/github/ybshayu/ns/data/DataHub$Music;

    iget-wide v2, p1, Lio/github/ybshayu/ns/binder/RadioClient$RadioInfo;->index:J

    iput-wide v2, v0, Lio/github/ybshayu/ns/data/DataHub$Music;->presetIndex:J

    .line 680
    iget-object v0, p0, Lio/github/ybshayu/ns/data/DataHub;->radioSlot:Lio/github/ybshayu/ns/data/DataHub$Music;

    const-wide/16 v2, -0x1

    iput-wide v2, v0, Lio/github/ybshayu/ns/data/DataHub$Music;->realPosMs:J

    .line 681
    iget-object v0, p0, Lio/github/ybshayu/ns/data/DataHub;->radioSlot:Lio/github/ybshayu/ns/data/DataHub$Music;

    const-wide/16 v2, 0x0

    iput-wide v2, v0, Lio/github/ybshayu/ns/data/DataHub$Music;->durationMs:J

    .line 682
    iget-object v0, p0, Lio/github/ybshayu/ns/data/DataHub;->radioSlot:Lio/github/ybshayu/ns/data/DataHub$Music;

    iget-boolean v2, p0, Lio/github/ybshayu/ns/data/DataHub;->radioPlaying:Z

    iput-boolean v2, v0, Lio/github/ybshayu/ns/data/DataHub$Music;->playing:Z

    .line 683
    iget-object v0, p0, Lio/github/ybshayu/ns/data/DataHub;->radioSlot:Lio/github/ybshayu/ns/data/DataHub$Music;

    iget v2, p1, Lio/github/ybshayu/ns/binder/RadioClient$RadioInfo;->band:I

    iget-wide v3, p1, Lio/github/ybshayu/ns/binder/RadioClient$RadioInfo;->freq:D

    invoke-static {v2, v3, v4}, Lio/github/ybshayu/ns/data/DataHub;->freqText(ID)Ljava/lang/String;

    move-result-object v2

    iput-object v2, v0, Lio/github/ybshayu/ns/data/DataHub$Music;->title:Ljava/lang/String;

    .line 686
    iget-object v0, p0, Lio/github/ybshayu/ns/data/DataHub;->radioSlot:Lio/github/ybshayu/ns/data/DataHub$Music;

    iget v2, p1, Lio/github/ybshayu/ns/binder/RadioClient$RadioInfo;->band:I

    invoke-static {v2}, Lio/github/ybshayu/ns/binder/RadioClient;->bandName(I)Ljava/lang/String;

    move-result-object v2

    iput-object v2, v0, Lio/github/ybshayu/ns/data/DataHub$Music;->artist:Ljava/lang/String;

    .line 687
    iget-object v0, p0, Lio/github/ybshayu/ns/data/DataHub;->radioSlot:Lio/github/ybshayu/ns/data/DataHub$Music;

    iget-boolean p1, p1, Lio/github/ybshayu/ns/binder/RadioClient$RadioInfo;->stereo:Z

    if-eqz p1, :cond_0

    const-string p1, "\u7acb\u4f53\u58f0"

    goto :goto_0

    :cond_0
    const-string p1, ""

    :goto_0
    iput-object p1, v0, Lio/github/ybshayu/ns/data/DataHub$Music;->album:Ljava/lang/String;

    .line 688
    iget p1, p0, Lio/github/ybshayu/ns/data/DataHub;->curSource:I

    if-ne p1, v1, :cond_1

    invoke-virtual {p0}, Lio/github/ybshayu/ns/data/DataHub;->notifyMusic()V

    .line 689
    :cond_1
    return-void
.end method

.method private arbitrate()V
    .locals 7

    .line 615
    iget-boolean v0, p0, Lio/github/ybshayu/ns/data/DataHub;->started:Z

    if-nez v0, :cond_0

    return-void

    .line 619
    :cond_0
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    .line 620
    iget-wide v2, p0, Lio/github/ybshayu/ns/data/DataHub;->lastReconnectMs:J

    sub-long v2, v0, v2

    const-wide/16 v4, 0x2710

    cmp-long v6, v2, v4

    if-ltz v6, :cond_3

    .line 621
    iput-wide v0, p0, Lio/github/ybshayu/ns/data/DataHub;->lastReconnectMs:J

    .line 622
    iget-object v0, p0, Lio/github/ybshayu/ns/data/DataHub;->sourceClient:Lio/github/ybshayu/ns/binder/SourceClient;

    if-nez v0, :cond_1

    invoke-direct {p0}, Lio/github/ybshayu/ns/data/DataHub;->connectSource()V

    .line 623
    :cond_1
    iget-object v0, p0, Lio/github/ybshayu/ns/data/DataHub;->usbClient:Lio/github/ybshayu/ns/binder/UsbMusicClient;

    if-nez v0, :cond_2

    invoke-direct {p0}, Lio/github/ybshayu/ns/data/DataHub;->connectUsb()V

    .line 624
    :cond_2
    iget-object v0, p0, Lio/github/ybshayu/ns/data/DataHub;->radioClient:Lio/github/ybshayu/ns/binder/RadioClient;

    if-nez v0, :cond_3

    invoke-direct {p0}, Lio/github/ybshayu/ns/data/DataHub;->connectRadio()V

    .line 629
    :cond_3
    iget-object v0, p0, Lio/github/ybshayu/ns/data/DataHub;->usbClient:Lio/github/ybshayu/ns/binder/UsbMusicClient;

    const/4 v1, 0x2

    const-string v2, ""

    if-eqz v0, :cond_5

    .line 630
    invoke-virtual {v0}, Lio/github/ybshayu/ns/binder/UsbMusicClient;->tick()V

    .line 631
    iget-object v0, p0, Lio/github/ybshayu/ns/data/DataHub;->usbClient:Lio/github/ybshayu/ns/binder/UsbMusicClient;

    invoke-virtual {v0}, Lio/github/ybshayu/ns/binder/UsbMusicClient;->hasData()Z

    move-result v0

    if-eqz v0, :cond_4

    .line 632
    iget-object v0, p0, Lio/github/ybshayu/ns/data/DataHub;->usbSlot:Lio/github/ybshayu/ns/data/DataHub$Music;

    iput v1, v0, Lio/github/ybshayu/ns/data/DataHub$Music;->source:I

    .line 633
    iget-object v0, p0, Lio/github/ybshayu/ns/data/DataHub;->usbSlot:Lio/github/ybshayu/ns/data/DataHub$Music;

    iget-object v3, p0, Lio/github/ybshayu/ns/data/DataHub;->usbClient:Lio/github/ybshayu/ns/binder/UsbMusicClient;

    invoke-virtual {v3}, Lio/github/ybshayu/ns/binder/UsbMusicClient;->track()Ljava/lang/String;

    move-result-object v3

    iput-object v3, v0, Lio/github/ybshayu/ns/data/DataHub$Music;->title:Ljava/lang/String;

    .line 634
    iget-object v0, p0, Lio/github/ybshayu/ns/data/DataHub;->usbSlot:Lio/github/ybshayu/ns/data/DataHub$Music;

    iget-object v3, p0, Lio/github/ybshayu/ns/data/DataHub;->usbClient:Lio/github/ybshayu/ns/binder/UsbMusicClient;

    invoke-virtual {v3}, Lio/github/ybshayu/ns/binder/UsbMusicClient;->artist()Ljava/lang/String;

    move-result-object v3

    iput-object v3, v0, Lio/github/ybshayu/ns/data/DataHub$Music;->artist:Ljava/lang/String;

    .line 635
    iget-object v0, p0, Lio/github/ybshayu/ns/data/DataHub;->usbSlot:Lio/github/ybshayu/ns/data/DataHub$Music;

    iget-object v3, p0, Lio/github/ybshayu/ns/data/DataHub;->usbClient:Lio/github/ybshayu/ns/binder/UsbMusicClient;

    invoke-virtual {v3}, Lio/github/ybshayu/ns/binder/UsbMusicClient;->album()Ljava/lang/String;

    move-result-object v3

    iput-object v3, v0, Lio/github/ybshayu/ns/data/DataHub$Music;->album:Ljava/lang/String;

    .line 636
    iget-object v0, p0, Lio/github/ybshayu/ns/data/DataHub;->usbSlot:Lio/github/ybshayu/ns/data/DataHub$Music;

    iget-object v3, p0, Lio/github/ybshayu/ns/data/DataHub;->usbClient:Lio/github/ybshayu/ns/binder/UsbMusicClient;

    invoke-virtual {v3}, Lio/github/ybshayu/ns/binder/UsbMusicClient;->durationMs()J

    move-result-wide v3

    iput-wide v3, v0, Lio/github/ybshayu/ns/data/DataHub$Music;->durationMs:J

    .line 637
    iget-object v0, p0, Lio/github/ybshayu/ns/data/DataHub;->usbSlot:Lio/github/ybshayu/ns/data/DataHub$Music;

    iget-object v3, p0, Lio/github/ybshayu/ns/data/DataHub;->usbClient:Lio/github/ybshayu/ns/binder/UsbMusicClient;

    invoke-virtual {v3}, Lio/github/ybshayu/ns/binder/UsbMusicClient;->positionMs()J

    move-result-wide v3

    iput-wide v3, v0, Lio/github/ybshayu/ns/data/DataHub$Music;->realPosMs:J

    .line 638
    iget-object v0, p0, Lio/github/ybshayu/ns/data/DataHub;->usbSlot:Lio/github/ybshayu/ns/data/DataHub$Music;

    iget-object v3, p0, Lio/github/ybshayu/ns/data/DataHub;->usbClient:Lio/github/ybshayu/ns/binder/UsbMusicClient;

    invoke-virtual {v3}, Lio/github/ybshayu/ns/binder/UsbMusicClient;->isPlaying()Z

    move-result v3

    iput-boolean v3, v0, Lio/github/ybshayu/ns/data/DataHub$Music;->playing:Z

    goto :goto_0

    .line 639
    :cond_4
    iget-object v0, p0, Lio/github/ybshayu/ns/data/DataHub;->usbSlot:Lio/github/ybshayu/ns/data/DataHub$Music;

    iget-object v0, v0, Lio/github/ybshayu/ns/data/DataHub$Music;->title:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_5

    .line 640
    iget-object v0, p0, Lio/github/ybshayu/ns/data/DataHub;->usbSlot:Lio/github/ybshayu/ns/data/DataHub$Music;

    iput-object v2, v0, Lio/github/ybshayu/ns/data/DataHub$Music;->title:Ljava/lang/String;

    .line 641
    iget-object v0, p0, Lio/github/ybshayu/ns/data/DataHub;->usbSlot:Lio/github/ybshayu/ns/data/DataHub$Music;

    iput-object v2, v0, Lio/github/ybshayu/ns/data/DataHub$Music;->artist:Ljava/lang/String;

    .line 642
    iget-object v0, p0, Lio/github/ybshayu/ns/data/DataHub;->usbSlot:Lio/github/ybshayu/ns/data/DataHub$Music;

    iput-object v2, v0, Lio/github/ybshayu/ns/data/DataHub$Music;->album:Ljava/lang/String;

    .line 643
    iget-object v0, p0, Lio/github/ybshayu/ns/data/DataHub;->usbSlot:Lio/github/ybshayu/ns/data/DataHub$Music;

    const-wide/16 v3, 0x0

    iput-wide v3, v0, Lio/github/ybshayu/ns/data/DataHub$Music;->durationMs:J

    .line 644
    iget-object v0, p0, Lio/github/ybshayu/ns/data/DataHub;->usbSlot:Lio/github/ybshayu/ns/data/DataHub$Music;

    const-wide/16 v3, -0x1

    iput-wide v3, v0, Lio/github/ybshayu/ns/data/DataHub$Music;->realPosMs:J

    .line 645
    iget-object v0, p0, Lio/github/ybshayu/ns/data/DataHub;->usbSlot:Lio/github/ybshayu/ns/data/DataHub$Music;

    const/4 v3, 0x0

    iput-boolean v3, v0, Lio/github/ybshayu/ns/data/DataHub$Music;->playing:Z

    .line 649
    :cond_5
    :goto_0
    iget-object v0, p0, Lio/github/ybshayu/ns/data/DataHub;->sourceClient:Lio/github/ybshayu/ns/binder/SourceClient;

    if-nez v0, :cond_6

    return-void

    .line 650
    :cond_6
    invoke-virtual {v0}, Lio/github/ybshayu/ns/binder/SourceClient;->current()I

    move-result v0

    .line 651
    if-gez v0, :cond_7

    return-void

    .line 652
    :cond_7
    iget v3, p0, Lio/github/ybshayu/ns/data/DataHub;->curSource:I

    if-ne v0, v3, :cond_8

    return-void

    .line 654
    :cond_8
    iget-object v3, p0, Lio/github/ybshayu/ns/data/DataHub;->now:Lio/github/ybshayu/ns/data/DataHub$Music;

    .line 655
    iput v0, p0, Lio/github/ybshayu/ns/data/DataHub;->curSource:I

    .line 656
    const/4 v4, 0x1

    if-eq v0, v4, :cond_a

    if-eq v0, v1, :cond_9

    .line 665
    iget-object v1, p0, Lio/github/ybshayu/ns/data/DataHub;->music:Lio/github/ybshayu/ns/data/DataHub$Music;

    iput-object v1, p0, Lio/github/ybshayu/ns/data/DataHub;->now:Lio/github/ybshayu/ns/data/DataHub$Music;

    goto :goto_1

    .line 662
    :cond_9
    iget-object v1, p0, Lio/github/ybshayu/ns/data/DataHub;->usbSlot:Lio/github/ybshayu/ns/data/DataHub$Music;

    iput-object v1, p0, Lio/github/ybshayu/ns/data/DataHub;->now:Lio/github/ybshayu/ns/data/DataHub$Music;

    .line 663
    goto :goto_1

    .line 658
    :cond_a
    iget-object v1, p0, Lio/github/ybshayu/ns/data/DataHub;->radioSlot:Lio/github/ybshayu/ns/data/DataHub$Music;

    iput-object v1, p0, Lio/github/ybshayu/ns/data/DataHub;->now:Lio/github/ybshayu/ns/data/DataHub$Music;

    .line 659
    iget-object v1, p0, Lio/github/ybshayu/ns/data/DataHub;->radioClient:Lio/github/ybshayu/ns/binder/RadioClient;

    if-eqz v1, :cond_b

    invoke-virtual {v1}, Lio/github/ybshayu/ns/binder/RadioClient;->refresh()Lio/github/ybshayu/ns/binder/RadioClient$RadioInfo;

    .line 668
    :cond_b
    :goto_1
    invoke-virtual {p0}, Lio/github/ybshayu/ns/data/DataHub;->fl()Lio/github/ybshayu/ns/diag/FlightLog;

    move-result-object v1

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "\u97f3\u6e90 -> "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v0}, Lio/github/ybshayu/ns/binder/SourceClient;->name(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 669
    iget-object v0, p0, Lio/github/ybshayu/ns/data/DataHub;->now:Lio/github/ybshayu/ns/data/DataHub$Music;

    if-eq v3, v0, :cond_c

    const-string v2, "\uff08\u89c6\u56fe\u5df2\u5207\u6362\uff09"

    :cond_c
    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 668
    const-string v2, "SRC"

    invoke-virtual {v1, v2, v0}, Lio/github/ybshayu/ns/diag/FlightLog;->log(Ljava/lang/String;Ljava/lang/String;)V

    .line 670
    iget-object v0, p0, Lio/github/ybshayu/ns/data/DataHub;->now:Lio/github/ybshayu/ns/data/DataHub$Music;

    if-eq v3, v0, :cond_d

    invoke-virtual {p0}, Lio/github/ybshayu/ns/data/DataHub;->notifyMusic()V

    .line 671
    :cond_d
    return-void
.end method

.method private btFail(Ljava/lang/Throwable;)V
    .locals 2

    .line 1085
    const/4 v0, 0x0

    iput-object v0, p0, Lio/github/ybshayu/ns/data/DataHub;->btMusic:Lio/github/ybshayu/ns/binder/BtMusicClient;

    .line 1086
    const/4 v0, 0x0

    iput v0, p0, Lio/github/ybshayu/ns/data/DataHub;->btRetryIdx:I

    .line 1087
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u6307\u4ee4\u5f02\u5e38: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lio/github/ybshayu/ns/data/DataHub;->scheduleBtRetry(Ljava/lang/String;)V

    .line 1088
    return-void
.end method

.method private connectBtMusic()V
    .locals 5

    .line 491
    iget-object v0, p0, Lio/github/ybshayu/ns/data/DataHub;->btMusic:Lio/github/ybshayu/ns/binder/BtMusicClient;

    if-eqz v0, :cond_0

    return-void

    .line 493
    :cond_0
    const/4 v0, 0x0

    :try_start_0
    new-instance v1, Lio/github/ybshayu/ns/data/DataHub$3;

    invoke-direct {v1, p0}, Lio/github/ybshayu/ns/data/DataHub$3;-><init>(Lio/github/ybshayu/ns/data/DataHub;)V

    invoke-static {v1}, Lio/github/ybshayu/ns/binder/BtMusicClient;->connect(Lio/github/ybshayu/ns/binder/BtMusicClient$Listener;)Lio/github/ybshayu/ns/binder/BtMusicClient;

    move-result-object v1

    iput-object v1, p0, Lio/github/ybshayu/ns/data/DataHub;->btMusic:Lio/github/ybshayu/ns/binder/BtMusicClient;

    .line 499
    if-nez v1, :cond_1

    .line 500
    const-string v1, "Binder \u672a\u5c31\u7eea\uff08\u670d\u52a1\u672a\u53d1\u5e03\uff09"

    invoke-direct {p0, v1}, Lio/github/ybshayu/ns/data/DataHub;->scheduleBtRetry(Ljava/lang/String;)V

    .line 501
    return-void

    .line 503
    :cond_1
    invoke-virtual {v1}, Lio/github/ybshayu/ns/binder/BtMusicClient;->register()Z

    move-result v1

    if-nez v1, :cond_2

    .line 504
    iput-object v0, p0, Lio/github/ybshayu/ns/data/DataHub;->btMusic:Lio/github/ybshayu/ns/binder/BtMusicClient;

    .line 505
    const-string v1, "Binder \u6ce8\u518c\u5931\u8d25"

    invoke-direct {p0, v1}, Lio/github/ybshayu/ns/data/DataHub;->scheduleBtRetry(Ljava/lang/String;)V

    .line 506
    return-void

    .line 508
    :cond_2
    const/4 v1, 0x0

    iput v1, p0, Lio/github/ybshayu/ns/data/DataHub;->btRetryIdx:I

    .line 509
    invoke-virtual {p0}, Lio/github/ybshayu/ns/data/DataHub;->fl()Lio/github/ybshayu/ns/diag/FlightLog;

    move-result-object v1

    const-string v2, "BTM"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Binder \u6ce8\u518c\u6210\u529f, connected="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, p0, Lio/github/ybshayu/ns/data/DataHub;->btMusic:Lio/github/ybshayu/ns/binder/BtMusicClient;

    invoke-virtual {v4}, Lio/github/ybshayu/ns/binder/BtMusicClient;->isConnected()Z

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Lio/github/ybshayu/ns/diag/FlightLog;->log(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 513
    goto :goto_0

    .line 510
    :catchall_0
    move-exception v1

    .line 511
    iput-object v0, p0, Lio/github/ybshayu/ns/data/DataHub;->btMusic:Lio/github/ybshayu/ns/binder/BtMusicClient;

    .line 512
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Binder \u8fde\u63a5\u5f02\u5e38: "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lio/github/ybshayu/ns/data/DataHub;->scheduleBtRetry(Ljava/lang/String;)V

    .line 514
    :goto_0
    return-void
.end method

.method private connectExtraSources()V
    .locals 4

    .line 539
    invoke-direct {p0}, Lio/github/ybshayu/ns/data/DataHub;->connectSource()V

    .line 540
    invoke-direct {p0}, Lio/github/ybshayu/ns/data/DataHub;->connectUsb()V

    .line 541
    invoke-direct {p0}, Lio/github/ybshayu/ns/data/DataHub;->connectRadio()V

    .line 542
    iget-object v0, p0, Lio/github/ybshayu/ns/data/DataHub;->main:Landroid/os/Handler;

    iget-object v1, p0, Lio/github/ybshayu/ns/data/DataHub;->arbTick:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 543
    iget-object v0, p0, Lio/github/ybshayu/ns/data/DataHub;->main:Landroid/os/Handler;

    iget-object v1, p0, Lio/github/ybshayu/ns/data/DataHub;->arbTick:Ljava/lang/Runnable;

    const-wide/16 v2, 0x3e8

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 544
    return-void
.end method

.method private connectRadio()V
    .locals 6

    .line 577
    iget-object v0, p0, Lio/github/ybshayu/ns/data/DataHub;->radioClient:Lio/github/ybshayu/ns/binder/RadioClient;

    if-eqz v0, :cond_0

    return-void

    .line 579
    :cond_0
    const/4 v0, 0x0

    :try_start_0
    new-instance v1, Lio/github/ybshayu/ns/data/DataHub$4;

    invoke-direct {v1, p0}, Lio/github/ybshayu/ns/data/DataHub$4;-><init>(Lio/github/ybshayu/ns/data/DataHub;)V

    invoke-static {v1}, Lio/github/ybshayu/ns/binder/RadioClient;->connect(Lio/github/ybshayu/ns/binder/RadioClient$Listener;)Lio/github/ybshayu/ns/binder/RadioClient;

    move-result-object v1

    .line 585
    if-eqz v1, :cond_1

    invoke-virtual {v1}, Lio/github/ybshayu/ns/binder/RadioClient;->register()Z

    move-result v2

    if-eqz v2, :cond_1

    .line 586
    iput-object v1, p0, Lio/github/ybshayu/ns/data/DataHub;->radioClient:Lio/github/ybshayu/ns/binder/RadioClient;

    .line 587
    invoke-virtual {p0}, Lio/github/ybshayu/ns/data/DataHub;->fl()Lio/github/ybshayu/ns/diag/FlightLog;

    move-result-object v2

    const-string v3, "RADIO"

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "binder \u6ce8\u518c\u6210\u529f manager="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Lio/github/ybshayu/ns/binder/RadioClient;->hasManager()Z

    move-result v1

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v3, v1}, Lio/github/ybshayu/ns/diag/FlightLog;->log(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    .line 589
    :cond_1
    iput-object v0, p0, Lio/github/ybshayu/ns/data/DataHub;->radioClient:Lio/github/ybshayu/ns/binder/RadioClient;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 593
    :goto_0
    goto :goto_1

    .line 591
    :catchall_0
    move-exception v1

    .line 592
    iput-object v0, p0, Lio/github/ybshayu/ns/data/DataHub;->radioClient:Lio/github/ybshayu/ns/binder/RadioClient;

    .line 594
    :goto_1
    return-void
.end method

.method private connectSource()V
    .locals 3

    .line 552
    iget-object v0, p0, Lio/github/ybshayu/ns/data/DataHub;->sourceClient:Lio/github/ybshayu/ns/binder/SourceClient;

    if-eqz v0, :cond_0

    return-void

    .line 554
    :cond_0
    :try_start_0
    invoke-static {}, Lio/github/ybshayu/ns/binder/SourceClient;->connect()Lio/github/ybshayu/ns/binder/SourceClient;

    move-result-object v0

    iput-object v0, p0, Lio/github/ybshayu/ns/data/DataHub;->sourceClient:Lio/github/ybshayu/ns/binder/SourceClient;

    .line 555
    if-eqz v0, :cond_1

    invoke-virtual {p0}, Lio/github/ybshayu/ns/data/DataHub;->fl()Lio/github/ybshayu/ns/diag/FlightLog;

    move-result-object v0

    const-string v1, "SRC"

    const-string v2, "ISource \u5df2\u8fde\u63a5"

    invoke-virtual {v0, v1, v2}, Lio/github/ybshayu/ns/diag/FlightLog;->log(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 558
    :cond_1
    goto :goto_0

    .line 556
    :catchall_0
    move-exception v0

    .line 557
    const/4 v0, 0x0

    iput-object v0, p0, Lio/github/ybshayu/ns/data/DataHub;->sourceClient:Lio/github/ybshayu/ns/binder/SourceClient;

    .line 559
    :goto_0
    return-void
.end method

.method private connectUsb()V
    .locals 4

    .line 562
    iget-object v0, p0, Lio/github/ybshayu/ns/data/DataHub;->usbClient:Lio/github/ybshayu/ns/binder/UsbMusicClient;

    if-eqz v0, :cond_0

    return-void

    .line 564
    :cond_0
    const/4 v0, 0x0

    :try_start_0
    invoke-static {}, Lio/github/ybshayu/ns/binder/UsbMusicClient;->connect()Lio/github/ybshayu/ns/binder/UsbMusicClient;

    move-result-object v1

    .line 565
    if-eqz v1, :cond_1

    invoke-virtual {v1}, Lio/github/ybshayu/ns/binder/UsbMusicClient;->register()Z

    move-result v2

    if-eqz v2, :cond_1

    .line 566
    iput-object v1, p0, Lio/github/ybshayu/ns/data/DataHub;->usbClient:Lio/github/ybshayu/ns/binder/UsbMusicClient;

    .line 567
    invoke-virtual {p0}, Lio/github/ybshayu/ns/data/DataHub;->fl()Lio/github/ybshayu/ns/diag/FlightLog;

    move-result-object v1

    const-string v2, "USB"

    const-string v3, "binder \u6ce8\u518c\u6210\u529f"

    invoke-virtual {v1, v2, v3}, Lio/github/ybshayu/ns/diag/FlightLog;->log(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    .line 569
    :cond_1
    iput-object v0, p0, Lio/github/ybshayu/ns/data/DataHub;->usbClient:Lio/github/ybshayu/ns/binder/UsbMusicClient;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 573
    :goto_0
    goto :goto_1

    .line 571
    :catchall_0
    move-exception v1

    .line 572
    iput-object v0, p0, Lio/github/ybshayu/ns/data/DataHub;->usbClient:Lio/github/ybshayu/ns/binder/UsbMusicClient;

    .line 574
    :goto_1
    return-void
.end method

.method private due(JJ)Z
    .locals 2

    .line 1896
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    sub-long/2addr v0, p1

    cmp-long p1, v0, p3

    if-ltz p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method private static fieldValue(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    .line 1038
    const/4 v0, 0x0

    if-nez p0, :cond_0

    return-object v0

    .line 1039
    :cond_0
    invoke-virtual {p0, p1}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v1

    .line 1040
    if-gez v1, :cond_1

    return-object v0

    .line 1041
    :cond_1
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p1

    add-int/2addr v1, p1

    .line 1042
    if-eqz p2, :cond_2

    invoke-virtual {p0, p2, v1}, Ljava/lang/String;->indexOf(Ljava/lang/String;I)I

    move-result p1

    goto :goto_0

    :cond_2
    const/4 p1, -0x1

    .line 1043
    :goto_0
    if-gez p1, :cond_3

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result p1

    .line 1044
    :cond_3
    invoke-virtual {p0, v1, p1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static freqText(ID)Ljava/lang/String;
    .locals 3

    .line 693
    const-wide/16 v0, 0x0

    cmpg-double v2, p1, v0

    if-gtz v2, :cond_0

    const-string p0, ""

    return-object p0

    .line 694
    :cond_0
    const/4 v0, 0x1

    if-eq p0, v0, :cond_2

    const/4 v1, 0x2

    if-ne p0, v1, :cond_1

    goto :goto_0

    .line 695
    :cond_1
    sget-object p0, Ljava/util/Locale;->US:Ljava/util/Locale;

    new-array v0, v0, [Ljava/lang/Object;

    const/4 v1, 0x0

    invoke-static {p1, p2}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object p1

    aput-object p1, v0, v1

    const-string p1, "%.1f"

    invoke-static {p0, p1, v0}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 694
    :cond_2
    :goto_0
    double-to-int p0, p1

    invoke-static {p0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static declared-synchronized get(Landroid/content/Context;)Lio/github/ybshayu/ns/data/DataHub;
    .locals 2

    const-class v0, Lio/github/ybshayu/ns/data/DataHub;

    monitor-enter v0

    .line 376
    :try_start_0
    sget-object v1, Lio/github/ybshayu/ns/data/DataHub;->sInstance:Lio/github/ybshayu/ns/data/DataHub;

    if-nez v1, :cond_0

    new-instance v1, Lio/github/ybshayu/ns/data/DataHub;

    invoke-direct {v1, p0}, Lio/github/ybshayu/ns/data/DataHub;-><init>(Landroid/content/Context;)V

    sput-object v1, Lio/github/ybshayu/ns/data/DataHub;->sInstance:Lio/github/ybshayu/ns/data/DataHub;

    .line 377
    :cond_0
    sget-object p0, Lio/github/ybshayu/ns/data/DataHub;->sInstance:Lio/github/ybshayu/ns/data/DataHub;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v0

    return-object p0

    .line 375
    :catchall_0
    move-exception p0

    monitor-exit v0

    throw p0
.end method

.method private handleBtEvent(Ljava/lang/String;Ljava/lang/String;)V
    .locals 8

    .line 992
    :try_start_0
    const-string v0, "syncBtMusicInfo"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    .line 994
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    .line 995
    iget-wide v2, p0, Lio/github/ybshayu/ns/data/DataHub;->lastBtLogAt:J
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    sub-long v2, v0, v2

    const-wide/16 v4, 0x2710

    const-string p1, "null"

    cmp-long v6, v2, v4

    if-lez v6, :cond_2

    .line 996
    :try_start_1
    iput-wide v0, p0, Lio/github/ybshayu/ns/data/DataHub;->lastBtLogAt:J

    .line 997
    invoke-virtual {p0}, Lio/github/ybshayu/ns/data/DataHub;->fl()Lio/github/ybshayu/ns/diag/FlightLog;

    move-result-object v0

    const-string v1, "BTM"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\u539f\u6587 "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-nez p2, :cond_0

    move-object v3, p1

    goto :goto_0

    .line 998
    :cond_0
    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v3

    const/16 v4, 0xa0

    if-le v3, v4, :cond_1

    const/4 v3, 0x0

    invoke-virtual {p2, v3, v4}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v3

    goto :goto_0

    :cond_1
    move-object v3, p2

    :goto_0
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 997
    invoke-virtual {v0, v1, v2}, Lio/github/ybshayu/ns/diag/FlightLog;->log(Ljava/lang/String;Ljava/lang/String;)V

    .line 1000
    :cond_2
    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_6

    if-nez p2, :cond_3

    goto :goto_1

    .line 1003
    :cond_3
    const-string p1, "name="

    const-string v0, " artist="

    invoke-static {p2, p1, v0}, Lio/github/ybshayu/ns/data/DataHub;->fieldValue(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 1004
    const-string v0, "artist="

    const-string v1, " album="

    invoke-static {p2, v0, v1}, Lio/github/ybshayu/ns/data/DataHub;->fieldValue(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 1005
    const-string v0, "album="

    const-string v1, " artwork="

    invoke-static {p2, v0, v1}, Lio/github/ybshayu/ns/data/DataHub;->fieldValue(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 1006
    if-eqz v3, :cond_4

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result p2

    if-lez p2, :cond_4

    .line 1007
    const/4 v4, 0x0

    const-wide/16 v6, 0x0

    move-object v2, p0

    invoke-virtual/range {v2 .. v7}, Lio/github/ybshayu/ns/data/DataHub;->updateTrack(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;J)V

    .line 1009
    :cond_4
    if-eqz p1, :cond_5

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p2

    if-lez p2, :cond_5

    .line 1010
    invoke-virtual {p0, p1}, Lio/github/ybshayu/ns/data/DataHub;->updateLyricLine(Ljava/lang/String;)V

    .line 1012
    :cond_5
    goto :goto_3

    .line 1000
    :cond_6
    :goto_1
    return-void

    .line 1012
    :cond_7
    const-string v0, "onPlaybackStateChanged"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_8

    .line 1013
    const-string p1, "state="

    invoke-static {p2, p1, v1}, Lio/github/ybshayu/ns/data/DataHub;->fieldValue(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 1014
    if-eqz p1, :cond_9

    .line 1015
    const-string p2, "1"

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    invoke-virtual {p0, p1}, Lio/github/ybshayu/ns/data/DataHub;->updatePlayStatus(Z)V

    goto :goto_2

    .line 1017
    :cond_8
    const-string v0, "onTrackProgress"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_9

    .line 1018
    const-string p1, "pos="

    const-string v0, " dur="

    invoke-static {p2, p1, v0}, Lio/github/ybshayu/ns/data/DataHub;->fieldValue(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 1019
    const-string v0, "dur="

    invoke-static {p2, v0, v1}, Lio/github/ybshayu/ns/data/DataHub;->fieldValue(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 1020
    if-eqz p1, :cond_a

    if-eqz p2, :cond_a

    .line 1022
    :try_start_2
    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v0

    .line 1023
    invoke-virtual {p2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide p1

    .line 1022
    invoke-virtual {p0, v0, v1, p1, p2}, Lio/github/ybshayu/ns/data/DataHub;->updateProgress(JJ)V
    :try_end_2
    .catch Ljava/lang/NumberFormatException; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 1025
    goto :goto_3

    .line 1024
    :catch_0
    move-exception p1

    goto :goto_3

    .line 1017
    :cond_9
    :goto_2
    nop

    .line 1029
    :cond_a
    :goto_3
    goto :goto_4

    .line 1028
    :catchall_0
    move-exception p1

    .line 1030
    :goto_4
    return-void
.end method

.method private healthCheck()V
    .locals 5

    .line 865
    iget-object v0, p0, Lio/github/ybshayu/ns/data/DataHub;->vehicleProvider:Lio/github/ybshayu/ns/data/VehicleProvider;

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eqz v0, :cond_0

    .line 866
    invoke-virtual {v0}, Lio/github/ybshayu/ns/data/VehicleProvider;->isBound()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    iget-object v3, p0, Lio/github/ybshayu/ns/data/DataHub;->vehicleRepair:Ljava/lang/Runnable;

    .line 865
    const-string v4, "com.hsae.auto.IBINDER_VEHICLE"

    invoke-direct {p0, v4, v0, v3}, Lio/github/ybshayu/ns/data/DataHub;->watch(Ljava/lang/String;ZLjava/lang/Runnable;)V

    .line 867
    iget-object v0, p0, Lio/github/ybshayu/ns/data/DataHub;->airProvider:Lio/github/ybshayu/ns/data/AirProvider;

    if-eqz v0, :cond_1

    .line 868
    invoke-virtual {v0}, Lio/github/ybshayu/ns/data/AirProvider;->isBound()Z

    move-result v0

    if-eqz v0, :cond_1

    const/4 v0, 0x1

    goto :goto_1

    :cond_1
    const/4 v0, 0x0

    :goto_1
    iget-object v3, p0, Lio/github/ybshayu/ns/data/DataHub;->airRepair:Ljava/lang/Runnable;

    .line 867
    const-string v4, "com.hsae.auto.IBINDER_AIR"

    invoke-direct {p0, v4, v0, v3}, Lio/github/ybshayu/ns/data/DataHub;->watch(Ljava/lang/String;ZLjava/lang/Runnable;)V

    .line 869
    iget-object v0, p0, Lio/github/ybshayu/ns/data/DataHub;->diagnoseProvider:Lio/github/ybshayu/ns/data/DiagnoseProvider;

    if-eqz v0, :cond_2

    .line 870
    invoke-virtual {v0}, Lio/github/ybshayu/ns/data/DiagnoseProvider;->isBound()Z

    move-result v0

    if-eqz v0, :cond_2

    const/4 v0, 0x1

    goto :goto_2

    :cond_2
    const/4 v0, 0x0

    :goto_2
    iget-object v3, p0, Lio/github/ybshayu/ns/data/DataHub;->diagnoseRepair:Ljava/lang/Runnable;

    .line 869
    const-string v4, "com.hsae.auto.IBINDER_DIAGNOSE"

    invoke-direct {p0, v4, v0, v3}, Lio/github/ybshayu/ns/data/DataHub;->watch(Ljava/lang/String;ZLjava/lang/Runnable;)V

    .line 871
    iget-object v0, p0, Lio/github/ybshayu/ns/data/DataHub;->settingsProvider:Lio/github/ybshayu/ns/data/SettingsProvider;

    if-eqz v0, :cond_3

    .line 872
    invoke-virtual {v0}, Lio/github/ybshayu/ns/data/SettingsProvider;->isBound()Z

    move-result v0

    if-eqz v0, :cond_3

    const/4 v0, 0x1

    goto :goto_3

    :cond_3
    const/4 v0, 0x0

    :goto_3
    iget-object v3, p0, Lio/github/ybshayu/ns/data/DataHub;->settingsRepair:Ljava/lang/Runnable;

    .line 871
    const-string v4, "com.hsae.auto.IBINDER_SETTINGS"

    invoke-direct {p0, v4, v0, v3}, Lio/github/ybshayu/ns/data/DataHub;->watch(Ljava/lang/String;ZLjava/lang/Runnable;)V

    .line 873
    iget-object v0, p0, Lio/github/ybshayu/ns/data/DataHub;->btMusic:Lio/github/ybshayu/ns/binder/BtMusicClient;

    if-eqz v0, :cond_4

    goto :goto_4

    :cond_4
    const/4 v1, 0x0

    :goto_4
    iget-object v0, p0, Lio/github/ybshayu/ns/data/DataHub;->btRepair:Ljava/lang/Runnable;

    const-string v2, "com.hsae.auto.IBINDER_BT_MUSIC_MANAGER"

    invoke-direct {p0, v2, v1, v0}, Lio/github/ybshayu/ns/data/DataHub;->watch(Ljava/lang/String;ZLjava/lang/Runnable;)V

    .line 874
    return-void
.end method

.method private static n(Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 1900
    if-nez p0, :cond_0

    const-string p0, ""

    :cond_0
    return-object p0
.end method

.method private report(Lio/github/ybshayu/ns/data/DataHub$DiagCallback;Ljava/lang/String;)V
    .locals 4

    .line 766
    invoke-virtual {p0}, Lio/github/ybshayu/ns/data/DataHub;->fl()Lio/github/ybshayu/ns/diag/FlightLog;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u97f3\u6e90\u81ea\u68c0: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v3, "DIAG"

    invoke-virtual {v0, v3, v1}, Lio/github/ybshayu/ns/diag/FlightLog;->log(Ljava/lang/String;Ljava/lang/String;)V

    .line 767
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "SRCDIAG"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 768
    if-eqz p1, :cond_0

    invoke-interface {p1, p2}, Lio/github/ybshayu/ns/data/DataHub$DiagCallback;->onResult(Ljava/lang/String;)V

    .line 769
    :cond_0
    return-void
.end method

.method private scheduleBtRetry(Ljava/lang/String;)V
    .locals 6

    .line 518
    sget-object v0, Lio/github/ybshayu/ns/data/DataHub;->BT_RETRY_DELAYS:[J

    iget v1, p0, Lio/github/ybshayu/ns/data/DataHub;->btRetryIdx:I

    array-length v2, v0

    add-int/lit8 v2, v2, -0x1

    invoke-static {v1, v2}, Ljava/lang/Math;->min(II)I

    move-result v1

    aget-wide v1, v0, v1

    .line 519
    iget v0, p0, Lio/github/ybshayu/ns/data/DataHub;->btRetryIdx:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lio/github/ybshayu/ns/data/DataHub;->btRetryIdx:I

    .line 520
    invoke-virtual {p0}, Lio/github/ybshayu/ns/data/DataHub;->fl()Lio/github/ybshayu/ns/diag/FlightLog;

    move-result-object v0

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " \u2192 "

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-wide/16 v4, 0x3e8

    div-long v4, v1, v4

    invoke-virtual {v3, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string p1, "s \u540e\u91cd\u8bd5\uff08\u7b2c "

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget p1, p0, Lio/github/ybshayu/ns/data/DataHub;->btRetryIdx:I

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " \u6b21\uff09"

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v3, "BTM"

    invoke-virtual {v0, v3, p1}, Lio/github/ybshayu/ns/diag/FlightLog;->log(Ljava/lang/String;Ljava/lang/String;)V

    .line 523
    iget-object p1, p0, Lio/github/ybshayu/ns/data/DataHub;->main:Landroid/os/Handler;

    iget-object v0, p0, Lio/github/ybshayu/ns/data/DataHub;->btRetryTask:Ljava/lang/Runnable;

    invoke-virtual {p1, v0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 524
    iget-object p1, p0, Lio/github/ybshayu/ns/data/DataHub;->main:Landroid/os/Handler;

    iget-object v0, p0, Lio/github/ybshayu/ns/data/DataHub;->btRetryTask:Ljava/lang/Runnable;

    invoke-virtual {p1, v0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 525
    return-void
.end method

.method private static trimTmc([Lio/github/ybshayu/ns/data/DataHub$TmcSeg;II)[Lio/github/ybshayu/ns/data/DataHub$TmcSeg;
    .locals 10

    .line 1398
    if-eqz p0, :cond_9

    array-length v0, p0

    if-nez v0, :cond_0

    goto/16 :goto_4

    .line 1399
    :cond_0
    if-lez p1, :cond_8

    if-ltz p2, :cond_8

    if-lt p2, p1, :cond_1

    goto/16 :goto_3

    .line 1400
    :cond_1
    sub-int/2addr p1, p2

    .line 1401
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 1402
    nop

    .line 1403
    array-length v1, p0

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    :goto_0
    const/4 v5, 0x1

    if-ge v3, v1, :cond_4

    aget-object v6, p0, v3

    .line 1404
    iget v7, v6, Lio/github/ybshayu/ns/data/DataHub$TmcSeg;->distance:I

    invoke-static {v2, v7}, Ljava/lang/Math;->max(II)I

    move-result v7

    .line 1405
    nop

    .line 1406
    add-int/2addr v7, v4

    .line 1407
    nop

    .line 1408
    if-gt v7, p1, :cond_2

    goto :goto_1

    .line 1409
    :cond_2
    invoke-static {v4, p1}, Ljava/lang/Math;->max(II)I

    move-result v4

    sub-int v4, v7, v4

    .line 1410
    if-gtz v4, :cond_3

    goto :goto_1

    .line 1411
    :cond_3
    new-instance v8, Lio/github/ybshayu/ns/data/DataHub$TmcSeg;

    invoke-direct {v8}, Lio/github/ybshayu/ns/data/DataHub$TmcSeg;-><init>()V

    .line 1412
    iget v9, v6, Lio/github/ybshayu/ns/data/DataHub$TmcSeg;->number:I

    iput v9, v8, Lio/github/ybshayu/ns/data/DataHub$TmcSeg;->number:I

    .line 1413
    iget v6, v6, Lio/github/ybshayu/ns/data/DataHub$TmcSeg;->status:I

    iput v6, v8, Lio/github/ybshayu/ns/data/DataHub$TmcSeg;->status:I

    .line 1414
    iput v4, v8, Lio/github/ybshayu/ns/data/DataHub$TmcSeg;->distance:I

    .line 1415
    int-to-float v4, v4

    const/high16 v6, 0x42c80000    # 100.0f

    mul-float v4, v4, v6

    int-to-float v6, p2

    div-float/2addr v4, v6

    invoke-static {v4}, Ljava/lang/Math;->round(F)I

    move-result v4

    invoke-static {v5, v4}, Ljava/lang/Math;->max(II)I

    move-result v4

    iput v4, v8, Lio/github/ybshayu/ns/data/DataHub$TmcSeg;->percent:I

    .line 1416
    invoke-virtual {v0, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 1403
    :goto_1
    add-int/lit8 v3, v3, 0x1

    move v4, v7

    goto :goto_0

    .line 1418
    :cond_4
    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result p0

    if-eqz p0, :cond_5

    new-array p0, v2, [Lio/github/ybshayu/ns/data/DataHub$TmcSeg;

    return-object p0

    .line 1419
    :cond_5
    nop

    .line 1420
    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p0

    const/4 p1, 0x0

    :goto_2
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_6

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lio/github/ybshayu/ns/data/DataHub$TmcSeg;

    iget p2, p2, Lio/github/ybshayu/ns/data/DataHub$TmcSeg;->percent:I

    add-int/2addr p1, p2

    goto :goto_2

    .line 1421
    :cond_6
    if-lez p1, :cond_7

    const/16 p0, 0x64

    if-eq p1, p0, :cond_7

    .line 1422
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result p2

    sub-int/2addr p2, v5

    invoke-virtual {v0, p2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lio/github/ybshayu/ns/data/DataHub$TmcSeg;

    .line 1423
    iget v1, p2, Lio/github/ybshayu/ns/data/DataHub$TmcSeg;->percent:I

    sub-int/2addr p0, p1

    add-int/2addr v1, p0

    invoke-static {v5, v1}, Ljava/lang/Math;->max(II)I

    move-result p0

    iput p0, p2, Lio/github/ybshayu/ns/data/DataHub$TmcSeg;->percent:I

    .line 1425
    :cond_7
    new-array p0, v2, [Lio/github/ybshayu/ns/data/DataHub$TmcSeg;

    invoke-virtual {v0, p0}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object p0

    check-cast p0, [Lio/github/ybshayu/ns/data/DataHub$TmcSeg;

    return-object p0

    .line 1399
    :cond_8
    :goto_3
    return-object p0

    .line 1398
    :cond_9
    :goto_4
    return-object p0
.end method

.method private watch(Ljava/lang/String;ZLjava/lang/Runnable;)V
    .locals 9

    .line 926
    invoke-static {p1}, Lio/github/ybshayu/ns/HsaeService;->get(Ljava/lang/String;)Landroid/os/IBinder;

    move-result-object v0

    .line 927
    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eqz v0, :cond_0

    invoke-static {p1}, Lio/github/ybshayu/ns/HsaeService;->isAlive(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_0

    const/4 v3, 0x1

    goto :goto_0

    :cond_0
    const/4 v3, 0x0

    .line 929
    :goto_0
    const-string v4, "HLT"

    if-nez v3, :cond_2

    .line 932
    if-eqz p2, :cond_1

    .line 933
    invoke-interface {p3}, Ljava/lang/Runnable;->run()V

    .line 934
    invoke-virtual {p0}, Lio/github/ybshayu/ns/data/DataHub;->fl()Lio/github/ybshayu/ns/diag/FlightLog;

    move-result-object p2

    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " \u670d\u52a1\u6d88\u5931 \u2192 \u65ad\u5f00\uff0c\u7b49\u5f85\u6062\u590d"

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p2, v4, p3}, Lio/github/ybshayu/ns/diag/FlightLog;->log(Ljava/lang/String;Ljava/lang/String;)V

    .line 936
    :cond_1
    iget-object p2, p0, Lio/github/ybshayu/ns/data/DataHub;->boundBinder:Ljava/util/Map;

    invoke-interface {p2, p1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 937
    return-void

    .line 940
    :cond_2
    iget-object v3, p0, Lio/github/ybshayu/ns/data/DataHub;->boundBinder:Ljava/util/Map;

    invoke-interface {v3, p1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/os/IBinder;

    .line 941
    if-eqz v3, :cond_3

    if-eq v3, v0, :cond_3

    goto :goto_1

    :cond_3
    const/4 v1, 0x0

    .line 942
    :goto_1
    if-eqz p2, :cond_4

    if-eqz v1, :cond_8

    .line 943
    :cond_4
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v2

    .line 944
    iget-object v0, p0, Lio/github/ybshayu/ns/data/DataHub;->lastRepairMs:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Long;

    .line 945
    if-eqz v0, :cond_5

    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    move-result-wide v5

    sub-long v5, v2, v5

    const-wide/32 v7, 0xea60

    cmp-long v0, v5, v7

    if-gez v0, :cond_5

    return-void

    .line 946
    :cond_5
    iget-object v0, p0, Lio/github/ybshayu/ns/data/DataHub;->lastRepairMs:Ljava/util/Map;

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    invoke-interface {v0, p1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 947
    invoke-interface {p3}, Ljava/lang/Runnable;->run()V

    .line 948
    invoke-virtual {p0}, Lio/github/ybshayu/ns/data/DataHub;->fl()Lio/github/ybshayu/ns/diag/FlightLog;

    move-result-object p3

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 949
    if-eqz v1, :cond_6

    const-string p1, " \u670d\u52a1\u91cd\u542f\uff08binder \u53d8\u4e86\uff09\u2192 \u91cd\u8fde"

    goto :goto_2

    .line 950
    :cond_6
    if-eqz p2, :cond_7

    const-string p1, " \u8fde\u63a5\u4e22\u5931 \u2192 \u91cd\u8fde"

    goto :goto_2

    :cond_7
    const-string p1, " \u670d\u52a1\u5728\u4f46\u672a\u8fde\u63a5 \u2192 \u8865\u8fde"

    :goto_2
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 948
    invoke-virtual {p3, v4, p1}, Lio/github/ybshayu/ns/diag/FlightLog;->log(Ljava/lang/String;Ljava/lang/String;)V

    .line 952
    :cond_8
    return-void
.end method


# virtual methods
.method public addAirListener(Lio/github/ybshayu/ns/data/DataHub$AirListener;)V
    .locals 1

    .line 1806
    if-eqz p1, :cond_0

    iget-object v0, p0, Lio/github/ybshayu/ns/data/DataHub;->airLs:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {v0, p1}, Ljava/util/concurrent/CopyOnWriteArrayList;->addIfAbsent(Ljava/lang/Object;)Z

    :cond_0
    return-void
.end method

.method public addCarListener(Lio/github/ybshayu/ns/data/DataHub$CarListener;)V
    .locals 1

    .line 1228
    if-eqz p1, :cond_0

    iget-object v0, p0, Lio/github/ybshayu/ns/data/DataHub;->carLs:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {v0, p1}, Ljava/util/concurrent/CopyOnWriteArrayList;->addIfAbsent(Ljava/lang/Object;)Z

    :cond_0
    return-void
.end method

.method public addConnListener(Lio/github/ybshayu/ns/data/DataHub$ConnListener;)V
    .locals 1

    .line 1230
    if-eqz p1, :cond_0

    iget-object v0, p0, Lio/github/ybshayu/ns/data/DataHub;->connLs:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {v0, p1}, Ljava/util/concurrent/CopyOnWriteArrayList;->addIfAbsent(Ljava/lang/Object;)Z

    :cond_0
    return-void
.end method

.method public addMusicListener(Lio/github/ybshayu/ns/data/DataHub$MusicListener;)V
    .locals 1

    .line 1226
    if-eqz p1, :cond_0

    iget-object v0, p0, Lio/github/ybshayu/ns/data/DataHub;->musicLs:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {v0, p1}, Ljava/util/concurrent/CopyOnWriteArrayList;->addIfAbsent(Ljava/lang/Object;)Z

    :cond_0
    return-void
.end method

.method public addNavListener(Lio/github/ybshayu/ns/data/DataHub$NavListener;)V
    .locals 1

    .line 1224
    if-eqz p1, :cond_0

    iget-object v0, p0, Lio/github/ybshayu/ns/data/DataHub;->navLs:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {v0, p1}, Ljava/util/concurrent/CopyOnWriteArrayList;->addIfAbsent(Ljava/lang/Object;)Z

    :cond_0
    return-void
.end method

.method public addWeatherListener(Lio/github/ybshayu/ns/data/DataHub$WeatherListener;)V
    .locals 1

    .line 1820
    if-eqz p1, :cond_0

    iget-object v0, p0, Lio/github/ybshayu/ns/data/DataHub;->weatherLs:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {v0, p1}, Ljava/util/concurrent/CopyOnWriteArrayList;->addIfAbsent(Ljava/lang/Object;)Z

    :cond_0
    return-void
.end method

.method public air()Lio/github/ybshayu/ns/data/AirProvider;
    .locals 1

    .line 1787
    iget-object v0, p0, Lio/github/ybshayu/ns/data/DataHub;->airProvider:Lio/github/ybshayu/ns/data/AirProvider;

    return-object v0
.end method

.method public cameraVisible()Z
    .locals 1

    .line 1708
    invoke-virtual {p0}, Lio/github/ybshayu/ns/data/DataHub;->driving()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lio/github/ybshayu/ns/data/DataHub;->guide:Lio/github/ybshayu/ns/data/DataHub$Guide;

    invoke-virtual {v0}, Lio/github/ybshayu/ns/data/DataHub$Guide;->cameraFresh()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public clearNavigation()V
    .locals 6

    .line 1546
    iget-object v0, p0, Lio/github/ybshayu/ns/data/DataHub;->guide:Lio/github/ybshayu/ns/data/DataHub$Guide;

    monitor-enter v0

    .line 1547
    :try_start_0
    iget-object v1, p0, Lio/github/ybshayu/ns/data/DataHub;->guide:Lio/github/ybshayu/ns/data/DataHub$Guide;

    const/4 v2, -0x1

    iput v2, v1, Lio/github/ybshayu/ns/data/DataHub$Guide;->icon:I

    .line 1548
    iget-object v1, p0, Lio/github/ybshayu/ns/data/DataHub;->guide:Lio/github/ybshayu/ns/data/DataHub$Guide;

    iput v2, v1, Lio/github/ybshayu/ns/data/DataHub$Guide;->newIcon:I

    .line 1549
    iget-object v1, p0, Lio/github/ybshayu/ns/data/DataHub;->guide:Lio/github/ybshayu/ns/data/DataHub$Guide;

    iput v2, v1, Lio/github/ybshayu/ns/data/DataHub$Guide;->nextNextIcon:I

    .line 1550
    iget-object v1, p0, Lio/github/ybshayu/ns/data/DataHub;->guide:Lio/github/ybshayu/ns/data/DataHub$Guide;

    iput v2, v1, Lio/github/ybshayu/ns/data/DataHub$Guide;->segRemainDis:I

    .line 1551
    iget-object v1, p0, Lio/github/ybshayu/ns/data/DataHub;->guide:Lio/github/ybshayu/ns/data/DataHub$Guide;

    iput v2, v1, Lio/github/ybshayu/ns/data/DataHub$Guide;->segRemainTime:I

    .line 1552
    iget-object v1, p0, Lio/github/ybshayu/ns/data/DataHub;->guide:Lio/github/ybshayu/ns/data/DataHub$Guide;

    iput v2, v1, Lio/github/ybshayu/ns/data/DataHub$Guide;->routeRemainDis:I

    .line 1553
    iget-object v1, p0, Lio/github/ybshayu/ns/data/DataHub;->guide:Lio/github/ybshayu/ns/data/DataHub$Guide;

    iput v2, v1, Lio/github/ybshayu/ns/data/DataHub$Guide;->routeRemainTime:I

    .line 1554
    iget-object v1, p0, Lio/github/ybshayu/ns/data/DataHub;->guide:Lio/github/ybshayu/ns/data/DataHub$Guide;

    iput v2, v1, Lio/github/ybshayu/ns/data/DataHub$Guide;->routeAllDis:I

    .line 1555
    iget-object v1, p0, Lio/github/ybshayu/ns/data/DataHub;->guide:Lio/github/ybshayu/ns/data/DataHub$Guide;

    iput v2, v1, Lio/github/ybshayu/ns/data/DataHub$Guide;->routeAllTime:I

    .line 1556
    iget-object v1, p0, Lio/github/ybshayu/ns/data/DataHub;->guide:Lio/github/ybshayu/ns/data/DataHub$Guide;

    const/4 v3, 0x0

    iput v3, v1, Lio/github/ybshayu/ns/data/DataHub$Guide;->roundaboutNum:I

    .line 1557
    iget-object v1, p0, Lio/github/ybshayu/ns/data/DataHub;->guide:Lio/github/ybshayu/ns/data/DataHub$Guide;

    iput v2, v1, Lio/github/ybshayu/ns/data/DataHub$Guide;->amapState:I

    .line 1558
    iget-object v1, p0, Lio/github/ybshayu/ns/data/DataHub;->guide:Lio/github/ybshayu/ns/data/DataHub$Guide;

    const-wide/16 v4, 0x0

    iput-wide v4, v1, Lio/github/ybshayu/ns/data/DataHub$Guide;->updatedMs:J

    .line 1559
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1560
    invoke-virtual {p0}, Lio/github/ybshayu/ns/data/DataHub;->clearTrafficLight()V

    .line 1562
    new-array v0, v3, [Lio/github/ybshayu/ns/data/DataHub$Lane;

    iput-object v0, p0, Lio/github/ybshayu/ns/data/DataHub;->lanes:[Lio/github/ybshayu/ns/data/DataHub$Lane;

    .line 1563
    const-string v0, ""

    iput-object v0, p0, Lio/github/ybshayu/ns/data/DataHub;->laneCurRoad:Ljava/lang/String;

    .line 1564
    const-string v0, ""

    iput-object v0, p0, Lio/github/ybshayu/ns/data/DataHub;->laneNextRoad:Ljava/lang/String;

    .line 1565
    invoke-virtual {p0}, Lio/github/ybshayu/ns/data/DataHub;->notifyNav()V

    .line 1566
    return-void

    .line 1559
    :catchall_0
    move-exception v1

    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v1
.end method

.method public clearTrafficLight()V
    .locals 5

    .line 1326
    iget-object v0, p0, Lio/github/ybshayu/ns/data/DataHub;->tl:Lio/github/ybshayu/ns/data/DataHub$TrafficLight;

    monitor-enter v0

    .line 1327
    :try_start_0
    iget-object v1, p0, Lio/github/ybshayu/ns/data/DataHub;->tl:Lio/github/ybshayu/ns/data/DataHub$TrafficLight;

    const/16 v2, -0x63

    iput v2, v1, Lio/github/ybshayu/ns/data/DataHub$TrafficLight;->status:I

    .line 1328
    iget-object v1, p0, Lio/github/ybshayu/ns/data/DataHub;->tl:Lio/github/ybshayu/ns/data/DataHub$TrafficLight;

    const/4 v3, 0x0

    iput v3, v1, Lio/github/ybshayu/ns/data/DataHub$TrafficLight;->redLeft:I

    .line 1329
    iget-object v1, p0, Lio/github/ybshayu/ns/data/DataHub;->tl:Lio/github/ybshayu/ns/data/DataHub$TrafficLight;

    iput v3, v1, Lio/github/ybshayu/ns/data/DataHub$TrafficLight;->greenLast:I

    .line 1330
    iget-object v1, p0, Lio/github/ybshayu/ns/data/DataHub;->tl:Lio/github/ybshayu/ns/data/DataHub$TrafficLight;

    iput v3, v1, Lio/github/ybshayu/ns/data/DataHub$TrafficLight;->dir:I

    .line 1331
    iget-object v1, p0, Lio/github/ybshayu/ns/data/DataHub;->tl:Lio/github/ybshayu/ns/data/DataHub$TrafficLight;

    const-wide/16 v3, 0x0

    iput-wide v3, v1, Lio/github/ybshayu/ns/data/DataHub$TrafficLight;->updatedMs:J

    .line 1332
    iget-object v1, p0, Lio/github/ybshayu/ns/data/DataHub;->tl:Lio/github/ybshayu/ns/data/DataHub$TrafficLight;

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v3

    iput-wide v3, v1, Lio/github/ybshayu/ns/data/DataHub$TrafficLight;->clearedAt:J

    .line 1333
    iput v2, p0, Lio/github/ybshayu/ns/data/DataHub;->tlPrevStatus:I

    .line 1334
    monitor-exit v0

    .line 1335
    return-void

    .line 1334
    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method public connectivity()Lio/github/ybshayu/ns/data/ConnectivityProvider;
    .locals 1

    .line 1783
    iget-object v0, p0, Lio/github/ybshayu/ns/data/DataHub;->connectivity:Lio/github/ybshayu/ns/data/ConnectivityProvider;

    return-object v0
.end method

.method public consumeLyricLine()V
    .locals 3

    .line 1049
    iget-object v0, p0, Lio/github/ybshayu/ns/data/DataHub;->music:Lio/github/ybshayu/ns/data/DataHub$Music;

    monitor-enter v0

    .line 1050
    :try_start_0
    iget-object v1, p0, Lio/github/ybshayu/ns/data/DataHub;->music:Lio/github/ybshayu/ns/data/DataHub$Music;

    const-string v2, ""

    iput-object v2, v1, Lio/github/ybshayu/ns/data/DataHub$Music;->lyricLine:Ljava/lang/String;

    .line 1051
    monitor-exit v0

    .line 1052
    return-void

    .line 1051
    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method public countKeyType(I)V
    .locals 4

    .line 454
    iget-object v0, p0, Lio/github/ybshayu/ns/data/DataHub;->keyTypeCounts:Ljava/util/HashMap;

    monitor-enter v0

    .line 455
    :try_start_0
    iget-object v1, p0, Lio/github/ybshayu/ns/data/DataHub;->keyTypeCounts:Ljava/util/HashMap;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    .line 456
    iget-object v2, p0, Lio/github/ybshayu/ns/data/DataHub;->keyTypeCounts:Ljava/util/HashMap;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    .line 457
    const/4 v3, 0x1

    if-nez v1, :cond_0

    const/4 v1, 0x1

    goto :goto_0

    :cond_0
    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    add-int/2addr v1, v3

    :goto_0
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    .line 456
    invoke-virtual {v2, p1, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 458
    iget p1, p0, Lio/github/ybshayu/ns/data/DataHub;->anaviTotal:I

    add-int/2addr p1, v3

    iput p1, p0, Lio/github/ybshayu/ns/data/DataHub;->anaviTotal:I

    .line 459
    monitor-exit v0

    .line 460
    return-void

    .line 459
    :catchall_0
    move-exception p1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method

.method public cruising()Z
    .locals 2

    .line 1664
    invoke-virtual {p0}, Lio/github/ybshayu/ns/data/DataHub;->navState()I

    move-result v0

    const/4 v1, 0x2

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public currentSource()I
    .locals 1

    .line 700
    iget v0, p0, Lio/github/ybshayu/ns/data/DataHub;->curSource:I

    return v0
.end method

.method public debugForceSource(I)V
    .locals 12

    .line 789
    const-wide/16 v0, -0x1

    const/4 v2, 0x3

    const/4 v3, 0x1

    if-ne p1, v3, :cond_0

    .line 790
    iget-object p1, p0, Lio/github/ybshayu/ns/data/DataHub;->radioSlot:Lio/github/ybshayu/ns/data/DataHub$Music;

    iput v3, p1, Lio/github/ybshayu/ns/data/DataHub$Music;->source:I

    .line 791
    iget-object p1, p0, Lio/github/ybshayu/ns/data/DataHub;->radioSlot:Lio/github/ybshayu/ns/data/DataHub$Music;

    iput v2, p1, Lio/github/ybshayu/ns/data/DataHub$Music;->band:I

    .line 792
    iget-object p1, p0, Lio/github/ybshayu/ns/data/DataHub;->radioSlot:Lio/github/ybshayu/ns/data/DataHub$Music;

    const-wide v4, 0x4056a00000000000L    # 90.5

    iput-wide v4, p1, Lio/github/ybshayu/ns/data/DataHub$Music;->freq:D

    .line 793
    iget-object p1, p0, Lio/github/ybshayu/ns/data/DataHub;->radioSlot:Lio/github/ybshayu/ns/data/DataHub$Music;

    iput-boolean v3, p1, Lio/github/ybshayu/ns/data/DataHub$Music;->stereo:Z

    .line 794
    iget-object p1, p0, Lio/github/ybshayu/ns/data/DataHub;->radioSlot:Lio/github/ybshayu/ns/data/DataHub$Music;

    const-wide/16 v4, 0x4

    iput-wide v4, p1, Lio/github/ybshayu/ns/data/DataHub$Music;->presetIndex:J

    .line 795
    iget-object p1, p0, Lio/github/ybshayu/ns/data/DataHub;->radioSlot:Lio/github/ybshayu/ns/data/DataHub$Music;

    const-string v2, "90.5"

    iput-object v2, p1, Lio/github/ybshayu/ns/data/DataHub$Music;->title:Ljava/lang/String;

    .line 796
    iget-object p1, p0, Lio/github/ybshayu/ns/data/DataHub;->radioSlot:Lio/github/ybshayu/ns/data/DataHub$Music;

    const-string v2, "FM1"

    iput-object v2, p1, Lio/github/ybshayu/ns/data/DataHub$Music;->artist:Ljava/lang/String;

    .line 797
    iget-object p1, p0, Lio/github/ybshayu/ns/data/DataHub;->radioSlot:Lio/github/ybshayu/ns/data/DataHub$Music;

    const-string v2, "\u7acb\u4f53\u58f0"

    iput-object v2, p1, Lio/github/ybshayu/ns/data/DataHub$Music;->album:Ljava/lang/String;

    .line 798
    iget-object p1, p0, Lio/github/ybshayu/ns/data/DataHub;->radioSlot:Lio/github/ybshayu/ns/data/DataHub$Music;

    iput-wide v0, p1, Lio/github/ybshayu/ns/data/DataHub$Music;->realPosMs:J

    .line 799
    iget-object p1, p0, Lio/github/ybshayu/ns/data/DataHub;->radioSlot:Lio/github/ybshayu/ns/data/DataHub$Music;

    iput-boolean v3, p1, Lio/github/ybshayu/ns/data/DataHub$Music;->playing:Z

    .line 800
    iget-object p1, p0, Lio/github/ybshayu/ns/data/DataHub;->radioSlot:Lio/github/ybshayu/ns/data/DataHub$Music;

    iput-object p1, p0, Lio/github/ybshayu/ns/data/DataHub;->now:Lio/github/ybshayu/ns/data/DataHub$Music;

    .line 801
    iput v3, p0, Lio/github/ybshayu/ns/data/DataHub;->curSource:I

    goto :goto_0

    .line 802
    :cond_0
    const-wide/32 v4, 0x14438

    const-wide/32 v6, 0x48440

    const-string v8, "\u4e50\u4ebalive"

    const-string v9, "GAI"

    const-string v10, "\u82e6\u884c\u50e7 (Live)"

    const/4 v11, 0x2

    if-ne p1, v11, :cond_1

    .line 803
    iget-object p1, p0, Lio/github/ybshayu/ns/data/DataHub;->usbSlot:Lio/github/ybshayu/ns/data/DataHub$Music;

    iput v11, p1, Lio/github/ybshayu/ns/data/DataHub$Music;->source:I

    .line 804
    iget-object p1, p0, Lio/github/ybshayu/ns/data/DataHub;->usbSlot:Lio/github/ybshayu/ns/data/DataHub$Music;

    iput-object v10, p1, Lio/github/ybshayu/ns/data/DataHub$Music;->title:Ljava/lang/String;

    .line 805
    iget-object p1, p0, Lio/github/ybshayu/ns/data/DataHub;->usbSlot:Lio/github/ybshayu/ns/data/DataHub$Music;

    iput-object v9, p1, Lio/github/ybshayu/ns/data/DataHub$Music;->artist:Ljava/lang/String;

    .line 806
    iget-object p1, p0, Lio/github/ybshayu/ns/data/DataHub;->usbSlot:Lio/github/ybshayu/ns/data/DataHub$Music;

    iput-object v8, p1, Lio/github/ybshayu/ns/data/DataHub$Music;->album:Ljava/lang/String;

    .line 807
    iget-object p1, p0, Lio/github/ybshayu/ns/data/DataHub;->usbSlot:Lio/github/ybshayu/ns/data/DataHub$Music;

    iput-wide v6, p1, Lio/github/ybshayu/ns/data/DataHub$Music;->durationMs:J

    .line 808
    iget-object p1, p0, Lio/github/ybshayu/ns/data/DataHub;->usbSlot:Lio/github/ybshayu/ns/data/DataHub$Music;

    iput-wide v4, p1, Lio/github/ybshayu/ns/data/DataHub$Music;->realPosMs:J

    .line 809
    iget-object p1, p0, Lio/github/ybshayu/ns/data/DataHub;->usbSlot:Lio/github/ybshayu/ns/data/DataHub$Music;

    iput-boolean v3, p1, Lio/github/ybshayu/ns/data/DataHub$Music;->playing:Z

    .line 810
    iget-object p1, p0, Lio/github/ybshayu/ns/data/DataHub;->usbSlot:Lio/github/ybshayu/ns/data/DataHub$Music;

    iput-object p1, p0, Lio/github/ybshayu/ns/data/DataHub;->now:Lio/github/ybshayu/ns/data/DataHub$Music;

    .line 811
    iput v11, p0, Lio/github/ybshayu/ns/data/DataHub;->curSource:I

    goto :goto_0

    .line 812
    :cond_1
    const/4 v11, 0x4

    if-ne p1, v2, :cond_2

    .line 815
    iget-object p1, p0, Lio/github/ybshayu/ns/data/DataHub;->music:Lio/github/ybshayu/ns/data/DataHub$Music;

    iput v11, p1, Lio/github/ybshayu/ns/data/DataHub$Music;->source:I

    .line 816
    iget-object p1, p0, Lio/github/ybshayu/ns/data/DataHub;->music:Lio/github/ybshayu/ns/data/DataHub$Music;

    iput-object v10, p1, Lio/github/ybshayu/ns/data/DataHub$Music;->title:Ljava/lang/String;

    .line 817
    iget-object p1, p0, Lio/github/ybshayu/ns/data/DataHub;->music:Lio/github/ybshayu/ns/data/DataHub$Music;

    iput-object v9, p1, Lio/github/ybshayu/ns/data/DataHub$Music;->artist:Ljava/lang/String;

    .line 818
    iget-object p1, p0, Lio/github/ybshayu/ns/data/DataHub;->music:Lio/github/ybshayu/ns/data/DataHub$Music;

    iput-object v8, p1, Lio/github/ybshayu/ns/data/DataHub$Music;->album:Ljava/lang/String;

    .line 819
    iget-object p1, p0, Lio/github/ybshayu/ns/data/DataHub;->music:Lio/github/ybshayu/ns/data/DataHub$Music;

    const-string v2, "\u6211\u8981\u7a7f\u8d8a\u8fd9\u7247\u6c99\u6f20"

    iput-object v2, p1, Lio/github/ybshayu/ns/data/DataHub$Music;->lyricLine:Ljava/lang/String;

    .line 820
    iget-object p1, p0, Lio/github/ybshayu/ns/data/DataHub;->music:Lio/github/ybshayu/ns/data/DataHub$Music;

    iput-wide v6, p1, Lio/github/ybshayu/ns/data/DataHub$Music;->durationMs:J

    .line 821
    iget-object p1, p0, Lio/github/ybshayu/ns/data/DataHub;->music:Lio/github/ybshayu/ns/data/DataHub$Music;

    iput-wide v4, p1, Lio/github/ybshayu/ns/data/DataHub$Music;->playedMs:J

    .line 822
    iget-object p1, p0, Lio/github/ybshayu/ns/data/DataHub;->music:Lio/github/ybshayu/ns/data/DataHub$Music;

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v4

    iput-wide v4, p1, Lio/github/ybshayu/ns/data/DataHub$Music;->trackStartMs:J

    .line 823
    iget-object p1, p0, Lio/github/ybshayu/ns/data/DataHub;->music:Lio/github/ybshayu/ns/data/DataHub$Music;

    iput-boolean v3, p1, Lio/github/ybshayu/ns/data/DataHub$Music;->playing:Z

    .line 824
    iget-object p1, p0, Lio/github/ybshayu/ns/data/DataHub;->music:Lio/github/ybshayu/ns/data/DataHub$Music;

    iput-wide v0, p1, Lio/github/ybshayu/ns/data/DataHub$Music;->realPosMs:J

    .line 825
    iget-object p1, p0, Lio/github/ybshayu/ns/data/DataHub;->music:Lio/github/ybshayu/ns/data/DataHub$Music;

    iput-object p1, p0, Lio/github/ybshayu/ns/data/DataHub;->now:Lio/github/ybshayu/ns/data/DataHub$Music;

    .line 826
    iput v11, p0, Lio/github/ybshayu/ns/data/DataHub;->curSource:I

    goto :goto_0

    .line 828
    :cond_2
    iget-object p1, p0, Lio/github/ybshayu/ns/data/DataHub;->music:Lio/github/ybshayu/ns/data/DataHub$Music;

    iput-object p1, p0, Lio/github/ybshayu/ns/data/DataHub;->now:Lio/github/ybshayu/ns/data/DataHub$Music;

    .line 829
    iput v11, p0, Lio/github/ybshayu/ns/data/DataHub;->curSource:I

    .line 831
    :goto_0
    invoke-virtual {p0}, Lio/github/ybshayu/ns/data/DataHub;->notifyMusic()V

    .line 832
    return-void
.end method

.method public diagRadioNext(Lio/github/ybshayu/ns/data/DataHub$DiagCallback;)V
    .locals 8

    .line 723
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 724
    const-string v1, "\u6e90="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lio/github/ybshayu/ns/data/DataHub;->curSource:I

    invoke-static {v1}, Lio/github/ybshayu/ns/binder/SourceClient;->name(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 725
    const-string v1, " radio="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lio/github/ybshayu/ns/data/DataHub;->radioClient:Lio/github/ybshayu/ns/binder/RadioClient;

    const-string v2, "\u6709"

    const-string v3, "\u65e0"

    if-eqz v1, :cond_0

    move-object v1, v2

    goto :goto_0

    :cond_0
    move-object v1, v3

    :goto_0
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 726
    const-string v1, " usb="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lio/github/ybshayu/ns/data/DataHub;->usbClient:Lio/github/ybshayu/ns/binder/UsbMusicClient;

    if-eqz v1, :cond_1

    move-object v1, v2

    goto :goto_1

    :cond_1
    move-object v1, v3

    :goto_1
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 727
    const-string v1, " src="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lio/github/ybshayu/ns/data/DataHub;->sourceClient:Lio/github/ybshayu/ns/binder/SourceClient;

    if-eqz v1, :cond_2

    goto :goto_2

    :cond_2
    move-object v2, v3

    :goto_2
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 729
    iget-object v1, p0, Lio/github/ybshayu/ns/data/DataHub;->radioClient:Lio/github/ybshayu/ns/binder/RadioClient;

    if-nez v1, :cond_3

    .line 730
    const-string v1, " \u00b7 \u6536\u97f3\u673a binder \u672a\u8fde\uff0c\u6d4b\u4e0d\u4e86"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 731
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, p1, v0}, Lio/github/ybshayu/ns/data/DataHub;->report(Lio/github/ybshayu/ns/data/DataHub$DiagCallback;Ljava/lang/String;)V

    .line 732
    return-void

    .line 734
    :cond_3
    iget v1, p0, Lio/github/ybshayu/ns/data/DataHub;->curSource:I

    const/4 v2, 0x1

    if-eq v1, v2, :cond_4

    .line 735
    const-string v1, " \u00b7 \u5f53\u524d\u4e0d\u662f FM\uff0c\u5148\u7528\u65b9\u63a7\u5207\u5230\u6536\u97f3\u673a\u518d\u70b9"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 736
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, p1, v0}, Lio/github/ybshayu/ns/data/DataHub;->report(Lio/github/ybshayu/ns/data/DataHub$DiagCallback;Ljava/lang/String;)V

    .line 737
    return-void

    .line 740
    :cond_4
    iget-object v1, p0, Lio/github/ybshayu/ns/data/DataHub;->radioSlot:Lio/github/ybshayu/ns/data/DataHub$Music;

    iget v4, v1, Lio/github/ybshayu/ns/data/DataHub$Music;->band:I

    .line 741
    iget-object v1, p0, Lio/github/ybshayu/ns/data/DataHub;->radioSlot:Lio/github/ybshayu/ns/data/DataHub$Music;

    iget-wide v5, v1, Lio/github/ybshayu/ns/data/DataHub$Music;->freq:D

    .line 742
    iget-object v1, p0, Lio/github/ybshayu/ns/data/DataHub;->radioClient:Lio/github/ybshayu/ns/binder/RadioClient;

    invoke-virtual {v1}, Lio/github/ybshayu/ns/binder/RadioClient;->next()Z

    move-result v1

    .line 743
    const-string v2, " \u00b7 next()="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    .line 744
    const-string v1, " \u00b7 \u5207\u524d="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v4, v5, v6}, Lio/github/ybshayu/ns/data/DataHub;->freqText(ID)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v4}, Lio/github/ybshayu/ns/binder/RadioClient;->bandName(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 746
    invoke-virtual {p0}, Lio/github/ybshayu/ns/data/DataHub;->fl()Lio/github/ybshayu/ns/diag/FlightLog;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\u97f3\u6e90\u81ea\u68c0 \u5f00\u59cb: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v7, "DIAG"

    invoke-virtual {v1, v7, v2}, Lio/github/ybshayu/ns/diag/FlightLog;->log(Ljava/lang/String;Ljava/lang/String;)V

    .line 747
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "SRCDIAG"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 749
    iget-object v0, p0, Lio/github/ybshayu/ns/data/DataHub;->main:Landroid/os/Handler;

    new-instance v1, Lio/github/ybshayu/ns/data/DataHub$6;

    move-object v2, v1

    move-object v3, p0

    move-object v7, p1

    invoke-direct/range {v2 .. v7}, Lio/github/ybshayu/ns/data/DataHub$6;-><init>(Lio/github/ybshayu/ns/data/DataHub;IDLio/github/ybshayu/ns/data/DataHub$DiagCallback;)V

    const-wide/16 v2, 0x9c4

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 762
    return-void
.end method

.method public diagnose()Lio/github/ybshayu/ns/data/DiagnoseProvider;
    .locals 1

    .line 1791
    iget-object v0, p0, Lio/github/ybshayu/ns/data/DataHub;->diagnoseProvider:Lio/github/ybshayu/ns/data/DiagnoseProvider;

    return-object v0
.end method

.method public driving()Z
    .locals 1

    .line 1669
    invoke-virtual {p0}, Lio/github/ybshayu/ns/data/DataHub;->navState()I

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method fl()Lio/github/ybshayu/ns/diag/FlightLog;
    .locals 1

    .line 1833
    iget-object v0, p0, Lio/github/ybshayu/ns/data/DataHub;->ctx:Landroid/content/Context;

    invoke-static {v0}, Lio/github/ybshayu/ns/diag/FlightLog;->get(Landroid/content/Context;)Lio/github/ybshayu/ns/diag/FlightLog;

    move-result-object v0

    return-object v0
.end method

.method public healthSnapshot()[Lio/github/ybshayu/ns/data/Health$Item;
    .locals 5

    .line 959
    sget-object v0, Lio/github/ybshayu/ns/data/Health;->BINDERS:[Lio/github/ybshayu/ns/data/Health$Item;

    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_0

    aget-object v3, v0, v2

    .line 960
    iget-object v4, v3, Lio/github/ybshayu/ns/data/Health$Item;->service:Ljava/lang/String;

    invoke-static {v4}, Lio/github/ybshayu/ns/HsaeService;->isAlive(Ljava/lang/String;)Z

    move-result v4

    iput-boolean v4, v3, Lio/github/ybshayu/ns/data/Health$Item;->up:Z

    .line 961
    iget-object v4, v3, Lio/github/ybshayu/ns/data/Health$Item;->service:Ljava/lang/String;

    invoke-virtual {p0, v4}, Lio/github/ybshayu/ns/data/DataHub;->isBound(Ljava/lang/String;)Z

    move-result v4

    iput-boolean v4, v3, Lio/github/ybshayu/ns/data/Health$Item;->bound:Z

    .line 959
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 963
    :cond_0
    sget-object v0, Lio/github/ybshayu/ns/data/Health;->BINDERS:[Lio/github/ybshayu/ns/data/Health$Item;

    return-object v0
.end method

.method public isBound(Ljava/lang/String;)Z
    .locals 3

    .line 968
    const-string v0, "com.hsae.auto.IBINDER_VEHICLE"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eqz v0, :cond_1

    .line 969
    iget-object p1, p0, Lio/github/ybshayu/ns/data/DataHub;->vehicleProvider:Lio/github/ybshayu/ns/data/VehicleProvider;

    if-eqz p1, :cond_0

    invoke-virtual {p1}, Lio/github/ybshayu/ns/data/VehicleProvider;->isBound()Z

    move-result p1

    if-eqz p1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    return v1

    .line 971
    :cond_1
    const-string v0, "com.hsae.auto.IBINDER_AIR"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 972
    iget-object p1, p0, Lio/github/ybshayu/ns/data/DataHub;->airProvider:Lio/github/ybshayu/ns/data/AirProvider;

    if-eqz p1, :cond_2

    invoke-virtual {p1}, Lio/github/ybshayu/ns/data/AirProvider;->isBound()Z

    move-result p1

    if-eqz p1, :cond_2

    goto :goto_1

    :cond_2
    const/4 v1, 0x0

    :goto_1
    return v1

    .line 974
    :cond_3
    const-string v0, "com.hsae.auto.IBINDER_DIAGNOSE"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_5

    .line 975
    iget-object p1, p0, Lio/github/ybshayu/ns/data/DataHub;->diagnoseProvider:Lio/github/ybshayu/ns/data/DiagnoseProvider;

    if-eqz p1, :cond_4

    invoke-virtual {p1}, Lio/github/ybshayu/ns/data/DiagnoseProvider;->isBound()Z

    move-result p1

    if-eqz p1, :cond_4

    goto :goto_2

    :cond_4
    const/4 v1, 0x0

    :goto_2
    return v1

    .line 977
    :cond_5
    const-string v0, "com.hsae.auto.IBINDER_SETTINGS"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    .line 978
    iget-object p1, p0, Lio/github/ybshayu/ns/data/DataHub;->settingsProvider:Lio/github/ybshayu/ns/data/SettingsProvider;

    if-eqz p1, :cond_6

    invoke-virtual {p1}, Lio/github/ybshayu/ns/data/SettingsProvider;->isBound()Z

    move-result p1

    if-eqz p1, :cond_6

    goto :goto_3

    :cond_6
    const/4 v1, 0x0

    :goto_3
    return v1

    .line 980
    :cond_7
    const-string v0, "com.hsae.auto.IBINDER_HMI"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_8

    .line 982
    return v2

    .line 984
    :cond_8
    const-string v0, "com.hsae.auto.IBINDER_BT_MUSIC_MANAGER"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_a

    .line 985
    iget-object p1, p0, Lio/github/ybshayu/ns/data/DataHub;->btMusic:Lio/github/ybshayu/ns/binder/BtMusicClient;

    if-eqz p1, :cond_9

    goto :goto_4

    :cond_9
    const/4 v1, 0x0

    :goto_4
    return v1

    .line 987
    :cond_a
    return v2
.end method

.method public isBtMusicConnected()Z
    .locals 1

    .line 1066
    iget-object v0, p0, Lio/github/ybshayu/ns/data/DataHub;->btMusic:Lio/github/ybshayu/ns/binder/BtMusicClient;

    if-eqz v0, :cond_0

    .line 1068
    :try_start_0
    invoke-virtual {v0}, Lio/github/ybshayu/ns/binder/BtMusicClient;->isConnected()Z

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return v0

    .line 1069
    :catchall_0
    move-exception v0

    .line 1072
    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public laneLive(Z)Z
    .locals 6

    .line 1623
    iget-object v0, p0, Lio/github/ybshayu/ns/data/DataHub;->lanes:[Lio/github/ybshayu/ns/data/DataHub$Lane;

    .line 1624
    const/4 v1, 0x0

    if-eqz v0, :cond_5

    array-length v2, v0

    if-nez v2, :cond_0

    goto :goto_0

    .line 1625
    :cond_0
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v2

    aget-object v0, v0, v1

    iget-wide v4, v0, Lio/github/ybshayu/ns/data/DataHub$Lane;->updatedMs:J

    sub-long/2addr v2, v4

    .line 1626
    const/4 v0, 0x1

    if-eqz p1, :cond_3

    .line 1627
    const-wide/32 v4, 0x493e0

    cmp-long p1, v2, v4

    if-lez p1, :cond_1

    return v1

    .line 1628
    :cond_1
    iget-object p1, p0, Lio/github/ybshayu/ns/data/DataHub;->guide:Lio/github/ybshayu/ns/data/DataHub$Guide;

    iget-object p1, p1, Lio/github/ybshayu/ns/data/DataHub$Guide;->nextRoad:Ljava/lang/String;

    .line 1629
    iget-object v2, p0, Lio/github/ybshayu/ns/data/DataHub;->laneNextRoad:Ljava/lang/String;

    if-eqz v2, :cond_2

    iget-object v2, p0, Lio/github/ybshayu/ns/data/DataHub;->laneNextRoad:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v2

    if-lez v2, :cond_2

    if-eqz p1, :cond_2

    .line 1630
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v2

    if-lez v2, :cond_2

    iget-object v2, p0, Lio/github/ybshayu/ns/data/DataHub;->laneNextRoad:Ljava/lang/String;

    .line 1631
    invoke-virtual {v2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_2

    .line 1632
    return v1

    .line 1634
    :cond_2
    return v0

    .line 1636
    :cond_3
    const-wide/32 v4, 0x1d4c0

    cmp-long p1, v2, v4

    if-gez p1, :cond_4

    const/4 v1, 0x1

    :cond_4
    return v1

    .line 1624
    :cond_5
    :goto_0
    return v1
.end method

.method public laneVisible()Z
    .locals 1

    .line 1674
    invoke-virtual {p0}, Lio/github/ybshayu/ns/data/DataHub;->driving()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lio/github/ybshayu/ns/data/DataHub;->navigating()Z

    move-result v0

    invoke-virtual {p0, v0}, Lio/github/ybshayu/ns/data/DataHub;->laneLive(Z)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public lightThemeActive()Z
    .locals 1

    .line 1889
    iget-boolean v0, p0, Lio/github/ybshayu/ns/data/DataHub;->lightNightKnown:Z

    return v0
.end method

.method public logPublic(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    .line 1838
    invoke-virtual {p0}, Lio/github/ybshayu/ns/data/DataHub;->fl()Lio/github/ybshayu/ns/diag/FlightLog;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Lio/github/ybshayu/ns/diag/FlightLog;->log(Ljava/lang/String;Ljava/lang/String;)V

    .line 1839
    return-void
.end method

.method public musicNext()V
    .locals 5

    .line 1131
    iget v0, p0, Lio/github/ybshayu/ns/data/DataHub;->curSource:I

    const-string v1, "\u5df2\u8fde\u63a5"

    const-string v2, "\u672a\u8fde\u63a5"

    const-string v3, "\u6307\u4ee4 next, binder="

    const/4 v4, 0x1

    if-ne v0, v4, :cond_2

    .line 1132
    invoke-virtual {p0}, Lio/github/ybshayu/ns/data/DataHub;->fl()Lio/github/ybshayu/ns/diag/FlightLog;

    move-result-object v0

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lio/github/ybshayu/ns/data/DataHub;->radioClient:Lio/github/ybshayu/ns/binder/RadioClient;

    if-eqz v3, :cond_0

    goto :goto_0

    :cond_0
    move-object v1, v2

    :goto_0
    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "RADIO"

    invoke-virtual {v0, v2, v1}, Lio/github/ybshayu/ns/diag/FlightLog;->log(Ljava/lang/String;Ljava/lang/String;)V

    .line 1133
    iget-object v0, p0, Lio/github/ybshayu/ns/data/DataHub;->radioClient:Lio/github/ybshayu/ns/binder/RadioClient;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Lio/github/ybshayu/ns/binder/RadioClient;->next()Z

    .line 1134
    :cond_1
    return-void

    .line 1136
    :cond_2
    const/4 v4, 0x2

    if-ne v0, v4, :cond_5

    .line 1137
    invoke-virtual {p0}, Lio/github/ybshayu/ns/data/DataHub;->fl()Lio/github/ybshayu/ns/diag/FlightLog;

    move-result-object v0

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lio/github/ybshayu/ns/data/DataHub;->usbClient:Lio/github/ybshayu/ns/binder/UsbMusicClient;

    if-eqz v3, :cond_3

    goto :goto_1

    :cond_3
    move-object v1, v2

    :goto_1
    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "USB"

    invoke-virtual {v0, v2, v1}, Lio/github/ybshayu/ns/diag/FlightLog;->log(Ljava/lang/String;Ljava/lang/String;)V

    .line 1138
    iget-object v0, p0, Lio/github/ybshayu/ns/data/DataHub;->usbClient:Lio/github/ybshayu/ns/binder/UsbMusicClient;

    if-eqz v0, :cond_4

    invoke-virtual {v0}, Lio/github/ybshayu/ns/binder/UsbMusicClient;->next()V

    .line 1139
    :cond_4
    return-void

    .line 1141
    :cond_5
    invoke-virtual {p0}, Lio/github/ybshayu/ns/data/DataHub;->fl()Lio/github/ybshayu/ns/diag/FlightLog;

    move-result-object v0

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lio/github/ybshayu/ns/data/DataHub;->btMusic:Lio/github/ybshayu/ns/binder/BtMusicClient;

    if-eqz v3, :cond_6

    goto :goto_2

    :cond_6
    move-object v1, v2

    :goto_2
    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "BTM"

    invoke-virtual {v0, v2, v1}, Lio/github/ybshayu/ns/diag/FlightLog;->log(Ljava/lang/String;Ljava/lang/String;)V

    .line 1142
    iget-object v0, p0, Lio/github/ybshayu/ns/data/DataHub;->btMusic:Lio/github/ybshayu/ns/binder/BtMusicClient;

    if-nez v0, :cond_7

    return-void

    .line 1144
    :cond_7
    :try_start_0
    invoke-virtual {v0}, Lio/github/ybshayu/ns/binder/BtMusicClient;->next()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1147
    goto :goto_3

    .line 1145
    :catchall_0
    move-exception v0

    .line 1146
    invoke-direct {p0, v0}, Lio/github/ybshayu/ns/data/DataHub;->btFail(Ljava/lang/Throwable;)V

    .line 1148
    :goto_3
    return-void
.end method

.method public musicPause()V
    .locals 3

    .line 1101
    invoke-virtual {p0}, Lio/github/ybshayu/ns/data/DataHub;->fl()Lio/github/ybshayu/ns/diag/FlightLog;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u6307\u4ee4 pause, binder="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lio/github/ybshayu/ns/data/DataHub;->btMusic:Lio/github/ybshayu/ns/binder/BtMusicClient;

    if-eqz v2, :cond_0

    const-string v2, "\u5df2\u8fde\u63a5"

    goto :goto_0

    :cond_0
    const-string v2, "\u672a\u8fde\u63a5"

    :goto_0
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "BTM"

    invoke-virtual {v0, v2, v1}, Lio/github/ybshayu/ns/diag/FlightLog;->log(Ljava/lang/String;Ljava/lang/String;)V

    .line 1102
    iget-object v0, p0, Lio/github/ybshayu/ns/data/DataHub;->btMusic:Lio/github/ybshayu/ns/binder/BtMusicClient;

    if-nez v0, :cond_1

    return-void

    .line 1104
    :cond_1
    :try_start_0
    invoke-virtual {v0}, Lio/github/ybshayu/ns/binder/BtMusicClient;->pause()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1107
    goto :goto_1

    .line 1105
    :catchall_0
    move-exception v0

    .line 1106
    invoke-direct {p0, v0}, Lio/github/ybshayu/ns/data/DataHub;->btFail(Ljava/lang/Throwable;)V

    .line 1108
    :goto_1
    return-void
.end method

.method public musicPlay()V
    .locals 3

    .line 1091
    invoke-virtual {p0}, Lio/github/ybshayu/ns/data/DataHub;->fl()Lio/github/ybshayu/ns/diag/FlightLog;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u6307\u4ee4 play, binder="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lio/github/ybshayu/ns/data/DataHub;->btMusic:Lio/github/ybshayu/ns/binder/BtMusicClient;

    if-eqz v2, :cond_0

    const-string v2, "\u5df2\u8fde\u63a5"

    goto :goto_0

    :cond_0
    const-string v2, "\u672a\u8fde\u63a5"

    :goto_0
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "BTM"

    invoke-virtual {v0, v2, v1}, Lio/github/ybshayu/ns/diag/FlightLog;->log(Ljava/lang/String;Ljava/lang/String;)V

    .line 1092
    iget-object v0, p0, Lio/github/ybshayu/ns/data/DataHub;->btMusic:Lio/github/ybshayu/ns/binder/BtMusicClient;

    if-nez v0, :cond_1

    return-void

    .line 1094
    :cond_1
    :try_start_0
    invoke-virtual {v0}, Lio/github/ybshayu/ns/binder/BtMusicClient;->play()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1097
    goto :goto_1

    .line 1095
    :catchall_0
    move-exception v0

    .line 1096
    invoke-direct {p0, v0}, Lio/github/ybshayu/ns/data/DataHub;->btFail(Ljava/lang/Throwable;)V

    .line 1098
    :goto_1
    return-void
.end method

.method public musicPlayPause()V
    .locals 6

    .line 1151
    iget v0, p0, Lio/github/ybshayu/ns/data/DataHub;->curSource:I

    const-string v1, "\u64ad\u653e"

    const-string v2, "\u6682\u505c"

    const-string v3, "\u6307\u4ee4 playPause -> "

    const/4 v4, 0x1

    if-ne v0, v4, :cond_3

    .line 1152
    iget-object v0, p0, Lio/github/ybshayu/ns/data/DataHub;->radioClient:Lio/github/ybshayu/ns/binder/RadioClient;

    if-nez v0, :cond_0

    return-void

    .line 1153
    :cond_0
    iget-boolean v5, p0, Lio/github/ybshayu/ns/data/DataHub;->radioPlaying:Z

    if-eqz v5, :cond_1

    .line 1154
    invoke-virtual {v0}, Lio/github/ybshayu/ns/binder/RadioClient;->pause()V

    .line 1155
    const/4 v0, 0x0

    iput-boolean v0, p0, Lio/github/ybshayu/ns/data/DataHub;->radioPlaying:Z

    goto :goto_0

    .line 1157
    :cond_1
    invoke-virtual {v0}, Lio/github/ybshayu/ns/binder/RadioClient;->play()V

    .line 1158
    iput-boolean v4, p0, Lio/github/ybshayu/ns/data/DataHub;->radioPlaying:Z

    .line 1160
    :goto_0
    iget-object v0, p0, Lio/github/ybshayu/ns/data/DataHub;->radioSlot:Lio/github/ybshayu/ns/data/DataHub$Music;

    iget-boolean v4, p0, Lio/github/ybshayu/ns/data/DataHub;->radioPlaying:Z

    iput-boolean v4, v0, Lio/github/ybshayu/ns/data/DataHub$Music;->playing:Z

    .line 1161
    invoke-virtual {p0}, Lio/github/ybshayu/ns/data/DataHub;->fl()Lio/github/ybshayu/ns/diag/FlightLog;

    move-result-object v0

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v3, p0, Lio/github/ybshayu/ns/data/DataHub;->radioPlaying:Z

    if-eqz v3, :cond_2

    goto :goto_1

    :cond_2
    move-object v1, v2

    :goto_1
    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "RADIO"

    invoke-virtual {v0, v2, v1}, Lio/github/ybshayu/ns/diag/FlightLog;->log(Ljava/lang/String;Ljava/lang/String;)V

    .line 1162
    return-void

    .line 1164
    :cond_3
    const/4 v4, 0x2

    if-ne v0, v4, :cond_7

    .line 1165
    iget-object v0, p0, Lio/github/ybshayu/ns/data/DataHub;->usbClient:Lio/github/ybshayu/ns/binder/UsbMusicClient;

    if-nez v0, :cond_4

    return-void

    .line 1166
    :cond_4
    invoke-virtual {v0}, Lio/github/ybshayu/ns/binder/UsbMusicClient;->isPlaying()Z

    move-result v0

    .line 1167
    iget-object v4, p0, Lio/github/ybshayu/ns/data/DataHub;->usbClient:Lio/github/ybshayu/ns/binder/UsbMusicClient;

    if-eqz v0, :cond_5

    invoke-virtual {v4}, Lio/github/ybshayu/ns/binder/UsbMusicClient;->pause()V

    goto :goto_2

    :cond_5
    invoke-virtual {v4}, Lio/github/ybshayu/ns/binder/UsbMusicClient;->play()V

    .line 1168
    :goto_2
    invoke-virtual {p0}, Lio/github/ybshayu/ns/data/DataHub;->fl()Lio/github/ybshayu/ns/diag/FlightLog;

    move-result-object v4

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-eqz v0, :cond_6

    move-object v1, v2

    :cond_6
    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "USB"

    invoke-virtual {v4, v1, v0}, Lio/github/ybshayu/ns/diag/FlightLog;->log(Ljava/lang/String;Ljava/lang/String;)V

    .line 1169
    return-void

    .line 1171
    :cond_7
    iget-object v0, p0, Lio/github/ybshayu/ns/data/DataHub;->music:Lio/github/ybshayu/ns/data/DataHub$Music;

    iget-boolean v0, v0, Lio/github/ybshayu/ns/data/DataHub$Music;->playing:Z

    .line 1172
    if-eqz v0, :cond_8

    invoke-virtual {p0}, Lio/github/ybshayu/ns/data/DataHub;->musicPause()V

    goto :goto_3

    :cond_8
    invoke-virtual {p0}, Lio/github/ybshayu/ns/data/DataHub;->musicPlay()V

    .line 1173
    :goto_3
    return-void
.end method

.method public musicPrev()V
    .locals 5

    .line 1111
    iget v0, p0, Lio/github/ybshayu/ns/data/DataHub;->curSource:I

    const-string v1, "\u5df2\u8fde\u63a5"

    const-string v2, "\u672a\u8fde\u63a5"

    const-string v3, "\u6307\u4ee4 prev, binder="

    const/4 v4, 0x1

    if-ne v0, v4, :cond_2

    .line 1112
    invoke-virtual {p0}, Lio/github/ybshayu/ns/data/DataHub;->fl()Lio/github/ybshayu/ns/diag/FlightLog;

    move-result-object v0

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lio/github/ybshayu/ns/data/DataHub;->radioClient:Lio/github/ybshayu/ns/binder/RadioClient;

    if-eqz v3, :cond_0

    goto :goto_0

    :cond_0
    move-object v1, v2

    :goto_0
    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "RADIO"

    invoke-virtual {v0, v2, v1}, Lio/github/ybshayu/ns/diag/FlightLog;->log(Ljava/lang/String;Ljava/lang/String;)V

    .line 1113
    iget-object v0, p0, Lio/github/ybshayu/ns/data/DataHub;->radioClient:Lio/github/ybshayu/ns/binder/RadioClient;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Lio/github/ybshayu/ns/binder/RadioClient;->prev()Z

    .line 1114
    :cond_1
    return-void

    .line 1116
    :cond_2
    const/4 v4, 0x2

    if-ne v0, v4, :cond_5

    .line 1117
    invoke-virtual {p0}, Lio/github/ybshayu/ns/data/DataHub;->fl()Lio/github/ybshayu/ns/diag/FlightLog;

    move-result-object v0

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lio/github/ybshayu/ns/data/DataHub;->usbClient:Lio/github/ybshayu/ns/binder/UsbMusicClient;

    if-eqz v3, :cond_3

    goto :goto_1

    :cond_3
    move-object v1, v2

    :goto_1
    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "USB"

    invoke-virtual {v0, v2, v1}, Lio/github/ybshayu/ns/diag/FlightLog;->log(Ljava/lang/String;Ljava/lang/String;)V

    .line 1118
    iget-object v0, p0, Lio/github/ybshayu/ns/data/DataHub;->usbClient:Lio/github/ybshayu/ns/binder/UsbMusicClient;

    if-eqz v0, :cond_4

    invoke-virtual {v0}, Lio/github/ybshayu/ns/binder/UsbMusicClient;->prev()V

    .line 1119
    :cond_4
    return-void

    .line 1121
    :cond_5
    invoke-virtual {p0}, Lio/github/ybshayu/ns/data/DataHub;->fl()Lio/github/ybshayu/ns/diag/FlightLog;

    move-result-object v0

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lio/github/ybshayu/ns/data/DataHub;->btMusic:Lio/github/ybshayu/ns/binder/BtMusicClient;

    if-eqz v3, :cond_6

    goto :goto_2

    :cond_6
    move-object v1, v2

    :goto_2
    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "BTM"

    invoke-virtual {v0, v2, v1}, Lio/github/ybshayu/ns/diag/FlightLog;->log(Ljava/lang/String;Ljava/lang/String;)V

    .line 1122
    iget-object v0, p0, Lio/github/ybshayu/ns/data/DataHub;->btMusic:Lio/github/ybshayu/ns/binder/BtMusicClient;

    if-nez v0, :cond_7

    return-void

    .line 1124
    :cond_7
    :try_start_0
    invoke-virtual {v0}, Lio/github/ybshayu/ns/binder/BtMusicClient;->prev()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1127
    goto :goto_3

    .line 1125
    :catchall_0
    move-exception v0

    .line 1126
    invoke-direct {p0, v0}, Lio/github/ybshayu/ns/data/DataHub;->btFail(Ljava/lang/Throwable;)V

    .line 1128
    :goto_3
    return-void
.end method

.method public navState()I
    .locals 2

    .line 1651
    iget-object v0, p0, Lio/github/ybshayu/ns/data/DataHub;->guide:Lio/github/ybshayu/ns/data/DataHub$Guide;

    .line 1652
    invoke-virtual {v0}, Lio/github/ybshayu/ns/data/DataHub$Guide;->fresh()Z

    move-result v1

    if-eqz v1, :cond_1

    iget v1, v0, Lio/github/ybshayu/ns/data/DataHub$Guide;->icon:I

    if-gtz v1, :cond_0

    iget v1, v0, Lio/github/ybshayu/ns/data/DataHub$Guide;->routeRemainDis:I

    if-lez v1, :cond_1

    :cond_0
    const/4 v0, 0x1

    return v0

    .line 1653
    :cond_1
    invoke-virtual {v0}, Lio/github/ybshayu/ns/data/DataHub$Guide;->cruiseRoadFresh()Z

    move-result v1

    if-eqz v1, :cond_2

    iget-object v1, v0, Lio/github/ybshayu/ns/data/DataHub$Guide;->cruiseRoad:Ljava/lang/String;

    if-eqz v1, :cond_2

    iget-object v0, v0, Lio/github/ybshayu/ns/data/DataHub$Guide;->cruiseRoad:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_2

    .line 1654
    const/4 v0, 0x2

    return v0

    .line 1656
    :cond_2
    const/4 v0, 0x0

    return v0
.end method

.method public navigating()Z
    .locals 2

    .line 1660
    invoke-virtual {p0}, Lio/github/ybshayu/ns/data/DataHub;->navState()I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    return v1
.end method

.method public notifyAirPublic()V
    .locals 2

    .line 1810
    iget-object v0, p0, Lio/github/ybshayu/ns/data/DataHub;->main:Landroid/os/Handler;

    new-instance v1, Lio/github/ybshayu/ns/data/DataHub$17;

    invoke-direct {v1, p0}, Lio/github/ybshayu/ns/data/DataHub$17;-><init>(Lio/github/ybshayu/ns/data/DataHub;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 1811
    return-void
.end method

.method public notifyAllUi()V
    .locals 1

    .line 1248
    const/4 v0, 0x0

    iput-boolean v0, p0, Lio/github/ybshayu/ns/data/DataHub;->uiMuted:Z

    .line 1249
    invoke-virtual {p0}, Lio/github/ybshayu/ns/data/DataHub;->notifyNav()V

    .line 1250
    invoke-virtual {p0}, Lio/github/ybshayu/ns/data/DataHub;->notifyMusic()V

    .line 1251
    invoke-virtual {p0}, Lio/github/ybshayu/ns/data/DataHub;->notifyCar()V

    .line 1252
    invoke-virtual {p0}, Lio/github/ybshayu/ns/data/DataHub;->notifyConn()V

    .line 1253
    return-void
.end method

.method notifyCar()V
    .locals 2

    .line 1257
    iget-boolean v0, p0, Lio/github/ybshayu/ns/data/DataHub;->uiMuted:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    iget-object v0, p0, Lio/github/ybshayu/ns/data/DataHub;->main:Landroid/os/Handler;

    new-instance v1, Lio/github/ybshayu/ns/data/DataHub$15;

    invoke-direct {v1, p0}, Lio/github/ybshayu/ns/data/DataHub$15;-><init>(Lio/github/ybshayu/ns/data/DataHub;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public notifyCarPublic()V
    .locals 0

    .line 1258
    invoke-virtual {p0}, Lio/github/ybshayu/ns/data/DataHub;->notifyCar()V

    return-void
.end method

.method public notifyConn()V
    .locals 2

    .line 1259
    iget-boolean v0, p0, Lio/github/ybshayu/ns/data/DataHub;->uiMuted:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    iget-object v0, p0, Lio/github/ybshayu/ns/data/DataHub;->main:Landroid/os/Handler;

    new-instance v1, Lio/github/ybshayu/ns/data/DataHub$16;

    invoke-direct {v1, p0}, Lio/github/ybshayu/ns/data/DataHub$16;-><init>(Lio/github/ybshayu/ns/data/DataHub;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method notifyMusic()V
    .locals 2

    .line 1256
    iget-boolean v0, p0, Lio/github/ybshayu/ns/data/DataHub;->uiMuted:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    iget-object v0, p0, Lio/github/ybshayu/ns/data/DataHub;->main:Landroid/os/Handler;

    new-instance v1, Lio/github/ybshayu/ns/data/DataHub$14;

    invoke-direct {v1, p0}, Lio/github/ybshayu/ns/data/DataHub$14;-><init>(Lio/github/ybshayu/ns/data/DataHub;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method notifyNav()V
    .locals 2

    .line 1255
    iget-boolean v0, p0, Lio/github/ybshayu/ns/data/DataHub;->uiMuted:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    iget-object v0, p0, Lio/github/ybshayu/ns/data/DataHub;->main:Landroid/os/Handler;

    new-instance v1, Lio/github/ybshayu/ns/data/DataHub$13;

    invoke-direct {v1, p0}, Lio/github/ybshayu/ns/data/DataHub$13;-><init>(Lio/github/ybshayu/ns/data/DataHub;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public notifyWeatherPublic()V
    .locals 2

    .line 1825
    iget-object v0, p0, Lio/github/ybshayu/ns/data/DataHub;->main:Landroid/os/Handler;

    new-instance v1, Lio/github/ybshayu/ns/data/DataHub$18;

    invoke-direct {v1, p0}, Lio/github/ybshayu/ns/data/DataHub$18;-><init>(Lio/github/ybshayu/ns/data/DataHub;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 1830
    return-void
.end method

.method public onLightChanged()V
    .locals 9

    .line 1862
    iget-object v0, p0, Lio/github/ybshayu/ns/data/DataHub;->car:Lio/github/ybshayu/ns/data/DataHub$Car;

    .line 1865
    monitor-enter v0

    .line 1866
    :try_start_0
    iget v1, v0, Lio/github/ybshayu/ns/data/DataHub$Car;->lights:I

    .line 1867
    iget-boolean v2, v0, Lio/github/ybshayu/ns/data/DataHub$Car;->beamLight:Z

    .line 1868
    iget-boolean v3, v0, Lio/github/ybshayu/ns/data/DataHub$Car;->rearLight:Z

    .line 1869
    iget-boolean v4, v0, Lio/github/ybshayu/ns/data/DataHub$Car;->frontFog:Z

    .line 1870
    const/4 v5, 0x0

    const/4 v6, 0x1

    if-ltz v1, :cond_0

    const/4 v7, 0x1

    goto :goto_0

    :cond_0
    const/4 v7, 0x0

    .line 1871
    :goto_0
    if-nez v7, :cond_2

    iget-boolean v8, v0, Lio/github/ybshayu/ns/data/DataHub$Car;->illKnown:Z

    if-eqz v8, :cond_1

    goto :goto_1

    :cond_1
    const/4 v8, 0x0

    goto :goto_2

    :cond_2
    :goto_1
    const/4 v8, 0x1

    .line 1872
    :goto_2
    if-eqz v7, :cond_3

    if-eqz v1, :cond_5

    goto :goto_3

    :cond_3
    if-nez v2, :cond_4

    if-nez v3, :cond_4

    if-eqz v4, :cond_5

    :cond_4
    :goto_3
    const/4 v5, 0x1

    .line 1873
    :cond_5
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1874
    if-nez v8, :cond_6

    return-void

    .line 1877
    :cond_6
    iget-object v0, p0, Lio/github/ybshayu/ns/data/DataHub;->prefs:Lio/github/ybshayu/ns/data/Prefs;

    const/4 v7, 0x2

    invoke-virtual {v0, v7}, Lio/github/ybshayu/ns/data/Prefs;->getScenario(I)Z

    move-result v0

    if-nez v0, :cond_7

    return-void

    .line 1878
    :cond_7
    iget-boolean v0, p0, Lio/github/ybshayu/ns/data/DataHub;->lightNightKnown:Z

    if-eqz v0, :cond_8

    iget-boolean v0, p0, Lio/github/ybshayu/ns/data/DataHub;->lightNight:Z

    if-ne v0, v5, :cond_8

    return-void

    .line 1879
    :cond_8
    iput-boolean v6, p0, Lio/github/ybshayu/ns/data/DataHub;->lightNightKnown:Z

    .line 1880
    iput-boolean v5, p0, Lio/github/ybshayu/ns/data/DataHub;->lightNight:Z

    .line 1881
    invoke-virtual {p0}, Lio/github/ybshayu/ns/data/DataHub;->fl()Lio/github/ybshayu/ns/diag/FlightLog;

    move-result-object v0

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "\u706f\u5149\u8054\u52a8 \u2192 "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-eqz v5, :cond_9

    const-string v5, "\u591c\u95f4"

    goto :goto_4

    :cond_9
    const-string v5, "\u767d\u5929"

    :goto_4
    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, "\uff08\u7acb\u5373\u751f\u6548\uff0c\u8bca\u65adlights="

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " \u5927\u706f="

    invoke-virtual {v6, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, " \u540e\u706f="

    invoke-virtual {v6, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, " \u524d\u96fe="

    invoke-virtual {v6, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, "\uff09"

    invoke-virtual {v6, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "DN"

    invoke-virtual {v0, v2, v1}, Lio/github/ybshayu/ns/diag/FlightLog;->log(Ljava/lang/String;Ljava/lang/String;)V

    .line 1884
    iget-boolean v0, p0, Lio/github/ybshayu/ns/data/DataHub;->lightNight:Z

    invoke-static {v0}, Lio/github/ybshayu/ns/ThemeState;->setNight(Z)V

    .line 1885
    return-void

    .line 1873
    :catchall_0
    move-exception v1

    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v1
.end method

.method public prefs()Lio/github/ybshayu/ns/data/Prefs;
    .locals 1

    .line 1799
    iget-object v0, p0, Lio/github/ybshayu/ns/data/DataHub;->prefs:Lio/github/ybshayu/ns/data/Prefs;

    return-object v0
.end method

.method public removeAirListener(Lio/github/ybshayu/ns/data/DataHub$AirListener;)V
    .locals 1

    .line 1807
    iget-object v0, p0, Lio/github/ybshayu/ns/data/DataHub;->airLs:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {v0, p1}, Ljava/util/concurrent/CopyOnWriteArrayList;->remove(Ljava/lang/Object;)Z

    return-void
.end method

.method public removeCarListener(Lio/github/ybshayu/ns/data/DataHub$CarListener;)V
    .locals 1

    .line 1229
    iget-object v0, p0, Lio/github/ybshayu/ns/data/DataHub;->carLs:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {v0, p1}, Ljava/util/concurrent/CopyOnWriteArrayList;->remove(Ljava/lang/Object;)Z

    return-void
.end method

.method public removeConnListener(Lio/github/ybshayu/ns/data/DataHub$ConnListener;)V
    .locals 1

    .line 1231
    iget-object v0, p0, Lio/github/ybshayu/ns/data/DataHub;->connLs:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {v0, p1}, Ljava/util/concurrent/CopyOnWriteArrayList;->remove(Ljava/lang/Object;)Z

    return-void
.end method

.method public removeMusicListener(Lio/github/ybshayu/ns/data/DataHub$MusicListener;)V
    .locals 1

    .line 1227
    iget-object v0, p0, Lio/github/ybshayu/ns/data/DataHub;->musicLs:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {v0, p1}, Ljava/util/concurrent/CopyOnWriteArrayList;->remove(Ljava/lang/Object;)Z

    return-void
.end method

.method public removeNavListener(Lio/github/ybshayu/ns/data/DataHub$NavListener;)V
    .locals 1

    .line 1225
    iget-object v0, p0, Lio/github/ybshayu/ns/data/DataHub;->navLs:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {v0, p1}, Ljava/util/concurrent/CopyOnWriteArrayList;->remove(Ljava/lang/Object;)Z

    return-void
.end method

.method public removeWeatherListener(Lio/github/ybshayu/ns/data/DataHub$WeatherListener;)V
    .locals 1

    .line 1821
    iget-object v0, p0, Lio/github/ybshayu/ns/data/DataHub;->weatherLs:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {v0, p1}, Ljava/util/concurrent/CopyOnWriteArrayList;->remove(Ljava/lang/Object;)Z

    return-void
.end method

.method public seekTo(J)V
    .locals 2

    .line 773
    iget v0, p0, Lio/github/ybshayu/ns/data/DataHub;->curSource:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    return-void

    .line 774
    :cond_0
    const/4 v1, 0x2

    if-ne v0, v1, :cond_2

    .line 775
    iget-object v0, p0, Lio/github/ybshayu/ns/data/DataHub;->usbClient:Lio/github/ybshayu/ns/binder/UsbMusicClient;

    if-eqz v0, :cond_1

    invoke-virtual {v0, p1, p2}, Lio/github/ybshayu/ns/binder/UsbMusicClient;->seek(J)V

    .line 776
    :cond_1
    return-void

    .line 778
    :cond_2
    iget-object v0, p0, Lio/github/ybshayu/ns/data/DataHub;->music:Lio/github/ybshayu/ns/data/DataHub$Music;

    iget-wide v0, v0, Lio/github/ybshayu/ns/data/DataHub$Music;->durationMs:J

    invoke-virtual {p0, p1, p2, v0, v1}, Lio/github/ybshayu/ns/data/DataHub;->updateProgress(JJ)V

    .line 779
    return-void
.end method

.method public setUiMuted(Z)V
    .locals 0

    .line 1243
    iput-boolean p1, p0, Lio/github/ybshayu/ns/data/DataHub;->uiMuted:Z

    .line 1244
    return-void
.end method

.method public start()V
    .locals 4

    .line 381
    iget-boolean v0, p0, Lio/github/ybshayu/ns/data/DataHub;->started:Z

    if-eqz v0, :cond_0

    return-void

    .line 382
    :cond_0
    const/4 v0, 0x1

    iput-boolean v0, p0, Lio/github/ybshayu/ns/data/DataHub;->started:Z

    .line 383
    iget-object v0, p0, Lio/github/ybshayu/ns/data/DataHub;->ctx:Landroid/content/Context;

    invoke-static {v0}, Lio/github/ybshayu/ns/data/VehicleProvider$AppCtx;->set(Landroid/content/Context;)V

    .line 385
    new-instance v0, Lio/github/ybshayu/ns/recv/ANaviReceiver;

    invoke-direct {v0, p0}, Lio/github/ybshayu/ns/recv/ANaviReceiver;-><init>(Lio/github/ybshayu/ns/data/DataHub;)V

    iput-object v0, p0, Lio/github/ybshayu/ns/data/DataHub;->naviReceiver:Lio/github/ybshayu/ns/recv/ANaviReceiver;

    .line 386
    new-instance v0, Lio/github/ybshayu/ns/recv/A2dpMusicReceiver;

    invoke-direct {v0, p0}, Lio/github/ybshayu/ns/recv/A2dpMusicReceiver;-><init>(Lio/github/ybshayu/ns/data/DataHub;)V

    iput-object v0, p0, Lio/github/ybshayu/ns/data/DataHub;->a2dpReceiver:Lio/github/ybshayu/ns/recv/A2dpMusicReceiver;

    .line 387
    new-instance v0, Landroid/content/IntentFilter;

    invoke-direct {v0}, Landroid/content/IntentFilter;-><init>()V

    .line 388
    const-string v1, "AUTONAVI_STANDARD_BROADCAST_SEND"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 389
    const-string v1, "android.bluetooth.anw.action.A2DP_METADATA"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 390
    const-string v1, "android.bluetooth.anw.action.A2DP_PLAYSTATUS"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 392
    :try_start_0
    iget-object v1, p0, Lio/github/ybshayu/ns/data/DataHub;->ctx:Landroid/content/Context;

    iget-object v2, p0, Lio/github/ybshayu/ns/data/DataHub;->naviReceiver:Lio/github/ybshayu/ns/recv/ANaviReceiver;

    invoke-virtual {v1, v2, v0}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    .line 393
    iget-object v1, p0, Lio/github/ybshayu/ns/data/DataHub;->ctx:Landroid/content/Context;

    iget-object v2, p0, Lio/github/ybshayu/ns/data/DataHub;->a2dpReceiver:Lio/github/ybshayu/ns/recv/A2dpMusicReceiver;

    invoke-virtual {v1, v2, v0}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 395
    goto :goto_0

    .line 394
    :catchall_0
    move-exception v0

    .line 397
    :goto_0
    new-instance v0, Lio/github/ybshayu/ns/data/VehicleProvider;

    iget-object v1, p0, Lio/github/ybshayu/ns/data/DataHub;->main:Landroid/os/Handler;

    invoke-direct {v0, p0, v1}, Lio/github/ybshayu/ns/data/VehicleProvider;-><init>(Lio/github/ybshayu/ns/data/DataHub;Landroid/os/Handler;)V

    iput-object v0, p0, Lio/github/ybshayu/ns/data/DataHub;->vehicleProvider:Lio/github/ybshayu/ns/data/VehicleProvider;

    .line 398
    invoke-virtual {v0}, Lio/github/ybshayu/ns/data/VehicleProvider;->start()V

    .line 399
    new-instance v0, Lio/github/ybshayu/ns/data/ConnectivityProvider;

    iget-object v1, p0, Lio/github/ybshayu/ns/data/DataHub;->main:Landroid/os/Handler;

    invoke-direct {v0, p0, v1}, Lio/github/ybshayu/ns/data/ConnectivityProvider;-><init>(Lio/github/ybshayu/ns/data/DataHub;Landroid/os/Handler;)V

    iput-object v0, p0, Lio/github/ybshayu/ns/data/DataHub;->connectivity:Lio/github/ybshayu/ns/data/ConnectivityProvider;

    .line 401
    invoke-virtual {v0}, Lio/github/ybshayu/ns/data/ConnectivityProvider;->start()V

    .line 402
    new-instance v0, Lio/github/ybshayu/ns/data/AirProvider;

    iget-object v1, p0, Lio/github/ybshayu/ns/data/DataHub;->main:Landroid/os/Handler;

    invoke-direct {v0, p0, v1}, Lio/github/ybshayu/ns/data/AirProvider;-><init>(Lio/github/ybshayu/ns/data/DataHub;Landroid/os/Handler;)V

    iput-object v0, p0, Lio/github/ybshayu/ns/data/DataHub;->airProvider:Lio/github/ybshayu/ns/data/AirProvider;

    .line 403
    invoke-virtual {v0}, Lio/github/ybshayu/ns/data/AirProvider;->start()V

    .line 404
    new-instance v0, Lio/github/ybshayu/ns/data/DiagnoseProvider;

    iget-object v1, p0, Lio/github/ybshayu/ns/data/DataHub;->main:Landroid/os/Handler;

    invoke-direct {v0, p0, v1}, Lio/github/ybshayu/ns/data/DiagnoseProvider;-><init>(Lio/github/ybshayu/ns/data/DataHub;Landroid/os/Handler;)V

    iput-object v0, p0, Lio/github/ybshayu/ns/data/DataHub;->diagnoseProvider:Lio/github/ybshayu/ns/data/DiagnoseProvider;

    .line 405
    invoke-virtual {v0}, Lio/github/ybshayu/ns/data/DiagnoseProvider;->start()V

    .line 406
    new-instance v0, Lio/github/ybshayu/ns/data/SettingsProvider;

    iget-object v1, p0, Lio/github/ybshayu/ns/data/DataHub;->main:Landroid/os/Handler;

    invoke-direct {v0, p0, v1}, Lio/github/ybshayu/ns/data/SettingsProvider;-><init>(Lio/github/ybshayu/ns/data/DataHub;Landroid/os/Handler;)V

    iput-object v0, p0, Lio/github/ybshayu/ns/data/DataHub;->settingsProvider:Lio/github/ybshayu/ns/data/SettingsProvider;

    .line 407
    invoke-virtual {v0}, Lio/github/ybshayu/ns/data/SettingsProvider;->start()V

    .line 409
    new-instance v0, Lio/github/ybshayu/ns/data/WeatherProvider;

    iget-object v1, p0, Lio/github/ybshayu/ns/data/DataHub;->main:Landroid/os/Handler;

    invoke-direct {v0, p0, v1}, Lio/github/ybshayu/ns/data/WeatherProvider;-><init>(Lio/github/ybshayu/ns/data/DataHub;Landroid/os/Handler;)V

    iput-object v0, p0, Lio/github/ybshayu/ns/data/DataHub;->weatherProvider:Lio/github/ybshayu/ns/data/WeatherProvider;

    .line 410
    invoke-virtual {v0}, Lio/github/ybshayu/ns/data/WeatherProvider;->start()V

    .line 411
    invoke-direct {p0}, Lio/github/ybshayu/ns/data/DataHub;->connectBtMusic()V

    .line 412
    invoke-direct {p0}, Lio/github/ybshayu/ns/data/DataHub;->connectExtraSources()V

    .line 413
    iget-object v0, p0, Lio/github/ybshayu/ns/data/DataHub;->main:Landroid/os/Handler;

    iget-object v1, p0, Lio/github/ybshayu/ns/data/DataHub;->keyTypeDump:Ljava/lang/Runnable;

    const-wide/32 v2, 0xea60

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 415
    iget-object v0, p0, Lio/github/ybshayu/ns/data/DataHub;->main:Landroid/os/Handler;

    iget-object v1, p0, Lio/github/ybshayu/ns/data/DataHub;->healthTick:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 416
    iget-object v0, p0, Lio/github/ybshayu/ns/data/DataHub;->main:Landroid/os/Handler;

    iget-object v1, p0, Lio/github/ybshayu/ns/data/DataHub;->healthTick:Ljava/lang/Runnable;

    const-wide/16 v2, 0x7530

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 417
    return-void
.end method

.method public stop()V
    .locals 3

    .line 1176
    iget-boolean v0, p0, Lio/github/ybshayu/ns/data/DataHub;->started:Z

    if-nez v0, :cond_0

    return-void

    .line 1177
    :cond_0
    const/4 v0, 0x0

    iput-boolean v0, p0, Lio/github/ybshayu/ns/data/DataHub;->started:Z

    .line 1178
    iget-object v0, p0, Lio/github/ybshayu/ns/data/DataHub;->main:Landroid/os/Handler;

    iget-object v1, p0, Lio/github/ybshayu/ns/data/DataHub;->btRetryTask:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 1179
    iget-object v0, p0, Lio/github/ybshayu/ns/data/DataHub;->main:Landroid/os/Handler;

    iget-object v1, p0, Lio/github/ybshayu/ns/data/DataHub;->healthTick:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 1181
    iget-object v0, p0, Lio/github/ybshayu/ns/data/DataHub;->main:Landroid/os/Handler;

    iget-object v1, p0, Lio/github/ybshayu/ns/data/DataHub;->arbTick:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 1182
    iget-object v0, p0, Lio/github/ybshayu/ns/data/DataHub;->radioClient:Lio/github/ybshayu/ns/binder/RadioClient;

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    .line 1184
    :try_start_0
    invoke-virtual {v0}, Lio/github/ybshayu/ns/binder/RadioClient;->unregister()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1186
    goto :goto_0

    .line 1185
    :catchall_0
    move-exception v0

    .line 1187
    :goto_0
    iput-object v1, p0, Lio/github/ybshayu/ns/data/DataHub;->radioClient:Lio/github/ybshayu/ns/binder/RadioClient;

    .line 1189
    :cond_1
    iget-object v0, p0, Lio/github/ybshayu/ns/data/DataHub;->usbClient:Lio/github/ybshayu/ns/binder/UsbMusicClient;

    if-eqz v0, :cond_2

    .line 1191
    :try_start_1
    invoke-virtual {v0}, Lio/github/ybshayu/ns/binder/UsbMusicClient;->unregister()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 1193
    goto :goto_1

    .line 1192
    :catchall_1
    move-exception v0

    .line 1194
    :goto_1
    iput-object v1, p0, Lio/github/ybshayu/ns/data/DataHub;->usbClient:Lio/github/ybshayu/ns/binder/UsbMusicClient;

    .line 1196
    :cond_2
    iput-object v1, p0, Lio/github/ybshayu/ns/data/DataHub;->sourceClient:Lio/github/ybshayu/ns/binder/SourceClient;

    .line 1197
    iget-object v0, p0, Lio/github/ybshayu/ns/data/DataHub;->music:Lio/github/ybshayu/ns/data/DataHub$Music;

    iput-object v0, p0, Lio/github/ybshayu/ns/data/DataHub;->now:Lio/github/ybshayu/ns/data/DataHub$Music;

    .line 1198
    const/4 v0, 0x4

    iput v0, p0, Lio/github/ybshayu/ns/data/DataHub;->curSource:I

    .line 1199
    iget-object v0, p0, Lio/github/ybshayu/ns/data/DataHub;->boundBinder:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    .line 1200
    iget-object v0, p0, Lio/github/ybshayu/ns/data/DataHub;->lastRepairMs:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    .line 1202
    :try_start_2
    iget-object v0, p0, Lio/github/ybshayu/ns/data/DataHub;->ctx:Landroid/content/Context;

    iget-object v2, p0, Lio/github/ybshayu/ns/data/DataHub;->naviReceiver:Lio/github/ybshayu/ns/recv/ANaviReceiver;

    invoke-virtual {v0, v2}, Landroid/content/Context;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V

    .line 1203
    iget-object v0, p0, Lio/github/ybshayu/ns/data/DataHub;->ctx:Landroid/content/Context;

    iget-object v2, p0, Lio/github/ybshayu/ns/data/DataHub;->a2dpReceiver:Lio/github/ybshayu/ns/recv/A2dpMusicReceiver;

    invoke-virtual {v0, v2}, Landroid/content/Context;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    .line 1205
    goto :goto_2

    .line 1204
    :catchall_2
    move-exception v0

    .line 1206
    :goto_2
    iget-object v0, p0, Lio/github/ybshayu/ns/data/DataHub;->vehicleProvider:Lio/github/ybshayu/ns/data/VehicleProvider;

    if-eqz v0, :cond_3

    invoke-virtual {v0}, Lio/github/ybshayu/ns/data/VehicleProvider;->stop()V

    .line 1207
    :cond_3
    iget-object v0, p0, Lio/github/ybshayu/ns/data/DataHub;->connectivity:Lio/github/ybshayu/ns/data/ConnectivityProvider;

    if-eqz v0, :cond_4

    invoke-virtual {v0}, Lio/github/ybshayu/ns/data/ConnectivityProvider;->stop()V

    .line 1208
    :cond_4
    iget-object v0, p0, Lio/github/ybshayu/ns/data/DataHub;->airProvider:Lio/github/ybshayu/ns/data/AirProvider;

    if-eqz v0, :cond_5

    invoke-virtual {v0}, Lio/github/ybshayu/ns/data/AirProvider;->stop()V

    .line 1209
    :cond_5
    iget-object v0, p0, Lio/github/ybshayu/ns/data/DataHub;->diagnoseProvider:Lio/github/ybshayu/ns/data/DiagnoseProvider;

    if-eqz v0, :cond_6

    invoke-virtual {v0}, Lio/github/ybshayu/ns/data/DiagnoseProvider;->stop()V

    .line 1210
    :cond_6
    iget-object v0, p0, Lio/github/ybshayu/ns/data/DataHub;->settingsProvider:Lio/github/ybshayu/ns/data/SettingsProvider;

    if-eqz v0, :cond_7

    invoke-virtual {v0}, Lio/github/ybshayu/ns/data/SettingsProvider;->stop()V

    .line 1211
    :cond_7
    iget-object v0, p0, Lio/github/ybshayu/ns/data/DataHub;->weatherProvider:Lio/github/ybshayu/ns/data/WeatherProvider;

    if-eqz v0, :cond_8

    invoke-virtual {v0}, Lio/github/ybshayu/ns/data/WeatherProvider;->stop()V

    .line 1212
    :cond_8
    iget-object v0, p0, Lio/github/ybshayu/ns/data/DataHub;->main:Landroid/os/Handler;

    iget-object v2, p0, Lio/github/ybshayu/ns/data/DataHub;->keyTypeDump:Ljava/lang/Runnable;

    invoke-virtual {v0, v2}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 1213
    iget-object v0, p0, Lio/github/ybshayu/ns/data/DataHub;->btMusic:Lio/github/ybshayu/ns/binder/BtMusicClient;

    if-eqz v0, :cond_9

    .line 1215
    :try_start_3
    invoke-virtual {v0}, Lio/github/ybshayu/ns/binder/BtMusicClient;->unregister()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_3

    .line 1217
    goto :goto_3

    .line 1216
    :catchall_3
    move-exception v0

    .line 1218
    :goto_3
    iput-object v1, p0, Lio/github/ybshayu/ns/data/DataHub;->btMusic:Lio/github/ybshayu/ns/binder/BtMusicClient;

    .line 1220
    :cond_9
    return-void
.end method

.method public tlVisible()Z
    .locals 10

    .line 1696
    iget-object v0, p0, Lio/github/ybshayu/ns/data/DataHub;->tl:Lio/github/ybshayu/ns/data/DataHub$TrafficLight;

    .line 1697
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v1

    .line 1698
    iget-wide v3, v0, Lio/github/ybshayu/ns/data/DataHub$TrafficLight;->clearedAt:J

    const/4 v5, 0x0

    const/4 v6, 0x1

    const-wide/16 v7, 0x0

    cmp-long v9, v3, v7

    if-lez v9, :cond_0

    iget-wide v3, v0, Lio/github/ybshayu/ns/data/DataHub$TrafficLight;->clearedAt:J

    sub-long/2addr v1, v3

    const-wide/16 v3, 0x3e8

    cmp-long v7, v1, v3

    if-gez v7, :cond_0

    const/4 v1, 0x1

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    .line 1699
    :goto_0
    invoke-virtual {v0}, Lio/github/ybshayu/ns/data/DataHub$TrafficLight;->fresh()Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-virtual {v0}, Lio/github/ybshayu/ns/data/DataHub$TrafficLight;->leftNow()I

    move-result v2

    if-lez v2, :cond_2

    if-nez v1, :cond_2

    iget v1, v0, Lio/github/ybshayu/ns/data/DataHub$TrafficLight;->status:I

    if-eq v1, v6, :cond_1

    iget v0, v0, Lio/github/ybshayu/ns/data/DataHub$TrafficLight;->status:I

    const/4 v1, 0x4

    if-ne v0, v1, :cond_2

    :cond_1
    const/4 v5, 0x1

    :cond_2
    return v5
.end method

.method public updateAmapState(I)V
    .locals 6

    .line 1523
    iget-object v0, p0, Lio/github/ybshayu/ns/data/DataHub;->guide:Lio/github/ybshayu/ns/data/DataHub$Guide;

    monitor-enter v0

    .line 1524
    :try_start_0
    iget-object v1, p0, Lio/github/ybshayu/ns/data/DataHub;->guide:Lio/github/ybshayu/ns/data/DataHub$Guide;

    iget v1, v1, Lio/github/ybshayu/ns/data/DataHub$Guide;->amapState:I

    if-ne p1, v1, :cond_0

    .line 1525
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v1

    iget-object v3, p0, Lio/github/ybshayu/ns/data/DataHub;->guide:Lio/github/ybshayu/ns/data/DataHub$Guide;

    iget-wide v3, v3, Lio/github/ybshayu/ns/data/DataHub$Guide;->amapStateAt:J

    sub-long/2addr v1, v3

    const-wide/16 v3, 0x3e8

    cmp-long v5, v1, v3

    if-gez v5, :cond_0

    .line 1526
    monitor-exit v0

    return-void

    .line 1528
    :cond_0
    iget-object v1, p0, Lio/github/ybshayu/ns/data/DataHub;->guide:Lio/github/ybshayu/ns/data/DataHub$Guide;

    iput p1, v1, Lio/github/ybshayu/ns/data/DataHub$Guide;->amapState:I

    .line 1529
    iget-object v1, p0, Lio/github/ybshayu/ns/data/DataHub;->guide:Lio/github/ybshayu/ns/data/DataHub$Guide;

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v2

    iput-wide v2, v1, Lio/github/ybshayu/ns/data/DataHub$Guide;->amapStateAt:J

    .line 1530
    invoke-virtual {p0}, Lio/github/ybshayu/ns/data/DataHub;->fl()Lio/github/ybshayu/ns/diag/FlightLog;

    move-result-object v1

    const-string v2, "NAV"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "\u9ad8\u5fb7\u72b6\u6001 EXTRA_STATE="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 1531
    const/16 v4, 0x28

    if-ne p1, v4, :cond_1

    const-string p1, "(\u5de1\u822a)"

    goto :goto_0

    :cond_1
    const/16 v4, 0xf

    if-ne p1, v4, :cond_2

    const-string p1, "(\u5bfc\u822a\u4e2d)"

    goto :goto_0

    :cond_2
    const-string p1, ""

    :goto_0
    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 1530
    invoke-virtual {v1, v2, p1}, Lio/github/ybshayu/ns/diag/FlightLog;->log(Ljava/lang/String;Ljava/lang/String;)V

    .line 1532
    monitor-exit v0

    .line 1535
    return-void

    .line 1532
    :catchall_0
    move-exception p1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method

.method updateCar(J)V
    .locals 0

    .line 1775
    invoke-virtual {p0}, Lio/github/ybshayu/ns/data/DataHub;->notifyCar()V

    .line 1776
    return-void
.end method

.method public updateCarPosition(DD)V
    .locals 3

    .line 1498
    invoke-static {p1, p2}, Ljava/lang/Double;->isNaN(D)Z

    move-result v0

    if-nez v0, :cond_4

    invoke-static {p3, p4}, Ljava/lang/Double;->isNaN(D)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_1

    .line 1499
    :cond_0
    const-wide/16 v0, 0x0

    cmpl-double v2, p1, v0

    if-nez v2, :cond_1

    cmpl-double v2, p3, v0

    if-nez v2, :cond_1

    return-void

    .line 1500
    :cond_1
    const-wide v0, -0x3fa9800000000000L    # -90.0

    cmpg-double v2, p1, v0

    if-ltz v2, :cond_3

    const-wide v0, 0x4056800000000000L    # 90.0

    cmpl-double v2, p1, v0

    if-gtz v2, :cond_3

    const-wide v0, -0x3f99800000000000L    # -180.0

    cmpg-double v2, p3, v0

    if-ltz v2, :cond_3

    const-wide v0, 0x4066800000000000L    # 180.0

    cmpl-double v2, p3, v0

    if-lez v2, :cond_2

    goto :goto_0

    .line 1501
    :cond_2
    iget-object v0, p0, Lio/github/ybshayu/ns/data/DataHub;->carPos:Lio/github/ybshayu/ns/data/DataHub$CarPos;

    monitor-enter v0

    .line 1502
    :try_start_0
    iget-object v1, p0, Lio/github/ybshayu/ns/data/DataHub;->carPos:Lio/github/ybshayu/ns/data/DataHub$CarPos;

    iput-wide p1, v1, Lio/github/ybshayu/ns/data/DataHub$CarPos;->lat:D

    .line 1503
    iget-object p1, p0, Lio/github/ybshayu/ns/data/DataHub;->carPos:Lio/github/ybshayu/ns/data/DataHub$CarPos;

    iput-wide p3, p1, Lio/github/ybshayu/ns/data/DataHub$CarPos;->lon:D

    .line 1504
    iget-object p1, p0, Lio/github/ybshayu/ns/data/DataHub;->carPos:Lio/github/ybshayu/ns/data/DataHub$CarPos;

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide p2

    iput-wide p2, p1, Lio/github/ybshayu/ns/data/DataHub$CarPos;->updatedMs:J

    .line 1505
    monitor-exit v0

    .line 1506
    return-void

    .line 1505
    :catchall_0
    move-exception p1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1

    .line 1500
    :cond_3
    :goto_0
    return-void

    .line 1498
    :cond_4
    :goto_1
    return-void
.end method

.method public updateCruiseRoad(Ljava/lang/String;)V
    .locals 6

    .line 1509
    iget-object v0, p0, Lio/github/ybshayu/ns/data/DataHub;->guide:Lio/github/ybshayu/ns/data/DataHub$Guide;

    monitor-enter v0

    .line 1510
    :try_start_0
    invoke-static {p1}, Lio/github/ybshayu/ns/data/DataHub;->n(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 1511
    iget-object v1, p0, Lio/github/ybshayu/ns/data/DataHub;->guide:Lio/github/ybshayu/ns/data/DataHub$Guide;

    iget-object v1, v1, Lio/github/ybshayu/ns/data/DataHub$Guide;->cruiseRoad:Ljava/lang/String;

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_0

    const/4 v1, 0x1

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    .line 1512
    :goto_0
    iget-object v2, p0, Lio/github/ybshayu/ns/data/DataHub;->guide:Lio/github/ybshayu/ns/data/DataHub$Guide;

    iput-object p1, v2, Lio/github/ybshayu/ns/data/DataHub$Guide;->cruiseRoad:Ljava/lang/String;

    .line 1513
    iget-object v2, p0, Lio/github/ybshayu/ns/data/DataHub;->guide:Lio/github/ybshayu/ns/data/DataHub$Guide;

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v3

    iput-wide v3, v2, Lio/github/ybshayu/ns/data/DataHub$Guide;->cruiseRoadAt:J

    .line 1514
    if-eqz v1, :cond_1

    invoke-virtual {p0}, Lio/github/ybshayu/ns/data/DataHub;->fl()Lio/github/ybshayu/ns/diag/FlightLog;

    move-result-object v2

    const-string v3, "NAV"

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "\u5de1\u822a\u8def\u540d \u2192 "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v2, v3, p1}, Lio/github/ybshayu/ns/diag/FlightLog;->log(Ljava/lang/String;Ljava/lang/String;)V

    .line 1515
    :cond_1
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1517
    if-eqz v1, :cond_2

    invoke-virtual {p0}, Lio/github/ybshayu/ns/data/DataHub;->notifyNav()V

    .line 1518
    :cond_2
    return-void

    .line 1515
    :catchall_0
    move-exception p1

    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1
.end method

.method public updateGuide(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IIIIIIIIIIIIIIII)V
    .locals 20

    .line 1434
    move-object/from16 v1, p0

    move/from16 v0, p4

    move/from16 v2, p5

    move/from16 v3, p7

    move/from16 v4, p8

    move/from16 v5, p9

    move/from16 v6, p11

    move/from16 v7, p12

    move/from16 v8, p13

    move/from16 v9, p15

    move/from16 v10, p16

    move/from16 v11, p17

    move/from16 v12, p18

    move/from16 v13, p19

    .line 1435
    nop

    .line 1436
    iget-object v14, v1, Lio/github/ybshayu/ns/data/DataHub;->guide:Lio/github/ybshayu/ns/data/DataHub$Guide;

    monitor-enter v14

    .line 1437
    :try_start_0
    iget-object v15, v1, Lio/github/ybshayu/ns/data/DataHub;->guide:Lio/github/ybshayu/ns/data/DataHub$Guide;

    iget v15, v15, Lio/github/ybshayu/ns/data/DataHub$Guide;->icon:I

    const/16 v16, 0x0

    const/16 v17, 0x1

    if-ne v0, v15, :cond_1

    invoke-static/range {p2 .. p2}, Lio/github/ybshayu/ns/data/DataHub;->n(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v15

    iget-object v13, v1, Lio/github/ybshayu/ns/data/DataHub;->guide:Lio/github/ybshayu/ns/data/DataHub$Guide;

    iget-object v13, v13, Lio/github/ybshayu/ns/data/DataHub$Guide;->nextRoad:Ljava/lang/String;

    invoke-virtual {v15, v13}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v13

    if-nez v13, :cond_0

    goto :goto_0

    :cond_0
    const/4 v13, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 v13, 0x1

    .line 1438
    :goto_1
    if-eqz p1, :cond_2

    invoke-virtual/range {p1 .. p1}, Ljava/lang/String;->length()I

    move-result v15

    if-lez v15, :cond_2

    .line 1439
    invoke-static/range {p1 .. p1}, Lio/github/ybshayu/ns/data/DataHub;->n(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v15

    move/from16 v18, v13

    iget-object v13, v1, Lio/github/ybshayu/ns/data/DataHub;->guide:Lio/github/ybshayu/ns/data/DataHub$Guide;

    iget-object v13, v13, Lio/github/ybshayu/ns/data/DataHub$Guide;->curRoad:Ljava/lang/String;

    invoke-virtual {v15, v13}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v13

    if-nez v13, :cond_3

    iget-object v13, v1, Lio/github/ybshayu/ns/data/DataHub;->guide:Lio/github/ybshayu/ns/data/DataHub$Guide;

    iget-object v13, v13, Lio/github/ybshayu/ns/data/DataHub$Guide;->curRoad:Ljava/lang/String;

    invoke-virtual {v13}, Ljava/lang/String;->length()I

    move-result v13

    if-lez v13, :cond_3

    const/16 v16, 0x1

    goto :goto_2

    .line 1438
    :cond_2
    move/from16 v18, v13

    .line 1439
    :cond_3
    nop

    .line 1441
    :goto_2
    iget-object v13, v1, Lio/github/ybshayu/ns/data/DataHub;->guide:Lio/github/ybshayu/ns/data/DataHub$Guide;

    iget v13, v13, Lio/github/ybshayu/ns/data/DataHub$Guide;->segRemainDis:I

    .line 1442
    iget-object v15, v1, Lio/github/ybshayu/ns/data/DataHub;->guide:Lio/github/ybshayu/ns/data/DataHub$Guide;

    move/from16 v17, v13

    invoke-static/range {p1 .. p1}, Lio/github/ybshayu/ns/data/DataHub;->n(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    iput-object v13, v15, Lio/github/ybshayu/ns/data/DataHub$Guide;->curRoad:Ljava/lang/String;

    .line 1443
    iget-object v13, v1, Lio/github/ybshayu/ns/data/DataHub;->guide:Lio/github/ybshayu/ns/data/DataHub$Guide;

    invoke-static/range {p2 .. p2}, Lio/github/ybshayu/ns/data/DataHub;->n(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v15

    iput-object v15, v13, Lio/github/ybshayu/ns/data/DataHub$Guide;->nextRoad:Ljava/lang/String;

    .line 1444
    iget-object v13, v1, Lio/github/ybshayu/ns/data/DataHub;->guide:Lio/github/ybshayu/ns/data/DataHub$Guide;

    invoke-static/range {p3 .. p3}, Lio/github/ybshayu/ns/data/DataHub;->n(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v15

    iput-object v15, v13, Lio/github/ybshayu/ns/data/DataHub$Guide;->nextNextRoad:Ljava/lang/String;

    .line 1445
    iget-object v13, v1, Lio/github/ybshayu/ns/data/DataHub;->guide:Lio/github/ybshayu/ns/data/DataHub$Guide;

    iput v0, v13, Lio/github/ybshayu/ns/data/DataHub$Guide;->icon:I

    .line 1446
    iget-object v13, v1, Lio/github/ybshayu/ns/data/DataHub;->guide:Lio/github/ybshayu/ns/data/DataHub$Guide;

    iput v2, v13, Lio/github/ybshayu/ns/data/DataHub$Guide;->newIcon:I

    .line 1447
    iget-object v13, v1, Lio/github/ybshayu/ns/data/DataHub;->guide:Lio/github/ybshayu/ns/data/DataHub$Guide;

    move/from16 v15, p6

    iput v15, v13, Lio/github/ybshayu/ns/data/DataHub$Guide;->nextNextIcon:I

    .line 1448
    iget-object v13, v1, Lio/github/ybshayu/ns/data/DataHub;->guide:Lio/github/ybshayu/ns/data/DataHub$Guide;

    iput v3, v13, Lio/github/ybshayu/ns/data/DataHub$Guide;->segRemainDis:I

    .line 1449
    iget-object v13, v1, Lio/github/ybshayu/ns/data/DataHub;->guide:Lio/github/ybshayu/ns/data/DataHub$Guide;

    iput v4, v13, Lio/github/ybshayu/ns/data/DataHub$Guide;->segRemainTime:I

    .line 1450
    iget-object v13, v1, Lio/github/ybshayu/ns/data/DataHub;->guide:Lio/github/ybshayu/ns/data/DataHub$Guide;

    iput v5, v13, Lio/github/ybshayu/ns/data/DataHub$Guide;->routeRemainDis:I

    .line 1451
    iget-object v13, v1, Lio/github/ybshayu/ns/data/DataHub;->guide:Lio/github/ybshayu/ns/data/DataHub$Guide;

    move/from16 v15, p10

    iput v15, v13, Lio/github/ybshayu/ns/data/DataHub$Guide;->routeRemainTime:I

    .line 1452
    iget-object v13, v1, Lio/github/ybshayu/ns/data/DataHub;->guide:Lio/github/ybshayu/ns/data/DataHub$Guide;

    iput v6, v13, Lio/github/ybshayu/ns/data/DataHub$Guide;->limitedSpeed:I

    .line 1453
    iget-object v13, v1, Lio/github/ybshayu/ns/data/DataHub;->guide:Lio/github/ybshayu/ns/data/DataHub$Guide;

    iput v7, v13, Lio/github/ybshayu/ns/data/DataHub$Guide;->cameraDist:I

    .line 1454
    iget-object v13, v1, Lio/github/ybshayu/ns/data/DataHub;->guide:Lio/github/ybshayu/ns/data/DataHub$Guide;

    iput v8, v13, Lio/github/ybshayu/ns/data/DataHub$Guide;->cameraType:I

    .line 1455
    iget-object v13, v1, Lio/github/ybshayu/ns/data/DataHub;->guide:Lio/github/ybshayu/ns/data/DataHub$Guide;

    move/from16 v15, p14

    iput v15, v13, Lio/github/ybshayu/ns/data/DataHub$Guide;->cameraSpeed:I

    .line 1456
    iget-object v13, v1, Lio/github/ybshayu/ns/data/DataHub;->guide:Lio/github/ybshayu/ns/data/DataHub$Guide;

    iput v9, v13, Lio/github/ybshayu/ns/data/DataHub$Guide;->curSpeed:I

    .line 1457
    iget-object v13, v1, Lio/github/ybshayu/ns/data/DataHub;->guide:Lio/github/ybshayu/ns/data/DataHub$Guide;

    iput v10, v13, Lio/github/ybshayu/ns/data/DataHub$Guide;->direction:I

    .line 1458
    iget-object v13, v1, Lio/github/ybshayu/ns/data/DataHub;->guide:Lio/github/ybshayu/ns/data/DataHub$Guide;

    iput v11, v13, Lio/github/ybshayu/ns/data/DataHub$Guide;->routeAllDis:I

    .line 1459
    iget-object v13, v1, Lio/github/ybshayu/ns/data/DataHub;->guide:Lio/github/ybshayu/ns/data/DataHub$Guide;

    iput v12, v13, Lio/github/ybshayu/ns/data/DataHub$Guide;->routeAllTime:I

    .line 1460
    iget-object v13, v1, Lio/github/ybshayu/ns/data/DataHub;->guide:Lio/github/ybshayu/ns/data/DataHub$Guide;

    move/from16 v15, p19

    iput v15, v13, Lio/github/ybshayu/ns/data/DataHub$Guide;->roundaboutNum:I

    .line 1461
    iget-object v13, v1, Lio/github/ybshayu/ns/data/DataHub;->guide:Lio/github/ybshayu/ns/data/DataHub$Guide;

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v11

    iput-wide v11, v13, Lio/github/ybshayu/ns/data/DataHub$Guide;->updatedMs:J

    .line 1462
    iget-wide v11, v1, Lio/github/ybshayu/ns/data/DataHub;->fullGuideAt:J
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    move-object/from16 v19, v14

    const-wide/16 v13, 0x3e8

    :try_start_1
    invoke-direct {v1, v11, v12, v13, v14}, Lio/github/ybshayu/ns/data/DataHub;->due(JJ)Z

    move-result v11

    .line 1463
    if-eqz v11, :cond_4

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v12

    iput-wide v12, v1, Lio/github/ybshayu/ns/data/DataHub;->fullGuideAt:J

    .line 1464
    :cond_4
    if-nez v18, :cond_5

    if-eqz v11, :cond_7

    .line 1465
    :cond_5
    invoke-virtual/range {p0 .. p0}, Lio/github/ybshayu/ns/data/DataHub;->fl()Lio/github/ybshayu/ns/diag/FlightLog;

    move-result-object v12

    const-string v13, "NAV"

    new-instance v14, Ljava/lang/StringBuilder;

    invoke-direct {v14}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u5f15\u5bfc"

    invoke-virtual {v14, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-eqz v11, :cond_6

    const-string v1, ""

    goto :goto_3

    :cond_6
    const-string v1, "\u53d8\u5316"

    :goto_3
    invoke-virtual {v14, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " ICON="

    invoke-virtual {v14, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v14, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, " NEW_ICON="

    invoke-virtual {v14, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v14, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, " \u5f53\u524d="

    invoke-virtual {v14, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1466
    invoke-static/range {p1 .. p1}, Lio/github/ybshayu/ns/data/DataHub;->n(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v14, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " \u4e0b\u4e00="

    invoke-virtual {v14, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1467
    invoke-static/range {p2 .. p2}, Lio/github/ybshayu/ns/data/DataHub;->n(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v14, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " \u4e0b\u4e0b="

    invoke-virtual {v14, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static/range {p3 .. p3}, Lio/github/ybshayu/ns/data/DataHub;->n(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v14, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " \u8ddd\u79bb="

    invoke-virtual {v14, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v14, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, "m \u65f6\u957f="

    invoke-virtual {v14, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v14, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, "s \u5269\u4f59="

    invoke-virtual {v14, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v14, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, "m \u9650\u901f="

    invoke-virtual {v14, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v14, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, " \u8f66\u901f="

    invoke-virtual {v14, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v14, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, " \u822a\u5411="

    invoke-virtual {v14, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v14, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, " \u7535\u5b50\u773c="

    invoke-virtual {v14, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v14, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, "/"

    invoke-virtual {v14, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v14, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, " \u5168\u7a0b="

    invoke-virtual {v14, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move/from16 v0, p17

    invoke-virtual {v14, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, "/"

    invoke-virtual {v14, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move/from16 v0, p18

    invoke-virtual {v14, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, " \u73af\u5c9b\u51fa\u53e3="

    invoke-virtual {v14, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v14, v15}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v14}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 1465
    invoke-virtual {v12, v13, v0}, Lio/github/ybshayu/ns/diag/FlightLog;->log(Ljava/lang/String;Ljava/lang/String;)V

    .line 1475
    :cond_7
    monitor-exit v19
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 1477
    if-eqz v16, :cond_8

    .line 1478
    invoke-virtual/range {p0 .. p0}, Lio/github/ybshayu/ns/data/DataHub;->clearTrafficLight()V

    .line 1479
    invoke-virtual/range {p0 .. p0}, Lio/github/ybshayu/ns/data/DataHub;->fl()Lio/github/ybshayu/ns/diag/FlightLog;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u8fdb\u5165\u65b0\u8def\u6bb5 "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static/range {p1 .. p1}, Lio/github/ybshayu/ns/data/DataHub;->n(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " \u2192 \u6e05\u9664\u4e0a\u4e00\u8def\u53e3\u7ea2\u7eff\u706f"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "NAV"

    invoke-virtual {v0, v2, v1}, Lio/github/ybshayu/ns/diag/FlightLog;->log(Ljava/lang/String;Ljava/lang/String;)V

    .line 1486
    :cond_8
    add-int/lit8 v13, v17, 0x32

    if-le v3, v13, :cond_9

    if-ltz v17, :cond_9

    .line 1487
    invoke-virtual/range {p0 .. p0}, Lio/github/ybshayu/ns/data/DataHub;->clearTrafficLight()V

    .line 1488
    invoke-virtual/range {p0 .. p0}, Lio/github/ybshayu/ns/data/DataHub;->fl()Lio/github/ybshayu/ns/diag/FlightLog;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u5f15\u5bfc\u8ddd\u79bb\u8df3\u589e "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move/from16 v2, v17

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, "m \u2192 "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, "m\uff08\u5df2\u8fc7\u8def\u53e3\uff09\u2192 \u6e05\u9664\u7ea2\u7eff\u706f"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "NAV"

    invoke-virtual {v0, v2, v1}, Lio/github/ybshayu/ns/diag/FlightLog;->log(Ljava/lang/String;Ljava/lang/String;)V

    .line 1491
    :cond_9
    invoke-virtual/range {p0 .. p0}, Lio/github/ybshayu/ns/data/DataHub;->notifyNav()V

    .line 1492
    return-void

    .line 1475
    :catchall_0
    move-exception v0

    move-object/from16 v19, v14

    :goto_4
    :try_start_2
    monitor-exit v19
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    throw v0

    :catchall_1
    move-exception v0

    goto :goto_4
.end method

.method public updateLanes([Lio/github/ybshayu/ns/data/DataHub$Lane;)V
    .locals 8

    .line 1569
    iget-object v0, p0, Lio/github/ybshayu/ns/data/DataHub;->lanes:[Lio/github/ybshayu/ns/data/DataHub$Lane;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lio/github/ybshayu/ns/data/DataHub;->lanes:[Lio/github/ybshayu/ns/data/DataHub$Lane;

    array-length v0, v0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 1570
    :goto_0
    const/4 v2, 0x1

    if-eqz p1, :cond_2

    iget-object v3, p0, Lio/github/ybshayu/ns/data/DataHub;->lanes:[Lio/github/ybshayu/ns/data/DataHub$Lane;

    if-eqz v3, :cond_2

    array-length v3, p1

    if-ne v3, v0, :cond_2

    iget-object v0, p0, Lio/github/ybshayu/ns/data/DataHub;->lanes:[Lio/github/ybshayu/ns/data/DataHub$Lane;

    array-length v0, v0

    if-nez v0, :cond_1

    goto :goto_1

    :cond_1
    const/4 v0, 0x0

    goto :goto_2

    :cond_2
    :goto_1
    const/4 v0, 0x1

    .line 1572
    :goto_2
    if-nez v0, :cond_5

    array-length v3, p1

    if-lez v3, :cond_5

    iget-object v3, p0, Lio/github/ybshayu/ns/data/DataHub;->lanes:[Lio/github/ybshayu/ns/data/DataHub$Lane;

    array-length v3, v3

    if-lez v3, :cond_5

    .line 1573
    const/4 v3, 0x0

    :goto_3
    array-length v4, p1

    if-ge v3, v4, :cond_5

    .line 1574
    aget-object v4, p1, v3

    iget v4, v4, Lio/github/ybshayu/ns/data/DataHub$Lane;->type:I

    iget-object v5, p0, Lio/github/ybshayu/ns/data/DataHub;->lanes:[Lio/github/ybshayu/ns/data/DataHub$Lane;

    aget-object v5, v5, v3

    iget v5, v5, Lio/github/ybshayu/ns/data/DataHub$Lane;->type:I

    if-ne v4, v5, :cond_4

    aget-object v4, p1, v3

    iget v4, v4, Lio/github/ybshayu/ns/data/DataHub$Lane;->backIcon:I

    iget-object v5, p0, Lio/github/ybshayu/ns/data/DataHub;->lanes:[Lio/github/ybshayu/ns/data/DataHub$Lane;

    aget-object v5, v5, v3

    iget v5, v5, Lio/github/ybshayu/ns/data/DataHub$Lane;->backIcon:I

    if-ne v4, v5, :cond_4

    aget-object v4, p1, v3

    iget-boolean v4, v4, Lio/github/ybshayu/ns/data/DataHub$Lane;->advised:Z

    iget-object v5, p0, Lio/github/ybshayu/ns/data/DataHub;->lanes:[Lio/github/ybshayu/ns/data/DataHub$Lane;

    aget-object v5, v5, v3

    iget-boolean v5, v5, Lio/github/ybshayu/ns/data/DataHub$Lane;->advised:Z

    if-eq v4, v5, :cond_3

    goto :goto_4

    .line 1573
    :cond_3
    add-int/lit8 v3, v3, 0x1

    goto :goto_3

    .line 1577
    :cond_4
    :goto_4
    nop

    .line 1578
    const/4 v0, 0x1

    .line 1585
    :cond_5
    iget-object v3, p0, Lio/github/ybshayu/ns/data/DataHub;->guide:Lio/github/ybshayu/ns/data/DataHub$Guide;

    monitor-enter v3

    .line 1586
    :try_start_0
    iget-object v4, p0, Lio/github/ybshayu/ns/data/DataHub;->guide:Lio/github/ybshayu/ns/data/DataHub$Guide;

    iget-object v4, v4, Lio/github/ybshayu/ns/data/DataHub$Guide;->curRoad:Ljava/lang/String;

    iget-object v5, p0, Lio/github/ybshayu/ns/data/DataHub;->guide:Lio/github/ybshayu/ns/data/DataHub$Guide;

    iget-object v5, v5, Lio/github/ybshayu/ns/data/DataHub$Guide;->nextRoad:Ljava/lang/String;

    .line 1587
    invoke-static {v4}, Lio/github/ybshayu/ns/data/DataHub;->n(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    iget-object v7, p0, Lio/github/ybshayu/ns/data/DataHub;->laneCurRoad:Ljava/lang/String;

    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_7

    .line 1588
    invoke-static {v5}, Lio/github/ybshayu/ns/data/DataHub;->n(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    iget-object v7, p0, Lio/github/ybshayu/ns/data/DataHub;->laneNextRoad:Ljava/lang/String;

    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_6

    goto :goto_5

    :cond_6
    const/4 v2, 0x0

    goto :goto_6

    :cond_7
    :goto_5
    nop

    .line 1589
    :goto_6
    iput-object v4, p0, Lio/github/ybshayu/ns/data/DataHub;->laneCurRoad:Ljava/lang/String;

    .line 1590
    iput-object v5, p0, Lio/github/ybshayu/ns/data/DataHub;->laneNextRoad:Ljava/lang/String;

    .line 1591
    monitor-exit v3
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1592
    iput-object p1, p0, Lio/github/ybshayu/ns/data/DataHub;->lanes:[Lio/github/ybshayu/ns/data/DataHub$Lane;

    .line 1593
    if-eqz v0, :cond_b

    .line 1594
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    .line 1595
    if-eqz p1, :cond_a

    .line 1596
    nop

    :goto_7
    array-length v4, p1

    if-ge v1, v4, :cond_a

    .line 1597
    if-lez v1, :cond_8

    const/16 v4, 0x2c

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 1598
    :cond_8
    const/16 v4, 0x23

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    aget-object v4, p1, v1

    iget v4, v4, Lio/github/ybshayu/ns/data/DataHub$Lane;->number:I

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 1599
    const-string v4, ":t"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget-object v4, p1, v1

    iget v4, v4, Lio/github/ybshayu/ns/data/DataHub$Lane;->type:I

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 1600
    const-string v4, ":b"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget-object v4, p1, v1

    iget v4, v4, Lio/github/ybshayu/ns/data/DataHub$Lane;->backIcon:I

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 1601
    aget-object v4, p1, v1

    iget-boolean v4, v4, Lio/github/ybshayu/ns/data/DataHub$Lane;->advised:Z

    if-eqz v4, :cond_9

    const-string v4, "*"

    goto :goto_8

    :cond_9
    const-string v4, ""

    :goto_8
    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1596
    add-int/lit8 v1, v1, 0x1

    goto :goto_7

    .line 1604
    :cond_a
    invoke-virtual {p0}, Lio/github/ybshayu/ns/data/DataHub;->fl()Lio/github/ybshayu/ns/diag/FlightLog;

    move-result-object p1

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "\u8f66\u9053\u53d8\u5316 ["

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v3, "] (t=\u7c7b\u578b b=\u80cc\u666f\u56fe\u6807 *=\u63a8\u8350)"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v3, "LANE"

    invoke-virtual {p1, v3, v1}, Lio/github/ybshayu/ns/diag/FlightLog;->log(Ljava/lang/String;Ljava/lang/String;)V

    .line 1607
    :cond_b
    if-nez v0, :cond_c

    if-eqz v2, :cond_d

    :cond_c
    invoke-virtual {p0}, Lio/github/ybshayu/ns/data/DataHub;->notifyNav()V

    .line 1608
    :cond_d
    return-void

    .line 1591
    :catchall_0
    move-exception p1

    :try_start_1
    monitor-exit v3
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_a

    :goto_9
    throw p1

    :goto_a
    goto :goto_9
.end method

.method public updateLyricLine(Ljava/lang/String;)V
    .locals 7

    .line 1712
    iget-object v0, p0, Lio/github/ybshayu/ns/data/DataHub;->music:Lio/github/ybshayu/ns/data/DataHub$Music;

    monitor-enter v0

    .line 1713
    if-eqz p1, :cond_3

    :try_start_0
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v1

    if-nez v1, :cond_0

    goto :goto_0

    .line 1716
    :cond_0
    iget-object v1, p0, Lio/github/ybshayu/ns/data/DataHub;->lastLyricLine:Ljava/lang/String;

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    monitor-exit v0

    return-void

    .line 1717
    :cond_1
    iput-object p1, p0, Lio/github/ybshayu/ns/data/DataHub;->lastLyricLine:Ljava/lang/String;

    .line 1718
    iget-object v1, p0, Lio/github/ybshayu/ns/data/DataHub;->music:Lio/github/ybshayu/ns/data/DataHub$Music;

    iput-object p1, v1, Lio/github/ybshayu/ns/data/DataHub$Music;->lyricLine:Ljava/lang/String;

    .line 1719
    iget-object p1, p0, Lio/github/ybshayu/ns/data/DataHub;->music:Lio/github/ybshayu/ns/data/DataHub$Music;

    iget-boolean p1, p1, Lio/github/ybshayu/ns/data/DataHub$Music;->playing:Z

    if-eqz p1, :cond_2

    .line 1720
    iget-object p1, p0, Lio/github/ybshayu/ns/data/DataHub;->music:Lio/github/ybshayu/ns/data/DataHub$Music;

    iget-wide v1, p1, Lio/github/ybshayu/ns/data/DataHub$Music;->playedMs:J

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v3

    iget-object v5, p0, Lio/github/ybshayu/ns/data/DataHub;->music:Lio/github/ybshayu/ns/data/DataHub$Music;

    iget-wide v5, v5, Lio/github/ybshayu/ns/data/DataHub$Music;->trackStartMs:J

    sub-long/2addr v3, v5

    add-long/2addr v1, v3

    iput-wide v1, p1, Lio/github/ybshayu/ns/data/DataHub$Music;->playedMs:J

    .line 1721
    iget-object p1, p0, Lio/github/ybshayu/ns/data/DataHub;->music:Lio/github/ybshayu/ns/data/DataHub$Music;

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v1

    iput-wide v1, p1, Lio/github/ybshayu/ns/data/DataHub$Music;->trackStartMs:J

    .line 1723
    :cond_2
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1724
    invoke-virtual {p0}, Lio/github/ybshayu/ns/data/DataHub;->notifyMusic()V

    .line 1725
    return-void

    .line 1713
    :cond_3
    :goto_0
    :try_start_1
    monitor-exit v0

    return-void

    .line 1723
    :catchall_0
    move-exception p1

    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1
.end method

.method public updatePlayStatus(Z)V
    .locals 7

    .line 1762
    iget-object v0, p0, Lio/github/ybshayu/ns/data/DataHub;->music:Lio/github/ybshayu/ns/data/DataHub$Music;

    monitor-enter v0

    .line 1763
    :try_start_0
    iget-object v1, p0, Lio/github/ybshayu/ns/data/DataHub;->music:Lio/github/ybshayu/ns/data/DataHub$Music;

    iget-boolean v1, v1, Lio/github/ybshayu/ns/data/DataHub$Music;->playing:Z

    if-ne p1, v1, :cond_0

    monitor-exit v0

    return-void

    .line 1764
    :cond_0
    iget-object v1, p0, Lio/github/ybshayu/ns/data/DataHub;->music:Lio/github/ybshayu/ns/data/DataHub$Music;

    iput-boolean p1, v1, Lio/github/ybshayu/ns/data/DataHub$Music;->playing:Z

    .line 1765
    if-eqz p1, :cond_1

    .line 1766
    iget-object p1, p0, Lio/github/ybshayu/ns/data/DataHub;->music:Lio/github/ybshayu/ns/data/DataHub$Music;

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v1

    iput-wide v1, p1, Lio/github/ybshayu/ns/data/DataHub$Music;->trackStartMs:J

    goto :goto_0

    .line 1768
    :cond_1
    iget-object p1, p0, Lio/github/ybshayu/ns/data/DataHub;->music:Lio/github/ybshayu/ns/data/DataHub$Music;

    iget-wide v1, p1, Lio/github/ybshayu/ns/data/DataHub$Music;->playedMs:J

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v3

    iget-object v5, p0, Lio/github/ybshayu/ns/data/DataHub;->music:Lio/github/ybshayu/ns/data/DataHub$Music;

    iget-wide v5, v5, Lio/github/ybshayu/ns/data/DataHub$Music;->trackStartMs:J

    sub-long/2addr v3, v5

    add-long/2addr v1, v3

    iput-wide v1, p1, Lio/github/ybshayu/ns/data/DataHub$Music;->playedMs:J

    .line 1770
    :goto_0
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1771
    invoke-virtual {p0}, Lio/github/ybshayu/ns/data/DataHub;->notifyMusic()V

    .line 1772
    return-void

    .line 1770
    :catchall_0
    move-exception p1

    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1
.end method

.method public updateProgress(JJ)V
    .locals 4

    .line 1056
    iget-object v0, p0, Lio/github/ybshayu/ns/data/DataHub;->music:Lio/github/ybshayu/ns/data/DataHub$Music;

    monitor-enter v0

    .line 1057
    const-wide/16 v1, 0x0

    cmp-long v3, p3, v1

    if-lez v3, :cond_0

    :try_start_0
    iget-object v3, p0, Lio/github/ybshayu/ns/data/DataHub;->music:Lio/github/ybshayu/ns/data/DataHub$Music;

    iput-wide p3, v3, Lio/github/ybshayu/ns/data/DataHub$Music;->durationMs:J

    .line 1058
    :cond_0
    iget-object p3, p0, Lio/github/ybshayu/ns/data/DataHub;->music:Lio/github/ybshayu/ns/data/DataHub$Music;

    invoke-static {v1, v2, p1, p2}, Ljava/lang/Math;->max(JJ)J

    move-result-wide p1

    iput-wide p1, p3, Lio/github/ybshayu/ns/data/DataHub$Music;->playedMs:J

    .line 1059
    iget-object p1, p0, Lio/github/ybshayu/ns/data/DataHub;->music:Lio/github/ybshayu/ns/data/DataHub$Music;

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide p2

    iput-wide p2, p1, Lio/github/ybshayu/ns/data/DataHub$Music;->trackStartMs:J

    .line 1060
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1061
    invoke-virtual {p0}, Lio/github/ybshayu/ns/data/DataHub;->notifyMusic()V

    .line 1062
    return-void

    .line 1060
    :catchall_0
    move-exception p1

    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1
.end method

.method public updateTmc(ZIII[Lio/github/ybshayu/ns/data/DataHub$TmcSeg;)V
    .locals 9

    .line 1351
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 1356
    invoke-static {p5, p4, p3}, Lio/github/ybshayu/ns/data/DataHub;->trimTmc([Lio/github/ybshayu/ns/data/DataHub$TmcSeg;II)[Lio/github/ybshayu/ns/data/DataHub$TmcSeg;

    move-result-object p5

    .line 1357
    iget-object v1, p0, Lio/github/ybshayu/ns/data/DataHub;->tmc:Lio/github/ybshayu/ns/data/DataHub$Tmc;

    monitor-enter v1

    .line 1358
    :try_start_0
    iget-object v2, p0, Lio/github/ybshayu/ns/data/DataHub;->tmc:Lio/github/ybshayu/ns/data/DataHub$Tmc;

    iput-boolean p1, v2, Lio/github/ybshayu/ns/data/DataHub$Tmc;->enabled:Z

    .line 1359
    iget-object v2, p0, Lio/github/ybshayu/ns/data/DataHub;->tmc:Lio/github/ybshayu/ns/data/DataHub$Tmc;

    iput p2, v2, Lio/github/ybshayu/ns/data/DataHub$Tmc;->finishDis:I

    .line 1360
    iget-object p2, p0, Lio/github/ybshayu/ns/data/DataHub;->tmc:Lio/github/ybshayu/ns/data/DataHub$Tmc;

    iput p3, p2, Lio/github/ybshayu/ns/data/DataHub$Tmc;->residualDis:I

    .line 1361
    iget-object p2, p0, Lio/github/ybshayu/ns/data/DataHub;->tmc:Lio/github/ybshayu/ns/data/DataHub$Tmc;

    iput p4, p2, Lio/github/ybshayu/ns/data/DataHub$Tmc;->totalDis:I

    .line 1362
    iget-object p2, p0, Lio/github/ybshayu/ns/data/DataHub;->tmc:Lio/github/ybshayu/ns/data/DataHub$Tmc;

    const/4 v2, 0x0

    if-nez p5, :cond_0

    new-array p5, v2, [Lio/github/ybshayu/ns/data/DataHub$TmcSeg;

    :cond_0
    iput-object p5, p2, Lio/github/ybshayu/ns/data/DataHub$Tmc;->segs:[Lio/github/ybshayu/ns/data/DataHub$TmcSeg;

    .line 1363
    iget-object p2, p0, Lio/github/ybshayu/ns/data/DataHub;->tmc:Lio/github/ybshayu/ns/data/DataHub$Tmc;

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v3

    iput-wide v3, p2, Lio/github/ybshayu/ns/data/DataHub$Tmc;->updatedMs:J

    .line 1364
    const/4 p2, 0x1

    if-eqz p1, :cond_1

    const/4 p5, 0x1

    goto :goto_0

    :cond_1
    const/4 p5, 0x0

    .line 1365
    :goto_0
    iget-object v3, p0, Lio/github/ybshayu/ns/data/DataHub;->tmc:Lio/github/ybshayu/ns/data/DataHub$Tmc;

    iget-object v3, v3, Lio/github/ybshayu/ns/data/DataHub$Tmc;->segs:[Lio/github/ybshayu/ns/data/DataHub$TmcSeg;

    array-length v4, v3

    const/4 v5, 0x0

    :goto_1
    if-ge v5, v4, :cond_2

    aget-object v6, v3, v5

    .line 1366
    mul-int/lit8 p5, p5, 0x1f

    iget v7, v6, Lio/github/ybshayu/ns/data/DataHub$TmcSeg;->status:I

    mul-int/lit8 v7, v7, 0x7

    add-int/2addr p5, v7

    iget v7, v6, Lio/github/ybshayu/ns/data/DataHub$TmcSeg;->distance:I

    add-int/2addr p5, v7

    iget v7, v6, Lio/github/ybshayu/ns/data/DataHub$TmcSeg;->number:I

    add-int/2addr p5, v7

    iget v6, v6, Lio/github/ybshayu/ns/data/DataHub$TmcSeg;->percent:I

    mul-int/lit8 v6, v6, 0xd

    add-int/2addr p5, v6

    .line 1365
    add-int/lit8 v5, v5, 0x1

    goto :goto_1

    .line 1368
    :cond_2
    iget v3, p0, Lio/github/ybshayu/ns/data/DataHub;->lastTmcHash:I

    if-eq p5, v3, :cond_3

    const/4 v3, 0x1

    goto :goto_2

    :cond_3
    const/4 v3, 0x0

    .line 1369
    :goto_2
    if-nez v3, :cond_5

    iget-object v4, p0, Lio/github/ybshayu/ns/data/DataHub;->tmc:Lio/github/ybshayu/ns/data/DataHub$Tmc;

    iget-wide v4, v4, Lio/github/ybshayu/ns/data/DataHub$Tmc;->updatedMs:J

    iget-wide v6, p0, Lio/github/ybshayu/ns/data/DataHub;->lastTmcLogAt:J

    sub-long/2addr v4, v6

    const-wide/32 v6, 0xea60

    cmp-long v8, v4, v6

    if-lez v8, :cond_4

    goto :goto_3

    :cond_4
    const/4 p2, 0x0

    .line 1370
    :cond_5
    :goto_3
    if-eqz p2, :cond_6

    .line 1371
    iput p5, p0, Lio/github/ybshayu/ns/data/DataHub;->lastTmcHash:I

    .line 1372
    iget-object p5, p0, Lio/github/ybshayu/ns/data/DataHub;->tmc:Lio/github/ybshayu/ns/data/DataHub$Tmc;

    iget-wide v4, p5, Lio/github/ybshayu/ns/data/DataHub$Tmc;->updatedMs:J

    iput-wide v4, p0, Lio/github/ybshayu/ns/data/DataHub;->lastTmcLogAt:J

    .line 1373
    iget-object p5, p0, Lio/github/ybshayu/ns/data/DataHub;->tmc:Lio/github/ybshayu/ns/data/DataHub$Tmc;

    iget-object p5, p5, Lio/github/ybshayu/ns/data/DataHub$Tmc;->segs:[Lio/github/ybshayu/ns/data/DataHub$TmcSeg;

    array-length v4, p5

    :goto_4
    if-ge v2, v4, :cond_6

    aget-object v5, p5, v2

    .line 1374
    const-string v6, "[#"

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v6, v5, Lio/github/ybshayu/ns/data/DataHub$TmcSeg;->number:I

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const/16 v6, 0x20

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    iget v6, v5, Lio/github/ybshayu/ns/data/DataHub$TmcSeg;->distance:I

    .line 1375
    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v6, "m "

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v6, v5, Lio/github/ybshayu/ns/data/DataHub$TmcSeg;->percent:I

    .line 1376
    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v6, "% s"

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v5, v5, Lio/github/ybshayu/ns/data/DataHub$TmcSeg;->status:I

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const/16 v5, 0x5d

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 1373
    add-int/lit8 v2, v2, 0x1

    goto :goto_4

    .line 1379
    :cond_6
    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1380
    if-eqz p2, :cond_7

    .line 1381
    invoke-virtual {p0}, Lio/github/ybshayu/ns/data/DataHub;->fl()Lio/github/ybshayu/ns/diag/FlightLog;

    move-result-object p2

    new-instance p5, Ljava/lang/StringBuilder;

    invoke-direct {p5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u8def\u51b5 enabled="

    invoke-virtual {p5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p5, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string p1, " \u5269\u4f59="

    invoke-virtual {p5, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p5, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, "m \u603b="

    invoke-virtual {p5, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p5, p4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, "m \u6bb5="

    invoke-virtual {p5, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p1, p0, Lio/github/ybshayu/ns/data/DataHub;->tmc:Lio/github/ybshayu/ns/data/DataHub$Tmc;

    iget-object p1, p1, Lio/github/ybshayu/ns/data/DataHub$Tmc;->segs:[Lio/github/ybshayu/ns/data/DataHub$TmcSeg;

    array-length p1, p1

    invoke-virtual {p5, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " "

    invoke-virtual {p5, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p3, "TMC"

    invoke-virtual {p2, p3, p1}, Lio/github/ybshayu/ns/diag/FlightLog;->log(Ljava/lang/String;Ljava/lang/String;)V

    .line 1386
    :cond_7
    if-eqz v3, :cond_8

    invoke-virtual {p0}, Lio/github/ybshayu/ns/data/DataHub;->notifyNav()V

    .line 1387
    :cond_8
    return-void

    .line 1379
    :catchall_0
    move-exception p1

    :try_start_1
    monitor-exit v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_6

    :goto_5
    throw p1

    :goto_6
    goto :goto_5
.end method

.method public updateTrack(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;J)V
    .locals 10

    .line 1728
    iget-object v0, p0, Lio/github/ybshayu/ns/data/DataHub;->music:Lio/github/ybshayu/ns/data/DataHub$Music;

    monitor-enter v0

    .line 1729
    nop

    .line 1730
    const/4 v1, 0x0

    if-eqz p1, :cond_2

    :try_start_0
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v2

    if-lez v2, :cond_2

    iget-object v2, p0, Lio/github/ybshayu/ns/data/DataHub;->music:Lio/github/ybshayu/ns/data/DataHub$Music;

    iget-object v2, v2, Lio/github/ybshayu/ns/data/DataHub$Music;->title:Ljava/lang/String;

    invoke-virtual {p1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_2

    .line 1731
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v2

    .line 1734
    iget-object v4, p0, Lio/github/ybshayu/ns/data/DataHub;->prevTitle:Ljava/lang/String;

    invoke-virtual {p1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    const/4 v5, 0x1

    if-eqz v4, :cond_0

    iget-wide v6, p0, Lio/github/ybshayu/ns/data/DataHub;->lastTrackChangeAt:J

    sub-long v6, v2, v6

    const-wide/16 v8, 0xbb8

    cmp-long v4, v6, v8

    if-gez v4, :cond_0

    const/4 v4, 0x1

    goto :goto_0

    :cond_0
    const/4 v4, 0x0

    .line 1736
    :goto_0
    if-nez v4, :cond_1

    .line 1737
    iget-object v1, p0, Lio/github/ybshayu/ns/data/DataHub;->music:Lio/github/ybshayu/ns/data/DataHub$Music;

    iget-object v1, v1, Lio/github/ybshayu/ns/data/DataHub$Music;->title:Ljava/lang/String;

    iput-object v1, p0, Lio/github/ybshayu/ns/data/DataHub;->prevTitle:Ljava/lang/String;

    .line 1738
    iput-wide v2, p0, Lio/github/ybshayu/ns/data/DataHub;->lastTrackChangeAt:J

    .line 1739
    const/4 v1, 0x1

    goto :goto_1

    .line 1741
    :cond_1
    nop

    .line 1743
    :goto_1
    iget-object v2, p0, Lio/github/ybshayu/ns/data/DataHub;->music:Lio/github/ybshayu/ns/data/DataHub$Music;

    iput-object p1, v2, Lio/github/ybshayu/ns/data/DataHub$Music;->title:Ljava/lang/String;

    goto :goto_2

    .line 1757
    :catchall_0
    move-exception p1

    goto/16 :goto_4

    .line 1745
    :cond_2
    :goto_2
    if-eqz p2, :cond_3

    iget-object v2, p0, Lio/github/ybshayu/ns/data/DataHub;->music:Lio/github/ybshayu/ns/data/DataHub$Music;

    iput-object p2, v2, Lio/github/ybshayu/ns/data/DataHub$Music;->artist:Ljava/lang/String;

    .line 1746
    :cond_3
    if-eqz p3, :cond_4

    iget-object p2, p0, Lio/github/ybshayu/ns/data/DataHub;->music:Lio/github/ybshayu/ns/data/DataHub$Music;

    iput-object p3, p2, Lio/github/ybshayu/ns/data/DataHub$Music;->album:Ljava/lang/String;

    .line 1747
    :cond_4
    const-wide/16 p2, 0x0

    cmp-long v2, p4, p2

    if-lez v2, :cond_5

    iget-object v2, p0, Lio/github/ybshayu/ns/data/DataHub;->music:Lio/github/ybshayu/ns/data/DataHub$Music;

    iput-wide p4, v2, Lio/github/ybshayu/ns/data/DataHub$Music;->durationMs:J

    .line 1748
    :cond_5
    if-eqz p1, :cond_6

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v2

    if-lez v2, :cond_6

    iget-object v2, p0, Lio/github/ybshayu/ns/data/DataHub;->music:Lio/github/ybshayu/ns/data/DataHub$Music;

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v3

    iput-wide v3, v2, Lio/github/ybshayu/ns/data/DataHub$Music;->lastMetaAt:J

    .line 1749
    :cond_6
    if-eqz v1, :cond_8

    .line 1750
    iget-object v1, p0, Lio/github/ybshayu/ns/data/DataHub;->music:Lio/github/ybshayu/ns/data/DataHub$Music;

    iput-wide p2, v1, Lio/github/ybshayu/ns/data/DataHub$Music;->playedMs:J

    .line 1751
    iget-object v1, p0, Lio/github/ybshayu/ns/data/DataHub;->music:Lio/github/ybshayu/ns/data/DataHub$Music;

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v2

    iput-wide v2, v1, Lio/github/ybshayu/ns/data/DataHub$Music;->trackStartMs:J

    .line 1752
    iget-object v1, p0, Lio/github/ybshayu/ns/data/DataHub;->music:Lio/github/ybshayu/ns/data/DataHub$Music;

    const-string v2, ""

    iput-object v2, v1, Lio/github/ybshayu/ns/data/DataHub$Music;->lyricLine:Ljava/lang/String;

    .line 1753
    const-string v1, ""

    iput-object v1, p0, Lio/github/ybshayu/ns/data/DataHub;->lastLyricLine:Ljava/lang/String;

    .line 1754
    invoke-virtual {p0}, Lio/github/ybshayu/ns/data/DataHub;->fl()Lio/github/ybshayu/ns/diag/FlightLog;

    move-result-object v1

    const-string v2, "MUSIC"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "\u5207\u6b4c \u2192 "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1755
    cmp-long p1, p4, p2

    if-lez p1, :cond_7

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p2, " \u65f6\u957f"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-wide/16 p2, 0x3e8

    div-long/2addr p4, p2

    invoke-virtual {p1, p4, p5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string p2, "s"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    goto :goto_3

    :cond_7
    const-string p1, ""

    :goto_3
    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 1754
    invoke-virtual {v1, v2, p1}, Lio/github/ybshayu/ns/diag/FlightLog;->log(Ljava/lang/String;Ljava/lang/String;)V

    .line 1757
    :cond_8
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1758
    invoke-virtual {p0}, Lio/github/ybshayu/ns/data/DataHub;->notifyMusic()V

    .line 1759
    return-void

    .line 1757
    :goto_4
    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1
.end method

.method public updateTrafficLight(IIIII)V
    .locals 18

    .line 1271
    move-object/from16 v1, p0

    move/from16 v0, p2

    move/from16 v2, p3

    move/from16 v3, p4

    move/from16 v4, p5

    iget-object v5, v1, Lio/github/ybshayu/ns/data/DataHub;->tl:Lio/github/ybshayu/ns/data/DataHub$TrafficLight;

    monitor-enter v5

    .line 1272
    :try_start_0
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v6

    .line 1280
    const/16 v8, -0x63

    if-gez p1, :cond_0

    const/16 v9, -0x63

    goto :goto_0

    :cond_0
    move/from16 v9, p1

    .line 1281
    :goto_0
    iget-object v10, v1, Lio/github/ybshayu/ns/data/DataHub;->tl:Lio/github/ybshayu/ns/data/DataHub$TrafficLight;

    iget v10, v10, Lio/github/ybshayu/ns/data/DataHub$TrafficLight;->status:I

    const/4 v11, 0x0

    const/4 v12, 0x1

    if-eq v9, v10, :cond_1

    const/4 v10, 0x1

    goto :goto_1

    :cond_1
    const/4 v10, 0x0

    .line 1282
    :goto_1
    if-eqz v10, :cond_3

    .line 1283
    iget v13, v1, Lio/github/ybshayu/ns/data/DataHub;->tlPrevStatus:I

    if-ne v9, v13, :cond_2

    iget v13, v1, Lio/github/ybshayu/ns/data/DataHub;->tlPrevStatus:I

    if-eq v13, v8, :cond_2

    iget-object v13, v1, Lio/github/ybshayu/ns/data/DataHub;->tl:Lio/github/ybshayu/ns/data/DataHub$TrafficLight;

    iget v13, v13, Lio/github/ybshayu/ns/data/DataHub$TrafficLight;->status:I

    if-eq v13, v8, :cond_2

    iget-wide v13, v1, Lio/github/ybshayu/ns/data/DataHub;->tlChangedAt:J

    sub-long v13, v6, v13

    const-wide/16 v15, 0x4b0

    cmp-long v17, v13, v15

    if-gez v17, :cond_2

    .line 1288
    nop

    .line 1289
    iget-object v8, v1, Lio/github/ybshayu/ns/data/DataHub;->tl:Lio/github/ybshayu/ns/data/DataHub$TrafficLight;

    iget v8, v8, Lio/github/ybshayu/ns/data/DataHub$TrafficLight;->status:I

    goto :goto_2

    .line 1291
    :cond_2
    iget-object v11, v1, Lio/github/ybshayu/ns/data/DataHub;->tl:Lio/github/ybshayu/ns/data/DataHub$TrafficLight;

    iget v11, v11, Lio/github/ybshayu/ns/data/DataHub$TrafficLight;->status:I

    iput v11, v1, Lio/github/ybshayu/ns/data/DataHub;->tlPrevStatus:I

    .line 1292
    iget-object v11, v1, Lio/github/ybshayu/ns/data/DataHub;->tl:Lio/github/ybshayu/ns/data/DataHub$TrafficLight;

    iput v9, v11, Lio/github/ybshayu/ns/data/DataHub$TrafficLight;->status:I

    .line 1293
    iput-wide v6, v1, Lio/github/ybshayu/ns/data/DataHub;->tlChangedAt:J

    .line 1295
    if-ne v9, v8, :cond_3

    iget-object v8, v1, Lio/github/ybshayu/ns/data/DataHub;->tl:Lio/github/ybshayu/ns/data/DataHub$TrafficLight;

    iput-wide v6, v8, Lio/github/ybshayu/ns/data/DataHub$TrafficLight;->clearedAt:J

    .line 1298
    :cond_3
    move v11, v10

    :goto_2
    iget-object v8, v1, Lio/github/ybshayu/ns/data/DataHub;->tl:Lio/github/ybshayu/ns/data/DataHub$TrafficLight;

    iput v0, v8, Lio/github/ybshayu/ns/data/DataHub$TrafficLight;->redLeft:I

    .line 1299
    iget-object v8, v1, Lio/github/ybshayu/ns/data/DataHub;->tl:Lio/github/ybshayu/ns/data/DataHub$TrafficLight;

    iput v2, v8, Lio/github/ybshayu/ns/data/DataHub$TrafficLight;->greenLast:I

    .line 1300
    iget-object v8, v1, Lio/github/ybshayu/ns/data/DataHub;->tl:Lio/github/ybshayu/ns/data/DataHub$TrafficLight;

    iput v3, v8, Lio/github/ybshayu/ns/data/DataHub$TrafficLight;->dir:I

    .line 1301
    iget-object v8, v1, Lio/github/ybshayu/ns/data/DataHub;->tl:Lio/github/ybshayu/ns/data/DataHub$TrafficLight;

    iput v4, v8, Lio/github/ybshayu/ns/data/DataHub$TrafficLight;->waitRound:I

    .line 1302
    iget-object v8, v1, Lio/github/ybshayu/ns/data/DataHub;->tl:Lio/github/ybshayu/ns/data/DataHub$TrafficLight;

    iput-wide v6, v8, Lio/github/ybshayu/ns/data/DataHub$TrafficLight;->updatedMs:J

    .line 1303
    const/4 v8, 0x4

    if-eqz v11, :cond_6

    .line 1304
    invoke-virtual/range {p0 .. p0}, Lio/github/ybshayu/ns/data/DataHub;->fl()Lio/github/ybshayu/ns/diag/FlightLog;

    move-result-object v9

    const-string v10, "TL"

    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13}, Ljava/lang/StringBuilder;-><init>()V

    const-string v14, "\u706f\u6001\u53d8\u5316 status="

    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v14, v1, Lio/github/ybshayu/ns/data/DataHub;->tl:Lio/github/ybshayu/ns/data/DataHub$TrafficLight;

    iget v14, v14, Lio/github/ybshayu/ns/data/DataHub$TrafficLight;->status:I

    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 1305
    iget-object v14, v1, Lio/github/ybshayu/ns/data/DataHub;->tl:Lio/github/ybshayu/ns/data/DataHub$TrafficLight;

    iget v14, v14, Lio/github/ybshayu/ns/data/DataHub$TrafficLight;->status:I

    if-ne v14, v12, :cond_4

    const-string v8, "(\u7ea2)"

    goto :goto_3

    :cond_4
    iget-object v12, v1, Lio/github/ybshayu/ns/data/DataHub;->tl:Lio/github/ybshayu/ns/data/DataHub$TrafficLight;

    iget v12, v12, Lio/github/ybshayu/ns/data/DataHub$TrafficLight;->status:I

    if-ne v12, v8, :cond_5

    const-string v8, "(\u7eff)"

    goto :goto_3

    :cond_5
    const-string v8, "(\u65e0)"

    :goto_3
    invoke-virtual {v13, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v8, " red="

    invoke-virtual {v13, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, " greenLast="

    invoke-virtual {v13, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, " dir="

    invoke-virtual {v13, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, " waitRound="

    invoke-virtual {v13, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 1304
    invoke-virtual {v9, v10, v0}, Lio/github/ybshayu/ns/diag/FlightLog;->log(Ljava/lang/String;Ljava/lang/String;)V

    .line 1308
    iput-wide v6, v1, Lio/github/ybshayu/ns/data/DataHub;->fullTlAt:J

    goto :goto_5

    .line 1309
    :cond_6
    iget-wide v9, v1, Lio/github/ybshayu/ns/data/DataHub;->fullTlAt:J

    const-wide/16 v13, 0x3e8

    invoke-direct {v1, v9, v10, v13, v14}, Lio/github/ybshayu/ns/data/DataHub;->due(JJ)Z

    move-result v9

    if-eqz v9, :cond_9

    .line 1310
    iput-wide v6, v1, Lio/github/ybshayu/ns/data/DataHub;->fullTlAt:J

    .line 1314
    invoke-virtual/range {p0 .. p0}, Lio/github/ybshayu/ns/data/DataHub;->fl()Lio/github/ybshayu/ns/diag/FlightLog;

    move-result-object v6

    const-string v7, "TL"

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "\u706f\u6001 status="

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v10, v1, Lio/github/ybshayu/ns/data/DataHub;->tl:Lio/github/ybshayu/ns/data/DataHub$TrafficLight;

    iget v10, v10, Lio/github/ybshayu/ns/data/DataHub$TrafficLight;->status:I

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 1315
    iget-object v10, v1, Lio/github/ybshayu/ns/data/DataHub;->tl:Lio/github/ybshayu/ns/data/DataHub$TrafficLight;

    iget v10, v10, Lio/github/ybshayu/ns/data/DataHub$TrafficLight;->status:I

    if-ne v10, v12, :cond_7

    const-string v8, "(\u7ea2)"

    goto :goto_4

    :cond_7
    iget-object v10, v1, Lio/github/ybshayu/ns/data/DataHub;->tl:Lio/github/ybshayu/ns/data/DataHub$TrafficLight;

    iget v10, v10, Lio/github/ybshayu/ns/data/DataHub$TrafficLight;->status:I

    if-ne v10, v8, :cond_8

    const-string v8, "(\u7eff)"

    goto :goto_4

    :cond_8
    const-string v8, "(\u65e0)"

    :goto_4
    invoke-virtual {v9, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v8, " red="

    invoke-virtual {v9, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, " greenLast="

    invoke-virtual {v9, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, " dir="

    invoke-virtual {v9, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, " waitRound="

    invoke-virtual {v9, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 1314
    invoke-virtual {v6, v7, v0}, Lio/github/ybshayu/ns/diag/FlightLog;->log(Ljava/lang/String;Ljava/lang/String;)V

    .line 1319
    :cond_9
    :goto_5
    monitor-exit v5
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1321
    if-eqz v11, :cond_a

    invoke-virtual/range {p0 .. p0}, Lio/github/ybshayu/ns/data/DataHub;->notifyNav()V

    .line 1322
    :cond_a
    return-void

    .line 1319
    :catchall_0
    move-exception v0

    :try_start_1
    monitor-exit v5
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v0
.end method

.method public vehicle()Lio/github/ybshayu/ns/data/VehicleProvider;
    .locals 1

    .line 1779
    iget-object v0, p0, Lio/github/ybshayu/ns/data/DataHub;->vehicleProvider:Lio/github/ybshayu/ns/data/VehicleProvider;

    return-object v0
.end method

.method public weather()Lio/github/ybshayu/ns/data/WeatherProvider;
    .locals 1

    .line 1795
    iget-object v0, p0, Lio/github/ybshayu/ns/data/DataHub;->weatherProvider:Lio/github/ybshayu/ns/data/WeatherProvider;

    return-object v0
.end method
