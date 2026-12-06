.class public final Lio/github/ybshayu/ns/data/AmapControl;
.super Ljava/lang/Object;
.source "AmapControl.java"


# static fields
.field private static final ACTION_RECV:Ljava/lang/String; = "AUTONAVI_STANDARD_BROADCAST_RECV"

.field public static final PKG:Ljava/lang/String; = "com.autonavi.amapauto"

.field private static final RECEIVER:Ljava/lang/String; = "com.autonavi.amapauto.adapter.internal.AmapAutoBroadcastReceiver"


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 31
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 32
    return-void
.end method

.method public static exitNavigation(Landroid/content/Context;)V
    .locals 2

    .line 36
    const/16 v0, 0x271a

    const/4 v1, 0x0

    invoke-static {p0, v0, v1, v1, v1}, Lio/github/ybshayu/ns/data/AmapControl;->send(Landroid/content/Context;ILjava/lang/String;Ljava/lang/Integer;Ljava/lang/String;)V

    .line 37
    return-void
.end method

.method public static goBackground(Landroid/content/Context;)V
    .locals 2

    .line 72
    const/16 v0, 0x272f

    const/4 v1, 0x0

    invoke-static {p0, v0, v1, v1, v1}, Lio/github/ybshayu/ns/data/AmapControl;->send(Landroid/content/Context;ILjava/lang/String;Ljava/lang/Integer;Ljava/lang/String;)V

    .line 73
    return-void
.end method

.method private static send(Landroid/content/Context;ILjava/lang/String;Ljava/lang/Integer;Ljava/lang/String;)V
    .locals 3

    .line 82
    if-nez p0, :cond_0

    return-void

    .line 83
    :cond_0
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    .line 84
    const-string v1, "com.autonavi.amapauto"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setPackage(Ljava/lang/String;)Landroid/content/Intent;

    .line 85
    const-string v2, "com.autonavi.amapauto.adapter.internal.AmapAutoBroadcastReceiver"

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->setClassName(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 86
    const-string v1, "AUTONAVI_STANDARD_BROADCAST_RECV"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    .line 87
    const-string v1, "KEY_TYPE"

    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 88
    if-eqz p2, :cond_1

    if-eqz p3, :cond_1

    invoke-virtual {p3}, Ljava/lang/Integer;->intValue()I

    move-result p1

    invoke-virtual {v0, p2, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 89
    :cond_1
    if-eqz p4, :cond_2

    const/4 p1, 0x0

    invoke-virtual {v0, p4, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 90
    :cond_2
    const/16 p1, 0x20

    invoke-virtual {v0, p1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 92
    :try_start_0
    invoke-virtual {p0, v0}, Landroid/content/Context;->sendBroadcast(Landroid/content/Intent;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 94
    goto :goto_0

    .line 93
    :catchall_0
    move-exception p0

    .line 95
    :goto_0
    return-void
.end method

.method public static startCompanyNavigation(Landroid/content/Context;)V
    .locals 4

    .line 60
    const/4 v0, 0x2

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    const/16 v1, 0x273d

    const-string v2, "EXTRA_TYPE"

    const/4 v3, 0x0

    invoke-static {p0, v1, v2, v0, v3}, Lio/github/ybshayu/ns/data/AmapControl;->send(Landroid/content/Context;ILjava/lang/String;Ljava/lang/Integer;Ljava/lang/String;)V

    .line 61
    const/4 v0, 0x1

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    const/16 v1, 0x2738

    const-string v2, "DEST"

    const-string v3, "IS_START_NAVI"

    invoke-static {p0, v1, v2, v0, v3}, Lio/github/ybshayu/ns/data/AmapControl;->send(Landroid/content/Context;ILjava/lang/String;Ljava/lang/Integer;Ljava/lang/String;)V

    .line 62
    return-void
.end method

.method public static startHomeNavigation(Landroid/content/Context;)V
    .locals 4

    .line 55
    const/4 v0, 0x1

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    const/16 v1, 0x273d

    const-string v2, "EXTRA_TYPE"

    const/4 v3, 0x0

    invoke-static {p0, v1, v2, v0, v3}, Lio/github/ybshayu/ns/data/AmapControl;->send(Landroid/content/Context;ILjava/lang/String;Ljava/lang/Integer;Ljava/lang/String;)V

    .line 56
    const/4 v0, 0x0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    const/16 v1, 0x2738

    const-string v2, "DEST"

    const-string v3, "IS_START_NAVI"

    invoke-static {p0, v1, v2, v0, v3}, Lio/github/ybshayu/ns/data/AmapControl;->send(Landroid/content/Context;ILjava/lang/String;Ljava/lang/Integer;Ljava/lang/String;)V

    .line 57
    return-void
.end method
