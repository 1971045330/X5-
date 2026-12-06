.class public final Lio/github/ybshayu/ns/binder/SourceClient;
.super Ljava/lang/Object;
.source "SourceClient.java"


# static fields
.field private static final DESC:Ljava/lang/String; = "com.hsae.autosdk.source.ISource"

.field public static final SRC_BT_MUSIC:I = 0x4

.field public static final SRC_EMPTY:I = 0x0

.field public static final SRC_RADIO:I = 0x1

.field public static final SRC_USB_MUSIC:I = 0x2

.field private static final TAG:Ljava/lang/String; = "SourceClient"

.field private static final T_GET_CURRENT:I = 0x1

.field private static final T_GET_PREV:I = 0x11

.field private static final T_SWITCH:I = 0x5


# instance fields
.field private final svc:Landroid/os/IBinder;


# direct methods
.method private constructor <init>(Landroid/os/IBinder;)V
    .locals 0

    .line 48
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 49
    iput-object p1, p0, Lio/github/ybshayu/ns/binder/SourceClient;->svc:Landroid/os/IBinder;

    .line 50
    return-void
.end method

.method public static connect()Lio/github/ybshayu/ns/binder/SourceClient;
    .locals 2

    .line 53
    const-string v0, "com.hsae.auto.IBINDER_SOURCE"

    invoke-static {v0}, Lio/github/ybshayu/ns/HsaeService;->get(Ljava/lang/String;)Landroid/os/IBinder;

    move-result-object v0

    .line 54
    if-nez v0, :cond_0

    const/4 v0, 0x0

    goto :goto_0

    :cond_0
    new-instance v1, Lio/github/ybshayu/ns/binder/SourceClient;

    invoke-direct {v1, v0}, Lio/github/ybshayu/ns/binder/SourceClient;-><init>(Landroid/os/IBinder;)V

    move-object v0, v1

    :goto_0
    return-object v0
.end method

.method private intCall(II)I
    .locals 4

    .line 92
    iget-object v0, p0, Lio/github/ybshayu/ns/binder/SourceClient;->svc:Landroid/os/IBinder;

    if-nez v0, :cond_0

    return p2

    .line 93
    :cond_0
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v0

    .line 94
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 96
    :try_start_0
    const-string v2, "com.hsae.autosdk.source.ISource"

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 97
    iget-object v2, p0, Lio/github/ybshayu/ns/binder/SourceClient;->svc:Landroid/os/IBinder;

    const/4 v3, 0x0

    invoke-interface {v2, p1, v0, v1, v3}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 98
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V

    .line 99
    invoke-virtual {v1}, Landroid/os/Parcel;->readInt()I

    move-result p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 103
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 104
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 99
    return p1

    .line 100
    :catchall_0
    move-exception p1

    .line 101
    nop

    .line 103
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 104
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 101
    return p2
.end method

.method public static name(I)Ljava/lang/String;
    .locals 2

    .line 109
    if-eqz p0, :cond_3

    const/4 v0, 0x1

    if-eq p0, v0, :cond_2

    const/4 v0, 0x2

    if-eq p0, v0, :cond_1

    const/4 v0, 0x4

    if-eq p0, v0, :cond_0

    .line 114
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u5176\u5b83("

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p0, ")"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 113
    :cond_0
    const-string p0, "\u84dd\u7259"

    return-object p0

    .line 112
    :cond_1
    const-string p0, "USB"

    return-object p0

    .line 111
    :cond_2
    const-string p0, "\u6536\u97f3\u673a"

    return-object p0

    .line 110
    :cond_3
    const-string p0, "\u65e0"

    return-object p0
.end method


# virtual methods
.method public current()I
    .locals 2

    .line 63
    const/4 v0, 0x1

    const/4 v1, -0x1

    invoke-direct {p0, v0, v1}, Lio/github/ybshayu/ns/binder/SourceClient;->intCall(II)I

    move-result v0

    return v0
.end method

.method public hasService()Z
    .locals 1

    .line 58
    iget-object v0, p0, Lio/github/ybshayu/ns/binder/SourceClient;->svc:Landroid/os/IBinder;

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public prev()I
    .locals 2

    .line 68
    const/16 v0, 0x11

    const/4 v1, -0x1

    invoke-direct {p0, v0, v1}, Lio/github/ybshayu/ns/binder/SourceClient;->intCall(II)I

    move-result v0

    return v0
.end method

.method public trySwitch(I)Z
    .locals 7

    .line 73
    iget-object v0, p0, Lio/github/ybshayu/ns/binder/SourceClient;->svc:Landroid/os/IBinder;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    .line 74
    :cond_0
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v0

    .line 75
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v2

    .line 77
    :try_start_0
    const-string v3, "com.hsae.autosdk.source.ISource"

    invoke-virtual {v0, v3}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 78
    invoke-virtual {v0, p1}, Landroid/os/Parcel;->writeInt(I)V

    .line 79
    iget-object v3, p0, Lio/github/ybshayu/ns/binder/SourceClient;->svc:Landroid/os/IBinder;

    const/4 v4, 0x5

    invoke-interface {v3, v4, v0, v2, v1}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 80
    invoke-virtual {v2}, Landroid/os/Parcel;->readException()V

    .line 81
    invoke-virtual {v2}, Landroid/os/Parcel;->readInt()I

    move-result p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz p1, :cond_1

    const/4 v1, 0x1

    .line 86
    :cond_1
    invoke-virtual {v2}, Landroid/os/Parcel;->recycle()V

    .line 87
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 81
    return v1

    .line 82
    :catchall_0
    move-exception v3

    .line 83
    :try_start_1
    const-string v4, "SourceClient"

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "trySwitch("

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, ") failed: "

    invoke-virtual {v5, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v4, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 84
    nop

    .line 86
    invoke-virtual {v2}, Landroid/os/Parcel;->recycle()V

    .line 87
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 84
    return v1

    .line 86
    :catchall_1
    move-exception p1

    invoke-virtual {v2}, Landroid/os/Parcel;->recycle()V

    .line 87
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 88
    throw p1
.end method
