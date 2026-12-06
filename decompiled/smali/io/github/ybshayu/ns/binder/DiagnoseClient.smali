.class public final Lio/github/ybshayu/ns/binder/DiagnoseClient;
.super Ljava/lang/Object;
.source "DiagnoseClient.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lio/github/ybshayu/ns/binder/DiagnoseClient$Listener;,
        Lio/github/ybshayu/ns/binder/DiagnoseClient$Signals;,
        Lio/github/ybshayu/ns/binder/DiagnoseClient$CallbackStub;
    }
.end annotation


# static fields
.field private static final CB_DESCRIPTOR:Ljava/lang/String; = "com.hsae.autosdk.diagnose.IDiagnoseCallback"

.field public static final CB_SEEK_DOWN:I = 0xd

.field public static final CB_SEEK_UP:I = 0xc

.field public static final CB_SIGNALS:I = 0x12

.field public static final CB_SOURCE:I = 0xb

.field public static final CB_TEL_OFF:I = 0xf

.field public static final CB_TEL_ON:I = 0xe

.field public static final CB_VOL_DOWN:I = 0x10

.field public static final CB_VOL_UP:I = 0x11

.field private static final DESCRIPTOR:Ljava/lang/String; = "com.hsae.autosdk.diagnose.IDiagnose"

.field private static final TAG:Ljava/lang/String; = "DiagnoseClient"

.field private static final T_GET_SIGNALS:I = 0x1

.field private static final T_REGISTER:I = 0x9

.field private static final T_UNREGISTER:I = 0xa


# instance fields
.field private final listener:Lio/github/ybshayu/ns/binder/DiagnoseClient$Listener;

.field private registered:Z

.field private final remote:Landroid/os/IBinder;

.field private final stub:Lio/github/ybshayu/ns/binder/DiagnoseClient$CallbackStub;


# direct methods
.method private constructor <init>(Landroid/os/IBinder;Lio/github/ybshayu/ns/binder/DiagnoseClient$Listener;)V
    .locals 1

    .line 84
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 81
    new-instance v0, Lio/github/ybshayu/ns/binder/DiagnoseClient$CallbackStub;

    invoke-direct {v0, p0}, Lio/github/ybshayu/ns/binder/DiagnoseClient$CallbackStub;-><init>(Lio/github/ybshayu/ns/binder/DiagnoseClient;)V

    iput-object v0, p0, Lio/github/ybshayu/ns/binder/DiagnoseClient;->stub:Lio/github/ybshayu/ns/binder/DiagnoseClient$CallbackStub;

    .line 85
    iput-object p1, p0, Lio/github/ybshayu/ns/binder/DiagnoseClient;->remote:Landroid/os/IBinder;

    .line 86
    iput-object p2, p0, Lio/github/ybshayu/ns/binder/DiagnoseClient;->listener:Lio/github/ybshayu/ns/binder/DiagnoseClient$Listener;

    .line 87
    return-void
.end method

.method static synthetic access$000(Landroid/os/Parcel;)Lio/github/ybshayu/ns/binder/DiagnoseClient$Signals;
    .locals 0

    .line 35
    invoke-static {p0}, Lio/github/ybshayu/ns/binder/DiagnoseClient;->readSignals(Landroid/os/Parcel;)Lio/github/ybshayu/ns/binder/DiagnoseClient$Signals;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$100(Lio/github/ybshayu/ns/binder/DiagnoseClient;)Lio/github/ybshayu/ns/binder/DiagnoseClient$Listener;
    .locals 0

    .line 35
    iget-object p0, p0, Lio/github/ybshayu/ns/binder/DiagnoseClient;->listener:Lio/github/ybshayu/ns/binder/DiagnoseClient$Listener;

    return-object p0
.end method

.method static synthetic access$200(I)I
    .locals 0

    .line 35
    invoke-static {p0}, Lio/github/ybshayu/ns/binder/DiagnoseClient;->mapKey(I)I

    move-result p0

    return p0
.end method

.method public static connect(Lio/github/ybshayu/ns/binder/DiagnoseClient$Listener;)Lio/github/ybshayu/ns/binder/DiagnoseClient;
    .locals 2

    .line 90
    const-string v0, "com.hsae.auto.IBINDER_DIAGNOSE"

    invoke-static {v0}, Lio/github/ybshayu/ns/HsaeService;->get(Ljava/lang/String;)Landroid/os/IBinder;

    move-result-object v0

    .line 92
    if-nez v0, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 93
    :cond_0
    new-instance v1, Lio/github/ybshayu/ns/binder/DiagnoseClient;

    invoke-direct {v1, v0, p0}, Lio/github/ybshayu/ns/binder/DiagnoseClient;-><init>(Landroid/os/IBinder;Lio/github/ybshayu/ns/binder/DiagnoseClient$Listener;)V

    return-object v1
.end method

.method private static mapKey(I)I
    .locals 0

    .line 212
    packed-switch p0, :pswitch_data_0

    .line 220
    const/4 p0, -0x1

    return p0

    .line 219
    :pswitch_0
    const/16 p0, 0x12

    return p0

    .line 218
    :pswitch_1
    const/16 p0, 0x11

    return p0

    .line 217
    :pswitch_2
    const/16 p0, 0x21

    return p0

    .line 216
    :pswitch_3
    const/16 p0, 0x20

    return p0

    .line 215
    :pswitch_4
    const/16 p0, 0x8

    return p0

    .line 214
    :pswitch_5
    const/4 p0, 0x4

    return p0

    .line 213
    :pswitch_6
    const/16 p0, 0x3c

    return p0

    nop

    :pswitch_data_0
    .packed-switch 0xb
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method private static readSignals(Landroid/os/Parcel;)Lio/github/ybshayu/ns/binder/DiagnoseClient$Signals;
    .locals 2

    .line 151
    new-instance v0, Lio/github/ybshayu/ns/binder/DiagnoseClient$Signals;

    invoke-direct {v0}, Lio/github/ybshayu/ns/binder/DiagnoseClient$Signals;-><init>()V

    .line 152
    invoke-virtual {p0}, Landroid/os/Parcel;->readInt()I

    move-result v1

    iput v1, v0, Lio/github/ybshayu/ns/binder/DiagnoseClient$Signals;->speed:I

    .line 153
    invoke-virtual {p0}, Landroid/os/Parcel;->readInt()I

    move-result v1

    iput v1, v0, Lio/github/ybshayu/ns/binder/DiagnoseClient$Signals;->lights:I

    .line 154
    invoke-virtual {p0}, Landroid/os/Parcel;->readInt()I

    move-result v1

    iput v1, v0, Lio/github/ybshayu/ns/binder/DiagnoseClient$Signals;->reverse:I

    .line 155
    invoke-virtual {p0}, Landroid/os/Parcel;->readInt()I

    move-result v1

    iput v1, v0, Lio/github/ybshayu/ns/binder/DiagnoseClient$Signals;->pkb:I

    .line 156
    invoke-virtual {p0}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lio/github/ybshayu/ns/binder/DiagnoseClient$Signals;->eqPin:Ljava/lang/String;

    .line 157
    invoke-virtual {p0}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lio/github/ybshayu/ns/binder/DiagnoseClient$Signals;->cameraType:Ljava/lang/String;

    .line 158
    invoke-virtual {p0}, Landroid/os/Parcel;->readInt()I

    move-result v1

    iput v1, v0, Lio/github/ybshayu/ns/binder/DiagnoseClient$Signals;->flDoor:I

    .line 159
    invoke-virtual {p0}, Landroid/os/Parcel;->readInt()I

    move-result v1

    iput v1, v0, Lio/github/ybshayu/ns/binder/DiagnoseClient$Signals;->frDoor:I

    .line 160
    invoke-virtual {p0}, Landroid/os/Parcel;->readInt()I

    move-result v1

    iput v1, v0, Lio/github/ybshayu/ns/binder/DiagnoseClient$Signals;->rlDoor:I

    .line 161
    invoke-virtual {p0}, Landroid/os/Parcel;->readInt()I

    move-result v1

    iput v1, v0, Lio/github/ybshayu/ns/binder/DiagnoseClient$Signals;->rrDoor:I

    .line 162
    invoke-virtual {p0}, Landroid/os/Parcel;->readInt()I

    move-result v1

    iput v1, v0, Lio/github/ybshayu/ns/binder/DiagnoseClient$Signals;->backDoor:I

    .line 165
    invoke-virtual {p0}, Landroid/os/Parcel;->readInt()I

    .line 166
    invoke-virtual {p0}, Landroid/os/Parcel;->readInt()I

    .line 167
    invoke-virtual {p0}, Landroid/os/Parcel;->readInt()I

    .line 168
    invoke-virtual {p0}, Landroid/os/Parcel;->readInt()I

    .line 169
    invoke-virtual {p0}, Landroid/os/Parcel;->readInt()I

    move-result v1

    iput v1, v0, Lio/github/ybshayu/ns/binder/DiagnoseClient$Signals;->turnLight:I

    .line 170
    invoke-virtual {p0}, Landroid/os/Parcel;->readInt()I

    move-result v1

    iput v1, v0, Lio/github/ybshayu/ns/binder/DiagnoseClient$Signals;->mainSeatbelt:I

    .line 171
    invoke-virtual {p0}, Landroid/os/Parcel;->readInt()I

    move-result v1

    iput v1, v0, Lio/github/ybshayu/ns/binder/DiagnoseClient$Signals;->subSeatbelt:I

    .line 172
    invoke-virtual {p0}, Landroid/os/Parcel;->readInt()I

    move-result v1

    iput v1, v0, Lio/github/ybshayu/ns/binder/DiagnoseClient$Signals;->acc:I

    .line 173
    invoke-virtual {p0}, Landroid/os/Parcel;->readInt()I

    move-result v1

    iput v1, v0, Lio/github/ybshayu/ns/binder/DiagnoseClient$Signals;->productTypeMcu:I

    .line 174
    invoke-virtual {p0}, Landroid/os/Parcel;->readInt()I

    move-result p0

    iput p0, v0, Lio/github/ybshayu/ns/binder/DiagnoseClient$Signals;->productTypeBsp:I

    .line 175
    return-object v0
.end method


# virtual methods
.method public getVehicleSignals()Lio/github/ybshayu/ns/binder/DiagnoseClient$Signals;
    .locals 6

    .line 134
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v0

    .line 135
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 137
    const/4 v2, 0x0

    :try_start_0
    const-string v3, "com.hsae.autosdk.diagnose.IDiagnose"

    invoke-virtual {v0, v3}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 138
    iget-object v3, p0, Lio/github/ybshayu/ns/binder/DiagnoseClient;->remote:Landroid/os/IBinder;

    const/4 v4, 0x1

    const/4 v5, 0x0

    invoke-interface {v3, v4, v0, v1, v5}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 139
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V

    .line 140
    invoke-virtual {v1}, Landroid/os/Parcel;->readInt()I

    move-result v3
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez v3, :cond_0

    .line 145
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 146
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 140
    return-object v2

    .line 141
    :cond_0
    :try_start_1
    invoke-static {v1}, Lio/github/ybshayu/ns/binder/DiagnoseClient;->readSignals(Landroid/os/Parcel;)Lio/github/ybshayu/ns/binder/DiagnoseClient$Signals;

    move-result-object v2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 145
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 146
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 141
    return-object v2

    .line 142
    :catchall_0
    move-exception v3

    .line 143
    nop

    .line 145
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 146
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 143
    return-object v2
.end method

.method public register()Z
    .locals 7

    .line 97
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v0

    .line 98
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 100
    const/4 v2, 0x0

    :try_start_0
    const-string v3, "com.hsae.autosdk.diagnose.IDiagnose"

    invoke-virtual {v0, v3}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 101
    iget-object v3, p0, Lio/github/ybshayu/ns/binder/DiagnoseClient;->stub:Lio/github/ybshayu/ns/binder/DiagnoseClient$CallbackStub;

    invoke-virtual {v0, v3}, Landroid/os/Parcel;->writeStrongBinder(Landroid/os/IBinder;)V

    .line 102
    iget-object v3, p0, Lio/github/ybshayu/ns/binder/DiagnoseClient;->remote:Landroid/os/IBinder;

    const/16 v4, 0x9

    invoke-interface {v3, v4, v0, v1, v2}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 103
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V

    .line 104
    const/4 v3, 0x1

    iput-boolean v3, p0, Lio/github/ybshayu/ns/binder/DiagnoseClient;->registered:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 105
    nop

    .line 110
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 111
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 105
    return v3

    .line 106
    :catchall_0
    move-exception v3

    .line 107
    :try_start_1
    const-string v4, "DiagnoseClient"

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

    .line 108
    nop

    .line 110
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 111
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 108
    return v2

    .line 110
    :catchall_1
    move-exception v2

    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 111
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 112
    throw v2
.end method

.method public unregister()V
    .locals 5

    .line 116
    iget-boolean v0, p0, Lio/github/ybshayu/ns/binder/DiagnoseClient;->registered:Z

    if-nez v0, :cond_0

    return-void

    .line 117
    :cond_0
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v0

    .line 118
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 120
    const/4 v2, 0x0

    :try_start_0
    const-string v3, "com.hsae.autosdk.diagnose.IDiagnose"

    invoke-virtual {v0, v3}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 121
    iget-object v3, p0, Lio/github/ybshayu/ns/binder/DiagnoseClient;->stub:Lio/github/ybshayu/ns/binder/DiagnoseClient$CallbackStub;

    invoke-virtual {v0, v3}, Landroid/os/Parcel;->writeStrongBinder(Landroid/os/IBinder;)V

    .line 122
    iget-object v3, p0, Lio/github/ybshayu/ns/binder/DiagnoseClient;->remote:Landroid/os/IBinder;

    const/16 v4, 0xa

    invoke-interface {v3, v4, v0, v1, v2}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 123
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 124
    :catchall_0
    move-exception v3

    .line 126
    :goto_0
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 127
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 128
    nop

    .line 129
    iput-boolean v2, p0, Lio/github/ybshayu/ns/binder/DiagnoseClient;->registered:Z

    .line 130
    return-void
.end method
