.class public final Lio/github/ybshayu/ns/binder/UsbMusicClient;
.super Ljava/lang/Object;
.source "UsbMusicClient.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lio/github/ybshayu/ns/binder/UsbMusicClient$CbStub;
    }
.end annotation


# static fields
.field private static final CB_DESC:Ljava/lang/String; = "com.hsae.autosdk.usb.music.IUsbMusicListener"

.field private static final DESC:Ljava/lang/String; = "com.hsae.autosdk.usb.music.IUsbMusicManager"

.field private static final STALL_MS:J = 0xbb8L

.field private static final TAG:Ljava/lang/String; = "UsbMusicClient"

.field private static final T_ALBUM:I = 0xc

.field private static final T_ARTIST:I = 0xd

.field private static final T_DURATION:I = 0x3

.field private static final T_IS_CONNECTED:I = 0x1e

.field private static final T_NEXT:I = 0x9

.field private static final T_PAUSE:I = 0x21

.field private static final T_PLAY:I = 0x20

.field private static final T_PLAY_STATE:I = 0x2

.field private static final T_POSITION:I = 0x4

.field private static final T_PREV:I = 0x8

.field private static final T_REG:I = 0x17

.field private static final T_SEEK:I = 0x1a

.field private static final T_TRACK:I = 0xb

.field private static final T_UNREG:I = 0x18


# instance fields
.field private volatile album:Ljava/lang/String;

.field private volatile artist:Ljava/lang/String;

.field private final cb:Lio/github/ybshayu/ns/binder/UsbMusicClient$CbStub;

.field private volatile connected:Z

.field private volatile duration:J

.field private lastPos:J

.field private lastPosChangeAt:J

.field private volatile playing:Z

.field private volatile position:J

.field private registered:Z

.field private final svc:Landroid/os/IBinder;

.field private volatile track:Ljava/lang/String;


# direct methods
.method private constructor <init>(Landroid/os/IBinder;)V
    .locals 2

    .line 91
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 76
    new-instance v0, Lio/github/ybshayu/ns/binder/UsbMusicClient$CbStub;

    invoke-direct {v0, p0}, Lio/github/ybshayu/ns/binder/UsbMusicClient$CbStub;-><init>(Lio/github/ybshayu/ns/binder/UsbMusicClient;)V

    iput-object v0, p0, Lio/github/ybshayu/ns/binder/UsbMusicClient;->cb:Lio/github/ybshayu/ns/binder/UsbMusicClient$CbStub;

    .line 80
    const-string v0, ""

    iput-object v0, p0, Lio/github/ybshayu/ns/binder/UsbMusicClient;->track:Ljava/lang/String;

    .line 81
    iput-object v0, p0, Lio/github/ybshayu/ns/binder/UsbMusicClient;->artist:Ljava/lang/String;

    .line 82
    iput-object v0, p0, Lio/github/ybshayu/ns/binder/UsbMusicClient;->album:Ljava/lang/String;

    .line 88
    const-wide/16 v0, -0x1

    iput-wide v0, p0, Lio/github/ybshayu/ns/binder/UsbMusicClient;->lastPos:J

    .line 92
    iput-object p1, p0, Lio/github/ybshayu/ns/binder/UsbMusicClient;->svc:Landroid/os/IBinder;

    .line 93
    return-void
.end method

.method static synthetic access$000(Lio/github/ybshayu/ns/binder/UsbMusicClient;)J
    .locals 2

    .line 50
    iget-wide v0, p0, Lio/github/ybshayu/ns/binder/UsbMusicClient;->lastPos:J

    return-wide v0
.end method

.method static synthetic access$002(Lio/github/ybshayu/ns/binder/UsbMusicClient;J)J
    .locals 0

    .line 50
    iput-wide p1, p0, Lio/github/ybshayu/ns/binder/UsbMusicClient;->lastPos:J

    return-wide p1
.end method

.method static synthetic access$102(Lio/github/ybshayu/ns/binder/UsbMusicClient;J)J
    .locals 0

    .line 50
    iput-wide p1, p0, Lio/github/ybshayu/ns/binder/UsbMusicClient;->lastPosChangeAt:J

    return-wide p1
.end method

.method static synthetic access$202(Lio/github/ybshayu/ns/binder/UsbMusicClient;Z)Z
    .locals 0

    .line 50
    iput-boolean p1, p0, Lio/github/ybshayu/ns/binder/UsbMusicClient;->playing:Z

    return p1
.end method

.method static synthetic access$302(Lio/github/ybshayu/ns/binder/UsbMusicClient;J)J
    .locals 0

    .line 50
    iput-wide p1, p0, Lio/github/ybshayu/ns/binder/UsbMusicClient;->position:J

    return-wide p1
.end method

.method static synthetic access$402(Lio/github/ybshayu/ns/binder/UsbMusicClient;J)J
    .locals 0

    .line 50
    iput-wide p1, p0, Lio/github/ybshayu/ns/binder/UsbMusicClient;->duration:J

    return-wide p1
.end method

.method static synthetic access$502(Lio/github/ybshayu/ns/binder/UsbMusicClient;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 50
    iput-object p1, p0, Lio/github/ybshayu/ns/binder/UsbMusicClient;->track:Ljava/lang/String;

    return-object p1
.end method

.method static synthetic access$602(Lio/github/ybshayu/ns/binder/UsbMusicClient;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 50
    iput-object p1, p0, Lio/github/ybshayu/ns/binder/UsbMusicClient;->artist:Ljava/lang/String;

    return-object p1
.end method

.method static synthetic access$702(Lio/github/ybshayu/ns/binder/UsbMusicClient;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 50
    iput-object p1, p0, Lio/github/ybshayu/ns/binder/UsbMusicClient;->album:Ljava/lang/String;

    return-object p1
.end method

.method static synthetic access$802(Lio/github/ybshayu/ns/binder/UsbMusicClient;Z)Z
    .locals 0

    .line 50
    iput-boolean p1, p0, Lio/github/ybshayu/ns/binder/UsbMusicClient;->connected:Z

    return p1
.end method

.method private static begin(Ljava/lang/String;)Landroid/os/Parcel;
    .locals 1

    .line 291
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v0

    .line 292
    invoke-virtual {v0, p0}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 293
    return-object v0
.end method

.method private boolCall(I)Z
    .locals 4

    .line 297
    iget-object v0, p0, Lio/github/ybshayu/ns/binder/UsbMusicClient;->svc:Landroid/os/IBinder;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    .line 298
    :cond_0
    const-string v0, "com.hsae.autosdk.usb.music.IUsbMusicManager"

    invoke-static {v0}, Lio/github/ybshayu/ns/binder/UsbMusicClient;->begin(Ljava/lang/String;)Landroid/os/Parcel;

    move-result-object v0

    .line 299
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v2

    .line 301
    :try_start_0
    iget-object v3, p0, Lio/github/ybshayu/ns/binder/UsbMusicClient;->svc:Landroid/os/IBinder;

    invoke-interface {v3, p1, v0, v2, v1}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 302
    invoke-virtual {v2}, Landroid/os/Parcel;->readException()V

    .line 303
    invoke-virtual {v2}, Landroid/os/Parcel;->readInt()I

    move-result p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz p1, :cond_1

    const/4 v1, 0x1

    .line 307
    :cond_1
    invoke-virtual {v2}, Landroid/os/Parcel;->recycle()V

    .line 308
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 303
    return v1

    .line 304
    :catchall_0
    move-exception p1

    .line 305
    nop

    .line 307
    invoke-virtual {v2}, Landroid/os/Parcel;->recycle()V

    .line 308
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 305
    return v1
.end method

.method public static connect()Lio/github/ybshayu/ns/binder/UsbMusicClient;
    .locals 2

    .line 96
    const-string v0, "com.hsae.auto.IBINDER_USB_MUSIC_MANAGER"

    invoke-static {v0}, Lio/github/ybshayu/ns/HsaeService;->get(Ljava/lang/String;)Landroid/os/IBinder;

    move-result-object v0

    .line 97
    if-nez v0, :cond_0

    const/4 v0, 0x0

    return-object v0

    .line 98
    :cond_0
    new-instance v1, Lio/github/ybshayu/ns/binder/UsbMusicClient;

    invoke-direct {v1, v0}, Lio/github/ybshayu/ns/binder/UsbMusicClient;-><init>(Landroid/os/IBinder;)V

    return-object v1
.end method

.method private longCall(IJ)J
    .locals 4

    .line 313
    iget-object v0, p0, Lio/github/ybshayu/ns/binder/UsbMusicClient;->svc:Landroid/os/IBinder;

    if-nez v0, :cond_0

    return-wide p2

    .line 314
    :cond_0
    const-string v0, "com.hsae.autosdk.usb.music.IUsbMusicManager"

    invoke-static {v0}, Lio/github/ybshayu/ns/binder/UsbMusicClient;->begin(Ljava/lang/String;)Landroid/os/Parcel;

    move-result-object v0

    .line 315
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 317
    :try_start_0
    iget-object v2, p0, Lio/github/ybshayu/ns/binder/UsbMusicClient;->svc:Landroid/os/IBinder;

    const/4 v3, 0x0

    invoke-interface {v2, p1, v0, v1, v3}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 318
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V

    .line 319
    invoke-virtual {v1}, Landroid/os/Parcel;->readLong()J

    move-result-wide p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 323
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 324
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 319
    return-wide p1

    .line 320
    :catchall_0
    move-exception p1

    .line 321
    nop

    .line 323
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 324
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 321
    return-wide p2
.end method

.method private safeString(ILjava/lang/String;)Ljava/lang/String;
    .locals 4

    .line 329
    iget-object v0, p0, Lio/github/ybshayu/ns/binder/UsbMusicClient;->svc:Landroid/os/IBinder;

    if-nez v0, :cond_0

    return-object p2

    .line 330
    :cond_0
    const-string v0, "com.hsae.autosdk.usb.music.IUsbMusicManager"

    invoke-static {v0}, Lio/github/ybshayu/ns/binder/UsbMusicClient;->begin(Ljava/lang/String;)Landroid/os/Parcel;

    move-result-object v0

    .line 331
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 333
    :try_start_0
    iget-object v2, p0, Lio/github/ybshayu/ns/binder/UsbMusicClient;->svc:Landroid/os/IBinder;

    const/4 v3, 0x0

    invoke-interface {v2, p1, v0, v1, v3}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 334
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V

    .line 335
    invoke-virtual {v1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 336
    if-nez p1, :cond_1

    goto :goto_0

    :cond_1
    move-object p2, p1

    .line 340
    :goto_0
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 341
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 336
    return-object p2

    .line 337
    :catchall_0
    move-exception p1

    .line 338
    nop

    .line 340
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 341
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 338
    return-object p2
.end method


# virtual methods
.method public album()Ljava/lang/String;
    .locals 1

    .line 237
    iget-object v0, p0, Lio/github/ybshayu/ns/binder/UsbMusicClient;->album:Ljava/lang/String;

    if-nez v0, :cond_0

    const-string v0, ""

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lio/github/ybshayu/ns/binder/UsbMusicClient;->album:Ljava/lang/String;

    :goto_0
    return-object v0
.end method

.method public artist()Ljava/lang/String;
    .locals 1

    .line 233
    iget-object v0, p0, Lio/github/ybshayu/ns/binder/UsbMusicClient;->artist:Ljava/lang/String;

    if-nez v0, :cond_0

    const-string v0, ""

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lio/github/ybshayu/ns/binder/UsbMusicClient;->artist:Ljava/lang/String;

    :goto_0
    return-object v0
.end method

.method public dump()V
    .locals 3

    .line 283
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "binder="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lio/github/ybshayu/ns/binder/UsbMusicClient;->svc:Landroid/os/IBinder;

    if-eqz v1, :cond_0

    const/4 v1, 0x1

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, " connected="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lio/github/ybshayu/ns/binder/UsbMusicClient;->connected:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, " playing="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lio/github/ybshayu/ns/binder/UsbMusicClient;->playing:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, " track="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lio/github/ybshayu/ns/binder/UsbMusicClient;->track:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " pos="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Lio/github/ybshayu/ns/binder/UsbMusicClient;->position:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, "/"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Lio/github/ybshayu/ns/binder/UsbMusicClient;->duration:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "UsbMusicClient"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 286
    return-void
.end method

.method public durationMs()J
    .locals 2

    .line 241
    iget-wide v0, p0, Lio/github/ybshayu/ns/binder/UsbMusicClient;->duration:J

    return-wide v0
.end method

.method public durationSec()I
    .locals 5

    .line 258
    iget-wide v0, p0, Lio/github/ybshayu/ns/binder/UsbMusicClient;->duration:J

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-lez v4, :cond_0

    iget-wide v0, p0, Lio/github/ybshayu/ns/binder/UsbMusicClient;->duration:J

    const-wide/16 v2, 0x3e8

    div-long/2addr v0, v2

    long-to-int v1, v0

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    return v1
.end method

.method public hasData()Z
    .locals 1

    .line 271
    iget-object v0, p0, Lio/github/ybshayu/ns/binder/UsbMusicClient;->track:Ljava/lang/String;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lio/github/ybshayu/ns/binder/UsbMusicClient;->track:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public hasService()Z
    .locals 1

    .line 102
    iget-object v0, p0, Lio/github/ybshayu/ns/binder/UsbMusicClient;->svc:Landroid/os/IBinder;

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public isConnected()Z
    .locals 1

    .line 262
    iget-boolean v0, p0, Lio/github/ybshayu/ns/binder/UsbMusicClient;->connected:Z

    return v0
.end method

.method public isPlaying()Z
    .locals 1

    .line 267
    iget-boolean v0, p0, Lio/github/ybshayu/ns/binder/UsbMusicClient;->playing:Z

    return v0
.end method

.method public next()V
    .locals 5

    .line 164
    iget-object v0, p0, Lio/github/ybshayu/ns/binder/UsbMusicClient;->svc:Landroid/os/IBinder;

    if-nez v0, :cond_0

    return-void

    .line 165
    :cond_0
    const-string v0, "com.hsae.autosdk.usb.music.IUsbMusicManager"

    invoke-static {v0}, Lio/github/ybshayu/ns/binder/UsbMusicClient;->begin(Ljava/lang/String;)Landroid/os/Parcel;

    move-result-object v0

    .line 167
    :try_start_0
    iget-object v1, p0, Lio/github/ybshayu/ns/binder/UsbMusicClient;->svc:Landroid/os/IBinder;

    const/16 v2, 0x9

    const/4 v3, 0x0

    const/4 v4, 0x0

    invoke-interface {v1, v2, v0, v3, v4}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 171
    :goto_0
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 172
    goto :goto_1

    .line 168
    :catchall_0
    move-exception v1

    .line 169
    :try_start_1
    const-string v2, "UsbMusicClient"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "next failed: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v2, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_0

    .line 173
    :goto_1
    return-void

    .line 171
    :catchall_1
    move-exception v1

    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 172
    goto :goto_3

    :goto_2
    throw v1

    :goto_3
    goto :goto_2
.end method

.method public pause()V
    .locals 5

    .line 194
    iget-object v0, p0, Lio/github/ybshayu/ns/binder/UsbMusicClient;->svc:Landroid/os/IBinder;

    if-nez v0, :cond_0

    return-void

    .line 195
    :cond_0
    const-string v0, "com.hsae.autosdk.usb.music.IUsbMusicManager"

    invoke-static {v0}, Lio/github/ybshayu/ns/binder/UsbMusicClient;->begin(Ljava/lang/String;)Landroid/os/Parcel;

    move-result-object v0

    .line 197
    :try_start_0
    iget-object v1, p0, Lio/github/ybshayu/ns/binder/UsbMusicClient;->svc:Landroid/os/IBinder;

    const/16 v2, 0x21

    const/4 v3, 0x0

    const/4 v4, 0x0

    invoke-interface {v1, v2, v0, v3, v4}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 201
    :goto_0
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 202
    goto :goto_1

    .line 198
    :catchall_0
    move-exception v1

    .line 199
    :try_start_1
    const-string v2, "UsbMusicClient"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "pause failed: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v2, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_0

    .line 203
    :goto_1
    return-void

    .line 201
    :catchall_1
    move-exception v1

    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 202
    goto :goto_3

    :goto_2
    throw v1

    :goto_3
    goto :goto_2
.end method

.method public play()V
    .locals 6

    .line 177
    iget-object v0, p0, Lio/github/ybshayu/ns/binder/UsbMusicClient;->svc:Landroid/os/IBinder;

    if-nez v0, :cond_0

    return-void

    .line 178
    :cond_0
    const-string v0, "com.hsae.autosdk.usb.music.IUsbMusicManager"

    invoke-static {v0}, Lio/github/ybshayu/ns/binder/UsbMusicClient;->begin(Ljava/lang/String;)Landroid/os/Parcel;

    move-result-object v0

    .line 179
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 181
    const/4 v2, 0x1

    :try_start_0
    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInt(I)V

    .line 182
    iget-object v2, p0, Lio/github/ybshayu/ns/binder/UsbMusicClient;->svc:Landroid/os/IBinder;

    const/16 v3, 0x20

    const/4 v4, 0x0

    invoke-interface {v2, v3, v0, v1, v4}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 183
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 187
    :goto_0
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 188
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 189
    goto :goto_1

    .line 184
    :catchall_0
    move-exception v2

    .line 185
    :try_start_1
    const-string v3, "UsbMusicClient"

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "play failed: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v3, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_0

    .line 190
    :goto_1
    return-void

    .line 187
    :catchall_1
    move-exception v2

    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 188
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 189
    goto :goto_3

    :goto_2
    throw v2

    :goto_3
    goto :goto_2
.end method

.method public positionMs()J
    .locals 2

    .line 245
    iget-wide v0, p0, Lio/github/ybshayu/ns/binder/UsbMusicClient;->position:J

    return-wide v0
.end method

.method public positionSec()I
    .locals 5

    .line 250
    iget-wide v0, p0, Lio/github/ybshayu/ns/binder/UsbMusicClient;->duration:J

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-gtz v4, :cond_0

    const/4 v0, 0x0

    return v0

    .line 251
    :cond_0
    iget-wide v0, p0, Lio/github/ybshayu/ns/binder/UsbMusicClient;->position:J

    .line 252
    cmp-long v4, v0, v2

    if-gez v4, :cond_1

    goto :goto_0

    :cond_1
    move-wide v2, v0

    .line 253
    :goto_0
    iget-wide v0, p0, Lio/github/ybshayu/ns/binder/UsbMusicClient;->duration:J

    cmp-long v4, v2, v0

    if-lez v4, :cond_2

    iget-wide v2, p0, Lio/github/ybshayu/ns/binder/UsbMusicClient;->duration:J

    .line 254
    :cond_2
    const-wide/16 v0, 0x3e8

    div-long/2addr v2, v0

    long-to-int v0, v2

    return v0
.end method

.method public prev()V
    .locals 5

    .line 151
    iget-object v0, p0, Lio/github/ybshayu/ns/binder/UsbMusicClient;->svc:Landroid/os/IBinder;

    if-nez v0, :cond_0

    return-void

    .line 152
    :cond_0
    const-string v0, "com.hsae.autosdk.usb.music.IUsbMusicManager"

    invoke-static {v0}, Lio/github/ybshayu/ns/binder/UsbMusicClient;->begin(Ljava/lang/String;)Landroid/os/Parcel;

    move-result-object v0

    .line 154
    :try_start_0
    iget-object v1, p0, Lio/github/ybshayu/ns/binder/UsbMusicClient;->svc:Landroid/os/IBinder;

    const/16 v2, 0x8

    const/4 v3, 0x0

    const/4 v4, 0x0

    invoke-interface {v1, v2, v0, v3, v4}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 158
    :goto_0
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 159
    goto :goto_1

    .line 155
    :catchall_0
    move-exception v1

    .line 156
    :try_start_1
    const-string v2, "UsbMusicClient"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "prev failed: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v2, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_0

    .line 160
    :goto_1
    return-void

    .line 158
    :catchall_1
    move-exception v1

    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 159
    goto :goto_3

    :goto_2
    throw v1

    :goto_3
    goto :goto_2
.end method

.method public register()Z
    .locals 6

    .line 108
    const-string v0, "UsbMusicClient"

    iget-object v1, p0, Lio/github/ybshayu/ns/binder/UsbMusicClient;->svc:Landroid/os/IBinder;

    const/4 v2, 0x0

    if-eqz v1, :cond_1

    iget-boolean v1, p0, Lio/github/ybshayu/ns/binder/UsbMusicClient;->registered:Z

    if-eqz v1, :cond_0

    goto/16 :goto_0

    .line 109
    :cond_0
    const-string v1, "com.hsae.autosdk.usb.music.IUsbMusicManager"

    invoke-static {v1}, Lio/github/ybshayu/ns/binder/UsbMusicClient;->begin(Ljava/lang/String;)Landroid/os/Parcel;

    move-result-object v1

    .line 111
    :try_start_0
    iget-object v3, p0, Lio/github/ybshayu/ns/binder/UsbMusicClient;->cb:Lio/github/ybshayu/ns/binder/UsbMusicClient$CbStub;

    invoke-virtual {v1, v3}, Landroid/os/Parcel;->writeStrongBinder(Landroid/os/IBinder;)V

    .line 112
    iget-object v3, p0, Lio/github/ybshayu/ns/binder/UsbMusicClient;->svc:Landroid/os/IBinder;

    const/16 v4, 0x17

    const/4 v5, 0x0

    invoke-interface {v3, v4, v1, v5, v2}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 113
    const/4 v3, 0x1

    iput-boolean v3, p0, Lio/github/ybshayu/ns/binder/UsbMusicClient;->registered:Z

    .line 114
    const-string v4, "registerUsbMusicListener -> ok"

    invoke-static {v0, v4}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 119
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 120
    nop

    .line 122
    const/16 v0, 0x1e

    invoke-direct {p0, v0}, Lio/github/ybshayu/ns/binder/UsbMusicClient;->boolCall(I)Z

    move-result v0

    iput-boolean v0, p0, Lio/github/ybshayu/ns/binder/UsbMusicClient;->connected:Z

    .line 123
    const/16 v0, 0xb

    iget-object v1, p0, Lio/github/ybshayu/ns/binder/UsbMusicClient;->track:Ljava/lang/String;

    invoke-direct {p0, v0, v1}, Lio/github/ybshayu/ns/binder/UsbMusicClient;->safeString(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lio/github/ybshayu/ns/binder/UsbMusicClient;->track:Ljava/lang/String;

    .line 124
    const/16 v0, 0xd

    iget-object v1, p0, Lio/github/ybshayu/ns/binder/UsbMusicClient;->artist:Ljava/lang/String;

    invoke-direct {p0, v0, v1}, Lio/github/ybshayu/ns/binder/UsbMusicClient;->safeString(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lio/github/ybshayu/ns/binder/UsbMusicClient;->artist:Ljava/lang/String;

    .line 125
    const/16 v0, 0xc

    iget-object v1, p0, Lio/github/ybshayu/ns/binder/UsbMusicClient;->album:Ljava/lang/String;

    invoke-direct {p0, v0, v1}, Lio/github/ybshayu/ns/binder/UsbMusicClient;->safeString(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lio/github/ybshayu/ns/binder/UsbMusicClient;->album:Ljava/lang/String;

    .line 126
    const/4 v0, 0x3

    iget-wide v1, p0, Lio/github/ybshayu/ns/binder/UsbMusicClient;->duration:J

    invoke-direct {p0, v0, v1, v2}, Lio/github/ybshayu/ns/binder/UsbMusicClient;->longCall(IJ)J

    move-result-wide v0

    iput-wide v0, p0, Lio/github/ybshayu/ns/binder/UsbMusicClient;->duration:J

    .line 127
    const/4 v0, 0x4

    iget-wide v1, p0, Lio/github/ybshayu/ns/binder/UsbMusicClient;->position:J

    invoke-direct {p0, v0, v1, v2}, Lio/github/ybshayu/ns/binder/UsbMusicClient;->longCall(IJ)J

    move-result-wide v0

    iput-wide v0, p0, Lio/github/ybshayu/ns/binder/UsbMusicClient;->position:J

    .line 128
    iget-wide v0, p0, Lio/github/ybshayu/ns/binder/UsbMusicClient;->position:J

    iput-wide v0, p0, Lio/github/ybshayu/ns/binder/UsbMusicClient;->lastPos:J

    .line 129
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    iput-wide v0, p0, Lio/github/ybshayu/ns/binder/UsbMusicClient;->lastPosChangeAt:J

    .line 130
    return v3

    .line 115
    :catchall_0
    move-exception v3

    .line 116
    :try_start_1
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "register failed: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v3}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 117
    nop

    .line 119
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 117
    return v2

    .line 119
    :catchall_1
    move-exception v0

    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 120
    throw v0

    .line 108
    :cond_1
    :goto_0
    return v2
.end method

.method public seek(J)V
    .locals 5

    .line 207
    iget-object v0, p0, Lio/github/ybshayu/ns/binder/UsbMusicClient;->svc:Landroid/os/IBinder;

    if-nez v0, :cond_0

    return-void

    .line 208
    :cond_0
    const-string v0, "com.hsae.autosdk.usb.music.IUsbMusicManager"

    invoke-static {v0}, Lio/github/ybshayu/ns/binder/UsbMusicClient;->begin(Ljava/lang/String;)Landroid/os/Parcel;

    move-result-object v0

    .line 209
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 211
    :try_start_0
    invoke-virtual {v0, p1, p2}, Landroid/os/Parcel;->writeLong(J)V

    .line 212
    iget-object v2, p0, Lio/github/ybshayu/ns/binder/UsbMusicClient;->svc:Landroid/os/IBinder;

    const/16 v3, 0x1a

    const/4 v4, 0x0

    invoke-interface {v2, v3, v0, v1, v4}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 213
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V

    .line 214
    invoke-virtual {v1}, Landroid/os/Parcel;->readLong()J

    .line 215
    iput-wide p1, p0, Lio/github/ybshayu/ns/binder/UsbMusicClient;->position:J

    .line 216
    iput-wide p1, p0, Lio/github/ybshayu/ns/binder/UsbMusicClient;->lastPos:J

    .line 217
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide p1

    iput-wide p1, p0, Lio/github/ybshayu/ns/binder/UsbMusicClient;->lastPosChangeAt:J
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 221
    :goto_0
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 222
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 223
    goto :goto_1

    .line 218
    :catchall_0
    move-exception p1

    .line 219
    :try_start_1
    const-string p2, "UsbMusicClient"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "seek failed: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p2, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_0

    .line 224
    :goto_1
    return-void

    .line 221
    :catchall_1
    move-exception p1

    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 222
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 223
    goto :goto_3

    :goto_2
    throw p1

    :goto_3
    goto :goto_2
.end method

.method public tick()V
    .locals 5

    .line 276
    iget-boolean v0, p0, Lio/github/ybshayu/ns/binder/UsbMusicClient;->playing:Z

    if-eqz v0, :cond_0

    iget-wide v0, p0, Lio/github/ybshayu/ns/binder/UsbMusicClient;->lastPosChangeAt:J

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-lez v4, :cond_0

    .line 277
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    iget-wide v2, p0, Lio/github/ybshayu/ns/binder/UsbMusicClient;->lastPosChangeAt:J

    sub-long/2addr v0, v2

    const-wide/16 v2, 0xbb8

    cmp-long v4, v0, v2

    if-lez v4, :cond_0

    .line 278
    const/4 v0, 0x0

    iput-boolean v0, p0, Lio/github/ybshayu/ns/binder/UsbMusicClient;->playing:Z

    .line 280
    :cond_0
    return-void
.end method

.method public track()Ljava/lang/String;
    .locals 1

    .line 229
    iget-object v0, p0, Lio/github/ybshayu/ns/binder/UsbMusicClient;->track:Ljava/lang/String;

    if-nez v0, :cond_0

    const-string v0, ""

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lio/github/ybshayu/ns/binder/UsbMusicClient;->track:Ljava/lang/String;

    :goto_0
    return-object v0
.end method

.method public unregister()V
    .locals 5

    .line 134
    iget-object v0, p0, Lio/github/ybshayu/ns/binder/UsbMusicClient;->svc:Landroid/os/IBinder;

    if-eqz v0, :cond_1

    iget-boolean v0, p0, Lio/github/ybshayu/ns/binder/UsbMusicClient;->registered:Z

    if-nez v0, :cond_0

    goto :goto_2

    .line 135
    :cond_0
    const-string v0, "com.hsae.autosdk.usb.music.IUsbMusicManager"

    invoke-static {v0}, Lio/github/ybshayu/ns/binder/UsbMusicClient;->begin(Ljava/lang/String;)Landroid/os/Parcel;

    move-result-object v0

    .line 137
    :try_start_0
    iget-object v1, p0, Lio/github/ybshayu/ns/binder/UsbMusicClient;->cb:Lio/github/ybshayu/ns/binder/UsbMusicClient$CbStub;

    invoke-virtual {v0, v1}, Landroid/os/Parcel;->writeStrongBinder(Landroid/os/IBinder;)V

    .line 138
    iget-object v1, p0, Lio/github/ybshayu/ns/binder/UsbMusicClient;->svc:Landroid/os/IBinder;

    const/16 v2, 0x18

    const/4 v3, 0x0

    const/4 v4, 0x0

    invoke-interface {v1, v2, v0, v3, v4}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 139
    iput-boolean v4, p0, Lio/github/ybshayu/ns/binder/UsbMusicClient;->registered:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 143
    :goto_0
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 144
    goto :goto_1

    .line 140
    :catchall_0
    move-exception v1

    .line 141
    :try_start_1
    const-string v2, "UsbMusicClient"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "unregister failed: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v2, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_0

    .line 145
    :goto_1
    return-void

    .line 143
    :catchall_1
    move-exception v1

    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 144
    throw v1

    .line 134
    :cond_1
    :goto_2
    return-void
.end method
