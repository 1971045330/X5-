.class public final Lio/github/ybshayu/ns/data/AirProvider;
.super Ljava/lang/Object;
.source "AirProvider.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lio/github/ybshayu/ns/data/AirProvider$AirState;
    }
.end annotation


# instance fields
.field private client:Lio/github/ybshayu/ns/binder/AirClient;

.field private final hub:Lio/github/ybshayu/ns/data/DataHub;

.field private final main:Landroid/os/Handler;

.field private registered:Z

.field public final state:Lio/github/ybshayu/ns/data/AirProvider$AirState;


# direct methods
.method public constructor <init>(Lio/github/ybshayu/ns/data/DataHub;Landroid/os/Handler;)V
    .locals 1

    .line 29
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 27
    new-instance v0, Lio/github/ybshayu/ns/data/AirProvider$AirState;

    invoke-direct {v0}, Lio/github/ybshayu/ns/data/AirProvider$AirState;-><init>()V

    iput-object v0, p0, Lio/github/ybshayu/ns/data/AirProvider;->state:Lio/github/ybshayu/ns/data/AirProvider$AirState;

    .line 30
    iput-object p1, p0, Lio/github/ybshayu/ns/data/AirProvider;->hub:Lio/github/ybshayu/ns/data/DataHub;

    .line 31
    iput-object p2, p0, Lio/github/ybshayu/ns/data/AirProvider;->main:Landroid/os/Handler;

    .line 32
    return-void
.end method

.method static synthetic access$000(Lio/github/ybshayu/ns/data/AirProvider;)Lio/github/ybshayu/ns/binder/AirClient;
    .locals 0

    .line 12
    iget-object p0, p0, Lio/github/ybshayu/ns/data/AirProvider;->client:Lio/github/ybshayu/ns/binder/AirClient;

    return-object p0
.end method

.method static synthetic access$002(Lio/github/ybshayu/ns/data/AirProvider;Lio/github/ybshayu/ns/binder/AirClient;)Lio/github/ybshayu/ns/binder/AirClient;
    .locals 0

    .line 12
    iput-object p1, p0, Lio/github/ybshayu/ns/data/AirProvider;->client:Lio/github/ybshayu/ns/binder/AirClient;

    return-object p1
.end method

.method static synthetic access$100(Lio/github/ybshayu/ns/data/AirProvider;Lio/github/ybshayu/ns/binder/AirClient$AirData;)V
    .locals 0

    .line 12
    invoke-direct {p0, p1}, Lio/github/ybshayu/ns/data/AirProvider;->copyFrom(Lio/github/ybshayu/ns/binder/AirClient$AirData;)V

    return-void
.end method

.method static synthetic access$202(Lio/github/ybshayu/ns/data/AirProvider;Z)Z
    .locals 0

    .line 12
    iput-boolean p1, p0, Lio/github/ybshayu/ns/data/AirProvider;->registered:Z

    return p1
.end method

.method private copyFrom(Lio/github/ybshayu/ns/binder/AirClient$AirData;)V
    .locals 3

    .line 70
    iget-object v0, p0, Lio/github/ybshayu/ns/data/AirProvider;->state:Lio/github/ybshayu/ns/data/AirProvider$AirState;

    monitor-enter v0

    .line 71
    :try_start_0
    iget-object v1, p0, Lio/github/ybshayu/ns/data/AirProvider;->state:Lio/github/ybshayu/ns/data/AirProvider$AirState;

    iget-boolean v2, p1, Lio/github/ybshayu/ns/binder/AirClient$AirData;->connected:Z

    iput-boolean v2, v1, Lio/github/ybshayu/ns/data/AirProvider$AirState;->connected:Z

    .line 72
    iget-object v1, p0, Lio/github/ybshayu/ns/data/AirProvider;->state:Lio/github/ybshayu/ns/data/AirProvider$AirState;

    iget-boolean v2, p1, Lio/github/ybshayu/ns/binder/AirClient$AirData;->ac:Z

    iput-boolean v2, v1, Lio/github/ybshayu/ns/data/AirProvider$AirState;->ac:Z

    .line 73
    iget-object v1, p0, Lio/github/ybshayu/ns/data/AirProvider;->state:Lio/github/ybshayu/ns/data/AirProvider$AirState;

    iget-boolean v2, p1, Lio/github/ybshayu/ns/binder/AirClient$AirData;->maxAc:Z

    iput-boolean v2, v1, Lio/github/ybshayu/ns/data/AirProvider$AirState;->maxAc:Z

    .line 74
    iget-object v1, p0, Lio/github/ybshayu/ns/data/AirProvider;->state:Lio/github/ybshayu/ns/data/AirProvider$AirState;

    iget-boolean v2, p1, Lio/github/ybshayu/ns/binder/AirClient$AirData;->auto:Z

    iput-boolean v2, v1, Lio/github/ybshayu/ns/data/AirProvider$AirState;->auto:Z

    .line 75
    iget-object v1, p0, Lio/github/ybshayu/ns/data/AirProvider;->state:Lio/github/ybshayu/ns/data/AirProvider$AirState;

    iget-boolean v2, p1, Lio/github/ybshayu/ns/binder/AirClient$AirData;->dual:Z

    iput-boolean v2, v1, Lio/github/ybshayu/ns/data/AirProvider$AirState;->dual:Z

    .line 76
    iget-object v1, p0, Lio/github/ybshayu/ns/data/AirProvider;->state:Lio/github/ybshayu/ns/data/AirProvider$AirState;

    iget-boolean v2, p1, Lio/github/ybshayu/ns/binder/AirClient$AirData;->internalRecycle:Z

    iput-boolean v2, v1, Lio/github/ybshayu/ns/data/AirProvider$AirState;->internalRecycle:Z

    .line 77
    iget-object v1, p0, Lio/github/ybshayu/ns/data/AirProvider;->state:Lio/github/ybshayu/ns/data/AirProvider$AirState;

    iget-boolean v2, p1, Lio/github/ybshayu/ns/binder/AirClient$AirData;->outerCirculation:Z

    iput-boolean v2, v1, Lio/github/ybshayu/ns/data/AirProvider$AirState;->outerCirculation:Z

    .line 78
    iget-object v1, p0, Lio/github/ybshayu/ns/data/AirProvider;->state:Lio/github/ybshayu/ns/data/AirProvider$AirState;

    iget-boolean v2, p1, Lio/github/ybshayu/ns/binder/AirClient$AirData;->frontDefrost:Z

    iput-boolean v2, v1, Lio/github/ybshayu/ns/data/AirProvider$AirState;->frontDefrost:Z

    .line 79
    iget-object v1, p0, Lio/github/ybshayu/ns/data/AirProvider;->state:Lio/github/ybshayu/ns/data/AirProvider$AirState;

    iget-boolean v2, p1, Lio/github/ybshayu/ns/binder/AirClient$AirData;->rearDefrost:Z

    iput-boolean v2, v1, Lio/github/ybshayu/ns/data/AirProvider$AirState;->rearDefrost:Z

    .line 80
    iget-object v1, p0, Lio/github/ybshayu/ns/data/AirProvider;->state:Lio/github/ybshayu/ns/data/AirProvider$AirState;

    iget-boolean v2, p1, Lio/github/ybshayu/ns/binder/AirClient$AirData;->onOff:Z

    iput-boolean v2, v1, Lio/github/ybshayu/ns/data/AirProvider$AirState;->onOff:Z

    .line 81
    iget-object v1, p0, Lio/github/ybshayu/ns/data/AirProvider;->state:Lio/github/ybshayu/ns/data/AirProvider$AirState;

    iget v2, p1, Lio/github/ybshayu/ns/binder/AirClient$AirData;->leftTemp:I

    iput v2, v1, Lio/github/ybshayu/ns/data/AirProvider$AirState;->leftTemp:I

    .line 82
    iget-object v1, p0, Lio/github/ybshayu/ns/data/AirProvider;->state:Lio/github/ybshayu/ns/data/AirProvider$AirState;

    iget v2, p1, Lio/github/ybshayu/ns/binder/AirClient$AirData;->rightTemp:I

    iput v2, v1, Lio/github/ybshayu/ns/data/AirProvider$AirState;->rightTemp:I

    .line 83
    iget-object v1, p0, Lio/github/ybshayu/ns/data/AirProvider;->state:Lio/github/ybshayu/ns/data/AirProvider$AirState;

    iget v2, p1, Lio/github/ybshayu/ns/binder/AirClient$AirData;->windSpeed:I

    iput v2, v1, Lio/github/ybshayu/ns/data/AirProvider$AirState;->windSpeed:I

    .line 84
    iget-object v1, p0, Lio/github/ybshayu/ns/data/AirProvider;->state:Lio/github/ybshayu/ns/data/AirProvider$AirState;

    iget v2, p1, Lio/github/ybshayu/ns/binder/AirClient$AirData;->mode:I

    iput v2, v1, Lio/github/ybshayu/ns/data/AirProvider$AirState;->mode:I

    .line 85
    iget-object v1, p0, Lio/github/ybshayu/ns/data/AirProvider;->state:Lio/github/ybshayu/ns/data/AirProvider$AirState;

    iget p1, p1, Lio/github/ybshayu/ns/binder/AirClient$AirData;->panelType:I

    iput p1, v1, Lio/github/ybshayu/ns/data/AirProvider$AirState;->panelType:I

    .line 86
    iget-object p1, p0, Lio/github/ybshayu/ns/data/AirProvider;->state:Lio/github/ybshayu/ns/data/AirProvider$AirState;

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v1

    iput-wide v1, p1, Lio/github/ybshayu/ns/data/AirProvider$AirState;->updatedMs:J

    .line 87
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 88
    iget-object p1, p0, Lio/github/ybshayu/ns/data/AirProvider;->hub:Lio/github/ybshayu/ns/data/DataHub;

    invoke-virtual {p1}, Lio/github/ybshayu/ns/data/DataHub;->notifyAirPublic()V

    .line 89
    return-void

    .line 87
    :catchall_0
    move-exception p1

    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1
.end method

.method public static fmtTemp(I)Ljava/lang/String;
    .locals 0

    .line 139
    invoke-static {p0}, Lio/github/ybshayu/ns/binder/AirClient;->formatTemp(I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public isBound()Z
    .locals 1

    .line 129
    iget-object v0, p0, Lio/github/ybshayu/ns/data/AirProvider;->client:Lio/github/ybshayu/ns/binder/AirClient;

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public refresh()V
    .locals 1

    .line 61
    iget-object v0, p0, Lio/github/ybshayu/ns/data/AirProvider;->client:Lio/github/ybshayu/ns/binder/AirClient;

    if-nez v0, :cond_0

    return-void

    .line 63
    :cond_0
    :try_start_0
    invoke-virtual {v0}, Lio/github/ybshayu/ns/binder/AirClient;->refresh()V

    .line 64
    iget-object v0, p0, Lio/github/ybshayu/ns/data/AirProvider;->client:Lio/github/ybshayu/ns/binder/AirClient;

    invoke-virtual {v0}, Lio/github/ybshayu/ns/binder/AirClient;->getData()Lio/github/ybshayu/ns/binder/AirClient$AirData;

    move-result-object v0

    invoke-direct {p0, v0}, Lio/github/ybshayu/ns/data/AirProvider;->copyFrom(Lio/github/ybshayu/ns/binder/AirClient$AirData;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 66
    goto :goto_0

    .line 65
    :catchall_0
    move-exception v0

    .line 67
    :goto_0
    return-void
.end method

.method public setAc(Z)V
    .locals 1

    .line 94
    iget-object v0, p0, Lio/github/ybshayu/ns/data/AirProvider;->client:Lio/github/ybshayu/ns/binder/AirClient;

    if-eqz v0, :cond_0

    invoke-virtual {v0, p1}, Lio/github/ybshayu/ns/binder/AirClient;->setAc(Z)V

    .line 95
    :cond_0
    return-void
.end method

.method public setDual(Z)V
    .locals 1

    .line 110
    iget-object v0, p0, Lio/github/ybshayu/ns/data/AirProvider;->client:Lio/github/ybshayu/ns/binder/AirClient;

    if-eqz v0, :cond_0

    invoke-virtual {v0, p1}, Lio/github/ybshayu/ns/binder/AirClient;->setDual(Z)V

    .line 111
    :cond_0
    return-void
.end method

.method public setInternalRecycle(Z)V
    .locals 1

    .line 98
    iget-object v0, p0, Lio/github/ybshayu/ns/data/AirProvider;->client:Lio/github/ybshayu/ns/binder/AirClient;

    if-eqz v0, :cond_0

    invoke-virtual {v0, p1}, Lio/github/ybshayu/ns/binder/AirClient;->setInternalRecycle(Z)V

    .line 99
    :cond_0
    return-void
.end method

.method public setMode(I)V
    .locals 1

    .line 106
    iget-object v0, p0, Lio/github/ybshayu/ns/data/AirProvider;->client:Lio/github/ybshayu/ns/binder/AirClient;

    if-eqz v0, :cond_0

    invoke-virtual {v0, p1}, Lio/github/ybshayu/ns/binder/AirClient;->setMode(I)V

    .line 107
    :cond_0
    return-void
.end method

.method public setRearDefrost(Z)V
    .locals 1

    .line 102
    iget-object v0, p0, Lio/github/ybshayu/ns/data/AirProvider;->client:Lio/github/ybshayu/ns/binder/AirClient;

    if-eqz v0, :cond_0

    invoke-virtual {v0, p1}, Lio/github/ybshayu/ns/binder/AirClient;->setRearDefrost(Z)V

    .line 103
    :cond_0
    return-void
.end method

.method public setTemp(ZI)V
    .locals 1

    .line 115
    const/16 v0, 0x140

    invoke-static {v0, p2}, Ljava/lang/Math;->min(II)I

    move-result p2

    const/16 v0, 0xa5

    invoke-static {v0, p2}, Ljava/lang/Math;->max(II)I

    move-result p2

    .line 116
    iget-object v0, p0, Lio/github/ybshayu/ns/data/AirProvider;->client:Lio/github/ybshayu/ns/binder/AirClient;

    if-eqz v0, :cond_1

    .line 117
    if-eqz p1, :cond_0

    invoke-virtual {v0, p2}, Lio/github/ybshayu/ns/binder/AirClient;->setLeftTemperature(I)V

    goto :goto_0

    .line 118
    :cond_0
    invoke-virtual {v0, p2}, Lio/github/ybshayu/ns/binder/AirClient;->setRightTemperature(I)V

    .line 120
    :cond_1
    :goto_0
    return-void
.end method

.method public start()V
    .locals 2

    .line 35
    iget-object v0, p0, Lio/github/ybshayu/ns/data/AirProvider;->main:Landroid/os/Handler;

    new-instance v1, Lio/github/ybshayu/ns/data/AirProvider$1;

    invoke-direct {v1, p0}, Lio/github/ybshayu/ns/data/AirProvider$1;-><init>(Lio/github/ybshayu/ns/data/AirProvider;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 58
    return-void
.end method

.method public stepTemp(ZZ)V
    .locals 1

    .line 123
    iget-object v0, p0, Lio/github/ybshayu/ns/data/AirProvider;->client:Lio/github/ybshayu/ns/binder/AirClient;

    if-eqz v0, :cond_0

    xor-int/lit8 p1, p1, 0x1

    invoke-virtual {v0, p1, p2}, Lio/github/ybshayu/ns/binder/AirClient;->stepTemperature(IZ)V

    .line 124
    :cond_0
    invoke-virtual {p0}, Lio/github/ybshayu/ns/data/AirProvider;->refresh()V

    .line 125
    return-void
.end method

.method public stop()V
    .locals 1

    .line 135
    const/4 v0, 0x0

    iput-object v0, p0, Lio/github/ybshayu/ns/data/AirProvider;->client:Lio/github/ybshayu/ns/binder/AirClient;

    .line 136
    return-void
.end method
