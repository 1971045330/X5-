.class public final Lio/github/ybshayu/ns/data/DataHub$CarPos;
.super Ljava/lang/Object;
.source "DataHub.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lio/github/ybshayu/ns/data/DataHub;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "CarPos"
.end annotation


# instance fields
.field public lat:D

.field public lon:D

.field public updatedMs:J


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 302
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 303
    const-wide/high16 v0, 0x7ff8000000000000L    # Double.NaN

    iput-wide v0, p0, Lio/github/ybshayu/ns/data/DataHub$CarPos;->lat:D

    iput-wide v0, p0, Lio/github/ybshayu/ns/data/DataHub$CarPos;->lon:D

    return-void
.end method


# virtual methods
.method public valid()Z
    .locals 5

    .line 306
    iget-wide v0, p0, Lio/github/ybshayu/ns/data/DataHub$CarPos;->updatedMs:J

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-lez v4, :cond_1

    iget-wide v0, p0, Lio/github/ybshayu/ns/data/DataHub$CarPos;->lat:D

    invoke-static {v0, v1}, Ljava/lang/Double;->isNaN(D)Z

    move-result v0

    if-nez v0, :cond_1

    iget-wide v0, p0, Lio/github/ybshayu/ns/data/DataHub$CarPos;->lon:D

    invoke-static {v0, v1}, Ljava/lang/Double;->isNaN(D)Z

    move-result v0

    if-nez v0, :cond_1

    iget-wide v0, p0, Lio/github/ybshayu/ns/data/DataHub$CarPos;->lat:D

    const-wide/16 v2, 0x0

    cmpl-double v4, v0, v2

    if-nez v4, :cond_0

    iget-wide v0, p0, Lio/github/ybshayu/ns/data/DataHub$CarPos;->lon:D

    cmpl-double v4, v0, v2

    if-eqz v4, :cond_1

    :cond_0
    const/4 v0, 0x1

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    :goto_0
    return v0
.end method
