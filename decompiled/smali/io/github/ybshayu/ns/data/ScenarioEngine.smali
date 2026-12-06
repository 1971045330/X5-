.class public final Lio/github/ybshayu/ns/data/ScenarioEngine;
.super Ljava/lang/Object;
.source "ScenarioEngine.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lio/github/ybshayu/ns/data/ScenarioEngine$Ui;
    }
.end annotation


# static fields
.field public static final COUNT:I = 0x6

.field private static final OVERSPEED_GAP_MS:J = 0xea60L

.field private static final PARK_PAUSE_MS:J = 0xea60L

.field public static final SCN_BT_ALERT:I = 0x4

.field public static final SCN_GO_HOME:I = 0x1

.field public static final SCN_NIGHT:I = 0x2

.field public static final SCN_OVERSPEED:I = 0x5

.field public static final SCN_PARK_PAUSE:I = 0x3

.field public static final SCN_WELCOME:I = 0x0

.field private static final WELCOME_GAP_MS:J = 0x927c0L


# instance fields
.field private accOffSince:J

.field private accWasOn:Z

.field private btWasConnected:Z

.field private lastOverspeedMs:J

.field private lastWelcomeMs:J

.field private parkSinceMs:J

.field private parkedPaused:Z

.field private final prefs:Lio/github/ybshayu/ns/data/Prefs;

.field private final ui:Lio/github/ybshayu/ns/data/ScenarioEngine$Ui;

.field private welcomed:Z

.field private wentHome:Z


# direct methods
.method public constructor <init>(Lio/github/ybshayu/ns/data/Prefs;Lio/github/ybshayu/ns/data/ScenarioEngine$Ui;)V
    .locals 2

    .line 77
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 69
    const-wide/32 v0, -0x927c0

    iput-wide v0, p0, Lio/github/ybshayu/ns/data/ScenarioEngine;->lastWelcomeMs:J

    .line 78
    iput-object p1, p0, Lio/github/ybshayu/ns/data/ScenarioEngine;->prefs:Lio/github/ybshayu/ns/data/Prefs;

    .line 79
    iput-object p2, p0, Lio/github/ybshayu/ns/data/ScenarioEngine;->ui:Lio/github/ybshayu/ns/data/ScenarioEngine$Ui;

    .line 80
    return-void
.end method

.method private on(I)Z
    .locals 1

    .line 83
    iget-object v0, p0, Lio/github/ybshayu/ns/data/ScenarioEngine;->prefs:Lio/github/ybshayu/ns/data/Prefs;

    invoke-virtual {v0, p1}, Lio/github/ybshayu/ns/data/Prefs;->getScenario(I)Z

    move-result p1

    return p1
.end method


# virtual methods
.method public onTick(Lio/github/ybshayu/ns/data/DataHub;)V
    .locals 14

    .line 88
    iget-object v0, p1, Lio/github/ybshayu/ns/data/DataHub;->car:Lio/github/ybshayu/ns/data/DataHub$Car;

    .line 94
    iget-boolean v1, v0, Lio/github/ybshayu/ns/data/DataHub$Car;->acc:Z

    const-wide/16 v2, 0x0

    const/4 v4, 0x0

    if-nez v1, :cond_2

    .line 95
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    .line 96
    iget-wide v5, p0, Lio/github/ybshayu/ns/data/ScenarioEngine;->accOffSince:J

    cmp-long p1, v5, v2

    if-nez p1, :cond_0

    iput-wide v0, p0, Lio/github/ybshayu/ns/data/ScenarioEngine;->accOffSince:J

    .line 97
    :cond_0
    iget-wide v5, p0, Lio/github/ybshayu/ns/data/ScenarioEngine;->accOffSince:J

    sub-long/2addr v0, v5

    const-wide/16 v5, 0x1388

    cmp-long p1, v0, v5

    if-ltz p1, :cond_1

    .line 98
    iput-boolean v4, p0, Lio/github/ybshayu/ns/data/ScenarioEngine;->accWasOn:Z

    .line 99
    iput-boolean v4, p0, Lio/github/ybshayu/ns/data/ScenarioEngine;->welcomed:Z

    .line 100
    iput-boolean v4, p0, Lio/github/ybshayu/ns/data/ScenarioEngine;->wentHome:Z

    .line 101
    iput-wide v2, p0, Lio/github/ybshayu/ns/data/ScenarioEngine;->parkSinceMs:J

    .line 102
    iput-boolean v4, p0, Lio/github/ybshayu/ns/data/ScenarioEngine;->parkedPaused:Z

    .line 104
    :cond_1
    return-void

    .line 106
    :cond_2
    iput-wide v2, p0, Lio/github/ybshayu/ns/data/ScenarioEngine;->accOffSince:J

    .line 107
    iget-boolean v1, p0, Lio/github/ybshayu/ns/data/ScenarioEngine;->accWasOn:Z

    .line 108
    const/4 v5, 0x1

    xor-int/2addr v1, v5

    iput-boolean v5, p0, Lio/github/ybshayu/ns/data/ScenarioEngine;->accWasOn:Z

    .line 111
    invoke-direct {p0, v4}, Lio/github/ybshayu/ns/data/ScenarioEngine;->on(I)Z

    move-result v6

    const/16 v7, 0xb

    if-eqz v6, :cond_8

    if-eqz v1, :cond_8

    iget-boolean v6, p0, Lio/github/ybshayu/ns/data/ScenarioEngine;->welcomed:Z

    if-nez v6, :cond_8

    .line 112
    iput-boolean v5, p0, Lio/github/ybshayu/ns/data/ScenarioEngine;->welcomed:Z

    .line 113
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v8

    .line 114
    iget-wide v10, p0, Lio/github/ybshayu/ns/data/ScenarioEngine;->lastWelcomeMs:J

    sub-long v10, v8, v10

    const-wide/32 v12, 0x927c0

    cmp-long v6, v10, v12

    if-gez v6, :cond_3

    .line 115
    iget-object v6, p0, Lio/github/ybshayu/ns/data/ScenarioEngine;->ui:Lio/github/ybshayu/ns/data/ScenarioEngine$Ui;

    const-string v8, "SCN \u4e0a\u8f66\u95ee\u5019 \u2192 \u8df3\u8fc7\uff0810 \u5206\u949f\u5185\u5df2\u95ee\u5019\u8fc7\uff09"

    invoke-interface {v6, v8}, Lio/github/ybshayu/ns/data/ScenarioEngine$Ui;->log(Ljava/lang/String;)V

    goto :goto_1

    .line 117
    :cond_3
    iput-wide v8, p0, Lio/github/ybshayu/ns/data/ScenarioEngine;->lastWelcomeMs:J

    .line 118
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v6

    invoke-virtual {v6, v7}, Ljava/util/Calendar;->get(I)I

    move-result v6

    .line 119
    const/4 v8, 0x6

    if-ge v6, v8, :cond_4

    const-string v6, "\u51cc\u6668\u597d"

    goto :goto_0

    :cond_4
    if-ge v6, v7, :cond_5

    const-string v6, "\u65e9\u4e0a\u597d"

    goto :goto_0

    :cond_5
    const/16 v8, 0xe

    if-ge v6, v8, :cond_6

    const-string v6, "\u4e2d\u5348\u597d"

    goto :goto_0

    .line 120
    :cond_6
    const/16 v8, 0x12

    if-ge v6, v8, :cond_7

    const-string v6, "\u4e0b\u5348\u597d"

    goto :goto_0

    :cond_7
    const-string v6, "\u665a\u4e0a\u597d"

    .line 121
    :goto_0
    iget-object v8, p0, Lio/github/ybshayu/ns/data/ScenarioEngine;->ui:Lio/github/ybshayu/ns/data/ScenarioEngine$Ui;

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v9, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v10, "\uff0c\u6b22\u8fce\u4e0a\u8f66"

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-interface {v8, v9}, Lio/github/ybshayu/ns/data/ScenarioEngine$Ui;->toastBig(Ljava/lang/String;)V

    .line 122
    iget-object v8, p0, Lio/github/ybshayu/ns/data/ScenarioEngine;->ui:Lio/github/ybshayu/ns/data/ScenarioEngine$Ui;

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "SCN \u4e0a\u8f66\u95ee\u5019 \u2192 "

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-interface {v8, v6}, Lio/github/ybshayu/ns/data/ScenarioEngine$Ui;->log(Ljava/lang/String;)V

    .line 129
    :cond_8
    :goto_1
    invoke-direct {p0, v5}, Lio/github/ybshayu/ns/data/ScenarioEngine;->on(I)Z

    move-result v6

    if-eqz v6, :cond_a

    if-eqz v1, :cond_a

    iget-boolean v1, p0, Lio/github/ybshayu/ns/data/ScenarioEngine;->wentHome:Z

    if-nez v1, :cond_a

    .line 130
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v1

    .line 131
    const/4 v6, 0x7

    invoke-virtual {v1, v6}, Ljava/util/Calendar;->get(I)I

    move-result v8

    .line 132
    if-eq v8, v6, :cond_9

    if-eq v8, v5, :cond_9

    const/4 v6, 0x1

    goto :goto_2

    :cond_9
    const/4 v6, 0x0

    .line 133
    :goto_2
    invoke-virtual {v1, v7}, Ljava/util/Calendar;->get(I)I

    move-result v1

    .line 134
    if-eqz v6, :cond_a

    const/16 v6, 0x11

    if-lt v1, v6, :cond_a

    const/16 v6, 0x14

    if-ge v1, v6, :cond_a

    .line 135
    iput-boolean v5, p0, Lio/github/ybshayu/ns/data/ScenarioEngine;->wentHome:Z

    .line 136
    iget-object v1, p0, Lio/github/ybshayu/ns/data/ScenarioEngine;->ui:Lio/github/ybshayu/ns/data/ScenarioEngine$Ui;

    const-string v6, "\u4e0b\u73ed\u65f6\u95f4\uff0c\u9700\u8981\u5bfc\u822a\u8bf7\u70b9\u300c\u56de\u5bb6\u300d"

    invoke-interface {v1, v6}, Lio/github/ybshayu/ns/data/ScenarioEngine$Ui;->toast(Ljava/lang/String;)V

    .line 137
    iget-object v1, p0, Lio/github/ybshayu/ns/data/ScenarioEngine;->ui:Lio/github/ybshayu/ns/data/ScenarioEngine$Ui;

    const-string v6, "SCN \u4e0b\u73ed\u56de\u5bb6 \u2192 \u63d0\u793a\uff08\u4e0d\u81ea\u52a8\u6253\u5f00\u9ad8\u5fb7\uff09"

    invoke-interface {v1, v6}, Lio/github/ybshayu/ns/data/ScenarioEngine$Ui;->log(Ljava/lang/String;)V

    .line 142
    :cond_a
    iget v1, v0, Lio/github/ybshayu/ns/data/DataHub$Car;->parkState:I

    if-eq v1, v5, :cond_c

    iget v1, v0, Lio/github/ybshayu/ns/data/DataHub$Car;->speed:I

    if-nez v1, :cond_b

    iget-boolean v0, v0, Lio/github/ybshayu/ns/data/DataHub$Car;->acc:Z

    if-eqz v0, :cond_b

    iget-object v0, p1, Lio/github/ybshayu/ns/data/DataHub;->guide:Lio/github/ybshayu/ns/data/DataHub$Guide;

    invoke-virtual {v0}, Lio/github/ybshayu/ns/data/DataHub$Guide;->fresh()Z

    move-result v0

    if-nez v0, :cond_b

    goto :goto_3

    :cond_b
    const/4 v0, 0x0

    goto :goto_4

    :cond_c
    :goto_3
    const/4 v0, 0x1

    .line 143
    :goto_4
    const/4 v1, 0x3

    invoke-direct {p0, v1}, Lio/github/ybshayu/ns/data/ScenarioEngine;->on(I)Z

    move-result v1

    const-wide/32 v6, 0xea60

    if-eqz v1, :cond_e

    if-eqz v0, :cond_e

    iget-object v1, p1, Lio/github/ybshayu/ns/data/DataHub;->music:Lio/github/ybshayu/ns/data/DataHub$Music;

    iget-boolean v1, v1, Lio/github/ybshayu/ns/data/DataHub$Music;->playing:Z

    if-eqz v1, :cond_e

    .line 144
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    .line 145
    iget-wide v8, p0, Lio/github/ybshayu/ns/data/ScenarioEngine;->parkSinceMs:J

    cmp-long v10, v8, v2

    if-nez v10, :cond_d

    iput-wide v0, p0, Lio/github/ybshayu/ns/data/ScenarioEngine;->parkSinceMs:J

    goto :goto_5

    .line 146
    :cond_d
    iget-boolean v2, p0, Lio/github/ybshayu/ns/data/ScenarioEngine;->parkedPaused:Z

    if-nez v2, :cond_f

    sub-long/2addr v0, v8

    cmp-long v2, v0, v6

    if-ltz v2, :cond_f

    .line 147
    iput-boolean v5, p0, Lio/github/ybshayu/ns/data/ScenarioEngine;->parkedPaused:Z

    .line 148
    iget-object v0, p0, Lio/github/ybshayu/ns/data/ScenarioEngine;->ui:Lio/github/ybshayu/ns/data/ScenarioEngine$Ui;

    invoke-interface {v0}, Lio/github/ybshayu/ns/data/ScenarioEngine$Ui;->pauseMusic()V

    .line 149
    iget-object v0, p0, Lio/github/ybshayu/ns/data/ScenarioEngine;->ui:Lio/github/ybshayu/ns/data/ScenarioEngine$Ui;

    const-string v1, "\u505c\u8f66\u8d85\u8fc7 1 \u5206\u949f\uff0c\u97f3\u4e50\u5df2\u6682\u505c"

    invoke-interface {v0, v1}, Lio/github/ybshayu/ns/data/ScenarioEngine$Ui;->toast(Ljava/lang/String;)V

    .line 150
    iget-object v0, p0, Lio/github/ybshayu/ns/data/ScenarioEngine;->ui:Lio/github/ybshayu/ns/data/ScenarioEngine$Ui;

    const-string v1, "SCN \u505c\u8f66\u6682\u505c\u97f3\u4e50"

    invoke-interface {v0, v1}, Lio/github/ybshayu/ns/data/ScenarioEngine$Ui;->log(Ljava/lang/String;)V

    goto :goto_5

    .line 152
    :cond_e
    if-nez v0, :cond_f

    .line 153
    iput-wide v2, p0, Lio/github/ybshayu/ns/data/ScenarioEngine;->parkSinceMs:J

    .line 154
    iput-boolean v4, p0, Lio/github/ybshayu/ns/data/ScenarioEngine;->parkedPaused:Z

    goto :goto_6

    .line 152
    :cond_f
    :goto_5
    nop

    .line 158
    :goto_6
    iget-object v0, p1, Lio/github/ybshayu/ns/data/DataHub;->conn:Lio/github/ybshayu/ns/data/DataHub$Conn;

    iget-boolean v0, v0, Lio/github/ybshayu/ns/data/DataHub$Conn;->phoneConnected:Z

    if-nez v0, :cond_10

    invoke-virtual {p1}, Lio/github/ybshayu/ns/data/DataHub;->isBtMusicConnected()Z

    move-result v0

    if-eqz v0, :cond_11

    :cond_10
    const/4 v4, 0x1

    .line 159
    :cond_11
    const/4 v0, 0x4

    invoke-direct {p0, v0}, Lio/github/ybshayu/ns/data/ScenarioEngine;->on(I)Z

    move-result v0

    if-eqz v0, :cond_13

    if-eqz v4, :cond_13

    iget-boolean v0, p0, Lio/github/ybshayu/ns/data/ScenarioEngine;->btWasConnected:Z

    if-nez v0, :cond_13

    .line 161
    iget-object v0, p1, Lio/github/ybshayu/ns/data/DataHub;->conn:Lio/github/ybshayu/ns/data/DataHub$Conn;

    iget-boolean v0, v0, Lio/github/ybshayu/ns/data/DataHub$Conn;->phoneConnected:Z

    if-eqz v0, :cond_12

    iget-object v0, p1, Lio/github/ybshayu/ns/data/DataHub;->conn:Lio/github/ybshayu/ns/data/DataHub$Conn;

    iget-object v0, v0, Lio/github/ybshayu/ns/data/DataHub$Conn;->phoneName:Ljava/lang/String;

    if-eqz v0, :cond_12

    iget-object v0, p1, Lio/github/ybshayu/ns/data/DataHub;->conn:Lio/github/ybshayu/ns/data/DataHub$Conn;

    iget-object v0, v0, Lio/github/ybshayu/ns/data/DataHub$Conn;->phoneName:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_12

    iget-object v0, p1, Lio/github/ybshayu/ns/data/DataHub;->conn:Lio/github/ybshayu/ns/data/DataHub$Conn;

    iget-object v0, v0, Lio/github/ybshayu/ns/data/DataHub$Conn;->phoneName:Ljava/lang/String;

    goto :goto_7

    :cond_12
    const-string v0, "\u624b\u673a"

    .line 162
    :goto_7
    iget-object v1, p0, Lio/github/ybshayu/ns/data/ScenarioEngine;->ui:Lio/github/ybshayu/ns/data/ScenarioEngine$Ui;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, " \u5df2\u8fde\u63a5"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v1, v2}, Lio/github/ybshayu/ns/data/ScenarioEngine$Ui;->toast(Ljava/lang/String;)V

    .line 163
    iget-object v1, p0, Lio/github/ybshayu/ns/data/ScenarioEngine;->ui:Lio/github/ybshayu/ns/data/ScenarioEngine$Ui;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "SCN \u84dd\u7259\u8fde\u63a5\u63d0\u793a \u2192 "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-interface {v1, v0}, Lio/github/ybshayu/ns/data/ScenarioEngine$Ui;->log(Ljava/lang/String;)V

    .line 165
    :cond_13
    iput-boolean v4, p0, Lio/github/ybshayu/ns/data/ScenarioEngine;->btWasConnected:Z

    .line 170
    iget-object p1, p1, Lio/github/ybshayu/ns/data/DataHub;->guide:Lio/github/ybshayu/ns/data/DataHub$Guide;

    .line 171
    const/4 v0, 0x5

    invoke-direct {p0, v0}, Lio/github/ybshayu/ns/data/ScenarioEngine;->on(I)Z

    move-result v0

    if-eqz v0, :cond_14

    invoke-virtual {p1}, Lio/github/ybshayu/ns/data/DataHub$Guide;->fresh()Z

    move-result v0

    if-eqz v0, :cond_14

    iget v0, p1, Lio/github/ybshayu/ns/data/DataHub$Guide;->limitedSpeed:I

    if-lez v0, :cond_14

    iget v0, p1, Lio/github/ybshayu/ns/data/DataHub$Guide;->curSpeed:I

    iget v1, p1, Lio/github/ybshayu/ns/data/DataHub$Guide;->limitedSpeed:I

    if-le v0, v1, :cond_14

    .line 172
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    .line 173
    iget-wide v2, p0, Lio/github/ybshayu/ns/data/ScenarioEngine;->lastOverspeedMs:J

    sub-long v2, v0, v2

    cmp-long v4, v2, v6

    if-lez v4, :cond_14

    .line 174
    iput-wide v0, p0, Lio/github/ybshayu/ns/data/ScenarioEngine;->lastOverspeedMs:J

    .line 175
    iget-object v0, p0, Lio/github/ybshayu/ns/data/ScenarioEngine;->ui:Lio/github/ybshayu/ns/data/ScenarioEngine$Ui;

    invoke-interface {v0}, Lio/github/ybshayu/ns/data/ScenarioEngine$Ui;->flashOverspeed()V

    .line 176
    iget-object v0, p0, Lio/github/ybshayu/ns/data/ScenarioEngine;->ui:Lio/github/ybshayu/ns/data/ScenarioEngine$Ui;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "SCN \u8d85\u901f\u63d0\u9192 \u2192 \u9650\u901f"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p1, Lio/github/ybshayu/ns/data/DataHub$Guide;->limitedSpeed:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " \u5b9e\u9645"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget p1, p1, Lio/github/ybshayu/ns/data/DataHub$Guide;->curSpeed:I

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, "\uff08\u8fb9\u7f18\u7ea2\u5149\uff09"

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-interface {v0, p1}, Lio/github/ybshayu/ns/data/ScenarioEngine$Ui;->log(Ljava/lang/String;)V

    .line 180
    :cond_14
    return-void
.end method
