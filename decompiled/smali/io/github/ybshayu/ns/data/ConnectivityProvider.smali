.class public final Lio/github/ybshayu/ns/data/ConnectivityProvider;
.super Ljava/lang/Object;
.source "ConnectivityProvider.java"


# instance fields
.field private a2dp:Landroid/bluetooth/BluetoothA2dp;

.field private final bg:Ljava/util/concurrent/ExecutorService;

.field private bt:Landroid/bluetooth/BluetoothAdapter;

.field private ctx:Landroid/content/Context;

.field private final hub:Lio/github/ybshayu/ns/data/DataHub;

.field private final main:Landroid/os/Handler;

.field private final poll:Ljava/lang/Runnable;

.field private receiver:Landroid/content/BroadcastReceiver;

.field private wifi:Landroid/net/wifi/WifiManager;


# direct methods
.method public constructor <init>(Lio/github/ybshayu/ns/data/DataHub;Landroid/os/Handler;)V
    .locals 1

    .line 56
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 41
    nop

    .line 42
    invoke-static {}, Ljava/util/concurrent/Executors;->newSingleThreadExecutor()Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    iput-object v0, p0, Lio/github/ybshayu/ns/data/ConnectivityProvider;->bg:Ljava/util/concurrent/ExecutorService;

    .line 43
    new-instance v0, Lio/github/ybshayu/ns/data/ConnectivityProvider$1;

    invoke-direct {v0, p0}, Lio/github/ybshayu/ns/data/ConnectivityProvider$1;-><init>(Lio/github/ybshayu/ns/data/ConnectivityProvider;)V

    iput-object v0, p0, Lio/github/ybshayu/ns/data/ConnectivityProvider;->poll:Ljava/lang/Runnable;

    .line 57
    iput-object p1, p0, Lio/github/ybshayu/ns/data/ConnectivityProvider;->hub:Lio/github/ybshayu/ns/data/DataHub;

    .line 58
    iput-object p2, p0, Lio/github/ybshayu/ns/data/ConnectivityProvider;->main:Landroid/os/Handler;

    .line 59
    return-void
.end method

.method static synthetic access$000(Lio/github/ybshayu/ns/data/ConnectivityProvider;)Ljava/util/concurrent/ExecutorService;
    .locals 0

    .line 28
    iget-object p0, p0, Lio/github/ybshayu/ns/data/ConnectivityProvider;->bg:Ljava/util/concurrent/ExecutorService;

    return-object p0
.end method

.method static synthetic access$100(Lio/github/ybshayu/ns/data/ConnectivityProvider;)Landroid/os/Handler;
    .locals 0

    .line 28
    iget-object p0, p0, Lio/github/ybshayu/ns/data/ConnectivityProvider;->main:Landroid/os/Handler;

    return-object p0
.end method

.method static synthetic access$200(Lio/github/ybshayu/ns/data/ConnectivityProvider;)V
    .locals 0

    .line 28
    invoke-direct {p0}, Lio/github/ybshayu/ns/data/ConnectivityProvider;->submitRefresh()V

    return-void
.end method

.method static synthetic access$302(Lio/github/ybshayu/ns/data/ConnectivityProvider;Landroid/bluetooth/BluetoothA2dp;)Landroid/bluetooth/BluetoothA2dp;
    .locals 0

    .line 28
    iput-object p1, p0, Lio/github/ybshayu/ns/data/ConnectivityProvider;->a2dp:Landroid/bluetooth/BluetoothA2dp;

    return-object p1
.end method

.method private readApEnabled()Z
    .locals 4

    .line 169
    const/4 v0, 0x0

    :try_start_0
    const-class v1, Landroid/net/wifi/WifiManager;

    const-string v2, "isWifiApEnabled"

    new-array v3, v0, [Ljava/lang/Class;

    invoke-virtual {v1, v2, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    .line 170
    iget-object v2, p0, Lio/github/ybshayu/ns/data/ConnectivityProvider;->wifi:Landroid/net/wifi/WifiManager;

    new-array v3, v0, [Ljava/lang/Object;

    invoke-virtual {v1, v2, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Boolean;

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return v0

    .line 171
    :catchall_0
    move-exception v1

    .line 172
    return v0
.end method

.method private readPhone()V
    .locals 4

    .line 177
    iget-object v0, p0, Lio/github/ybshayu/ns/data/ConnectivityProvider;->hub:Lio/github/ybshayu/ns/data/DataHub;

    iget-object v0, v0, Lio/github/ybshayu/ns/data/DataHub;->conn:Lio/github/ybshayu/ns/data/DataHub$Conn;

    .line 178
    iget-object v1, p0, Lio/github/ybshayu/ns/data/ConnectivityProvider;->a2dp:Landroid/bluetooth/BluetoothA2dp;

    if-nez v1, :cond_0

    return-void

    .line 180
    :cond_0
    :try_start_0
    invoke-virtual {v1}, Landroid/bluetooth/BluetoothA2dp;->getConnectedDevices()Ljava/util/List;

    move-result-object v1

    .line 181
    const/4 v2, 0x0

    if-eqz v1, :cond_2

    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_2

    .line 182
    invoke-interface {v1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/bluetooth/BluetoothDevice;

    .line 183
    invoke-virtual {v1}, Landroid/bluetooth/BluetoothDevice;->getName()Ljava/lang/String;

    move-result-object v1

    .line 184
    if-eqz v1, :cond_1

    goto :goto_0

    :cond_1
    const-string v1, "\u5df2\u8fde\u63a5\u8bbe\u5907"

    :goto_0
    iput-object v1, v0, Lio/github/ybshayu/ns/data/DataHub$Conn;->phoneName:Ljava/lang/String;

    .line 185
    const/4 v1, 0x1

    iput-boolean v1, v0, Lio/github/ybshayu/ns/data/DataHub$Conn;->phoneConnected:Z

    .line 186
    goto :goto_1

    .line 187
    :cond_2
    iput-boolean v2, v0, Lio/github/ybshayu/ns/data/DataHub$Conn;->phoneConnected:Z

    .line 188
    const-string v1, ""

    iput-object v1, v0, Lio/github/ybshayu/ns/data/DataHub$Conn;->phoneName:Ljava/lang/String;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 191
    :goto_1
    goto :goto_2

    .line 190
    :catchall_0
    move-exception v0

    .line 192
    :goto_2
    return-void
.end method

.method private submitRefresh()V
    .locals 2

    .line 113
    iget-object v0, p0, Lio/github/ybshayu/ns/data/ConnectivityProvider;->bg:Ljava/util/concurrent/ExecutorService;

    new-instance v1, Lio/github/ybshayu/ns/data/ConnectivityProvider$4;

    invoke-direct {v1, p0}, Lio/github/ybshayu/ns/data/ConnectivityProvider$4;-><init>(Lio/github/ybshayu/ns/data/ConnectivityProvider;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 119
    return-void
.end method


# virtual methods
.method public refresh()V
    .locals 11

    .line 122
    iget-object v0, p0, Lio/github/ybshayu/ns/data/ConnectivityProvider;->hub:Lio/github/ybshayu/ns/data/DataHub;

    iget-object v0, v0, Lio/github/ybshayu/ns/data/DataHub;->conn:Lio/github/ybshayu/ns/data/DataHub$Conn;

    .line 125
    iget-boolean v1, v0, Lio/github/ybshayu/ns/data/DataHub$Conn;->wifi:Z

    iget-boolean v2, v0, Lio/github/ybshayu/ns/data/DataHub$Conn;->hotspot:Z

    iget-boolean v3, v0, Lio/github/ybshayu/ns/data/DataHub$Conn;->bluetooth:Z

    .line 126
    iget-boolean v4, v0, Lio/github/ybshayu/ns/data/DataHub$Conn;->phoneConnected:Z

    .line 127
    monitor-enter v0

    .line 128
    :try_start_0
    iget-object v5, p0, Lio/github/ybshayu/ns/data/ConnectivityProvider;->wifi:Landroid/net/wifi/WifiManager;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_3

    if-eqz v5, :cond_0

    .line 130
    :try_start_1
    iget-object v5, p0, Lio/github/ybshayu/ns/data/ConnectivityProvider;->wifi:Landroid/net/wifi/WifiManager;

    invoke-virtual {v5}, Landroid/net/wifi/WifiManager;->isWifiEnabled()Z

    move-result v5

    iput-boolean v5, v0, Lio/github/ybshayu/ns/data/DataHub$Conn;->wifi:Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 132
    goto :goto_0

    .line 131
    :catchall_0
    move-exception v5

    .line 133
    :goto_0
    :try_start_2
    invoke-direct {p0}, Lio/github/ybshayu/ns/data/ConnectivityProvider;->readApEnabled()Z

    move-result v5

    iput-boolean v5, v0, Lio/github/ybshayu/ns/data/DataHub$Conn;->hotspot:Z

    .line 135
    :cond_0
    iget-object v5, p0, Lio/github/ybshayu/ns/data/ConnectivityProvider;->bt:Landroid/bluetooth/BluetoothAdapter;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_3

    if-eqz v5, :cond_1

    .line 137
    :try_start_3
    iget-object v5, p0, Lio/github/ybshayu/ns/data/ConnectivityProvider;->bt:Landroid/bluetooth/BluetoothAdapter;

    invoke-virtual {v5}, Landroid/bluetooth/BluetoothAdapter;->isEnabled()Z

    move-result v5

    iput-boolean v5, v0, Lio/github/ybshayu/ns/data/DataHub$Conn;->bluetooth:Z
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .line 143
    goto :goto_1

    .line 138
    :catchall_1
    move-exception v5

    .line 142
    :try_start_4
    const-string v6, "Conn"

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "bt.isEnabled: "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v6, v5}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 148
    :cond_1
    :goto_1
    iget-boolean v5, v0, Lio/github/ybshayu/ns/data/DataHub$Conn;->bluetooth:Z

    if-nez v5, :cond_3

    .line 149
    iget-object v5, p0, Lio/github/ybshayu/ns/data/ConnectivityProvider;->hub:Lio/github/ybshayu/ns/data/DataHub;

    iget-object v5, v5, Lio/github/ybshayu/ns/data/DataHub;->music:Lio/github/ybshayu/ns/data/DataHub$Music;

    monitor-enter v5
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_3

    .line 150
    :try_start_5
    iget-object v6, p0, Lio/github/ybshayu/ns/data/ConnectivityProvider;->hub:Lio/github/ybshayu/ns/data/DataHub;

    iget-object v6, v6, Lio/github/ybshayu/ns/data/DataHub;->music:Lio/github/ybshayu/ns/data/DataHub$Music;

    iget-wide v6, v6, Lio/github/ybshayu/ns/data/DataHub$Music;->lastMetaAt:J

    const-wide/16 v8, 0x0

    cmp-long v10, v6, v8

    if-lez v10, :cond_2

    .line 151
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v6

    iget-object v8, p0, Lio/github/ybshayu/ns/data/ConnectivityProvider;->hub:Lio/github/ybshayu/ns/data/DataHub;

    iget-object v8, v8, Lio/github/ybshayu/ns/data/DataHub;->music:Lio/github/ybshayu/ns/data/DataHub$Music;

    iget-wide v8, v8, Lio/github/ybshayu/ns/data/DataHub$Music;->lastMetaAt:J

    sub-long/2addr v6, v8

    const-wide/16 v8, 0x7530

    cmp-long v10, v6, v8

    if-gez v10, :cond_2

    const/4 v6, 0x1

    goto :goto_2

    :cond_2
    const/4 v6, 0x0

    :goto_2
    iput-boolean v6, v0, Lio/github/ybshayu/ns/data/DataHub$Conn;->bluetooth:Z

    .line 152
    monitor-exit v5

    goto :goto_3

    :catchall_2
    move-exception v1

    monitor-exit v5
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_2

    :try_start_6
    throw v1

    .line 154
    :cond_3
    :goto_3
    invoke-direct {p0}, Lio/github/ybshayu/ns/data/ConnectivityProvider;->readPhone()V

    .line 155
    monitor-exit v0
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_3

    .line 156
    iget-boolean v5, v0, Lio/github/ybshayu/ns/data/DataHub$Conn;->wifi:Z

    if-ne v1, v5, :cond_4

    iget-boolean v5, v0, Lio/github/ybshayu/ns/data/DataHub$Conn;->hotspot:Z

    if-ne v2, v5, :cond_4

    iget-boolean v5, v0, Lio/github/ybshayu/ns/data/DataHub$Conn;->bluetooth:Z

    if-ne v3, v5, :cond_4

    iget-boolean v5, v0, Lio/github/ybshayu/ns/data/DataHub$Conn;->phoneConnected:Z

    if-eq v4, v5, :cond_6

    .line 158
    :cond_4
    iget-object v5, p0, Lio/github/ybshayu/ns/data/ConnectivityProvider;->hub:Lio/github/ybshayu/ns/data/DataHub;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "\u72b6\u6001\u53d8\u5316 WiFi="

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v7, v0, Lio/github/ybshayu/ns/data/DataHub$Conn;->wifi:Z

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v7, "(\u539f"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ") \u70ed\u70b9="

    invoke-virtual {v6, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, v0, Lio/github/ybshayu/ns/data/DataHub$Conn;->hotspot:Z

    invoke-virtual {v6, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, "(\u539f"

    invoke-virtual {v6, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ") \u84dd\u7259="

    invoke-virtual {v6, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, v0, Lio/github/ybshayu/ns/data/DataHub$Conn;->bluetooth:Z

    invoke-virtual {v6, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, "(\u539f"

    invoke-virtual {v6, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ") \u624b\u673a="

    invoke-virtual {v6, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, v0, Lio/github/ybshayu/ns/data/DataHub$Conn;->phoneConnected:Z

    invoke-virtual {v6, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, "(\u539f"

    invoke-virtual {v6, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    .line 162
    iget-boolean v1, v0, Lio/github/ybshayu/ns/data/DataHub$Conn;->phoneConnected:Z

    if-eqz v1, :cond_5

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, " "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, v0, Lio/github/ybshayu/ns/data/DataHub$Conn;->phoneName:Ljava/lang/String;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_4

    :cond_5
    const-string v0, ""

    :goto_4
    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ")"

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 158
    const-string v1, "CONN"

    invoke-virtual {v5, v1, v0}, Lio/github/ybshayu/ns/data/DataHub;->logPublic(Ljava/lang/String;Ljava/lang/String;)V

    .line 164
    :cond_6
    iget-object v0, p0, Lio/github/ybshayu/ns/data/ConnectivityProvider;->hub:Lio/github/ybshayu/ns/data/DataHub;

    invoke-virtual {v0}, Lio/github/ybshayu/ns/data/DataHub;->notifyConn()V

    .line 165
    return-void

    .line 155
    :catchall_3
    move-exception v1

    :try_start_7
    monitor-exit v0
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_3

    throw v1
.end method

.method public setBluetooth(Z)Z
    .locals 1

    .line 220
    iget-object v0, p0, Lio/github/ybshayu/ns/data/ConnectivityProvider;->bt:Landroid/bluetooth/BluetoothAdapter;

    if-nez v0, :cond_0

    const/4 p1, 0x0

    return p1

    .line 221
    :cond_0
    if-eqz p1, :cond_1

    invoke-virtual {v0}, Landroid/bluetooth/BluetoothAdapter;->enable()Z

    move-result p1

    goto :goto_0

    :cond_1
    invoke-virtual {v0}, Landroid/bluetooth/BluetoothAdapter;->disable()Z

    move-result p1

    .line 222
    :goto_0
    invoke-direct {p0}, Lio/github/ybshayu/ns/data/ConnectivityProvider;->submitRefresh()V

    .line 223
    return p1
.end method

.method public setHotspot(Z)Z
    .locals 7

    .line 208
    const/4 v0, 0x0

    :try_start_0
    const-class v1, Landroid/net/wifi/WifiManager;

    const-string v2, "setWifiApEnabled"

    const/4 v3, 0x2

    new-array v4, v3, [Ljava/lang/Class;

    const-string v5, "android.net.wifi.WifiConfiguration"

    .line 209
    invoke-static {v5}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v5

    aput-object v5, v4, v0

    sget-object v5, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    const/4 v6, 0x1

    aput-object v5, v4, v6

    .line 208
    invoke-virtual {v1, v2, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    .line 210
    iget-object v2, p0, Lio/github/ybshayu/ns/data/ConnectivityProvider;->wifi:Landroid/net/wifi/WifiManager;

    new-array v3, v3, [Ljava/lang/Object;

    const/4 v4, 0x0

    aput-object v4, v3, v0

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    aput-object p1, v3, v6

    invoke-virtual {v1, v2, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    .line 211
    invoke-direct {p0}, Lio/github/ybshayu/ns/data/ConnectivityProvider;->submitRefresh()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 212
    return p1

    .line 213
    :catchall_0
    move-exception p1

    .line 214
    return v0
.end method

.method public setWifi(Z)Z
    .locals 1

    .line 197
    :try_start_0
    iget-object v0, p0, Lio/github/ybshayu/ns/data/ConnectivityProvider;->wifi:Landroid/net/wifi/WifiManager;

    invoke-virtual {v0, p1}, Landroid/net/wifi/WifiManager;->setWifiEnabled(Z)Z

    move-result p1

    .line 198
    invoke-direct {p0}, Lio/github/ybshayu/ns/data/ConnectivityProvider;->submitRefresh()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 199
    return p1

    .line 200
    :catchall_0
    move-exception p1

    .line 201
    const/4 p1, 0x0

    return p1
.end method

.method public start()V
    .locals 4

    .line 62
    invoke-static {}, Lio/github/ybshayu/ns/data/VehicleProvider$AppCtx;->get()Landroid/content/Context;

    move-result-object v0

    iput-object v0, p0, Lio/github/ybshayu/ns/data/ConnectivityProvider;->ctx:Landroid/content/Context;

    .line 63
    if-nez v0, :cond_0

    return-void

    .line 65
    :cond_0
    :try_start_0
    const-string v1, "wifi"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/wifi/WifiManager;

    iput-object v0, p0, Lio/github/ybshayu/ns/data/ConnectivityProvider;->wifi:Landroid/net/wifi/WifiManager;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 67
    goto :goto_0

    .line 66
    :catchall_0
    move-exception v0

    .line 69
    :goto_0
    :try_start_1
    invoke-static {}, Landroid/bluetooth/BluetoothAdapter;->getDefaultAdapter()Landroid/bluetooth/BluetoothAdapter;

    move-result-object v0

    iput-object v0, p0, Lio/github/ybshayu/ns/data/ConnectivityProvider;->bt:Landroid/bluetooth/BluetoothAdapter;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 71
    goto :goto_1

    .line 70
    :catchall_1
    move-exception v0

    .line 73
    :goto_1
    new-instance v0, Lio/github/ybshayu/ns/data/ConnectivityProvider$2;

    invoke-direct {v0, p0}, Lio/github/ybshayu/ns/data/ConnectivityProvider$2;-><init>(Lio/github/ybshayu/ns/data/ConnectivityProvider;)V

    iput-object v0, p0, Lio/github/ybshayu/ns/data/ConnectivityProvider;->receiver:Landroid/content/BroadcastReceiver;

    .line 79
    new-instance v0, Landroid/content/IntentFilter;

    invoke-direct {v0}, Landroid/content/IntentFilter;-><init>()V

    .line 80
    const-string v1, "android.net.wifi.WIFI_STATE_CHANGED"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 81
    const-string v1, "android.bluetooth.adapter.action.STATE_CHANGED"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 82
    const-string v1, "android.bluetooth.device.action.ACL_CONNECTED"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 83
    const-string v1, "android.bluetooth.device.action.ACL_DISCONNECTED"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 85
    :try_start_2
    iget-object v1, p0, Lio/github/ybshayu/ns/data/ConnectivityProvider;->ctx:Landroid/content/Context;

    iget-object v2, p0, Lio/github/ybshayu/ns/data/ConnectivityProvider;->receiver:Landroid/content/BroadcastReceiver;

    invoke-virtual {v1, v2, v0}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    .line 87
    goto :goto_2

    .line 86
    :catchall_2
    move-exception v0

    .line 89
    :goto_2
    iget-object v0, p0, Lio/github/ybshayu/ns/data/ConnectivityProvider;->bt:Landroid/bluetooth/BluetoothAdapter;

    if-eqz v0, :cond_1

    .line 91
    :try_start_3
    iget-object v1, p0, Lio/github/ybshayu/ns/data/ConnectivityProvider;->ctx:Landroid/content/Context;

    new-instance v2, Lio/github/ybshayu/ns/data/ConnectivityProvider$3;

    invoke-direct {v2, p0}, Lio/github/ybshayu/ns/data/ConnectivityProvider$3;-><init>(Lio/github/ybshayu/ns/data/ConnectivityProvider;)V

    const/4 v3, 0x2

    invoke-virtual {v0, v1, v2, v3}, Landroid/bluetooth/BluetoothAdapter;->getProfileProxy(Landroid/content/Context;Landroid/bluetooth/BluetoothProfile$ServiceListener;I)Z
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_3

    .line 104
    goto :goto_3

    .line 103
    :catchall_3
    move-exception v0

    .line 107
    :cond_1
    :goto_3
    invoke-direct {p0}, Lio/github/ybshayu/ns/data/ConnectivityProvider;->submitRefresh()V

    .line 108
    iget-object v0, p0, Lio/github/ybshayu/ns/data/ConnectivityProvider;->main:Landroid/os/Handler;

    iget-object v1, p0, Lio/github/ybshayu/ns/data/ConnectivityProvider;->poll:Ljava/lang/Runnable;

    const-wide/16 v2, 0xbb8

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 109
    return-void
.end method

.method public stop()V
    .locals 2

    .line 227
    iget-object v0, p0, Lio/github/ybshayu/ns/data/ConnectivityProvider;->main:Landroid/os/Handler;

    iget-object v1, p0, Lio/github/ybshayu/ns/data/ConnectivityProvider;->poll:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 228
    iget-object v0, p0, Lio/github/ybshayu/ns/data/ConnectivityProvider;->receiver:Landroid/content/BroadcastReceiver;

    if-eqz v0, :cond_0

    iget-object v1, p0, Lio/github/ybshayu/ns/data/ConnectivityProvider;->ctx:Landroid/content/Context;

    if-eqz v1, :cond_0

    .line 230
    :try_start_0
    invoke-virtual {v1, v0}, Landroid/content/Context;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 232
    goto :goto_0

    .line 231
    :catchall_0
    move-exception v0

    .line 234
    :cond_0
    :goto_0
    return-void
.end method
