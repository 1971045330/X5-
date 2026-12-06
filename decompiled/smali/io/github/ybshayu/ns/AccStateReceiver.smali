.class public Lio/github/ybshayu/ns/AccStateReceiver;
.super Landroid/content/BroadcastReceiver;
.source "AccStateReceiver.java"


# static fields
.field private static final ACTION:Ljava/lang/String; = "com.hsae.auto.ACTION_ACC_STATE"

.field private static final TAG:Ljava/lang/String; = "AccStateReceiver"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 23
    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 4

    .line 30
    if-nez p2, :cond_0

    return-void

    .line 32
    :cond_0
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v0

    .line 33
    const-string v1, "com.hsae.auto.ACTION_ACC_STATE"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    return-void

    .line 35
    :cond_1
    const/4 v0, 0x0

    const-string v1, "acc_state"

    invoke-virtual {p2, v1, v0}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result v0

    .line 37
    const/4 v2, 0x1

    if-nez v0, :cond_2

    .line 38
    const/4 v3, -0x1

    invoke-virtual {p2, v1, v3}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result p2

    .line 39
    if-ne p2, v2, :cond_2

    const/4 v0, 0x1

    .line 42
    :cond_2
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "ACC state: "

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-eqz v0, :cond_3

    const-string v1, "ON"

    goto :goto_0

    :cond_3
    const-string v1, "OFF"

    :goto_0
    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    const-string v1, "AccStateReceiver"

    invoke-static {v1, p2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 46
    :try_start_0
    invoke-static {p1}, Lio/github/ybshayu/ns/diag/FlightLog;->get(Landroid/content/Context;)Lio/github/ybshayu/ns/diag/FlightLog;

    move-result-object p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 47
    const-string p2, "ACC"

    if-eqz v0, :cond_4

    :try_start_1
    const-string v0, "ACC ON \u70b9\u706b"

    invoke-virtual {p1, p2, v0}, Lio/github/ybshayu/ns/diag/FlightLog;->log(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_1

    .line 48
    :cond_4
    const-string v0, "ACC OFF \u7184\u706b"

    invoke-virtual {p1, p2, v0}, Lio/github/ybshayu/ns/diag/FlightLog;->logSync(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 50
    :goto_1
    goto :goto_2

    .line 49
    :catchall_0
    move-exception p1

    .line 52
    :goto_2
    return-void
.end method
