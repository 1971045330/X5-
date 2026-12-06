.class public final Lio/github/ybshayu/ns/data/Heading;
.super Ljava/lang/Object;
.source "Heading.java"


# static fields
.field private static volatile bearing:F

.field private static listener:Landroid/location/LocationListener;

.field private static lm:Landroid/location/LocationManager;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 22
    const/high16 v0, -0x40800000    # -1.0f

    sput v0, Lio/github/ybshayu/ns/data/Heading;->bearing:F

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 26
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 27
    return-void
.end method

.method static synthetic access$002(F)F
    .locals 0

    .line 20
    sput p0, Lio/github/ybshayu/ns/data/Heading;->bearing:F

    return p0
.end method

.method public static bearing()F
    .locals 1

    .line 73
    sget v0, Lio/github/ybshayu/ns/data/Heading;->bearing:F

    return v0
.end method

.method public static start(Landroid/content/Context;)V
    .locals 7

    .line 30
    if-eqz p0, :cond_3

    sget-object v0, Lio/github/ybshayu/ns/data/Heading;->lm:Landroid/location/LocationManager;

    if-eqz v0, :cond_0

    goto :goto_1

    .line 32
    :cond_0
    const/4 v0, 0x0

    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    const-string v1, "location"

    .line 33
    invoke-virtual {p0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/location/LocationManager;

    sput-object p0, Lio/github/ybshayu/ns/data/Heading;->lm:Landroid/location/LocationManager;

    .line 34
    if-nez p0, :cond_1

    return-void

    .line 35
    :cond_1
    const-string v1, "gps"

    invoke-virtual {p0, v1}, Landroid/location/LocationManager;->isProviderEnabled(Ljava/lang/String;)Z

    move-result p0

    if-nez p0, :cond_2

    .line 36
    sput-object v0, Lio/github/ybshayu/ns/data/Heading;->lm:Landroid/location/LocationManager;

    .line 37
    return-void

    .line 39
    :cond_2
    new-instance v6, Lio/github/ybshayu/ns/data/Heading$1;

    invoke-direct {v6}, Lio/github/ybshayu/ns/data/Heading$1;-><init>()V

    sput-object v6, Lio/github/ybshayu/ns/data/Heading;->listener:Landroid/location/LocationListener;

    .line 54
    sget-object v1, Lio/github/ybshayu/ns/data/Heading;->lm:Landroid/location/LocationManager;

    const-string v2, "gps"

    const-wide/16 v3, 0x3e8

    const/4 v5, 0x0

    invoke-virtual/range {v1 .. v6}, Landroid/location/LocationManager;->requestLocationUpdates(Ljava/lang/String;JFLandroid/location/LocationListener;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 59
    goto :goto_0

    .line 55
    :catchall_0
    move-exception p0

    .line 57
    sput-object v0, Lio/github/ybshayu/ns/data/Heading;->lm:Landroid/location/LocationManager;

    .line 58
    sput-object v0, Lio/github/ybshayu/ns/data/Heading;->listener:Landroid/location/LocationListener;

    .line 60
    :goto_0
    return-void

    .line 30
    :cond_3
    :goto_1
    return-void
.end method

.method public static stop()V
    .locals 2

    .line 64
    :try_start_0
    sget-object v0, Lio/github/ybshayu/ns/data/Heading;->lm:Landroid/location/LocationManager;

    if-eqz v0, :cond_0

    sget-object v0, Lio/github/ybshayu/ns/data/Heading;->listener:Landroid/location/LocationListener;

    if-eqz v0, :cond_0

    sget-object v0, Lio/github/ybshayu/ns/data/Heading;->lm:Landroid/location/LocationManager;

    sget-object v1, Lio/github/ybshayu/ns/data/Heading;->listener:Landroid/location/LocationListener;

    invoke-virtual {v0, v1}, Landroid/location/LocationManager;->removeUpdates(Landroid/location/LocationListener;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 66
    :cond_0
    goto :goto_0

    .line 65
    :catchall_0
    move-exception v0

    .line 67
    :goto_0
    const/4 v0, 0x0

    sput-object v0, Lio/github/ybshayu/ns/data/Heading;->lm:Landroid/location/LocationManager;

    .line 68
    sput-object v0, Lio/github/ybshayu/ns/data/Heading;->listener:Landroid/location/LocationListener;

    .line 69
    return-void
.end method
