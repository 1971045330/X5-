.class public final Lio/github/ybshayu/ns/data/DataHub$Music;
.super Ljava/lang/Object;
.source "DataHub.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lio/github/ybshayu/ns/data/DataHub;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Music"
.end annotation


# instance fields
.field public album:Ljava/lang/String;

.field public artist:Ljava/lang/String;

.field public band:I

.field public durationMs:J

.field public freq:D

.field public lastMetaAt:J

.field public lastPauseMs:J

.field public lyricLine:Ljava/lang/String;

.field public playedMs:J

.field public playing:Z

.field public presetIndex:J

.field public realPosMs:J

.field public source:I

.field public stereo:Z

.field public title:Ljava/lang/String;

.field public trackStartMs:J


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 169
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 170
    const-string v0, ""

    iput-object v0, p0, Lio/github/ybshayu/ns/data/DataHub$Music;->lyricLine:Ljava/lang/String;

    .line 171
    iput-object v0, p0, Lio/github/ybshayu/ns/data/DataHub$Music;->title:Ljava/lang/String;

    iput-object v0, p0, Lio/github/ybshayu/ns/data/DataHub$Music;->artist:Ljava/lang/String;

    iput-object v0, p0, Lio/github/ybshayu/ns/data/DataHub$Music;->album:Ljava/lang/String;

    .line 188
    const/4 v0, 0x4

    iput v0, p0, Lio/github/ybshayu/ns/data/DataHub$Music;->source:I

    .line 189
    const/4 v0, -0x1

    iput v0, p0, Lio/github/ybshayu/ns/data/DataHub$Music;->band:I

    .line 190
    const-wide/high16 v0, -0x4010000000000000L    # -1.0

    iput-wide v0, p0, Lio/github/ybshayu/ns/data/DataHub$Music;->freq:D

    .line 192
    const-wide/16 v0, -0x1

    iput-wide v0, p0, Lio/github/ybshayu/ns/data/DataHub$Music;->presetIndex:J

    .line 194
    iput-wide v0, p0, Lio/github/ybshayu/ns/data/DataHub$Music;->realPosMs:J

    return-void
.end method


# virtual methods
.method public hasData()Z
    .locals 1

    .line 197
    iget-object v0, p0, Lio/github/ybshayu/ns/data/DataHub$Music;->title:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-gtz v0, :cond_1

    iget-object v0, p0, Lio/github/ybshayu/ns/data/DataHub$Music;->lyricLine:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 v0, 0x1

    :goto_1
    return v0
.end method

.method public progressSec()I
    .locals 8

    .line 200
    iget-wide v0, p0, Lio/github/ybshayu/ns/data/DataHub$Music;->realPosMs:J

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-ltz v4, :cond_1

    .line 201
    iget-wide v4, p0, Lio/github/ybshayu/ns/data/DataHub$Music;->durationMs:J

    cmp-long v6, v4, v2

    if-lez v6, :cond_0

    move-wide v0, v4

    .line 202
    :cond_0
    iget-wide v4, p0, Lio/github/ybshayu/ns/data/DataHub$Music;->realPosMs:J

    invoke-static {v2, v3, v0, v1}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v0

    invoke-static {v4, v5, v0, v1}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v0

    const-wide/16 v2, 0x3e8

    div-long/2addr v0, v2

    long-to-int v1, v0

    return v1

    .line 204
    :cond_1
    iget-wide v0, p0, Lio/github/ybshayu/ns/data/DataHub$Music;->durationMs:J

    cmp-long v4, v0, v2

    if-gtz v4, :cond_2

    const/4 v0, 0x0

    return v0

    .line 205
    :cond_2
    iget-boolean v0, p0, Lio/github/ybshayu/ns/data/DataHub$Music;->playing:Z

    if-eqz v0, :cond_3

    .line 206
    iget-wide v0, p0, Lio/github/ybshayu/ns/data/DataHub$Music;->playedMs:J

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v4

    iget-wide v6, p0, Lio/github/ybshayu/ns/data/DataHub$Music;->trackStartMs:J

    sub-long/2addr v4, v6

    add-long/2addr v0, v4

    goto :goto_0

    .line 207
    :cond_3
    iget-wide v0, p0, Lio/github/ybshayu/ns/data/DataHub$Music;->playedMs:J

    .line 208
    :goto_0
    iget-wide v4, p0, Lio/github/ybshayu/ns/data/DataHub$Music;->durationMs:J

    invoke-static {v2, v3, v0, v1}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v0

    invoke-static {v4, v5, v0, v1}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v0

    long-to-int v1, v0

    div-int/lit16 v1, v1, 0x3e8

    return v1
.end method
