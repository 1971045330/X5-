.class public final Lio/github/ybshayu/ns/data/DataHub$Weather;
.super Ljava/lang/Object;
.source "DataHub.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lio/github/ybshayu/ns/data/DataHub;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Weather"
.end annotation


# instance fields
.field public city:Ljava/lang/String;

.field public code:I

.field public failMsg:Ljava/lang/String;

.field public fetchedAtMs:J

.field public loading:Z

.field public reportTime:Ljava/lang/String;

.field public temp:I

.field public tempMax:I

.field public tempMin:I

.field public text:Ljava/lang/String;

.field public updatedMs:J

.field public windDir:Ljava/lang/String;

.field public windPower:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 236
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 237
    const-string v0, ""

    iput-object v0, p0, Lio/github/ybshayu/ns/data/DataHub$Weather;->city:Ljava/lang/String;

    .line 238
    iput-object v0, p0, Lio/github/ybshayu/ns/data/DataHub$Weather;->text:Ljava/lang/String;

    .line 239
    const/4 v1, -0x1

    iput v1, p0, Lio/github/ybshayu/ns/data/DataHub$Weather;->code:I

    .line 240
    const/high16 v1, -0x80000000

    iput v1, p0, Lio/github/ybshayu/ns/data/DataHub$Weather;->temp:I

    .line 241
    iput v1, p0, Lio/github/ybshayu/ns/data/DataHub$Weather;->tempMax:I

    iput v1, p0, Lio/github/ybshayu/ns/data/DataHub$Weather;->tempMin:I

    .line 242
    iput-object v0, p0, Lio/github/ybshayu/ns/data/DataHub$Weather;->windDir:Ljava/lang/String;

    iput-object v0, p0, Lio/github/ybshayu/ns/data/DataHub$Weather;->windPower:Ljava/lang/String;

    .line 243
    iput-object v0, p0, Lio/github/ybshayu/ns/data/DataHub$Weather;->reportTime:Ljava/lang/String;

    .line 247
    iput-object v0, p0, Lio/github/ybshayu/ns/data/DataHub$Weather;->failMsg:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public clear()V
    .locals 2

    .line 267
    const-string v0, ""

    iput-object v0, p0, Lio/github/ybshayu/ns/data/DataHub$Weather;->city:Ljava/lang/String;

    .line 268
    iput-object v0, p0, Lio/github/ybshayu/ns/data/DataHub$Weather;->text:Ljava/lang/String;

    .line 269
    const/4 v1, -0x1

    iput v1, p0, Lio/github/ybshayu/ns/data/DataHub$Weather;->code:I

    .line 270
    const/high16 v1, -0x80000000

    iput v1, p0, Lio/github/ybshayu/ns/data/DataHub$Weather;->temp:I

    .line 271
    iput v1, p0, Lio/github/ybshayu/ns/data/DataHub$Weather;->tempMax:I

    .line 272
    iput v1, p0, Lio/github/ybshayu/ns/data/DataHub$Weather;->tempMin:I

    .line 273
    iput-object v0, p0, Lio/github/ybshayu/ns/data/DataHub$Weather;->windDir:Ljava/lang/String;

    .line 274
    iput-object v0, p0, Lio/github/ybshayu/ns/data/DataHub$Weather;->windPower:Ljava/lang/String;

    .line 275
    iput-object v0, p0, Lio/github/ybshayu/ns/data/DataHub$Weather;->reportTime:Ljava/lang/String;

    .line 276
    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lio/github/ybshayu/ns/data/DataHub$Weather;->updatedMs:J

    .line 277
    iput-wide v0, p0, Lio/github/ybshayu/ns/data/DataHub$Weather;->fetchedAtMs:J

    .line 278
    return-void
.end method

.method public ok()Z
    .locals 2

    .line 251
    iget-object v0, p0, Lio/github/ybshayu/ns/data/DataHub$Weather;->text:Ljava/lang/String;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_0

    iget v0, p0, Lio/github/ybshayu/ns/data/DataHub$Weather;->temp:I

    const/high16 v1, -0x80000000

    if-eq v0, v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public usable()Z
    .locals 11

    .line 256
    invoke-virtual {p0}, Lio/github/ybshayu/ns/data/DataHub$Weather;->ok()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    .line 257
    :cond_0
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    .line 260
    const-wide v4, 0x174876e8000L

    const/4 v0, 0x1

    const-wide/32 v6, 0x2932e00

    cmp-long v8, v2, v4

    if-gez v8, :cond_2

    .line 261
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v2

    iget-wide v4, p0, Lio/github/ybshayu/ns/data/DataHub$Weather;->updatedMs:J

    sub-long/2addr v2, v4

    cmp-long v4, v2, v6

    if-gez v4, :cond_1

    const/4 v1, 0x1

    :cond_1
    return v1

    .line 263
    :cond_2
    iget-wide v4, p0, Lio/github/ybshayu/ns/data/DataHub$Weather;->fetchedAtMs:J

    const-wide/16 v8, 0x0

    cmp-long v10, v4, v8

    if-lez v10, :cond_3

    sub-long/2addr v2, v4

    cmp-long v4, v2, v6

    if-gez v4, :cond_3

    const/4 v1, 0x1

    :cond_3
    return v1
.end method
