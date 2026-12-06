.class public Lio/github/ybshayu/ns/recv/ANaviReceiver;
.super Landroid/content/BroadcastReceiver;
.source "ANaviReceiver.java"


# static fields
.field public static final ACTION:Ljava/lang/String; = "AUTONAVI_STANDARD_BROADCAST_SEND"

.field private static final KEY_AMAP_STATE:I = 0x2723

.field private static final KEY_CRUISE_ROAD:I = 0xea75

.field private static final KEY_GUIDE:I = 0x2711

.field private static final KEY_LANE:I = 0x32d4

.field private static final KEY_TMC:I = 0x32d3

.field private static final KEY_TRAFFIC_LIGHT:I = 0xeaa9


# instance fields
.field private final hub:Lio/github/ybshayu/ns/data/DataHub;

.field private lastLaneRawAt:J

.field private lastTlRawAt:J

.field private tmcRawLogged:Z


# direct methods
.method public constructor <init>(Lio/github/ybshayu/ns/data/DataHub;)V
    .locals 0

    .line 49
    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    .line 50
    iput-object p1, p0, Lio/github/ybshayu/ns/recv/ANaviReceiver;->hub:Lio/github/ybshayu/ns/data/DataHub;

    .line 51
    return-void
.end method

.method private static doubleExtra(Landroid/content/Intent;Ljava/lang/String;D)D
    .locals 1

    .line 181
    :try_start_0
    invoke-virtual {p0, p1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 182
    if-eqz v0, :cond_0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Double;->parseDouble(Ljava/lang/String;)D

    move-result-wide p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-wide p0

    .line 184
    :cond_0
    goto :goto_0

    .line 183
    :catchall_0
    move-exception v0

    .line 186
    :goto_0
    :try_start_1
    invoke-virtual {p0, p1, p2, p3}, Landroid/content/Intent;->getDoubleExtra(Ljava/lang/String;D)D

    move-result-wide p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    return-wide p0

    .line 187
    :catchall_1
    move-exception v0

    .line 190
    double-to-float v0, p2

    :try_start_2
    invoke-virtual {p0, p1, v0}, Landroid/content/Intent;->getFloatExtra(Ljava/lang/String;F)F

    move-result p0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    float-to-double p0, p0

    return-wide p0

    .line 191
    :catchall_2
    move-exception v0

    .line 194
    double-to-int v0, p2

    :try_start_3
    invoke-virtual {p0, p1, v0}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result p0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_3

    int-to-double p0, p0

    return-wide p0

    .line 195
    :catchall_3
    move-exception p0

    .line 197
    return-wide p2
.end method

.method private static dumpExtras(Landroid/content/Intent;)Ljava/lang/String;
    .locals 7

    .line 55
    :try_start_0
    invoke-virtual {p0}, Landroid/content/Intent;->getExtras()Landroid/os/Bundle;

    move-result-object p0

    .line 56
    if-nez p0, :cond_0

    const-string p0, "null"

    return-object p0

    .line 57
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 58
    invoke-virtual {p0}, Landroid/os/Bundle;->keySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_3

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 59
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result v3

    if-lez v3, :cond_1

    const/16 v3, 0x20

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 60
    :cond_1
    invoke-virtual {p0, v2}, Landroid/os/Bundle;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    invoke-static {v3}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    .line 61
    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v4

    const/16 v5, 0x50

    if-le v4, v5, :cond_2

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v6, 0x0

    invoke-virtual {v3, v6, v5}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, ".."

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 62
    :cond_2
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v2, 0x3d

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 63
    goto :goto_0

    .line 64
    :cond_3
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p0

    .line 65
    :catchall_0
    move-exception p0

    .line 66
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "dump:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static intExtra(Landroid/content/Intent;Ljava/lang/String;I)I
    .locals 1

    .line 161
    :try_start_0
    invoke-virtual {p0, p1, p2}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return p0

    .line 162
    :catchall_0
    move-exception v0

    .line 163
    invoke-static {p0, p1, p2}, Lio/github/ybshayu/ns/recv/ANaviReceiver;->numExtra(Landroid/content/Intent;Ljava/lang/String;I)I

    move-result p0

    return p0
.end method

.method private static numExtra(Landroid/content/Intent;Ljava/lang/String;I)I
    .locals 0

    .line 169
    :try_start_0
    invoke-virtual {p0, p1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 170
    if-eqz p0, :cond_0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    float-to-int p0, p0

    return p0

    .line 172
    :cond_0
    goto :goto_0

    .line 171
    :catchall_0
    move-exception p0

    .line 173
    :goto_0
    return p2
.end method

.method private static varargs optBool(Lorg/json/JSONObject;Z[Ljava/lang/String;)Z
    .locals 4

    .line 269
    array-length v0, p2

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_2

    aget-object v2, p2, v1

    .line 270
    invoke-virtual {p0, v2}, Lorg/json/JSONObject;->opt(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    .line 271
    instance-of v3, v2, Ljava/lang/Boolean;

    if-eqz v3, :cond_0

    check-cast v2, Ljava/lang/Boolean;

    invoke-virtual {v2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    return p0

    .line 272
    :cond_0
    instance-of v3, v2, Ljava/lang/String;

    if-eqz v3, :cond_1

    check-cast v2, Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Ljava/lang/Boolean;->parseBoolean(Ljava/lang/String;)Z

    move-result p0

    return p0

    .line 269
    :cond_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 274
    :cond_2
    return p1
.end method

.method private static varargs optInt(Lorg/json/JSONObject;I[Ljava/lang/String;)I
    .locals 4

    .line 255
    array-length v0, p2

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_2

    aget-object v2, p2, v1

    .line 256
    invoke-virtual {p0, v2}, Lorg/json/JSONObject;->opt(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    .line 257
    instance-of v3, v2, Ljava/lang/Number;

    if-eqz v3, :cond_0

    check-cast v2, Ljava/lang/Number;

    invoke-virtual {v2}, Ljava/lang/Number;->intValue()I

    move-result p0

    return p0

    .line 258
    :cond_0
    instance-of v3, v2, Ljava/lang/String;

    if-eqz v3, :cond_1

    .line 260
    :try_start_0
    check-cast v2, Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    float-to-int p0, p0

    return p0

    .line 261
    :catchall_0
    move-exception v2

    .line 255
    :cond_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 265
    :cond_2
    return p1
.end method

.method private parseLanes(Ljava/lang/String;)V
    .locals 8

    .line 278
    if-nez p1, :cond_0

    return-void

    .line 280
    :cond_0
    :try_start_0
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0, p1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 288
    const-string p1, "drive_way_enabled"

    const/4 v1, 0x1

    invoke-virtual {v0, p1, v1}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result p1

    if-nez p1, :cond_1

    .line 289
    return-void

    .line 291
    :cond_1
    const-string p1, "drive_way_info"

    invoke-virtual {v0, p1}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p1

    .line 292
    invoke-virtual {p1}, Lorg/json/JSONArray;->length()I

    move-result v0

    new-array v0, v0, [Lio/github/ybshayu/ns/data/DataHub$Lane;

    .line 293
    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_0
    invoke-virtual {p1}, Lorg/json/JSONArray;->length()I

    move-result v3

    if-ge v2, v3, :cond_2

    .line 294
    invoke-virtual {p1, v2}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v3

    .line 295
    new-instance v4, Lio/github/ybshayu/ns/data/DataHub$Lane;

    invoke-direct {v4}, Lio/github/ybshayu/ns/data/DataHub$Lane;-><init>()V

    .line 296
    const-string v5, "drive_way_number"

    invoke-virtual {v3, v5, v2}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v5

    iput v5, v4, Lio/github/ybshayu/ns/data/DataHub$Lane;->number:I

    .line 297
    const-string v5, "trafficLaneType"

    const/4 v6, -0x1

    invoke-virtual {v3, v5, v6}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v5

    iput v5, v4, Lio/github/ybshayu/ns/data/DataHub$Lane;->type:I

    .line 300
    const-string v5, "drive_way_lane_Back_icon"

    const-string v7, "-1"

    invoke-virtual {v3, v5, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 302
    :try_start_1
    invoke-virtual {v5}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v5

    iput v5, v4, Lio/github/ybshayu/ns/data/DataHub$Lane;->backIcon:I
    :try_end_1
    .catch Ljava/lang/NumberFormatException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 305
    goto :goto_1

    .line 303
    :catch_0
    move-exception v5

    .line 304
    :try_start_2
    iput v6, v4, Lio/github/ybshayu/ns/data/DataHub$Lane;->backIcon:I

    .line 306
    :goto_1
    const-string v5, "trafficLaneAdvised"

    invoke-virtual {v3, v5, v1}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v3

    iput-boolean v3, v4, Lio/github/ybshayu/ns/data/DataHub$Lane;->advised:Z

    .line 307
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v5

    iput-wide v5, v4, Lio/github/ybshayu/ns/data/DataHub$Lane;->updatedMs:J

    .line 308
    aput-object v4, v0, v2

    .line 293
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 311
    :cond_2
    new-instance p1, Lio/github/ybshayu/ns/recv/ANaviReceiver$1;

    invoke-direct {p1, p0}, Lio/github/ybshayu/ns/recv/ANaviReceiver$1;-><init>(Lio/github/ybshayu/ns/recv/ANaviReceiver;)V

    invoke-static {v0, p1}, Ljava/util/Arrays;->sort([Ljava/lang/Object;Ljava/util/Comparator;)V

    .line 316
    iget-object p1, p0, Lio/github/ybshayu/ns/recv/ANaviReceiver;->hub:Lio/github/ybshayu/ns/data/DataHub;

    invoke-virtual {p1, v0}, Lio/github/ybshayu/ns/data/DataHub;->updateLanes([Lio/github/ybshayu/ns/data/DataHub$Lane;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 319
    goto :goto_2

    .line 317
    :catchall_0
    move-exception p1

    .line 318
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "lane parse: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "ANavi"

    invoke-static {v0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 320
    :goto_2
    return-void
.end method

.method private parseTmc(Ljava/lang/String;)V
    .locals 13

    .line 211
    if-eqz p1, :cond_7

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_0

    goto/16 :goto_4

    .line 212
    :cond_0
    iget-boolean v0, p0, Lio/github/ybshayu/ns/recv/ANaviReceiver;->tmcRawLogged:Z

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-nez v0, :cond_2

    .line 214
    iput-boolean v1, p0, Lio/github/ybshayu/ns/recv/ANaviReceiver;->tmcRawLogged:Z

    .line 215
    iget-object v0, p0, Lio/github/ybshayu/ns/recv/ANaviReceiver;->hub:Lio/github/ybshayu/ns/data/DataHub;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "\u539f\u59cb "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v4

    const/16 v5, 0x190

    if-le v4, v5, :cond_1

    .line 216
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, v2, v5}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, "\u2026"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    goto :goto_0

    :cond_1
    move-object v4, p1

    :goto_0
    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 215
    const-string v4, "TMC"

    invoke-virtual {v0, v4, v3}, Lio/github/ybshayu/ns/data/DataHub;->logPublic(Ljava/lang/String;Ljava/lang/String;)V

    .line 219
    :cond_2
    :try_start_0
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0, p1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 220
    const/4 p1, 0x2

    new-array v3, p1, [Ljava/lang/String;

    const-string v4, "tmc_segment_enabled"

    aput-object v4, v3, v2

    const-string v4, "tmcSegmentEnabled"

    aput-object v4, v3, v1

    invoke-static {v0, v1, v3}, Lio/github/ybshayu/ns/recv/ANaviReceiver;->optBool(Lorg/json/JSONObject;Z[Ljava/lang/String;)Z

    move-result v6

    .line 222
    new-array v3, p1, [Ljava/lang/String;

    const-string v4, "finish_distance"

    aput-object v4, v3, v2

    const-string v4, "finishDistance"

    aput-object v4, v3, v1

    const/4 v4, -0x1

    invoke-static {v0, v4, v3}, Lio/github/ybshayu/ns/recv/ANaviReceiver;->optInt(Lorg/json/JSONObject;I[Ljava/lang/String;)I

    move-result v7

    .line 223
    new-array v3, p1, [Ljava/lang/String;

    const-string v5, "residual_distance"

    aput-object v5, v3, v2

    const-string v5, "residualDistance"

    aput-object v5, v3, v1

    invoke-static {v0, v4, v3}, Lio/github/ybshayu/ns/recv/ANaviReceiver;->optInt(Lorg/json/JSONObject;I[Ljava/lang/String;)I

    move-result v8

    .line 224
    new-array v3, p1, [Ljava/lang/String;

    const-string v5, "total_distance"

    aput-object v5, v3, v2

    const-string v5, "totalDistance"

    aput-object v5, v3, v1

    invoke-static {v0, v4, v3}, Lio/github/ybshayu/ns/recv/ANaviReceiver;->optInt(Lorg/json/JSONObject;I[Ljava/lang/String;)I

    move-result v9

    .line 225
    new-array v3, v2, [Lio/github/ybshayu/ns/data/DataHub$TmcSeg;

    .line 226
    if-eqz v6, :cond_6

    .line 227
    const-string v4, "tmc_info"

    invoke-virtual {v0, v4}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v4

    .line 228
    if-nez v4, :cond_3

    const-string v4, "tmcInfo"

    invoke-virtual {v0, v4}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v4

    .line 229
    :cond_3
    if-eqz v4, :cond_6

    .line 230
    invoke-virtual {v4}, Lorg/json/JSONArray;->length()I

    move-result v0

    new-array v0, v0, [Lio/github/ybshayu/ns/data/DataHub$TmcSeg;

    .line 231
    const/4 v3, 0x0

    :goto_1
    invoke-virtual {v4}, Lorg/json/JSONArray;->length()I

    move-result v5

    if-ge v3, v5, :cond_5

    .line 232
    invoke-virtual {v4, v3}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v5

    .line 233
    new-instance v10, Lio/github/ybshayu/ns/data/DataHub$TmcSeg;

    invoke-direct {v10}, Lio/github/ybshayu/ns/data/DataHub$TmcSeg;-><init>()V

    .line 234
    if-eqz v5, :cond_4

    .line 235
    new-array v11, p1, [Ljava/lang/String;

    const-string v12, "tmc_segment_distance"

    aput-object v12, v11, v2

    const-string v12, "tmcSegmentDistance"

    aput-object v12, v11, v1

    invoke-static {v5, v2, v11}, Lio/github/ybshayu/ns/recv/ANaviReceiver;->optInt(Lorg/json/JSONObject;I[Ljava/lang/String;)I

    move-result v11

    iput v11, v10, Lio/github/ybshayu/ns/data/DataHub$TmcSeg;->distance:I

    .line 237
    new-array v11, p1, [Ljava/lang/String;

    const-string v12, "tmc_segment_percent"

    aput-object v12, v11, v2

    const-string v12, "tmcSegmentPercent"

    aput-object v12, v11, v1

    invoke-static {v5, v2, v11}, Lio/github/ybshayu/ns/recv/ANaviReceiver;->optInt(Lorg/json/JSONObject;I[Ljava/lang/String;)I

    move-result v11

    iput v11, v10, Lio/github/ybshayu/ns/data/DataHub$TmcSeg;->percent:I

    .line 239
    const/4 v11, 0x3

    new-array v11, v11, [Ljava/lang/String;

    const-string v12, "tmc_status"

    aput-object v12, v11, v2

    const-string v12, "tmcStatus"

    aput-object v12, v11, v1

    const-string v12, "tmc_segment_status"

    aput-object v12, v11, p1

    invoke-static {v5, v2, v11}, Lio/github/ybshayu/ns/recv/ANaviReceiver;->optInt(Lorg/json/JSONObject;I[Ljava/lang/String;)I

    move-result v11

    iput v11, v10, Lio/github/ybshayu/ns/data/DataHub$TmcSeg;->status:I

    .line 241
    new-array v11, p1, [Ljava/lang/String;

    const-string v12, "tmc_segment_number"

    aput-object v12, v11, v2

    const-string v12, "tmcSegmentNumber"

    aput-object v12, v11, v1

    invoke-static {v5, v2, v11}, Lio/github/ybshayu/ns/recv/ANaviReceiver;->optInt(Lorg/json/JSONObject;I[Ljava/lang/String;)I

    move-result v5

    iput v5, v10, Lio/github/ybshayu/ns/data/DataHub$TmcSeg;->number:I

    .line 244
    :cond_4
    aput-object v10, v0, v3

    .line 231
    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    :cond_5
    move-object v10, v0

    goto :goto_2

    .line 248
    :cond_6
    move-object v10, v3

    :goto_2
    iget-object v5, p0, Lio/github/ybshayu/ns/recv/ANaviReceiver;->hub:Lio/github/ybshayu/ns/data/DataHub;

    invoke-virtual/range {v5 .. v10}, Lio/github/ybshayu/ns/data/DataHub;->updateTmc(ZIII[Lio/github/ybshayu/ns/data/DataHub$TmcSeg;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 251
    goto :goto_3

    .line 249
    :catchall_0
    move-exception p1

    .line 250
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "tmc parse: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "ANavi"

    invoke-static {v0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 252
    :goto_3
    return-void

    .line 211
    :cond_7
    :goto_4
    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 27

    .line 72
    move-object/from16 v0, p0

    move-object/from16 v1, p2

    if-nez v1, :cond_0

    return-void

    .line 73
    :cond_0
    const-string v2, "KEY_TYPE"

    const/4 v3, -0x1

    invoke-virtual {v1, v2, v3}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v2

    .line 74
    iget-object v4, v0, Lio/github/ybshayu/ns/recv/ANaviReceiver;->hub:Lio/github/ybshayu/ns/data/DataHub;

    invoke-virtual {v4, v2}, Lio/github/ybshayu/ns/data/DataHub;->countKeyType(I)V

    .line 75
    const v4, 0xeaa9

    const-string v5, "\u539f\u59cb "

    const/4 v6, 0x0

    if-ne v2, v4, :cond_2

    .line 78
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v7

    .line 79
    iget-wide v9, v0, Lio/github/ybshayu/ns/recv/ANaviReceiver;->lastTlRawAt:J

    sub-long v9, v7, v9

    const-wide/16 v11, 0x1388

    cmp-long v2, v9, v11

    if-lez v2, :cond_1

    .line 80
    iput-wide v7, v0, Lio/github/ybshayu/ns/recv/ANaviReceiver;->lastTlRawAt:J

    .line 81
    iget-object v2, v0, Lio/github/ybshayu/ns/recv/ANaviReceiver;->hub:Lio/github/ybshayu/ns/data/DataHub;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static/range {p2 .. p2}, Lio/github/ybshayu/ns/recv/ANaviReceiver;->dumpExtras(Landroid/content/Intent;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    const-string v5, "TL"

    invoke-virtual {v2, v5, v4}, Lio/github/ybshayu/ns/data/DataHub;->logPublic(Ljava/lang/String;Ljava/lang/String;)V

    .line 86
    :cond_1
    iget-object v7, v0, Lio/github/ybshayu/ns/recv/ANaviReceiver;->hub:Lio/github/ybshayu/ns/data/DataHub;

    .line 87
    const-string v2, "trafficLightStatus"

    invoke-static {v1, v2, v3}, Lio/github/ybshayu/ns/recv/ANaviReceiver;->intExtra(Landroid/content/Intent;Ljava/lang/String;I)I

    move-result v8

    .line 88
    const-string v2, "redLightCountDownSeconds"

    invoke-static {v1, v2, v6}, Lio/github/ybshayu/ns/recv/ANaviReceiver;->intExtra(Landroid/content/Intent;Ljava/lang/String;I)I

    move-result v9

    .line 89
    const-string v2, "greenLightLastSecond"

    invoke-static {v1, v2, v6}, Lio/github/ybshayu/ns/recv/ANaviReceiver;->intExtra(Landroid/content/Intent;Ljava/lang/String;I)I

    move-result v10

    .line 90
    const-string v2, "dir"

    invoke-static {v1, v2, v6}, Lio/github/ybshayu/ns/recv/ANaviReceiver;->intExtra(Landroid/content/Intent;Ljava/lang/String;I)I

    move-result v11

    .line 91
    const-string v2, "waitRound"

    invoke-static {v1, v2, v6}, Lio/github/ybshayu/ns/recv/ANaviReceiver;->intExtra(Landroid/content/Intent;Ljava/lang/String;I)I

    move-result v12

    .line 86
    invoke-virtual/range {v7 .. v12}, Lio/github/ybshayu/ns/data/DataHub;->updateTrafficLight(IIIII)V

    .line 92
    goto/16 :goto_5

    :cond_2
    const/16 v4, 0x2711

    if-ne v2, v4, :cond_a

    .line 97
    const-string v2, "NEXT_SEG_REMAIN_DIS"

    invoke-static {v1, v2, v3}, Lio/github/ybshayu/ns/recv/ANaviReceiver;->intExtra(Landroid/content/Intent;Ljava/lang/String;I)I

    move-result v2

    .line 98
    const-string v4, "SEG_REMAIN_DIS"

    invoke-static {v1, v4, v3}, Lio/github/ybshayu/ns/recv/ANaviReceiver;->intExtra(Landroid/content/Intent;Ljava/lang/String;I)I

    move-result v4

    .line 99
    if-gtz v2, :cond_3

    if-lez v4, :cond_3

    move v14, v4

    goto :goto_0

    .line 101
    :cond_3
    move v14, v2

    :goto_0
    const-string v2, "ICON"

    invoke-static {v1, v2, v3}, Lio/github/ybshayu/ns/recv/ANaviReceiver;->intExtra(Landroid/content/Intent;Ljava/lang/String;I)I

    move-result v2

    .line 102
    const-string v4, "NEW_ICON"

    invoke-static {v1, v4, v3}, Lio/github/ybshayu/ns/recv/ANaviReceiver;->intExtra(Landroid/content/Intent;Ljava/lang/String;I)I

    move-result v4

    .line 103
    const/4 v5, 0x5

    const/4 v7, 0x4

    const/16 v8, 0x42

    const/16 v9, 0x41

    if-ne v2, v9, :cond_4

    const/4 v11, 0x4

    goto :goto_1

    :cond_4
    if-ne v2, v8, :cond_5

    const/4 v11, 0x5

    goto :goto_1

    :cond_5
    move v11, v2

    .line 104
    :goto_1
    if-ne v4, v9, :cond_6

    const/4 v12, 0x4

    goto :goto_2

    :cond_6
    if-ne v4, v8, :cond_7

    const/4 v12, 0x5

    goto :goto_2

    :cond_7
    move v12, v4

    .line 106
    :goto_2
    const-string v2, "CAMERA_SPEED"

    invoke-static {v1, v2, v3}, Lio/github/ybshayu/ns/recv/ANaviReceiver;->intExtra(Landroid/content/Intent;Ljava/lang/String;I)I

    move-result v2

    .line 107
    const/16 v4, 0x14

    if-ge v2, v4, :cond_8

    const/16 v21, -0x1

    goto :goto_3

    :cond_8
    move/from16 v21, v2

    .line 110
    :goto_3
    const-string v2, "CAR_LATITUDE"

    const-wide/high16 v4, 0x7ff8000000000000L    # Double.NaN

    invoke-static {v1, v2, v4, v5}, Lio/github/ybshayu/ns/recv/ANaviReceiver;->doubleExtra(Landroid/content/Intent;Ljava/lang/String;D)D

    move-result-wide v7

    .line 111
    const-string v2, "CAR_LONGITUDE"

    invoke-static {v1, v2, v4, v5}, Lio/github/ybshayu/ns/recv/ANaviReceiver;->doubleExtra(Landroid/content/Intent;Ljava/lang/String;D)D

    move-result-wide v4

    .line 112
    invoke-static {v7, v8}, Ljava/lang/Double;->isNaN(D)Z

    move-result v2

    if-nez v2, :cond_9

    invoke-static {v4, v5}, Ljava/lang/Double;->isNaN(D)Z

    move-result v2

    if-nez v2, :cond_9

    .line 113
    iget-object v2, v0, Lio/github/ybshayu/ns/recv/ANaviReceiver;->hub:Lio/github/ybshayu/ns/data/DataHub;

    invoke-virtual {v2, v7, v8, v4, v5}, Lio/github/ybshayu/ns/data/DataHub;->updateCarPosition(DD)V

    .line 115
    :cond_9
    iget-object v7, v0, Lio/github/ybshayu/ns/recv/ANaviReceiver;->hub:Lio/github/ybshayu/ns/data/DataHub;

    .line 116
    const-string v2, "CUR_ROAD_NAME"

    invoke-virtual {v1, v2}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    .line 117
    const-string v2, "NEXT_ROAD_NAME"

    invoke-virtual {v1, v2}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    .line 118
    const-string v2, "NEXT_NEXT_ROAD_NAME"

    invoke-virtual {v1, v2}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    .line 121
    const-string v2, "NEXT_NEXT_TURN_ICON"

    invoke-static {v1, v2, v3}, Lio/github/ybshayu/ns/recv/ANaviReceiver;->intExtra(Landroid/content/Intent;Ljava/lang/String;I)I

    move-result v13

    .line 123
    const-string v2, "NEXT_SEG_REMAIN_TIME"

    invoke-static {v1, v2, v3}, Lio/github/ybshayu/ns/recv/ANaviReceiver;->intExtra(Landroid/content/Intent;Ljava/lang/String;I)I

    move-result v15

    .line 124
    const-string v2, "ROUTE_REMAIN_DIS"

    invoke-static {v1, v2, v3}, Lio/github/ybshayu/ns/recv/ANaviReceiver;->intExtra(Landroid/content/Intent;Ljava/lang/String;I)I

    move-result v16

    .line 125
    const-string v2, "ROUTE_REMAIN_TIME"

    invoke-static {v1, v2, v3}, Lio/github/ybshayu/ns/recv/ANaviReceiver;->intExtra(Landroid/content/Intent;Ljava/lang/String;I)I

    move-result v17

    .line 126
    const-string v2, "LIMITED_SPEED"

    invoke-static {v1, v2, v6}, Lio/github/ybshayu/ns/recv/ANaviReceiver;->intExtra(Landroid/content/Intent;Ljava/lang/String;I)I

    move-result v18

    .line 127
    const-string v2, "CAMERA_DIST"

    invoke-static {v1, v2, v3}, Lio/github/ybshayu/ns/recv/ANaviReceiver;->intExtra(Landroid/content/Intent;Ljava/lang/String;I)I

    move-result v19

    .line 128
    const-string v2, "CAMERA_TYPE"

    invoke-static {v1, v2, v3}, Lio/github/ybshayu/ns/recv/ANaviReceiver;->intExtra(Landroid/content/Intent;Ljava/lang/String;I)I

    move-result v20

    .line 130
    const-string v2, "CUR_SPEED"

    invoke-static {v1, v2, v3}, Lio/github/ybshayu/ns/recv/ANaviReceiver;->intExtra(Landroid/content/Intent;Ljava/lang/String;I)I

    move-result v22

    .line 131
    const-string v2, "CAR_DIRECTION"

    invoke-static {v1, v2, v3}, Lio/github/ybshayu/ns/recv/ANaviReceiver;->intExtra(Landroid/content/Intent;Ljava/lang/String;I)I

    move-result v23

    .line 132
    const-string v2, "ROUTE_ALL_DIS"

    invoke-static {v1, v2, v3}, Lio/github/ybshayu/ns/recv/ANaviReceiver;->intExtra(Landroid/content/Intent;Ljava/lang/String;I)I

    move-result v24

    .line 133
    const-string v2, "ROUTE_ALL_TIME"

    invoke-static {v1, v2, v3}, Lio/github/ybshayu/ns/recv/ANaviReceiver;->intExtra(Landroid/content/Intent;Ljava/lang/String;I)I

    move-result v25

    .line 134
    const-string v2, "ROUNG_ABOUT_NUM"

    invoke-static {v1, v2, v6}, Lio/github/ybshayu/ns/recv/ANaviReceiver;->intExtra(Landroid/content/Intent;Ljava/lang/String;I)I

    move-result v26

    .line 115
    invoke-virtual/range {v7 .. v26}, Lio/github/ybshayu/ns/data/DataHub;->updateGuide(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IIIIIIIIIIIIIIII)V

    .line 135
    goto/16 :goto_5

    :cond_a
    const/16 v4, 0x32d4

    if-ne v2, v4, :cond_e

    .line 138
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v2

    .line 139
    iget-wide v7, v0, Lio/github/ybshayu/ns/recv/ANaviReceiver;->lastLaneRawAt:J

    sub-long v7, v2, v7

    const-wide/16 v9, 0x2710

    const-string v4, "EXTRA_DRIVE_WAY"

    cmp-long v11, v7, v9

    if-lez v11, :cond_d

    .line 140
    iput-wide v2, v0, Lio/github/ybshayu/ns/recv/ANaviReceiver;->lastLaneRawAt:J

    .line 141
    invoke-virtual {v1, v4}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 142
    iget-object v3, v0, Lio/github/ybshayu/ns/recv/ANaviReceiver;->hub:Lio/github/ybshayu/ns/data/DataHub;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-nez v2, :cond_b

    const-string v2, "null"

    goto :goto_4

    .line 143
    :cond_b
    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v5

    const/16 v8, 0x190

    if-le v5, v8, :cond_c

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v6, v8}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ".."

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    goto :goto_4

    .line 144
    :cond_c
    nop

    :goto_4
    invoke-virtual {v7, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 142
    const-string v5, "LANE"

    invoke-virtual {v3, v5, v2}, Lio/github/ybshayu/ns/data/DataHub;->logPublic(Ljava/lang/String;Ljava/lang/String;)V

    .line 146
    :cond_d
    invoke-virtual {v1, v4}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Lio/github/ybshayu/ns/recv/ANaviReceiver;->parseLanes(Ljava/lang/String;)V

    .line 147
    goto :goto_5

    :cond_e
    const/16 v4, 0x32d3

    if-ne v2, v4, :cond_f

    .line 148
    const-string v2, "EXTRA_TMC_SEGMENT"

    invoke-virtual {v1, v2}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Lio/github/ybshayu/ns/recv/ANaviReceiver;->parseTmc(Ljava/lang/String;)V

    goto :goto_5

    .line 149
    :cond_f
    const v4, 0xea75

    if-ne v2, v4, :cond_10

    .line 150
    iget-object v2, v0, Lio/github/ybshayu/ns/recv/ANaviReceiver;->hub:Lio/github/ybshayu/ns/data/DataHub;

    const-string v3, "curRoadName"

    invoke-virtual {v1, v3}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Lio/github/ybshayu/ns/data/DataHub;->updateCruiseRoad(Ljava/lang/String;)V

    goto :goto_5

    .line 151
    :cond_10
    const/16 v4, 0x2723

    if-ne v2, v4, :cond_11

    .line 152
    iget-object v2, v0, Lio/github/ybshayu/ns/recv/ANaviReceiver;->hub:Lio/github/ybshayu/ns/data/DataHub;

    const-string v4, "EXTRA_STATE"

    invoke-static {v1, v4, v3}, Lio/github/ybshayu/ns/recv/ANaviReceiver;->intExtra(Landroid/content/Intent;Ljava/lang/String;I)I

    move-result v1

    invoke-virtual {v2, v1}, Lio/github/ybshayu/ns/data/DataHub;->updateAmapState(I)V

    .line 154
    :cond_11
    :goto_5
    return-void
.end method
