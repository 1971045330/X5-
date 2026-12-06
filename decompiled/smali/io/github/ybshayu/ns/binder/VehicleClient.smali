.class public final Lio/github/ybshayu/ns/binder/VehicleClient;
.super Ljava/lang/Object;
.source "VehicleClient.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lio/github/ybshayu/ns/binder/VehicleClient$Callback;,
        Lio/github/ybshayu/ns/binder/VehicleClient$VehicleData;,
        Lio/github/ybshayu/ns/binder/VehicleClient$CallbackStub;
    }
.end annotation


# static fields
.field private static final CB_ABS:I = 0x5

.field private static final CB_ACC:I = 0x1d

.field private static final CB_AVG_FUEL:I = 0xb

.field private static final CB_BATTERY:I = 0x14

.field private static final CB_BRAKE_FORCE:I = 0xe

.field private static final CB_DESCRIPTOR:Ljava/lang/String; = "com.hsae.autosdk.vehicle.IVehicleCallback"

.field private static final CB_DOOR:I = 0x1a

.field private static final CB_ENGINE:I = 0x2

.field private static final CB_ENGINE_RPM:I = 0xc

.field private static final CB_EPS:I = 0x4

.field private static final CB_GEAR:I = 0x7

.field private static final CB_HYDRAULIC_OIL:I = 0x1

.field private static final CB_IGN:I = 0x18

.field private static final CB_ILL_STATE:I = 0x12

.field private static final CB_KEY_LEAVE:I = 0x1c

.field private static final CB_LANE_WARNING:I = 0x6

.field private static final CB_MILEAGE:I = 0xf

.field private static final CB_PARKING:I = 0x1b

.field private static final CB_REMAINING_OIL:I = 0xa

.field private static final CB_SAFETY_BELT:I = 0x17

.field private static final CB_SPEED:I = 0x15

.field private static final CB_SPEED_PULSE:I = 0x8

.field private static final CB_STEER_ANGLE:I = 0x9

.field private static final CB_STEER_SPEED:I = 0x19

.field private static final CB_THROTTLE:I = 0xd

.field private static final CB_TOTAL_MILEAGE:I = 0x10

.field private static final CB_TURN_SIGNALS:I = 0x11

.field private static final CB_VDC:I = 0x3

.field private static final CB_WIPER:I = 0x13

.field private static final DESCRIPTOR:Ljava/lang/String; = "com.hsae.autosdk.vehicle.IVehicle"

.field private static final TAG:Ljava/lang/String; = "VehicleClient"

.field private static final T_GET_DOOR_STATE:I = 0x8

.field private static final T_GET_IGN_STATE:I = 0x9

.field private static final T_GET_KEY_LEAVE:I = 0x6

.field private static final T_GET_PARK_STATE:I = 0x7

.field private static final T_GET_PRODUCT_TYPE_MCU:I = 0xe

.field private static final T_GET_SAFT_BELT:I = 0xa

.field private static final T_GET_SPEED:I = 0xc

.field private static final T_GET_TURN_LIGHT:I = 0xd

.field private static final T_GET_VEHICLE_TYPE:I = 0x5

.field private static final T_IS_ACC_ON:I = 0x4

.field private static final T_IS_SAFETY_LOCK:I = 0x3

.field private static final T_REGISTER:I = 0x1

.field private static final T_UNREGISTER:I = 0x2


# instance fields
.field private callback:Lio/github/ybshayu/ns/binder/VehicleClient$Callback;

.field private final data:Lio/github/ybshayu/ns/binder/VehicleClient$VehicleData;

.field private registered:Z

.field private final remote:Landroid/os/IBinder;

.field public final seenCodes:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private final stub:Lio/github/ybshayu/ns/binder/VehicleClient$CallbackStub;


# direct methods
.method private constructor <init>(Landroid/os/IBinder;)V
    .locals 1

    .line 131
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 119
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    iput-object v0, p0, Lio/github/ybshayu/ns/binder/VehicleClient;->seenCodes:Ljava/util/Set;

    .line 126
    new-instance v0, Lio/github/ybshayu/ns/binder/VehicleClient$VehicleData;

    invoke-direct {v0}, Lio/github/ybshayu/ns/binder/VehicleClient$VehicleData;-><init>()V

    iput-object v0, p0, Lio/github/ybshayu/ns/binder/VehicleClient;->data:Lio/github/ybshayu/ns/binder/VehicleClient$VehicleData;

    .line 128
    new-instance v0, Lio/github/ybshayu/ns/binder/VehicleClient$CallbackStub;

    invoke-direct {v0, p0}, Lio/github/ybshayu/ns/binder/VehicleClient$CallbackStub;-><init>(Lio/github/ybshayu/ns/binder/VehicleClient;)V

    iput-object v0, p0, Lio/github/ybshayu/ns/binder/VehicleClient;->stub:Lio/github/ybshayu/ns/binder/VehicleClient$CallbackStub;

    .line 129
    const/4 v0, 0x0

    iput-boolean v0, p0, Lio/github/ybshayu/ns/binder/VehicleClient;->registered:Z

    .line 132
    iput-object p1, p0, Lio/github/ybshayu/ns/binder/VehicleClient;->remote:Landroid/os/IBinder;

    .line 133
    return-void
.end method

.method static synthetic access$000(Lio/github/ybshayu/ns/binder/VehicleClient;)Lio/github/ybshayu/ns/binder/VehicleClient$VehicleData;
    .locals 0

    .line 24
    iget-object p0, p0, Lio/github/ybshayu/ns/binder/VehicleClient;->data:Lio/github/ybshayu/ns/binder/VehicleClient$VehicleData;

    return-object p0
.end method

.method static synthetic access$100(Lio/github/ybshayu/ns/binder/VehicleClient;)Lio/github/ybshayu/ns/binder/VehicleClient$Callback;
    .locals 0

    .line 24
    iget-object p0, p0, Lio/github/ybshayu/ns/binder/VehicleClient;->callback:Lio/github/ybshayu/ns/binder/VehicleClient$Callback;

    return-object p0
.end method

.method private callBoolean(IZ)Z
    .locals 4

    .line 247
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v0

    .line 248
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 250
    :try_start_0
    const-string v2, "com.hsae.autosdk.vehicle.IVehicle"

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 251
    iget-object v2, p0, Lio/github/ybshayu/ns/binder/VehicleClient;->remote:Landroid/os/IBinder;

    const/4 v3, 0x0

    invoke-interface {v2, p1, v0, v1, v3}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 252
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V

    .line 253
    invoke-virtual {v1}, Landroid/os/Parcel;->readInt()I

    move-result p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz p1, :cond_0

    const/4 v3, 0x1

    .line 257
    :cond_0
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 258
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 253
    return v3

    .line 254
    :catchall_0
    move-exception p1

    .line 255
    nop

    .line 257
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 258
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 255
    return p2
.end method

.method private callInt(II)I
    .locals 4

    .line 263
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v0

    .line 264
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 266
    :try_start_0
    const-string v2, "com.hsae.autosdk.vehicle.IVehicle"

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 267
    iget-object v2, p0, Lio/github/ybshayu/ns/binder/VehicleClient;->remote:Landroid/os/IBinder;

    const/4 v3, 0x0

    invoke-interface {v2, p1, v0, v1, v3}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 268
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V

    .line 269
    invoke-virtual {v1}, Landroid/os/Parcel;->readInt()I

    move-result p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 273
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 274
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 269
    return p1

    .line 270
    :catchall_0
    move-exception p1

    .line 271
    nop

    .line 273
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 274
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 271
    return p2
.end method

.method private callIntArray(I)[I
    .locals 4

    .line 279
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v0

    .line 280
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 282
    const/4 v2, 0x0

    :try_start_0
    const-string v3, "com.hsae.autosdk.vehicle.IVehicle"

    invoke-virtual {v0, v3}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 283
    iget-object v3, p0, Lio/github/ybshayu/ns/binder/VehicleClient;->remote:Landroid/os/IBinder;

    invoke-interface {v3, p1, v0, v1, v2}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 284
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V

    .line 285
    invoke-virtual {v1}, Landroid/os/Parcel;->createIntArray()[I

    move-result-object p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 289
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 290
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 285
    return-object p1

    .line 286
    :catchall_0
    move-exception p1

    .line 287
    :try_start_1
    new-array p1, v2, [I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 289
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 290
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 287
    return-object p1

    .line 289
    :catchall_1
    move-exception p1

    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 290
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 291
    throw p1
.end method

.method public static connect()Lio/github/ybshayu/ns/binder/VehicleClient;
    .locals 2

    .line 136
    const-string v0, "com.hsae.auto.IBINDER_VEHICLE"

    invoke-static {v0}, Lio/github/ybshayu/ns/HsaeService;->get(Ljava/lang/String;)Landroid/os/IBinder;

    move-result-object v0

    .line 137
    if-nez v0, :cond_0

    const/4 v0, 0x0

    return-object v0

    .line 138
    :cond_0
    new-instance v1, Lio/github/ybshayu/ns/binder/VehicleClient;

    invoke-direct {v1, v0}, Lio/github/ybshayu/ns/binder/VehicleClient;-><init>(Landroid/os/IBinder;)V

    return-object v1
.end method


# virtual methods
.method public getData()Lio/github/ybshayu/ns/binder/VehicleClient$VehicleData;
    .locals 1

    .line 142
    iget-object v0, p0, Lio/github/ybshayu/ns/binder/VehicleClient;->data:Lio/github/ybshayu/ns/binder/VehicleClient$VehicleData;

    return-object v0
.end method

.method public getDoorState()[Z
    .locals 5

    .line 225
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v0

    .line 226
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 228
    const/4 v2, 0x0

    :try_start_0
    const-string v3, "com.hsae.autosdk.vehicle.IVehicle"

    invoke-virtual {v0, v3}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 229
    iget-object v3, p0, Lio/github/ybshayu/ns/binder/VehicleClient;->remote:Landroid/os/IBinder;

    const/16 v4, 0x8

    invoke-interface {v3, v4, v0, v1, v2}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 230
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V

    .line 231
    invoke-virtual {v1}, Landroid/os/Parcel;->createBooleanArray()[Z

    move-result-object v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 235
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 236
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 231
    return-object v2

    .line 232
    :catchall_0
    move-exception v3

    .line 233
    :try_start_1
    new-array v2, v2, [Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 235
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 236
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 233
    return-object v2

    .line 235
    :catchall_1
    move-exception v2

    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 236
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 237
    throw v2
.end method

.method public getIgnState()Z
    .locals 2

    .line 209
    const/16 v0, 0x9

    const/4 v1, 0x0

    invoke-direct {p0, v0, v1}, Lio/github/ybshayu/ns/binder/VehicleClient;->callBoolean(IZ)Z

    move-result v0

    return v0
.end method

.method public getParkState()I
    .locals 2

    .line 213
    const/4 v0, 0x7

    const/4 v1, -0x1

    invoke-direct {p0, v0, v1}, Lio/github/ybshayu/ns/binder/VehicleClient;->callInt(II)I

    move-result v0

    return v0
.end method

.method public getSaftBelt()[I
    .locals 1

    .line 241
    const/16 v0, 0xa

    invoke-direct {p0, v0}, Lio/github/ybshayu/ns/binder/VehicleClient;->callIntArray(I)[I

    move-result-object v0

    return-object v0
.end method

.method public getSpeed()I
    .locals 2

    .line 201
    const/16 v0, 0xc

    const/4 v1, -0x1

    invoke-direct {p0, v0, v1}, Lio/github/ybshayu/ns/binder/VehicleClient;->callInt(II)I

    move-result v0

    return v0
.end method

.method public getTurnLight()I
    .locals 2

    .line 217
    const/16 v0, 0xd

    const/4 v1, 0x0

    invoke-direct {p0, v0, v1}, Lio/github/ybshayu/ns/binder/VehicleClient;->callInt(II)I

    move-result v0

    return v0
.end method

.method public getVehicleType()I
    .locals 2

    .line 221
    const/4 v0, 0x5

    const/4 v1, -0x1

    invoke-direct {p0, v0, v1}, Lio/github/ybshayu/ns/binder/VehicleClient;->callInt(II)I

    move-result v0

    return v0
.end method

.method public isAccOn()Z
    .locals 2

    .line 205
    const/4 v0, 0x4

    const/4 v1, 0x0

    invoke-direct {p0, v0, v1}, Lio/github/ybshayu/ns/binder/VehicleClient;->callBoolean(IZ)Z

    move-result v0

    return v0
.end method

.method public register(Ljava/lang/String;)Z
    .locals 7

    .line 154
    const-string v0, "register failed: "

    const-string v1, "VehicleClient"

    iget-object v2, p0, Lio/github/ybshayu/ns/binder/VehicleClient;->remote:Landroid/os/IBinder;

    const/4 v3, 0x0

    if-nez v2, :cond_0

    return v3

    .line 155
    :cond_0
    invoke-static {p1}, Lio/github/ybshayu/ns/AuthKey;->buildNeverExpire(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 156
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v4

    .line 157
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v5

    .line 158
    nop

    .line 160
    :try_start_0
    const-string v6, "com.hsae.autosdk.vehicle.IVehicle"

    invoke-virtual {v4, v6}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 161
    iget-object v6, p0, Lio/github/ybshayu/ns/binder/VehicleClient;->stub:Lio/github/ybshayu/ns/binder/VehicleClient$CallbackStub;

    invoke-virtual {v4, v6}, Landroid/os/Parcel;->writeStrongBinder(Landroid/os/IBinder;)V

    .line 162
    invoke-virtual {v4, p1}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 163
    invoke-virtual {v4, v2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 164
    iget-object p1, p0, Lio/github/ybshayu/ns/binder/VehicleClient;->remote:Landroid/os/IBinder;

    const/4 v2, 0x1

    invoke-interface {p1, v2, v4, v5, v3}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 165
    invoke-virtual {v5}, Landroid/os/Parcel;->readException()V

    .line 166
    invoke-virtual {v5}, Landroid/os/Parcel;->readInt()I

    move-result p1

    if-eqz p1, :cond_1

    const/4 v3, 0x1

    .line 167
    :cond_1
    iput-boolean v3, p0, Lio/github/ybshayu/ns/binder/VehicleClient;->registered:Z

    .line 168
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "registerVehicleCallback -> "

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 171
    :catchall_0
    move-exception p1

    .line 172
    :try_start_1
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0

    .line 169
    :catch_0
    move-exception p1

    .line 170
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 174
    :goto_0
    invoke-virtual {v5}, Landroid/os/Parcel;->recycle()V

    .line 175
    invoke-virtual {v4}, Landroid/os/Parcel;->recycle()V

    .line 176
    nop

    .line 177
    return v3

    .line 174
    :catchall_1
    move-exception p1

    invoke-virtual {v5}, Landroid/os/Parcel;->recycle()V

    .line 175
    invoke-virtual {v4}, Landroid/os/Parcel;->recycle()V

    .line 176
    throw p1
.end method

.method public setCallback(Lio/github/ybshayu/ns/binder/VehicleClient$Callback;)V
    .locals 0

    .line 146
    iput-object p1, p0, Lio/github/ybshayu/ns/binder/VehicleClient;->callback:Lio/github/ybshayu/ns/binder/VehicleClient$Callback;

    .line 147
    return-void
.end method

.method public unregister()V
    .locals 6

    .line 181
    iget-object v0, p0, Lio/github/ybshayu/ns/binder/VehicleClient;->remote:Landroid/os/IBinder;

    if-eqz v0, :cond_1

    iget-boolean v0, p0, Lio/github/ybshayu/ns/binder/VehicleClient;->registered:Z

    if-nez v0, :cond_0

    goto :goto_2

    .line 182
    :cond_0
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v0

    .line 183
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 185
    :try_start_0
    const-string v2, "com.hsae.autosdk.vehicle.IVehicle"

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 186
    iget-object v2, p0, Lio/github/ybshayu/ns/binder/VehicleClient;->stub:Lio/github/ybshayu/ns/binder/VehicleClient$CallbackStub;

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeStrongBinder(Landroid/os/IBinder;)V

    .line 187
    iget-object v2, p0, Lio/github/ybshayu/ns/binder/VehicleClient;->remote:Landroid/os/IBinder;

    const/4 v3, 0x2

    const/4 v4, 0x0

    invoke-interface {v2, v3, v0, v1, v4}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 188
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V

    .line 189
    iput-boolean v4, p0, Lio/github/ybshayu/ns/binder/VehicleClient;->registered:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 193
    :goto_0
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 194
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 195
    goto :goto_1

    .line 190
    :catchall_0
    move-exception v2

    .line 191
    :try_start_1
    const-string v3, "VehicleClient"

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "unregister failed: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v3, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_0

    .line 196
    :goto_1
    return-void

    .line 193
    :catchall_1
    move-exception v2

    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 194
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 195
    throw v2

    .line 181
    :cond_1
    :goto_2
    return-void
.end method
