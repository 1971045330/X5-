.class public final Lio/github/ybshayu/ns/data/Health;
.super Ljava/lang/Object;
.source "Health.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lio/github/ybshayu/ns/data/Health$Item;
    }
.end annotation


# static fields
.field public static final AIR:Lio/github/ybshayu/ns/data/Health$Item;

.field public static final BINDERS:[Lio/github/ybshayu/ns/data/Health$Item;

.field public static final BT:Lio/github/ybshayu/ns/data/Health$Item;

.field public static final DIAGNOSE:Lio/github/ybshayu/ns/data/Health$Item;

.field public static final SETTINGS:Lio/github/ybshayu/ns/data/Health$Item;

.field public static final VEHICLE:Lio/github/ybshayu/ns/data/Health$Item;


# direct methods
.method static constructor <clinit>()V
    .locals 5

    .line 46
    new-instance v0, Lio/github/ybshayu/ns/data/Health$Item;

    const-string v1, "\u8f66\u8f86\u4fe1\u606f"

    const-string v2, "com.hsae.auto.IBINDER_VEHICLE"

    const/4 v3, 0x1

    invoke-direct {v0, v1, v2, v3}, Lio/github/ybshayu/ns/data/Health$Item;-><init>(Ljava/lang/String;Ljava/lang/String;Z)V

    sput-object v0, Lio/github/ybshayu/ns/data/Health;->VEHICLE:Lio/github/ybshayu/ns/data/Health$Item;

    .line 47
    new-instance v0, Lio/github/ybshayu/ns/data/Health$Item;

    const-string v1, "\u7a7a\u8c03"

    const-string v2, "com.hsae.auto.IBINDER_AIR"

    const/4 v4, 0x0

    invoke-direct {v0, v1, v2, v4}, Lio/github/ybshayu/ns/data/Health$Item;-><init>(Ljava/lang/String;Ljava/lang/String;Z)V

    sput-object v0, Lio/github/ybshayu/ns/data/Health;->AIR:Lio/github/ybshayu/ns/data/Health$Item;

    .line 48
    new-instance v0, Lio/github/ybshayu/ns/data/Health$Item;

    const-string v1, "\u8bca\u65ad"

    const-string v2, "com.hsae.auto.IBINDER_DIAGNOSE"

    invoke-direct {v0, v1, v2, v3}, Lio/github/ybshayu/ns/data/Health$Item;-><init>(Ljava/lang/String;Ljava/lang/String;Z)V

    sput-object v0, Lio/github/ybshayu/ns/data/Health;->DIAGNOSE:Lio/github/ybshayu/ns/data/Health$Item;

    .line 49
    new-instance v0, Lio/github/ybshayu/ns/data/Health$Item;

    const-string v1, "\u8bbe\u7f6e"

    const-string v2, "com.hsae.auto.IBINDER_SETTINGS"

    invoke-direct {v0, v1, v2, v4}, Lio/github/ybshayu/ns/data/Health$Item;-><init>(Ljava/lang/String;Ljava/lang/String;Z)V

    sput-object v0, Lio/github/ybshayu/ns/data/Health;->SETTINGS:Lio/github/ybshayu/ns/data/Health$Item;

    .line 50
    new-instance v0, Lio/github/ybshayu/ns/data/Health$Item;

    const-string v1, "\u84dd\u7259\u97f3\u4e50"

    const-string v2, "com.hsae.auto.IBINDER_BT_MUSIC_MANAGER"

    invoke-direct {v0, v1, v2, v3}, Lio/github/ybshayu/ns/data/Health$Item;-><init>(Ljava/lang/String;Ljava/lang/String;Z)V

    sput-object v0, Lio/github/ybshayu/ns/data/Health;->BT:Lio/github/ybshayu/ns/data/Health$Item;

    .line 54
    const/4 v1, 0x5

    new-array v1, v1, [Lio/github/ybshayu/ns/data/Health$Item;

    sget-object v2, Lio/github/ybshayu/ns/data/Health;->VEHICLE:Lio/github/ybshayu/ns/data/Health$Item;

    aput-object v2, v1, v4

    sget-object v2, Lio/github/ybshayu/ns/data/Health;->AIR:Lio/github/ybshayu/ns/data/Health$Item;

    aput-object v2, v1, v3

    sget-object v2, Lio/github/ybshayu/ns/data/Health;->DIAGNOSE:Lio/github/ybshayu/ns/data/Health$Item;

    const/4 v3, 0x2

    aput-object v2, v1, v3

    sget-object v2, Lio/github/ybshayu/ns/data/Health;->SETTINGS:Lio/github/ybshayu/ns/data/Health$Item;

    const/4 v3, 0x3

    aput-object v2, v1, v3

    const/4 v2, 0x4

    aput-object v0, v1, v2

    sput-object v1, Lio/github/ybshayu/ns/data/Health;->BINDERS:[Lio/github/ybshayu/ns/data/Health$Item;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 56
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 57
    return-void
.end method
