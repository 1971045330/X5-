.class public final Lio/github/ybshayu/ns/ui/Vec;
.super Ljava/lang/Object;
.source "Vec.java"


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 18
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 19
    return-void
.end method

.method public static bitmap(Ljava/lang/String;IIFZ)Landroid/graphics/Bitmap;
    .locals 4

    .line 23
    invoke-static {p0}, Lio/github/ybshayu/ns/ui/PathParser;->parse(Ljava/lang/String;)Landroid/graphics/Path;

    move-result-object p0

    .line 24
    sget-object v0, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {p1, p1, v0}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v0

    .line 25
    new-instance v1, Landroid/graphics/Canvas;

    invoke-direct {v1, v0}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    .line 26
    new-instance v2, Landroid/graphics/Paint;

    const/4 v3, 0x1

    invoke-direct {v2, v3}, Landroid/graphics/Paint;-><init>(I)V

    .line 27
    invoke-virtual {v2, p2}, Landroid/graphics/Paint;->setColor(I)V

    .line 28
    if-eqz p4, :cond_0

    .line 29
    sget-object p1, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v2, p1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    goto :goto_0

    .line 31
    :cond_0
    sget-object p2, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v2, p2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 32
    int-to-float p1, p1

    mul-float p3, p3, p1

    const/high16 p1, 0x41c00000    # 24.0f

    div-float/2addr p3, p1

    invoke-virtual {v2, p3}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 33
    sget-object p1, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    invoke-virtual {v2, p1}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    .line 34
    sget-object p1, Landroid/graphics/Paint$Join;->ROUND:Landroid/graphics/Paint$Join;

    invoke-virtual {v2, p1}, Landroid/graphics/Paint;->setStrokeJoin(Landroid/graphics/Paint$Join;)V

    .line 36
    :goto_0
    invoke-virtual {v1, p0, v2}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 37
    return-object v0
.end method

.method public static minim(Ljava/lang/String;III)Landroid/graphics/Bitmap;
    .locals 1

    .line 50
    invoke-static {}, Lio/github/ybshayu/ns/ui/minim/MinimSkin;->night()Z

    move-result v0

    if-eqz v0, :cond_0

    move p2, p3

    :cond_0
    invoke-static {p0, p1, p2}, Lio/github/ybshayu/ns/ui/Vec;->stroked(Ljava/lang/String;II)Landroid/graphics/Bitmap;

    move-result-object p0

    return-object p0
.end method

.method public static stroked(Ljava/lang/String;II)Landroid/graphics/Bitmap;
    .locals 2

    .line 42
    const v0, 0x3fd9999a    # 1.7f

    const/4 v1, 0x0

    invoke-static {p0, p1, p2, v0, v1}, Lio/github/ybshayu/ns/ui/Vec;->bitmap(Ljava/lang/String;IIFZ)Landroid/graphics/Bitmap;

    move-result-object p0

    return-object p0
.end method
