.class public Lio/github/ybshayu/ns/recv/A2dpMusicReceiver;
.super Landroid/content/BroadcastReceiver;
.source "A2dpMusicReceiver.java"


# static fields
.field public static final ACTION_METADATA:Ljava/lang/String; = "android.bluetooth.anw.action.A2DP_METADATA"

.field public static final ACTION_PLAYSTATUS:Ljava/lang/String; = "android.bluetooth.anw.action.A2DP_PLAYSTATUS"


# instance fields
.field private final hub:Lio/github/ybshayu/ns/data/DataHub;


# direct methods
.method public constructor <init>(Lio/github/ybshayu/ns/data/DataHub;)V
    .locals 0

    .line 27
    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    .line 28
    iput-object p1, p0, Lio/github/ybshayu/ns/recv/A2dpMusicReceiver;->hub:Lio/github/ybshayu/ns/data/DataHub;

    .line 29
    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 8

    .line 33
    if-nez p2, :cond_0

    return-void

    .line 34
    :cond_0
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object p1

    .line 35
    const-string v0, "android.bluetooth.anw.action.A2DP_METADATA"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_8

    .line 36
    const/4 p1, -0x1

    const-string v0, "Attribute_id"

    invoke-virtual {p2, v0, p1}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result p1

    .line 37
    const-string v0, "MetaData"

    if-ne p1, v1, :cond_2

    .line 38
    invoke-virtual {p2, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 39
    if-eqz p1, :cond_1

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p2

    if-lez p2, :cond_1

    iget-object p2, p0, Lio/github/ybshayu/ns/recv/A2dpMusicReceiver;->hub:Lio/github/ybshayu/ns/data/DataHub;

    invoke-virtual {p2, p1}, Lio/github/ybshayu/ns/data/DataHub;->updateLyricLine(Ljava/lang/String;)V

    .line 40
    :cond_1
    goto/16 :goto_2

    :cond_2
    const/4 v1, 0x2

    if-ne p1, v1, :cond_4

    .line 41
    invoke-virtual {p2, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 42
    if-eqz v3, :cond_3

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result p1

    if-lez p1, :cond_3

    iget-object v2, p0, Lio/github/ybshayu/ns/recv/A2dpMusicReceiver;->hub:Lio/github/ybshayu/ns/data/DataHub;

    const/4 v4, 0x0

    const/4 v5, 0x0

    const-wide/16 v6, 0x0

    invoke-virtual/range {v2 .. v7}, Lio/github/ybshayu/ns/data/DataHub;->updateTrack(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;J)V

    .line 43
    :cond_3
    goto :goto_2

    :cond_4
    const/4 v1, 0x3

    if-ne p1, v1, :cond_5

    .line 44
    invoke-virtual {p2, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 45
    if-eqz v5, :cond_7

    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result p1

    if-lez p1, :cond_7

    iget-object v2, p0, Lio/github/ybshayu/ns/recv/A2dpMusicReceiver;->hub:Lio/github/ybshayu/ns/data/DataHub;

    const/4 v3, 0x0

    const/4 v4, 0x0

    const-wide/16 v6, 0x0

    invoke-virtual/range {v2 .. v7}, Lio/github/ybshayu/ns/data/DataHub;->updateTrack(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;J)V

    goto :goto_0

    .line 46
    :cond_5
    const/4 v1, 0x7

    if-ne p1, v1, :cond_7

    .line 48
    :try_start_0
    invoke-virtual {p2, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 49
    if-eqz p1, :cond_6

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p2

    if-lez p2, :cond_6

    .line 50
    iget-object v0, p0, Lio/github/ybshayu/ns/recv/A2dpMusicReceiver;->hub:Lio/github/ybshayu/ns/data/DataHub;

    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v4

    invoke-virtual/range {v0 .. v5}, Lio/github/ybshayu/ns/data/DataHub;->updateTrack(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;J)V
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    .line 53
    :cond_6
    goto :goto_2

    .line 52
    :catch_0
    move-exception p1

    goto :goto_2

    .line 46
    :cond_7
    :goto_0
    goto :goto_2

    .line 55
    :cond_8
    const-string v0, "android.bluetooth.anw.action.A2DP_PLAYSTATUS"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_a

    .line 56
    iget-object p1, p0, Lio/github/ybshayu/ns/recv/A2dpMusicReceiver;->hub:Lio/github/ybshayu/ns/data/DataHub;

    const-string v0, "PlayStatus"

    const/4 v2, 0x0

    invoke-virtual {p2, v0, v2}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result p2

    if-ne p2, v1, :cond_9

    goto :goto_1

    :cond_9
    const/4 v1, 0x0

    :goto_1
    invoke-virtual {p1, v1}, Lio/github/ybshayu/ns/data/DataHub;->updatePlayStatus(Z)V

    goto :goto_3

    .line 55
    :cond_a
    :goto_2
    nop

    .line 58
    :goto_3
    return-void
.end method
