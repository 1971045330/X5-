.class public final Lio/github/ybshayu/ns/data/VehicleProvider;
.super Ljava/lang/Object;
.source "VehicleProvider.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lio/github/ybshayu/ns/data/VehicleProvider$AppCtx;
    }
.end annotation


# static fields
.field private static final POLL_MS:J = 0x7d0L


# instance fields
.field private client:Lio/github/ybshayu/ns/binder/VehicleClient;

.field private final hub:Lio/github/ybshayu/ns/data/DataHub;

.field private lastCbMs:J

.field private lastLogAcc:Z

.field private lastLogMileage:J

.field private lastLogPark:I

.field private lastLogSpeed:I

.field private lastVehLogAt:J

.field private final main:Landroid/os/Handler;

.field private final poll:Ljava/lang/Runnable;

.field private registered:Z


# direct methods
.method public constructor <init>(Lio/github/ybshayu/ns/data/DataHub;Landroid/os/Handler;)V
    .locals 2

    .line 32
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 24
    new-instance v0, Lio/github/ybshayu/ns/data/VehicleProvider$1;

    invoke-direct {v0, p0}, Lio/github/ybshayu/ns/data/VehicleProvider$1;-><init>(Lio/github/ybshayu/ns/data/VehicleProvider;)V

    iput-object v0, p0, Lio/github/ybshayu/ns/data/VehicleProvider;->poll:Ljava/lang/Runnable;

    .line 74
    const/high16 v0, -0x80000000

    iput v0, p0, Lio/github/ybshayu/ns/data/VehicleProvider;->lastLogSpeed:I

    .line 75
    iput v0, p0, Lio/github/ybshayu/ns/data/VehicleProvider;->lastLogPark:I

    .line 77
    const-wide/high16 v0, -0x8000000000000000L

    iput-wide v0, p0, Lio/github/ybshayu/ns/data/VehicleProvider;->lastLogMileage:J

    .line 33
    iput-object p1, p0, Lio/github/ybshayu/ns/data/VehicleProvider;->hub:Lio/github/ybshayu/ns/data/DataHub;

    .line 34
    iput-object p2, p0, Lio/github/ybshayu/ns/data/VehicleProvider;->main:Landroid/os/Handler;

    .line 35
    return-void
.end method

.method static synthetic access$000(Lio/github/ybshayu/ns/data/VehicleProvider;)V
    .locals 0

    .line 15
    invoke-direct {p0}, Lio/github/ybshayu/ns/data/VehicleProvider;->pollOnce()V

    return-void
.end method

.method static synthetic access$100(Lio/github/ybshayu/ns/data/VehicleProvider;)Landroid/os/Handler;
    .locals 0

    .line 15
    iget-object p0, p0, Lio/github/ybshayu/ns/data/VehicleProvider;->main:Landroid/os/Handler;

    return-object p0
.end method

.method static synthetic access$200(Lio/github/ybshayu/ns/data/VehicleProvider;)V
    .locals 0

    .line 15
    invoke-direct {p0}, Lio/github/ybshayu/ns/data/VehicleProvider;->connect()V

    return-void
.end method

.method static synthetic access$300(Lio/github/ybshayu/ns/data/VehicleProvider;Lio/github/ybshayu/ns/binder/VehicleClient$VehicleData;)V
    .locals 0

    .line 15
    invoke-direct {p0, p1}, Lio/github/ybshayu/ns/data/VehicleProvider;->copyFrom(Lio/github/ybshayu/ns/binder/VehicleClient$VehicleData;)V

    return-void
.end method

.method private connect()V
    .locals 4

    .line 48
    :try_start_0
    invoke-static {}, Lio/github/ybshayu/ns/binder/VehicleClient;->connect()Lio/github/ybshayu/ns/binder/VehicleClient;

    move-result-object v0

    iput-object v0, p0, Lio/github/ybshayu/ns/data/VehicleProvider;->client:Lio/github/ybshayu/ns/binder/VehicleClient;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 51
    goto :goto_0

    .line 49
    :catchall_0
    move-exception v0

    .line 50
    const/4 v0, 0x0

    iput-object v0, p0, Lio/github/ybshayu/ns/data/VehicleProvider;->client:Lio/github/ybshayu/ns/binder/VehicleClient;

    .line 52
    :goto_0
    iget-object v0, p0, Lio/github/ybshayu/ns/data/VehicleProvider;->client:Lio/github/ybshayu/ns/binder/VehicleClient;

    const-string v1, "VEH"

    if-nez v0, :cond_0

    .line 53
    iget-object v0, p0, Lio/github/ybshayu/ns/data/VehicleProvider;->hub:Lio/github/ybshayu/ns/data/DataHub;

    iget-object v0, v0, Lio/github/ybshayu/ns/data/DataHub;->car:Lio/github/ybshayu/ns/data/DataHub$Car;

    const/4 v2, 0x0

    iput-boolean v2, v0, Lio/github/ybshayu/ns/data/DataHub$Car;->serviceOnline:Z

    .line 54
    iget-object v0, p0, Lio/github/ybshayu/ns/data/VehicleProvider;->hub:Lio/github/ybshayu/ns/data/DataHub;

    invoke-virtual {v0}, Lio/github/ybshayu/ns/data/DataHub;->fl()Lio/github/ybshayu/ns/diag/FlightLog;

    move-result-object v0

    const-string v2, "VEHICLE binder \u4e0d\u53ef\u7528"

    invoke-virtual {v0, v1, v2}, Lio/github/ybshayu/ns/diag/FlightLog;->log(Ljava/lang/String;Ljava/lang/String;)V

    .line 55
    return-void

    .line 57
    :cond_0
    iget-object v0, p0, Lio/github/ybshayu/ns/data/VehicleProvider;->hub:Lio/github/ybshayu/ns/data/DataHub;

    iget-object v0, v0, Lio/github/ybshayu/ns/data/DataHub;->car:Lio/github/ybshayu/ns/data/DataHub$Car;

    const/4 v2, 0x1

    iput-boolean v2, v0, Lio/github/ybshayu/ns/data/DataHub$Car;->serviceOnline:Z

    .line 58
    iget-object v0, p0, Lio/github/ybshayu/ns/data/VehicleProvider;->client:Lio/github/ybshayu/ns/binder/VehicleClient;

    invoke-direct {p0}, Lio/github/ybshayu/ns/data/VehicleProvider;->hubCtx()Landroid/content/Context;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Lio/github/ybshayu/ns/binder/VehicleClient;->register(Ljava/lang/String;)Z

    move-result v0

    iput-boolean v0, p0, Lio/github/ybshayu/ns/data/VehicleProvider;->registered:Z

    .line 59
    iget-object v0, p0, Lio/github/ybshayu/ns/data/VehicleProvider;->hub:Lio/github/ybshayu/ns/data/DataHub;

    invoke-virtual {v0}, Lio/github/ybshayu/ns/data/DataHub;->fl()Lio/github/ybshayu/ns/diag/FlightLog;

    move-result-object v0

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "VEHICLE \u6ce8\u518c="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v3, p0, Lio/github/ybshayu/ns/data/VehicleProvider;->registered:Z

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lio/github/ybshayu/ns/diag/FlightLog;->log(Ljava/lang/String;Ljava/lang/String;)V

    .line 60
    iget-object v0, p0, Lio/github/ybshayu/ns/data/VehicleProvider;->client:Lio/github/ybshayu/ns/binder/VehicleClient;

    new-instance v1, Lio/github/ybshayu/ns/data/VehicleProvider$3;

    invoke-direct {v1, p0}, Lio/github/ybshayu/ns/data/VehicleProvider$3;-><init>(Lio/github/ybshayu/ns/data/VehicleProvider;)V

    invoke-virtual {v0, v1}, Lio/github/ybshayu/ns/binder/VehicleClient;->setCallback(Lio/github/ybshayu/ns/binder/VehicleClient$Callback;)V

    .line 66
    invoke-direct {p0}, Lio/github/ybshayu/ns/data/VehicleProvider;->pollOnce()V

    .line 67
    iget-object v0, p0, Lio/github/ybshayu/ns/data/VehicleProvider;->main:Landroid/os/Handler;

    iget-object v1, p0, Lio/github/ybshayu/ns/data/VehicleProvider;->poll:Ljava/lang/Runnable;

    const-wide/16 v2, 0x7d0

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 68
    return-void
.end method

.method private copyFrom(Lio/github/ybshayu/ns/binder/VehicleClient$VehicleData;)V
    .locals 10

    .line 81
    iget-object v0, p0, Lio/github/ybshayu/ns/data/VehicleProvider;->hub:Lio/github/ybshayu/ns/data/DataHub;

    iget-object v0, v0, Lio/github/ybshayu/ns/data/DataHub;->car:Lio/github/ybshayu/ns/data/DataHub$Car;

    .line 82
    monitor-enter v0

    .line 85
    :try_start_0
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v1

    .line 86
    iget v3, p1, Lio/github/ybshayu/ns/binder/VehicleClient$VehicleData;->speed:I

    iget v4, p0, Lio/github/ybshayu/ns/data/VehicleProvider;->lastLogSpeed:I

    const/4 v5, 0x0

    const/4 v6, 0x1

    if-ne v3, v4, :cond_1

    iget v3, p1, Lio/github/ybshayu/ns/binder/VehicleClient$VehicleData;->parkState:I

    iget v4, p0, Lio/github/ybshayu/ns/data/VehicleProvider;->lastLogPark:I

    if-ne v3, v4, :cond_1

    iget-boolean v3, p1, Lio/github/ybshayu/ns/binder/VehicleClient$VehicleData;->acc:Z

    iget-boolean v4, p0, Lio/github/ybshayu/ns/data/VehicleProvider;->lastLogAcc:Z

    if-ne v3, v4, :cond_1

    iget-wide v3, p1, Lio/github/ybshayu/ns/binder/VehicleClient$VehicleData;->totalMileage:J

    iget-wide v7, p0, Lio/github/ybshayu/ns/data/VehicleProvider;->lastLogMileage:J

    cmp-long v9, v3, v7

    if-eqz v9, :cond_0

    goto :goto_0

    :cond_0
    const/4 v3, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 v3, 0x1

    .line 89
    :goto_1
    if-nez v3, :cond_2

    iget-wide v3, p0, Lio/github/ybshayu/ns/data/VehicleProvider;->lastVehLogAt:J

    sub-long v3, v1, v3

    const-wide/16 v7, 0x7530

    cmp-long v9, v3, v7

    if-lez v9, :cond_3

    .line 90
    :cond_2
    iget v3, p1, Lio/github/ybshayu/ns/binder/VehicleClient$VehicleData;->speed:I

    iput v3, p0, Lio/github/ybshayu/ns/data/VehicleProvider;->lastLogSpeed:I

    .line 91
    iget v3, p1, Lio/github/ybshayu/ns/binder/VehicleClient$VehicleData;->parkState:I

    iput v3, p0, Lio/github/ybshayu/ns/data/VehicleProvider;->lastLogPark:I

    .line 92
    iget-boolean v3, p1, Lio/github/ybshayu/ns/binder/VehicleClient$VehicleData;->acc:Z

    iput-boolean v3, p0, Lio/github/ybshayu/ns/data/VehicleProvider;->lastLogAcc:Z

    .line 93
    iget-wide v3, p1, Lio/github/ybshayu/ns/binder/VehicleClient$VehicleData;->totalMileage:J

    iput-wide v3, p0, Lio/github/ybshayu/ns/data/VehicleProvider;->lastLogMileage:J

    .line 94
    iput-wide v1, p0, Lio/github/ybshayu/ns/data/VehicleProvider;->lastVehLogAt:J

    .line 95
    iget-object v1, p0, Lio/github/ybshayu/ns/data/VehicleProvider;->hub:Lio/github/ybshayu/ns/data/DataHub;

    invoke-virtual {v1}, Lio/github/ybshayu/ns/data/DataHub;->fl()Lio/github/ybshayu/ns/diag/FlightLog;

    move-result-object v1

    const-string v2, "VEH"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "\u56de\u8c03 \u8f66\u901f="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v4, p1, Lio/github/ybshayu/ns/binder/VehicleClient$VehicleData;->speed:I

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, " \u6321\u4f4d="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v4, p1, Lio/github/ybshayu/ns/binder/VehicleClient$VehicleData;->gear:I

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, " \u9a7b\u8f66="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v4, p1, Lio/github/ybshayu/ns/binder/VehicleClient$VehicleData;->parkState:I

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, " ACC="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v4, p1, Lio/github/ybshayu/ns/binder/VehicleClient$VehicleData;->acc:Z

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v4, " \u91cc\u7a0b="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v7, p1, Lio/github/ybshayu/ns/binder/VehicleClient$VehicleData;->totalMileage:J

    invoke-virtual {v3, v7, v8}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Lio/github/ybshayu/ns/diag/FlightLog;->log(Ljava/lang/String;Ljava/lang/String;)V

    .line 99
    :cond_3
    iget v1, p1, Lio/github/ybshayu/ns/binder/VehicleClient$VehicleData;->speed:I

    if-ltz v1, :cond_4

    .line 100
    iget v1, p1, Lio/github/ybshayu/ns/binder/VehicleClient$VehicleData;->speed:I

    iput v1, v0, Lio/github/ybshayu/ns/data/DataHub$Car;->speed:I

    .line 101
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v1

    iput-wide v1, p0, Lio/github/ybshayu/ns/data/VehicleProvider;->lastCbMs:J

    .line 103
    :cond_4
    iget v1, p1, Lio/github/ybshayu/ns/binder/VehicleClient$VehicleData;->rpm:I

    if-lez v1, :cond_5

    iget v1, p1, Lio/github/ybshayu/ns/binder/VehicleClient$VehicleData;->rpm:I

    iput v1, v0, Lio/github/ybshayu/ns/data/DataHub$Car;->rpm:I

    .line 104
    :cond_5
    iget v1, p1, Lio/github/ybshayu/ns/binder/VehicleClient$VehicleData;->fuelPercent:I

    if-lez v1, :cond_6

    iget v1, p1, Lio/github/ybshayu/ns/binder/VehicleClient$VehicleData;->fuelPercent:I

    iput v1, v0, Lio/github/ybshayu/ns/data/DataHub$Car;->fuelPercent:I

    .line 105
    :cond_6
    iget v1, p1, Lio/github/ybshayu/ns/binder/VehicleClient$VehicleData;->avgFuel:I

    if-lez v1, :cond_7

    iget v1, p1, Lio/github/ybshayu/ns/binder/VehicleClient$VehicleData;->avgFuel:I

    iput v1, v0, Lio/github/ybshayu/ns/data/DataHub$Car;->avgFuel:I

    .line 106
    :cond_7
    iget v1, p1, Lio/github/ybshayu/ns/binder/VehicleClient$VehicleData;->batteryPercent:I

    if-lez v1, :cond_8

    iget v1, p1, Lio/github/ybshayu/ns/binder/VehicleClient$VehicleData;->batteryPercent:I

    iput v1, v0, Lio/github/ybshayu/ns/data/DataHub$Car;->batteryPercent:I

    .line 107
    :cond_8
    iget v1, p1, Lio/github/ybshayu/ns/binder/VehicleClient$VehicleData;->parkState:I

    if-ltz v1, :cond_9

    iget v1, p1, Lio/github/ybshayu/ns/binder/VehicleClient$VehicleData;->parkState:I

    iput v1, v0, Lio/github/ybshayu/ns/data/DataHub$Car;->parkState:I

    .line 108
    :cond_9
    iget-wide v1, p1, Lio/github/ybshayu/ns/binder/VehicleClient$VehicleData;->totalMileage:J

    const-wide/16 v3, 0x0

    cmp-long v7, v1, v3

    if-lez v7, :cond_a

    iget-wide v1, p1, Lio/github/ybshayu/ns/binder/VehicleClient$VehicleData;->totalMileage:J

    iput-wide v1, v0, Lio/github/ybshayu/ns/data/DataHub$Car;->totalMileage:J

    .line 109
    :cond_a
    iget-object v1, p1, Lio/github/ybshayu/ns/binder/VehicleClient$VehicleData;->doors:[Z

    iput-object v1, v0, Lio/github/ybshayu/ns/data/DataHub$Car;->doors:[Z

    .line 110
    iget-boolean v1, p1, Lio/github/ybshayu/ns/binder/VehicleClient$VehicleData;->ign:Z

    iput-boolean v1, v0, Lio/github/ybshayu/ns/data/DataHub$Car;->ign:Z

    .line 121
    iget v1, p1, Lio/github/ybshayu/ns/binder/VehicleClient$VehicleData;->parkState:I

    if-ne v1, v6, :cond_b

    iput v5, v0, Lio/github/ybshayu/ns/data/DataHub$Car;->gear:I

    goto :goto_2

    .line 122
    :cond_b
    iget v1, p1, Lio/github/ybshayu/ns/binder/VehicleClient$VehicleData;->speed:I

    if-lez v1, :cond_c

    const/4 v1, 0x3

    iput v1, v0, Lio/github/ybshayu/ns/data/DataHub$Car;->gear:I

    goto :goto_2

    .line 123
    :cond_c
    iget v1, p1, Lio/github/ybshayu/ns/binder/VehicleClient$VehicleData;->gear:I

    if-lez v1, :cond_d

    iget v1, p1, Lio/github/ybshayu/ns/binder/VehicleClient$VehicleData;->gear:I

    iput v1, v0, Lio/github/ybshayu/ns/data/DataHub$Car;->gear:I

    .line 125
    :cond_d
    :goto_2
    iget-boolean v1, p1, Lio/github/ybshayu/ns/binder/VehicleClient$VehicleData;->illReceived:Z

    if-eqz v1, :cond_f

    iget-boolean v1, p1, Lio/github/ybshayu/ns/binder/VehicleClient$VehicleData;->beamLight:Z

    iget-boolean v2, v0, Lio/github/ybshayu/ns/data/DataHub$Car;->beamLight:Z

    if-ne v1, v2, :cond_e

    iget-boolean v1, v0, Lio/github/ybshayu/ns/data/DataHub$Car;->illKnown:Z

    if-nez v1, :cond_f

    .line 126
    :cond_e
    iget-object v1, p0, Lio/github/ybshayu/ns/data/VehicleProvider;->hub:Lio/github/ybshayu/ns/data/DataHub;

    invoke-virtual {v1}, Lio/github/ybshayu/ns/data/DataHub;->fl()Lio/github/ybshayu/ns/diag/FlightLog;

    move-result-object v1

    const-string v2, "ILL"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "\u706f\u5149\u72b6\u6001 \u5927\u706f="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v4, p1, Lio/github/ybshayu/ns/binder/VehicleClient$VehicleData;->beamLight:Z

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v4, " \u8fdc\u5149="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v4, p1, Lio/github/ybshayu/ns/binder/VehicleClient$VehicleData;->highBeam:Z

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v4, " \u540e\u706f="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v4, p1, Lio/github/ybshayu/ns/binder/VehicleClient$VehicleData;->rearLight:Z

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v4, " \u524d\u96fe="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v4, p1, Lio/github/ybshayu/ns/binder/VehicleClient$VehicleData;->frontFog:Z

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Lio/github/ybshayu/ns/diag/FlightLog;->log(Ljava/lang/String;Ljava/lang/String;)V

    .line 130
    :cond_f
    iget-boolean v1, p1, Lio/github/ybshayu/ns/binder/VehicleClient$VehicleData;->illReceived:Z

    if-eqz v1, :cond_10

    .line 131
    iget-boolean v1, p1, Lio/github/ybshayu/ns/binder/VehicleClient$VehicleData;->beamLight:Z

    iput-boolean v1, v0, Lio/github/ybshayu/ns/data/DataHub$Car;->beamLight:Z

    .line 132
    iget-boolean v1, p1, Lio/github/ybshayu/ns/binder/VehicleClient$VehicleData;->highBeam:Z

    iput-boolean v1, v0, Lio/github/ybshayu/ns/data/DataHub$Car;->highBeam:Z

    .line 133
    iget-boolean v1, p1, Lio/github/ybshayu/ns/binder/VehicleClient$VehicleData;->rearLight:Z

    iput-boolean v1, v0, Lio/github/ybshayu/ns/data/DataHub$Car;->rearLight:Z

    .line 134
    iget-boolean v1, p1, Lio/github/ybshayu/ns/binder/VehicleClient$VehicleData;->frontFog:Z

    iput-boolean v1, v0, Lio/github/ybshayu/ns/data/DataHub$Car;->frontFog:Z

    .line 135
    iput-boolean v6, v0, Lio/github/ybshayu/ns/data/DataHub$Car;->illKnown:Z

    .line 137
    :cond_10
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v1

    iput-wide v1, v0, Lio/github/ybshayu/ns/data/DataHub$Car;->updatedMs:J

    .line 138
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 140
    iget-boolean p1, p1, Lio/github/ybshayu/ns/binder/VehicleClient$VehicleData;->illReceived:Z

    if-eqz p1, :cond_11

    iget-object p1, p0, Lio/github/ybshayu/ns/data/VehicleProvider;->hub:Lio/github/ybshayu/ns/data/DataHub;

    invoke-virtual {p1}, Lio/github/ybshayu/ns/data/DataHub;->onLightChanged()V

    .line 141
    :cond_11
    iget-object p1, p0, Lio/github/ybshayu/ns/data/VehicleProvider;->hub:Lio/github/ybshayu/ns/data/DataHub;

    invoke-virtual {p1}, Lio/github/ybshayu/ns/data/DataHub;->notifyCarPublic()V

    .line 142
    return-void

    .line 138
    :catchall_0
    move-exception p1

    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1
.end method

.method private hubCtx()Landroid/content/Context;
    .locals 1

    .line 71
    invoke-static {}, Lio/github/ybshayu/ns/data/VehicleProvider$AppCtx;->get()Landroid/content/Context;

    move-result-object v0

    return-object v0
.end method

.method private pollOnce()V
    .locals 6

    .line 145
    iget-object v0, p0, Lio/github/ybshayu/ns/data/VehicleProvider;->client:Lio/github/ybshayu/ns/binder/VehicleClient;

    if-eqz v0, :cond_4

    iget-boolean v0, p0, Lio/github/ybshayu/ns/data/VehicleProvider;->registered:Z

    if-nez v0, :cond_0

    goto :goto_1

    .line 147
    :cond_0
    :try_start_0
    iget-object v0, p0, Lio/github/ybshayu/ns/data/VehicleProvider;->hub:Lio/github/ybshayu/ns/data/DataHub;

    iget-object v0, v0, Lio/github/ybshayu/ns/data/DataHub;->car:Lio/github/ybshayu/ns/data/DataHub$Car;

    .line 148
    monitor-enter v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 152
    :try_start_1
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v1

    iget-wide v3, p0, Lio/github/ybshayu/ns/data/VehicleProvider;->lastCbMs:J

    sub-long/2addr v1, v3

    const-wide/16 v3, 0x1388

    cmp-long v5, v1, v3

    if-lez v5, :cond_1

    .line 153
    iget-object v1, p0, Lio/github/ybshayu/ns/data/VehicleProvider;->client:Lio/github/ybshayu/ns/binder/VehicleClient;

    invoke-virtual {v1}, Lio/github/ybshayu/ns/binder/VehicleClient;->getSpeed()I

    move-result v1

    .line 154
    if-ltz v1, :cond_1

    iput v1, v0, Lio/github/ybshayu/ns/data/DataHub$Car;->speed:I

    .line 156
    :cond_1
    iget-object v1, p0, Lio/github/ybshayu/ns/data/VehicleProvider;->client:Lio/github/ybshayu/ns/binder/VehicleClient;

    invoke-virtual {v1}, Lio/github/ybshayu/ns/binder/VehicleClient;->getDoorState()[Z

    move-result-object v1

    .line 157
    if-eqz v1, :cond_2

    array-length v2, v1

    const/4 v3, 0x5

    if-lt v2, v3, :cond_2

    iput-object v1, v0, Lio/github/ybshayu/ns/data/DataHub$Car;->doors:[Z

    .line 158
    :cond_2
    iget-object v1, p0, Lio/github/ybshayu/ns/data/VehicleProvider;->client:Lio/github/ybshayu/ns/binder/VehicleClient;

    invoke-virtual {v1}, Lio/github/ybshayu/ns/binder/VehicleClient;->getIgnState()Z

    move-result v1

    iput-boolean v1, v0, Lio/github/ybshayu/ns/data/DataHub$Car;->ign:Z

    .line 159
    iget-object v1, p0, Lio/github/ybshayu/ns/data/VehicleProvider;->client:Lio/github/ybshayu/ns/binder/VehicleClient;

    invoke-virtual {v1}, Lio/github/ybshayu/ns/binder/VehicleClient;->isAccOn()Z

    move-result v1

    iput-boolean v1, v0, Lio/github/ybshayu/ns/data/DataHub$Car;->acc:Z

    .line 160
    iget-object v1, p0, Lio/github/ybshayu/ns/data/VehicleProvider;->client:Lio/github/ybshayu/ns/binder/VehicleClient;

    invoke-virtual {v1}, Lio/github/ybshayu/ns/binder/VehicleClient;->getParkState()I

    move-result v1

    .line 161
    if-ltz v1, :cond_3

    iput v1, v0, Lio/github/ybshayu/ns/data/DataHub$Car;->parkState:I

    .line 162
    :cond_3
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v1

    iput-wide v1, v0, Lio/github/ybshayu/ns/data/DataHub$Car;->updatedMs:J

    .line 163
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 164
    :try_start_2
    iget-object v0, p0, Lio/github/ybshayu/ns/data/VehicleProvider;->hub:Lio/github/ybshayu/ns/data/DataHub;

    invoke-virtual {v0}, Lio/github/ybshayu/ns/data/DataHub;->notifyCarPublic()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 166
    goto :goto_0

    .line 163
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

    .line 165
    :catchall_1
    move-exception v0

    .line 167
    :goto_0
    return-void

    .line 145
    :cond_4
    :goto_1
    return-void
.end method


# virtual methods
.method public isBound()Z
    .locals 1

    .line 171
    iget-object v0, p0, Lio/github/ybshayu/ns/data/VehicleProvider;->client:Lio/github/ybshayu/ns/binder/VehicleClient;

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public start()V
    .locals 2

    .line 38
    iget-object v0, p0, Lio/github/ybshayu/ns/data/VehicleProvider;->main:Landroid/os/Handler;

    new-instance v1, Lio/github/ybshayu/ns/data/VehicleProvider$2;

    invoke-direct {v1, p0}, Lio/github/ybshayu/ns/data/VehicleProvider$2;-><init>(Lio/github/ybshayu/ns/data/VehicleProvider;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 44
    return-void
.end method

.method public stop()V
    .locals 2

    .line 175
    iget-object v0, p0, Lio/github/ybshayu/ns/data/VehicleProvider;->main:Landroid/os/Handler;

    iget-object v1, p0, Lio/github/ybshayu/ns/data/VehicleProvider;->poll:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 176
    iget-object v0, p0, Lio/github/ybshayu/ns/data/VehicleProvider;->client:Lio/github/ybshayu/ns/binder/VehicleClient;

    if-eqz v0, :cond_0

    iget-boolean v1, p0, Lio/github/ybshayu/ns/data/VehicleProvider;->registered:Z

    if-eqz v1, :cond_0

    .line 178
    :try_start_0
    invoke-virtual {v0}, Lio/github/ybshayu/ns/binder/VehicleClient;->unregister()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 180
    goto :goto_0

    .line 179
    :catchall_0
    move-exception v0

    .line 182
    :cond_0
    :goto_0
    const/4 v0, 0x0

    iput-object v0, p0, Lio/github/ybshayu/ns/data/VehicleProvider;->client:Lio/github/ybshayu/ns/binder/VehicleClient;

    .line 183
    const/4 v0, 0x0

    iput-boolean v0, p0, Lio/github/ybshayu/ns/data/VehicleProvider;->registered:Z

    .line 184
    return-void
.end method
