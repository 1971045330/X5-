.class public final Lio/github/ybshayu/ns/data/Apps;
.super Ljava/lang/Object;
.source "Apps.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lio/github/ybshayu/ns/data/Apps$App;
    }
.end annotation


# static fields
.field public static final ALL:[Lio/github/ybshayu/ns/data/Apps$App;

.field public static final SELF:Ljava/lang/String; = "io.github.ybshayu.ns"


# direct methods
.method static constructor <clinit>()V
    .locals 6

    .line 32
    const/16 v0, 0x11

    new-array v0, v0, [Lio/github/ybshayu/ns/data/Apps$App;

    new-instance v1, Lio/github/ybshayu/ns/data/Apps$App;

    const-string v2, "\u9ad8\u5fb7\u5bfc\u822a"

    const-string v3, "\u8f66\u673a\u7248 9.1 \u00b7 \u5b9e\u65f6\u8def\u51b5"

    const-string v4, "com.autonavi.amapauto"

    const-string v5, "M21 3 10.5 13.5M21 3l-6.8 18-3.7-8.3L2.2 8.8Z"

    invoke-direct {v1, v2, v3, v4, v5}, Lio/github/ybshayu/ns/data/Apps$App;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    const/4 v2, 0x0

    aput-object v1, v0, v2

    new-instance v1, Lio/github/ybshayu/ns/data/Apps$App;

    sget-object v2, Lio/github/ybshayu/ns/ui/IconPaths;->NOTE:Ljava/lang/String;

    const-string v3, "\u9177\u6211\u97f3\u4e50"

    const-string v4, "\u672c\u5730 / USB / \u84dd\u7259"

    const-string v5, "cn.kuwo.kwmusiccar"

    invoke-direct {v1, v3, v4, v5, v2}, Lio/github/ybshayu/ns/data/Apps$App;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    const/4 v2, 0x1

    aput-object v1, v0, v2

    new-instance v1, Lio/github/ybshayu/ns/data/Apps$App;

    const-string v2, "\u8bed\u97f3\u52a9\u7406"

    const-string v3, "\u201c\u4f60\u597d\u539f\u8f66\u201d\u5524\u9192"

    const-string v4, "com.iflytek.cutefly.speechclient"

    const-string v5, "M9 3a3 3 0 0 1 6 0v8a3 3 0 0 1-6 0zM5 11a7 7 0 0 0 14 0M12 18v3"

    invoke-direct {v1, v2, v3, v4, v5}, Lio/github/ybshayu/ns/data/Apps$App;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    const/4 v2, 0x2

    aput-object v1, v0, v2

    new-instance v1, Lio/github/ybshayu/ns/data/Apps$App;

    sget-object v2, Lio/github/ybshayu/ns/ui/IconPaths;->CAR:Ljava/lang/String;

    const-string v3, "\u767e\u5ea6 CarLife"

    const-string v4, "\u624b\u673a\u4e92\u8054"

    const-string v5, "com.baidu.carlifevehicle"

    invoke-direct {v1, v3, v4, v5, v2}, Lio/github/ybshayu/ns/data/Apps$App;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    const/4 v2, 0x3

    aput-object v1, v0, v2

    new-instance v1, Lio/github/ybshayu/ns/data/Apps$App;

    sget-object v2, Lio/github/ybshayu/ns/ui/IconPaths;->RADIO:Ljava/lang/String;

    const-string v3, "\u6536\u97f3\u673a"

    const-string v4, "FM / AM \u00b7 RDS"

    const-string v5, "com.hsae.d531mc.radio"

    invoke-direct {v1, v3, v4, v5, v2}, Lio/github/ybshayu/ns/data/Apps$App;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    const/4 v2, 0x4

    aput-object v1, v0, v2

    new-instance v1, Lio/github/ybshayu/ns/data/Apps$App;

    const-string v2, "\u84dd\u7259\u97f3\u4e50"

    const-string v3, "AVRCP \u00b7 \u8bbe\u5907\u7ba1\u7406"

    const-string v4, "com.hsae.d531mc.bluetooth.music"

    const-string v5, "M7 8l10 8-5 4V4l5 4L7 16"

    invoke-direct {v1, v2, v3, v4, v5}, Lio/github/ybshayu/ns/data/Apps$App;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    const/4 v2, 0x5

    aput-object v1, v0, v2

    new-instance v1, Lio/github/ybshayu/ns/data/Apps$App;

    sget-object v2, Lio/github/ybshayu/ns/ui/IconPaths;->USB:Ljava/lang/String;

    const-string v3, "USB\u591a\u5a92\u4f53"

    const-string v4, "\u97f3\u4e50 / \u89c6\u9891 / \u56fe\u7247"

    const-string v5, "com.hsae.d531mc.usbmedia"

    invoke-direct {v1, v3, v4, v5, v2}, Lio/github/ybshayu/ns/data/Apps$App;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    const/4 v2, 0x6

    aput-object v1, v0, v2

    new-instance v1, Lio/github/ybshayu/ns/data/Apps$App;

    const-string v2, "\u7231\u8f66\u7ba1\u5bb6"

    const-string v3, "\u8fdd\u7ae0\u67e5\u8be2 \u00b7 \u8f66\u8054\u7f51"

    const-string v4, "com.szlanyou.icar"

    const-string v5, "M12 3l7 2.8v5.4c0 4.8-3.4 7.9-7 9.3-3.6-1.4-7-4.5-7-9.3V5.8ZM9.5 11.5l2 2 3.5-4"

    invoke-direct {v1, v2, v3, v4, v5}, Lio/github/ybshayu/ns/data/Apps$App;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    const/4 v2, 0x7

    aput-object v1, v0, v2

    new-instance v1, Lio/github/ybshayu/ns/data/Apps$App;

    sget-object v2, Lio/github/ybshayu/ns/ui/IconPaths;->TOWER:Ljava/lang/String;

    const-string v3, "\u667a\u884c\u7535\u53f0"

    const-string v4, "\u539f\u8f66\u5728\u7ebf\u7535\u53f0"

    const/4 v5, 0x0

    invoke-direct {v1, v3, v4, v5, v2}, Lio/github/ybshayu/ns/data/Apps$App;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    const/16 v2, 0x8

    aput-object v1, v0, v2

    new-instance v1, Lio/github/ybshayu/ns/data/Apps$App;

    sget-object v2, Lio/github/ybshayu/ns/ui/IconPaths;->SUNCLOUD:Ljava/lang/String;

    const-string v3, "\u58a8\u8ff9\u5929\u6c14"

    const-string v4, "\u591a\u57ce\u5e02\u5929\u6c14"

    const-string v5, "com.moji.tvweather"

    invoke-direct {v1, v3, v4, v5, v2}, Lio/github/ybshayu/ns/data/Apps$App;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    const/16 v2, 0x9

    aput-object v1, v0, v2

    new-instance v1, Lio/github/ybshayu/ns/data/Apps$App;

    sget-object v2, Lio/github/ybshayu/ns/ui/IconPaths;->POD:Ljava/lang/String;

    const-string v3, "iPod"

    const-string v4, "\u82f9\u679c\u8bbe\u5907\u97f3\u4e50"

    const-string v5, "com.hsae.d531mc.ipod"

    invoke-direct {v1, v3, v4, v5, v2}, Lio/github/ybshayu/ns/data/Apps$App;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    const/16 v2, 0xa

    aput-object v1, v0, v2

    new-instance v1, Lio/github/ybshayu/ns/data/Apps$App;

    const-string v2, "\u7a7a\u8c03"

    const-string v3, "\u53cc\u533a \u00b7 8 \u6863\u98ce"

    const-string v4, "com.hsae.d531mc.airconditioner"

    const-string v5, "M12 2v20M4 6l16 12M20 6L4 18M12 6l-2-2m2 2l2-2M12 18l-2 2m2-2l2 2"

    invoke-direct {v1, v2, v3, v4, v5}, Lio/github/ybshayu/ns/data/Apps$App;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    const/16 v2, 0xb

    aput-object v1, v0, v2

    new-instance v1, Lio/github/ybshayu/ns/data/Apps$App;

    sget-object v2, Lio/github/ybshayu/ns/ui/IconPaths;->GEAR:Ljava/lang/String;

    const-string v3, "\u7cfb\u7edf\u8bbe\u7f6e"

    const-string v4, "WLAN / \u84dd\u7259 / \u663e\u793a / \u58f0\u97f3"

    const-string v5, "com.hsae.d531mc.systemsetting"

    invoke-direct {v1, v3, v4, v5, v2}, Lio/github/ybshayu/ns/data/Apps$App;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    const/16 v2, 0xc

    aput-object v1, v0, v2

    new-instance v1, Lio/github/ybshayu/ns/data/Apps$App;

    const-string v2, "\u7cfb\u7edf\u8bca\u65ad"

    const-string v3, "\u7a7a\u8c03\u5206\u7ea7\u8bca\u65ad"

    const-string v4, "com.hsae.d531mc.dadiagnose"

    const-string v5, "M3 12h4l2.5-6 4 12 2.5-6H21"

    invoke-direct {v1, v2, v3, v4, v5}, Lio/github/ybshayu/ns/data/Apps$App;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    const/16 v2, 0xd

    aput-object v1, v0, v2

    new-instance v1, Lio/github/ybshayu/ns/data/Apps$App;

    const-string v2, "\u6587\u4ef6\u7ba1\u7406"

    const-string v3, "TV \u6587\u4ef6\u7ba1\u7406\u5668"

    const-string v4, "io.github.ybshayu.nsifile.tv"

    const-string v5, "M3 7a2 2 0 0 1 2-2h4l2 2h8a2 2 0 0 1 2 2v8a2 2 0 0 1-2 2H5a2 2 0 0 1-2-2Z"

    invoke-direct {v1, v2, v3, v4, v5}, Lio/github/ybshayu/ns/data/Apps$App;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    const/16 v2, 0xe

    aput-object v1, v0, v2

    new-instance v1, Lio/github/ybshayu/ns/data/Apps$App;

    const-string v2, "\u9a7e\u9a76\u6559\u5b66"

    const-string v3, "\u65b0\u624b\u6307\u5bfc"

    const-string v4, "com.dfl.gen3da.instruct"

    const-string v5, "M7 3L4 21M17 3l3 18M12 4v3M12 11v3M12 18v3"

    invoke-direct {v1, v2, v3, v4, v5}, Lio/github/ybshayu/ns/data/Apps$App;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    const/16 v2, 0xf

    aput-object v1, v0, v2

    new-instance v1, Lio/github/ybshayu/ns/data/Apps$App;

    sget-object v2, Lio/github/ybshayu/ns/ui/IconPaths;->SLIDERS:Ljava/lang/String;

    const-string v3, "\u684c\u9762\u8bbe\u7f6e"

    const-string v4, "\u672c\u5e94\u7528\u8bbe\u7f6e"

    const-string v5, "io.github.ybshayu.ns"

    invoke-direct {v1, v3, v4, v5, v2}, Lio/github/ybshayu/ns/data/Apps$App;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    const/16 v2, 0x10

    aput-object v1, v0, v2

    sput-object v0, Lio/github/ybshayu/ns/data/Apps;->ALL:[Lio/github/ybshayu/ns/data/Apps$App;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 11
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 12
    return-void
.end method

.method public static byPkg(Ljava/lang/String;)Lio/github/ybshayu/ns/data/Apps$App;
    .locals 6

    .line 65
    const/4 v0, 0x0

    if-nez p0, :cond_0

    return-object v0

    .line 66
    :cond_0
    sget-object v1, Lio/github/ybshayu/ns/data/Apps;->ALL:[Lio/github/ybshayu/ns/data/Apps$App;

    array-length v2, v1

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v2, :cond_2

    aget-object v4, v1, v3

    .line 67
    iget-object v5, v4, Lio/github/ybshayu/ns/data/Apps$App;->pkg:Ljava/lang/String;

    invoke-virtual {p0, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_1

    return-object v4

    .line 66
    :cond_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 69
    :cond_2
    return-object v0
.end method

.method public static installed(Landroid/content/Context;Lio/github/ybshayu/ns/data/Apps$App;)Z
    .locals 2

    .line 54
    iget-object v0, p1, Lio/github/ybshayu/ns/data/Apps$App;->pkg:Ljava/lang/String;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    .line 56
    :cond_0
    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p0

    iget-object p1, p1, Lio/github/ybshayu/ns/data/Apps$App;->pkg:Ljava/lang/String;

    invoke-virtual {p0, p1, v1}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 57
    const/4 p0, 0x1

    return p0

    .line 58
    :catchall_0
    move-exception p0

    .line 59
    return v1
.end method

.method public static launch(Landroid/content/Context;Lio/github/ybshayu/ns/data/Apps$App;)Landroid/content/Intent;
    .locals 2

    .line 82
    iget-object v0, p1, Lio/github/ybshayu/ns/data/Apps$App;->pkg:Ljava/lang/String;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return-object v1

    .line 83
    :cond_0
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p0

    iget-object p1, p1, Lio/github/ybshayu/ns/data/Apps$App;->pkg:Ljava/lang/String;

    invoke-virtual {p0, p1}, Landroid/content/pm/PackageManager;->getLaunchIntentForPackage(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object p0

    .line 84
    if-nez p0, :cond_1

    return-object v1

    .line 85
    :cond_1
    const/high16 p1, 0x10200000

    invoke-virtual {p0, p1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 87
    return-object p0
.end method

.method public static orderOf(Ljava/lang/String;)I
    .locals 4

    .line 74
    const/4 v0, -0x1

    if-nez p0, :cond_0

    return v0

    .line 75
    :cond_0
    const/4 v1, 0x0

    :goto_0
    sget-object v2, Lio/github/ybshayu/ns/data/Apps;->ALL:[Lio/github/ybshayu/ns/data/Apps$App;

    array-length v3, v2

    if-ge v1, v3, :cond_2

    .line 76
    aget-object v2, v2, v1

    iget-object v2, v2, Lio/github/ybshayu/ns/data/Apps$App;->pkg:Ljava/lang/String;

    invoke-virtual {p0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    return v1

    .line 75
    :cond_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 78
    :cond_2
    return v0
.end method
