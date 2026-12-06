.class public final Lio/github/ybshayu/ns/diag/FlightLog;
.super Ljava/lang/Object;
.source "FlightLog.java"


# static fields
.field private static final AUTO_FLUSH_MS:J = 0x1388L

.field private static final DIR:Ljava/lang/String; = "nisalog"

.field private static final PENDING_MAX:I = 0xbb8

.field private static final TAG:Ljava/lang/String; = "FlightLog"

.field private static final USB_POLL_MS:J = 0x2710L

.field private static sInstance:Lio/github/ybshayu/ns/diag/FlightLog;


# instance fields
.field private volatile closing:Z

.field private final ctx:Landroid/content/Context;

.field private final day:Ljava/text/SimpleDateFormat;

.field private final io:Ljava/util/concurrent/ExecutorService;

.field private lastFlush:J

.field private lastUsbBackup:J

.field private lastUsbFailAt:J

.field private lastUsbPath:Ljava/lang/String;

.field private lastWatchdogLogAt:J

.field private final lock:Ljava/lang/Object;

.field private volatile logEnabled:Z

.field private volatile mainBeatAt:J

.field private markCount:I

.field private volatile mirrorEnabled:Z

.field private final pending:Ljava/util/Deque;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Deque<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private reportedFail:Z

.field private startedAt:J

.field private final ts:Ljava/text/SimpleDateFormat;


# direct methods
.method private constructor <init>(Landroid/content/Context;)V
    .locals 2

    .line 63
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 40
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    iput-wide v0, p0, Lio/github/ybshayu/ns/diag/FlightLog;->mainBeatAt:J

    .line 45
    new-instance v0, Ljava/text/SimpleDateFormat;

    const-string v1, "MM-dd HH:mm:ss.SSS"

    invoke-direct {v0, v1}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lio/github/ybshayu/ns/diag/FlightLog;->ts:Ljava/text/SimpleDateFormat;

    .line 46
    new-instance v0, Ljava/text/SimpleDateFormat;

    const-string v1, "yyyyMMdd"

    invoke-direct {v0, v1}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lio/github/ybshayu/ns/diag/FlightLog;->day:Ljava/text/SimpleDateFormat;

    .line 47
    new-instance v0, Ljava/util/ArrayDeque;

    const/16 v1, 0xbb8

    invoke-direct {v0, v1}, Ljava/util/ArrayDeque;-><init>(I)V

    iput-object v0, p0, Lio/github/ybshayu/ns/diag/FlightLog;->pending:Ljava/util/Deque;

    .line 48
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lio/github/ybshayu/ns/diag/FlightLog;->lock:Ljava/lang/Object;

    .line 53
    nop

    .line 54
    invoke-static {}, Ljava/util/concurrent/Executors;->newSingleThreadExecutor()Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    iput-object v0, p0, Lio/github/ybshayu/ns/diag/FlightLog;->io:Ljava/util/concurrent/ExecutorService;

    .line 91
    const/4 v0, 0x0

    iput-boolean v0, p0, Lio/github/ybshayu/ns/diag/FlightLog;->logEnabled:Z

    .line 92
    iput-boolean v0, p0, Lio/github/ybshayu/ns/diag/FlightLog;->mirrorEnabled:Z

    .line 64
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    iput-object p1, p0, Lio/github/ybshayu/ns/diag/FlightLog;->ctx:Landroid/content/Context;

    .line 65
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    iput-wide v0, p0, Lio/github/ybshayu/ns/diag/FlightLog;->startedAt:J

    .line 69
    invoke-direct {p0}, Lio/github/ybshayu/ns/diag/FlightLog;->startAutoFlush()V

    .line 70
    invoke-direct {p0}, Lio/github/ybshayu/ns/diag/FlightLog;->cleanupOldLogs()V

    .line 71
    return-void
.end method

.method static synthetic access$000(Ljava/io/File;)V
    .locals 0

    .line 27
    invoke-static {p0}, Lio/github/ybshayu/ns/diag/FlightLog;->deleteOldLogs(Ljava/io/File;)V

    return-void
.end method

.method static synthetic access$100(Ljava/io/File;)V
    .locals 0

    .line 27
    invoke-static {p0}, Lio/github/ybshayu/ns/diag/FlightLog;->deleteAllLogs(Ljava/io/File;)V

    return-void
.end method

.method static synthetic access$200(Lio/github/ybshayu/ns/diag/FlightLog;)Landroid/content/Context;
    .locals 0

    .line 27
    iget-object p0, p0, Lio/github/ybshayu/ns/diag/FlightLog;->ctx:Landroid/content/Context;

    return-object p0
.end method

.method static synthetic access$300(Lio/github/ybshayu/ns/diag/FlightLog;Z)V
    .locals 0

    .line 27
    invoke-direct {p0, p1}, Lio/github/ybshayu/ns/diag/FlightLog;->pollUsb(Z)V

    return-void
.end method

.method static synthetic access$400(Lio/github/ybshayu/ns/diag/FlightLog;)J
    .locals 2

    .line 27
    iget-wide v0, p0, Lio/github/ybshayu/ns/diag/FlightLog;->mainBeatAt:J

    return-wide v0
.end method

.method static synthetic access$402(Lio/github/ybshayu/ns/diag/FlightLog;J)J
    .locals 0

    .line 27
    iput-wide p1, p0, Lio/github/ybshayu/ns/diag/FlightLog;->mainBeatAt:J

    return-wide p1
.end method

.method static synthetic access$500(Lio/github/ybshayu/ns/diag/FlightLog;)J
    .locals 2

    .line 27
    iget-wide v0, p0, Lio/github/ybshayu/ns/diag/FlightLog;->lastWatchdogLogAt:J

    return-wide v0
.end method

.method static synthetic access$502(Lio/github/ybshayu/ns/diag/FlightLog;J)J
    .locals 0

    .line 27
    iput-wide p1, p0, Lio/github/ybshayu/ns/diag/FlightLog;->lastWatchdogLogAt:J

    return-wide p1
.end method

.method static synthetic access$600(Lio/github/ybshayu/ns/diag/FlightLog;)V
    .locals 0

    .line 27
    invoke-direct {p0}, Lio/github/ybshayu/ns/diag/FlightLog;->doFlush()V

    return-void
.end method

.method static synthetic access$700(Lio/github/ybshayu/ns/diag/FlightLog;Z)V
    .locals 0

    .line 27
    invoke-direct {p0, p1}, Lio/github/ybshayu/ns/diag/FlightLog;->doBackupToUsb(Z)V

    return-void
.end method

.method static synthetic access$800(Ljava/io/File;Ljava/io/File;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 27
    invoke-static {p0, p1}, Lio/github/ybshayu/ns/diag/FlightLog;->copyTo(Ljava/io/File;Ljava/io/File;)V

    return-void
.end method

.method static synthetic access$900(Lio/github/ybshayu/ns/diag/FlightLog;)J
    .locals 2

    .line 27
    iget-wide v0, p0, Lio/github/ybshayu/ns/diag/FlightLog;->lastUsbFailAt:J

    return-wide v0
.end method

.method static synthetic access$902(Lio/github/ybshayu/ns/diag/FlightLog;J)J
    .locals 0

    .line 27
    iput-wide p1, p0, Lio/github/ybshayu/ns/diag/FlightLog;->lastUsbFailAt:J

    return-wide p1
.end method

.method private cleanupOldLogs()V
    .locals 1

    .line 76
    new-instance v0, Lio/github/ybshayu/ns/diag/FlightLog$1;

    invoke-direct {v0, p0}, Lio/github/ybshayu/ns/diag/FlightLog$1;-><init>(Lio/github/ybshayu/ns/diag/FlightLog;)V

    invoke-direct {p0, v0}, Lio/github/ybshayu/ns/diag/FlightLog;->submit(Ljava/lang/Runnable;)V

    .line 82
    return-void
.end method

.method private static copyTo(Ljava/io/File;Ljava/io/File;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 530
    new-instance v0, Ljava/io/FileInputStream;

    invoke-direct {v0, p0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    .line 531
    new-instance p0, Ljava/io/FileOutputStream;

    invoke-direct {p0, p1}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    .line 532
    const/16 p1, 0x2000

    new-array p1, p1, [B

    .line 534
    :goto_0
    invoke-virtual {v0, p1}, Ljava/io/FileInputStream;->read([B)I

    move-result v1

    if-lez v1, :cond_0

    const/4 v2, 0x0

    invoke-virtual {p0, p1, v2, v1}, Ljava/io/FileOutputStream;->write([BII)V

    goto :goto_0

    .line 535
    :cond_0
    invoke-virtual {p0}, Ljava/io/FileOutputStream;->flush()V

    .line 536
    invoke-virtual {p0}, Ljava/io/FileOutputStream;->close()V

    .line 537
    invoke-virtual {v0}, Ljava/io/FileInputStream;->close()V

    .line 538
    return-void
.end method

.method private static deleteAllLogs(Ljava/io/File;)V
    .locals 6

    .line 129
    if-nez p0, :cond_0

    const/4 p0, 0x0

    goto :goto_0

    :cond_0
    :try_start_0
    invoke-virtual {p0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object p0

    .line 130
    :goto_0
    if-nez p0, :cond_1

    return-void

    .line 131
    :cond_1
    array-length v0, p0

    const/4 v1, 0x0

    :goto_1
    if-ge v1, v0, :cond_3

    aget-object v2, p0, v1

    .line 132
    invoke-virtual {v2}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v3

    .line 133
    const-string v4, "log-"

    invoke-virtual {v3, v4}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_2

    const-string v4, ".txt"

    invoke-virtual {v3, v4}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_2

    invoke-virtual {v2}, Ljava/io/File;->delete()Z

    move-result v2

    if-eqz v2, :cond_2

    .line 134
    const-string v2, "FlightLog"

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "cleaned log "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 131
    :cond_2
    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    .line 138
    :cond_3
    goto :goto_2

    .line 137
    :catchall_0
    move-exception p0

    .line 139
    :goto_2
    return-void
.end method

.method private static deleteOldLogs(Ljava/io/File;)V
    .locals 11

    .line 143
    if-nez p0, :cond_0

    const/4 p0, 0x0

    goto :goto_0

    :cond_0
    :try_start_0
    invoke-virtual {p0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object p0

    .line 144
    :goto_0
    if-nez p0, :cond_1

    return-void

    .line 145
    :cond_1
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    const-wide/32 v2, 0x48190800

    sub-long/2addr v0, v2

    .line 146
    new-instance v2, Ljava/text/SimpleDateFormat;

    const-string v3, "yyyyMMdd"

    invoke-direct {v2, v3}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;)V

    .line 147
    array-length v3, p0

    const/4 v4, 0x0

    const/4 v5, 0x0

    :goto_1
    if-ge v5, v3, :cond_5

    aget-object v6, p0, v5

    .line 148
    invoke-virtual {v6}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v7

    .line 149
    const-string v8, "log-"

    invoke-virtual {v7, v8}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v8

    if-eqz v8, :cond_4

    const-string v8, ".txt"

    invoke-virtual {v7, v8}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v8
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    if-nez v8, :cond_2

    goto :goto_2

    .line 151
    :cond_2
    :try_start_1
    invoke-virtual {v2, v4}, Ljava/text/SimpleDateFormat;->setLenient(Z)V

    .line 152
    invoke-virtual {v7}, Ljava/lang/String;->length()I

    move-result v8

    const/4 v9, 0x4

    sub-int/2addr v8, v9

    invoke-virtual {v7, v9, v8}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v2, v8}, Ljava/text/SimpleDateFormat;->parse(Ljava/lang/String;)Ljava/util/Date;

    move-result-object v8

    .line 153
    invoke-virtual {v8}, Ljava/util/Date;->getTime()J

    move-result-wide v8

    cmp-long v10, v8, v0

    if-gez v10, :cond_3

    invoke-virtual {v6}, Ljava/io/File;->delete()Z

    move-result v6

    if-eqz v6, :cond_3

    .line 154
    const-string v6, "FlightLog"

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "deleted old log "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v6, v7}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 157
    :cond_3
    goto :goto_2

    .line 156
    :catchall_0
    move-exception v6

    .line 147
    :cond_4
    :goto_2
    add-int/lit8 v5, v5, 0x1

    goto :goto_1

    .line 160
    :cond_5
    goto :goto_3

    .line 159
    :catchall_1
    move-exception p0

    .line 161
    :goto_3
    return-void
.end method

.method private doBackupToUsb(Z)V
    .locals 8

    .line 447
    const-string v0, "USB"

    iget-boolean v1, p0, Lio/github/ybshayu/ns/diag/FlightLog;->mirrorEnabled:Z

    if-nez v1, :cond_0

    return-void

    .line 448
    :cond_0
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v1

    .line 449
    if-nez p1, :cond_1

    iget-wide v3, p0, Lio/github/ybshayu/ns/diag/FlightLog;->lastUsbBackup:J

    sub-long v3, v1, v3

    const-wide/16 v5, 0x2710

    cmp-long p1, v3, v5

    if-gez p1, :cond_1

    return-void

    .line 450
    :cond_1
    iput-wide v1, p0, Lio/github/ybshayu/ns/diag/FlightLog;->lastUsbBackup:J

    .line 451
    invoke-direct {p0}, Lio/github/ybshayu/ns/diag/FlightLog;->resolveFile()Ljava/io/File;

    move-result-object p1

    .line 452
    if-eqz p1, :cond_7

    invoke-virtual {p1}, Ljava/io/File;->exists()Z

    move-result v1

    if-nez v1, :cond_2

    goto/16 :goto_1

    .line 454
    :cond_2
    :try_start_0
    invoke-static {}, Lio/github/ybshayu/ns/diag/FlightLog;->findUsbDir()Ljava/io/File;

    move-result-object v1

    .line 455
    if-nez v1, :cond_4

    .line 456
    iget-object p1, p0, Lio/github/ybshayu/ns/diag/FlightLog;->lastUsbPath:Ljava/lang/String;

    if-eqz p1, :cond_3

    .line 457
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "U \u76d8\u5df2\u79fb\u9664 (\u539f\u6302\u8f7d "

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lio/github/ybshayu/ns/diag/FlightLog;->lastUsbPath:Ljava/lang/String;

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ")"

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, v0, p1}, Lio/github/ybshayu/ns/diag/FlightLog;->log(Ljava/lang/String;Ljava/lang/String;)V

    .line 458
    const/4 p1, 0x0

    iput-object p1, p0, Lio/github/ybshayu/ns/diag/FlightLog;->lastUsbPath:Ljava/lang/String;

    .line 460
    :cond_3
    return-void

    .line 462
    :cond_4
    invoke-virtual {v1}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v2

    iget-object v3, p0, Lio/github/ybshayu/ns/diag/FlightLog;->lastUsbPath:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_5

    .line 463
    invoke-virtual {v1}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v2

    iput-object v2, p0, Lio/github/ybshayu/ns/diag/FlightLog;->lastUsbPath:Ljava/lang/String;

    .line 464
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "U \u76d8\u6302\u8f7d "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lio/github/ybshayu/ns/diag/FlightLog;->lastUsbPath:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, " \u00b7 \u65e5\u5fd7\u5c06\u955c\u50cf\u5230\u5176 "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "nisalog"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, " \u76ee\u5f55"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v0, v2}, Lio/github/ybshayu/ns/diag/FlightLog;->log(Ljava/lang/String;Ljava/lang/String;)V

    .line 467
    nop

    .line 468
    new-instance v2, Lio/github/ybshayu/ns/diag/FlightLog$7;

    invoke-direct {v2, p0, v1}, Lio/github/ybshayu/ns/diag/FlightLog$7;-><init>(Lio/github/ybshayu/ns/diag/FlightLog;Ljava/io/File;)V

    invoke-direct {p0, v2}, Lio/github/ybshayu/ns/diag/FlightLog;->submit(Ljava/lang/Runnable;)V

    .line 480
    :cond_5
    new-instance v2, Lio/github/ybshayu/ns/diag/FlightLog$8;

    invoke-direct {v2, p0, v1, p1}, Lio/github/ybshayu/ns/diag/FlightLog$8;-><init>(Lio/github/ybshayu/ns/diag/FlightLog;Ljava/io/File;Ljava/io/File;)V

    invoke-direct {p0, v2}, Lio/github/ybshayu/ns/diag/FlightLog;->submit(Ljava/lang/Runnable;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 504
    goto :goto_0

    .line 498
    :catchall_0
    move-exception p1

    .line 499
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v1

    .line 500
    iget-wide v3, p0, Lio/github/ybshayu/ns/diag/FlightLog;->lastUsbFailAt:J

    sub-long v3, v1, v3

    const-wide/32 v5, 0xea60

    cmp-long v7, v3, v5

    if-lez v7, :cond_6

    .line 501
    iput-wide v1, p0, Lio/github/ybshayu/ns/diag/FlightLog;->lastUsbFailAt:J

    .line 502
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u955c\u50cf\u5931\u8d25: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, v0, p1}, Lio/github/ybshayu/ns/diag/FlightLog;->log(Ljava/lang/String;Ljava/lang/String;)V

    .line 505
    :cond_6
    :goto_0
    return-void

    .line 452
    :cond_7
    :goto_1
    return-void
.end method

.method private doFlush()V
    .locals 9

    .line 370
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    iput-wide v0, p0, Lio/github/ybshayu/ns/diag/FlightLog;->lastFlush:J

    .line 372
    iget-object v0, p0, Lio/github/ybshayu/ns/diag/FlightLog;->lock:Ljava/lang/Object;

    monitor-enter v0

    .line 373
    :try_start_0
    iget-object v1, p0, Lio/github/ybshayu/ns/diag/FlightLog;->pending:Ljava/util/Deque;

    invoke-interface {v1}, Ljava/util/Deque;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    monitor-exit v0

    return-void

    .line 374
    :cond_0
    iget-object v1, p0, Lio/github/ybshayu/ns/diag/FlightLog;->pending:Ljava/util/Deque;

    iget-object v2, p0, Lio/github/ybshayu/ns/diag/FlightLog;->pending:Ljava/util/Deque;

    invoke-interface {v2}, Ljava/util/Deque;->size()I

    move-result v2

    new-array v2, v2, [Ljava/lang/String;

    invoke-interface {v1, v2}, Ljava/util/Deque;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [Ljava/lang/String;

    .line 375
    iget-object v2, p0, Lio/github/ybshayu/ns/diag/FlightLog;->pending:Ljava/util/Deque;

    invoke-interface {v2}, Ljava/util/Deque;->clear()V

    .line 376
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_7

    .line 377
    invoke-direct {p0}, Lio/github/ybshayu/ns/diag/FlightLog;->resolveFile()Ljava/io/File;

    move-result-object v0

    .line 378
    const/16 v2, 0xbb8

    const/4 v3, 0x1

    if-nez v0, :cond_3

    .line 379
    iget-object v4, p0, Lio/github/ybshayu/ns/diag/FlightLog;->lock:Ljava/lang/Object;

    monitor-enter v4

    .line 380
    :try_start_1
    array-length v0, v1

    sub-int/2addr v0, v3

    :goto_0
    if-ltz v0, :cond_2

    .line 381
    iget-object v3, p0, Lio/github/ybshayu/ns/diag/FlightLog;->pending:Ljava/util/Deque;

    invoke-interface {v3}, Ljava/util/Deque;->size()I

    move-result v3

    if-lt v3, v2, :cond_1

    goto :goto_1

    .line 382
    :cond_1
    iget-object v3, p0, Lio/github/ybshayu/ns/diag/FlightLog;->pending:Ljava/util/Deque;

    aget-object v5, v1, v0

    invoke-interface {v3, v5}, Ljava/util/Deque;->addFirst(Ljava/lang/Object;)V

    .line 380
    add-int/lit8 v0, v0, -0x1

    goto :goto_0

    .line 384
    :cond_2
    :goto_1
    monitor-exit v4

    .line 385
    return-void

    .line 384
    :catchall_0
    move-exception v0

    monitor-exit v4
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v0

    .line 387
    :cond_3
    const/4 v4, 0x0

    .line 389
    :try_start_2
    new-instance v5, Ljava/io/FileOutputStream;

    invoke-direct {v5, v0, v3}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;Z)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    .line 390
    :try_start_3
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 391
    array-length v4, v1

    const/4 v6, 0x0

    const/4 v7, 0x0

    :goto_2
    if-ge v7, v4, :cond_4

    aget-object v8, v1, v7

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v8, 0xa

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    add-int/lit8 v7, v7, 0x1

    goto :goto_2

    .line 392
    :cond_4
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v4, "UTF-8"

    invoke-virtual {v0, v4}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v0

    invoke-virtual {v5, v0}, Ljava/io/FileOutputStream;->write([B)V

    .line 393
    invoke-virtual {v5}, Ljava/io/FileOutputStream;->flush()V

    .line 394
    iput-boolean v6, p0, Lio/github/ybshayu/ns/diag/FlightLog;->reportedFail:Z
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .line 407
    nop

    .line 409
    :try_start_4
    invoke-virtual {v5}, Ljava/io/FileOutputStream;->close()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_3

    goto :goto_6

    .line 395
    :catchall_1
    move-exception v0

    move-object v4, v5

    goto :goto_3

    :catchall_2
    move-exception v0

    .line 396
    :goto_3
    :try_start_5
    iget-boolean v5, p0, Lio/github/ybshayu/ns/diag/FlightLog;->reportedFail:Z

    if-nez v5, :cond_5

    .line 397
    const-string v5, "FlightLog"

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "flush failed: "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v5, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 398
    iput-boolean v3, p0, Lio/github/ybshayu/ns/diag/FlightLog;->reportedFail:Z

    .line 400
    :cond_5
    iget-object v0, p0, Lio/github/ybshayu/ns/diag/FlightLog;->lock:Ljava/lang/Object;

    monitor-enter v0
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_5

    .line 401
    :try_start_6
    array-length v5, v1

    sub-int/2addr v5, v3

    :goto_4
    if-ltz v5, :cond_7

    .line 402
    iget-object v3, p0, Lio/github/ybshayu/ns/diag/FlightLog;->pending:Ljava/util/Deque;

    invoke-interface {v3}, Ljava/util/Deque;->size()I

    move-result v3

    if-lt v3, v2, :cond_6

    goto :goto_5

    .line 403
    :cond_6
    iget-object v3, p0, Lio/github/ybshayu/ns/diag/FlightLog;->pending:Ljava/util/Deque;

    aget-object v6, v1, v5

    invoke-interface {v3, v6}, Ljava/util/Deque;->addFirst(Ljava/lang/Object;)V

    .line 401
    add-int/lit8 v5, v5, -0x1

    goto :goto_4

    .line 405
    :cond_7
    :goto_5
    monitor-exit v0
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_4

    .line 407
    if-eqz v4, :cond_8

    .line 409
    :try_start_7
    invoke-virtual {v4}, Ljava/io/FileOutputStream;->close()V
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_3

    .line 411
    :goto_6
    goto :goto_7

    .line 410
    :catchall_3
    move-exception v0

    goto :goto_6

    .line 414
    :cond_8
    :goto_7
    return-void

    .line 405
    :catchall_4
    move-exception v1

    :try_start_8
    monitor-exit v0
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_4

    :try_start_9
    throw v1
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_5

    .line 407
    :catchall_5
    move-exception v0

    if-eqz v4, :cond_9

    .line 409
    :try_start_a
    invoke-virtual {v4}, Ljava/io/FileOutputStream;->close()V
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_6

    .line 411
    goto :goto_8

    .line 410
    :catchall_6
    move-exception v1

    .line 413
    :cond_9
    :goto_8
    throw v0

    .line 376
    :catchall_7
    move-exception v1

    :try_start_b
    monitor-exit v0
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_7

    goto :goto_a

    :goto_9
    throw v1

    :goto_a
    goto :goto_9
.end method

.method private static findUsbDir()Ljava/io/File;
    .locals 10

    .line 508
    const/4 v0, 0x2

    new-array v1, v0, [Ljava/lang/String;

    const-string v2, "/storage"

    const/4 v3, 0x0

    aput-object v2, v1, v3

    const-string v2, "/mnt"

    const/4 v4, 0x1

    aput-object v2, v1, v4

    .line 509
    const/4 v2, 0x0

    :goto_0
    if-ge v2, v0, :cond_5

    aget-object v4, v1, v2

    .line 510
    new-instance v5, Ljava/io/File;

    invoke-direct {v5, v4}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 511
    invoke-virtual {v5}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v4

    .line 512
    if-nez v4, :cond_0

    goto/16 :goto_3

    .line 513
    :cond_0
    array-length v5, v4

    const/4 v6, 0x0

    :goto_1
    if-ge v6, v5, :cond_4

    aget-object v7, v4, v6

    .line 514
    invoke-virtual {v7}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v8

    .line 515
    const-string v9, "sdcard"

    invoke-virtual {v8, v9}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v9

    if-nez v9, :cond_3

    const-string v9, "emulated"

    invoke-virtual {v8, v9}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v9

    if-nez v9, :cond_3

    .line 516
    const-string v9, "legacy"

    invoke-virtual {v8, v9}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v9

    if-nez v9, :cond_3

    const-string v9, "secure"

    invoke-virtual {v8, v9}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v9

    if-nez v9, :cond_3

    .line 517
    const-string v9, "obb"

    invoke-virtual {v8, v9}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v9

    if-nez v9, :cond_3

    const-string v9, "asec"

    invoke-virtual {v8, v9}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v9

    if-nez v9, :cond_3

    .line 518
    const-string v9, "shell"

    invoke-virtual {v8, v9}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v9

    if-nez v9, :cond_3

    const-string v9, "self"

    invoke-virtual {v8, v9}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v8

    if-eqz v8, :cond_1

    goto :goto_2

    .line 519
    :cond_1
    invoke-virtual {v7}, Ljava/io/File;->isDirectory()Z

    move-result v8

    if-eqz v8, :cond_3

    invoke-virtual {v7}, Ljava/io/File;->canWrite()Z

    move-result v8

    if-eqz v8, :cond_3

    .line 520
    new-instance v8, Ljava/io/File;

    const-string v9, "nisalog"

    invoke-direct {v8, v7, v9}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 521
    invoke-virtual {v8}, Ljava/io/File;->exists()Z

    move-result v7

    if-nez v7, :cond_2

    invoke-virtual {v8}, Ljava/io/File;->mkdirs()Z

    move-result v7

    if-nez v7, :cond_2

    goto :goto_2

    .line 522
    :cond_2
    invoke-virtual {v8}, Ljava/io/File;->canWrite()Z

    move-result v7

    if-eqz v7, :cond_3

    return-object v8

    .line 513
    :cond_3
    :goto_2
    add-int/lit8 v6, v6, 0x1

    goto :goto_1

    .line 509
    :cond_4
    :goto_3
    add-int/lit8 v2, v2, 0x1

    goto/16 :goto_0

    .line 526
    :cond_5
    const/4 v0, 0x0

    return-object v0
.end method

.method public static declared-synchronized get(Landroid/content/Context;)Lio/github/ybshayu/ns/diag/FlightLog;
    .locals 2

    const-class v0, Lio/github/ybshayu/ns/diag/FlightLog;

    monitor-enter v0

    .line 224
    :try_start_0
    sget-object v1, Lio/github/ybshayu/ns/diag/FlightLog;->sInstance:Lio/github/ybshayu/ns/diag/FlightLog;

    if-nez v1, :cond_0

    new-instance v1, Lio/github/ybshayu/ns/diag/FlightLog;

    invoke-direct {v1, p0}, Lio/github/ybshayu/ns/diag/FlightLog;-><init>(Landroid/content/Context;)V

    sput-object v1, Lio/github/ybshayu/ns/diag/FlightLog;->sInstance:Lio/github/ybshayu/ns/diag/FlightLog;

    .line 225
    :cond_0
    sget-object p0, Lio/github/ybshayu/ns/diag/FlightLog;->sInstance:Lio/github/ybshayu/ns/diag/FlightLog;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v0

    return-object p0

    .line 223
    :catchall_0
    move-exception p0

    monitor-exit v0

    throw p0
.end method

.method private pollUsb(Z)V
    .locals 4

    .line 273
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    .line 274
    if-nez p1, :cond_0

    iget-wide v2, p0, Lio/github/ybshayu/ns/diag/FlightLog;->lastFlush:J

    sub-long/2addr v0, v2

    const-wide/16 v2, 0x2710

    cmp-long p1, v0, v2

    if-gez p1, :cond_0

    iget-object p1, p0, Lio/github/ybshayu/ns/diag/FlightLog;->pending:Ljava/util/Deque;

    invoke-interface {p1}, Ljava/util/Deque;->size()I

    move-result p1

    const/16 v0, 0xc8

    if-ge p1, v0, :cond_0

    return-void

    .line 275
    :cond_0
    new-instance p1, Lio/github/ybshayu/ns/diag/FlightLog$6;

    invoke-direct {p1, p0}, Lio/github/ybshayu/ns/diag/FlightLog$6;-><init>(Lio/github/ybshayu/ns/diag/FlightLog;)V

    invoke-direct {p0, p1}, Lio/github/ybshayu/ns/diag/FlightLog;->submit(Ljava/lang/Runnable;)V

    .line 282
    return-void
.end method

.method private resolveFile()Ljava/io/File;
    .locals 7

    .line 419
    const-string v0, ".txt"

    const-string v1, "log-"

    :try_start_0
    new-instance v2, Ljava/io/File;

    invoke-static {}, Landroid/os/Environment;->getExternalStorageDirectory()Ljava/io/File;

    move-result-object v3

    const-string v4, "nisalog"

    invoke-direct {v2, v3, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 420
    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result v3

    if-nez v3, :cond_0

    invoke-virtual {v2}, Ljava/io/File;->mkdirs()Z

    .line 421
    :cond_0
    new-instance v3, Ljava/io/File;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v5, p0, Lio/github/ybshayu/ns/diag/FlightLog;->day:Ljava/text/SimpleDateFormat;

    new-instance v6, Ljava/util/Date;

    invoke-direct {v6}, Ljava/util/Date;-><init>()V

    invoke-virtual {v5, v6}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v3, v2, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 422
    invoke-virtual {v2}, Ljava/io/File;->canWrite()Z

    move-result v2

    if-nez v2, :cond_4

    invoke-virtual {v3}, Ljava/io/File;->canWrite()Z

    move-result v2

    if-eqz v2, :cond_1

    goto :goto_1

    .line 423
    :cond_1
    invoke-virtual {v3}, Ljava/io/File;->exists()Z

    move-result v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    if-nez v2, :cond_3

    .line 425
    :try_start_1
    invoke-virtual {v3}, Ljava/io/File;->createNewFile()Z

    move-result v2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-eqz v2, :cond_2

    return-object v3

    .line 427
    :cond_2
    goto :goto_0

    .line 426
    :catchall_0
    move-exception v2

    .line 430
    :cond_3
    :goto_0
    goto :goto_2

    .line 422
    :cond_4
    :goto_1
    return-object v3

    .line 429
    :catchall_1
    move-exception v2

    .line 433
    :goto_2
    const/4 v2, 0x0

    :try_start_2
    iget-object v3, p0, Lio/github/ybshayu/ns/diag/FlightLog;->ctx:Landroid/content/Context;

    invoke-virtual {v3, v2}, Landroid/content/Context;->getExternalFilesDir(Ljava/lang/String;)Ljava/io/File;

    move-result-object v3

    .line 434
    if-nez v3, :cond_5

    iget-object v3, p0, Lio/github/ybshayu/ns/diag/FlightLog;->ctx:Landroid/content/Context;

    invoke-virtual {v3}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v3

    .line 435
    :cond_5
    invoke-virtual {v3}, Ljava/io/File;->exists()Z

    move-result v4

    if-nez v4, :cond_6

    invoke-virtual {v3}, Ljava/io/File;->mkdirs()Z

    .line 436
    :cond_6
    new-instance v4, Ljava/io/File;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lio/github/ybshayu/ns/diag/FlightLog;->day:Ljava/text/SimpleDateFormat;

    new-instance v6, Ljava/util/Date;

    invoke-direct {v6}, Ljava/util/Date;-><init>()V

    invoke-virtual {v1, v6}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v4, v3, v0}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    return-object v4

    .line 437
    :catchall_2
    move-exception v0

    .line 438
    return-object v2
.end method

.method private startAutoFlush()V
    .locals 9

    .line 167
    :try_start_0
    invoke-static {}, Ljava/util/concurrent/Executors;->newSingleThreadScheduledExecutor()Ljava/util/concurrent/ScheduledExecutorService;

    move-result-object v7

    .line 168
    new-instance v1, Lio/github/ybshayu/ns/diag/FlightLog$3;

    invoke-direct {v1, p0}, Lio/github/ybshayu/ns/diag/FlightLog$3;-><init>(Lio/github/ybshayu/ns/diag/FlightLog;)V

    const-wide/16 v2, 0x1388

    const-wide/16 v4, 0x1388

    sget-object v6, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    move-object v0, v7

    invoke-interface/range {v0 .. v6}, Ljava/util/concurrent/ScheduledExecutorService;->scheduleWithFixedDelay(Ljava/lang/Runnable;JJLjava/util/concurrent/TimeUnit;)Ljava/util/concurrent/ScheduledFuture;

    .line 181
    new-instance v0, Landroid/os/Handler;

    .line 182
    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    .line 183
    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-virtual {v1}, Landroid/os/Looper;->getThread()Ljava/lang/Thread;

    move-result-object v1

    .line 184
    new-instance v2, Lio/github/ybshayu/ns/diag/FlightLog$4;

    invoke-direct {v2, p0, v1, v0}, Lio/github/ybshayu/ns/diag/FlightLog$4;-><init>(Lio/github/ybshayu/ns/diag/FlightLog;Ljava/lang/Thread;Landroid/os/Handler;)V

    const-wide/16 v3, 0x1388

    const-wide/16 v5, 0x1388

    sget-object v8, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    move-object v0, v7

    move-object v1, v2

    move-wide v2, v3

    move-wide v4, v5

    move-object v6, v8

    invoke-interface/range {v0 .. v6}, Ljava/util/concurrent/ScheduledExecutorService;->scheduleWithFixedDelay(Ljava/lang/Runnable;JJLjava/util/concurrent/TimeUnit;)Ljava/util/concurrent/ScheduledFuture;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 208
    goto :goto_0

    .line 207
    :catchall_0
    move-exception v0

    .line 209
    :goto_0
    return-void
.end method

.method private submit(Ljava/lang/Runnable;)V
    .locals 1

    .line 240
    :try_start_0
    iget-object v0, p0, Lio/github/ybshayu/ns/diag/FlightLog;->io:Ljava/util/concurrent/ExecutorService;

    invoke-interface {v0, p1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 248
    goto :goto_0

    .line 241
    :catchall_0
    move-exception v0

    .line 245
    :try_start_1
    invoke-interface {p1}, Ljava/lang/Runnable;->run()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 247
    goto :goto_0

    .line 246
    :catchall_1
    move-exception p1

    .line 249
    :goto_0
    return-void
.end method

.method private ver()Ljava/lang/String;
    .locals 3

    .line 213
    :try_start_0
    iget-object v0, p0, Lio/github/ybshayu/ns/diag/FlightLog;->ctx:Landroid/content/Context;

    .line 214
    invoke-virtual {v0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    iget-object v1, p0, Lio/github/ybshayu/ns/diag/FlightLog;->ctx:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object v0

    .line 217
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, v0, Landroid/content/pm/PackageInfo;->versionName:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " ("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v0, v0, Landroid/content/pm/PackageInfo;->versionCode:I

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, ")"

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object v0

    .line 218
    :catchall_0
    move-exception v0

    .line 219
    const-string v0, "?"

    return-object v0
.end method


# virtual methods
.method public cleanNow()V
    .locals 1

    .line 118
    new-instance v0, Lio/github/ybshayu/ns/diag/FlightLog$2;

    invoke-direct {v0, p0}, Lio/github/ybshayu/ns/diag/FlightLog$2;-><init>(Lio/github/ybshayu/ns/diag/FlightLog;)V

    invoke-direct {p0, v0}, Lio/github/ybshayu/ns/diag/FlightLog;->submit(Ljava/lang/Runnable;)V

    .line 125
    return-void
.end method

.method public close()V
    .locals 2

    .line 541
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "========== \u8bb0\u5f55\u7ed3\u675f, \u5171"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lio/github/ybshayu/ns/diag/FlightLog;->markCount:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, "\u4e2a\u6807\u8bb0 =========="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "FLIGHT"

    invoke-virtual {p0, v1, v0}, Lio/github/ybshayu/ns/diag/FlightLog;->log(Ljava/lang/String;Ljava/lang/String;)V

    .line 542
    invoke-direct {p0}, Lio/github/ybshayu/ns/diag/FlightLog;->doFlush()V

    .line 543
    const/4 v0, 0x1

    invoke-direct {p0, v0}, Lio/github/ybshayu/ns/diag/FlightLog;->doBackupToUsb(Z)V

    .line 546
    return-void
.end method

.method public crash(Ljava/lang/Thread;Ljava/lang/Throwable;)V
    .locals 6

    .line 331
    new-instance v0, Ljava/lang/StringBuilder;

    const/16 v1, 0x1000

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(I)V

    .line 332
    const/16 v1, 0xa

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 333
    const-string v2, "========== [CRASH] ==========\n"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 334
    const-string v2, "[CRASH] v"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-direct {p0}, Lio/github/ybshayu/ns/diag/FlightLog;->ver()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " \u8fd0\u884c "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 335
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v2

    iget-wide v4, p0, Lio/github/ybshayu/ns/diag/FlightLog;->startedAt:J

    sub-long/2addr v2, v4

    const-wide/16 v4, 0x3e8

    div-long/2addr v2, v4

    invoke-virtual {v0, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    .line 336
    const-string v2, "s \u7ebf\u7a0b="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-nez p1, :cond_0

    const-string p1, "?"

    goto :goto_0

    :cond_0
    invoke-virtual {p1}, Ljava/lang/Thread;->getName()Ljava/lang/String;

    move-result-object p1

    :goto_0
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 337
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 338
    const-string p1, "[CRASH] "

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 339
    if-eqz p2, :cond_1

    .line 340
    new-instance p1, Ljava/io/StringWriter;

    invoke-direct {p1}, Ljava/io/StringWriter;-><init>()V

    .line 341
    new-instance v1, Ljava/io/PrintWriter;

    invoke-direct {v1, p1}, Ljava/io/PrintWriter;-><init>(Ljava/io/Writer;)V

    .line 342
    invoke-virtual {p2, v1}, Ljava/lang/Throwable;->printStackTrace(Ljava/io/PrintWriter;)V

    .line 343
    invoke-virtual {v1}, Ljava/io/PrintWriter;->flush()V

    .line 344
    invoke-virtual {p1}, Ljava/io/StringWriter;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 346
    :cond_1
    const-string p1, "========== [CRASH END] ==========\n"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 348
    const/4 p1, 0x1

    :try_start_0
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    const-string v0, "UTF-8"

    invoke-virtual {p2, v0}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object p2

    .line 349
    invoke-direct {p0}, Lio/github/ybshayu/ns/diag/FlightLog;->resolveFile()Ljava/io/File;

    move-result-object v0

    .line 350
    if-eqz v0, :cond_2

    .line 351
    new-instance v1, Ljava/io/FileOutputStream;

    invoke-direct {v1, v0, p1}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;Z)V

    .line 352
    invoke-virtual {v1, p2}, Ljava/io/FileOutputStream;->write([B)V

    .line 353
    invoke-virtual {v1}, Ljava/io/FileOutputStream;->flush()V

    .line 354
    invoke-virtual {v1}, Ljava/io/FileOutputStream;->close()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 357
    :cond_2
    goto :goto_1

    .line 356
    :catchall_0
    move-exception p2

    .line 359
    :goto_1
    :try_start_1
    invoke-direct {p0, p1}, Lio/github/ybshayu/ns/diag/FlightLog;->doBackupToUsb(Z)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 361
    goto :goto_2

    .line 360
    :catchall_1
    move-exception p1

    .line 362
    :goto_2
    return-void
.end method

.method public flush()V
    .locals 0

    .line 366
    invoke-direct {p0}, Lio/github/ybshayu/ns/diag/FlightLog;->doFlush()V

    .line 367
    return-void
.end method

.method public isLogEnabled()Z
    .locals 1

    .line 95
    iget-boolean v0, p0, Lio/github/ybshayu/ns/diag/FlightLog;->logEnabled:Z

    return v0
.end method

.method public log(Ljava/lang/String;Ljava/lang/String;)V
    .locals 3

    .line 230
    iget-boolean v0, p0, Lio/github/ybshayu/ns/diag/FlightLog;->logEnabled:Z

    if-nez v0, :cond_0

    return-void

    .line 231
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "["

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lio/github/ybshayu/ns/diag/FlightLog;->ts:Ljava/text/SimpleDateFormat;

    new-instance v2, Ljava/util/Date;

    invoke-direct {v2}, Ljava/util/Date;-><init>()V

    invoke-virtual {v1, v2}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "]["

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "] "

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 232
    iget-object p2, p0, Lio/github/ybshayu/ns/diag/FlightLog;->lock:Ljava/lang/Object;

    monitor-enter p2

    .line 233
    :try_start_0
    iget-object v0, p0, Lio/github/ybshayu/ns/diag/FlightLog;->pending:Ljava/util/Deque;

    invoke-interface {v0}, Ljava/util/Deque;->size()I

    move-result v0

    const/16 v1, 0xbb8

    if-lt v0, v1, :cond_1

    iget-object v0, p0, Lio/github/ybshayu/ns/diag/FlightLog;->pending:Ljava/util/Deque;

    invoke-interface {v0}, Ljava/util/Deque;->pollFirst()Ljava/lang/Object;

    .line 234
    :cond_1
    iget-object v0, p0, Lio/github/ybshayu/ns/diag/FlightLog;->pending:Ljava/util/Deque;

    invoke-interface {v0, p1}, Ljava/util/Deque;->addLast(Ljava/lang/Object;)V

    .line 235
    monitor-exit p2

    .line 236
    return-void

    .line 235
    :catchall_0
    move-exception p1

    monitor-exit p2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method

.method public logForce(Ljava/lang/String;Ljava/lang/String;)V
    .locals 3

    .line 307
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "["

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lio/github/ybshayu/ns/diag/FlightLog;->ts:Ljava/text/SimpleDateFormat;

    new-instance v2, Ljava/util/Date;

    invoke-direct {v2}, Ljava/util/Date;-><init>()V

    invoke-virtual {v1, v2}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "]["

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "] "

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 308
    iget-object p2, p0, Lio/github/ybshayu/ns/diag/FlightLog;->lock:Ljava/lang/Object;

    monitor-enter p2

    .line 309
    :try_start_0
    iget-object v0, p0, Lio/github/ybshayu/ns/diag/FlightLog;->pending:Ljava/util/Deque;

    invoke-interface {v0}, Ljava/util/Deque;->size()I

    move-result v0

    const/16 v1, 0xbb8

    if-lt v0, v1, :cond_0

    iget-object v0, p0, Lio/github/ybshayu/ns/diag/FlightLog;->pending:Ljava/util/Deque;

    invoke-interface {v0}, Ljava/util/Deque;->pollFirst()Ljava/lang/Object;

    .line 310
    :cond_0
    iget-object v0, p0, Lio/github/ybshayu/ns/diag/FlightLog;->pending:Ljava/util/Deque;

    invoke-interface {v0, p1}, Ljava/util/Deque;->addLast(Ljava/lang/Object;)V

    .line 311
    monitor-exit p2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 313
    :try_start_1
    invoke-direct {p0}, Lio/github/ybshayu/ns/diag/FlightLog;->doFlush()V

    .line 314
    const/4 p1, 0x1

    invoke-direct {p0, p1}, Lio/github/ybshayu/ns/diag/FlightLog;->doBackupToUsb(Z)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 316
    goto :goto_0

    .line 315
    :catchall_0
    move-exception p1

    .line 317
    :goto_0
    return-void

    .line 311
    :catchall_1
    move-exception p1

    :try_start_2
    monitor-exit p2
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    throw p1
.end method

.method public logSync(Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 293
    invoke-virtual {p0, p1, p2}, Lio/github/ybshayu/ns/diag/FlightLog;->log(Ljava/lang/String;Ljava/lang/String;)V

    .line 295
    :try_start_0
    invoke-direct {p0}, Lio/github/ybshayu/ns/diag/FlightLog;->doFlush()V

    .line 296
    const/4 p1, 0x1

    invoke-direct {p0, p1}, Lio/github/ybshayu/ns/diag/FlightLog;->doBackupToUsb(Z)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 298
    goto :goto_0

    .line 297
    :catchall_0
    move-exception p1

    .line 299
    :goto_0
    return-void
.end method

.method public mark(Ljava/lang/String;)V
    .locals 5

    .line 253
    iget v0, p0, Lio/github/ybshayu/ns/diag/FlightLog;->markCount:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lio/github/ybshayu/ns/diag/FlightLog;->markCount:I

    .line 254
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "===== \u7b2c"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lio/github/ybshayu/ns/diag/FlightLog;->markCount:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, "\u4e2a\u6807\u8bb0: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 255
    if-eqz p1, :cond_0

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v1

    if-nez v1, :cond_1

    :cond_0
    const-string p1, "\u7528\u6237\u6807\u8bb0"

    :cond_1
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " (\u8fd0\u884c"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 256
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v1

    iget-wide v3, p0, Lio/github/ybshayu/ns/diag/FlightLog;->startedAt:J

    sub-long/2addr v1, v3

    const-wide/16 v3, 0x3e8

    div-long/2addr v1, v3

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string p1, "s) ====="

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 254
    const-string v0, "MARK"

    invoke-virtual {p0, v0, p1}, Lio/github/ybshayu/ns/diag/FlightLog;->log(Ljava/lang/String;Ljava/lang/String;)V

    .line 258
    new-instance p1, Lio/github/ybshayu/ns/diag/FlightLog$5;

    invoke-direct {p1, p0}, Lio/github/ybshayu/ns/diag/FlightLog$5;-><init>(Lio/github/ybshayu/ns/diag/FlightLog;)V

    invoke-direct {p0, p1}, Lio/github/ybshayu/ns/diag/FlightLog;->submit(Ljava/lang/Runnable;)V

    .line 265
    return-void
.end method

.method public markCount()I
    .locals 1

    .line 549
    iget v0, p0, Lio/github/ybshayu/ns/diag/FlightLog;->markCount:I

    return v0
.end method

.method public pollUsb()V
    .locals 1

    .line 269
    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lio/github/ybshayu/ns/diag/FlightLog;->pollUsb(Z)V

    .line 270
    return-void
.end method

.method public setLogEnabled(Z)V
    .locals 2

    .line 103
    const-string v0, "FLIGHT"

    if-eqz p1, :cond_0

    .line 104
    const/4 p1, 0x1

    iput-boolean p1, p0, Lio/github/ybshayu/ns/diag/FlightLog;->logEnabled:Z

    .line 105
    iput-boolean p1, p0, Lio/github/ybshayu/ns/diag/FlightLog;->mirrorEnabled:Z

    .line 106
    const-string p1, "\u65e5\u5fd7\u8bb0\u5f55\u5df2\u5f00\u542f"

    invoke-virtual {p0, v0, p1}, Lio/github/ybshayu/ns/diag/FlightLog;->logSync(Ljava/lang/String;Ljava/lang/String;)V

    .line 110
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u7248\u672c v"

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-direct {p0}, Lio/github/ybshayu/ns/diag/FlightLog;->ver()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, v0, p1}, Lio/github/ybshayu/ns/diag/FlightLog;->logSync(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    .line 112
    :cond_0
    const-string p1, "\u65e5\u5fd7\u8bb0\u5f55\u5df2\u5173\u95ed\uff08U\u76d8\u955c\u50cf\u540c\u6b65\u505c\u6b62\uff09"

    invoke-virtual {p0, v0, p1}, Lio/github/ybshayu/ns/diag/FlightLog;->logSync(Ljava/lang/String;Ljava/lang/String;)V

    .line 113
    const/4 p1, 0x0

    iput-boolean p1, p0, Lio/github/ybshayu/ns/diag/FlightLog;->logEnabled:Z

    .line 114
    iput-boolean p1, p0, Lio/github/ybshayu/ns/diag/FlightLog;->mirrorEnabled:Z

    .line 116
    :goto_0
    return-void
.end method

.method public versionName()Ljava/lang/String;
    .locals 1

    .line 321
    invoke-direct {p0}, Lio/github/ybshayu/ns/diag/FlightLog;->ver()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
