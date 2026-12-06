.class public final Lio/github/ybshayu/ns/ui/Palette;
.super Ljava/lang/Object;
.source "Palette.java"


# static fields
.field public static final ACC:I = -0xb25c01

.field public static final AMB:I = -0x4ec3

.field public static final CARD_BD:I = 0x21ffffff

.field public static final CARD_BG:I = -0x7af2efe8

.field public static final CARD_R:F = 22.0f

.field public static final CHIP_BD:I = 0x1affffff

.field public static final CHIP_BG:I = 0x17ffffff

.field public static final CHIP_R:F = 13.0f

.field public static final DOCK_BG:I = -0x63f2efe8

.field public static final GRN:I = -0xcb3885

.field public static final GRN2:I = -0xb52180

.field public static final LYRIC:I = -0x602f01

.field public static final RED:I = -0xa2a3

.field public static final RED2:I = -0x10bbbc

.field public static final SHADOW_COLOR:I = -0x39000000

.field public static final SHADOW_DX:F = 0.0f

.field public static final SHADOW_DY:F = 1.2f

.field public static final SHADOW_R:F = 2.5f

.field public static final SLOTS:I = 0xa

.field public static final SLOT_CARD_DAY:I = 0x4

.field public static final SLOT_CARD_NIGHT:I = 0x5

.field public static final SLOT_HOME_DAY:I = 0x2

.field public static final SLOT_HOME_NIGHT:I = 0x3

.field public static final SLOT_LANE_ADV_DAY:I = 0x8

.field public static final SLOT_LANE_ADV_NIGHT:I = 0x9

.field public static final SLOT_LANE_DAY:I = 0x6

.field public static final SLOT_LANE_NIGHT:I = 0x7

.field public static final SLOT_PAGE_DAY:I = 0x0

.field public static final SLOT_PAGE_NIGHT:I = 0x1

.field public static final TX:I = -0xd0a07

.field public static final TX2:I = -0x615748

.field public static final TX3:I = -0xa09483

.field private static final USER:[I


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 95
    const/16 v0, 0xa

    new-array v0, v0, [I

    sput-object v0, Lio/github/ybshayu/ns/ui/Palette;->USER:[I

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 13
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 14
    return-void
.end method

.method public static alpha(II)I
    .locals 1

    .line 60
    const v0, 0xffffff

    and-int/2addr p0, v0

    and-int/lit16 p1, p1, 0xff

    shl-int/lit8 p1, p1, 0x18

    or-int/2addr p0, p1

    return p0
.end method

.method public static card()I
    .locals 2

    .line 130
    sget-object v0, Lio/github/ybshayu/ns/ui/Palette;->USER:[I

    invoke-static {}, Lio/github/ybshayu/ns/ui/Palette;->night()Z

    move-result v1

    if-eqz v1, :cond_0

    const/4 v1, 0x5

    goto :goto_0

    :cond_0
    const/4 v1, 0x4

    :goto_0
    aget v0, v0, v1

    .line 131
    if-nez v0, :cond_1

    const v0, -0x7af2efe8

    return v0

    .line 132
    :cond_1
    const v1, 0xffffff

    and-int/2addr v0, v1

    const/high16 v1, -0x7b000000

    or-int/2addr v0, v1

    return v0
.end method

.method public static getUserColor(I)I
    .locals 1

    .line 102
    if-ltz p0, :cond_0

    const/16 v0, 0xa

    if-ge p0, v0, :cond_0

    sget-object v0, Lio/github/ybshayu/ns/ui/Palette;->USER:[I

    aget p0, v0, p0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public static homeTxt()I
    .locals 2

    .line 118
    sget-object v0, Lio/github/ybshayu/ns/ui/Palette;->USER:[I

    invoke-static {}, Lio/github/ybshayu/ns/ui/Palette;->night()Z

    move-result v1

    if-eqz v1, :cond_0

    const/4 v1, 0x3

    goto :goto_0

    :cond_0
    const/4 v1, 0x2

    :goto_0
    aget v0, v0, v1

    .line 119
    if-nez v0, :cond_1

    const v0, -0xd0a07

    :cond_1
    return v0
.end method

.method public static laneAdvColor()I
    .locals 2

    .line 143
    sget-object v0, Lio/github/ybshayu/ns/ui/Palette;->USER:[I

    invoke-static {}, Lio/github/ybshayu/ns/ui/Palette;->night()Z

    move-result v1

    if-eqz v1, :cond_0

    const/16 v1, 0x9

    goto :goto_0

    :cond_0
    const/16 v1, 0x8

    :goto_0
    aget v0, v0, v1

    .line 144
    if-nez v0, :cond_1

    const v0, -0xb25c01

    :cond_1
    return v0
.end method

.method public static laneColor()I
    .locals 2

    .line 137
    sget-object v0, Lio/github/ybshayu/ns/ui/Palette;->USER:[I

    invoke-static {}, Lio/github/ybshayu/ns/ui/Palette;->night()Z

    move-result v1

    if-eqz v1, :cond_0

    const/4 v1, 0x7

    goto :goto_0

    :cond_0
    const/4 v1, 0x6

    :goto_0
    aget v0, v0, v1

    .line 138
    if-nez v0, :cond_1

    const v0, -0xd0a07

    :cond_1
    return v0
.end method

.method public static loadUserColors([I)V
    .locals 4

    .line 107
    const/4 v0, 0x0

    const/4 v1, 0x0

    :goto_0
    const/16 v2, 0xa

    if-ge v1, v2, :cond_1

    .line 108
    sget-object v2, Lio/github/ybshayu/ns/ui/Palette;->USER:[I

    if-eqz p0, :cond_0

    array-length v3, p0

    if-ge v1, v3, :cond_0

    aget v3, p0, v1

    goto :goto_1

    :cond_0
    const/4 v3, 0x0

    :goto_1
    aput v3, v2, v1

    .line 107
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 110
    :cond_1
    return-void
.end method

.method public static mix(IIF)I
    .locals 5

    .line 69
    invoke-static {p0}, Landroid/graphics/Color;->red(I)I

    move-result v0

    invoke-static {p0}, Landroid/graphics/Color;->green(I)I

    move-result v1

    invoke-static {p0}, Landroid/graphics/Color;->blue(I)I

    move-result p0

    .line 70
    invoke-static {p1}, Landroid/graphics/Color;->red(I)I

    move-result v2

    invoke-static {p1}, Landroid/graphics/Color;->green(I)I

    move-result v3

    invoke-static {p1}, Landroid/graphics/Color;->blue(I)I

    move-result p1

    .line 71
    int-to-float v4, v0

    sub-int/2addr v2, v0

    int-to-float v0, v2

    mul-float v0, v0, p2

    add-float/2addr v4, v0

    float-to-int v0, v4

    int-to-float v2, v1

    sub-int/2addr v3, v1

    int-to-float v1, v3

    mul-float v1, v1, p2

    add-float/2addr v2, v1

    float-to-int v1, v2

    int-to-float v2, p0

    sub-int/2addr p1, p0

    int-to-float p0, p1

    mul-float p0, p0, p2

    add-float/2addr v2, p0

    float-to-int p0, v2

    invoke-static {v0, v1, p0}, Landroid/graphics/Color;->rgb(III)I

    move-result p0

    return p0
.end method

.method private static night()Z
    .locals 1

    .line 113
    invoke-static {}, Lio/github/ybshayu/ns/ThemeState;->isNight()Z

    move-result v0

    return v0
.end method

.method public static onColor(I)I
    .locals 3

    .line 156
    shr-int/lit8 v0, p0, 0x10

    and-int/lit16 v0, v0, 0xff

    .line 157
    shr-int/lit8 v1, p0, 0x8

    and-int/lit16 v1, v1, 0xff

    .line 158
    and-int/lit16 p0, p0, 0xff

    .line 159
    int-to-float v0, v0

    const v2, 0x3e991687    # 0.299f

    mul-float v0, v0, v2

    int-to-float v1, v1

    const v2, 0x3f1645a2    # 0.587f

    mul-float v1, v1, v2

    add-float/2addr v0, v1

    int-to-float p0, p0

    const v1, 0x3de978d5    # 0.114f

    mul-float p0, p0, v1

    add-float/2addr v0, p0

    const/high16 p0, 0x437f0000    # 255.0f

    div-float/2addr v0, p0

    .line 160
    const p0, 0x3f1eb852    # 0.62f

    cmpl-float p0, v0, p0

    if-lez p0, :cond_0

    const p0, -0xefeae4

    goto :goto_0

    :cond_0
    const/4 p0, -0x1

    :goto_0
    return p0
.end method

.method public static pageTxt()I
    .locals 2

    .line 124
    sget-object v0, Lio/github/ybshayu/ns/ui/Palette;->USER:[I

    invoke-static {}, Lio/github/ybshayu/ns/ui/Palette;->night()Z

    move-result v1

    aget v0, v0, v1

    .line 125
    if-nez v0, :cond_0

    const v0, -0xd0a07

    :cond_0
    return v0
.end method

.method public static setUserColor(II)V
    .locals 1

    .line 98
    if-ltz p0, :cond_0

    const/16 v0, 0xa

    if-ge p0, v0, :cond_0

    sget-object v0, Lio/github/ybshayu/ns/ui/Palette;->USER:[I

    aput p1, v0, p0

    .line 99
    :cond_0
    return-void
.end method

.method public static white(I)I
    .locals 1

    .line 65
    and-int/lit16 p0, p0, 0xff

    shl-int/lit8 p0, p0, 0x18

    const v0, 0xffffff

    or-int/2addr p0, v0

    return p0
.end method
