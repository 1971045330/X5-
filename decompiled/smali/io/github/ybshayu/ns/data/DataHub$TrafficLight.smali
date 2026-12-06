.class public final Lio/github/ybshayu/ns/data/DataHub$TrafficLight;
.super Ljava/lang/Object;
.source "DataHub.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lio/github/ybshayu/ns/data/DataHub;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "TrafficLight"
.end annotation


# instance fields
.field public clearedAt:J

.field public dir:I

.field public greenLast:I

.field public redLeft:I

.field public status:I

.field public updatedMs:J

.field public waitRound:I


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 41
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 42
    const/16 v0, -0x63

    iput v0, p0, Lio/github/ybshayu/ns/data/DataHub$TrafficLight;->status:I

    return-void
.end method


# virtual methods
.method public fresh()Z
    .locals 5

    .line 63
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    iget-wide v2, p0, Lio/github/ybshayu/ns/data/DataHub$TrafficLight;->updatedMs:J

    sub-long/2addr v0, v2

    const-wide/16 v2, 0x2710

    cmp-long v4, v0, v2

    if-gez v4, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public leftNow()I
    .locals 7

    .line 85
    iget v0, p0, Lio/github/ybshayu/ns/data/DataHub$TrafficLight;->status:I

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-ne v0, v2, :cond_0

    iget v0, p0, Lio/github/ybshayu/ns/data/DataHub$TrafficLight;->redLeft:I

    goto :goto_0

    .line 86
    :cond_0
    const/4 v2, 0x4

    if-ne v0, v2, :cond_2

    iget v0, p0, Lio/github/ybshayu/ns/data/DataHub$TrafficLight;->redLeft:I

    if-lez v0, :cond_1

    goto :goto_0

    :cond_1
    iget v0, p0, Lio/github/ybshayu/ns/data/DataHub$TrafficLight;->greenLast:I

    goto :goto_0

    .line 87
    :cond_2
    const/4 v0, 0x0

    .line 88
    :goto_0
    if-gtz v0, :cond_3

    return v1

    .line 89
    :cond_3
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v1

    iget-wide v3, p0, Lio/github/ybshayu/ns/data/DataHub$TrafficLight;->updatedMs:J

    sub-long/2addr v1, v3

    const-wide/16 v3, 0x3e8

    div-long/2addr v1, v3

    .line 90
    const-wide/16 v3, 0x0

    int-to-long v5, v0

    sub-long/2addr v5, v1

    const-wide/16 v0, 0x3

    sub-long/2addr v5, v0

    invoke-static {v3, v4, v5, v6}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v0

    long-to-int v1, v0

    return v1
.end method
