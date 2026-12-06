.class public final Lio/github/ybshayu/ns/ThemeState;
.super Ljava/lang/Object;
.source "ThemeState.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lio/github/ybshayu/ns/ThemeState$Listener;
    }
.end annotation


# static fields
.field private static final LISTENERS:Ljava/util/concurrent/CopyOnWriteArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/CopyOnWriteArrayList<",
            "Lio/github/ybshayu/ns/ThemeState$Listener;",
            ">;"
        }
    .end annotation
.end field

.field private static final MAIN:Landroid/os/Handler;

.field private static sNight:Z


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 20
    const/4 v0, 0x0

    sput-boolean v0, Lio/github/ybshayu/ns/ThemeState;->sNight:Z

    .line 21
    new-instance v0, Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-direct {v0}, Ljava/util/concurrent/CopyOnWriteArrayList;-><init>()V

    sput-object v0, Lio/github/ybshayu/ns/ThemeState;->LISTENERS:Ljava/util/concurrent/CopyOnWriteArrayList;

    .line 31
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v0, Lio/github/ybshayu/ns/ThemeState;->MAIN:Landroid/os/Handler;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 33
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 34
    return-void
.end method

.method static synthetic access$000(Z)V
    .locals 0

    .line 14
    invoke-static {p0}, Lio/github/ybshayu/ns/ThemeState;->dispatch(Z)V

    return-void
.end method

.method public static addListener(Lio/github/ybshayu/ns/ThemeState$Listener;)V
    .locals 1

    .line 76
    if-eqz p0, :cond_0

    sget-object v0, Lio/github/ybshayu/ns/ThemeState;->LISTENERS:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {v0, p0}, Ljava/util/concurrent/CopyOnWriteArrayList;->addIfAbsent(Ljava/lang/Object;)Z

    .line 77
    :cond_0
    return-void
.end method

.method private static dispatch(Z)V
    .locals 4

    .line 64
    sget-object v0, Lio/github/ybshayu/ns/ThemeState;->LISTENERS:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {v0}, Ljava/util/concurrent/CopyOnWriteArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lio/github/ybshayu/ns/ThemeState$Listener;

    .line 66
    :try_start_0
    invoke-interface {v1, p0}, Lio/github/ybshayu/ns/ThemeState$Listener;->onThemeChanged(Z)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 71
    goto :goto_1

    .line 67
    :catchall_0
    move-exception v1

    .line 70
    const-string v2, "ThemeState"

    const-string v3, "onThemeChanged failed"

    invoke-static {v2, v3, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 72
    :goto_1
    goto :goto_0

    .line 73
    :cond_0
    return-void
.end method

.method public static isNight()Z
    .locals 1

    .line 37
    sget-boolean v0, Lio/github/ybshayu/ns/ThemeState;->sNight:Z

    return v0
.end method

.method public static removeListener(Lio/github/ybshayu/ns/ThemeState$Listener;)V
    .locals 1

    .line 80
    if-eqz p0, :cond_0

    sget-object v0, Lio/github/ybshayu/ns/ThemeState;->LISTENERS:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {v0, p0}, Ljava/util/concurrent/CopyOnWriteArrayList;->remove(Ljava/lang/Object;)Z

    .line 81
    :cond_0
    return-void
.end method

.method public static setNight(Z)V
    .locals 2

    .line 47
    const-class v0, Lio/github/ybshayu/ns/ThemeState;

    monitor-enter v0

    .line 48
    :try_start_0
    sget-boolean v1, Lio/github/ybshayu/ns/ThemeState;->sNight:Z

    if-ne v1, p0, :cond_0

    monitor-exit v0

    return-void

    .line 49
    :cond_0
    sput-boolean p0, Lio/github/ybshayu/ns/ThemeState;->sNight:Z

    .line 50
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 51
    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    if-ne v0, v1, :cond_1

    .line 52
    invoke-static {p0}, Lio/github/ybshayu/ns/ThemeState;->dispatch(Z)V

    goto :goto_0

    .line 54
    :cond_1
    sget-object v0, Lio/github/ybshayu/ns/ThemeState;->MAIN:Landroid/os/Handler;

    new-instance v1, Lio/github/ybshayu/ns/ThemeState$1;

    invoke-direct {v1, p0}, Lio/github/ybshayu/ns/ThemeState$1;-><init>(Z)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 61
    :goto_0
    return-void

    .line 50
    :catchall_0
    move-exception p0

    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p0
.end method

.method public static toggleNight()V
    .locals 1

    .line 43
    sget-boolean v0, Lio/github/ybshayu/ns/ThemeState;->sNight:Z

    xor-int/lit8 v0, v0, 0x1

    invoke-static {v0}, Lio/github/ybshayu/ns/ThemeState;->setNight(Z)V

    .line 44
    return-void
.end method
