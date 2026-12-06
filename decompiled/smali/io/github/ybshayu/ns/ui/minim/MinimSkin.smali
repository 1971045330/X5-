.class public final Lio/github/ybshayu/ns/ui/minim/MinimSkin;
.super Ljava/lang/Object;
.source "MinimSkin.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lio/github/ybshayu/ns/ui/minim/MinimSkin$Panel;
    }
.end annotation


# static fields
.field private static final CARD_TINT:I = -0x27201a

.field private static night:Z


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 33
    const/4 v0, 0x0

    sput-boolean v0, Lio/github/ybshayu/ns/ui/minim/MinimSkin;->night:Z

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 28
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 29
    return-void
.end method

.method public static acc()I
    .locals 1

    .line 71
    invoke-static {}, Lio/github/ybshayu/ns/ui/minim/MinimSkin;->night()Z

    move-result v0

    if-eqz v0, :cond_0

    const v0, -0xb25c01

    goto :goto_0

    :cond_0
    const v0, -0xd0851b

    :goto_0
    return v0
.end method

.method public static accBg()I
    .locals 1

    .line 76
    invoke-static {}, Lio/github/ybshayu/ns/ui/minim/MinimSkin;->night()Z

    move-result v0

    if-eqz v0, :cond_0

    const v0, 0x2e4da3ff

    goto :goto_0

    :cond_0
    const v0, 0x242f7ae5

    :goto_0
    return v0
.end method

.method public static chipBrd(Z)I
    .locals 0

    .line 108
    if-eqz p0, :cond_0

    invoke-static {}, Lio/github/ybshayu/ns/ui/minim/MinimSkin;->acc()I

    move-result p0

    return p0

    .line 109
    :cond_0
    invoke-static {}, Lio/github/ybshayu/ns/ui/minim/MinimSkin;->night()Z

    move-result p0

    if-eqz p0, :cond_1

    const p0, 0x24ffffff

    goto :goto_0

    :cond_1
    const p0, 0x1a232d3b

    :goto_0
    return p0
.end method

.method public static chipFill(Z)I
    .locals 0

    .line 103
    if-eqz p0, :cond_0

    invoke-static {}, Lio/github/ybshayu/ns/ui/minim/MinimSkin;->accBg()I

    move-result p0

    return p0

    .line 104
    :cond_0
    invoke-static {}, Lio/github/ybshayu/ns/ui/minim/MinimSkin;->night()Z

    move-result p0

    if-eqz p0, :cond_1

    const p0, 0xfffffff

    goto :goto_0

    :cond_1
    const p0, 0xf232d3b

    :goto_0
    return p0
.end method

.method public static divider()I
    .locals 1

    .line 150
    invoke-static {}, Lio/github/ybshayu/ns/ui/minim/MinimSkin;->night()Z

    move-result v0

    if-eqz v0, :cond_0

    const v0, 0x14ffffff

    goto :goto_0

    :cond_0
    const v0, 0x14232d3b

    :goto_0
    return v0
.end method

.method public static iconFill()I
    .locals 1

    .line 97
    invoke-static {}, Lio/github/ybshayu/ns/ui/minim/MinimSkin;->night()Z

    move-result v0

    if-eqz v0, :cond_0

    const v0, -0x26e5ddd0

    goto :goto_0

    :cond_0
    const v0, -0x1d000001

    :goto_0
    return v0
.end method

.method public static lyric()I
    .locals 1

    .line 58
    invoke-static {}, Lio/github/ybshayu/ns/ui/minim/MinimSkin;->night()Z

    move-result v0

    if-eqz v0, :cond_0

    const v0, -0x602f01

    goto :goto_0

    :cond_0
    const v0, -0xd0851b

    :goto_0
    return v0
.end method

.method public static night()Z
    .locals 1

    .line 40
    sget-boolean v0, Lio/github/ybshayu/ns/ui/minim/MinimSkin;->night:Z

    return v0
.end method

.method public static panel()Landroid/graphics/drawable/Drawable;
    .locals 2

    .line 156
    new-instance v0, Lio/github/ybshayu/ns/ui/minim/MinimSkin$Panel;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lio/github/ybshayu/ns/ui/minim/MinimSkin$Panel;-><init>(Lio/github/ybshayu/ns/ui/minim/MinimSkin$1;)V

    return-object v0
.end method

.method public static panelBrd()I
    .locals 1

    .line 92
    invoke-static {}, Lio/github/ybshayu/ns/ui/minim/MinimSkin;->night()Z

    move-result v0

    if-eqz v0, :cond_0

    const v0, 0x21ffffff

    goto :goto_0

    :cond_0
    const v0, 0x1a232d3b

    :goto_0
    return v0
.end method

.method public static panelFill()I
    .locals 1

    .line 88
    invoke-static {}, Lio/github/ybshayu/ns/ui/minim/MinimSkin;->night()Z

    move-result v0

    if-eqz v0, :cond_0

    const v0, -0x26e5ddd0

    goto :goto_0

    :cond_0
    const v0, -0x2e1b150e

    :goto_0
    return v0
.end method

.method public static pill()I
    .locals 1

    .line 145
    invoke-static {}, Lio/github/ybshayu/ns/ui/minim/MinimSkin;->night()Z

    move-result v0

    if-eqz v0, :cond_0

    const v0, -0x73231b10

    goto :goto_0

    :cond_0
    const v0, -0x3b221b13

    :goto_0
    return v0
.end method

.method public static setNight(Z)V
    .locals 0

    .line 36
    sput-boolean p0, Lio/github/ybshayu/ns/ui/minim/MinimSkin;->night:Z

    .line 37
    return-void
.end method

.method public static tintCardBg(Landroid/view/View;)V
    .locals 4

    .line 133
    invoke-static {}, Lio/github/ybshayu/ns/ui/minim/MinimSkin;->night()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 134
    :cond_0
    invoke-virtual {p0}, Landroid/view/View;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    .line 135
    if-nez v0, :cond_1

    return-void

    .line 138
    :cond_1
    invoke-virtual {v0}, Landroid/graphics/drawable/Drawable;->mutate()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    new-instance v1, Landroid/graphics/PorterDuffColorFilter;

    const v2, -0x27201a

    sget-object v3, Landroid/graphics/PorterDuff$Mode;->MULTIPLY:Landroid/graphics/PorterDuff$Mode;

    invoke-direct {v1, v2, v3}, Landroid/graphics/PorterDuffColorFilter;-><init>(ILandroid/graphics/PorterDuff$Mode;)V

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/Drawable;->setColorFilter(Landroid/graphics/ColorFilter;)V

    .line 140
    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    .line 141
    return-void
.end method

.method public static tx()I
    .locals 1

    .line 46
    invoke-static {}, Lio/github/ybshayu/ns/ui/minim/MinimSkin;->night()Z

    move-result v0

    if-eqz v0, :cond_0

    const v0, -0xd0a07

    goto :goto_0

    :cond_0
    const v0, -0xdcd2c5

    :goto_0
    return v0
.end method

.method public static tx2()I
    .locals 1

    .line 50
    invoke-static {}, Lio/github/ybshayu/ns/ui/minim/MinimSkin;->night()Z

    move-result v0

    if-eqz v0, :cond_0

    const v0, -0x615748

    goto :goto_0

    :cond_0
    const v0, -0xa59a89

    :goto_0
    return v0
.end method

.method public static tx3()I
    .locals 1

    .line 54
    invoke-static {}, Lio/github/ybshayu/ns/ui/minim/MinimSkin;->night()Z

    move-result v0

    if-eqz v0, :cond_0

    const v0, -0xa09483

    goto :goto_0

    :cond_0
    const v0, -0x74695a

    :goto_0
    return v0
.end method
