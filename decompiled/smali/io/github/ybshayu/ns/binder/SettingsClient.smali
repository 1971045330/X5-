.class public final Lio/github/ybshayu/ns/binder/SettingsClient;
.super Ljava/lang/Object;
.source "SettingsClient.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lio/github/ybshayu/ns/binder/SettingsClient$Listener;,
        Lio/github/ybshayu/ns/binder/SettingsClient$CallbackStub;
    }
.end annotation


# static fields
.field private static final CB_DAY_NIGHT:I = 0x4

.field private static final CB_DESCRIPTOR:Ljava/lang/String; = "com.hsae.autosdk.settings.IAutoSettingsCallback"

.field private static final DESCRIPTOR:Ljava/lang/String; = "com.hsae.autosdk.settings.IAutoSettings"

.field private static final TAG:Ljava/lang/String; = "SettingsClient"

.field private static final T_GET_DAY_NIGHT:I = 0x2

.field private static final T_REGISTER:I = 0x1d

.field private static final T_UNREGISTER:I = 0x1e


# instance fields
.field private final listener:Lio/github/ybshayu/ns/binder/SettingsClient$Listener;

.field private registered:Z

.field private final remote:Landroid/os/IBinder;

.field private final stub:Lio/github/ybshayu/ns/binder/SettingsClient$CallbackStub;


# direct methods
.method private constructor <init>(Landroid/os/IBinder;Lio/github/ybshayu/ns/binder/SettingsClient$Listener;)V
    .locals 1

    .line 51
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 48
    new-instance v0, Lio/github/ybshayu/ns/binder/SettingsClient$CallbackStub;

    invoke-direct {v0, p0}, Lio/github/ybshayu/ns/binder/SettingsClient$CallbackStub;-><init>(Lio/github/ybshayu/ns/binder/SettingsClient;)V

    iput-object v0, p0, Lio/github/ybshayu/ns/binder/SettingsClient;->stub:Lio/github/ybshayu/ns/binder/SettingsClient$CallbackStub;

    .line 52
    iput-object p1, p0, Lio/github/ybshayu/ns/binder/SettingsClient;->remote:Landroid/os/IBinder;

    .line 53
    iput-object p2, p0, Lio/github/ybshayu/ns/binder/SettingsClient;->listener:Lio/github/ybshayu/ns/binder/SettingsClient$Listener;

    .line 54
    return-void
.end method

.method static synthetic access$000(Lio/github/ybshayu/ns/binder/SettingsClient;)Lio/github/ybshayu/ns/binder/SettingsClient$Listener;
    .locals 0

    .line 28
    iget-object p0, p0, Lio/github/ybshayu/ns/binder/SettingsClient;->listener:Lio/github/ybshayu/ns/binder/SettingsClient$Listener;

    return-object p0
.end method

.method public static connect(Lio/github/ybshayu/ns/binder/SettingsClient$Listener;)Lio/github/ybshayu/ns/binder/SettingsClient;
    .locals 2

    .line 57
    const-string v0, "com.hsae.auto.IBINDER_SETTINGS"

    invoke-static {v0}, Lio/github/ybshayu/ns/HsaeService;->get(Ljava/lang/String;)Landroid/os/IBinder;

    move-result-object v0

    .line 59
    if-nez v0, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 60
    :cond_0
    new-instance v1, Lio/github/ybshayu/ns/binder/SettingsClient;

    invoke-direct {v1, v0, p0}, Lio/github/ybshayu/ns/binder/SettingsClient;-><init>(Landroid/os/IBinder;Lio/github/ybshayu/ns/binder/SettingsClient$Listener;)V

    return-object v1
.end method


# virtual methods
.method public getDayNightIndex()I
    .locals 5

    .line 101
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v0

    .line 102
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 104
    :try_start_0
    const-string v2, "com.hsae.autosdk.settings.IAutoSettings"

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 105
    iget-object v2, p0, Lio/github/ybshayu/ns/binder/SettingsClient;->remote:Landroid/os/IBinder;

    const/4 v3, 0x2

    const/4 v4, 0x0

    invoke-interface {v2, v3, v0, v1, v4}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 106
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V

    .line 107
    invoke-virtual {v1}, Landroid/os/Parcel;->readInt()I

    move-result v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 111
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 112
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 107
    return v2

    .line 108
    :catchall_0
    move-exception v2

    .line 109
    const/4 v2, -0x1

    .line 111
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 112
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 109
    return v2
.end method

.method public register()Z
    .locals 7

    .line 64
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v0

    .line 65
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 67
    const/4 v2, 0x0

    :try_start_0
    const-string v3, "com.hsae.autosdk.settings.IAutoSettings"

    invoke-virtual {v0, v3}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 68
    iget-object v3, p0, Lio/github/ybshayu/ns/binder/SettingsClient;->stub:Lio/github/ybshayu/ns/binder/SettingsClient$CallbackStub;

    invoke-virtual {v0, v3}, Landroid/os/Parcel;->writeStrongBinder(Landroid/os/IBinder;)V

    .line 69
    iget-object v3, p0, Lio/github/ybshayu/ns/binder/SettingsClient;->remote:Landroid/os/IBinder;

    const/16 v4, 0x1d

    invoke-interface {v3, v4, v0, v1, v2}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 70
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V

    .line 71
    const/4 v3, 0x1

    iput-boolean v3, p0, Lio/github/ybshayu/ns/binder/SettingsClient;->registered:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 72
    nop

    .line 77
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 78
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 72
    return v3

    .line 73
    :catchall_0
    move-exception v3

    .line 74
    :try_start_1
    const-string v4, "SettingsClient"

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "register failed: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v4, v3}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 75
    nop

    .line 77
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 78
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 75
    return v2

    .line 77
    :catchall_1
    move-exception v2

    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 78
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 79
    throw v2
.end method

.method public unregister()V
    .locals 5

    .line 83
    iget-boolean v0, p0, Lio/github/ybshayu/ns/binder/SettingsClient;->registered:Z

    if-nez v0, :cond_0

    return-void

    .line 84
    :cond_0
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v0

    .line 85
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 87
    const/4 v2, 0x0

    :try_start_0
    const-string v3, "com.hsae.autosdk.settings.IAutoSettings"

    invoke-virtual {v0, v3}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 88
    iget-object v3, p0, Lio/github/ybshayu/ns/binder/SettingsClient;->stub:Lio/github/ybshayu/ns/binder/SettingsClient$CallbackStub;

    invoke-virtual {v0, v3}, Landroid/os/Parcel;->writeStrongBinder(Landroid/os/IBinder;)V

    .line 89
    iget-object v3, p0, Lio/github/ybshayu/ns/binder/SettingsClient;->remote:Landroid/os/IBinder;

    const/16 v4, 0x1e

    invoke-interface {v3, v4, v0, v1, v2}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 90
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 91
    :catchall_0
    move-exception v3

    .line 93
    :goto_0
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 94
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 95
    nop

    .line 96
    iput-boolean v2, p0, Lio/github/ybshayu/ns/binder/SettingsClient;->registered:Z

    .line 97
    return-void
.end method
