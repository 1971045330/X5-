.class public final Lio/github/ybshayu/ns/data/AppRepo;
.super Ljava/lang/Object;
.source "AppRepo.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lio/github/ybshayu/ns/data/AppRepo$Listener;,
        Lio/github/ybshayu/ns/data/AppRepo$Entry;
    }
.end annotation


# static fields
.field private static final ICON_CACHE:Landroid/util/LruCache;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/LruCache<",
            "Ljava/lang/String;",
            "Landroid/graphics/drawable/Drawable;",
            ">;"
        }
    .end annotation
.end field

.field private static final ICON_CACHE_MAX:I = 0xc8


# instance fields
.field private final apps:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lio/github/ybshayu/ns/data/AppRepo$Entry;",
            ">;"
        }
    .end annotation
.end field

.field private final ctx:Landroid/content/Context;

.field private final iconNotify:Ljava/lang/Runnable;

.field private iconNotifyPending:Z

.field private final iconPool:Ljava/util/concurrent/ExecutorService;

.field private final iconRequested:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private final listeners:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lio/github/ybshayu/ns/data/AppRepo$Listener;",
            ">;"
        }
    .end annotation
.end field

.field private final main:Landroid/os/Handler;

.field private pkgWatcher:Landroid/content/BroadcastReceiver;

.field private started:Z


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 67
    new-instance v0, Landroid/util/LruCache;

    const/16 v1, 0xc8

    invoke-direct {v0, v1}, Landroid/util/LruCache;-><init>(I)V

    sput-object v0, Lio/github/ybshayu/ns/data/AppRepo;->ICON_CACHE:Landroid/util/LruCache;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 2

    .line 92
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 71
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lio/github/ybshayu/ns/data/AppRepo;->main:Landroid/os/Handler;

    .line 72
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lio/github/ybshayu/ns/data/AppRepo;->apps:Ljava/util/List;

    .line 73
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lio/github/ybshayu/ns/data/AppRepo;->listeners:Ljava/util/List;

    .line 74
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    invoke-static {v0}, Ljava/util/Collections;->synchronizedSet(Ljava/util/Set;)Ljava/util/Set;

    move-result-object v0

    iput-object v0, p0, Lio/github/ybshayu/ns/data/AppRepo;->iconRequested:Ljava/util/Set;

    .line 75
    new-instance v0, Lio/github/ybshayu/ns/data/AppRepo$1;

    invoke-direct {v0, p0}, Lio/github/ybshayu/ns/data/AppRepo$1;-><init>(Lio/github/ybshayu/ns/data/AppRepo;)V

    invoke-static {v0}, Ljava/util/concurrent/Executors;->newSingleThreadExecutor(Ljava/util/concurrent/ThreadFactory;)Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    iput-object v0, p0, Lio/github/ybshayu/ns/data/AppRepo;->iconPool:Ljava/util/concurrent/ExecutorService;

    .line 83
    new-instance v0, Lio/github/ybshayu/ns/data/AppRepo$2;

    invoke-direct {v0, p0}, Lio/github/ybshayu/ns/data/AppRepo$2;-><init>(Lio/github/ybshayu/ns/data/AppRepo;)V

    iput-object v0, p0, Lio/github/ybshayu/ns/data/AppRepo;->iconNotify:Ljava/lang/Runnable;

    .line 93
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    iput-object p1, p0, Lio/github/ybshayu/ns/data/AppRepo;->ctx:Landroid/content/Context;

    .line 94
    return-void
.end method

.method static synthetic access$002(Lio/github/ybshayu/ns/data/AppRepo;Z)Z
    .locals 0

    .line 33
    iput-boolean p1, p0, Lio/github/ybshayu/ns/data/AppRepo;->iconNotifyPending:Z

    return p1
.end method

.method static synthetic access$100(Lio/github/ybshayu/ns/data/AppRepo;)V
    .locals 0

    .line 33
    invoke-direct {p0}, Lio/github/ybshayu/ns/data/AppRepo;->notifyChanged()V

    return-void
.end method

.method static synthetic access$200(Lio/github/ybshayu/ns/data/AppRepo;)Landroid/os/Handler;
    .locals 0

    .line 33
    iget-object p0, p0, Lio/github/ybshayu/ns/data/AppRepo;->main:Landroid/os/Handler;

    return-object p0
.end method

.method static synthetic access$300(Lio/github/ybshayu/ns/data/AppRepo;)Landroid/content/Context;
    .locals 0

    .line 33
    iget-object p0, p0, Lio/github/ybshayu/ns/data/AppRepo;->ctx:Landroid/content/Context;

    return-object p0
.end method

.method static synthetic access$400()Landroid/util/LruCache;
    .locals 1

    .line 33
    sget-object v0, Lio/github/ybshayu/ns/data/AppRepo;->ICON_CACHE:Landroid/util/LruCache;

    return-object v0
.end method

.method static synthetic access$500(Lio/github/ybshayu/ns/data/AppRepo;)Ljava/util/Set;
    .locals 0

    .line 33
    iget-object p0, p0, Lio/github/ybshayu/ns/data/AppRepo;->iconRequested:Ljava/util/Set;

    return-object p0
.end method

.method static synthetic access$600(Lio/github/ybshayu/ns/data/AppRepo;)V
    .locals 0

    .line 33
    invoke-direct {p0}, Lio/github/ybshayu/ns/data/AppRepo;->scheduleIconNotify()V

    return-void
.end method

.method public static isGone(Landroid/content/Context;Ljava/lang/String;)Z
    .locals 1

    .line 317
    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p0

    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 318
    return v0

    .line 319
    :catchall_0
    move-exception p0

    .line 320
    const/4 p0, 0x1

    return p0
.end method

.method public static launch(Landroid/content/Context;Ljava/lang/String;)Z
    .locals 2

    .line 334
    const/4 v0, 0x0

    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v1

    invoke-virtual {v1, p1}, Landroid/content/pm/PackageManager;->getLaunchIntentForPackage(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object p1

    .line 335
    if-nez p1, :cond_0

    return v0

    .line 336
    :cond_0
    const/high16 v1, 0x10200000

    invoke-virtual {p1, v1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 338
    invoke-virtual {p0, p1}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 339
    const/4 p0, 0x1

    return p0

    .line 340
    :catchall_0
    move-exception p0

    .line 341
    return v0
.end method

.method private notifyChanged()V
    .locals 2

    .line 148
    new-instance v0, Ljava/util/ArrayList;

    iget-object v1, p0, Lio/github/ybshayu/ns/data/AppRepo;->listeners:Ljava/util/List;

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lio/github/ybshayu/ns/data/AppRepo$Listener;

    .line 150
    :try_start_0
    invoke-interface {v1}, Lio/github/ybshayu/ns/data/AppRepo$Listener;->onAppsChanged()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 152
    goto :goto_1

    .line 151
    :catchall_0
    move-exception v1

    .line 153
    :goto_1
    goto :goto_0

    .line 154
    :cond_0
    return-void
.end method

.method public static onRemovable(Ljava/lang/String;)Z
    .locals 2

    .line 347
    const/4 v0, 0x0

    if-nez p0, :cond_0

    return v0

    .line 348
    :cond_0
    const-string v1, "/sdcard/"

    invoke-virtual {p0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_2

    const-string v1, "/storage/emulated/"

    invoke-virtual {p0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_1

    goto :goto_0

    .line 349
    :cond_1
    new-instance v0, Ljava/io/File;

    invoke-direct {v0, p0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 350
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result p0

    return p0

    .line 348
    :cond_2
    :goto_0
    return v0
.end method

.method public static openSystemUninstaller(Landroid/content/Context;Ljava/lang/String;)V
    .locals 3

    .line 326
    new-instance v0, Landroid/content/Intent;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "package:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p1

    const-string v1, "android.intent.action.DELETE"

    invoke-direct {v0, v1, p1}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    .line 327
    const/high16 p1, 0x10000000

    invoke-virtual {v0, p1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 328
    invoke-virtual {p0, v0}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    .line 329
    return-void
.end method

.method private requestIcon(Ljava/lang/String;)V
    .locals 2

    .line 222
    iget-object v0, p0, Lio/github/ybshayu/ns/data/AppRepo;->iconRequested:Ljava/util/Set;

    invoke-interface {v0, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 223
    :cond_0
    iget-object v0, p0, Lio/github/ybshayu/ns/data/AppRepo;->iconPool:Ljava/util/concurrent/ExecutorService;

    new-instance v1, Lio/github/ybshayu/ns/data/AppRepo$5;

    invoke-direct {v1, p0, p1}, Lio/github/ybshayu/ns/data/AppRepo$5;-><init>(Lio/github/ybshayu/ns/data/AppRepo;Ljava/lang/String;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 252
    return-void
.end method

.method private scheduleIconNotify()V
    .locals 4

    .line 255
    iget-boolean v0, p0, Lio/github/ybshayu/ns/data/AppRepo;->iconNotifyPending:Z

    if-eqz v0, :cond_0

    return-void

    .line 256
    :cond_0
    const/4 v0, 0x1

    iput-boolean v0, p0, Lio/github/ybshayu/ns/data/AppRepo;->iconNotifyPending:Z

    .line 257
    iget-object v0, p0, Lio/github/ybshayu/ns/data/AppRepo;->main:Landroid/os/Handler;

    iget-object v1, p0, Lio/github/ybshayu/ns/data/AppRepo;->iconNotify:Ljava/lang/Runnable;

    const-wide/16 v2, 0xfa

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 258
    return-void
.end method

.method private static sort(Ljava/util/List;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lio/github/ybshayu/ns/data/AppRepo$Entry;",
            ">;)V"
        }
    .end annotation

    .line 195
    new-instance v0, Lio/github/ybshayu/ns/data/AppRepo$4;

    invoke-direct {v0}, Lio/github/ybshayu/ns/data/AppRepo$4;-><init>()V

    invoke-static {p0, v0}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    .line 205
    return-void
.end method

.method public static uninstallSilently(Landroid/content/Context;Ljava/lang/String;)Z
    .locals 9

    .line 267
    nop

    .line 269
    const/4 v0, 0x0

    const/4 v1, 0x0

    :try_start_0
    invoke-static {}, Ljava/lang/Runtime;->getRuntime()Ljava/lang/Runtime;

    move-result-object v2

    const/4 v3, 0x3

    new-array v3, v3, [Ljava/lang/String;

    const-string v4, "su"

    aput-object v4, v3, v1

    const-string v4, "-c"

    const/4 v5, 0x1

    aput-object v4, v3, v5

    const/4 v4, 0x2

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "pm uninstall "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    aput-object v6, v3, v4

    invoke-virtual {v2, v3}, Ljava/lang/Runtime;->exec([Ljava/lang/String;)Ljava/lang/Process;

    move-result-object v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 271
    :try_start_1
    invoke-virtual {v2}, Ljava/lang/Process;->getInputStream()Ljava/io/InputStream;

    move-result-object v3

    .line 272
    const/16 v4, 0x200

    new-array v4, v4, [B

    .line 273
    new-instance v6, Ljava/lang/Thread;

    new-instance v7, Lio/github/ybshayu/ns/data/AppRepo$6;

    invoke-direct {v7, v3, v4}, Lio/github/ybshayu/ns/data/AppRepo$6;-><init>(Ljava/io/InputStream;[B)V

    const-string v3, "pm-drain"

    invoke-direct {v6, v7, v3}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 281
    invoke-virtual {v6, v5}, Ljava/lang/Thread;->setDaemon(Z)V

    .line 282
    invoke-virtual {v6}, Ljava/lang/Thread;->start()V

    .line 284
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v3

    const-wide/16 v6, 0xfa0

    add-long/2addr v3, v6

    .line 285
    nop

    .line 286
    :goto_0
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v6
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    cmp-long v8, v6, v3

    if-gez v8, :cond_0

    .line 288
    :try_start_2
    invoke-virtual {v2}, Ljava/lang/Process;->exitValue()I

    move-result v6

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0
    :try_end_2
    .catch Ljava/lang/IllegalThreadStateException; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 289
    goto :goto_1

    .line 290
    :catch_0
    move-exception v6

    .line 292
    const-wide/16 v6, 0x64

    :try_start_3
    invoke-static {v6, v7}, Ljava/lang/Thread;->sleep(J)V
    :try_end_3
    .catch Ljava/lang/InterruptedException; {:try_start_3 .. :try_end_3} :catch_1
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 295
    nop

    .line 296
    goto :goto_0

    .line 293
    :catch_1
    move-exception v3

    .line 298
    :cond_0
    :goto_1
    if-nez v0, :cond_1

    .line 299
    :try_start_4
    invoke-virtual {v2}, Ljava/lang/Process;->destroy()V

    .line 300
    return v1

    .line 302
    :cond_1
    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    if-nez v0, :cond_2

    invoke-static {p0, p1}, Lio/github/ybshayu/ns/data/AppRepo;->isGone(Landroid/content/Context;Ljava/lang/String;)Z

    move-result p0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    if-eqz p0, :cond_2

    const/4 v1, 0x1

    :cond_2
    return v1

    .line 303
    :catchall_0
    move-exception p0

    move-object v0, v2

    goto :goto_2

    :catchall_1
    move-exception p0

    .line 304
    :goto_2
    if-eqz v0, :cond_3

    .line 306
    :try_start_5
    invoke-virtual {v0}, Ljava/lang/Process;->destroy()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_2

    .line 308
    goto :goto_3

    .line 307
    :catchall_2
    move-exception p0

    .line 310
    :cond_3
    :goto_3
    return v1
.end method


# virtual methods
.method public addListener(Lio/github/ybshayu/ns/data/AppRepo$Listener;)V
    .locals 1

    .line 140
    if-eqz p1, :cond_0

    iget-object v0, p0, Lio/github/ybshayu/ns/data/AppRepo;->listeners:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lio/github/ybshayu/ns/data/AppRepo;->listeners:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 141
    :cond_0
    return-void
.end method

.method public apps()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lio/github/ybshayu/ns/data/AppRepo$Entry;",
            ">;"
        }
    .end annotation

    .line 159
    iget-object v0, p0, Lio/github/ybshayu/ns/data/AppRepo;->apps:Ljava/util/List;

    return-object v0
.end method

.method public iconOf(Lio/github/ybshayu/ns/data/AppRepo$Entry;)Landroid/graphics/drawable/Drawable;
    .locals 3

    .line 214
    const/4 v0, 0x0

    if-eqz p1, :cond_2

    iget-object v1, p1, Lio/github/ybshayu/ns/data/AppRepo$Entry;->pkg:Ljava/lang/String;

    if-nez v1, :cond_0

    goto :goto_0

    .line 215
    :cond_0
    sget-object v1, Lio/github/ybshayu/ns/data/AppRepo;->ICON_CACHE:Landroid/util/LruCache;

    iget-object v2, p1, Lio/github/ybshayu/ns/data/AppRepo$Entry;->pkg:Ljava/lang/String;

    invoke-virtual {v1, v2}, Landroid/util/LruCache;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/graphics/drawable/Drawable;

    .line 216
    if-eqz v1, :cond_1

    return-object v1

    .line 217
    :cond_1
    iget-object p1, p1, Lio/github/ybshayu/ns/data/AppRepo$Entry;->pkg:Ljava/lang/String;

    invoke-direct {p0, p1}, Lio/github/ybshayu/ns/data/AppRepo;->requestIcon(Ljava/lang/String;)V

    .line 218
    return-object v0

    .line 214
    :cond_2
    :goto_0
    return-object v0
.end method

.method public reload()V
    .locals 9

    .line 164
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 166
    :try_start_0
    new-instance v1, Landroid/content/Intent;

    const-string v2, "android.intent.action.MAIN"

    const/4 v3, 0x0

    invoke-direct {v1, v2, v3}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    .line 167
    const-string v2, "android.intent.category.LAUNCHER"

    invoke-virtual {v1, v2}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    .line 168
    iget-object v2, p0, Lio/github/ybshayu/ns/data/AppRepo;->ctx:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v2

    .line 169
    const/4 v4, 0x0

    invoke-virtual {v2, v1, v4}, Landroid/content/pm/PackageManager;->queryIntentActivities(Landroid/content/Intent;I)Ljava/util/List;

    move-result-object v1

    .line 170
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_5

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/content/pm/ResolveInfo;

    .line 171
    iget-object v5, v4, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;

    iget-object v5, v5, Landroid/content/pm/ActivityInfo;->packageName:Ljava/lang/String;

    .line 172
    if-nez v5, :cond_0

    goto :goto_0

    .line 173
    :cond_0
    iget-object v6, p0, Lio/github/ybshayu/ns/data/AppRepo;->ctx:Landroid/content/Context;

    invoke-virtual {v6}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_1

    goto :goto_0

    .line 174
    :cond_1
    invoke-virtual {v4, v2}, Landroid/content/pm/ResolveInfo;->loadLabel(Landroid/content/pm/PackageManager;)Ljava/lang/CharSequence;

    move-result-object v4

    invoke-static {v4}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    .line 175
    invoke-static {v5}, Lio/github/ybshayu/ns/data/Apps;->byPkg(Ljava/lang/String;)Lio/github/ybshayu/ns/data/Apps$App;

    move-result-object v6

    .line 176
    new-instance v7, Lio/github/ybshayu/ns/data/AppRepo$Entry;

    .line 177
    if-eqz v6, :cond_2

    iget-object v8, v6, Lio/github/ybshayu/ns/data/Apps$App;->name:Ljava/lang/String;

    invoke-virtual {v8}, Ljava/lang/String;->length()I

    move-result v8

    if-lez v8, :cond_2

    iget-object v4, v6, Lio/github/ybshayu/ns/data/Apps$App;->name:Ljava/lang/String;

    .line 179
    :cond_2
    if-eqz v6, :cond_3

    iget-object v8, v6, Lio/github/ybshayu/ns/data/Apps$App;->desc:Ljava/lang/String;

    goto :goto_1

    :cond_3
    const-string v8, ""

    .line 180
    :goto_1
    if-eqz v6, :cond_4

    iget-object v6, v6, Lio/github/ybshayu/ns/data/Apps$App;->icon:Ljava/lang/String;

    goto :goto_2

    :cond_4
    move-object v6, v3

    :goto_2
    invoke-direct {v7, v4, v5, v8, v6}, Lio/github/ybshayu/ns/data/AppRepo$Entry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 181
    invoke-interface {v0, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 182
    goto :goto_0

    .line 184
    :cond_5
    goto :goto_3

    .line 183
    :catchall_0
    move-exception v1

    .line 186
    :goto_3
    invoke-static {v0}, Lio/github/ybshayu/ns/data/AppRepo;->sort(Ljava/util/List;)V

    .line 187
    iget-object v1, p0, Lio/github/ybshayu/ns/data/AppRepo;->apps:Ljava/util/List;

    monitor-enter v1

    .line 188
    :try_start_1
    iget-object v2, p0, Lio/github/ybshayu/ns/data/AppRepo;->apps:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->clear()V

    .line 189
    iget-object v2, p0, Lio/github/ybshayu/ns/data/AppRepo;->apps:Ljava/util/List;

    invoke-interface {v2, v0}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 190
    monitor-exit v1

    .line 191
    return-void

    .line 190
    :catchall_1
    move-exception v0

    monitor-exit v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_5

    :goto_4
    throw v0

    :goto_5
    goto :goto_4
.end method

.method public removeListener(Lio/github/ybshayu/ns/data/AppRepo$Listener;)V
    .locals 1

    .line 144
    iget-object v0, p0, Lio/github/ybshayu/ns/data/AppRepo;->listeners:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    .line 145
    return-void
.end method

.method public start()V
    .locals 3

    .line 99
    iget-boolean v0, p0, Lio/github/ybshayu/ns/data/AppRepo;->started:Z

    if-eqz v0, :cond_0

    return-void

    .line 100
    :cond_0
    const/4 v0, 0x1

    iput-boolean v0, p0, Lio/github/ybshayu/ns/data/AppRepo;->started:Z

    .line 101
    new-instance v0, Lio/github/ybshayu/ns/data/AppRepo$3;

    invoke-direct {v0, p0}, Lio/github/ybshayu/ns/data/AppRepo$3;-><init>(Lio/github/ybshayu/ns/data/AppRepo;)V

    iput-object v0, p0, Lio/github/ybshayu/ns/data/AppRepo;->pkgWatcher:Landroid/content/BroadcastReceiver;

    .line 117
    new-instance v0, Landroid/content/IntentFilter;

    invoke-direct {v0}, Landroid/content/IntentFilter;-><init>()V

    .line 118
    const-string v1, "android.intent.action.PACKAGE_ADDED"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 119
    const-string v1, "android.intent.action.PACKAGE_REPLACED"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 120
    const-string v1, "android.intent.action.PACKAGE_REMOVED"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 121
    const-string v1, "package"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addDataScheme(Ljava/lang/String;)V

    .line 123
    :try_start_0
    iget-object v1, p0, Lio/github/ybshayu/ns/data/AppRepo;->ctx:Landroid/content/Context;

    iget-object v2, p0, Lio/github/ybshayu/ns/data/AppRepo;->pkgWatcher:Landroid/content/BroadcastReceiver;

    invoke-virtual {v1, v2, v0}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 125
    goto :goto_0

    .line 124
    :catchall_0
    move-exception v0

    .line 126
    :goto_0
    invoke-virtual {p0}, Lio/github/ybshayu/ns/data/AppRepo;->reload()V

    .line 127
    return-void
.end method

.method public stop()V
    .locals 2

    .line 130
    iget-boolean v0, p0, Lio/github/ybshayu/ns/data/AppRepo;->started:Z

    if-nez v0, :cond_0

    return-void

    .line 131
    :cond_0
    const/4 v0, 0x0

    iput-boolean v0, p0, Lio/github/ybshayu/ns/data/AppRepo;->started:Z

    .line 133
    :try_start_0
    iget-object v0, p0, Lio/github/ybshayu/ns/data/AppRepo;->pkgWatcher:Landroid/content/BroadcastReceiver;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lio/github/ybshayu/ns/data/AppRepo;->ctx:Landroid/content/Context;

    iget-object v1, p0, Lio/github/ybshayu/ns/data/AppRepo;->pkgWatcher:Landroid/content/BroadcastReceiver;

    invoke-virtual {v0, v1}, Landroid/content/Context;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 135
    :cond_1
    goto :goto_0

    .line 134
    :catchall_0
    move-exception v0

    .line 136
    :goto_0
    const/4 v0, 0x0

    iput-object v0, p0, Lio/github/ybshayu/ns/data/AppRepo;->pkgWatcher:Landroid/content/BroadcastReceiver;

    .line 137
    return-void
.end method
