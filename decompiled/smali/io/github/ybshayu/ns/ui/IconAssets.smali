.class public final Lio/github/ybshayu/ns/ui/IconAssets;
.super Ljava/lang/Object;
.source "IconAssets.java"


# static fields
.field private static final HERO:[I

.field private static final LANE:[I

.field private static recStyle:[Z

.field private static volatile recStyleReady:Z


# direct methods
.method static constructor <clinit>()V
    .locals 4

    .line 28
    const/16 v0, 0x1d

    new-array v0, v0, [I

    sput-object v0, Lio/github/ybshayu/ns/ui/IconAssets;->HERO:[I

    .line 31
    const/4 v0, 0x0

    const/4 v1, 0x0

    :goto_0
    sget-object v2, Lio/github/ybshayu/ns/ui/IconAssets;->HERO:[I

    array-length v3, v2

    if-ge v1, v3, :cond_1

    if-nez v1, :cond_0

    const/16 v3, 0x9

    goto :goto_1

    :cond_0
    move v3, v1

    :goto_1
    invoke-static {v3}, Lio/github/ybshayu/ns/ui/IconAssets;->hudId(I)I

    move-result v3

    aput v3, v2, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 57
    :cond_1
    const/16 v1, 0x54

    new-array v1, v1, [I

    sput-object v1, Lio/github/ybshayu/ns/ui/IconAssets;->LANE:[I

    .line 60
    nop

    :goto_2
    sget-object v1, Lio/github/ybshayu/ns/ui/IconAssets;->LANE:[I

    array-length v2, v1

    if-ge v0, v2, :cond_2

    invoke-static {v0}, Lio/github/ybshayu/ns/ui/IconAssets;->landId(I)I

    move-result v2

    aput v2, v1, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_2

    .line 61
    :cond_2
    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 23
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 24
    return-void
.end method

.method static synthetic access$000(Landroid/content/Context;)V
    .locals 0

    .line 21
    invoke-static {p0}, Lio/github/ybshayu/ns/ui/IconAssets;->ensureClassified(Landroid/content/Context;)V

    return-void
.end method

.method private static declared-synchronized ensureClassified(Landroid/content/Context;)V
    .locals 5

    const-class v0, Lio/github/ybshayu/ns/ui/IconAssets;

    monitor-enter v0

    .line 128
    :try_start_0
    sget-boolean v1, Lio/github/ybshayu/ns/ui/IconAssets;->recStyleReady:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    if-eqz v1, :cond_0

    monitor-exit v0

    return-void

    .line 129
    :cond_0
    :try_start_1
    sget-object v1, Lio/github/ybshayu/ns/ui/IconAssets;->LANE:[I

    array-length v1, v1

    new-array v1, v1, [Z

    .line 130
    const/4 v2, 0x0

    :goto_0
    sget-object v3, Lio/github/ybshayu/ns/ui/IconAssets;->LANE:[I

    array-length v3, v3
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    if-ge v2, v3, :cond_2

    .line 132
    :try_start_2
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    sget-object v4, Lio/github/ybshayu/ns/ui/IconAssets;->LANE:[I

    aget v4, v4, v2

    invoke-static {v3, v4}, Landroid/graphics/BitmapFactory;->decodeResource(Landroid/content/res/Resources;I)Landroid/graphics/Bitmap;

    move-result-object v3

    .line 133
    if-eqz v3, :cond_1

    .line 134
    invoke-static {v3}, Lio/github/ybshayu/ns/ui/IconAssets;->redDominant(Landroid/graphics/Bitmap;)Z

    move-result v4

    aput-boolean v4, v1, v2

    .line 135
    invoke-virtual {v3}, Landroid/graphics/Bitmap;->recycle()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 138
    :cond_1
    goto :goto_1

    .line 137
    :catchall_0
    move-exception v3

    .line 130
    :goto_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 140
    :cond_2
    :try_start_3
    sput-object v1, Lio/github/ybshayu/ns/ui/IconAssets;->recStyle:[Z

    .line 141
    const/4 p0, 0x1

    sput-boolean p0, Lio/github/ybshayu/ns/ui/IconAssets;->recStyleReady:Z
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .line 142
    monitor-exit v0

    return-void

    .line 127
    :catchall_1
    move-exception p0

    monitor-exit v0

    goto :goto_3

    :goto_2
    throw p0

    :goto_3
    goto :goto_2
.end method

.method public static hero(I)I
    .locals 3

    .line 50
    const/16 v0, 0x9

    const/16 v1, 0x8

    if-ne p0, v1, :cond_0

    const/16 p0, 0x9

    .line 51
    :cond_0
    const/4 v1, 0x1

    if-lt p0, v1, :cond_1

    sget-object v1, Lio/github/ybshayu/ns/ui/IconAssets;->HERO:[I

    array-length v2, v1

    if-ge p0, v2, :cond_1

    aget p0, v1, p0

    return p0

    .line 52
    :cond_1
    sget-object p0, Lio/github/ybshayu/ns/ui/IconAssets;->HERO:[I

    aget p0, p0, v0

    return p0
.end method

.method private static hudId(I)I
    .locals 3

    .line 36
    :try_start_0
    const-class v0, Lio/github/ybshayu/ns/R$drawable;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "hud_sou"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object p0

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Ljava/lang/reflect/Field;->getInt(Ljava/lang/Object;)I

    move-result p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return p0

    .line 37
    :catchall_0
    move-exception p0

    .line 39
    const p0, 0x7f01001b

    return p0
.end method

.method private static id(Ljava/lang/String;)I
    .locals 1

    .line 92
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

    .line 93
    :catchall_0
    move-exception p0

    .line 94
    const/4 p0, 0x0

    return p0
.end method

.method public static isClassified()Z
    .locals 1

    .line 118
    sget-boolean v0, Lio/github/ybshayu/ns/ui/IconAssets;->recStyleReady:Z

    return v0
.end method

.method public static isRecommendedStyle(I)Z
    .locals 2

    .line 123
    sget-boolean v0, Lio/github/ybshayu/ns/ui/IconAssets;->recStyleReady:Z

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    .line 124
    :cond_0
    if-ltz p0, :cond_1

    sget-object v0, Lio/github/ybshayu/ns/ui/IconAssets;->LANE:[I

    array-length v0, v0

    if-ge p0, v0, :cond_1

    sget-object v0, Lio/github/ybshayu/ns/ui/IconAssets;->recStyle:[Z

    aget-boolean p0, v0, p0

    if-eqz p0, :cond_1

    const/4 v1, 0x1

    :cond_1
    return v1
.end method

.method private static landId(I)I
    .locals 3

    .line 65
    :try_start_0
    const-class v0, Lio/github/ybshayu/ns/R$drawable;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "land_"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object p0

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Ljava/lang/reflect/Field;->getInt(Ljava/lang/Object;)I

    move-result p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return p0

    .line 66
    :catchall_0
    move-exception p0

    .line 67
    const p0, 0x7f01001c

    return p0
.end method

.method public static lane(I)I
    .locals 2

    .line 73
    if-ltz p0, :cond_0

    sget-object v0, Lio/github/ybshayu/ns/ui/IconAssets;->LANE:[I

    array-length v1, v0

    if-ge p0, v1, :cond_0

    aget p0, v0, p0

    return p0

    .line 74
    :cond_0
    sget-object p0, Lio/github/ybshayu/ns/ui/IconAssets;->LANE:[I

    const/4 v0, 0x0

    aget p0, p0, v0

    return p0
.end method

.method private static redDominant(Landroid/graphics/Bitmap;)Z
    .locals 13

    .line 145
    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v0

    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v1

    .line 146
    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result v2

    div-int/lit8 v2, v2, 0x18

    const/4 v3, 0x1

    invoke-static {v3, v2}, Ljava/lang/Math;->max(II)I

    move-result v2

    .line 147
    nop

    .line 148
    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    :goto_0
    if-ge v5, v1, :cond_3

    .line 149
    const/4 v8, 0x0

    :goto_1
    if-ge v8, v0, :cond_2

    .line 150
    invoke-virtual {p0, v8, v5}, Landroid/graphics/Bitmap;->getPixel(II)I

    move-result v9

    .line 151
    ushr-int/lit8 v10, v9, 0x18

    const/16 v11, 0x80

    if-ge v10, v11, :cond_0

    goto :goto_2

    .line 152
    :cond_0
    add-int/lit8 v6, v6, 0x1

    .line 153
    shr-int/lit8 v10, v9, 0x10

    and-int/lit16 v10, v10, 0xff

    shr-int/lit8 v11, v9, 0x8

    and-int/lit16 v11, v11, 0xff

    and-int/lit16 v9, v9, 0xff

    .line 154
    const/16 v12, 0x78

    if-le v10, v12, :cond_1

    mul-int/lit8 v11, v11, 0x3

    div-int/lit8 v11, v11, 0x2

    if-le v10, v11, :cond_1

    mul-int/lit8 v9, v9, 0x3

    div-int/lit8 v9, v9, 0x2

    if-le v10, v9, :cond_1

    add-int/lit8 v7, v7, 0x1

    .line 149
    :cond_1
    :goto_2
    add-int/2addr v8, v2

    goto :goto_1

    .line 148
    :cond_2
    add-int/2addr v5, v2

    goto :goto_0

    .line 157
    :cond_3
    if-lez v6, :cond_4

    mul-int/lit8 v7, v7, 0xa

    mul-int/lit8 v6, v6, 0x4

    if-lt v7, v6, :cond_4

    goto :goto_3

    :cond_4
    const/4 v3, 0x0

    :goto_3
    return v3
.end method

.method public static roundabout(II)I
    .locals 0

    .line 87
    const/4 p0, 0x0

    return p0
.end method

.method public static warmUp(Landroid/content/Context;Ljava/lang/Runnable;)V
    .locals 2

    .line 108
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    .line 109
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lio/github/ybshayu/ns/ui/IconAssets$1;

    invoke-direct {v1, p0, p1}, Lio/github/ybshayu/ns/ui/IconAssets$1;-><init>(Landroid/content/Context;Ljava/lang/Runnable;)V

    const-string p0, "icons-warmup"

    invoke-direct {v0, v1, p0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 114
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    .line 115
    return-void
.end method
