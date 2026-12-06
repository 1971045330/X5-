.class public final Lio/github/ybshayu/ns/data/DemoInject;
.super Ljava/lang/Object;
.source "DemoInject.java"


# static fields
.field private static final LYRICS:[Ljava/lang/String;

.field private static handler:Landroid/os/Handler;

.field private static lastLyric:I

.field private static parkAtMs:J

.field private static stopAtMs:J

.field private static t0:J


# direct methods
.method static constructor <clinit>()V
    .locals 3

    .line 31
    const/4 v0, 0x4

    new-array v0, v0, [Ljava/lang/String;

    const/4 v1, 0x0

    const-string v2, "\u5982\u679c\u90a3\u4e24\u4e2a\u5b57\u6ca1\u6709\u98a4\u6296"

    aput-object v2, v0, v1

    const/4 v1, 0x1

    const-string v2, "\u5982\u679c\u90a3\u4e24\u4e2a\u5b57\u6ca1\u6709\u98a4\u6296\u6211\u4e0d\u4f1a\u53d1\u73b0\u6211\u96be\u53d7"

    aput-object v2, v0, v1

    const/4 v1, 0x2

    const-string v2, "\u600e\u4e48\u8bf4\u51fa\u53e3"

    aput-object v2, v0, v1

    const/4 v1, 0x3

    const-string v2, "\u4e5f\u4e0d\u8fc7\u662f\u5206\u624b"

    aput-object v2, v0, v1

    sput-object v0, Lio/github/ybshayu/ns/data/DemoInject;->LYRICS:[Ljava/lang/String;

    .line 40
    const/4 v0, -0x1

    sput v0, Lio/github/ybshayu/ns/data/DemoInject;->lastLyric:I

    .line 42
    const-wide/16 v0, -0x1

    sput-wide v0, Lio/github/ybshayu/ns/data/DemoInject;->stopAtMs:J

    .line 44
    sput-wide v0, Lio/github/ybshayu/ns/data/DemoInject;->parkAtMs:J

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 46
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 47
    return-void
.end method

.method static synthetic access$000(Lio/github/ybshayu/ns/data/DataHub;)V
    .locals 0

    .line 28
    invoke-static {p0}, Lio/github/ybshayu/ns/data/DemoInject;->tick(Lio/github/ybshayu/ns/data/DataHub;)V

    return-void
.end method

.method static synthetic access$100()Landroid/os/Handler;
    .locals 1

    .line 28
    sget-object v0, Lio/github/ybshayu/ns/data/DemoInject;->handler:Landroid/os/Handler;

    return-object v0
.end method

.method public static start(Lio/github/ybshayu/ns/data/DataHub;)V
    .locals 1

    .line 50
    const/4 v0, 0x0

    invoke-static {p0, v0, v0}, Lio/github/ybshayu/ns/data/DemoInject;->start(Lio/github/ybshayu/ns/data/DataHub;II)V

    .line 51
    return-void
.end method

.method public static start(Lio/github/ybshayu/ns/data/DataHub;I)V
    .locals 1

    .line 57
    const/4 v0, 0x0

    invoke-static {p0, p1, v0}, Lio/github/ybshayu/ns/data/DemoInject;->start(Lio/github/ybshayu/ns/data/DataHub;II)V

    .line 58
    return-void
.end method

.method public static start(Lio/github/ybshayu/ns/data/DataHub;II)V
    .locals 6

    .line 65
    sget-object v0, Lio/github/ybshayu/ns/data/DemoInject;->handler:Landroid/os/Handler;

    if-eqz v0, :cond_0

    return-void

    .line 66
    :cond_0
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    sput-wide v0, Lio/github/ybshayu/ns/data/DemoInject;->t0:J

    .line 67
    const-wide/16 v0, 0x3e8

    const-wide/16 v2, -0x1

    if-lez p1, :cond_1

    int-to-long v4, p1

    mul-long v4, v4, v0

    goto :goto_0

    :cond_1
    move-wide v4, v2

    :goto_0
    sput-wide v4, Lio/github/ybshayu/ns/data/DemoInject;->stopAtMs:J

    .line 68
    if-lez p2, :cond_2

    int-to-long p1, p2

    mul-long v2, p1, v0

    :cond_2
    sput-wide v2, Lio/github/ybshayu/ns/data/DemoInject;->parkAtMs:J

    .line 69
    new-instance p1, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object p2

    invoke-direct {p1, p2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object p1, Lio/github/ybshayu/ns/data/DemoInject;->handler:Landroid/os/Handler;

    .line 70
    new-instance p2, Lio/github/ybshayu/ns/data/DemoInject$1;

    invoke-direct {p2, p0}, Lio/github/ybshayu/ns/data/DemoInject$1;-><init>(Lio/github/ybshayu/ns/data/DataHub;)V

    invoke-virtual {p1, p2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 80
    return-void
.end method

.method private static tick(Lio/github/ybshayu/ns/data/DataHub;)V
    .locals 26

    .line 83
    move-object/from16 v0, p0

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v1

    sget-wide v3, Lio/github/ybshayu/ns/data/DemoInject;->t0:J

    sub-long v20, v1, v3

    .line 84
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v2

    .line 87
    sget-wide v4, Lio/github/ybshayu/ns/data/DemoInject;->parkAtMs:J

    const-wide/16 v6, 0x0

    const/4 v1, 0x0

    const/4 v15, 0x1

    cmp-long v8, v4, v6

    if-lez v8, :cond_0

    cmp-long v8, v20, v4

    if-lez v8, :cond_0

    .line 88
    iget-object v4, v0, Lio/github/ybshayu/ns/data/DataHub;->car:Lio/github/ybshayu/ns/data/DataHub$Car;

    iput v1, v4, Lio/github/ybshayu/ns/data/DataHub$Car;->speed:I

    .line 89
    iget-object v1, v0, Lio/github/ybshayu/ns/data/DataHub;->car:Lio/github/ybshayu/ns/data/DataHub$Car;

    iput-boolean v15, v1, Lio/github/ybshayu/ns/data/DataHub$Car;->acc:Z

    .line 90
    iget-object v0, v0, Lio/github/ybshayu/ns/data/DataHub;->car:Lio/github/ybshayu/ns/data/DataHub$Car;

    iput-wide v2, v0, Lio/github/ybshayu/ns/data/DataHub$Car;->updatedMs:J

    .line 91
    return-void

    .line 94
    :cond_0
    sget-wide v4, Lio/github/ybshayu/ns/data/DemoInject;->stopAtMs:J

    const/16 v8, 0x2d

    cmp-long v9, v4, v6

    if-lez v9, :cond_1

    cmp-long v6, v20, v4

    if-lez v6, :cond_1

    .line 95
    iget-object v1, v0, Lio/github/ybshayu/ns/data/DataHub;->car:Lio/github/ybshayu/ns/data/DataHub$Car;

    iput v8, v1, Lio/github/ybshayu/ns/data/DataHub$Car;->speed:I

    .line 96
    iget-object v1, v0, Lio/github/ybshayu/ns/data/DataHub;->car:Lio/github/ybshayu/ns/data/DataHub$Car;

    iput-boolean v15, v1, Lio/github/ybshayu/ns/data/DataHub$Car;->acc:Z

    .line 97
    iget-object v0, v0, Lio/github/ybshayu/ns/data/DataHub;->car:Lio/github/ybshayu/ns/data/DataHub$Car;

    iput-wide v2, v0, Lio/github/ybshayu/ns/data/DataHub$Car;->updatedMs:J

    .line 98
    return-void

    .line 101
    :cond_1
    iget-object v4, v0, Lio/github/ybshayu/ns/data/DataHub;->car:Lio/github/ybshayu/ns/data/DataHub$Car;

    iput v8, v4, Lio/github/ybshayu/ns/data/DataHub$Car;->speed:I

    .line 102
    iget-object v4, v0, Lio/github/ybshayu/ns/data/DataHub;->car:Lio/github/ybshayu/ns/data/DataHub$Car;

    iput-boolean v15, v4, Lio/github/ybshayu/ns/data/DataHub$Car;->acc:Z

    .line 103
    iget-object v4, v0, Lio/github/ybshayu/ns/data/DataHub;->car:Lio/github/ybshayu/ns/data/DataHub$Car;

    iput-wide v2, v4, Lio/github/ybshayu/ns/data/DataHub$Car;->updatedMs:J

    .line 106
    const/4 v4, 0x3

    const/4 v5, 0x3

    const/4 v6, -0x1

    const/16 v7, 0x1f4

    const/16 v8, 0x28

    const/16 v9, 0x2198

    const/16 v10, 0x2d0

    const/16 v11, 0x3c

    const/16 v12, 0xc8

    const/16 v13, 0x3f7

    const/16 v14, 0x3c

    const/16 v16, 0x2d

    move/from16 v15, v16

    const/16 v16, 0x5a

    const/16 v17, 0x2198

    const/16 v18, 0x2d0

    const/16 v19, 0x0

    const-string v22, "\u4eba\u6c11\u4e2d\u8def"

    const/16 v23, 0x0

    move-object/from16 v1, v22

    const-string v22, "\u6625\u7199\u8def"

    move-wide/from16 v24, v2

    move-object/from16 v2, v22

    const-string v3, "\u603b\u5e9c\u8def"

    move-object/from16 v0, p0

    invoke-virtual/range {v0 .. v19}, Lio/github/ybshayu/ns/data/DataHub;->updateGuide(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IIIIIIIIIIIIIIII)V

    .line 128
    const/4 v6, 0x3

    new-array v0, v6, [Lio/github/ybshayu/ns/data/DataHub$Lane;

    .line 129
    new-array v1, v6, [I

    fill-array-data v1, :array_0

    .line 130
    const/4 v2, 0x0

    :goto_0
    if-ge v2, v6, :cond_3

    .line 131
    new-instance v3, Lio/github/ybshayu/ns/data/DataHub$Lane;

    invoke-direct {v3}, Lio/github/ybshayu/ns/data/DataHub$Lane;-><init>()V

    aput-object v3, v0, v2

    .line 132
    aget-object v3, v0, v2

    add-int/lit8 v4, v2, 0x1

    iput v4, v3, Lio/github/ybshayu/ns/data/DataHub$Lane;->number:I

    .line 133
    aget-object v3, v0, v2

    aget v5, v1, v2

    iput v5, v3, Lio/github/ybshayu/ns/data/DataHub$Lane;->backIcon:I

    .line 134
    aget-object v3, v0, v2

    const/4 v7, 0x1

    if-ne v2, v7, :cond_2

    const/4 v5, 0x1

    goto :goto_1

    :cond_2
    const/4 v5, 0x0

    :goto_1
    iput-boolean v5, v3, Lio/github/ybshayu/ns/data/DataHub$Lane;->advised:Z

    .line 135
    aget-object v2, v0, v2

    move-wide/from16 v8, v24

    iput-wide v8, v2, Lio/github/ybshayu/ns/data/DataHub$Lane;->updatedMs:J

    .line 130
    move v2, v4

    goto :goto_0

    .line 137
    :cond_3
    const/4 v7, 0x1

    move-object/from16 v8, p0

    invoke-virtual {v8, v0}, Lio/github/ybshayu/ns/data/DataHub;->updateLanes([Lio/github/ybshayu/ns/data/DataHub$Lane;)V

    .line 140
    const-wide/16 v9, 0x3e8

    div-long v11, v20, v9

    const-wide/16 v0, 0x20

    rem-long v0, v11, v0

    long-to-int v1, v0

    rsub-int/lit8 v2, v1, 0x20

    .line 141
    const/4 v1, 0x1

    const/4 v3, 0x0

    const/4 v4, 0x2

    const/4 v5, 0x0

    move-object/from16 v0, p0

    invoke-virtual/range {v0 .. v5}, Lio/github/ybshayu/ns/data/DataHub;->updateTrafficLight(IIIII)V

    .line 144
    new-array v5, v6, [Lio/github/ybshayu/ns/data/DataHub$TmcSeg;

    .line 145
    new-array v0, v6, [I

    fill-array-data v0, :array_1

    .line 146
    new-array v1, v6, [I

    fill-array-data v1, :array_2

    .line 147
    const/4 v2, 0x0

    :goto_2
    if-ge v2, v6, :cond_4

    .line 148
    new-instance v3, Lio/github/ybshayu/ns/data/DataHub$TmcSeg;

    invoke-direct {v3}, Lio/github/ybshayu/ns/data/DataHub$TmcSeg;-><init>()V

    aput-object v3, v5, v2

    .line 149
    aget-object v3, v5, v2

    add-int/lit8 v4, v2, 0x1

    iput v4, v3, Lio/github/ybshayu/ns/data/DataHub$TmcSeg;->number:I

    .line 150
    aget-object v3, v5, v2

    aget v13, v1, v2

    iput v13, v3, Lio/github/ybshayu/ns/data/DataHub$TmcSeg;->percent:I

    .line 151
    aget-object v3, v5, v2

    aget v13, v1, v2

    mul-int/lit16 v13, v13, 0x2198

    div-int/lit8 v13, v13, 0x64

    iput v13, v3, Lio/github/ybshayu/ns/data/DataHub$TmcSeg;->distance:I

    .line 152
    aget-object v3, v5, v2

    aget v2, v0, v2

    iput v2, v3, Lio/github/ybshayu/ns/data/DataHub$TmcSeg;->status:I

    .line 147
    move v2, v4

    goto :goto_2

    .line 154
    :cond_4
    const/4 v1, 0x1

    const/4 v2, 0x0

    const/16 v3, 0x2198

    const/16 v4, 0x2198

    move-object/from16 v0, p0

    invoke-virtual/range {v0 .. v5}, Lio/github/ybshayu/ns/data/DataHub;->updateTmc(ZIII[Lio/github/ybshayu/ns/data/DataHub$TmcSeg;)V

    .line 157
    const-wide/32 v4, 0x324b0

    const-string v1, "\u5341\u5e74"

    const-string v2, "\u9648\u5955\u8fc5"

    const-string v3, "\u9ed1\u767d\u7070"

    invoke-virtual/range {v0 .. v5}, Lio/github/ybshayu/ns/data/DataHub;->updateTrack(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;J)V

    .line 158
    invoke-virtual {v8, v7}, Lio/github/ybshayu/ns/data/DataHub;->updatePlayStatus(Z)V

    .line 159
    const-wide/16 v0, 0x4e20

    mul-long v11, v11, v9

    add-long/2addr v11, v0

    const-wide/32 v0, 0x324b0

    invoke-virtual {v8, v11, v12, v0, v1}, Lio/github/ybshayu/ns/data/DataHub;->updateProgress(JJ)V

    .line 161
    const-wide/16 v0, 0xbb8

    div-long v20, v20, v0

    sget-object v0, Lio/github/ybshayu/ns/data/DemoInject;->LYRICS:[Ljava/lang/String;

    array-length v1, v0

    int-to-long v1, v1

    rem-long v1, v20, v1

    long-to-int v2, v1

    .line 162
    sget v1, Lio/github/ybshayu/ns/data/DemoInject;->lastLyric:I

    if-eq v2, v1, :cond_5

    .line 163
    sput v2, Lio/github/ybshayu/ns/data/DemoInject;->lastLyric:I

    .line 164
    aget-object v0, v0, v2

    invoke-virtual {v8, v0}, Lio/github/ybshayu/ns/data/DataHub;->updateLyricLine(Ljava/lang/String;)V

    .line 166
    :cond_5
    return-void

    :array_0
    .array-data 4
        0xa
        0xb
        0xc
    .end array-data

    :array_1
    .array-data 4
        0x1
        0x2
        0x3
    .end array-data

    :array_2
    .array-data 4
        0x32
        0x1e
        0x14
    .end array-data
.end method
