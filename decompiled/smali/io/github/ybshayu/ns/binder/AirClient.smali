.class public final Lio/github/ybshayu/ns/binder/AirClient;
.super Ljava/lang/Object;
.source "AirClient.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lio/github/ybshayu/ns/binder/AirClient$Callback;,
        Lio/github/ybshayu/ns/binder/AirClient$AirData;,
        Lio/github/ybshayu/ns/binder/AirClient$CallbackStub;
    }
.end annotation


# static fields
.field private static final CB_AC:I = 0x2

.field private static final CB_AIR_AMPLIFIER:I = 0x7

.field private static final CB_AIR_CONNECTED:I = 0x10

.field private static final CB_AUTO_STATUS:I = 0x11

.field private static final CB_DESCRIPTOR:Ljava/lang/String; = "com.hsae.autosdk.air.IAirCallback"

.field private static final CB_DISPLAY_STATUS:I = 0xa

.field private static final CB_DUAL:I = 0x5

.field private static final CB_FRONT_DEFROST:I = 0x8

.field private static final CB_INTERNAL_RECYCLE:I = 0x3

.field private static final CB_LEFT_TEMP:I = 0xc

.field private static final CB_MAX_AC:I = 0x1

.field private static final CB_MODE:I = 0x6

.field private static final CB_OUTER_CIRCULATION:I = 0x4

.field private static final CB_REAR_DEFROST:I = 0x9

.field private static final CB_RIGHT_TEMP:I = 0xd

.field private static final CB_SOFTWARE_VERSION:I = 0xf

.field private static final CB_UPGRADE_STATE:I = 0xe

.field private static final CB_WIND_SPEED:I = 0xb

.field private static final DESCRIPTOR:Ljava/lang/String; = "com.hsae.autosdk.air.IAir"

.field private static final TAG:Ljava/lang/String; = "AirClient"

.field private static final T_GET_AC:I = 0xf

.field private static final T_GET_AIR_AMPLIFIER:I = 0xb

.field private static final T_GET_AUTO_MODE:I = 0x2a

.field private static final T_GET_DUAL:I = 0x23

.field private static final T_GET_FRONT_DEFROST:I = 0x1a

.field private static final T_GET_INTERNAL_RECYCLE:I = 0x16

.field private static final T_GET_LEFT_TEMP:I = 0x12

.field private static final T_GET_MAX_AC:I = 0xd

.field private static final T_GET_MODE:I = 0x1f

.field private static final T_GET_OUTER_CIRCULATION:I = 0x18

.field private static final T_GET_PANEL_TYPE:I = 0x2c

.field private static final T_GET_PROJECT_INFO:I = 0x4

.field private static final T_GET_REAR_DEFROST:I = 0x1c

.field private static final T_GET_RIGHT_TEMP:I = 0x14

.field private static final T_GET_WIND_SPEED:I = 0x20

.field private static final T_IS_CONNECTED:I = 0x25

.field private static final T_REGISTER_CALLBACK:I = 0x26

.field private static final T_SET_AC:I = 0xe

.field private static final T_SET_AUTO_MODE:I = 0x2b

.field private static final T_SET_BLEW_FACE:I = 0x6

.field private static final T_SET_BLEW_FACE_FOOT:I = 0x8

.field private static final T_SET_BLEW_FOOT:I = 0x9

.field private static final T_SET_BLEW_FOOT_DEFROST:I = 0x7

.field private static final T_SET_DUAL:I = 0x24

.field private static final T_SET_FRONT_DEFROST:I = 0x19

.field private static final T_SET_INTERNAL_RECYCLE:I = 0x15

.field private static final T_SET_LEFT_TEMP:I = 0x11

.field private static final T_SET_MAX_AC:I = 0xc

.field private static final T_SET_MODE_EX:I = 0x1e

.field private static final T_SET_ON_OFF:I = 0xa

.field private static final T_SET_OUTER_CIRCULATION:I = 0x17

.field private static final T_SET_REAR_DEFROST:I = 0x1b

.field private static final T_SET_RIGHT_TEMP:I = 0x13

.field private static final T_SET_TEMP_BY_VOICE:I = 0x28

.field private static final T_SET_TEMP_ONE_STEP:I = 0x10


# instance fields
.field private callback:Lio/github/ybshayu/ns/binder/AirClient$Callback;

.field private final data:Lio/github/ybshayu/ns/binder/AirClient$AirData;

.field private final remote:Landroid/os/IBinder;

.field private final stub:Lio/github/ybshayu/ns/binder/AirClient$CallbackStub;


# direct methods
.method private constructor <init>(Landroid/os/IBinder;)V
    .locals 1

    .line 113
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 109
    new-instance v0, Lio/github/ybshayu/ns/binder/AirClient$AirData;

    invoke-direct {v0}, Lio/github/ybshayu/ns/binder/AirClient$AirData;-><init>()V

    iput-object v0, p0, Lio/github/ybshayu/ns/binder/AirClient;->data:Lio/github/ybshayu/ns/binder/AirClient$AirData;

    .line 111
    new-instance v0, Lio/github/ybshayu/ns/binder/AirClient$CallbackStub;

    invoke-direct {v0, p0}, Lio/github/ybshayu/ns/binder/AirClient$CallbackStub;-><init>(Lio/github/ybshayu/ns/binder/AirClient;)V

    iput-object v0, p0, Lio/github/ybshayu/ns/binder/AirClient;->stub:Lio/github/ybshayu/ns/binder/AirClient$CallbackStub;

    .line 114
    iput-object p1, p0, Lio/github/ybshayu/ns/binder/AirClient;->remote:Landroid/os/IBinder;

    .line 115
    return-void
.end method

.method static synthetic access$000(Lio/github/ybshayu/ns/binder/AirClient;)Lio/github/ybshayu/ns/binder/AirClient$AirData;
    .locals 0

    .line 25
    iget-object p0, p0, Lio/github/ybshayu/ns/binder/AirClient;->data:Lio/github/ybshayu/ns/binder/AirClient$AirData;

    return-object p0
.end method

.method static synthetic access$100(Lio/github/ybshayu/ns/binder/AirClient;)Lio/github/ybshayu/ns/binder/AirClient$Callback;
    .locals 0

    .line 25
    iget-object p0, p0, Lio/github/ybshayu/ns/binder/AirClient;->callback:Lio/github/ybshayu/ns/binder/AirClient$Callback;

    return-object p0
.end method

.method public static connect()Lio/github/ybshayu/ns/binder/AirClient;
    .locals 2

    .line 118
    const-string v0, "com.hsae.auto.IBINDER_AIR"

    invoke-static {v0}, Lio/github/ybshayu/ns/HsaeService;->get(Ljava/lang/String;)Landroid/os/IBinder;

    move-result-object v0

    .line 119
    if-nez v0, :cond_0

    const/4 v0, 0x0

    return-object v0

    .line 120
    :cond_0
    new-instance v1, Lio/github/ybshayu/ns/binder/AirClient;

    invoke-direct {v1, v0}, Lio/github/ybshayu/ns/binder/AirClient;-><init>(Landroid/os/IBinder;)V

    return-object v1
.end method

.method public static formatTemp(I)Ljava/lang/String;
    .locals 2

    .line 318
    if-gtz p0, :cond_0

    const-string p0, "--"

    return-object p0

    .line 320
    :cond_0
    const/16 v0, 0x64

    if-le p0, v0, :cond_1

    .line 321
    int-to-float p0, p0

    const/high16 v0, 0x41200000    # 10.0f

    div-float/2addr p0, v0

    .line 322
    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/Object;

    const/4 v1, 0x0

    invoke-static {p0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p0

    aput-object p0, v0, v1

    const-string p0, "%.1f"

    invoke-static {p0, v0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 324
    :cond_1
    invoke-static {p0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private getBoolean(IZ)Z
    .locals 4

    .line 285
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v0

    .line 286
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 288
    :try_start_0
    const-string v2, "com.hsae.autosdk.air.IAir"

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 289
    iget-object v2, p0, Lio/github/ybshayu/ns/binder/AirClient;->remote:Landroid/os/IBinder;

    const/4 v3, 0x0

    invoke-interface {v2, p1, v0, v1, v3}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 290
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V

    .line 291
    invoke-virtual {v1}, Landroid/os/Parcel;->readInt()I

    move-result p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz p1, :cond_0

    const/4 v3, 0x1

    .line 295
    :cond_0
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 296
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 291
    return v3

    .line 292
    :catchall_0
    move-exception p1

    .line 293
    nop

    .line 295
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 296
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 293
    return p2
.end method

.method private getInt(II)I
    .locals 4

    .line 301
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v0

    .line 302
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 304
    :try_start_0
    const-string v2, "com.hsae.autosdk.air.IAir"

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 305
    iget-object v2, p0, Lio/github/ybshayu/ns/binder/AirClient;->remote:Landroid/os/IBinder;

    const/4 v3, 0x0

    invoke-interface {v2, p1, v0, v1, v3}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 306
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V

    .line 307
    invoke-virtual {v1}, Landroid/os/Parcel;->readInt()I

    move-result p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 311
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 312
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 307
    return p1

    .line 308
    :catchall_0
    move-exception p1

    .line 309
    nop

    .line 311
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 312
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 309
    return p2
.end method

.method private sendBoolean(IZ)V
    .locals 5

    .line 253
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v0

    .line 254
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 256
    :try_start_0
    const-string v2, "com.hsae.autosdk.air.IAir"

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 257
    const/4 v2, 0x0

    if-eqz p2, :cond_0

    const/4 p2, 0x1

    goto :goto_0

    :cond_0
    const/4 p2, 0x0

    :goto_0
    invoke-virtual {v0, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 258
    iget-object p2, p0, Lio/github/ybshayu/ns/binder/AirClient;->remote:Landroid/os/IBinder;

    invoke-interface {p2, p1, v0, v1, v2}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 259
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 263
    :goto_1
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 264
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 265
    goto :goto_2

    .line 260
    :catchall_0
    move-exception p2

    .line 261
    :try_start_1
    const-string v2, "AirClient"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "sendBoolean("

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, ") failed: "

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v2, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_1

    .line 266
    :goto_2
    return-void

    .line 263
    :catchall_1
    move-exception p1

    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 264
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 265
    goto :goto_4

    :goto_3
    throw p1

    :goto_4
    goto :goto_3
.end method

.method private sendInt(II)V
    .locals 5

    .line 269
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v0

    .line 270
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 272
    :try_start_0
    const-string v2, "com.hsae.autosdk.air.IAir"

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 273
    invoke-virtual {v0, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 274
    iget-object p2, p0, Lio/github/ybshayu/ns/binder/AirClient;->remote:Landroid/os/IBinder;

    const/4 v2, 0x0

    invoke-interface {p2, p1, v0, v1, v2}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 275
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 279
    :goto_0
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 280
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 281
    goto :goto_1

    .line 276
    :catchall_0
    move-exception p2

    .line 277
    :try_start_1
    const-string v2, "AirClient"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "sendInt("

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, ") failed: "

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v2, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_0

    .line 282
    :goto_1
    return-void

    .line 279
    :catchall_1
    move-exception p1

    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 280
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 281
    goto :goto_3

    :goto_2
    throw p1

    :goto_3
    goto :goto_2
.end method


# virtual methods
.method public getData()Lio/github/ybshayu/ns/binder/AirClient$AirData;
    .locals 1

    .line 124
    iget-object v0, p0, Lio/github/ybshayu/ns/binder/AirClient;->data:Lio/github/ybshayu/ns/binder/AirClient$AirData;

    return-object v0
.end method

.method public refresh()V
    .locals 4

    .line 153
    iget-object v0, p0, Lio/github/ybshayu/ns/binder/AirClient;->data:Lio/github/ybshayu/ns/binder/AirClient$AirData;

    const/16 v1, 0x25

    const/4 v2, 0x0

    invoke-direct {p0, v1, v2}, Lio/github/ybshayu/ns/binder/AirClient;->getBoolean(IZ)Z

    move-result v1

    iput-boolean v1, v0, Lio/github/ybshayu/ns/binder/AirClient$AirData;->connected:Z

    .line 154
    iget-object v0, p0, Lio/github/ybshayu/ns/binder/AirClient;->data:Lio/github/ybshayu/ns/binder/AirClient$AirData;

    const/16 v1, 0xf

    invoke-direct {p0, v1, v2}, Lio/github/ybshayu/ns/binder/AirClient;->getBoolean(IZ)Z

    move-result v1

    iput-boolean v1, v0, Lio/github/ybshayu/ns/binder/AirClient$AirData;->ac:Z

    .line 155
    iget-object v0, p0, Lio/github/ybshayu/ns/binder/AirClient;->data:Lio/github/ybshayu/ns/binder/AirClient$AirData;

    const/16 v1, 0xd

    invoke-direct {p0, v1, v2}, Lio/github/ybshayu/ns/binder/AirClient;->getBoolean(IZ)Z

    move-result v1

    iput-boolean v1, v0, Lio/github/ybshayu/ns/binder/AirClient$AirData;->maxAc:Z

    .line 156
    iget-object v0, p0, Lio/github/ybshayu/ns/binder/AirClient;->data:Lio/github/ybshayu/ns/binder/AirClient$AirData;

    const/16 v1, 0x2a

    invoke-direct {p0, v1, v2}, Lio/github/ybshayu/ns/binder/AirClient;->getBoolean(IZ)Z

    move-result v1

    iput-boolean v1, v0, Lio/github/ybshayu/ns/binder/AirClient$AirData;->auto:Z

    .line 157
    iget-object v0, p0, Lio/github/ybshayu/ns/binder/AirClient;->data:Lio/github/ybshayu/ns/binder/AirClient$AirData;

    const/16 v1, 0x23

    invoke-direct {p0, v1, v2}, Lio/github/ybshayu/ns/binder/AirClient;->getBoolean(IZ)Z

    move-result v1

    iput-boolean v1, v0, Lio/github/ybshayu/ns/binder/AirClient$AirData;->dual:Z

    .line 158
    iget-object v0, p0, Lio/github/ybshayu/ns/binder/AirClient;->data:Lio/github/ybshayu/ns/binder/AirClient$AirData;

    const/16 v1, 0x16

    invoke-direct {p0, v1, v2}, Lio/github/ybshayu/ns/binder/AirClient;->getBoolean(IZ)Z

    move-result v1

    iput-boolean v1, v0, Lio/github/ybshayu/ns/binder/AirClient$AirData;->internalRecycle:Z

    .line 159
    iget-object v0, p0, Lio/github/ybshayu/ns/binder/AirClient;->data:Lio/github/ybshayu/ns/binder/AirClient$AirData;

    const/16 v1, 0x18

    invoke-direct {p0, v1, v2}, Lio/github/ybshayu/ns/binder/AirClient;->getBoolean(IZ)Z

    move-result v1

    iput-boolean v1, v0, Lio/github/ybshayu/ns/binder/AirClient$AirData;->outerCirculation:Z

    .line 160
    iget-object v0, p0, Lio/github/ybshayu/ns/binder/AirClient;->data:Lio/github/ybshayu/ns/binder/AirClient$AirData;

    const/16 v1, 0x1a

    invoke-direct {p0, v1, v2}, Lio/github/ybshayu/ns/binder/AirClient;->getBoolean(IZ)Z

    move-result v1

    iput-boolean v1, v0, Lio/github/ybshayu/ns/binder/AirClient$AirData;->frontDefrost:Z

    .line 161
    iget-object v0, p0, Lio/github/ybshayu/ns/binder/AirClient;->data:Lio/github/ybshayu/ns/binder/AirClient$AirData;

    const/16 v1, 0x1c

    invoke-direct {p0, v1, v2}, Lio/github/ybshayu/ns/binder/AirClient;->getBoolean(IZ)Z

    move-result v1

    iput-boolean v1, v0, Lio/github/ybshayu/ns/binder/AirClient$AirData;->rearDefrost:Z

    .line 162
    iget-object v0, p0, Lio/github/ybshayu/ns/binder/AirClient;->data:Lio/github/ybshayu/ns/binder/AirClient$AirData;

    const/16 v1, 0x12

    const/4 v3, -0x1

    invoke-direct {p0, v1, v3}, Lio/github/ybshayu/ns/binder/AirClient;->getInt(II)I

    move-result v1

    iput v1, v0, Lio/github/ybshayu/ns/binder/AirClient$AirData;->leftTemp:I

    .line 163
    iget-object v0, p0, Lio/github/ybshayu/ns/binder/AirClient;->data:Lio/github/ybshayu/ns/binder/AirClient$AirData;

    const/16 v1, 0x14

    invoke-direct {p0, v1, v3}, Lio/github/ybshayu/ns/binder/AirClient;->getInt(II)I

    move-result v1

    iput v1, v0, Lio/github/ybshayu/ns/binder/AirClient$AirData;->rightTemp:I

    .line 164
    iget-object v0, p0, Lio/github/ybshayu/ns/binder/AirClient;->data:Lio/github/ybshayu/ns/binder/AirClient$AirData;

    const/16 v1, 0x20

    invoke-direct {p0, v1, v2}, Lio/github/ybshayu/ns/binder/AirClient;->getInt(II)I

    move-result v1

    iput v1, v0, Lio/github/ybshayu/ns/binder/AirClient$AirData;->windSpeed:I

    .line 165
    iget-object v0, p0, Lio/github/ybshayu/ns/binder/AirClient;->data:Lio/github/ybshayu/ns/binder/AirClient$AirData;

    const/16 v1, 0x1f

    invoke-direct {p0, v1, v2}, Lio/github/ybshayu/ns/binder/AirClient;->getInt(II)I

    move-result v1

    iput v1, v0, Lio/github/ybshayu/ns/binder/AirClient$AirData;->mode:I

    .line 166
    iget-object v0, p0, Lio/github/ybshayu/ns/binder/AirClient;->data:Lio/github/ybshayu/ns/binder/AirClient$AirData;

    const/16 v1, 0x2c

    invoke-direct {p0, v1, v2}, Lio/github/ybshayu/ns/binder/AirClient;->getInt(II)I

    move-result v1

    iput v1, v0, Lio/github/ybshayu/ns/binder/AirClient$AirData;->panelType:I

    .line 167
    iget-object v0, p0, Lio/github/ybshayu/ns/binder/AirClient;->data:Lio/github/ybshayu/ns/binder/AirClient$AirData;

    iget v1, v0, Lio/github/ybshayu/ns/binder/AirClient$AirData;->windSpeed:I

    if-lez v1, :cond_0

    const/4 v2, 0x1

    :cond_0
    iput-boolean v2, v0, Lio/github/ybshayu/ns/binder/AirClient$AirData;->onOff:Z

    .line 168
    return-void
.end method

.method public register()Z
    .locals 7

    .line 132
    const-string v0, "AirClient"

    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 133
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v2

    .line 135
    const/4 v3, 0x0

    :try_start_0
    const-string v4, "com.hsae.autosdk.air.IAir"

    invoke-virtual {v1, v4}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 136
    iget-object v4, p0, Lio/github/ybshayu/ns/binder/AirClient;->stub:Lio/github/ybshayu/ns/binder/AirClient$CallbackStub;

    invoke-virtual {v1, v4}, Landroid/os/Parcel;->writeStrongBinder(Landroid/os/IBinder;)V

    .line 137
    iget-object v4, p0, Lio/github/ybshayu/ns/binder/AirClient;->remote:Landroid/os/IBinder;

    const/16 v5, 0x26

    invoke-interface {v4, v5, v1, v2, v3}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 138
    invoke-virtual {v2}, Landroid/os/Parcel;->readException()V

    .line 139
    const-string v4, "registerAirCallback ok"

    invoke-static {v0, v4}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 140
    invoke-virtual {p0}, Lio/github/ybshayu/ns/binder/AirClient;->refresh()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 141
    const/4 v0, 0x1

    .line 146
    invoke-virtual {v2}, Landroid/os/Parcel;->recycle()V

    .line 147
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 141
    return v0

    .line 142
    :catchall_0
    move-exception v4

    .line 143
    :try_start_1
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "registerAirCallback failed: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v0, v4}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 144
    nop

    .line 146
    invoke-virtual {v2}, Landroid/os/Parcel;->recycle()V

    .line 147
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 144
    return v3

    .line 146
    :catchall_1
    move-exception v0

    invoke-virtual {v2}, Landroid/os/Parcel;->recycle()V

    .line 147
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 148
    throw v0
.end method

.method public setAc(Z)V
    .locals 1

    .line 178
    const/16 v0, 0xe

    invoke-direct {p0, v0, p1}, Lio/github/ybshayu/ns/binder/AirClient;->sendBoolean(IZ)V

    .line 179
    iget-object v0, p0, Lio/github/ybshayu/ns/binder/AirClient;->data:Lio/github/ybshayu/ns/binder/AirClient$AirData;

    iput-boolean p1, v0, Lio/github/ybshayu/ns/binder/AirClient$AirData;->ac:Z

    .line 180
    return-void
.end method

.method public setAutoMode(Z)V
    .locals 1

    .line 183
    const/16 v0, 0x2b

    invoke-direct {p0, v0, p1}, Lio/github/ybshayu/ns/binder/AirClient;->sendBoolean(IZ)V

    .line 184
    iget-object v0, p0, Lio/github/ybshayu/ns/binder/AirClient;->data:Lio/github/ybshayu/ns/binder/AirClient$AirData;

    iput-boolean p1, v0, Lio/github/ybshayu/ns/binder/AirClient$AirData;->auto:Z

    .line 185
    return-void
.end method

.method public setCallback(Lio/github/ybshayu/ns/binder/AirClient$Callback;)V
    .locals 0

    .line 128
    iput-object p1, p0, Lio/github/ybshayu/ns/binder/AirClient;->callback:Lio/github/ybshayu/ns/binder/AirClient$Callback;

    .line 129
    return-void
.end method

.method public setDual(Z)V
    .locals 1

    .line 188
    const/16 v0, 0x24

    invoke-direct {p0, v0, p1}, Lio/github/ybshayu/ns/binder/AirClient;->sendBoolean(IZ)V

    .line 189
    iget-object v0, p0, Lio/github/ybshayu/ns/binder/AirClient;->data:Lio/github/ybshayu/ns/binder/AirClient$AirData;

    iput-boolean p1, v0, Lio/github/ybshayu/ns/binder/AirClient$AirData;->dual:Z

    .line 190
    return-void
.end method

.method public setFrontDefrost(Z)V
    .locals 1

    .line 203
    const/16 v0, 0x19

    invoke-direct {p0, v0, p1}, Lio/github/ybshayu/ns/binder/AirClient;->sendBoolean(IZ)V

    .line 204
    iget-object v0, p0, Lio/github/ybshayu/ns/binder/AirClient;->data:Lio/github/ybshayu/ns/binder/AirClient$AirData;

    iput-boolean p1, v0, Lio/github/ybshayu/ns/binder/AirClient$AirData;->frontDefrost:Z

    .line 205
    return-void
.end method

.method public setInternalRecycle(Z)V
    .locals 1

    .line 193
    const/16 v0, 0x15

    invoke-direct {p0, v0, p1}, Lio/github/ybshayu/ns/binder/AirClient;->sendBoolean(IZ)V

    .line 194
    iget-object v0, p0, Lio/github/ybshayu/ns/binder/AirClient;->data:Lio/github/ybshayu/ns/binder/AirClient$AirData;

    iput-boolean p1, v0, Lio/github/ybshayu/ns/binder/AirClient$AirData;->internalRecycle:Z

    .line 195
    return-void
.end method

.method public setLeftTemperature(I)V
    .locals 1

    .line 223
    const/16 v0, 0x11

    invoke-direct {p0, v0, p1}, Lio/github/ybshayu/ns/binder/AirClient;->sendInt(II)V

    .line 224
    iget-object v0, p0, Lio/github/ybshayu/ns/binder/AirClient;->data:Lio/github/ybshayu/ns/binder/AirClient$AirData;

    iput p1, v0, Lio/github/ybshayu/ns/binder/AirClient$AirData;->leftTemp:I

    .line 225
    return-void
.end method

.method public setMaxAc(Z)V
    .locals 1

    .line 213
    const/16 v0, 0xc

    invoke-direct {p0, v0, p1}, Lio/github/ybshayu/ns/binder/AirClient;->sendBoolean(IZ)V

    .line 214
    iget-object v0, p0, Lio/github/ybshayu/ns/binder/AirClient;->data:Lio/github/ybshayu/ns/binder/AirClient$AirData;

    iput-boolean p1, v0, Lio/github/ybshayu/ns/binder/AirClient$AirData;->maxAc:Z

    .line 215
    return-void
.end method

.method public setMode(I)V
    .locals 1

    .line 218
    const/16 v0, 0x1e

    invoke-direct {p0, v0, p1}, Lio/github/ybshayu/ns/binder/AirClient;->sendInt(II)V

    .line 219
    iget-object v0, p0, Lio/github/ybshayu/ns/binder/AirClient;->data:Lio/github/ybshayu/ns/binder/AirClient$AirData;

    iput p1, v0, Lio/github/ybshayu/ns/binder/AirClient$AirData;->mode:I

    .line 220
    return-void
.end method

.method public setOnOff(Z)V
    .locals 1

    .line 173
    const/16 v0, 0xa

    invoke-direct {p0, v0, p1}, Lio/github/ybshayu/ns/binder/AirClient;->sendBoolean(IZ)V

    .line 174
    iget-object v0, p0, Lio/github/ybshayu/ns/binder/AirClient;->data:Lio/github/ybshayu/ns/binder/AirClient$AirData;

    iput-boolean p1, v0, Lio/github/ybshayu/ns/binder/AirClient$AirData;->onOff:Z

    .line 175
    return-void
.end method

.method public setOuterCirculation(Z)V
    .locals 1

    .line 198
    const/16 v0, 0x17

    invoke-direct {p0, v0, p1}, Lio/github/ybshayu/ns/binder/AirClient;->sendBoolean(IZ)V

    .line 199
    iget-object v0, p0, Lio/github/ybshayu/ns/binder/AirClient;->data:Lio/github/ybshayu/ns/binder/AirClient$AirData;

    iput-boolean p1, v0, Lio/github/ybshayu/ns/binder/AirClient$AirData;->outerCirculation:Z

    .line 200
    return-void
.end method

.method public setRearDefrost(Z)V
    .locals 1

    .line 208
    const/16 v0, 0x1b

    invoke-direct {p0, v0, p1}, Lio/github/ybshayu/ns/binder/AirClient;->sendBoolean(IZ)V

    .line 209
    iget-object v0, p0, Lio/github/ybshayu/ns/binder/AirClient;->data:Lio/github/ybshayu/ns/binder/AirClient$AirData;

    iput-boolean p1, v0, Lio/github/ybshayu/ns/binder/AirClient$AirData;->rearDefrost:Z

    .line 210
    return-void
.end method

.method public setRightTemperature(I)V
    .locals 1

    .line 228
    const/16 v0, 0x13

    invoke-direct {p0, v0, p1}, Lio/github/ybshayu/ns/binder/AirClient;->sendInt(II)V

    .line 229
    iget-object v0, p0, Lio/github/ybshayu/ns/binder/AirClient;->data:Lio/github/ybshayu/ns/binder/AirClient$AirData;

    iput p1, v0, Lio/github/ybshayu/ns/binder/AirClient$AirData;->rightTemp:I

    .line 230
    return-void
.end method

.method public stepTemperature(IZ)V
    .locals 4

    .line 234
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v0

    .line 235
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 237
    :try_start_0
    const-string v2, "com.hsae.autosdk.air.IAir"

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 238
    invoke-virtual {v0, p1}, Landroid/os/Parcel;->writeInt(I)V

    .line 239
    const/4 p1, 0x0

    if-eqz p2, :cond_0

    const/4 p2, 0x1

    goto :goto_0

    :cond_0
    const/4 p2, 0x0

    :goto_0
    invoke-virtual {v0, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 240
    iget-object p2, p0, Lio/github/ybshayu/ns/binder/AirClient;->remote:Landroid/os/IBinder;

    const/16 v2, 0x10

    invoke-interface {p2, v2, v0, v1, p1}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 241
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 245
    :goto_1
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 246
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 247
    goto :goto_2

    .line 242
    :catchall_0
    move-exception p1

    .line 243
    :try_start_1
    const-string p2, "AirClient"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "setTemperatureOneStep failed: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p2, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_1

    .line 248
    :goto_2
    return-void

    .line 245
    :catchall_1
    move-exception p1

    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 246
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 247
    goto :goto_4

    :goto_3
    throw p1

    :goto_4
    goto :goto_3
.end method
