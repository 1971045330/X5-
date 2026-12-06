.class public final Lio/github/ybshayu/ns/binder/RadioClient;
.super Ljava/lang/Object;
.source "RadioClient.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lio/github/ybshayu/ns/binder/RadioClient$RadioInfo;,
        Lio/github/ybshayu/ns/binder/RadioClient$StateStub;,
        Lio/github/ybshayu/ns/binder/RadioClient$CbStub;,
        Lio/github/ybshayu/ns/binder/RadioClient$Listener;
    }
.end annotation


# static fields
.field private static final CB_DESC:Ljava/lang/String; = "com.hsae.autosdk.radio.IRadioCallback"

.field private static final MGR_DESC:Ljava/lang/String; = "com.hsae.autosdk.radio.IRadioManager"

.field private static final MGR_GET_INFO:I = 0x10

.field private static final MGR_NEXT:I = 0x4

.field private static final MGR_PAUSE:I = 0x6

.field private static final MGR_PLAY:I = 0x5

.field private static final MGR_PREV:I = 0x3

.field private static final MGR_REG_STATE:I = 0xe

.field private static final MGR_UNREG_STATE:I = 0xf

.field private static final RADIO_DESC:Ljava/lang/String; = "com.hsae.autosdk.radio.IRadio"

.field private static final RADIO_PAUSE:I = 0xe

.field private static final RADIO_PLAY:I = 0xd

.field private static final RADIO_REG_CB:I = 0xb

.field private static final RADIO_UNREG_CB:I = 0xc

.field private static final STEREO_OFF_HOLD_MS:J = 0xbb8L

.field private static final ST_DESC:Ljava/lang/String; = "com.hsae.autosdk.radio.IRadioStateListener"

.field private static final TAG:Ljava/lang/String; = "RadioClient"


# instance fields
.field private band:I

.field private cbRegistered:Z

.field private final cbStub:Lio/github/ybshayu/ns/binder/RadioClient$CbStub;

.field private freq:D

.field private final listener:Lio/github/ybshayu/ns/binder/RadioClient$Listener;

.field private final mgr:Landroid/os/IBinder;

.field private name:Ljava/lang/String;

.field private presetIndex:J

.field private final radio:Landroid/os/IBinder;

.field private stateRegistered:Z

.field private final stateStub:Lio/github/ybshayu/ns/binder/RadioClient$StateStub;

.field private stereoOffSince:J

.field private stereoStable:Z


# direct methods
.method private constructor <init>(Landroid/os/IBinder;Landroid/os/IBinder;Lio/github/ybshayu/ns/binder/RadioClient$Listener;)V
    .locals 2

    .line 97
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 84
    new-instance v0, Lio/github/ybshayu/ns/binder/RadioClient$StateStub;

    invoke-direct {v0, p0}, Lio/github/ybshayu/ns/binder/RadioClient$StateStub;-><init>(Lio/github/ybshayu/ns/binder/RadioClient;)V

    iput-object v0, p0, Lio/github/ybshayu/ns/binder/RadioClient;->stateStub:Lio/github/ybshayu/ns/binder/RadioClient$StateStub;

    .line 85
    new-instance v0, Lio/github/ybshayu/ns/binder/RadioClient$CbStub;

    invoke-direct {v0, p0}, Lio/github/ybshayu/ns/binder/RadioClient$CbStub;-><init>(Lio/github/ybshayu/ns/binder/RadioClient;)V

    iput-object v0, p0, Lio/github/ybshayu/ns/binder/RadioClient;->cbStub:Lio/github/ybshayu/ns/binder/RadioClient$CbStub;

    .line 90
    const/4 v0, -0x1

    iput v0, p0, Lio/github/ybshayu/ns/binder/RadioClient;->band:I

    .line 91
    const-wide/high16 v0, -0x4010000000000000L    # -1.0

    iput-wide v0, p0, Lio/github/ybshayu/ns/binder/RadioClient;->freq:D

    .line 94
    const-wide/16 v0, -0x1

    iput-wide v0, p0, Lio/github/ybshayu/ns/binder/RadioClient;->presetIndex:J

    .line 95
    const-string v0, ""

    iput-object v0, p0, Lio/github/ybshayu/ns/binder/RadioClient;->name:Ljava/lang/String;

    .line 98
    iput-object p1, p0, Lio/github/ybshayu/ns/binder/RadioClient;->mgr:Landroid/os/IBinder;

    .line 99
    iput-object p2, p0, Lio/github/ybshayu/ns/binder/RadioClient;->radio:Landroid/os/IBinder;

    .line 100
    iput-object p3, p0, Lio/github/ybshayu/ns/binder/RadioClient;->listener:Lio/github/ybshayu/ns/binder/RadioClient$Listener;

    .line 101
    return-void
.end method

.method static synthetic access$000(Landroid/os/Parcel;)Lio/github/ybshayu/ns/binder/RadioClient$RadioInfo;
    .locals 0

    .line 51
    invoke-static {p0}, Lio/github/ybshayu/ns/binder/RadioClient;->readRadioInfo(Landroid/os/Parcel;)Lio/github/ybshayu/ns/binder/RadioClient$RadioInfo;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$100(Lio/github/ybshayu/ns/binder/RadioClient;IDZJLjava/lang/String;)V
    .locals 0

    .line 51
    invoke-direct/range {p0 .. p7}, Lio/github/ybshayu/ns/binder/RadioClient;->commit(IDZJLjava/lang/String;)V

    return-void
.end method

.method public static bandName(I)Ljava/lang/String;
    .locals 1

    .line 349
    const/4 v0, 0x1

    if-eq p0, v0, :cond_4

    const/4 v0, 0x2

    if-eq p0, v0, :cond_3

    const/4 v0, 0x3

    if-eq p0, v0, :cond_2

    const/4 v0, 0x4

    if-eq p0, v0, :cond_1

    const/4 v0, 0x5

    if-eq p0, v0, :cond_0

    .line 355
    const-string p0, ""

    return-object p0

    .line 354
    :cond_0
    const-string p0, "FM3"

    return-object p0

    .line 353
    :cond_1
    const-string p0, "FM2"

    return-object p0

    .line 352
    :cond_2
    const-string p0, "FM1"

    return-object p0

    .line 351
    :cond_3
    const-string p0, "AM2"

    return-object p0

    .line 350
    :cond_4
    const-string p0, "AM1"

    return-object p0
.end method

.method private static begin(Ljava/lang/String;)Landroid/os/Parcel;
    .locals 1

    .line 281
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v0

    .line 282
    invoke-virtual {v0, p0}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 283
    return-object v0
.end method

.method private static boolCall(Landroid/os/IBinder;Ljava/lang/String;I)Z
    .locals 5

    .line 287
    const/4 v0, 0x0

    if-nez p0, :cond_0

    return v0

    .line 288
    :cond_0
    invoke-static {p1}, Lio/github/ybshayu/ns/binder/RadioClient;->begin(Ljava/lang/String;)Landroid/os/Parcel;

    move-result-object p1

    .line 289
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 291
    :try_start_0
    invoke-interface {p0, p2, p1, v1, v0}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 292
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V

    .line 293
    invoke-virtual {v1}, Landroid/os/Parcel;->readInt()I

    move-result p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz p0, :cond_1

    const/4 v0, 0x1

    .line 298
    :cond_1
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 299
    invoke-virtual {p1}, Landroid/os/Parcel;->recycle()V

    .line 293
    return v0

    .line 294
    :catchall_0
    move-exception p0

    .line 295
    :try_start_1
    const-string v2, "RadioClient"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "transact("

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p2, ") failed: "

    invoke-virtual {v3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v2, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 296
    nop

    .line 298
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 299
    invoke-virtual {p1}, Landroid/os/Parcel;->recycle()V

    .line 296
    return v0

    .line 298
    :catchall_1
    move-exception p0

    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 299
    invoke-virtual {p1}, Landroid/os/Parcel;->recycle()V

    .line 300
    throw p0
.end method

.method private commit(IDZJLjava/lang/String;)V
    .locals 17

    .line 225
    move-object/from16 v1, p0

    move/from16 v0, p1

    move-wide/from16 v2, p2

    move/from16 v4, p4

    move-wide/from16 v5, p5

    move-object/from16 v7, p7

    .line 226
    const/4 v8, 0x0

    const/4 v9, 0x1

    if-lez v0, :cond_0

    iget v10, v1, Lio/github/ybshayu/ns/binder/RadioClient;->band:I

    if-eq v0, v10, :cond_0

    .line 227
    iput v0, v1, Lio/github/ybshayu/ns/binder/RadioClient;->band:I

    .line 228
    const/4 v0, 0x1

    goto :goto_0

    .line 230
    :cond_0
    const/4 v0, 0x0

    :goto_0
    const-wide/16 v10, 0x0

    const-wide/16 v12, 0x0

    cmpl-double v14, v2, v10

    if-lez v14, :cond_1

    iget-wide v10, v1, Lio/github/ybshayu/ns/binder/RadioClient;->freq:D

    sub-double v10, v2, v10

    invoke-static {v10, v11}, Ljava/lang/Math;->abs(D)D

    move-result-wide v10

    const-wide v14, 0x3f50624dd2f1a9fcL    # 0.001

    cmpl-double v16, v10, v14

    if-lez v16, :cond_1

    .line 231
    iput-wide v2, v1, Lio/github/ybshayu/ns/binder/RadioClient;->freq:D

    .line 232
    nop

    .line 234
    iput-boolean v4, v1, Lio/github/ybshayu/ns/binder/RadioClient;->stereoStable:Z

    .line 235
    iput-wide v12, v1, Lio/github/ybshayu/ns/binder/RadioClient;->stereoOffSince:J

    const/4 v0, 0x1

    .line 237
    :cond_1
    cmp-long v2, v5, v12

    if-ltz v2, :cond_2

    iget-wide v2, v1, Lio/github/ybshayu/ns/binder/RadioClient;->presetIndex:J

    cmp-long v10, v5, v2

    if-eqz v10, :cond_2

    .line 238
    iput-wide v5, v1, Lio/github/ybshayu/ns/binder/RadioClient;->presetIndex:J

    .line 239
    const/4 v0, 0x1

    .line 241
    :cond_2
    if-eqz v7, :cond_3

    iget-object v2, v1, Lio/github/ybshayu/ns/binder/RadioClient;->name:Ljava/lang/String;

    invoke-virtual {v7, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_3

    .line 242
    iput-object v7, v1, Lio/github/ybshayu/ns/binder/RadioClient;->name:Ljava/lang/String;

    .line 243
    const/4 v0, 0x1

    .line 247
    :cond_3
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v2

    .line 248
    if-eqz v4, :cond_4

    .line 249
    iput-wide v12, v1, Lio/github/ybshayu/ns/binder/RadioClient;->stereoOffSince:J

    .line 250
    iget-boolean v2, v1, Lio/github/ybshayu/ns/binder/RadioClient;->stereoStable:Z

    if-nez v2, :cond_6

    .line 251
    iput-boolean v9, v1, Lio/github/ybshayu/ns/binder/RadioClient;->stereoStable:Z

    .line 252
    goto :goto_2

    .line 254
    :cond_4
    iget-boolean v4, v1, Lio/github/ybshayu/ns/binder/RadioClient;->stereoStable:Z

    if-eqz v4, :cond_6

    .line 255
    iget-wide v4, v1, Lio/github/ybshayu/ns/binder/RadioClient;->stereoOffSince:J

    cmp-long v6, v4, v12

    if-nez v6, :cond_5

    .line 256
    iput-wide v2, v1, Lio/github/ybshayu/ns/binder/RadioClient;->stereoOffSince:J

    goto :goto_1

    .line 257
    :cond_5
    sub-long/2addr v2, v4

    const-wide/16 v4, 0xbb8

    cmp-long v6, v2, v4

    if-ltz v6, :cond_6

    .line 258
    iput-boolean v8, v1, Lio/github/ybshayu/ns/binder/RadioClient;->stereoStable:Z

    .line 259
    iput-wide v12, v1, Lio/github/ybshayu/ns/binder/RadioClient;->stereoOffSince:J

    .line 260
    goto :goto_2

    .line 264
    :cond_6
    :goto_1
    move v9, v0

    :goto_2
    if-eqz v9, :cond_7

    iget-object v0, v1, Lio/github/ybshayu/ns/binder/RadioClient;->listener:Lio/github/ybshayu/ns/binder/RadioClient$Listener;

    if-eqz v0, :cond_7

    .line 265
    new-instance v0, Lio/github/ybshayu/ns/binder/RadioClient$RadioInfo;

    invoke-direct {v0}, Lio/github/ybshayu/ns/binder/RadioClient$RadioInfo;-><init>()V

    .line 266
    iget v2, v1, Lio/github/ybshayu/ns/binder/RadioClient;->band:I

    iput v2, v0, Lio/github/ybshayu/ns/binder/RadioClient$RadioInfo;->band:I

    .line 267
    iget-wide v2, v1, Lio/github/ybshayu/ns/binder/RadioClient;->freq:D

    iput-wide v2, v0, Lio/github/ybshayu/ns/binder/RadioClient$RadioInfo;->freq:D

    .line 268
    iget-boolean v2, v1, Lio/github/ybshayu/ns/binder/RadioClient;->stereoStable:Z

    iput-boolean v2, v0, Lio/github/ybshayu/ns/binder/RadioClient$RadioInfo;->stereo:Z

    .line 269
    iget-wide v2, v1, Lio/github/ybshayu/ns/binder/RadioClient;->presetIndex:J

    iput-wide v2, v0, Lio/github/ybshayu/ns/binder/RadioClient$RadioInfo;->index:J

    .line 270
    iget-object v2, v1, Lio/github/ybshayu/ns/binder/RadioClient;->name:Ljava/lang/String;

    iput-object v2, v0, Lio/github/ybshayu/ns/binder/RadioClient$RadioInfo;->name:Ljava/lang/String;

    .line 272
    :try_start_0
    iget-object v2, v1, Lio/github/ybshayu/ns/binder/RadioClient;->listener:Lio/github/ybshayu/ns/binder/RadioClient$Listener;

    invoke-interface {v2, v0}, Lio/github/ybshayu/ns/binder/RadioClient$Listener;->onRadioState(Lio/github/ybshayu/ns/binder/RadioClient$RadioInfo;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 274
    goto :goto_3

    .line 273
    :catchall_0
    move-exception v0

    .line 276
    :cond_7
    :goto_3
    return-void
.end method

.method public static connect(Lio/github/ybshayu/ns/binder/RadioClient$Listener;)Lio/github/ybshayu/ns/binder/RadioClient;
    .locals 3

    .line 105
    const-string v0, "com.hsae.auto.IBINDER_RADIO_MANAGER"

    invoke-static {v0}, Lio/github/ybshayu/ns/HsaeService;->get(Ljava/lang/String;)Landroid/os/IBinder;

    move-result-object v0

    .line 106
    const-string v1, "com.hsae.auto.IBINDER_RADIO"

    invoke-static {v1}, Lio/github/ybshayu/ns/HsaeService;->get(Ljava/lang/String;)Landroid/os/IBinder;

    move-result-object v1

    .line 107
    if-nez v0, :cond_0

    if-nez v1, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 108
    :cond_0
    new-instance v2, Lio/github/ybshayu/ns/binder/RadioClient;

    invoke-direct {v2, v0, v1, p0}, Lio/github/ybshayu/ns/binder/RadioClient;-><init>(Landroid/os/IBinder;Landroid/os/IBinder;Lio/github/ybshayu/ns/binder/RadioClient$Listener;)V

    return-object v2
.end method

.method private static oneWay(Landroid/os/IBinder;Ljava/lang/String;ILandroid/os/IBinder;)Z
    .locals 3

    .line 322
    invoke-static {p1}, Lio/github/ybshayu/ns/binder/RadioClient;->begin(Ljava/lang/String;)Landroid/os/Parcel;

    move-result-object p1

    .line 324
    const/4 v0, 0x0

    :try_start_0
    invoke-virtual {p1, p3}, Landroid/os/Parcel;->writeStrongBinder(Landroid/os/IBinder;)V

    .line 325
    const/4 p3, 0x0

    invoke-interface {p0, p2, p1, p3, v0}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 326
    const/4 p0, 0x1

    .line 331
    invoke-virtual {p1}, Landroid/os/Parcel;->recycle()V

    .line 326
    return p0

    .line 327
    :catchall_0
    move-exception p0

    .line 328
    :try_start_1
    const-string p3, "RadioClient"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "register("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p2, ") failed: "

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p3, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 329
    nop

    .line 331
    invoke-virtual {p1}, Landroid/os/Parcel;->recycle()V

    .line 329
    return v0

    .line 331
    :catchall_1
    move-exception p0

    invoke-virtual {p1}, Landroid/os/Parcel;->recycle()V

    .line 332
    throw p0
.end method

.method private static readRadioInfo(Landroid/os/Parcel;)Lio/github/ybshayu/ns/binder/RadioClient$RadioInfo;
    .locals 4

    .line 337
    invoke-virtual {p0}, Landroid/os/Parcel;->readInt()I

    move-result v0

    if-nez v0, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 338
    :cond_0
    new-instance v0, Lio/github/ybshayu/ns/binder/RadioClient$RadioInfo;

    invoke-direct {v0}, Lio/github/ybshayu/ns/binder/RadioClient$RadioInfo;-><init>()V

    .line 339
    invoke-virtual {p0}, Landroid/os/Parcel;->readLong()J

    move-result-wide v1

    iput-wide v1, v0, Lio/github/ybshayu/ns/binder/RadioClient$RadioInfo;->index:J

    .line 340
    invoke-virtual {p0}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lio/github/ybshayu/ns/binder/RadioClient$RadioInfo;->name:Ljava/lang/String;

    .line 341
    invoke-virtual {p0}, Landroid/os/Parcel;->readInt()I

    move-result v1

    iput v1, v0, Lio/github/ybshayu/ns/binder/RadioClient$RadioInfo;->band:I

    .line 342
    invoke-virtual {p0}, Landroid/os/Parcel;->readDouble()D

    move-result-wide v1

    iput-wide v1, v0, Lio/github/ybshayu/ns/binder/RadioClient$RadioInfo;->freq:D

    .line 343
    invoke-virtual {p0}, Landroid/os/Parcel;->readInt()I

    move-result v1

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-eqz v1, :cond_1

    const/4 v1, 0x1

    goto :goto_0

    :cond_1
    const/4 v1, 0x0

    :goto_0
    iput-boolean v1, v0, Lio/github/ybshayu/ns/binder/RadioClient$RadioInfo;->stereo:Z

    .line 344
    invoke-virtual {p0}, Landroid/os/Parcel;->readInt()I

    move-result p0

    if-eqz p0, :cond_2

    goto :goto_1

    :cond_2
    const/4 v2, 0x0

    :goto_1
    iput-boolean v2, v0, Lio/github/ybshayu/ns/binder/RadioClient$RadioInfo;->effective:Z

    .line 345
    return-object v0
.end method

.method private static voidCall(Landroid/os/IBinder;Ljava/lang/String;I)Z
    .locals 5

    .line 305
    const/4 v0, 0x0

    if-nez p0, :cond_0

    return v0

    .line 306
    :cond_0
    invoke-static {p1}, Lio/github/ybshayu/ns/binder/RadioClient;->begin(Ljava/lang/String;)Landroid/os/Parcel;

    move-result-object p1

    .line 307
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 309
    :try_start_0
    invoke-interface {p0, p2, p1, v1, v0}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 310
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 311
    const/4 p0, 0x1

    .line 316
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 317
    invoke-virtual {p1}, Landroid/os/Parcel;->recycle()V

    .line 311
    return p0

    .line 312
    :catchall_0
    move-exception p0

    .line 313
    :try_start_1
    const-string v2, "RadioClient"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "transact("

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p2, ") failed: "

    invoke-virtual {v3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v2, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 314
    nop

    .line 316
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 317
    invoke-virtual {p1}, Landroid/os/Parcel;->recycle()V

    .line 314
    return v0

    .line 316
    :catchall_1
    move-exception p0

    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 317
    invoke-virtual {p1}, Landroid/os/Parcel;->recycle()V

    .line 318
    throw p0
.end method


# virtual methods
.method public band()I
    .locals 1

    .line 193
    iget v0, p0, Lio/github/ybshayu/ns/binder/RadioClient;->band:I

    return v0
.end method

.method public dump()V
    .locals 4

    .line 214
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "mgr="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lio/github/ybshayu/ns/binder/RadioClient;->mgr:Landroid/os/IBinder;

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-eqz v1, :cond_0

    const/4 v1, 0x1

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, " radio="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lio/github/ybshayu/ns/binder/RadioClient;->radio:Landroid/os/IBinder;

    if-eqz v1, :cond_1

    goto :goto_1

    :cond_1
    const/4 v2, 0x0

    :goto_1
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, " band="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lio/github/ybshayu/ns/binder/RadioClient;->band:I

    .line 215
    invoke-static {v1}, Lio/github/ybshayu/ns/binder/RadioClient;->bandName(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " freq="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Lio/github/ybshayu/ns/binder/RadioClient;->freq:D

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    const-string v1, " stereo="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lio/github/ybshayu/ns/binder/RadioClient;->stereoStable:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, " idx="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Lio/github/ybshayu/ns/binder/RadioClient;->presetIndex:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 214
    const-string v1, "RadioClient"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 217
    return-void
.end method

.method public freq()D
    .locals 2

    .line 197
    iget-wide v0, p0, Lio/github/ybshayu/ns/binder/RadioClient;->freq:D

    return-wide v0
.end method

.method public hasData()Z
    .locals 5

    .line 210
    iget-wide v0, p0, Lio/github/ybshayu/ns/binder/RadioClient;->freq:D

    const-wide/16 v2, 0x0

    cmpl-double v4, v0, v2

    if-gtz v4, :cond_1

    iget v0, p0, Lio/github/ybshayu/ns/binder/RadioClient;->band:I

    if-lez v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 v0, 0x1

    :goto_1
    return v0
.end method

.method public hasManager()Z
    .locals 1

    .line 112
    iget-object v0, p0, Lio/github/ybshayu/ns/binder/RadioClient;->mgr:Landroid/os/IBinder;

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public next()Z
    .locals 3

    .line 153
    iget-object v0, p0, Lio/github/ybshayu/ns/binder/RadioClient;->mgr:Landroid/os/IBinder;

    const-string v1, "com.hsae.autosdk.radio.IRadioManager"

    const/4 v2, 0x4

    invoke-static {v0, v1, v2}, Lio/github/ybshayu/ns/binder/RadioClient;->boolCall(Landroid/os/IBinder;Ljava/lang/String;I)Z

    move-result v0

    return v0
.end method

.method public pause()V
    .locals 3

    .line 165
    iget-object v0, p0, Lio/github/ybshayu/ns/binder/RadioClient;->mgr:Landroid/os/IBinder;

    const-string v1, "com.hsae.autosdk.radio.IRadioManager"

    const/4 v2, 0x6

    invoke-static {v0, v1, v2}, Lio/github/ybshayu/ns/binder/RadioClient;->voidCall(Landroid/os/IBinder;Ljava/lang/String;I)Z

    move-result v0

    if-nez v0, :cond_0

    .line 166
    iget-object v0, p0, Lio/github/ybshayu/ns/binder/RadioClient;->radio:Landroid/os/IBinder;

    const/16 v1, 0xe

    const-string v2, "com.hsae.autosdk.radio.IRadio"

    invoke-static {v0, v2, v1}, Lio/github/ybshayu/ns/binder/RadioClient;->boolCall(Landroid/os/IBinder;Ljava/lang/String;I)Z

    .line 168
    :cond_0
    return-void
.end method

.method public play()V
    .locals 3

    .line 159
    iget-object v0, p0, Lio/github/ybshayu/ns/binder/RadioClient;->mgr:Landroid/os/IBinder;

    const-string v1, "com.hsae.autosdk.radio.IRadioManager"

    const/4 v2, 0x5

    invoke-static {v0, v1, v2}, Lio/github/ybshayu/ns/binder/RadioClient;->voidCall(Landroid/os/IBinder;Ljava/lang/String;I)Z

    move-result v0

    if-nez v0, :cond_0

    .line 160
    iget-object v0, p0, Lio/github/ybshayu/ns/binder/RadioClient;->radio:Landroid/os/IBinder;

    const/16 v1, 0xd

    const-string v2, "com.hsae.autosdk.radio.IRadio"

    invoke-static {v0, v2, v1}, Lio/github/ybshayu/ns/binder/RadioClient;->boolCall(Landroid/os/IBinder;Ljava/lang/String;I)Z

    .line 162
    :cond_0
    return-void
.end method

.method public prev()Z
    .locals 3

    .line 148
    iget-object v0, p0, Lio/github/ybshayu/ns/binder/RadioClient;->mgr:Landroid/os/IBinder;

    const-string v1, "com.hsae.autosdk.radio.IRadioManager"

    const/4 v2, 0x3

    invoke-static {v0, v1, v2}, Lio/github/ybshayu/ns/binder/RadioClient;->boolCall(Landroid/os/IBinder;Ljava/lang/String;I)Z

    move-result v0

    return v0
.end method

.method public refresh()Lio/github/ybshayu/ns/binder/RadioClient$RadioInfo;
    .locals 12

    .line 174
    iget-object v0, p0, Lio/github/ybshayu/ns/binder/RadioClient;->mgr:Landroid/os/IBinder;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return-object v1

    .line 175
    :cond_0
    const-string v0, "com.hsae.autosdk.radio.IRadioManager"

    invoke-static {v0}, Lio/github/ybshayu/ns/binder/RadioClient;->begin(Ljava/lang/String;)Landroid/os/Parcel;

    move-result-object v0

    .line 176
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v2

    .line 178
    :try_start_0
    iget-object v3, p0, Lio/github/ybshayu/ns/binder/RadioClient;->mgr:Landroid/os/IBinder;

    const/16 v4, 0x10

    const/4 v5, 0x0

    invoke-interface {v3, v4, v0, v2, v5}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 179
    invoke-virtual {v2}, Landroid/os/Parcel;->readException()V

    .line 180
    invoke-static {v2}, Lio/github/ybshayu/ns/binder/RadioClient;->readRadioInfo(Landroid/os/Parcel;)Lio/github/ybshayu/ns/binder/RadioClient$RadioInfo;

    move-result-object v3

    .line 181
    if-eqz v3, :cond_1

    iget v5, v3, Lio/github/ybshayu/ns/binder/RadioClient$RadioInfo;->band:I

    iget-wide v6, v3, Lio/github/ybshayu/ns/binder/RadioClient$RadioInfo;->freq:D

    iget-boolean v8, v3, Lio/github/ybshayu/ns/binder/RadioClient$RadioInfo;->stereo:Z

    iget-wide v9, v3, Lio/github/ybshayu/ns/binder/RadioClient$RadioInfo;->index:J

    iget-object v11, v3, Lio/github/ybshayu/ns/binder/RadioClient$RadioInfo;->name:Ljava/lang/String;

    move-object v4, p0

    invoke-direct/range {v4 .. v11}, Lio/github/ybshayu/ns/binder/RadioClient;->commit(IDZJLjava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 182
    :cond_1
    nop

    .line 187
    invoke-virtual {v2}, Landroid/os/Parcel;->recycle()V

    .line 188
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 182
    return-object v3

    .line 183
    :catchall_0
    move-exception v3

    .line 184
    :try_start_1
    const-string v4, "RadioClient"

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "getRadioInfo failed: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v4, v3}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 185
    nop

    .line 187
    invoke-virtual {v2}, Landroid/os/Parcel;->recycle()V

    .line 188
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 185
    return-object v1

    .line 187
    :catchall_1
    move-exception v1

    invoke-virtual {v2}, Landroid/os/Parcel;->recycle()V

    .line 188
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 189
    throw v1
.end method

.method public register()Z
    .locals 6

    .line 118
    nop

    .line 119
    iget-object v0, p0, Lio/github/ybshayu/ns/binder/RadioClient;->mgr:Landroid/os/IBinder;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    iget-boolean v2, p0, Lio/github/ybshayu/ns/binder/RadioClient;->stateRegistered:Z

    if-nez v2, :cond_0

    .line 120
    const/16 v2, 0xe

    iget-object v3, p0, Lio/github/ybshayu/ns/binder/RadioClient;->stateStub:Lio/github/ybshayu/ns/binder/RadioClient$StateStub;

    const-string v4, "com.hsae.autosdk.radio.IRadioManager"

    invoke-static {v0, v4, v2, v3}, Lio/github/ybshayu/ns/binder/RadioClient;->oneWay(Landroid/os/IBinder;Ljava/lang/String;ILandroid/os/IBinder;)Z

    move-result v0

    .line 121
    iput-boolean v0, p0, Lio/github/ybshayu/ns/binder/RadioClient;->stateRegistered:Z

    goto :goto_0

    .line 123
    :cond_0
    const/4 v0, 0x0

    :goto_0
    iget-object v2, p0, Lio/github/ybshayu/ns/binder/RadioClient;->radio:Landroid/os/IBinder;

    if-eqz v2, :cond_1

    iget-boolean v3, p0, Lio/github/ybshayu/ns/binder/RadioClient;->cbRegistered:Z

    if-nez v3, :cond_1

    .line 124
    const/16 v3, 0xb

    iget-object v4, p0, Lio/github/ybshayu/ns/binder/RadioClient;->cbStub:Lio/github/ybshayu/ns/binder/RadioClient$CbStub;

    const-string v5, "com.hsae.autosdk.radio.IRadio"

    invoke-static {v2, v5, v3, v4}, Lio/github/ybshayu/ns/binder/RadioClient;->oneWay(Landroid/os/IBinder;Ljava/lang/String;ILandroid/os/IBinder;)Z

    move-result v2

    .line 125
    iput-boolean v2, p0, Lio/github/ybshayu/ns/binder/RadioClient;->cbRegistered:Z

    goto :goto_1

    .line 127
    :cond_1
    const/4 v2, 0x0

    :goto_1
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "register state="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v4, " cb="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const-string v4, "RadioClient"

    invoke-static {v4, v3}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 129
    invoke-virtual {p0}, Lio/github/ybshayu/ns/binder/RadioClient;->refresh()Lio/github/ybshayu/ns/binder/RadioClient$RadioInfo;

    .line 130
    if-nez v0, :cond_2

    if-eqz v2, :cond_3

    :cond_2
    const/4 v1, 0x1

    :cond_3
    return v1
.end method

.method public stationName()Ljava/lang/String;
    .locals 1

    .line 205
    iget-object v0, p0, Lio/github/ybshayu/ns/binder/RadioClient;->name:Ljava/lang/String;

    return-object v0
.end method

.method public stereo()Z
    .locals 1

    .line 201
    iget-boolean v0, p0, Lio/github/ybshayu/ns/binder/RadioClient;->stereoStable:Z

    return v0
.end method

.method public unregister()V
    .locals 5

    .line 134
    iget-object v0, p0, Lio/github/ybshayu/ns/binder/RadioClient;->mgr:Landroid/os/IBinder;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    iget-boolean v2, p0, Lio/github/ybshayu/ns/binder/RadioClient;->stateRegistered:Z

    if-eqz v2, :cond_0

    .line 135
    const/16 v2, 0xf

    iget-object v3, p0, Lio/github/ybshayu/ns/binder/RadioClient;->stateStub:Lio/github/ybshayu/ns/binder/RadioClient$StateStub;

    const-string v4, "com.hsae.autosdk.radio.IRadioManager"

    invoke-static {v0, v4, v2, v3}, Lio/github/ybshayu/ns/binder/RadioClient;->oneWay(Landroid/os/IBinder;Ljava/lang/String;ILandroid/os/IBinder;)Z

    .line 136
    iput-boolean v1, p0, Lio/github/ybshayu/ns/binder/RadioClient;->stateRegistered:Z

    .line 138
    :cond_0
    iget-object v0, p0, Lio/github/ybshayu/ns/binder/RadioClient;->radio:Landroid/os/IBinder;

    if-eqz v0, :cond_1

    iget-boolean v2, p0, Lio/github/ybshayu/ns/binder/RadioClient;->cbRegistered:Z

    if-eqz v2, :cond_1

    .line 139
    const/16 v2, 0xc

    iget-object v3, p0, Lio/github/ybshayu/ns/binder/RadioClient;->cbStub:Lio/github/ybshayu/ns/binder/RadioClient$CbStub;

    const-string v4, "com.hsae.autosdk.radio.IRadio"

    invoke-static {v0, v4, v2, v3}, Lio/github/ybshayu/ns/binder/RadioClient;->oneWay(Landroid/os/IBinder;Ljava/lang/String;ILandroid/os/IBinder;)Z

    .line 140
    iput-boolean v1, p0, Lio/github/ybshayu/ns/binder/RadioClient;->cbRegistered:Z

    .line 142
    :cond_1
    return-void
.end method
