.class public final Lio/github/ybshayu/ns/data/DiagnoseProvider;
.super Ljava/lang/Object;
.source "DiagnoseProvider.java"


# static fields
.field private static final POLL_MS:J = 0x7d0L


# instance fields
.field private client:Lio/github/ybshayu/ns/binder/DiagnoseClient;

.field private final hub:Lio/github/ybshayu/ns/data/DataHub;

.field private lastIllLog:I

.field private lastRawLog:J

.field private final main:Landroid/os/Handler;

.field private final poll:Ljava/lang/Runnable;

.field private pollWarned:Z

.field private registered:Z


# direct methods
.method public constructor <init>(Lio/github/ybshayu/ns/data/DataHub;Landroid/os/Handler;)V
    .locals 1

    .line 37
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 29
    new-instance v0, Lio/github/ybshayu/ns/data/DiagnoseProvider$1;

    invoke-direct {v0, p0}, Lio/github/ybshayu/ns/data/DiagnoseProvider$1;-><init>(Lio/github/ybshayu/ns/data/DiagnoseProvider;)V

    iput-object v0, p0, Lio/github/ybshayu/ns/data/DiagnoseProvider;->poll:Ljava/lang/Runnable;

    .line 98
    const/high16 v0, -0x80000000

    iput v0, p0, Lio/github/ybshayu/ns/data/DiagnoseProvider;->lastIllLog:I

    .line 38
    iput-object p1, p0, Lio/github/ybshayu/ns/data/DiagnoseProvider;->hub:Lio/github/ybshayu/ns/data/DataHub;

    .line 39
    iput-object p2, p0, Lio/github/ybshayu/ns/data/DiagnoseProvider;->main:Landroid/os/Handler;

    .line 40
    return-void
.end method

.method static synthetic access$000(Lio/github/ybshayu/ns/data/DiagnoseProvider;)V
    .locals 0

    .line 19
    invoke-direct {p0}, Lio/github/ybshayu/ns/data/DiagnoseProvider;->pollOnce()V

    return-void
.end method

.method static synthetic access$100(Lio/github/ybshayu/ns/data/DiagnoseProvider;)Landroid/os/Handler;
    .locals 0

    .line 19
    iget-object p0, p0, Lio/github/ybshayu/ns/data/DiagnoseProvider;->main:Landroid/os/Handler;

    return-object p0
.end method

.method static synthetic access$200(Lio/github/ybshayu/ns/data/DiagnoseProvider;)V
    .locals 0

    .line 19
    invoke-direct {p0}, Lio/github/ybshayu/ns/data/DiagnoseProvider;->connect()V

    return-void
.end method

.method static synthetic access$300(Lio/github/ybshayu/ns/data/DiagnoseProvider;Lio/github/ybshayu/ns/binder/DiagnoseClient$Signals;Ljava/lang/String;)V
    .locals 0

    .line 19
    invoke-direct {p0, p1, p2}, Lio/github/ybshayu/ns/data/DiagnoseProvider;->apply(Lio/github/ybshayu/ns/binder/DiagnoseClient$Signals;Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$400(Lio/github/ybshayu/ns/data/DiagnoseProvider;)Lio/github/ybshayu/ns/data/DataHub;
    .locals 0

    .line 19
    iget-object p0, p0, Lio/github/ybshayu/ns/data/DiagnoseProvider;->hub:Lio/github/ybshayu/ns/data/DataHub;

    return-object p0
.end method

.method private apply(Lio/github/ybshayu/ns/binder/DiagnoseClient$Signals;Ljava/lang/String;)V
    .locals 9

    .line 101
    iget-object v0, p0, Lio/github/ybshayu/ns/data/DiagnoseProvider;->hub:Lio/github/ybshayu/ns/data/DataHub;

    iget-object v0, v0, Lio/github/ybshayu/ns/data/DataHub;->car:Lio/github/ybshayu/ns/data/DataHub$Car;

    .line 103
    monitor-enter v0

    .line 104
    :try_start_0
    iget v1, v0, Lio/github/ybshayu/ns/data/DataHub$Car;->lights:I

    iget v2, p1, Lio/github/ybshayu/ns/binder/DiagnoseClient$Signals;->lights:I

    const/4 v3, 0x4

    const/4 v4, 0x3

    const/4 v5, 0x2

    const/4 v6, 0x0

    const/4 v7, 0x1

    if-ne v1, v2, :cond_1

    iget-object v1, v0, Lio/github/ybshayu/ns/data/DataHub$Car;->diagDoors:[I

    aget v1, v1, v6

    iget v2, p1, Lio/github/ybshayu/ns/binder/DiagnoseClient$Signals;->flDoor:I

    if-ne v1, v2, :cond_1

    iget-object v1, v0, Lio/github/ybshayu/ns/data/DataHub$Car;->diagDoors:[I

    aget v1, v1, v7

    iget v2, p1, Lio/github/ybshayu/ns/binder/DiagnoseClient$Signals;->frDoor:I

    if-ne v1, v2, :cond_1

    iget-object v1, v0, Lio/github/ybshayu/ns/data/DataHub$Car;->diagDoors:[I

    aget v1, v1, v5

    iget v2, p1, Lio/github/ybshayu/ns/binder/DiagnoseClient$Signals;->rlDoor:I

    if-ne v1, v2, :cond_1

    iget-object v1, v0, Lio/github/ybshayu/ns/data/DataHub$Car;->diagDoors:[I

    aget v1, v1, v4

    iget v2, p1, Lio/github/ybshayu/ns/binder/DiagnoseClient$Signals;->rrDoor:I

    if-ne v1, v2, :cond_1

    iget-object v1, v0, Lio/github/ybshayu/ns/data/DataHub$Car;->diagDoors:[I

    aget v1, v1, v3

    iget v2, p1, Lio/github/ybshayu/ns/binder/DiagnoseClient$Signals;->backDoor:I

    if-ne v1, v2, :cond_1

    iget v1, p1, Lio/github/ybshayu/ns/binder/DiagnoseClient$Signals;->pkb:I

    if-ltz v1, :cond_0

    iget v1, v0, Lio/github/ybshayu/ns/data/DataHub$Car;->parkState:I

    iget v2, p1, Lio/github/ybshayu/ns/binder/DiagnoseClient$Signals;->pkb:I

    if-eq v1, v2, :cond_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 v1, 0x1

    .line 109
    :goto_1
    iget v2, p1, Lio/github/ybshayu/ns/binder/DiagnoseClient$Signals;->lights:I

    iput v2, v0, Lio/github/ybshayu/ns/data/DataHub$Car;->lights:I

    .line 110
    iget-object v2, v0, Lio/github/ybshayu/ns/data/DataHub$Car;->diagDoors:[I

    iget v8, p1, Lio/github/ybshayu/ns/binder/DiagnoseClient$Signals;->flDoor:I

    aput v8, v2, v6

    .line 111
    iget-object v2, v0, Lio/github/ybshayu/ns/data/DataHub$Car;->diagDoors:[I

    iget v8, p1, Lio/github/ybshayu/ns/binder/DiagnoseClient$Signals;->frDoor:I

    aput v8, v2, v7

    .line 112
    iget-object v2, v0, Lio/github/ybshayu/ns/data/DataHub$Car;->diagDoors:[I

    iget v8, p1, Lio/github/ybshayu/ns/binder/DiagnoseClient$Signals;->rlDoor:I

    aput v8, v2, v5

    .line 113
    iget-object v2, v0, Lio/github/ybshayu/ns/data/DataHub$Car;->diagDoors:[I

    iget v5, p1, Lio/github/ybshayu/ns/binder/DiagnoseClient$Signals;->rrDoor:I

    aput v5, v2, v4

    .line 114
    iget-object v2, v0, Lio/github/ybshayu/ns/data/DataHub$Car;->diagDoors:[I

    iget v4, p1, Lio/github/ybshayu/ns/binder/DiagnoseClient$Signals;->backDoor:I

    aput v4, v2, v3

    .line 115
    iget v2, p1, Lio/github/ybshayu/ns/binder/DiagnoseClient$Signals;->pkb:I

    if-ltz v2, :cond_2

    iget v2, p1, Lio/github/ybshayu/ns/binder/DiagnoseClient$Signals;->pkb:I

    iput v2, v0, Lio/github/ybshayu/ns/data/DataHub$Car;->parkState:I

    .line 116
    :cond_2
    iget v2, p1, Lio/github/ybshayu/ns/binder/DiagnoseClient$Signals;->acc:I

    if-ltz v2, :cond_4

    iget v2, p1, Lio/github/ybshayu/ns/binder/DiagnoseClient$Signals;->acc:I

    if-eqz v2, :cond_3

    const/4 v2, 0x1

    goto :goto_2

    :cond_3
    const/4 v2, 0x0

    :goto_2
    iput-boolean v2, v0, Lio/github/ybshayu/ns/data/DataHub$Car;->acc:Z

    .line 117
    :cond_4
    iget v2, p1, Lio/github/ybshayu/ns/binder/DiagnoseClient$Signals;->flDoor:I

    const/4 v3, -0x1

    if-le v2, v3, :cond_5

    const/4 v6, 0x1

    :cond_5
    iput-boolean v6, v0, Lio/github/ybshayu/ns/data/DataHub$Car;->doorsKnown:Z

    .line 118
    iget v2, p1, Lio/github/ybshayu/ns/binder/DiagnoseClient$Signals;->speed:I

    if-ltz v2, :cond_6

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v2

    iget-wide v4, v0, Lio/github/ybshayu/ns/data/DataHub$Car;->updatedMs:J

    sub-long/2addr v2, v4

    const-wide/16 v4, 0x1388

    cmp-long v6, v2, v4

    if-lez v6, :cond_6

    .line 120
    iget v2, p1, Lio/github/ybshayu/ns/binder/DiagnoseClient$Signals;->speed:I

    iput v2, v0, Lio/github/ybshayu/ns/data/DataHub$Car;->speed:I

    .line 122
    :cond_6
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v2

    iput-wide v2, v0, Lio/github/ybshayu/ns/data/DataHub$Car;->updatedMs:J

    .line 123
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 125
    iget v0, p1, Lio/github/ybshayu/ns/binder/DiagnoseClient$Signals;->lights:I

    iget v2, p0, Lio/github/ybshayu/ns/data/DiagnoseProvider;->lastIllLog:I

    if-eq v0, v2, :cond_7

    .line 126
    iget v0, p1, Lio/github/ybshayu/ns/binder/DiagnoseClient$Signals;->lights:I

    iput v0, p0, Lio/github/ybshayu/ns/data/DiagnoseProvider;->lastIllLog:I

    .line 127
    iget-object v0, p0, Lio/github/ybshayu/ns/data/DiagnoseProvider;->hub:Lio/github/ybshayu/ns/data/DataHub;

    invoke-virtual {v0}, Lio/github/ybshayu/ns/data/DataHub;->fl()Lio/github/ybshayu/ns/diag/FlightLog;

    move-result-object v0

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\u8bca\u65ad\u706f\u5149 lights="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v3, p1, Lio/github/ybshayu/ns/binder/DiagnoseClient$Signals;->lights:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, " (0b"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v3, p1, Lio/github/ybshayu/ns/binder/DiagnoseClient$Signals;->lights:I

    and-int/lit16 v3, v3, 0xff

    .line 128
    invoke-static {v3}, Ljava/lang/Integer;->toBinaryString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, ") via="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 127
    const-string v3, "ILL"

    invoke-virtual {v0, v3, v2}, Lio/github/ybshayu/ns/diag/FlightLog;->log(Ljava/lang/String;Ljava/lang/String;)V

    .line 131
    iget-object v0, p0, Lio/github/ybshayu/ns/data/DiagnoseProvider;->hub:Lio/github/ybshayu/ns/data/DataHub;

    invoke-virtual {v0}, Lio/github/ybshayu/ns/data/DataHub;->onLightChanged()V

    .line 133
    :cond_7
    if-eqz v1, :cond_8

    .line 134
    iget-object v0, p0, Lio/github/ybshayu/ns/data/DiagnoseProvider;->hub:Lio/github/ybshayu/ns/data/DataHub;

    invoke-virtual {v0}, Lio/github/ybshayu/ns/data/DataHub;->fl()Lio/github/ybshayu/ns/diag/FlightLog;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u4fe1\u53f7\u53d8\u5316("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, ") "

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "DIAG"

    invoke-virtual {v0, p2, p1}, Lio/github/ybshayu/ns/diag/FlightLog;->log(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_3

    .line 136
    :cond_8
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    .line 137
    iget-wide v2, p0, Lio/github/ybshayu/ns/data/DiagnoseProvider;->lastRawLog:J

    sub-long v2, v0, v2

    const-wide/16 v4, 0x7530

    cmp-long p2, v2, v4

    if-lez p2, :cond_9

    .line 138
    iput-wide v0, p0, Lio/github/ybshayu/ns/data/DiagnoseProvider;->lastRawLog:J

    .line 139
    iget-object p2, p0, Lio/github/ybshayu/ns/data/DiagnoseProvider;->hub:Lio/github/ybshayu/ns/data/DataHub;

    invoke-virtual {p2}, Lio/github/ybshayu/ns/data/DataHub;->fl()Lio/github/ybshayu/ns/diag/FlightLog;

    move-result-object p2

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u539f\u5e27\u91c7\u6837 "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "DIAG"

    invoke-virtual {p2, v0, p1}, Lio/github/ybshayu/ns/diag/FlightLog;->log(Ljava/lang/String;Ljava/lang/String;)V

    .line 142
    :cond_9
    :goto_3
    iget-object p1, p0, Lio/github/ybshayu/ns/data/DiagnoseProvider;->hub:Lio/github/ybshayu/ns/data/DataHub;

    invoke-virtual {p1}, Lio/github/ybshayu/ns/data/DataHub;->notifyCarPublic()V

    .line 143
    return-void

    .line 123
    :catchall_0
    move-exception p1

    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1
.end method

.method private connect()V
    .locals 4

    .line 53
    :try_start_0
    new-instance v0, Lio/github/ybshayu/ns/data/DiagnoseProvider$3;

    invoke-direct {v0, p0}, Lio/github/ybshayu/ns/data/DiagnoseProvider$3;-><init>(Lio/github/ybshayu/ns/data/DiagnoseProvider;)V

    invoke-static {v0}, Lio/github/ybshayu/ns/binder/DiagnoseClient;->connect(Lio/github/ybshayu/ns/binder/DiagnoseClient$Listener;)Lio/github/ybshayu/ns/binder/DiagnoseClient;

    move-result-object v0

    iput-object v0, p0, Lio/github/ybshayu/ns/data/DiagnoseProvider;->client:Lio/github/ybshayu/ns/binder/DiagnoseClient;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 69
    goto :goto_0

    .line 67
    :catchall_0
    move-exception v0

    .line 68
    const/4 v0, 0x0

    iput-object v0, p0, Lio/github/ybshayu/ns/data/DiagnoseProvider;->client:Lio/github/ybshayu/ns/binder/DiagnoseClient;

    .line 70
    :goto_0
    iget-object v0, p0, Lio/github/ybshayu/ns/data/DiagnoseProvider;->client:Lio/github/ybshayu/ns/binder/DiagnoseClient;

    const-string v1, "DIAG"

    if-nez v0, :cond_0

    .line 71
    iget-object v0, p0, Lio/github/ybshayu/ns/data/DiagnoseProvider;->hub:Lio/github/ybshayu/ns/data/DataHub;

    iget-object v0, v0, Lio/github/ybshayu/ns/data/DataHub;->car:Lio/github/ybshayu/ns/data/DataHub$Car;

    const/4 v2, 0x0

    iput-boolean v2, v0, Lio/github/ybshayu/ns/data/DataHub$Car;->diagOnline:Z

    .line 72
    iget-object v0, p0, Lio/github/ybshayu/ns/data/DiagnoseProvider;->hub:Lio/github/ybshayu/ns/data/DataHub;

    invoke-virtual {v0}, Lio/github/ybshayu/ns/data/DataHub;->fl()Lio/github/ybshayu/ns/diag/FlightLog;

    move-result-object v0

    const-string v2, "IBINDER_DIAGNOSE \u4e0d\u53ef\u7528"

    invoke-virtual {v0, v1, v2}, Lio/github/ybshayu/ns/diag/FlightLog;->log(Ljava/lang/String;Ljava/lang/String;)V

    .line 73
    return-void

    .line 75
    :cond_0
    invoke-virtual {v0}, Lio/github/ybshayu/ns/binder/DiagnoseClient;->register()Z

    move-result v0

    iput-boolean v0, p0, Lio/github/ybshayu/ns/data/DiagnoseProvider;->registered:Z

    .line 76
    iget-object v0, p0, Lio/github/ybshayu/ns/data/DiagnoseProvider;->hub:Lio/github/ybshayu/ns/data/DataHub;

    iget-object v0, v0, Lio/github/ybshayu/ns/data/DataHub;->car:Lio/github/ybshayu/ns/data/DataHub$Car;

    const/4 v2, 0x1

    iput-boolean v2, v0, Lio/github/ybshayu/ns/data/DataHub$Car;->diagOnline:Z

    .line 77
    iget-object v0, p0, Lio/github/ybshayu/ns/data/DiagnoseProvider;->hub:Lio/github/ybshayu/ns/data/DataHub;

    invoke-virtual {v0}, Lio/github/ybshayu/ns/data/DataHub;->fl()Lio/github/ybshayu/ns/diag/FlightLog;

    move-result-object v0

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\u6ce8\u518c="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v3, p0, Lio/github/ybshayu/ns/data/DiagnoseProvider;->registered:Z

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lio/github/ybshayu/ns/diag/FlightLog;->log(Ljava/lang/String;Ljava/lang/String;)V

    .line 78
    invoke-direct {p0}, Lio/github/ybshayu/ns/data/DiagnoseProvider;->pollOnce()V

    .line 79
    iget-object v0, p0, Lio/github/ybshayu/ns/data/DiagnoseProvider;->main:Landroid/os/Handler;

    iget-object v1, p0, Lio/github/ybshayu/ns/data/DiagnoseProvider;->poll:Ljava/lang/Runnable;

    const-wide/16 v2, 0x7d0

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 80
    return-void
.end method

.method private pollOnce()V
    .locals 3

    .line 83
    iget-object v0, p0, Lio/github/ybshayu/ns/data/DiagnoseProvider;->client:Lio/github/ybshayu/ns/binder/DiagnoseClient;

    if-nez v0, :cond_0

    return-void

    .line 85
    :cond_0
    :try_start_0
    invoke-virtual {v0}, Lio/github/ybshayu/ns/binder/DiagnoseClient;->getVehicleSignals()Lio/github/ybshayu/ns/binder/DiagnoseClient$Signals;

    move-result-object v0

    .line 86
    if-eqz v0, :cond_1

    .line 87
    const-string v1, "poll"

    invoke-direct {p0, v0, v1}, Lio/github/ybshayu/ns/data/DiagnoseProvider;->apply(Lio/github/ybshayu/ns/binder/DiagnoseClient$Signals;Ljava/lang/String;)V

    goto :goto_0

    .line 88
    :cond_1
    iget-boolean v0, p0, Lio/github/ybshayu/ns/data/DiagnoseProvider;->pollWarned:Z

    if-nez v0, :cond_2

    .line 89
    const/4 v0, 0x1

    iput-boolean v0, p0, Lio/github/ybshayu/ns/data/DiagnoseProvider;->pollWarned:Z

    .line 90
    iget-object v0, p0, Lio/github/ybshayu/ns/data/DiagnoseProvider;->hub:Lio/github/ybshayu/ns/data/DataHub;

    invoke-virtual {v0}, Lio/github/ybshayu/ns/data/DataHub;->fl()Lio/github/ybshayu/ns/diag/FlightLog;

    move-result-object v0

    const-string v1, "DIAG"

    const-string v2, "getVehicleSignals \u8fd4\u56de null"

    invoke-virtual {v0, v1, v2}, Lio/github/ybshayu/ns/diag/FlightLog;->log(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 93
    :cond_2
    :goto_0
    goto :goto_1

    .line 92
    :catchall_0
    move-exception v0

    .line 94
    :goto_1
    return-void
.end method


# virtual methods
.method public isBound()Z
    .locals 1

    .line 147
    iget-object v0, p0, Lio/github/ybshayu/ns/data/DiagnoseProvider;->client:Lio/github/ybshayu/ns/binder/DiagnoseClient;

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

    .line 43
    iget-object v0, p0, Lio/github/ybshayu/ns/data/DiagnoseProvider;->main:Landroid/os/Handler;

    new-instance v1, Lio/github/ybshayu/ns/data/DiagnoseProvider$2;

    invoke-direct {v1, p0}, Lio/github/ybshayu/ns/data/DiagnoseProvider$2;-><init>(Lio/github/ybshayu/ns/data/DiagnoseProvider;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 49
    return-void
.end method

.method public stop()V
    .locals 2

    .line 151
    iget-object v0, p0, Lio/github/ybshayu/ns/data/DiagnoseProvider;->main:Landroid/os/Handler;

    iget-object v1, p0, Lio/github/ybshayu/ns/data/DiagnoseProvider;->poll:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 152
    iget-object v0, p0, Lio/github/ybshayu/ns/data/DiagnoseProvider;->client:Lio/github/ybshayu/ns/binder/DiagnoseClient;

    if-eqz v0, :cond_0

    iget-boolean v1, p0, Lio/github/ybshayu/ns/data/DiagnoseProvider;->registered:Z

    if-eqz v1, :cond_0

    .line 154
    :try_start_0
    invoke-virtual {v0}, Lio/github/ybshayu/ns/binder/DiagnoseClient;->unregister()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 156
    goto :goto_0

    .line 155
    :catchall_0
    move-exception v0

    .line 158
    :cond_0
    :goto_0
    const/4 v0, 0x0

    iput-object v0, p0, Lio/github/ybshayu/ns/data/DiagnoseProvider;->client:Lio/github/ybshayu/ns/binder/DiagnoseClient;

    .line 159
    const/4 v0, 0x0

    iput-boolean v0, p0, Lio/github/ybshayu/ns/data/DiagnoseProvider;->registered:Z

    .line 160
    return-void
.end method
