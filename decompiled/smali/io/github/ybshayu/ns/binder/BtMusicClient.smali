.class public final Lio/github/ybshayu/ns/binder/BtMusicClient;
.super Ljava/lang/Object;
.source "BtMusicClient.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lio/github/ybshayu/ns/binder/BtMusicClient$Listener;,
        Lio/github/ybshayu/ns/binder/BtMusicClient$CallbackStub;
    }
.end annotation


# static fields
.field private static final CB_DESCRIPTOR:Ljava/lang/String; = "com.hsae.autosdk.bt.music.IBTMusicListener"

.field private static final DESCRIPTOR:Ljava/lang/String; = "com.hsae.autosdk.bt.music.IBTMusicManager"

.field private static final TAG:Ljava/lang/String; = "BtMusicClient"

.field private static final T_GET_ALBUM_NAME:I = 0xe

.field private static final T_GET_ARTIST_NAME:I = 0xf

.field private static final T_GET_BT_MUSIC_INFO:I = 0x14

.field private static final T_GET_TRACK_NAME:I = 0xd

.field private static final T_IS_CONNECTED:I = 0x1

.field private static final T_NEXT:I = 0x5

.field private static final T_PAUSE:I = 0x2

.field private static final T_PLAY:I = 0x3

.field private static final T_PREV:I = 0x4

.field private static final T_REGISTER:I = 0x18

.field private static final T_UNREGISTER:I = 0x19


# instance fields
.field private final listener:Lio/github/ybshayu/ns/binder/BtMusicClient$Listener;

.field private registered:Z

.field private final remote:Landroid/os/IBinder;

.field private final stub:Lio/github/ybshayu/ns/binder/BtMusicClient$CallbackStub;


# direct methods
.method private constructor <init>(Landroid/os/IBinder;Lio/github/ybshayu/ns/binder/BtMusicClient$Listener;)V
    .locals 1

    .line 63
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 60
    new-instance v0, Lio/github/ybshayu/ns/binder/BtMusicClient$CallbackStub;

    invoke-direct {v0, p0}, Lio/github/ybshayu/ns/binder/BtMusicClient$CallbackStub;-><init>(Lio/github/ybshayu/ns/binder/BtMusicClient;)V

    iput-object v0, p0, Lio/github/ybshayu/ns/binder/BtMusicClient;->stub:Lio/github/ybshayu/ns/binder/BtMusicClient$CallbackStub;

    .line 61
    const/4 v0, 0x0

    iput-boolean v0, p0, Lio/github/ybshayu/ns/binder/BtMusicClient;->registered:Z

    .line 64
    iput-object p1, p0, Lio/github/ybshayu/ns/binder/BtMusicClient;->remote:Landroid/os/IBinder;

    .line 65
    iput-object p2, p0, Lio/github/ybshayu/ns/binder/BtMusicClient;->listener:Lio/github/ybshayu/ns/binder/BtMusicClient$Listener;

    .line 66
    return-void
.end method

.method static synthetic access$000(Lio/github/ybshayu/ns/binder/BtMusicClient;)Lio/github/ybshayu/ns/binder/BtMusicClient$Listener;
    .locals 0

    .line 36
    iget-object p0, p0, Lio/github/ybshayu/ns/binder/BtMusicClient;->listener:Lio/github/ybshayu/ns/binder/BtMusicClient$Listener;

    return-object p0
.end method

.method private callBool(IZ)Z
    .locals 4

    .line 183
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v0

    .line 184
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 186
    :try_start_0
    const-string v2, "com.hsae.autosdk.bt.music.IBTMusicManager"

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 187
    iget-object v2, p0, Lio/github/ybshayu/ns/binder/BtMusicClient;->remote:Landroid/os/IBinder;

    const/4 v3, 0x0

    invoke-interface {v2, p1, v0, v1, v3}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 188
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V

    .line 189
    invoke-virtual {v1}, Landroid/os/Parcel;->readInt()I

    move-result p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz p1, :cond_0

    const/4 v3, 0x1

    .line 193
    :cond_0
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 194
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 189
    return v3

    .line 190
    :catchall_0
    move-exception p1

    .line 191
    nop

    .line 193
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 194
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 191
    return p2
.end method

.method private callString(I)Ljava/lang/String;
    .locals 4

    .line 199
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v0

    .line 200
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 202
    :try_start_0
    const-string v2, "com.hsae.autosdk.bt.music.IBTMusicManager"

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 203
    iget-object v2, p0, Lio/github/ybshayu/ns/binder/BtMusicClient;->remote:Landroid/os/IBinder;

    const/4 v3, 0x0

    invoke-interface {v2, p1, v0, v1, v3}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 204
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V

    .line 205
    invoke-virtual {v1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 209
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 210
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 205
    return-object p1

    .line 206
    :catchall_0
    move-exception p1

    .line 207
    :try_start_1
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "<error: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p1, ">"

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 209
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 210
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 207
    return-object p1

    .line 209
    :catchall_1
    move-exception p1

    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 210
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 211
    throw p1
.end method

.method private callVoid(I)V
    .locals 6

    .line 133
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v0

    .line 134
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 136
    :try_start_0
    const-string v2, "com.hsae.autosdk.bt.music.IBTMusicManager"

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 137
    iget-object v2, p0, Lio/github/ybshayu/ns/binder/BtMusicClient;->remote:Landroid/os/IBinder;

    const/4 v3, 0x0

    invoke-interface {v2, p1, v0, v1, v3}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 138
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 142
    :goto_0
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 143
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 144
    goto :goto_1

    .line 139
    :catchall_0
    move-exception v2

    .line 140
    :try_start_1
    const-string v3, "BtMusicClient"

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "transact("

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, ") failed: "

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v3, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_0

    .line 145
    :goto_1
    return-void

    .line 142
    :catchall_1
    move-exception p1

    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 143
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 144
    goto :goto_3

    :goto_2
    throw p1

    :goto_3
    goto :goto_2
.end method

.method public static connect(Lio/github/ybshayu/ns/binder/BtMusicClient$Listener;)Lio/github/ybshayu/ns/binder/BtMusicClient;
    .locals 2

    .line 69
    const-string v0, "com.hsae.auto.IBINDER_BT_MUSIC_MANAGER"

    invoke-static {v0}, Lio/github/ybshayu/ns/HsaeService;->get(Ljava/lang/String;)Landroid/os/IBinder;

    move-result-object v0

    .line 70
    if-nez v0, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 71
    :cond_0
    new-instance v1, Lio/github/ybshayu/ns/binder/BtMusicClient;

    invoke-direct {v1, v0, p0}, Lio/github/ybshayu/ns/binder/BtMusicClient;-><init>(Landroid/os/IBinder;Lio/github/ybshayu/ns/binder/BtMusicClient$Listener;)V

    return-object v1
.end method


# virtual methods
.method public getAlbumName()Ljava/lang/String;
    .locals 1

    .line 156
    const/16 v0, 0xe

    invoke-direct {p0, v0}, Lio/github/ybshayu/ns/binder/BtMusicClient;->callString(I)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getArtistName()Ljava/lang/String;
    .locals 1

    .line 152
    const/16 v0, 0xf

    invoke-direct {p0, v0}, Lio/github/ybshayu/ns/binder/BtMusicClient;->callString(I)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getBtMusicInfoSummary()Ljava/lang/String;
    .locals 8

    .line 161
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v0

    .line 162
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 164
    :try_start_0
    const-string v2, "com.hsae.autosdk.bt.music.IBTMusicManager"

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 165
    iget-object v2, p0, Lio/github/ybshayu/ns/binder/BtMusicClient;->remote:Landroid/os/IBinder;

    const/16 v3, 0x14

    const/4 v4, 0x0

    invoke-interface {v2, v3, v0, v1, v4}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 166
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V

    .line 167
    invoke-virtual {v1}, Landroid/os/Parcel;->readInt()I

    move-result v2

    if-nez v2, :cond_0

    const-string v2, "null"
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 177
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 178
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 167
    return-object v2

    .line 168
    :cond_0
    :try_start_1
    invoke-virtual {v1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v2

    .line 169
    invoke-virtual {v1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v3

    .line 170
    invoke-virtual {v1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v4

    .line 171
    const-class v5, Landroid/graphics/Bitmap;

    invoke-virtual {v5}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v5

    invoke-virtual {v1, v5}, Landroid/os/Parcel;->readParcelable(Ljava/lang/ClassLoader;)Landroid/os/Parcelable;

    move-result-object v5

    check-cast v5, Landroid/graphics/Bitmap;

    .line 172
    if-eqz v5, :cond_1

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v7, "x"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v5

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    goto :goto_0

    :cond_1
    const-string v5, "none"

    .line 173
    :goto_0
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "name="

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " artist="

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " album="

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " artwork="

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 177
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 178
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 173
    return-object v2

    .line 174
    :catchall_0
    move-exception v2

    .line 175
    :try_start_2
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "<error: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, ">"

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 177
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 178
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 175
    return-object v2

    .line 177
    :catchall_1
    move-exception v2

    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 178
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 179
    throw v2
.end method

.method public getTrackName()Ljava/lang/String;
    .locals 1

    .line 148
    const/16 v0, 0xd

    invoke-direct {p0, v0}, Lio/github/ybshayu/ns/binder/BtMusicClient;->callString(I)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public isConnected()Z
    .locals 2

    .line 111
    const/4 v0, 0x1

    const/4 v1, 0x0

    invoke-direct {p0, v0, v1}, Lio/github/ybshayu/ns/binder/BtMusicClient;->callBool(IZ)Z

    move-result v0

    return v0
.end method

.method public next()V
    .locals 1

    .line 129
    const/4 v0, 0x5

    invoke-direct {p0, v0}, Lio/github/ybshayu/ns/binder/BtMusicClient;->callVoid(I)V

    .line 130
    return-void
.end method

.method public pause()V
    .locals 1

    .line 121
    const/4 v0, 0x2

    invoke-direct {p0, v0}, Lio/github/ybshayu/ns/binder/BtMusicClient;->callVoid(I)V

    .line 122
    return-void
.end method

.method public play()V
    .locals 1

    .line 117
    const/4 v0, 0x3

    invoke-direct {p0, v0}, Lio/github/ybshayu/ns/binder/BtMusicClient;->callVoid(I)V

    .line 118
    return-void
.end method

.method public prev()V
    .locals 1

    .line 125
    const/4 v0, 0x4

    invoke-direct {p0, v0}, Lio/github/ybshayu/ns/binder/BtMusicClient;->callVoid(I)V

    .line 126
    return-void
.end method

.method public register()Z
    .locals 7

    .line 75
    const-string v0, "BtMusicClient"

    iget-object v1, p0, Lio/github/ybshayu/ns/binder/BtMusicClient;->remote:Landroid/os/IBinder;

    const/4 v2, 0x0

    if-nez v1, :cond_0

    return v2

    .line 76
    :cond_0
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 77
    nop

    .line 79
    const/4 v3, 0x1

    :try_start_0
    const-string v4, "com.hsae.autosdk.bt.music.IBTMusicManager"

    invoke-virtual {v1, v4}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 80
    iget-object v4, p0, Lio/github/ybshayu/ns/binder/BtMusicClient;->stub:Lio/github/ybshayu/ns/binder/BtMusicClient$CallbackStub;

    invoke-virtual {v1, v4}, Landroid/os/Parcel;->writeStrongBinder(Landroid/os/IBinder;)V

    .line 81
    iget-object v4, p0, Lio/github/ybshayu/ns/binder/BtMusicClient;->remote:Landroid/os/IBinder;

    const/16 v5, 0x18

    const/4 v6, 0x0

    invoke-interface {v4, v5, v1, v6, v2}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 82
    iput-boolean v3, p0, Lio/github/ybshayu/ns/binder/BtMusicClient;->registered:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 83
    nop

    .line 84
    :try_start_1
    const-string v2, "registerBTMusicListener -> ok"

    invoke-static {v0, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_1

    .line 85
    :catchall_0
    move-exception v2

    goto :goto_0

    :catchall_1
    move-exception v3

    move-object v2, v3

    const/4 v3, 0x0

    .line 86
    :goto_0
    :try_start_2
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "register failed: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    .line 88
    :goto_1
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 89
    nop

    .line 90
    return v3

    .line 88
    :catchall_2
    move-exception v0

    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 89
    throw v0
.end method

.method public unregister()V
    .locals 5

    .line 94
    iget-object v0, p0, Lio/github/ybshayu/ns/binder/BtMusicClient;->remote:Landroid/os/IBinder;

    if-eqz v0, :cond_1

    iget-boolean v0, p0, Lio/github/ybshayu/ns/binder/BtMusicClient;->registered:Z

    if-nez v0, :cond_0

    goto :goto_2

    .line 95
    :cond_0
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v0

    .line 97
    :try_start_0
    const-string v1, "com.hsae.autosdk.bt.music.IBTMusicManager"

    invoke-virtual {v0, v1}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 98
    iget-object v1, p0, Lio/github/ybshayu/ns/binder/BtMusicClient;->stub:Lio/github/ybshayu/ns/binder/BtMusicClient$CallbackStub;

    invoke-virtual {v0, v1}, Landroid/os/Parcel;->writeStrongBinder(Landroid/os/IBinder;)V

    .line 99
    iget-object v1, p0, Lio/github/ybshayu/ns/binder/BtMusicClient;->remote:Landroid/os/IBinder;

    const/16 v2, 0x19

    const/4 v3, 0x0

    const/4 v4, 0x0

    invoke-interface {v1, v2, v0, v3, v4}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 100
    iput-boolean v4, p0, Lio/github/ybshayu/ns/binder/BtMusicClient;->registered:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 104
    :goto_0
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 105
    goto :goto_1

    .line 101
    :catchall_0
    move-exception v1

    .line 102
    :try_start_1
    const-string v2, "BtMusicClient"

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

    .line 106
    :goto_1
    return-void

    .line 104
    :catchall_1
    move-exception v1

    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 105
    throw v1

    .line 94
    :cond_1
    :goto_2
    return-void
.end method
