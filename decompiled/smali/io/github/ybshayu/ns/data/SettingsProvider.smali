.class public final Lio/github/ybshayu/ns/data/SettingsProvider;
.super Ljava/lang/Object;
.source "SettingsProvider.java"


# static fields
.field private static final POLL_MS:J = 0xbb8L


# instance fields
.field private client:Lio/github/ybshayu/ns/binder/SettingsClient;

.field private final hub:Lio/github/ybshayu/ns/data/DataHub;

.field private lastIndex:I

.field private final main:Landroid/os/Handler;

.field private final poll:Ljava/lang/Runnable;

.field private registered:Z


# direct methods
.method public constructor <init>(Lio/github/ybshayu/ns/data/DataHub;Landroid/os/Handler;)V
    .locals 1

    .line 33
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 23
    const/4 v0, -0x2

    iput v0, p0, Lio/github/ybshayu/ns/data/SettingsProvider;->lastIndex:I

    .line 25
    new-instance v0, Lio/github/ybshayu/ns/data/SettingsProvider$1;

    invoke-direct {v0, p0}, Lio/github/ybshayu/ns/data/SettingsProvider$1;-><init>(Lio/github/ybshayu/ns/data/SettingsProvider;)V

    iput-object v0, p0, Lio/github/ybshayu/ns/data/SettingsProvider;->poll:Ljava/lang/Runnable;

    .line 34
    iput-object p1, p0, Lio/github/ybshayu/ns/data/SettingsProvider;->hub:Lio/github/ybshayu/ns/data/DataHub;

    .line 35
    iput-object p2, p0, Lio/github/ybshayu/ns/data/SettingsProvider;->main:Landroid/os/Handler;

    .line 36
    return-void
.end method

.method static synthetic access$000(Lio/github/ybshayu/ns/data/SettingsProvider;)V
    .locals 0

    .line 15
    invoke-direct {p0}, Lio/github/ybshayu/ns/data/SettingsProvider;->pollOnce()V

    return-void
.end method

.method static synthetic access$100(Lio/github/ybshayu/ns/data/SettingsProvider;)Landroid/os/Handler;
    .locals 0

    .line 15
    iget-object p0, p0, Lio/github/ybshayu/ns/data/SettingsProvider;->main:Landroid/os/Handler;

    return-object p0
.end method

.method static synthetic access$200(Lio/github/ybshayu/ns/data/SettingsProvider;)Lio/github/ybshayu/ns/binder/SettingsClient;
    .locals 0

    .line 15
    iget-object p0, p0, Lio/github/ybshayu/ns/data/SettingsProvider;->client:Lio/github/ybshayu/ns/binder/SettingsClient;

    return-object p0
.end method

.method static synthetic access$202(Lio/github/ybshayu/ns/data/SettingsProvider;Lio/github/ybshayu/ns/binder/SettingsClient;)Lio/github/ybshayu/ns/binder/SettingsClient;
    .locals 0

    .line 15
    iput-object p1, p0, Lio/github/ybshayu/ns/data/SettingsProvider;->client:Lio/github/ybshayu/ns/binder/SettingsClient;

    return-object p1
.end method

.method static synthetic access$300(Lio/github/ybshayu/ns/data/SettingsProvider;ILjava/lang/String;)V
    .locals 0

    .line 15
    invoke-direct {p0, p1, p2}, Lio/github/ybshayu/ns/data/SettingsProvider;->apply(ILjava/lang/String;)V

    return-void
.end method

.method static synthetic access$400(Lio/github/ybshayu/ns/data/SettingsProvider;)Lio/github/ybshayu/ns/data/DataHub;
    .locals 0

    .line 15
    iget-object p0, p0, Lio/github/ybshayu/ns/data/SettingsProvider;->hub:Lio/github/ybshayu/ns/data/DataHub;

    return-object p0
.end method

.method static synthetic access$500(Lio/github/ybshayu/ns/data/SettingsProvider;)Z
    .locals 0

    .line 15
    iget-boolean p0, p0, Lio/github/ybshayu/ns/data/SettingsProvider;->registered:Z

    return p0
.end method

.method static synthetic access$502(Lio/github/ybshayu/ns/data/SettingsProvider;Z)Z
    .locals 0

    .line 15
    iput-boolean p1, p0, Lio/github/ybshayu/ns/data/SettingsProvider;->registered:Z

    return p1
.end method

.method static synthetic access$600(Lio/github/ybshayu/ns/data/SettingsProvider;)Ljava/lang/Runnable;
    .locals 0

    .line 15
    iget-object p0, p0, Lio/github/ybshayu/ns/data/SettingsProvider;->poll:Ljava/lang/Runnable;

    return-object p0
.end method

.method private apply(ILjava/lang/String;)V
    .locals 6

    .line 74
    iget v0, p0, Lio/github/ybshayu/ns/data/SettingsProvider;->lastIndex:I

    if-ne p1, v0, :cond_0

    return-void

    .line 75
    :cond_0
    iput p1, p0, Lio/github/ybshayu/ns/data/SettingsProvider;->lastIndex:I

    .line 76
    const/4 v0, 0x1

    if-ne p1, v0, :cond_1

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    .line 81
    :goto_0
    iget-object v1, p0, Lio/github/ybshayu/ns/data/SettingsProvider;->hub:Lio/github/ybshayu/ns/data/DataHub;

    invoke-virtual {v1}, Lio/github/ybshayu/ns/data/DataHub;->lightThemeActive()Z

    move-result v1

    const-string v2, ") index="

    const-string v3, "DN"

    if-eqz v1, :cond_2

    .line 82
    iget-object v0, p0, Lio/github/ybshayu/ns/data/SettingsProvider;->hub:Lio/github/ybshayu/ns/data/DataHub;

    invoke-virtual {v0}, Lio/github/ybshayu/ns/data/DataHub;->fl()Lio/github/ybshayu/ns/diag/FlightLog;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "\u8f66\u673a\u7d22\u5f15("

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " \u5ffd\u7565\uff08\u706f\u5149\u8054\u52a8\u5df2\u751f\u6548\uff09"

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, v3, p1}, Lio/github/ybshayu/ns/diag/FlightLog;->log(Ljava/lang/String;Ljava/lang/String;)V

    .line 84
    return-void

    .line 86
    :cond_2
    iget-object v1, p0, Lio/github/ybshayu/ns/data/SettingsProvider;->hub:Lio/github/ybshayu/ns/data/DataHub;

    invoke-virtual {v1}, Lio/github/ybshayu/ns/data/DataHub;->fl()Lio/github/ybshayu/ns/diag/FlightLog;

    move-result-object v1

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "\u663c\u591c("

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " \u2192 "

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 87
    if-eqz v0, :cond_3

    const-string p1, "\u591c\u95f4"

    goto :goto_1

    :cond_3
    const-string p1, "\u65e5\u95f4"

    :goto_1
    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 86
    invoke-virtual {v1, v3, p1}, Lio/github/ybshayu/ns/diag/FlightLog;->log(Ljava/lang/String;Ljava/lang/String;)V

    .line 88
    invoke-static {v0}, Lio/github/ybshayu/ns/ThemeState;->setNight(Z)V

    .line 89
    return-void
.end method

.method private pollOnce()V
    .locals 2

    .line 65
    iget-object v0, p0, Lio/github/ybshayu/ns/data/SettingsProvider;->client:Lio/github/ybshayu/ns/binder/SettingsClient;

    if-nez v0, :cond_0

    return-void

    .line 67
    :cond_0
    :try_start_0
    invoke-virtual {v0}, Lio/github/ybshayu/ns/binder/SettingsClient;->getDayNightIndex()I

    move-result v0

    .line 68
    if-ltz v0, :cond_1

    const-string v1, "poll"

    invoke-direct {p0, v0, v1}, Lio/github/ybshayu/ns/data/SettingsProvider;->apply(ILjava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 70
    :cond_1
    goto :goto_0

    .line 69
    :catchall_0
    move-exception v0

    .line 71
    :goto_0
    return-void
.end method


# virtual methods
.method public isBound()Z
    .locals 1

    .line 93
    iget-object v0, p0, Lio/github/ybshayu/ns/data/SettingsProvider;->client:Lio/github/ybshayu/ns/binder/SettingsClient;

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

    .line 39
    iget-object v0, p0, Lio/github/ybshayu/ns/data/SettingsProvider;->main:Landroid/os/Handler;

    new-instance v1, Lio/github/ybshayu/ns/data/SettingsProvider$2;

    invoke-direct {v1, p0}, Lio/github/ybshayu/ns/data/SettingsProvider$2;-><init>(Lio/github/ybshayu/ns/data/SettingsProvider;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 62
    return-void
.end method

.method public stop()V
    .locals 2

    .line 97
    iget-object v0, p0, Lio/github/ybshayu/ns/data/SettingsProvider;->main:Landroid/os/Handler;

    iget-object v1, p0, Lio/github/ybshayu/ns/data/SettingsProvider;->poll:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 98
    iget-object v0, p0, Lio/github/ybshayu/ns/data/SettingsProvider;->client:Lio/github/ybshayu/ns/binder/SettingsClient;

    if-eqz v0, :cond_0

    iget-boolean v1, p0, Lio/github/ybshayu/ns/data/SettingsProvider;->registered:Z

    if-eqz v1, :cond_0

    .line 100
    :try_start_0
    invoke-virtual {v0}, Lio/github/ybshayu/ns/binder/SettingsClient;->unregister()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 102
    goto :goto_0

    .line 101
    :catchall_0
    move-exception v0

    .line 104
    :cond_0
    :goto_0
    const/4 v0, 0x0

    iput-object v0, p0, Lio/github/ybshayu/ns/data/SettingsProvider;->client:Lio/github/ybshayu/ns/binder/SettingsClient;

    .line 105
    const/4 v0, 0x0

    iput-boolean v0, p0, Lio/github/ybshayu/ns/data/SettingsProvider;->registered:Z

    .line 106
    return-void
.end method
