.class public final Lio/github/ybshayu/ns/ui/minim/MinimAssets;
.super Ljava/lang/Object;
.source "MinimAssets.java"


# static fields
.field private static final TURN:[I


# direct methods
.method static constructor <clinit>()V
    .locals 4

    .line 22
    const/16 v0, 0x1d

    new-array v0, v0, [I

    sput-object v0, Lio/github/ybshayu/ns/ui/minim/MinimAssets;->TURN:[I

    .line 25
    const/4 v0, 0x1

    :goto_0
    const/16 v1, 0x1c

    if-gt v0, v1, :cond_0

    sget-object v1, Lio/github/ybshayu/ns/ui/minim/MinimAssets;->TURN:[I

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "hud_sou"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const v3, 0x7f01001b

    invoke-static {v2, v3}, Lio/github/ybshayu/ns/ui/minim/MinimAssets;->res(Ljava/lang/String;I)I

    move-result v2

    aput v2, v1, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 26
    :cond_0
    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 11
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 12
    return-void
.end method

.method public static laneSep()I
    .locals 1

    .line 40
    invoke-static {}, Lio/github/ybshayu/ns/ui/minim/MinimSkin;->night()Z

    move-result v0

    if-eqz v0, :cond_0

    const v0, -0x19191a

    goto :goto_0

    :cond_0
    const v0, -0xe7e1d7

    :goto_0
    return v0
.end method

.method public static pick(II)I
    .locals 1

    .line 16
    invoke-static {}, Lio/github/ybshayu/ns/ui/minim/MinimSkin;->night()Z

    move-result v0

    if-eqz v0, :cond_0

    move p0, p1

    :cond_0
    return p0
.end method

.method private static res(Ljava/lang/String;I)I
    .locals 1

    .line 48
    :try_start_0
    const-class v0, Lio/github/ybshayu/ns/R$drawable;

    invoke-virtual {v0, p0}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object p0

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Ljava/lang/reflect/Field;->getInt(Ljava/lang/Object;)I

    move-result p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return p0

    .line 49
    :catchall_0
    move-exception p0

    .line 50
    return p1
.end method

.method public static turn(I)I
    .locals 3

    .line 32
    const/16 v0, 0x9

    const/16 v1, 0x8

    if-ne p0, v1, :cond_0

    const/16 p0, 0x9

    .line 33
    :cond_0
    const/4 v1, 0x1

    if-lt p0, v1, :cond_1

    sget-object v1, Lio/github/ybshayu/ns/ui/minim/MinimAssets;->TURN:[I

    array-length v2, v1

    if-ge p0, v2, :cond_1

    aget v2, v1, p0

    if-eqz v2, :cond_1

    aget p0, v1, p0

    return p0

    .line 34
    :cond_1
    sget-object p0, Lio/github/ybshayu/ns/ui/minim/MinimAssets;->TURN:[I

    aget p0, p0, v0

    return p0
.end method
