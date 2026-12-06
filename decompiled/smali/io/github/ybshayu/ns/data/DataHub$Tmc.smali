.class public final Lio/github/ybshayu/ns/data/DataHub$Tmc;
.super Ljava/lang/Object;
.source "DataHub.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lio/github/ybshayu/ns/data/DataHub;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Tmc"
.end annotation


# instance fields
.field public enabled:Z

.field public finishDis:I

.field public residualDis:I

.field public segs:[Lio/github/ybshayu/ns/data/DataHub$TmcSeg;

.field public totalDis:I

.field public updatedMs:J


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 102
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 104
    const/4 v0, -0x1

    iput v0, p0, Lio/github/ybshayu/ns/data/DataHub$Tmc;->finishDis:I

    iput v0, p0, Lio/github/ybshayu/ns/data/DataHub$Tmc;->residualDis:I

    iput v0, p0, Lio/github/ybshayu/ns/data/DataHub$Tmc;->totalDis:I

    .line 105
    const/4 v0, 0x0

    new-array v0, v0, [Lio/github/ybshayu/ns/data/DataHub$TmcSeg;

    iput-object v0, p0, Lio/github/ybshayu/ns/data/DataHub$Tmc;->segs:[Lio/github/ybshayu/ns/data/DataHub$TmcSeg;

    return-void
.end method


# virtual methods
.method public fresh()Z
    .locals 5

    .line 109
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    iget-wide v2, p0, Lio/github/ybshayu/ns/data/DataHub$Tmc;->updatedMs:J

    sub-long/2addr v0, v2

    const-wide/32 v2, 0xea60

    cmp-long v4, v0, v2

    if-gez v4, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method
