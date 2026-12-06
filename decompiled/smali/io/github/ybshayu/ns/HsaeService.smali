.class public final Lio/github/ybshayu/ns/HsaeService;
.super Ljava/lang/Object;
.source "HsaeService.java"


# static fields
.field public static final AIR:Ljava/lang/String; = "com.hsae.auto.IBINDER_AIR"

.field public static final AIR_MANAGER:Ljava/lang/String; = "com.hsae.auto.IBINDER_AIR_MANAGER"

.field public static final ALL:[Ljava/lang/String;

.field public static final BT_CONTACTS_MANAGER:Ljava/lang/String; = "com.hsae.auto.IBINDER_BT_CONTACTS_MANAGER"

.field public static final BT_MUSIC_MANAGER:Ljava/lang/String; = "com.hsae.auto.IBINDER_BT_MUSIC_MANAGER"

.field public static final BT_PHONE_MANAGER:Ljava/lang/String; = "com.hsae.auto.IBINDER_BT_PHONE_MANAGER"

.field public static final CARLIFE_MANAGER:Ljava/lang/String; = "com.hsae.auto.IBINDER_CARLIFE_MANAGER"

.field public static final CARPLAY_MANAGER:Ljava/lang/String; = "com.hsae.auto.IBINDER_CARPLAY_MANAGER"

.field public static final DIAGNOSE:Ljava/lang/String; = "com.hsae.auto.IBINDER_DIAGNOSE"

.field public static final DIAGNOSE_MANAGER:Ljava/lang/String; = "com.hsae.auto.IBINDER_DIAGNOSE_MANAGER"

.field public static final HMI:Ljava/lang/String; = "com.hsae.auto.IBINDER_HMI"

.field public static final IPOD_MANAGER:Ljava/lang/String; = "com.hsae.auto.IBINDER_IPOD_MANAGER"

.field public static final KAOLA_MANAGER:Ljava/lang/String; = "com.hsae.auto.IBINDER_KAOLA_MANAGER"

.field public static final KUWO_MANAGER:Ljava/lang/String; = "com.hsae.auto.IBINDER_KUWO_MANAGER"

.field public static final POPUP:Ljava/lang/String; = "com.hsae.auto.IBINDER_POPUP"

.field public static final POPUPMANAGER:Ljava/lang/String; = "com.hsae.auto.IBINDER_POPUPMANAGER"

.field public static final RADIO:Ljava/lang/String; = "com.hsae.auto.IBINDER_RADIO"

.field public static final RADIO_MANAGER:Ljava/lang/String; = "com.hsae.auto.IBINDER_RADIO_MANAGER"

.field public static final REVERSE:Ljava/lang/String; = "com.hsae.auto.IBINDER_REVERSE"

.field public static final REVERSING_MANAGER:Ljava/lang/String; = "com.hsae.auto.IBINDER_REVERSING_MANAGER"

.field public static final SERVER:Ljava/lang/String; = "com.hsae.auto.IBINDER_SERVER"

.field public static final SETTINGS:Ljava/lang/String; = "com.hsae.auto.IBINDER_SETTINGS"

.field public static final SETTINGS_MANAGER:Ljava/lang/String; = "com.hsae.auto.IBINDER_SETTINGS_MANAGER"

.field public static final SOC:Ljava/lang/String; = "com.hsae.auto.IBINDER_SOC"

.field public static final SOURCE:Ljava/lang/String; = "com.hsae.auto.IBINDER_SOURCE"

.field private static final TAG:Ljava/lang/String; = "HsaeService"

.field public static final TOUCHKEY:Ljava/lang/String; = "com.hsae.auto.IBINDER_TOUCHKEY"

.field public static final USB_MUSIC_MANAGER:Ljava/lang/String; = "com.hsae.auto.IBINDER_USB_MUSIC_MANAGER"

.field public static final USB_VIDEO_MANAGER:Ljava/lang/String; = "com.hsae.auto.IBINDER_USB_VIDEO_MANAGER"

.field public static final USER_BEHAVIOR_MANAGER:Ljava/lang/String; = "com.hsae.auto.IBINDER_USER_BEHAVIOR_MANAGER"

.field public static final VEHICLE:Ljava/lang/String; = "com.hsae.auto.IBINDER_VEHICLE"

.field public static final VOICE_MANAGER:Ljava/lang/String; = "com.hsae.auto.IBINDER_VOICE_MANAGER"

.field private static sGetService:Ljava/lang/reflect/Method;


# direct methods
.method static constructor <clinit>()V
    .locals 5

    .line 57
    const/16 v0, 0x1e

    new-array v0, v0, [Ljava/lang/String;

    const-string v1, "com.hsae.auto.IBINDER_VEHICLE"

    const/4 v2, 0x0

    aput-object v1, v0, v2

    const-string v1, "com.hsae.auto.IBINDER_AIR"

    const/4 v3, 0x1

    aput-object v1, v0, v3

    const/4 v1, 0x2

    const-string v4, "com.hsae.auto.IBINDER_AIR_MANAGER"

    aput-object v4, v0, v1

    const/4 v1, 0x3

    const-string v4, "com.hsae.auto.IBINDER_HMI"

    aput-object v4, v0, v1

    const/4 v1, 0x4

    const-string v4, "com.hsae.auto.IBINDER_TOUCHKEY"

    aput-object v4, v0, v1

    const/4 v1, 0x5

    const-string v4, "com.hsae.auto.IBINDER_SOURCE"

    aput-object v4, v0, v1

    const/4 v1, 0x6

    const-string v4, "com.hsae.auto.IBINDER_RADIO"

    aput-object v4, v0, v1

    const/4 v1, 0x7

    const-string v4, "com.hsae.auto.IBINDER_RADIO_MANAGER"

    aput-object v4, v0, v1

    const/16 v1, 0x8

    const-string v4, "com.hsae.auto.IBINDER_SERVER"

    aput-object v4, v0, v1

    const/16 v1, 0x9

    const-string v4, "com.hsae.auto.IBINDER_SETTINGS"

    aput-object v4, v0, v1

    const/16 v1, 0xa

    const-string v4, "com.hsae.auto.IBINDER_SETTINGS_MANAGER"

    aput-object v4, v0, v1

    const/16 v1, 0xb

    const-string v4, "com.hsae.auto.IBINDER_REVERSE"

    aput-object v4, v0, v1

    const/16 v1, 0xc

    const-string v4, "com.hsae.auto.IBINDER_REVERSING_MANAGER"

    aput-object v4, v0, v1

    const/16 v1, 0xd

    const-string v4, "com.hsae.auto.IBINDER_BT_MUSIC_MANAGER"

    aput-object v4, v0, v1

    const/16 v1, 0xe

    const-string v4, "com.hsae.auto.IBINDER_BT_PHONE_MANAGER"

    aput-object v4, v0, v1

    const/16 v1, 0xf

    const-string v4, "com.hsae.auto.IBINDER_BT_CONTACTS_MANAGER"

    aput-object v4, v0, v1

    const/16 v1, 0x10

    const-string v4, "com.hsae.auto.IBINDER_DIAGNOSE"

    aput-object v4, v0, v1

    const/16 v1, 0x11

    const-string v4, "com.hsae.auto.IBINDER_DIAGNOSE_MANAGER"

    aput-object v4, v0, v1

    const/16 v1, 0x12

    const-string v4, "com.hsae.auto.IBINDER_POPUP"

    aput-object v4, v0, v1

    const/16 v1, 0x13

    const-string v4, "com.hsae.auto.IBINDER_POPUPMANAGER"

    aput-object v4, v0, v1

    const/16 v1, 0x14

    const-string v4, "com.hsae.auto.IBINDER_SOC"

    aput-object v4, v0, v1

    const/16 v1, 0x15

    const-string v4, "com.hsae.auto.IBINDER_CARLIFE_MANAGER"

    aput-object v4, v0, v1

    const/16 v1, 0x16

    const-string v4, "com.hsae.auto.IBINDER_CARPLAY_MANAGER"

    aput-object v4, v0, v1

    const/16 v1, 0x17

    const-string v4, "com.hsae.auto.IBINDER_IPOD_MANAGER"

    aput-object v4, v0, v1

    const/16 v1, 0x18

    const-string v4, "com.hsae.auto.IBINDER_KAOLA_MANAGER"

    aput-object v4, v0, v1

    const/16 v1, 0x19

    const-string v4, "com.hsae.auto.IBINDER_KUWO_MANAGER"

    aput-object v4, v0, v1

    const/16 v1, 0x1a

    const-string v4, "com.hsae.auto.IBINDER_USB_MUSIC_MANAGER"

    aput-object v4, v0, v1

    const/16 v1, 0x1b

    const-string v4, "com.hsae.auto.IBINDER_USB_VIDEO_MANAGER"

    aput-object v4, v0, v1

    const/16 v1, 0x1c

    const-string v4, "com.hsae.auto.IBINDER_USER_BEHAVIOR_MANAGER"

    aput-object v4, v0, v1

    const/16 v1, 0x1d

    const-string v4, "com.hsae.auto.IBINDER_VOICE_MANAGER"

    aput-object v4, v0, v1

    sput-object v0, Lio/github/ybshayu/ns/HsaeService;->ALL:[Ljava/lang/String;

    .line 71
    :try_start_0
    const-string v0, "android.os.ServiceManager"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    .line 72
    const-string v1, "getService"

    new-array v3, v3, [Ljava/lang/Class;

    const-class v4, Ljava/lang/String;

    aput-object v4, v3, v2

    invoke-virtual {v0, v1, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    sput-object v0, Lio/github/ybshayu/ns/HsaeService;->sGetService:Ljava/lang/reflect/Method;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 76
    goto :goto_0

    .line 73
    :catchall_0
    move-exception v0

    .line 74
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "ServiceManager unavailable: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "HsaeService"

    invoke-static {v1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 75
    const/4 v0, 0x0

    sput-object v0, Lio/github/ybshayu/ns/HsaeService;->sGetService:Ljava/lang/reflect/Method;

    .line 77
    :goto_0
    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 79
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 80
    return-void
.end method

.method public static get(Ljava/lang/String;)Landroid/os/IBinder;
    .locals 4

    .line 88
    sget-object v0, Lio/github/ybshayu/ns/HsaeService;->sGetService:Ljava/lang/reflect/Method;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return-object v1

    .line 90
    :cond_0
    const/4 v2, 0x1

    :try_start_0
    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object p0, v2, v3

    invoke-virtual {v0, v1, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 91
    check-cast v0, Landroid/os/IBinder;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object v0

    .line 92
    :catchall_0
    move-exception v0

    .line 93
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "getService("

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, ") failed: "

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v0, "HsaeService"

    invoke-static {v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 94
    return-object v1
.end method

.method public static isAlive(Ljava/lang/String;)Z
    .locals 2

    .line 100
    invoke-static {p0}, Lio/github/ybshayu/ns/HsaeService;->get(Ljava/lang/String;)Landroid/os/IBinder;

    move-result-object p0

    .line 101
    const/4 v0, 0x0

    if-nez p0, :cond_0

    return v0

    .line 103
    :cond_0
    :try_start_0
    invoke-interface {p0}, Landroid/os/IBinder;->isBinderAlive()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {p0}, Landroid/os/IBinder;->pingBinder()Z

    move-result p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz p0, :cond_1

    const/4 v0, 0x1

    :cond_1
    return v0

    .line 104
    :catchall_0
    move-exception p0

    .line 105
    return v0
.end method

.method public static isSupported()Z
    .locals 1

    .line 83
    sget-object v0, Lio/github/ybshayu/ns/HsaeService;->sGetService:Ljava/lang/reflect/Method;

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method
