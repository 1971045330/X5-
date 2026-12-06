.class public final Lio/github/ybshayu/ns/data/DataHub$Guide;
.super Ljava/lang/Object;
.source "DataHub.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lio/github/ybshayu/ns/data/DataHub;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Guide"
.end annotation


# instance fields
.field public amapState:I

.field public amapStateAt:J

.field public cameraDist:I

.field public cameraSpeed:I

.field public cameraType:I

.field public cruiseRoad:Ljava/lang/String;

.field public cruiseRoadAt:J

.field public curRoad:Ljava/lang/String;

.field public curSpeed:I

.field public direction:I

.field public icon:I

.field public limitedSpeed:I

.field public newIcon:I

.field public nextNextIcon:I

.field public nextNextRoad:Ljava/lang/String;

.field public nextRoad:Ljava/lang/String;

.field public roundaboutNum:I

.field public routeAllDis:I

.field public routeAllTime:I

.field public routeRemainDis:I

.field public routeRemainTime:I

.field public segRemainDis:I

.field public segRemainTime:I

.field public updatedMs:J


# direct methods
.method public constructor <init>()V
    .locals 3

    .line 114
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 115
    const-string v0, ""

    iput-object v0, p0, Lio/github/ybshayu/ns/data/DataHub$Guide;->curRoad:Ljava/lang/String;

    .line 116
    iput-object v0, p0, Lio/github/ybshayu/ns/data/DataHub$Guide;->nextRoad:Ljava/lang/String;

    .line 117
    iput-object v0, p0, Lio/github/ybshayu/ns/data/DataHub$Guide;->nextNextRoad:Ljava/lang/String;

    .line 118
    const/4 v1, -0x1

    iput v1, p0, Lio/github/ybshayu/ns/data/DataHub$Guide;->icon:I

    iput v1, p0, Lio/github/ybshayu/ns/data/DataHub$Guide;->newIcon:I

    iput v1, p0, Lio/github/ybshayu/ns/data/DataHub$Guide;->nextNextIcon:I

    .line 119
    iput v1, p0, Lio/github/ybshayu/ns/data/DataHub$Guide;->segRemainDis:I

    iput v1, p0, Lio/github/ybshayu/ns/data/DataHub$Guide;->segRemainTime:I

    .line 120
    iput v1, p0, Lio/github/ybshayu/ns/data/DataHub$Guide;->routeRemainDis:I

    iput v1, p0, Lio/github/ybshayu/ns/data/DataHub$Guide;->routeRemainTime:I

    .line 121
    iput v1, p0, Lio/github/ybshayu/ns/data/DataHub$Guide;->cameraDist:I

    iput v1, p0, Lio/github/ybshayu/ns/data/DataHub$Guide;->cameraType:I

    iput v1, p0, Lio/github/ybshayu/ns/data/DataHub$Guide;->cameraSpeed:I

    .line 122
    iput v1, p0, Lio/github/ybshayu/ns/data/DataHub$Guide;->curSpeed:I

    .line 123
    iput v1, p0, Lio/github/ybshayu/ns/data/DataHub$Guide;->direction:I

    .line 125
    iput v1, p0, Lio/github/ybshayu/ns/data/DataHub$Guide;->routeAllDis:I

    iput v1, p0, Lio/github/ybshayu/ns/data/DataHub$Guide;->routeAllTime:I

    .line 126
    const/4 v2, 0x0

    iput v2, p0, Lio/github/ybshayu/ns/data/DataHub$Guide;->roundaboutNum:I

    .line 132
    iput-object v0, p0, Lio/github/ybshayu/ns/data/DataHub$Guide;->cruiseRoad:Ljava/lang/String;

    .line 134
    iput v1, p0, Lio/github/ybshayu/ns/data/DataHub$Guide;->amapState:I

    return-void
.end method


# virtual methods
.method public cameraFresh()Z
    .locals 5

    .line 155
    iget v0, p0, Lio/github/ybshayu/ns/data/DataHub$Guide;->cameraDist:I

    if-ltz v0, :cond_0

    .line 156
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    iget-wide v2, p0, Lio/github/ybshayu/ns/data/DataHub$Guide;->updatedMs:J

    sub-long/2addr v0, v2

    const-wide/16 v2, 0x7530

    cmp-long v4, v0, v2

    if-gez v4, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 155
    :goto_0
    return v0
.end method

.method public cruiseActive()Z
    .locals 5

    .line 138
    iget v0, p0, Lio/github/ybshayu/ns/data/DataHub$Guide;->amapState:I

    const/16 v1, 0x28

    if-ne v0, v1, :cond_0

    .line 139
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    iget-wide v2, p0, Lio/github/ybshayu/ns/data/DataHub$Guide;->amapStateAt:J

    sub-long/2addr v0, v2

    const-wide/32 v2, 0xea60

    cmp-long v4, v0, v2

    if-gez v4, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 138
    :goto_0
    return v0
.end method

.method public cruiseRoadFresh()Z
    .locals 5

    .line 151
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    iget-wide v2, p0, Lio/github/ybshayu/ns/data/DataHub$Guide;->cruiseRoadAt:J

    sub-long/2addr v0, v2

    const-wide/16 v2, 0x7530

    cmp-long v4, v0, v2

    if-gez v4, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public fresh()Z
    .locals 5

    .line 129
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    iget-wide v2, p0, Lio/github/ybshayu/ns/data/DataHub$Guide;->updatedMs:J

    sub-long/2addr v0, v2

    const-wide/16 v2, 0x7530

    cmp-long v4, v0, v2

    if-gez v4, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method
