.class public final Lio/github/ybshayu/ns/data/WeatherProvider;
.super Ljava/lang/Object;
.source "WeatherProvider.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lio/github/ybshayu/ns/data/WeatherProvider$Done;
    }
.end annotation


# static fields
.field private static final CONNECT_TIMEOUT:I = 0x1f40

.field private static final FRESH_MS:J = 0x1b7740L

.field private static final LOC_FRESH_MS:J = 0x1b7740L

.field private static final POLL_MS:J = 0xea60L

.field private static final READ_TIMEOUT:I = 0x2710

.field private static final RETRY_MS:J = 0x2bf20L

.field public static final STALE_MS:J = 0x2932e00L

.field private static final TAG:Ljava/lang/String; = "Weather"

.field private static final UA:Ljava/lang/String; = "Mozilla/5.0 (Linux; Android 4.4.3; NisaLauncher) AppleWebKit/537.36"

.field private static final URL_IP:Ljava/lang/String; = "http://ip-api.com/json/?fields=status,lat,lon,city"

.field private static final URL_REGEO:Ljava/lang/String; = "https://www.amap.com/service/regeo?longitude="

.field private static final URL_WEATHER:Ljava/lang/String; = "https://www.amap.com/service/weather?adcode="


# instance fields
.field private final bg:Ljava/util/concurrent/ExecutorService;

.field private volatile busy:Z

.field private ctx:Landroid/content/Context;

.field private final hub:Lio/github/ybshayu/ns/data/DataHub;

.field private lastAttemptMs:J

.field private volatile lastFetchLat:D

.field private volatile lastFetchLon:D

.field private volatile lastFetchPosValid:Z

.field private final main:Landroid/os/Handler;

.field private netWatcher:Landroid/content/BroadcastReceiver;

.field private final poll:Ljava/lang/Runnable;

.field private final prefs:Lio/github/ybshayu/ns/data/Prefs;

.field private started:Z


# direct methods
.method public constructor <init>(Lio/github/ybshayu/ns/data/DataHub;Landroid/os/Handler;)V
    .locals 2

    .line 108
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 85
    invoke-static {}, Ljava/util/concurrent/Executors;->newSingleThreadExecutor()Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    iput-object v0, p0, Lio/github/ybshayu/ns/data/WeatherProvider;->bg:Ljava/util/concurrent/ExecutorService;

    .line 97
    const-wide/high16 v0, 0x7ff8000000000000L    # Double.NaN

    iput-wide v0, p0, Lio/github/ybshayu/ns/data/WeatherProvider;->lastFetchLat:D

    iput-wide v0, p0, Lio/github/ybshayu/ns/data/WeatherProvider;->lastFetchLon:D

    .line 100
    new-instance v0, Lio/github/ybshayu/ns/data/WeatherProvider$1;

    invoke-direct {v0, p0}, Lio/github/ybshayu/ns/data/WeatherProvider$1;-><init>(Lio/github/ybshayu/ns/data/WeatherProvider;)V

    iput-object v0, p0, Lio/github/ybshayu/ns/data/WeatherProvider;->poll:Ljava/lang/Runnable;

    .line 109
    iput-object p1, p0, Lio/github/ybshayu/ns/data/WeatherProvider;->hub:Lio/github/ybshayu/ns/data/DataHub;

    .line 110
    iput-object p2, p0, Lio/github/ybshayu/ns/data/WeatherProvider;->main:Landroid/os/Handler;

    .line 111
    invoke-virtual {p1}, Lio/github/ybshayu/ns/data/DataHub;->prefs()Lio/github/ybshayu/ns/data/Prefs;

    move-result-object p1

    iput-object p1, p0, Lio/github/ybshayu/ns/data/WeatherProvider;->prefs:Lio/github/ybshayu/ns/data/Prefs;

    .line 112
    return-void
.end method

.method static synthetic access$000(Lio/github/ybshayu/ns/data/WeatherProvider;)Z
    .locals 0

    .line 52
    iget-boolean p0, p0, Lio/github/ybshayu/ns/data/WeatherProvider;->started:Z

    return p0
.end method

.method static synthetic access$100(Lio/github/ybshayu/ns/data/WeatherProvider;)Z
    .locals 0

    .line 52
    invoke-direct {p0}, Lio/github/ybshayu/ns/data/WeatherProvider;->shouldRefresh()Z

    move-result p0

    return p0
.end method

.method static synthetic access$200(Lio/github/ybshayu/ns/data/WeatherProvider;Lio/github/ybshayu/ns/data/WeatherProvider$Done;)V
    .locals 0

    .line 52
    invoke-direct {p0, p1}, Lio/github/ybshayu/ns/data/WeatherProvider;->fetch(Lio/github/ybshayu/ns/data/WeatherProvider$Done;)V

    return-void
.end method

.method static synthetic access$300(Lio/github/ybshayu/ns/data/WeatherProvider;)Landroid/os/Handler;
    .locals 0

    .line 52
    iget-object p0, p0, Lio/github/ybshayu/ns/data/WeatherProvider;->main:Landroid/os/Handler;

    return-object p0
.end method

.method static synthetic access$400(Lio/github/ybshayu/ns/data/WeatherProvider;)Z
    .locals 0

    .line 52
    invoke-direct {p0}, Lio/github/ybshayu/ns/data/WeatherProvider;->hasNetwork()Z

    move-result p0

    return p0
.end method

.method static synthetic access$500(Lio/github/ybshayu/ns/data/WeatherProvider;)Ljava/lang/String;
    .locals 0

    .line 52
    invoke-direct {p0}, Lio/github/ybshayu/ns/data/WeatherProvider;->doFetch()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$600(Lio/github/ybshayu/ns/data/WeatherProvider;)Lio/github/ybshayu/ns/data/DataHub;
    .locals 0

    .line 52
    iget-object p0, p0, Lio/github/ybshayu/ns/data/WeatherProvider;->hub:Lio/github/ybshayu/ns/data/DataHub;

    return-object p0
.end method

.method static synthetic access$702(Lio/github/ybshayu/ns/data/WeatherProvider;Z)Z
    .locals 0

    .line 52
    iput-boolean p1, p0, Lio/github/ybshayu/ns/data/WeatherProvider;->busy:Z

    return p1
.end method

.method private static addIf(Ljava/util/ArrayList;I)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList<",
            "Ljava/lang/Integer;",
            ">;I)V"
        }
    .end annotation

    .line 478
    if-gtz p1, :cond_0

    return-void

    .line 479
    :cond_0
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 480
    :cond_1
    return-void
.end method

.method private amapLocation()[D
    .locals 7

    .line 226
    iget-object v0, p0, Lio/github/ybshayu/ns/data/WeatherProvider;->hub:Lio/github/ybshayu/ns/data/DataHub;

    iget-object v0, v0, Lio/github/ybshayu/ns/data/DataHub;->carPos:Lio/github/ybshayu/ns/data/DataHub$CarPos;

    .line 227
    monitor-enter v0

    .line 228
    :try_start_0
    invoke-virtual {v0}, Lio/github/ybshayu/ns/data/DataHub$CarPos;->valid()Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_0

    monitor-exit v0

    return-object v2

    .line 229
    :cond_0
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v3

    iget-wide v5, v0, Lio/github/ybshayu/ns/data/DataHub$CarPos;->updatedMs:J

    sub-long/2addr v3, v5

    const-wide/32 v5, 0xea60

    cmp-long v1, v3, v5

    if-lez v1, :cond_1

    monitor-exit v0

    return-object v2

    .line 230
    :cond_1
    const/4 v1, 0x2

    new-array v1, v1, [D

    const/4 v2, 0x0

    iget-wide v3, v0, Lio/github/ybshayu/ns/data/DataHub$CarPos;->lon:D

    aput-wide v3, v1, v2

    const/4 v2, 0x1

    iget-wide v3, v0, Lio/github/ybshayu/ns/data/DataHub$CarPos;->lat:D

    aput-wide v3, v1, v2

    monitor-exit v0

    return-object v1

    .line 231
    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method private static candidates(Lorg/json/JSONObject;)[I
    .locals 4

    .line 465
    const-string v0, "cityadcode"

    invoke-static {p0, v0}, Lio/github/ybshayu/ns/data/WeatherProvider;->num(Lorg/json/JSONObject;Ljava/lang/String;)I

    move-result v0

    .line 466
    const-string v1, "adcode"

    invoke-static {p0, v1}, Lio/github/ybshayu/ns/data/WeatherProvider;->num(Lorg/json/JSONObject;Ljava/lang/String;)I

    move-result v1

    .line 467
    const-string v2, "provinceadcode"

    invoke-static {p0, v2}, Lio/github/ybshayu/ns/data/WeatherProvider;->num(Lorg/json/JSONObject;Ljava/lang/String;)I

    move-result p0

    .line 468
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 469
    invoke-static {v2, v0}, Lio/github/ybshayu/ns/data/WeatherProvider;->addIf(Ljava/util/ArrayList;I)V

    .line 470
    invoke-static {v2, v1}, Lio/github/ybshayu/ns/data/WeatherProvider;->addIf(Ljava/util/ArrayList;I)V

    .line 471
    invoke-static {v2, p0}, Lio/github/ybshayu/ns/data/WeatherProvider;->addIf(Ljava/util/ArrayList;I)V

    .line 472
    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result p0

    new-array v0, p0, [I

    .line 473
    const/4 v1, 0x0

    :goto_0
    if-ge v1, p0, :cond_0

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    aput v3, v0, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 474
    :cond_0
    return-object v0
.end method

.method private currentLocation()[D
    .locals 1

    .line 220
    invoke-direct {p0}, Lio/github/ybshayu/ns/data/WeatherProvider;->amapLocation()[D

    move-result-object v0

    .line 221
    if-nez v0, :cond_0

    invoke-direct {p0}, Lio/github/ybshayu/ns/data/WeatherProvider;->lastLocation()[D

    move-result-object v0

    .line 222
    :cond_0
    return-object v0
.end method

.method private static distanceMeters(DDDD)D
    .locals 4

    .line 236
    nop

    .line 237
    sub-double v0, p4, p0

    invoke-static {v0, v1}, Ljava/lang/Math;->toRadians(D)D

    move-result-wide v0

    .line 238
    sub-double/2addr p6, p2

    invoke-static {p6, p7}, Ljava/lang/Math;->toRadians(D)D

    move-result-wide p2

    .line 239
    const-wide/high16 p6, 0x4000000000000000L    # 2.0

    div-double/2addr v0, p6

    invoke-static {v0, v1}, Ljava/lang/Math;->sin(D)D

    move-result-wide v2

    invoke-static {v0, v1}, Ljava/lang/Math;->sin(D)D

    move-result-wide v0

    mul-double v2, v2, v0

    .line 240
    invoke-static {p0, p1}, Ljava/lang/Math;->toRadians(D)D

    move-result-wide p0

    invoke-static {p0, p1}, Ljava/lang/Math;->cos(D)D

    move-result-wide p0

    invoke-static {p4, p5}, Ljava/lang/Math;->toRadians(D)D

    move-result-wide p4

    invoke-static {p4, p5}, Ljava/lang/Math;->cos(D)D

    move-result-wide p4

    mul-double p0, p0, p4

    div-double/2addr p2, p6

    .line 241
    invoke-static {p2, p3}, Ljava/lang/Math;->sin(D)D

    move-result-wide p4

    mul-double p0, p0, p4

    invoke-static {p2, p3}, Ljava/lang/Math;->sin(D)D

    move-result-wide p2

    mul-double p0, p0, p2

    add-double/2addr v2, p0

    .line 242
    invoke-static {v2, v3}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide p0

    const-wide/high16 p2, 0x3ff0000000000000L    # 1.0

    sub-double/2addr p2, v2

    invoke-static {p2, p3}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide p2

    invoke-static {p0, p1, p2, p3}, Ljava/lang/Math;->atan2(DD)D

    move-result-wide p0

    const-wide p2, 0x41684dae00000000L    # 1.2742E7

    mul-double p2, p2, p0

    return-wide p2
.end method

.method private doFetch()Ljava/lang/String;
    .locals 12

    .line 303
    nop

    .line 304
    iget-object v0, p0, Lio/github/ybshayu/ns/data/WeatherProvider;->prefs:Lio/github/ybshayu/ns/data/Prefs;

    invoke-virtual {v0}, Lio/github/ybshayu/ns/data/Prefs;->getWeatherManualAdcode()I

    move-result v0

    .line 305
    const-string v1, " "

    const-string v2, "WEA"

    const/4 v3, 0x0

    const/4 v4, 0x1

    const/4 v5, 0x0

    if-lez v0, :cond_0

    .line 306
    new-array v6, v4, [I

    aput v0, v6, v3

    .line 307
    iget-object v0, p0, Lio/github/ybshayu/ns/data/WeatherProvider;->prefs:Lio/github/ybshayu/ns/data/Prefs;

    invoke-virtual {v0}, Lio/github/ybshayu/ns/data/Prefs;->getWeatherManualName()Ljava/lang/String;

    move-result-object v0

    goto/16 :goto_1

    .line 312
    :cond_0
    nop

    .line 313
    invoke-direct {p0}, Lio/github/ybshayu/ns/data/WeatherProvider;->amapLocation()[D

    move-result-object v0

    .line 314
    if-nez v0, :cond_1

    .line 315
    nop

    .line 316
    invoke-direct {p0}, Lio/github/ybshayu/ns/data/WeatherProvider;->lastLocation()[D

    move-result-object v0

    const-string v6, "GPS"

    goto :goto_0

    .line 314
    :cond_1
    const-string v6, "\u9ad8\u5fb7"

    .line 318
    :goto_0
    if-nez v0, :cond_2

    .line 319
    nop

    .line 320
    invoke-direct {p0}, Lio/github/ybshayu/ns/data/WeatherProvider;->ipLocation2()[D

    move-result-object v0

    const-string v6, "IP(ipapi.co)"

    .line 322
    :cond_2
    if-nez v0, :cond_3

    .line 323
    nop

    .line 324
    invoke-direct {p0}, Lio/github/ybshayu/ns/data/WeatherProvider;->ipLocation()[D

    move-result-object v0

    const-string v6, "IP(ip-api)"

    .line 327
    :cond_3
    if-nez v0, :cond_5

    .line 329
    iget-object v0, p0, Lio/github/ybshayu/ns/data/WeatherProvider;->prefs:Lio/github/ybshayu/ns/data/Prefs;

    invoke-virtual {v0}, Lio/github/ybshayu/ns/data/Prefs;->getWeatherAdcode()I

    move-result v0

    .line 330
    if-lez v0, :cond_4

    .line 331
    new-array v6, v4, [I

    aput v0, v6, v3

    .line 332
    iget-object v7, p0, Lio/github/ybshayu/ns/data/WeatherProvider;->prefs:Lio/github/ybshayu/ns/data/Prefs;

    invoke-virtual {v7}, Lio/github/ybshayu/ns/data/Prefs;->getWeatherCity()Ljava/lang/String;

    move-result-object v7

    .line 333
    iget-object v8, p0, Lio/github/ybshayu/ns/data/WeatherProvider;->hub:Lio/github/ybshayu/ns/data/DataHub;

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "\u5b9a\u4f4d\u5931\u8d25 \u2192 \u7528\u4e0a\u6b21\u7684 adcode="

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v8, v2, v0}, Lio/github/ybshayu/ns/data/DataHub;->logPublic(Ljava/lang/String;Ljava/lang/String;)V

    .line 338
    move-object v0, v7

    goto/16 :goto_1

    .line 335
    :cond_4
    iget-object v0, p0, Lio/github/ybshayu/ns/data/WeatherProvider;->hub:Lio/github/ybshayu/ns/data/DataHub;

    const-string v1, "\u5b9a\u4f4d\u5931\u8d25\u4e14\u6ca1\u6709\u5386\u53f2 adcode\uff0c\u5929\u6c14\u4e0d\u53ef\u7528"

    invoke-virtual {v0, v2, v1}, Lio/github/ybshayu/ns/data/DataHub;->logPublic(Ljava/lang/String;Ljava/lang/String;)V

    .line 336
    const-string v0, "\u5b9a\u4f4d\u5931\u8d25\uff0c\u5929\u6c14\u4e0d\u53ef\u7528"

    return-object v0

    .line 339
    :cond_5
    iget-object v7, p0, Lio/github/ybshayu/ns/data/WeatherProvider;->hub:Lio/github/ybshayu/ns/data/DataHub;

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "\u5b9a\u4f4d\u6e90="

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget-wide v9, v0, v3

    invoke-virtual {v8, v9, v10}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    const-string v6, ","

    invoke-virtual {v8, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget-wide v9, v0, v4

    invoke-virtual {v8, v9, v10}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    const-string v6, " \u2192 \u53cd\u67e5\u57ce\u5e02"

    invoke-virtual {v8, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v7, v2, v6}, Lio/github/ybshayu/ns/data/DataHub;->logPublic(Ljava/lang/String;Ljava/lang/String;)V

    .line 340
    aget-wide v6, v0, v3

    aget-wide v8, v0, v4

    invoke-direct {p0, v6, v7, v8, v9}, Lio/github/ybshayu/ns/data/WeatherProvider;->regeo(DD)Lorg/json/JSONObject;

    move-result-object v6

    .line 341
    const-string v7, "\u5b9a\u4f4d\u89e3\u6790\u5931\u8d25\uff0c\u5929\u6c14\u4e0d\u53ef\u7528"

    if-nez v6, :cond_7

    .line 342
    iget-object v0, p0, Lio/github/ybshayu/ns/data/WeatherProvider;->prefs:Lio/github/ybshayu/ns/data/Prefs;

    invoke-virtual {v0}, Lio/github/ybshayu/ns/data/Prefs;->getWeatherAdcode()I

    move-result v0

    .line 343
    if-lez v0, :cond_6

    .line 344
    new-array v6, v4, [I

    aput v0, v6, v3

    .line 345
    iget-object v7, p0, Lio/github/ybshayu/ns/data/WeatherProvider;->prefs:Lio/github/ybshayu/ns/data/Prefs;

    invoke-virtual {v7}, Lio/github/ybshayu/ns/data/Prefs;->getWeatherCity()Ljava/lang/String;

    move-result-object v7

    .line 346
    iget-object v8, p0, Lio/github/ybshayu/ns/data/WeatherProvider;->hub:Lio/github/ybshayu/ns/data/DataHub;

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "\u53cd\u67e5\u5931\u8d25 \u2192 \u7528\u4e0a\u6b21\u7684 adcode="

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v8, v2, v0}, Lio/github/ybshayu/ns/data/DataHub;->logPublic(Ljava/lang/String;Ljava/lang/String;)V

    .line 350
    move-object v0, v7

    goto :goto_1

    .line 348
    :cond_6
    return-object v7

    .line 351
    :cond_7
    const-string v5, "city"

    invoke-virtual {v6, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 352
    if-eqz v5, :cond_8

    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v8

    if-nez v8, :cond_9

    :cond_8
    const-string v5, "province"

    invoke-virtual {v6, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 353
    :cond_9
    invoke-static {v6}, Lio/github/ybshayu/ns/data/WeatherProvider;->candidates(Lorg/json/JSONObject;)[I

    move-result-object v6

    .line 354
    array-length v8, v6

    if-nez v8, :cond_a

    return-object v7

    .line 355
    :cond_a
    move-object v11, v5

    move-object v5, v0

    move-object v0, v11

    .line 361
    :goto_1
    const/4 v7, 0x0

    :goto_2
    array-length v8, v6

    if-ge v7, v8, :cond_f

    .line 362
    aget v8, v6, v7

    .line 363
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "https://www.amap.com/service/weather?adcode="

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-direct {p0, v9}, Lio/github/ybshayu/ns/data/WeatherProvider;->httpGet(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    .line 364
    if-nez v9, :cond_b

    const-string v0, "\u5929\u6c14\u83b7\u53d6\u5931\u8d25\uff08\u7f51\u7edc\uff09"

    return-object v0

    .line 365
    :cond_b
    invoke-direct {p0, v9, v0}, Lio/github/ybshayu/ns/data/WeatherProvider;->parseWeather(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v9

    if-eqz v9, :cond_e

    .line 366
    iget-object v6, p0, Lio/github/ybshayu/ns/data/WeatherProvider;->prefs:Lio/github/ybshayu/ns/data/Prefs;

    invoke-virtual {v6, v8}, Lio/github/ybshayu/ns/data/Prefs;->setWeatherAdcode(I)V

    .line 367
    iget-object v6, p0, Lio/github/ybshayu/ns/data/WeatherProvider;->prefs:Lio/github/ybshayu/ns/data/Prefs;

    if-nez v0, :cond_c

    const-string v7, ""

    goto :goto_3

    :cond_c
    move-object v7, v0

    :goto_3
    invoke-virtual {v6, v7}, Lio/github/ybshayu/ns/data/Prefs;->setWeatherCity(Ljava/lang/String;)V

    .line 368
    invoke-direct {p0}, Lio/github/ybshayu/ns/data/WeatherProvider;->persistCache()V

    .line 369
    if-eqz v5, :cond_d

    .line 370
    aget-wide v6, v5, v4

    iput-wide v6, p0, Lio/github/ybshayu/ns/data/WeatherProvider;->lastFetchLat:D

    .line 371
    aget-wide v6, v5, v3

    iput-wide v6, p0, Lio/github/ybshayu/ns/data/WeatherProvider;->lastFetchLon:D

    .line 372
    iput-boolean v4, p0, Lio/github/ybshayu/ns/data/WeatherProvider;->lastFetchPosValid:Z

    .line 374
    :cond_d
    iget-object v3, p0, Lio/github/ybshayu/ns/data/WeatherProvider;->hub:Lio/github/ybshayu/ns/data/DataHub;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "\u5929\u6c14 "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v5, p0, Lio/github/ybshayu/ns/data/WeatherProvider;->hub:Lio/github/ybshayu/ns/data/DataHub;

    iget-object v5, v5, Lio/github/ybshayu/ns/data/DataHub;->weather:Lio/github/ybshayu/ns/data/DataHub$Weather;

    iget-object v5, v5, Lio/github/ybshayu/ns/data/DataHub$Weather;->text:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v5, p0, Lio/github/ybshayu/ns/data/WeatherProvider;->hub:Lio/github/ybshayu/ns/data/DataHub;

    iget-object v5, v5, Lio/github/ybshayu/ns/data/DataHub;->weather:Lio/github/ybshayu/ns/data/DataHub$Weather;

    iget v5, v5, Lio/github/ybshayu/ns/data/DataHub$Weather;->temp:I

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v5, "\u00b0 "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v6, p0, Lio/github/ybshayu/ns/data/WeatherProvider;->hub:Lio/github/ybshayu/ns/data/DataHub;

    iget-object v6, v6, Lio/github/ybshayu/ns/data/DataHub;->weather:Lio/github/ybshayu/ns/data/DataHub$Weather;

    iget v6, v6, Lio/github/ybshayu/ns/data/DataHub$Weather;->tempMin:I

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v6, "~"

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v6, p0, Lio/github/ybshayu/ns/data/WeatherProvider;->hub:Lio/github/ybshayu/ns/data/DataHub;

    iget-object v6, v6, Lio/github/ybshayu/ns/data/DataHub;->weather:Lio/github/ybshayu/ns/data/DataHub$Weather;

    iget v6, v6, Lio/github/ybshayu/ns/data/DataHub$Weather;->tempMax:I

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v6, "\u00b0 ("

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v6, p0, Lio/github/ybshayu/ns/data/WeatherProvider;->hub:Lio/github/ybshayu/ns/data/DataHub;

    iget-object v6, v6, Lio/github/ybshayu/ns/data/DataHub;->weather:Lio/github/ybshayu/ns/data/DataHub$Weather;

    iget-object v6, v6, Lio/github/ybshayu/ns/data/DataHub$Weather;->reportTime:Ljava/lang/String;

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, ", adcode="

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v6, ")"

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v2, v4}, Lio/github/ybshayu/ns/data/DataHub;->logPublic(Ljava/lang/String;Ljava/lang/String;)V

    .line 378
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\u5929\u6c14\u5df2\u66f4\u65b0\uff1a"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, Lio/github/ybshayu/ns/data/WeatherProvider;->hub:Lio/github/ybshayu/ns/data/DataHub;

    iget-object v0, v0, Lio/github/ybshayu/ns/data/DataHub;->weather:Lio/github/ybshayu/ns/data/DataHub$Weather;

    iget v0, v0, Lio/github/ybshayu/ns/data/DataHub$Weather;->temp:I

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, Lio/github/ybshayu/ns/data/WeatherProvider;->hub:Lio/github/ybshayu/ns/data/DataHub;

    iget-object v0, v0, Lio/github/ybshayu/ns/data/DataHub;->weather:Lio/github/ybshayu/ns/data/DataHub$Weather;

    iget-object v0, v0, Lio/github/ybshayu/ns/data/DataHub$Weather;->text:Ljava/lang/String;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 361
    :cond_e
    add-int/lit8 v7, v7, 0x1

    goto/16 :goto_2

    .line 382
    :cond_f
    iget-object v0, p0, Lio/github/ybshayu/ns/data/WeatherProvider;->hub:Lio/github/ybshayu/ns/data/DataHub;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\u5929\u6c14\u63a5\u53e3\u6ca1\u6709\u8be5\u57ce\u5e02\u7684\u8fd4\u56de\uff0cadcode \u5019\u9009="

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    array-length v3, v6

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v2, v1}, Lio/github/ybshayu/ns/data/DataHub;->logPublic(Ljava/lang/String;Ljava/lang/String;)V

    .line 383
    const-string v0, "\u8be5\u5730\u533a\u6682\u65e0\u5929\u6c14\u6570\u636e"

    return-object v0
.end method

.method private fetch(Lio/github/ybshayu/ns/data/WeatherProvider$Done;)V
    .locals 3

    .line 259
    iget-boolean v0, p0, Lio/github/ybshayu/ns/data/WeatherProvider;->busy:Z

    if-eqz v0, :cond_1

    .line 260
    if-eqz p1, :cond_0

    const/4 v0, 0x0

    const-string v1, "\u6b63\u5728\u83b7\u53d6\u5929\u6c14\u2026"

    invoke-interface {p1, v0, v1}, Lio/github/ybshayu/ns/data/WeatherProvider$Done;->onDone(ZLjava/lang/String;)V

    .line 261
    :cond_0
    return-void

    .line 263
    :cond_1
    const/4 v0, 0x1

    iput-boolean v0, p0, Lio/github/ybshayu/ns/data/WeatherProvider;->busy:Z

    .line 264
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v1

    iput-wide v1, p0, Lio/github/ybshayu/ns/data/WeatherProvider;->lastAttemptMs:J

    .line 265
    iget-object v1, p0, Lio/github/ybshayu/ns/data/WeatherProvider;->hub:Lio/github/ybshayu/ns/data/DataHub;

    iget-object v1, v1, Lio/github/ybshayu/ns/data/DataHub;->weather:Lio/github/ybshayu/ns/data/DataHub$Weather;

    iput-boolean v0, v1, Lio/github/ybshayu/ns/data/DataHub$Weather;->loading:Z

    .line 267
    iget-object v0, p0, Lio/github/ybshayu/ns/data/WeatherProvider;->bg:Ljava/util/concurrent/ExecutorService;

    new-instance v1, Lio/github/ybshayu/ns/data/WeatherProvider$3;

    invoke-direct {v1, p0, p1}, Lio/github/ybshayu/ns/data/WeatherProvider$3;-><init>(Lio/github/ybshayu/ns/data/WeatherProvider;Lio/github/ybshayu/ns/data/WeatherProvider$Done;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 296
    return-void
.end method

.method private hasNetwork()Z
    .locals 3

    .line 247
    const/4 v0, 0x1

    :try_start_0
    iget-object v1, p0, Lio/github/ybshayu/ns/data/WeatherProvider;->ctx:Landroid/content/Context;

    const-string v2, "connectivity"

    .line 248
    invoke-virtual {v1, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/net/ConnectivityManager;

    .line 249
    invoke-virtual {v1}, Landroid/net/ConnectivityManager;->getActiveNetworkInfo()Landroid/net/NetworkInfo;

    move-result-object v1

    .line 250
    if-eqz v1, :cond_0

    invoke-virtual {v1}, Landroid/net/NetworkInfo;->isConnected()Z

    move-result v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0

    .line 251
    :catchall_0
    move-exception v1

    .line 252
    return v0
.end method

.method private httpGet(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    .line 554
    const/4 v0, 0x0

    invoke-direct {p0, p1, v0}, Lio/github/ybshayu/ns/data/WeatherProvider;->tryGet(Ljava/lang/String;Z)Ljava/lang/String;

    move-result-object v0

    .line 555
    if-nez v0, :cond_0

    const-string v1, "https://"

    invoke-virtual {p1, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 557
    const/4 v0, 0x1

    invoke-direct {p0, p1, v0}, Lio/github/ybshayu/ns/data/WeatherProvider;->tryGet(Ljava/lang/String;Z)Ljava/lang/String;

    move-result-object v0

    .line 559
    :cond_0
    return-object v0
.end method

.method private ipLocation()[D
    .locals 7

    .line 416
    const-string v0, "http://ip-api.com/json/?fields=status,lat,lon,city"

    invoke-direct {p0, v0}, Lio/github/ybshayu/ns/data/WeatherProvider;->httpGet(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 417
    const/4 v1, 0x0

    if-nez v0, :cond_0

    return-object v1

    .line 419
    :cond_0
    :try_start_0
    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2, v0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 420
    const-string v0, "success"

    const-string v3, "status"

    invoke-virtual {v2, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    return-object v1

    .line 421
    :cond_1
    const-string v0, "lat"

    const-wide/high16 v3, 0x7ff8000000000000L    # Double.NaN

    invoke-virtual {v2, v0, v3, v4}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v5

    .line 422
    const-string v0, "lon"

    invoke-virtual {v2, v0, v3, v4}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v2

    .line 423
    invoke-static {v5, v6}, Ljava/lang/Double;->isNaN(D)Z

    move-result v0

    if-nez v0, :cond_3

    invoke-static {v2, v3}, Ljava/lang/Double;->isNaN(D)Z

    move-result v0

    if-eqz v0, :cond_2

    goto :goto_0

    .line 424
    :cond_2
    const/4 v0, 0x2

    new-array v0, v0, [D

    const/4 v4, 0x0

    aput-wide v2, v0, v4

    const/4 v2, 0x1

    aput-wide v5, v0, v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object v0

    .line 423
    :cond_3
    :goto_0
    return-object v1

    .line 425
    :catchall_0
    move-exception v0

    .line 426
    return-object v1
.end method

.method private ipLocation2()[D
    .locals 7

    .line 432
    const-string v0, "https://ipapi.co/json/"

    invoke-direct {p0, v0}, Lio/github/ybshayu/ns/data/WeatherProvider;->httpGet(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 433
    const/4 v1, 0x0

    if-nez v0, :cond_0

    return-object v1

    .line 435
    :cond_0
    :try_start_0
    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2, v0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 436
    const-string v0, "latitude"

    const-wide/high16 v3, 0x7ff8000000000000L    # Double.NaN

    invoke-virtual {v2, v0, v3, v4}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v5

    .line 437
    const-string v0, "longitude"

    invoke-virtual {v2, v0, v3, v4}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v2

    .line 438
    invoke-static {v5, v6}, Ljava/lang/Double;->isNaN(D)Z

    move-result v0

    if-nez v0, :cond_2

    invoke-static {v2, v3}, Ljava/lang/Double;->isNaN(D)Z

    move-result v0

    if-eqz v0, :cond_1

    goto :goto_0

    .line 439
    :cond_1
    const/4 v0, 0x2

    new-array v0, v0, [D

    const/4 v4, 0x0

    aput-wide v2, v0, v4

    const/4 v2, 0x1

    aput-wide v5, v0, v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object v0

    .line 438
    :cond_2
    :goto_0
    return-object v1

    .line 440
    :catchall_0
    move-exception v0

    .line 441
    return-object v1
.end method

.method private lastLocation()[D
    .locals 15

    .line 395
    const/4 v0, 0x0

    :try_start_0
    iget-object v1, p0, Lio/github/ybshayu/ns/data/WeatherProvider;->ctx:Landroid/content/Context;

    const-string v2, "location"

    invoke-virtual {v1, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/location/LocationManager;

    .line 396
    if-nez v1, :cond_0

    return-object v0

    .line 397
    :cond_0
    const/4 v2, 0x2

    new-array v3, v2, [Ljava/lang/String;

    const-string v4, "gps"

    const/4 v5, 0x0

    aput-object v4, v3, v5

    const-string v4, "network"

    const/4 v6, 0x1

    aput-object v4, v3, v6

    .line 398
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v7

    .line 399
    const/4 v4, 0x0

    :goto_0
    if-ge v4, v2, :cond_3

    aget-object v9, v3, v4
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 400
    nop

    .line 402
    :try_start_1
    invoke-virtual {v1, v9}, Landroid/location/LocationManager;->getLastKnownLocation(Ljava/lang/String;)Landroid/location/Location;

    move-result-object v9
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 404
    goto :goto_1

    .line 403
    :catchall_0
    move-exception v9

    move-object v9, v0

    .line 405
    :goto_1
    if-nez v9, :cond_1

    goto :goto_2

    .line 406
    :cond_1
    :try_start_2
    invoke-virtual {v9}, Landroid/location/Location;->getTime()J

    move-result-wide v10

    sub-long v10, v7, v10

    const-wide/32 v12, 0x1b7740

    cmp-long v14, v10, v12

    if-lez v14, :cond_2

    .line 399
    :goto_2
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 407
    :cond_2
    new-array v1, v2, [D

    invoke-virtual {v9}, Landroid/location/Location;->getLongitude()D

    move-result-wide v2

    aput-wide v2, v1, v5

    invoke-virtual {v9}, Landroid/location/Location;->getLatitude()D

    move-result-wide v2

    aput-wide v2, v1, v6
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    return-object v1

    .line 410
    :cond_3
    goto :goto_3

    .line 409
    :catchall_1
    move-exception v1

    .line 411
    :goto_3
    return-object v0
.end method

.method private static num(Lorg/json/JSONObject;Ljava/lang/String;)I
    .locals 1

    .line 484
    :try_start_0
    const-string v0, "0"

    invoke-virtual {p0, p1, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return p0

    .line 485
    :catchall_0
    move-exception p0

    .line 486
    const/4 p0, 0x0

    return p0
.end method

.method private static parseInt(Ljava/lang/String;I)I
    .locals 0

    .line 545
    :try_start_0
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    float-to-int p0, p0

    return p0

    .line 546
    :catchall_0
    move-exception p0

    .line 547
    return p1
.end method

.method private parseWeather(Ljava/lang/String;Ljava/lang/String;)Z
    .locals 5

    .line 494
    const/4 v0, 0x0

    :try_start_0
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1, p1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 495
    const-string p1, "1"

    const-string v2, "status"

    invoke-virtual {v1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_0

    return v0

    .line 496
    :cond_0
    const-string p1, "data"

    invoke-virtual {v1, p1}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p1

    .line 497
    if-eqz p1, :cond_f

    const-string v1, "1"

    const-string v2, "code"

    invoke-virtual {p1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1

    goto/16 :goto_a

    .line 498
    :cond_1
    const-string v1, "data"

    invoke-virtual {p1, v1}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p1

    .line 499
    if-eqz p1, :cond_e

    invoke-virtual {p1}, Lorg/json/JSONArray;->length()I

    move-result v1

    if-nez v1, :cond_2

    goto/16 :goto_9

    .line 500
    :cond_2
    invoke-virtual {p1, v0}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object p1

    .line 501
    if-nez p1, :cond_3

    return v0

    .line 503
    :cond_3
    const-string v1, "live"

    invoke-virtual {p1, v1}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v1

    .line 504
    iget-object v2, p0, Lio/github/ybshayu/ns/data/WeatherProvider;->hub:Lio/github/ybshayu/ns/data/DataHub;

    iget-object v2, v2, Lio/github/ybshayu/ns/data/DataHub;->weather:Lio/github/ybshayu/ns/data/DataHub$Weather;

    .line 505
    monitor-enter v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 506
    if-nez p2, :cond_4

    :try_start_1
    const-string p2, ""

    goto :goto_0

    .line 535
    :catchall_0
    move-exception p1

    goto/16 :goto_8

    .line 506
    :cond_4
    :goto_0
    iput-object p2, v2, Lio/github/ybshayu/ns/data/DataHub$Weather;->city:Ljava/lang/String;

    .line 507
    if-nez v1, :cond_5

    const-string p2, ""

    goto :goto_1

    :cond_5
    const-string p2, "weather_name"

    invoke-virtual {v1, p2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    :goto_1
    iput-object p2, v2, Lio/github/ybshayu/ns/data/DataHub$Weather;->text:Ljava/lang/String;

    .line 508
    const/4 p2, -0x1

    if-nez v1, :cond_6

    :goto_2
    goto :goto_3

    :cond_6
    const-string v3, "weather_code"

    invoke-virtual {v1, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3, p2}, Lio/github/ybshayu/ns/data/WeatherProvider;->parseInt(Ljava/lang/String;I)I

    move-result p2

    goto :goto_2

    :goto_3
    iput p2, v2, Lio/github/ybshayu/ns/data/DataHub$Weather;->code:I

    .line 509
    const/high16 p2, -0x80000000

    if-nez v1, :cond_7

    const/high16 v1, -0x80000000

    goto :goto_4

    .line 510
    :cond_7
    const-string v3, "temperature"

    invoke-virtual {v1, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1, p2}, Lio/github/ybshayu/ns/data/WeatherProvider;->parseInt(Ljava/lang/String;I)I

    move-result v1

    :goto_4
    iput v1, v2, Lio/github/ybshayu/ns/data/DataHub$Weather;->temp:I

    .line 511
    const-string v1, "report_time"

    invoke-virtual {p1, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v2, Lio/github/ybshayu/ns/data/DataHub$Weather;->reportTime:Ljava/lang/String;

    .line 512
    iput p2, v2, Lio/github/ybshayu/ns/data/DataHub$Weather;->tempMax:I

    .line 513
    iput p2, v2, Lio/github/ybshayu/ns/data/DataHub$Weather;->tempMin:I

    .line 514
    const-string v1, ""

    iput-object v1, v2, Lio/github/ybshayu/ns/data/DataHub$Weather;->windDir:Ljava/lang/String;

    .line 515
    const-string v1, ""

    iput-object v1, v2, Lio/github/ybshayu/ns/data/DataHub$Weather;->windPower:Ljava/lang/String;

    .line 517
    const-string v1, "forecast_data"

    invoke-virtual {p1, v1}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p1

    .line 518
    if-eqz p1, :cond_c

    .line 520
    const/4 v1, 0x0

    :goto_5
    invoke-virtual {p1}, Lorg/json/JSONArray;->length()I

    move-result v3

    if-ge v1, v3, :cond_c

    .line 521
    invoke-virtual {p1, v1}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v3

    .line 522
    if-nez v3, :cond_8

    goto :goto_6

    .line 523
    :cond_8
    if-eqz v1, :cond_9

    const-string v4, "daynight"

    invoke-virtual {v3, v4, v0}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v4

    if-nez v4, :cond_a

    .line 524
    :cond_9
    const-string v4, "wind_direction_desc"

    invoke-virtual {v3, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    iput-object v4, v2, Lio/github/ybshayu/ns/data/DataHub$Weather;->windDir:Ljava/lang/String;

    .line 525
    const-string v4, "wind_power_desc"

    invoke-virtual {v3, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    iput-object v4, v2, Lio/github/ybshayu/ns/data/DataHub$Weather;->windPower:Ljava/lang/String;

    .line 526
    const-string v4, "max_temp"

    invoke-virtual {v3, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v4, p2}, Lio/github/ybshayu/ns/data/WeatherProvider;->parseInt(Ljava/lang/String;I)I

    move-result v4

    iput v4, v2, Lio/github/ybshayu/ns/data/DataHub$Weather;->tempMax:I

    .line 527
    const-string v4, "min_temp"

    invoke-virtual {v3, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v4, p2}, Lio/github/ybshayu/ns/data/WeatherProvider;->parseInt(Ljava/lang/String;I)I

    move-result v4

    iput v4, v2, Lio/github/ybshayu/ns/data/DataHub$Weather;->tempMin:I

    .line 529
    :cond_a
    const-string v4, "daynight"

    invoke-virtual {v3, v4, v0}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v3

    if-nez v3, :cond_b

    goto :goto_7

    .line 520
    :cond_b
    :goto_6
    add-int/lit8 v1, v1, 0x1

    goto :goto_5

    .line 532
    :cond_c
    :goto_7
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide p1

    iput-wide p1, v2, Lio/github/ybshayu/ns/data/DataHub$Weather;->updatedMs:J

    .line 533
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide p1

    iput-wide p1, v2, Lio/github/ybshayu/ns/data/DataHub$Weather;->fetchedAtMs:J

    .line 534
    const-string p1, ""

    iput-object p1, v2, Lio/github/ybshayu/ns/data/DataHub$Weather;->failMsg:Ljava/lang/String;

    .line 535
    monitor-exit v2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 536
    :try_start_2
    iget-object p1, v2, Lio/github/ybshayu/ns/data/DataHub$Weather;->text:Ljava/lang/String;

    if-eqz p1, :cond_d

    iget-object p1, v2, Lio/github/ybshayu/ns/data/DataHub$Weather;->text:Ljava/lang/String;

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    if-lez p1, :cond_d

    const/4 v0, 0x1

    :cond_d
    return v0

    .line 535
    :goto_8
    :try_start_3
    monitor-exit v2
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    :try_start_4
    throw p1
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    .line 499
    :cond_e
    :goto_9
    return v0

    .line 497
    :cond_f
    :goto_a
    return v0

    .line 537
    :catchall_1
    move-exception p1

    .line 538
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "parse: "

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "Weather"

    invoke-static {p2, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 539
    return v0
.end method

.method private persistCache()V
    .locals 5

    .line 600
    :try_start_0
    iget-object v0, p0, Lio/github/ybshayu/ns/data/WeatherProvider;->hub:Lio/github/ybshayu/ns/data/DataHub;

    iget-object v0, v0, Lio/github/ybshayu/ns/data/DataHub;->weather:Lio/github/ybshayu/ns/data/DataHub$Weather;

    .line 601
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    .line 602
    monitor-enter v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 603
    :try_start_1
    const-string v2, "city"

    iget-object v3, v0, Lio/github/ybshayu/ns/data/DataHub$Weather;->city:Ljava/lang/String;

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 604
    const-string v2, "text"

    iget-object v3, v0, Lio/github/ybshayu/ns/data/DataHub$Weather;->text:Ljava/lang/String;

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 605
    const-string v2, "code"

    iget v3, v0, Lio/github/ybshayu/ns/data/DataHub$Weather;->code:I

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 606
    const-string v2, "temp"

    iget v3, v0, Lio/github/ybshayu/ns/data/DataHub$Weather;->temp:I

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 607
    const-string v2, "tmax"

    iget v3, v0, Lio/github/ybshayu/ns/data/DataHub$Weather;->tempMax:I

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 608
    const-string v2, "tmin"

    iget v3, v0, Lio/github/ybshayu/ns/data/DataHub$Weather;->tempMin:I

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 609
    const-string v2, "wind"

    iget-object v3, v0, Lio/github/ybshayu/ns/data/DataHub$Weather;->windDir:Ljava/lang/String;

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 610
    const-string v2, "power"

    iget-object v3, v0, Lio/github/ybshayu/ns/data/DataHub$Weather;->windPower:Ljava/lang/String;

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 611
    const-string v2, "rt"

    iget-object v3, v0, Lio/github/ybshayu/ns/data/DataHub$Weather;->reportTime:Ljava/lang/String;

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 612
    const-string v2, "at"

    iget-wide v3, v0, Lio/github/ybshayu/ns/data/DataHub$Weather;->fetchedAtMs:J

    invoke-virtual {v1, v2, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 613
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 614
    :try_start_2
    iget-object v0, p0, Lio/github/ybshayu/ns/data/WeatherProvider;->prefs:Lio/github/ybshayu/ns/data/Prefs;

    invoke-virtual {v1}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lio/github/ybshayu/ns/data/Prefs;->setWeatherCache(Ljava/lang/String;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 616
    goto :goto_0

    .line 613
    :catchall_0
    move-exception v1

    :try_start_3
    monitor-exit v0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    :try_start_4
    throw v1
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    .line 615
    :catchall_1
    move-exception v0

    .line 617
    :goto_0
    return-void
.end method

.method private regeo(DD)Lorg/json/JSONObject;
    .locals 3

    .line 446
    const-string v0, "1"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "https://www.amap.com/service/regeo?longitude="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1, p2}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    const-string p1, "&latitude="

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p3, p4}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lio/github/ybshayu/ns/data/WeatherProvider;->httpGet(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 447
    const/4 p2, 0x0

    if-nez p1, :cond_0

    return-object p2

    .line 449
    :cond_0
    :try_start_0
    new-instance p3, Lorg/json/JSONObject;

    invoke-direct {p3, p1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 450
    const-string p1, "status"

    invoke-virtual {p3, p1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_1

    return-object p2

    .line 451
    :cond_1
    const-string p1, "data"

    invoke-virtual {p3, p1}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p1

    .line 452
    if-eqz p1, :cond_3

    const-string p3, "code"

    invoke-virtual {p1, p3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p3

    invoke-virtual {v0, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p3
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez p3, :cond_2

    goto :goto_0

    .line 453
    :cond_2
    return-object p1

    .line 452
    :cond_3
    :goto_0
    return-object p2

    .line 454
    :catchall_0
    move-exception p1

    .line 455
    return-object p2
.end method

.method private restoreCache()V
    .locals 5

    .line 620
    iget-object v0, p0, Lio/github/ybshayu/ns/data/WeatherProvider;->prefs:Lio/github/ybshayu/ns/data/Prefs;

    invoke-virtual {v0}, Lio/github/ybshayu/ns/data/Prefs;->getWeatherCache()Ljava/lang/String;

    move-result-object v0

    .line 621
    if-eqz v0, :cond_1

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    if-nez v1, :cond_0

    goto :goto_1

    .line 623
    :cond_0
    :try_start_0
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1, v0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 624
    iget-object v0, p0, Lio/github/ybshayu/ns/data/WeatherProvider;->hub:Lio/github/ybshayu/ns/data/DataHub;

    iget-object v0, v0, Lio/github/ybshayu/ns/data/DataHub;->weather:Lio/github/ybshayu/ns/data/DataHub$Weather;

    .line 625
    monitor-enter v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 626
    :try_start_1
    const-string v2, "city"

    invoke-virtual {v1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    iput-object v2, v0, Lio/github/ybshayu/ns/data/DataHub$Weather;->city:Ljava/lang/String;

    .line 627
    const-string v2, "text"

    invoke-virtual {v1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    iput-object v2, v0, Lio/github/ybshayu/ns/data/DataHub$Weather;->text:Ljava/lang/String;

    .line 628
    const-string v2, "code"

    const/4 v3, -0x1

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v2

    iput v2, v0, Lio/github/ybshayu/ns/data/DataHub$Weather;->code:I

    .line 629
    const-string v2, "temp"

    const/high16 v3, -0x80000000

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v2

    iput v2, v0, Lio/github/ybshayu/ns/data/DataHub$Weather;->temp:I

    .line 630
    const-string v2, "tmax"

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v2

    iput v2, v0, Lio/github/ybshayu/ns/data/DataHub$Weather;->tempMax:I

    .line 631
    const-string v2, "tmin"

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v2

    iput v2, v0, Lio/github/ybshayu/ns/data/DataHub$Weather;->tempMin:I

    .line 632
    const-string v2, "wind"

    invoke-virtual {v1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    iput-object v2, v0, Lio/github/ybshayu/ns/data/DataHub$Weather;->windDir:Ljava/lang/String;

    .line 633
    const-string v2, "power"

    invoke-virtual {v1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    iput-object v2, v0, Lio/github/ybshayu/ns/data/DataHub$Weather;->windPower:Ljava/lang/String;

    .line 634
    const-string v2, "rt"

    invoke-virtual {v1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    iput-object v2, v0, Lio/github/ybshayu/ns/data/DataHub$Weather;->reportTime:Ljava/lang/String;

    .line 635
    const-string v2, "at"

    const-wide/16 v3, 0x0

    invoke-virtual {v1, v2, v3, v4}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v1

    iput-wide v1, v0, Lio/github/ybshayu/ns/data/DataHub$Weather;->fetchedAtMs:J

    .line 636
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v1

    iput-wide v1, v0, Lio/github/ybshayu/ns/data/DataHub$Weather;->updatedMs:J

    .line 637
    monitor-exit v0

    .line 639
    goto :goto_0

    .line 637
    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :try_start_2
    throw v1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 638
    :catchall_1
    move-exception v0

    .line 640
    :goto_0
    return-void

    .line 621
    :cond_1
    :goto_1
    return-void
.end method

.method private shouldRefresh()Z
    .locals 15

    .line 199
    iget-boolean v0, p0, Lio/github/ybshayu/ns/data/WeatherProvider;->busy:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    return v1

    .line 200
    :cond_0
    invoke-direct {p0}, Lio/github/ybshayu/ns/data/WeatherProvider;->hasNetwork()Z

    move-result v0

    if-nez v0, :cond_1

    return v1

    .line 201
    :cond_1
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v2

    .line 203
    iget-object v0, p0, Lio/github/ybshayu/ns/data/WeatherProvider;->hub:Lio/github/ybshayu/ns/data/DataHub;

    iget-object v0, v0, Lio/github/ybshayu/ns/data/DataHub;->weather:Lio/github/ybshayu/ns/data/DataHub$Weather;

    invoke-virtual {v0}, Lio/github/ybshayu/ns/data/DataHub$Weather;->ok()Z

    move-result v0

    const-wide/32 v4, 0x1b7740

    const/4 v6, 0x1

    if-eqz v0, :cond_2

    iget-object v0, p0, Lio/github/ybshayu/ns/data/WeatherProvider;->hub:Lio/github/ybshayu/ns/data/DataHub;

    iget-object v0, v0, Lio/github/ybshayu/ns/data/DataHub;->weather:Lio/github/ybshayu/ns/data/DataHub$Weather;

    iget-wide v7, v0, Lio/github/ybshayu/ns/data/DataHub$Weather;->fetchedAtMs:J

    const-wide/16 v9, 0x0

    cmp-long v0, v7, v9

    if-lez v0, :cond_2

    .line 204
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v7

    iget-object v0, p0, Lio/github/ybshayu/ns/data/WeatherProvider;->hub:Lio/github/ybshayu/ns/data/DataHub;

    iget-object v0, v0, Lio/github/ybshayu/ns/data/DataHub;->weather:Lio/github/ybshayu/ns/data/DataHub$Weather;

    iget-wide v9, v0, Lio/github/ybshayu/ns/data/DataHub$Weather;->fetchedAtMs:J

    sub-long/2addr v7, v9

    cmp-long v0, v7, v4

    if-lez v0, :cond_2

    .line 205
    return v6

    .line 207
    :cond_2
    iget-object v0, p0, Lio/github/ybshayu/ns/data/WeatherProvider;->hub:Lio/github/ybshayu/ns/data/DataHub;

    iget-object v0, v0, Lio/github/ybshayu/ns/data/DataHub;->weather:Lio/github/ybshayu/ns/data/DataHub$Weather;

    invoke-virtual {v0}, Lio/github/ybshayu/ns/data/DataHub$Weather;->ok()Z

    move-result v0

    if-eqz v0, :cond_3

    goto :goto_0

    :cond_3
    const-wide/32 v4, 0x2bf20

    .line 208
    :goto_0
    iget-wide v7, p0, Lio/github/ybshayu/ns/data/WeatherProvider;->lastAttemptMs:J

    sub-long v9, v2, v7

    cmp-long v0, v9, v4

    if-ltz v0, :cond_4

    return v6

    .line 211
    :cond_4
    sub-long/2addr v2, v7

    const-wide/32 v4, 0x493e0

    cmp-long v0, v2, v4

    if-gez v0, :cond_5

    return v1

    .line 212
    :cond_5
    iget-boolean v0, p0, Lio/github/ybshayu/ns/data/WeatherProvider;->lastFetchPosValid:Z

    if-nez v0, :cond_6

    return v1

    .line 213
    :cond_6
    invoke-direct {p0}, Lio/github/ybshayu/ns/data/WeatherProvider;->currentLocation()[D

    move-result-object v0

    .line 214
    if-nez v0, :cond_7

    return v1

    .line 215
    :cond_7
    iget-wide v7, p0, Lio/github/ybshayu/ns/data/WeatherProvider;->lastFetchLat:D

    iget-wide v9, p0, Lio/github/ybshayu/ns/data/WeatherProvider;->lastFetchLon:D

    aget-wide v11, v0, v6

    aget-wide v13, v0, v1

    invoke-static/range {v7 .. v14}, Lio/github/ybshayu/ns/data/WeatherProvider;->distanceMeters(DDDD)D

    move-result-wide v2

    const-wide v4, 0x40b3880000000000L    # 5000.0

    cmpl-double v0, v2, v4

    if-lez v0, :cond_8

    const/4 v1, 0x1

    :cond_8
    return v1
.end method

.method private tryGet(Ljava/lang/String;Z)Ljava/lang/String;
    .locals 7

    .line 563
    const-string v0, "Weather"

    .line 565
    const/4 v1, 0x0

    :try_start_0
    new-instance v2, Ljava/net/URL;

    invoke-direct {v2, p1}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object v2

    check-cast v2, Ljava/net/HttpURLConnection;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 566
    const/16 v3, 0x1f40

    :try_start_1
    invoke-virtual {v2, v3}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    .line 567
    const/16 v3, 0x2710

    invoke-virtual {v2, v3}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    .line 568
    const-string v3, "User-Agent"

    const-string v4, "Mozilla/5.0 (Linux; Android 4.4.3; NisaLauncher) AppleWebKit/537.36"

    invoke-virtual {v2, v3, v4}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 569
    const-string v3, "Accept"

    const-string v4, "*/*"

    invoke-virtual {v2, v3, v4}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 570
    const/4 v3, 0x1

    invoke-virtual {v2, v3}, Ljava/net/HttpURLConnection;->setInstanceFollowRedirects(Z)V

    .line 571
    if-eqz p2, :cond_0

    instance-of p2, v2, Ljavax/net/ssl/HttpsURLConnection;

    if-eqz p2, :cond_0

    .line 572
    const-string p2, "TLSv1.2"

    invoke-static {p2}, Ljavax/net/ssl/SSLContext;->getInstance(Ljava/lang/String;)Ljavax/net/ssl/SSLContext;

    move-result-object p2

    .line 573
    invoke-virtual {p2, v1, v1, v1}, Ljavax/net/ssl/SSLContext;->init([Ljavax/net/ssl/KeyManager;[Ljavax/net/ssl/TrustManager;Ljava/security/SecureRandom;)V

    .line 574
    move-object v3, v2

    check-cast v3, Ljavax/net/ssl/HttpsURLConnection;

    invoke-virtual {p2}, Ljavax/net/ssl/SSLContext;->getSocketFactory()Ljavax/net/ssl/SSLSocketFactory;

    move-result-object p2

    invoke-virtual {v3, p2}, Ljavax/net/ssl/HttpsURLConnection;->setSSLSocketFactory(Ljavax/net/ssl/SSLSocketFactory;)V

    .line 576
    :cond_0
    invoke-virtual {v2}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result p2

    .line 577
    const/16 v3, 0xc8

    if-eq p2, v3, :cond_2

    .line 578
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "http "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p2, " "

    invoke-virtual {v3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {v0, p2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 579
    nop

    .line 592
    if-eqz v2, :cond_1

    invoke-virtual {v2}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 579
    :cond_1
    return-object v1

    .line 581
    :cond_2
    :try_start_2
    invoke-virtual {v2}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object p2

    .line 582
    new-instance v3, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v3}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 583
    const/16 v4, 0x1000

    new-array v4, v4, [B

    .line 585
    :goto_0
    invoke-virtual {p2, v4}, Ljava/io/InputStream;->read([B)I

    move-result v5

    if-lez v5, :cond_3

    const/4 v6, 0x0

    invoke-virtual {v3, v4, v6, v5}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_0

    .line 586
    :cond_3
    invoke-virtual {p2}, Ljava/io/InputStream;->close()V

    .line 587
    new-instance p2, Ljava/lang/String;

    invoke-virtual {v3}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v3

    const-string v4, "UTF-8"

    invoke-direct {p2, v3, v4}, Ljava/lang/String;-><init>([BLjava/lang/String;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 592
    if-eqz v2, :cond_4

    invoke-virtual {v2}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 587
    :cond_4
    return-object p2

    .line 588
    :catchall_0
    move-exception p2

    goto :goto_1

    :catchall_1
    move-exception p2

    move-object v2, v1

    .line 589
    :goto_1
    :try_start_3
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "get "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ": "

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    .line 590
    nop

    .line 592
    if-eqz v2, :cond_5

    invoke-virtual {v2}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 590
    :cond_5
    return-object v1

    .line 592
    :catchall_2
    move-exception p1

    if-eqz v2, :cond_6

    invoke-virtual {v2}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 593
    :cond_6
    goto :goto_3

    :goto_2
    throw p1

    :goto_3
    goto :goto_2
.end method


# virtual methods
.method public manualCityAdcode()I
    .locals 1

    .line 193
    iget-object v0, p0, Lio/github/ybshayu/ns/data/WeatherProvider;->prefs:Lio/github/ybshayu/ns/data/Prefs;

    invoke-virtual {v0}, Lio/github/ybshayu/ns/data/Prefs;->getWeatherManualAdcode()I

    move-result v0

    return v0
.end method

.method public manualCityName()Ljava/lang/String;
    .locals 1

    .line 189
    iget-object v0, p0, Lio/github/ybshayu/ns/data/WeatherProvider;->prefs:Lio/github/ybshayu/ns/data/Prefs;

    invoke-virtual {v0}, Lio/github/ybshayu/ns/data/Prefs;->getWeatherManualName()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public refreshNow(Lio/github/ybshayu/ns/data/WeatherProvider$Done;)V
    .locals 2

    .line 170
    iget-boolean v0, p0, Lio/github/ybshayu/ns/data/WeatherProvider;->started:Z

    if-nez v0, :cond_1

    .line 171
    if-eqz p1, :cond_0

    const/4 v0, 0x0

    const-string v1, "\u5929\u6c14\u670d\u52a1\u672a\u542f\u52a8"

    invoke-interface {p1, v0, v1}, Lio/github/ybshayu/ns/data/WeatherProvider$Done;->onDone(ZLjava/lang/String;)V

    .line 172
    :cond_0
    return-void

    .line 174
    :cond_1
    invoke-direct {p0, p1}, Lio/github/ybshayu/ns/data/WeatherProvider;->fetch(Lio/github/ybshayu/ns/data/WeatherProvider$Done;)V

    .line 175
    return-void
.end method

.method public setManualCity(ILjava/lang/String;)V
    .locals 1

    .line 179
    iget-object v0, p0, Lio/github/ybshayu/ns/data/WeatherProvider;->prefs:Lio/github/ybshayu/ns/data/Prefs;

    if-nez p2, :cond_0

    const-string p2, ""

    :cond_0
    invoke-virtual {v0, p1, p2}, Lio/github/ybshayu/ns/data/Prefs;->setWeatherManual(ILjava/lang/String;)V

    .line 180
    const/4 p1, 0x0

    iput-boolean p1, p0, Lio/github/ybshayu/ns/data/WeatherProvider;->lastFetchPosValid:Z

    .line 182
    iget-object p1, p0, Lio/github/ybshayu/ns/data/WeatherProvider;->hub:Lio/github/ybshayu/ns/data/DataHub;

    iget-object p1, p1, Lio/github/ybshayu/ns/data/DataHub;->weather:Lio/github/ybshayu/ns/data/DataHub$Weather;

    invoke-virtual {p1}, Lio/github/ybshayu/ns/data/DataHub$Weather;->clear()V

    .line 183
    iget-object p1, p0, Lio/github/ybshayu/ns/data/WeatherProvider;->hub:Lio/github/ybshayu/ns/data/DataHub;

    invoke-virtual {p1}, Lio/github/ybshayu/ns/data/DataHub;->notifyWeatherPublic()V

    .line 184
    const-wide/16 p1, 0x0

    iput-wide p1, p0, Lio/github/ybshayu/ns/data/WeatherProvider;->lastAttemptMs:J

    .line 185
    const/4 p1, 0x0

    invoke-direct {p0, p1}, Lio/github/ybshayu/ns/data/WeatherProvider;->fetch(Lio/github/ybshayu/ns/data/WeatherProvider$Done;)V

    .line 186
    return-void
.end method

.method public start()V
    .locals 6

    .line 115
    iget-boolean v0, p0, Lio/github/ybshayu/ns/data/WeatherProvider;->started:Z

    if-eqz v0, :cond_0

    return-void

    .line 116
    :cond_0
    invoke-static {}, Lio/github/ybshayu/ns/data/VehicleProvider$AppCtx;->get()Landroid/content/Context;

    move-result-object v0

    iput-object v0, p0, Lio/github/ybshayu/ns/data/WeatherProvider;->ctx:Landroid/content/Context;

    .line 117
    if-nez v0, :cond_1

    return-void

    .line 118
    :cond_1
    const/4 v0, 0x1

    iput-boolean v0, p0, Lio/github/ybshayu/ns/data/WeatherProvider;->started:Z

    .line 121
    invoke-direct {p0}, Lio/github/ybshayu/ns/data/WeatherProvider;->restoreCache()V

    .line 122
    iget-object v0, p0, Lio/github/ybshayu/ns/data/WeatherProvider;->hub:Lio/github/ybshayu/ns/data/DataHub;

    invoke-virtual {v0}, Lio/github/ybshayu/ns/data/DataHub;->notifyWeatherPublic()V

    .line 128
    iget-object v0, p0, Lio/github/ybshayu/ns/data/WeatherProvider;->hub:Lio/github/ybshayu/ns/data/DataHub;

    iget-object v0, v0, Lio/github/ybshayu/ns/data/DataHub;->weather:Lio/github/ybshayu/ns/data/DataHub$Weather;

    iget-wide v0, v0, Lio/github/ybshayu/ns/data/DataHub$Weather;->fetchedAtMs:J

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-lez v4, :cond_2

    .line 129
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iget-object v2, p0, Lio/github/ybshayu/ns/data/WeatherProvider;->hub:Lio/github/ybshayu/ns/data/DataHub;

    iget-object v2, v2, Lio/github/ybshayu/ns/data/DataHub;->weather:Lio/github/ybshayu/ns/data/DataHub$Weather;

    iget-wide v2, v2, Lio/github/ybshayu/ns/data/DataHub$Weather;->fetchedAtMs:J

    sub-long/2addr v0, v2

    goto :goto_0

    .line 130
    :cond_2
    const-wide v0, 0x7fffffffffffffffL

    .line 131
    :goto_0
    iget-object v2, p0, Lio/github/ybshayu/ns/data/WeatherProvider;->hub:Lio/github/ybshayu/ns/data/DataHub;

    iget-object v2, v2, Lio/github/ybshayu/ns/data/DataHub;->weather:Lio/github/ybshayu/ns/data/DataHub$Weather;

    invoke-virtual {v2}, Lio/github/ybshayu/ns/data/DataHub$Weather;->ok()Z

    move-result v2

    if-eqz v2, :cond_3

    const-wide/32 v2, 0x1b7740

    cmp-long v4, v0, v2

    if-lez v4, :cond_3

    .line 132
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v4

    sub-long/2addr v4, v2

    iput-wide v4, p0, Lio/github/ybshayu/ns/data/WeatherProvider;->lastAttemptMs:J

    .line 133
    iget-object v2, p0, Lio/github/ybshayu/ns/data/WeatherProvider;->hub:Lio/github/ybshayu/ns/data/DataHub;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "\u51b7\u542f\u52a8\u7f13\u5b58 "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-wide/32 v4, 0xea60

    div-long/2addr v0, v4

    invoke-virtual {v3, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v0, " \u5206\u949f \u2192 \u7acb\u5373\u5237\u65b0"

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "WEA"

    invoke-virtual {v2, v1, v0}, Lio/github/ybshayu/ns/data/DataHub;->logPublic(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_1

    .line 134
    :cond_3
    iget-object v0, p0, Lio/github/ybshayu/ns/data/WeatherProvider;->hub:Lio/github/ybshayu/ns/data/DataHub;

    iget-object v0, v0, Lio/github/ybshayu/ns/data/DataHub;->weather:Lio/github/ybshayu/ns/data/DataHub$Weather;

    invoke-virtual {v0}, Lio/github/ybshayu/ns/data/DataHub$Weather;->ok()Z

    move-result v0

    if-nez v0, :cond_4

    .line 135
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    const-wide/32 v2, 0x2bf20

    sub-long/2addr v0, v2

    iput-wide v0, p0, Lio/github/ybshayu/ns/data/WeatherProvider;->lastAttemptMs:J

    .line 139
    :cond_4
    :goto_1
    new-instance v0, Lio/github/ybshayu/ns/data/WeatherProvider$2;

    invoke-direct {v0, p0}, Lio/github/ybshayu/ns/data/WeatherProvider$2;-><init>(Lio/github/ybshayu/ns/data/WeatherProvider;)V

    iput-object v0, p0, Lio/github/ybshayu/ns/data/WeatherProvider;->netWatcher:Landroid/content/BroadcastReceiver;

    .line 145
    new-instance v0, Landroid/content/IntentFilter;

    const-string v1, "android.net.conn.CONNECTIVITY_CHANGE"

    invoke-direct {v0, v1}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    .line 147
    :try_start_0
    iget-object v1, p0, Lio/github/ybshayu/ns/data/WeatherProvider;->ctx:Landroid/content/Context;

    iget-object v2, p0, Lio/github/ybshayu/ns/data/WeatherProvider;->netWatcher:Landroid/content/BroadcastReceiver;

    invoke-virtual {v1, v2, v0}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 149
    goto :goto_2

    .line 148
    :catchall_0
    move-exception v0

    .line 151
    :goto_2
    iget-object v0, p0, Lio/github/ybshayu/ns/data/WeatherProvider;->main:Landroid/os/Handler;

    iget-object v1, p0, Lio/github/ybshayu/ns/data/WeatherProvider;->poll:Ljava/lang/Runnable;

    const-wide/16 v2, 0xfa0

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 152
    return-void
.end method

.method public stop()V
    .locals 2

    .line 155
    const/4 v0, 0x0

    iput-boolean v0, p0, Lio/github/ybshayu/ns/data/WeatherProvider;->started:Z

    .line 156
    iget-object v0, p0, Lio/github/ybshayu/ns/data/WeatherProvider;->main:Landroid/os/Handler;

    iget-object v1, p0, Lio/github/ybshayu/ns/data/WeatherProvider;->poll:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 157
    iget-object v0, p0, Lio/github/ybshayu/ns/data/WeatherProvider;->netWatcher:Landroid/content/BroadcastReceiver;

    if-eqz v0, :cond_0

    iget-object v1, p0, Lio/github/ybshayu/ns/data/WeatherProvider;->ctx:Landroid/content/Context;

    if-eqz v1, :cond_0

    .line 159
    :try_start_0
    invoke-virtual {v1, v0}, Landroid/content/Context;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 161
    goto :goto_0

    .line 160
    :catchall_0
    move-exception v0

    .line 163
    :cond_0
    :goto_0
    const/4 v0, 0x0

    iput-object v0, p0, Lio/github/ybshayu/ns/data/WeatherProvider;->netWatcher:Landroid/content/BroadcastReceiver;

    .line 164
    return-void
.end method
