.class public Lio/github/ybshayu/ns/ui/minim/MinimMusicCard;
.super Lio/github/ybshayu/ns/ui/minim/RoundedCard;
.source "MinimMusicCard.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lio/github/ybshayu/ns/ui/minim/MinimMusicCard$Listener;
    }
.end annotation


# static fields
.field private static final LYRIC_PX:F = 34.0f


# instance fields
.field private final artist:Landroid/widget/TextView;

.field private final coverBox:Landroid/widget/FrameLayout;

.field private final cur:Landroid/widget/TextView;

.field private final dur:Landroid/widget/TextView;

.field private expanded:Z

.field private lastLyricText:Ljava/lang/String;

.field private lastPlaying:Z

.field private lastProgW:I

.field private lastSrc:I

.field private listener:Lio/github/ybshayu/ns/ui/minim/MinimMusicCard$Listener;

.field private final lyric:Landroid/widget/TextView;

.field private lyricBase:F

.field private final lyricScroll:Landroid/widget/ScrollView;

.field private final nextIco:Landroid/widget/FrameLayout;

.field private final playIco:Landroid/widget/ImageView;

.field private final prevIco:Landroid/widget/FrameLayout;

.field private final progFill:Landroid/view/View;

.field private sc:F

.field private final srcRow:Landroid/widget/LinearLayout;

.field private final srcTags:[Landroid/widget/TextView;

.field private final title:Landroid/widget/TextView;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 26

    .line 68
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-direct/range {p0 .. p1}, Lio/github/ybshayu/ns/ui/minim/RoundedCard;-><init>(Landroid/content/Context;)V

    .line 43
    const/4 v2, 0x3

    new-array v3, v2, [Landroid/widget/TextView;

    iput-object v3, v0, Lio/github/ybshayu/ns/ui/minim/MinimMusicCard;->srcTags:[Landroid/widget/TextView;

    .line 51
    const/high16 v3, 0x42080000    # 34.0f

    iput v3, v0, Lio/github/ybshayu/ns/ui/minim/MinimMusicCard;->lyricBase:F

    .line 56
    const/4 v4, -0x2

    iput v4, v0, Lio/github/ybshayu/ns/ui/minim/MinimMusicCard;->lastSrc:I

    .line 58
    const/4 v5, -0x1

    iput v5, v0, Lio/github/ybshayu/ns/ui/minim/MinimMusicCard;->lastProgW:I

    .line 65
    const/high16 v6, 0x3f800000    # 1.0f

    iput v6, v0, Lio/github/ybshayu/ns/ui/minim/MinimMusicCard;->sc:F

    .line 69
    new-instance v6, Landroid/graphics/drawable/GradientDrawable;

    sget-object v7, Landroid/graphics/drawable/GradientDrawable$Orientation;->TOP_BOTTOM:Landroid/graphics/drawable/GradientDrawable$Orientation;

    .line 71
    invoke-static {}, Lio/github/ybshayu/ns/ui/minim/MinimSkin;->night()Z

    move-result v8

    const/4 v9, 0x2

    if-eqz v8, :cond_0

    .line 72
    new-array v8, v9, [I

    fill-array-data v8, :array_0

    goto :goto_0

    .line 73
    :cond_0
    new-array v8, v9, [I

    fill-array-data v8, :array_1

    :goto_0
    invoke-direct {v6, v7, v8}, Landroid/graphics/drawable/GradientDrawable;-><init>(Landroid/graphics/drawable/GradientDrawable$Orientation;[I)V

    .line 69
    invoke-virtual {v0, v6}, Lio/github/ybshayu/ns/ui/minim/MinimMusicCard;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 74
    invoke-static/range {p0 .. p0}, Lio/github/ybshayu/ns/ui/minim/MinimSkin;->tintCardBg(Landroid/view/View;)V

    .line 76
    invoke-static/range {p1 .. p1}, Lio/github/ybshayu/ns/ui/Ui;->col(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v6

    .line 77
    const/16 v7, 0x12

    const/16 v8, 0x1a

    invoke-virtual {v6, v7, v8, v7, v7}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 78
    new-instance v7, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v7, v5, v5}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v6, v7}, Lio/github/ybshayu/ns/ui/minim/MinimMusicCard;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 81
    invoke-static/range {p1 .. p1}, Lio/github/ybshayu/ns/ui/Ui;->row(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v7

    .line 82
    const/16 v10, 0x10

    invoke-virtual {v7, v10}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 84
    invoke-static/range {p1 .. p1}, Lio/github/ybshayu/ns/ui/Ui;->frame(Landroid/content/Context;)Landroid/widget/FrameLayout;

    move-result-object v10

    iput-object v10, v0, Lio/github/ybshayu/ns/ui/minim/MinimMusicCard;->coverBox:Landroid/widget/FrameLayout;

    .line 85
    new-instance v10, Landroid/widget/ImageView;

    invoke-direct {v10, v1}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 87
    sget-object v11, Lio/github/ybshayu/ns/ui/IconPaths;->NOTE:Ljava/lang/String;

    const v12, -0x705937

    const v13, -0xa5876a

    const/16 v14, 0x58

    invoke-static {v11, v14, v12, v13}, Lio/github/ybshayu/ns/ui/Vec;->minim(Ljava/lang/String;III)Landroid/graphics/Bitmap;

    move-result-object v11

    invoke-virtual {v10, v11}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    .line 89
    sget-object v11, Landroid/widget/ImageView$ScaleType;->CENTER_INSIDE:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v10, v11}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    .line 90
    iget-object v11, v0, Lio/github/ybshayu/ns/ui/minim/MinimMusicCard;->coverBox:Landroid/widget/FrameLayout;

    invoke-static {}, Lio/github/ybshayu/ns/ui/minim/MinimSkin;->panelFill()I

    move-result v12

    invoke-static {}, Lio/github/ybshayu/ns/ui/minim/MinimSkin;->panelBrd()I

    move-result v13

    const/high16 v15, 0x41200000    # 10.0f

    invoke-static {v15, v12, v13}, Lio/github/ybshayu/ns/ui/Ui;->glass(FII)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v12

    invoke-virtual {v11, v12}, Landroid/widget/FrameLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 91
    iget-object v11, v0, Lio/github/ybshayu/ns/ui/minim/MinimMusicCard;->coverBox:Landroid/widget/FrameLayout;

    new-instance v12, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v12, v5, v5}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v11, v10, v12}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 92
    iget-object v10, v0, Lio/github/ybshayu/ns/ui/minim/MinimMusicCard;->coverBox:Landroid/widget/FrameLayout;

    invoke-static {v14, v14}, Lio/github/ybshayu/ns/ui/Ui;->lp(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v11

    invoke-virtual {v7, v10, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 94
    invoke-static/range {p1 .. p1}, Lio/github/ybshayu/ns/ui/Ui;->col(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v10

    .line 95
    const/high16 v11, 0x41980000    # 19.0f

    invoke-static {}, Lio/github/ybshayu/ns/ui/minim/MinimSkin;->tx()I

    move-result v12

    const-string v13, "\u672a\u5728\u64ad\u653e"

    const/4 v14, 0x1

    invoke-static {v1, v13, v11, v12, v14}, Lio/github/ybshayu/ns/ui/Ui;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v11

    iput-object v11, v0, Lio/github/ybshayu/ns/ui/minim/MinimMusicCard;->title:Landroid/widget/TextView;

    .line 96
    invoke-virtual {v11, v14}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 97
    iget-object v11, v0, Lio/github/ybshayu/ns/ui/minim/MinimMusicCard;->title:Landroid/widget/TextView;

    sget-object v12, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v11, v12}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 98
    iget-object v11, v0, Lio/github/ybshayu/ns/ui/minim/MinimMusicCard;->title:Landroid/widget/TextView;

    invoke-virtual {v10, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 99
    const/high16 v11, 0x41600000    # 14.0f

    invoke-static {}, Lio/github/ybshayu/ns/ui/minim/MinimSkin;->tx2()I

    move-result v12

    const-string v13, "\u2014"

    const/4 v8, 0x0

    invoke-static {v1, v13, v11, v12, v8}, Lio/github/ybshayu/ns/ui/Ui;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v11

    iput-object v11, v0, Lio/github/ybshayu/ns/ui/minim/MinimMusicCard;->artist:Landroid/widget/TextView;

    .line 100
    invoke-virtual {v11, v14}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 101
    iget-object v11, v0, Lio/github/ybshayu/ns/ui/minim/MinimMusicCard;->artist:Landroid/widget/TextView;

    sget-object v12, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v11, v12}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 102
    iget-object v11, v0, Lio/github/ybshayu/ns/ui/minim/MinimMusicCard;->artist:Landroid/widget/TextView;

    const/16 v16, -0x1

    const/16 v17, -0x2

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x4

    const/16 v21, 0x0

    const/16 v22, 0x0

    invoke-static/range {v16 .. v22}, Lio/github/ybshayu/ns/ui/Ui;->lpm(IIFIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v12

    invoke-virtual {v10, v11, v12}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 103
    invoke-static/range {p1 .. p1}, Lio/github/ybshayu/ns/ui/Ui;->row(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v11

    iput-object v11, v0, Lio/github/ybshayu/ns/ui/minim/MinimMusicCard;->srcRow:Landroid/widget/LinearLayout;

    .line 106
    new-array v11, v2, [Ljava/lang/String;

    const-string v12, "\u84dd\u7259"

    aput-object v12, v11, v8

    const-string v12, "USB"

    aput-object v12, v11, v14

    const-string v12, "FM"

    aput-object v12, v11, v9

    .line 107
    const/4 v12, 0x0

    :goto_1
    if-ge v12, v2, :cond_2

    .line 108
    aget-object v13, v11, v12

    invoke-static {}, Lio/github/ybshayu/ns/ui/minim/MinimSkin;->tx3()I

    move-result v2

    invoke-static {v1, v13, v15, v2, v8}, Lio/github/ybshayu/ns/ui/Ui;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v2

    .line 109
    const/high16 v13, 0x41000000    # 8.0f

    invoke-static {v8}, Lio/github/ybshayu/ns/ui/minim/MinimSkin;->chipFill(Z)I

    move-result v14

    invoke-static {v8}, Lio/github/ybshayu/ns/ui/minim/MinimSkin;->chipBrd(Z)I

    move-result v3

    invoke-static {v13, v14, v3}, Lio/github/ybshayu/ns/ui/Ui;->glass(FII)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 110
    const/16 v3, 0x9

    invoke-virtual {v2, v3, v9, v3, v9}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 111
    iget-object v3, v0, Lio/github/ybshayu/ns/ui/minim/MinimMusicCard;->srcTags:[Landroid/widget/TextView;

    aput-object v2, v3, v12

    .line 112
    iget-object v3, v0, Lio/github/ybshayu/ns/ui/minim/MinimMusicCard;->srcRow:Landroid/widget/LinearLayout;

    const/16 v19, -0x2

    const/16 v20, -0x2

    const/16 v21, 0x0

    if-nez v12, :cond_1

    const/16 v22, 0x0

    goto :goto_2

    :cond_1
    const/4 v13, 0x6

    const/16 v22, 0x6

    :goto_2
    const/16 v23, 0x0

    const/16 v24, 0x0

    const/16 v25, 0x0

    invoke-static/range {v19 .. v25}, Lio/github/ybshayu/ns/ui/Ui;->lpm(IIFIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v13

    invoke-virtual {v3, v2, v13}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 107
    add-int/lit8 v12, v12, 0x1

    const/4 v2, 0x3

    const/high16 v3, 0x42080000    # 34.0f

    const/4 v14, 0x1

    goto :goto_1

    .line 114
    :cond_2
    iget-object v2, v0, Lio/github/ybshayu/ns/ui/minim/MinimMusicCard;->srcRow:Landroid/widget/LinearLayout;

    const/16 v19, -0x2

    const/16 v20, -0x2

    const/16 v21, 0x0

    const/16 v22, 0x0

    const/16 v23, 0x8

    const/16 v24, 0x0

    const/16 v25, 0x0

    invoke-static/range {v19 .. v25}, Lio/github/ybshayu/ns/ui/Ui;->lpm(IIFIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v3

    invoke-virtual {v10, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 115
    const/16 v19, 0x0

    const/high16 v21, 0x3f800000    # 1.0f

    const/16 v22, 0xc

    const/16 v23, 0x0

    invoke-static/range {v19 .. v25}, Lio/github/ybshayu/ns/ui/Ui;->lpm(IIFIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v2

    invoke-virtual {v7, v10, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 116
    invoke-static {v5, v4}, Lio/github/ybshayu/ns/ui/Ui;->lp(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v2

    invoke-virtual {v6, v7, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 119
    invoke-static/range {p1 .. p1}, Lio/github/ybshayu/ns/ui/Ui;->frame(Landroid/content/Context;)Landroid/widget/FrameLayout;

    move-result-object v2

    .line 120
    invoke-static {v8}, Lio/github/ybshayu/ns/ui/minim/MinimSkin;->chipFill(Z)I

    move-result v3

    const/high16 v7, 0x40400000    # 3.0f

    invoke-static {v7, v3, v8}, Lio/github/ybshayu/ns/ui/Ui;->glass(FII)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/widget/FrameLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 121
    new-instance v3, Landroid/view/View;

    invoke-direct {v3, v1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    iput-object v3, v0, Lio/github/ybshayu/ns/ui/minim/MinimMusicCard;->progFill:Landroid/view/View;

    .line 122
    invoke-static {}, Lio/github/ybshayu/ns/ui/minim/MinimSkin;->acc()I

    move-result v9

    invoke-static {v7, v9, v8}, Lio/github/ybshayu/ns/ui/Ui;->glass(FII)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v7

    invoke-virtual {v3, v7}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 123
    iget-object v3, v0, Lio/github/ybshayu/ns/ui/minim/MinimMusicCard;->progFill:Landroid/view/View;

    const/16 v20, 0x5

    const/16 v21, 0x3

    const/16 v22, 0x0

    invoke-static/range {v19 .. v25}, Lio/github/ybshayu/ns/ui/Ui;->flpm(IIIIIII)Landroid/widget/FrameLayout$LayoutParams;

    move-result-object v7

    invoke-virtual {v2, v3, v7}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 124
    const/16 v19, -0x1

    const/16 v21, 0x0

    const/16 v23, 0xe

    const/16 v25, 0x4

    invoke-static/range {v19 .. v25}, Lio/github/ybshayu/ns/ui/Ui;->lpm(IIFIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v3

    invoke-virtual {v6, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 126
    invoke-static/range {p1 .. p1}, Lio/github/ybshayu/ns/ui/Ui;->row(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v2

    .line 127
    invoke-static {}, Lio/github/ybshayu/ns/ui/minim/MinimSkin;->tx3()I

    move-result v3

    const-string v7, "0:00"

    invoke-static {v1, v7, v15, v3, v8}, Lio/github/ybshayu/ns/ui/Ui;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v3

    iput-object v3, v0, Lio/github/ybshayu/ns/ui/minim/MinimMusicCard;->cur:Landroid/widget/TextView;

    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 128
    invoke-static/range {p1 .. p1}, Lio/github/ybshayu/ns/ui/Ui;->spacer(Landroid/content/Context;)Landroid/view/View;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 129
    invoke-static {}, Lio/github/ybshayu/ns/ui/minim/MinimSkin;->tx3()I

    move-result v3

    invoke-static {v1, v7, v15, v3, v8}, Lio/github/ybshayu/ns/ui/Ui;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v3

    iput-object v3, v0, Lio/github/ybshayu/ns/ui/minim/MinimMusicCard;->dur:Landroid/widget/TextView;

    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 130
    invoke-static {v5, v4}, Lio/github/ybshayu/ns/ui/Ui;->lp(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v3

    invoke-virtual {v6, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 133
    invoke-static {}, Lio/github/ybshayu/ns/ui/minim/MinimSkin;->lyric()I

    move-result v2

    const-string v3, ""

    const/high16 v7, 0x42080000    # 34.0f

    invoke-static {v1, v3, v7, v2, v8}, Lio/github/ybshayu/ns/ui/Ui;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v2

    iput-object v2, v0, Lio/github/ybshayu/ns/ui/minim/MinimMusicCard;->lyric:Landroid/widget/TextView;

    .line 134
    const/16 v3, 0x11

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setGravity(I)V

    .line 135
    iget-object v2, v0, Lio/github/ybshayu/ns/ui/minim/MinimMusicCard;->lyric:Landroid/widget/TextView;

    const/4 v7, 0x0

    const/high16 v9, 0x3fa00000    # 1.25f

    invoke-virtual {v2, v7, v9}, Landroid/widget/TextView;->setLineSpacing(FF)V

    .line 136
    iget-object v2, v0, Lio/github/ybshayu/ns/ui/minim/MinimMusicCard;->lyric:Landroid/widget/TextView;

    const/4 v7, 0x4

    invoke-virtual {v2, v8, v7, v8, v7}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 137
    new-instance v2, Landroid/widget/ScrollView;

    invoke-direct {v2, v1}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    iput-object v2, v0, Lio/github/ybshayu/ns/ui/minim/MinimMusicCard;->lyricScroll:Landroid/widget/ScrollView;

    .line 138
    invoke-virtual {v2, v8}, Landroid/widget/ScrollView;->setVerticalScrollBarEnabled(Z)V

    .line 139
    iget-object v2, v0, Lio/github/ybshayu/ns/ui/minim/MinimMusicCard;->lyricScroll:Landroid/widget/ScrollView;

    const/4 v7, 0x1

    invoke-virtual {v2, v7}, Landroid/widget/ScrollView;->setFillViewport(Z)V

    .line 140
    iget-object v2, v0, Lio/github/ybshayu/ns/ui/minim/MinimMusicCard;->lyricScroll:Landroid/widget/ScrollView;

    iget-object v7, v0, Lio/github/ybshayu/ns/ui/minim/MinimMusicCard;->lyric:Landroid/widget/TextView;

    new-instance v9, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v9, v5, v4}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v7, v9}, Landroid/widget/ScrollView;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 142
    iget-object v2, v0, Lio/github/ybshayu/ns/ui/minim/MinimMusicCard;->lyricScroll:Landroid/widget/ScrollView;

    const/4 v9, -0x1

    const/4 v10, 0x0

    const/high16 v11, 0x3f800000    # 1.0f

    const/4 v12, 0x0

    const/16 v13, 0xc

    const/4 v14, 0x0

    const/16 v15, 0x8

    invoke-static/range {v9 .. v15}, Lio/github/ybshayu/ns/ui/Ui;->lpm(IIFIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v4

    invoke-virtual {v6, v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 145
    invoke-static/range {p1 .. p1}, Lio/github/ybshayu/ns/ui/Ui;->row(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v2

    .line 146
    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 147
    const-string v4, "M6 5.5v13M18 5.5v13L9.5 12Z"

    invoke-direct {v0, v1, v4, v8}, Lio/github/ybshayu/ns/ui/minim/MinimMusicCard;->ctlBtn(Landroid/content/Context;Ljava/lang/String;I)Landroid/widget/FrameLayout;

    move-result-object v4

    iput-object v4, v0, Lio/github/ybshayu/ns/ui/minim/MinimMusicCard;->prevIco:Landroid/widget/FrameLayout;

    .line 148
    const/16 v7, 0x2c

    invoke-static {v7, v7}, Lio/github/ybshayu/ns/ui/Ui;->lp(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v8

    invoke-virtual {v2, v4, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 149
    invoke-static/range {p1 .. p1}, Lio/github/ybshayu/ns/ui/Ui;->frame(Landroid/content/Context;)Landroid/widget/FrameLayout;

    move-result-object v4

    .line 150
    new-instance v8, Landroid/widget/ImageView;

    invoke-direct {v8, v1}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    iput-object v8, v0, Lio/github/ybshayu/ns/ui/minim/MinimMusicCard;->playIco:Landroid/widget/ImageView;

    .line 151
    const v9, -0xcdcdce

    const-string v10, "M8 5.5v13l11-6.5Z"

    const/16 v11, 0x1a

    invoke-static {v10, v11, v9, v5}, Lio/github/ybshayu/ns/ui/Vec;->minim(Ljava/lang/String;III)Landroid/graphics/Bitmap;

    move-result-object v5

    invoke-virtual {v8, v5}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    .line 153
    iget-object v5, v0, Lio/github/ybshayu/ns/ui/minim/MinimMusicCard;->playIco:Landroid/widget/ImageView;

    sget-object v8, Landroid/widget/ImageView$ScaleType;->FIT_CENTER:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v5, v8}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    .line 154
    iget-object v5, v0, Lio/github/ybshayu/ns/ui/minim/MinimMusicCard;->playIco:Landroid/widget/ImageView;

    invoke-static {v11, v11, v3}, Lio/github/ybshayu/ns/ui/Ui;->flGravity(III)Landroid/widget/FrameLayout$LayoutParams;

    move-result-object v3

    invoke-virtual {v4, v5, v3}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 155
    new-instance v3, Lio/github/ybshayu/ns/ui/minim/MinimMusicCard$1;

    invoke-direct {v3, v0}, Lio/github/ybshayu/ns/ui/minim/MinimMusicCard$1;-><init>(Lio/github/ybshayu/ns/ui/minim/MinimMusicCard;)V

    invoke-virtual {v4, v3}, Landroid/widget/FrameLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 160
    const/16 v8, 0x36

    const/16 v9, 0x36

    const/4 v10, 0x0

    const/16 v11, 0x12

    const/16 v13, 0x12

    invoke-static/range {v8 .. v14}, Lio/github/ybshayu/ns/ui/Ui;->lpm(IIFIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v3

    invoke-virtual {v2, v4, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 161
    const-string v3, "M18 5.5v13M6 5.5v13l8.5-6.5Z"

    const/4 v4, 0x1

    invoke-direct {v0, v1, v3, v4}, Lio/github/ybshayu/ns/ui/minim/MinimMusicCard;->ctlBtn(Landroid/content/Context;Ljava/lang/String;I)Landroid/widget/FrameLayout;

    move-result-object v1

    iput-object v1, v0, Lio/github/ybshayu/ns/ui/minim/MinimMusicCard;->nextIco:Landroid/widget/FrameLayout;

    .line 162
    invoke-static {v7, v7}, Lio/github/ybshayu/ns/ui/Ui;->lp(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v3

    invoke-virtual {v2, v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 163
    const/4 v7, -0x1

    const/4 v8, -0x2

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v13, 0x4

    invoke-static/range {v7 .. v13}, Lio/github/ybshayu/ns/ui/Ui;->lpm(IIFIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v1

    invoke-virtual {v6, v2, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 164
    return-void

    :array_0
    .array-data 4
        -0xe1d7c4
        -0xdbd1be
    .end array-data

    :array_1
    .array-data 4
        -0x1
        -0x40506
    .end array-data
.end method

.method static synthetic access$000(Lio/github/ybshayu/ns/ui/minim/MinimMusicCard;)Lio/github/ybshayu/ns/ui/minim/MinimMusicCard$Listener;
    .locals 0

    .line 31
    iget-object p0, p0, Lio/github/ybshayu/ns/ui/minim/MinimMusicCard;->listener:Lio/github/ybshayu/ns/ui/minim/MinimMusicCard$Listener;

    return-object p0
.end method

.method static synthetic access$100(Lio/github/ybshayu/ns/ui/minim/MinimMusicCard;)Landroid/widget/ScrollView;
    .locals 0

    .line 31
    iget-object p0, p0, Lio/github/ybshayu/ns/ui/minim/MinimMusicCard;->lyricScroll:Landroid/widget/ScrollView;

    return-object p0
.end method

.method static synthetic access$200(Lio/github/ybshayu/ns/ui/minim/MinimMusicCard;)Landroid/widget/TextView;
    .locals 0

    .line 31
    iget-object p0, p0, Lio/github/ybshayu/ns/ui/minim/MinimMusicCard;->lyric:Landroid/widget/TextView;

    return-object p0
.end method

.method static synthetic access$300(Lio/github/ybshayu/ns/ui/minim/MinimMusicCard;)F
    .locals 0

    .line 31
    iget p0, p0, Lio/github/ybshayu/ns/ui/minim/MinimMusicCard;->lyricBase:F

    return p0
.end method

.method private ctlBtn(Landroid/content/Context;Ljava/lang/String;I)Landroid/widget/FrameLayout;
    .locals 4

    .line 168
    invoke-static {p1}, Lio/github/ybshayu/ns/ui/Ui;->frame(Landroid/content/Context;)Landroid/widget/FrameLayout;

    move-result-object v0

    .line 169
    const/4 v1, 0x0

    invoke-static {v1}, Lio/github/ybshayu/ns/ui/minim/MinimSkin;->chipFill(Z)I

    move-result v2

    invoke-static {v1}, Lio/github/ybshayu/ns/ui/minim/MinimSkin;->chipBrd(Z)I

    move-result v1

    invoke-static {v2, v1}, Lio/github/ybshayu/ns/ui/Ui;->oval(II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 170
    new-instance v1, Landroid/widget/ImageView;

    invoke-direct {v1, p1}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 171
    const/16 p1, 0x16

    const v2, -0xcdcdce

    const/4 v3, -0x1

    invoke-static {p2, p1, v2, v3}, Lio/github/ybshayu/ns/ui/Vec;->minim(Ljava/lang/String;III)Landroid/graphics/Bitmap;

    move-result-object p2

    invoke-virtual {v1, p2}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    .line 172
    sget-object p2, Landroid/widget/ImageView$ScaleType;->FIT_CENTER:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v1, p2}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    .line 173
    const/16 p2, 0x11

    invoke-static {p1, p1, p2}, Lio/github/ybshayu/ns/ui/Ui;->flGravity(III)Landroid/widget/FrameLayout$LayoutParams;

    move-result-object p1

    invoke-virtual {v0, v1, p1}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 174
    new-instance p1, Lio/github/ybshayu/ns/ui/minim/MinimMusicCard$2;

    invoke-direct {p1, p0, p3}, Lio/github/ybshayu/ns/ui/minim/MinimMusicCard$2;-><init>(Lio/github/ybshayu/ns/ui/minim/MinimMusicCard;I)V

    invoke-virtual {v0, p1}, Landroid/widget/FrameLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 181
    return-object v0
.end method

.method private fitLyric()V
    .locals 2

    .line 284
    iget-object v0, p0, Lio/github/ybshayu/ns/ui/minim/MinimMusicCard;->lyric:Landroid/widget/TextView;

    if-eqz v0, :cond_1

    iget-object v1, p0, Lio/github/ybshayu/ns/ui/minim/MinimMusicCard;->lyricScroll:Landroid/widget/ScrollView;

    if-nez v1, :cond_0

    goto :goto_0

    .line 285
    :cond_0
    new-instance v1, Lio/github/ybshayu/ns/ui/minim/MinimMusicCard$3;

    invoke-direct {v1, p0}, Lio/github/ybshayu/ns/ui/minim/MinimMusicCard$3;-><init>(Lio/github/ybshayu/ns/ui/minim/MinimMusicCard;)V

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->post(Ljava/lang/Runnable;)Z

    .line 306
    return-void

    .line 284
    :cond_1
    :goto_0
    return-void
.end method

.method private static fmt(I)Ljava/lang/String;
    .locals 2

    .line 276
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    div-int/lit8 v1, p0, 0x3c

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ":"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    rem-int/lit8 p0, p0, 0x3c

    const/16 v1, 0xa

    if-ge p0, v1, :cond_0

    const-string v1, "0"

    goto :goto_0

    :cond_0
    const-string v1, ""

    :goto_0
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method protected onSizeChanged(IIII)V
    .locals 0

    .line 310
    invoke-super {p0, p1, p2, p3, p4}, Lio/github/ybshayu/ns/ui/minim/RoundedCard;->onSizeChanged(IIII)V

    .line 311
    invoke-direct {p0}, Lio/github/ybshayu/ns/ui/minim/MinimMusicCard;->fitLyric()V

    .line 312
    return-void
.end method

.method public setExpanded(Z)V
    .locals 3

    .line 189
    iget-boolean v0, p0, Lio/github/ybshayu/ns/ui/minim/MinimMusicCard;->expanded:Z

    if-ne v0, p1, :cond_0

    return-void

    .line 190
    :cond_0
    iput-boolean p1, p0, Lio/github/ybshayu/ns/ui/minim/MinimMusicCard;->expanded:Z

    .line 191
    if-eqz p1, :cond_1

    const p1, 0x3f9c28f6    # 1.22f

    goto :goto_0

    :cond_1
    const/high16 p1, 0x3f800000    # 1.0f

    :goto_0
    iput p1, p0, Lio/github/ybshayu/ns/ui/minim/MinimMusicCard;->sc:F

    .line 192
    iget-object v0, p0, Lio/github/ybshayu/ns/ui/minim/MinimMusicCard;->coverBox:Landroid/widget/FrameLayout;

    const/high16 v1, 0x42b00000    # 88.0f

    mul-float v2, p1, v1

    float-to-int v2, v2

    mul-float p1, p1, v1

    float-to-int p1, p1

    invoke-static {v2, p1}, Lio/github/ybshayu/ns/ui/Ui;->lp(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/FrameLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 193
    iget-object p1, p0, Lio/github/ybshayu/ns/ui/minim/MinimMusicCard;->title:Landroid/widget/TextView;

    const/high16 v0, 0x41980000    # 19.0f

    iget v1, p0, Lio/github/ybshayu/ns/ui/minim/MinimMusicCard;->sc:F

    mul-float v1, v1, v0

    const/4 v0, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 194
    iget-object p1, p0, Lio/github/ybshayu/ns/ui/minim/MinimMusicCard;->artist:Landroid/widget/TextView;

    const/high16 v1, 0x41600000    # 14.0f

    iget v2, p0, Lio/github/ybshayu/ns/ui/minim/MinimMusicCard;->sc:F

    mul-float v2, v2, v1

    invoke-virtual {p1, v0, v2}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 195
    const/high16 p1, 0x42080000    # 34.0f

    iget v1, p0, Lio/github/ybshayu/ns/ui/minim/MinimMusicCard;->sc:F

    mul-float v1, v1, p1

    iput v1, p0, Lio/github/ybshayu/ns/ui/minim/MinimMusicCard;->lyricBase:F

    .line 196
    iget-object p1, p0, Lio/github/ybshayu/ns/ui/minim/MinimMusicCard;->lyric:Landroid/widget/TextView;

    invoke-virtual {p1, v0, v1}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 197
    invoke-direct {p0}, Lio/github/ybshayu/ns/ui/minim/MinimMusicCard;->fitLyric()V

    .line 198
    invoke-virtual {p0}, Lio/github/ybshayu/ns/ui/minim/MinimMusicCard;->requestLayout()V

    .line 199
    return-void
.end method

.method public setListener(Lio/github/ybshayu/ns/ui/minim/MinimMusicCard$Listener;)V
    .locals 0

    .line 185
    iput-object p1, p0, Lio/github/ybshayu/ns/ui/minim/MinimMusicCard;->listener:Lio/github/ybshayu/ns/ui/minim/MinimMusicCard$Listener;

    .line 186
    return-void
.end method

.method public update(Lio/github/ybshayu/ns/data/DataHub;)V
    .locals 12

    .line 203
    iget-object v0, p1, Lio/github/ybshayu/ns/data/DataHub;->now:Lio/github/ybshayu/ns/data/DataHub$Music;

    .line 204
    invoke-virtual {p1}, Lio/github/ybshayu/ns/data/DataHub;->currentSource()I

    move-result v1

    .line 205
    invoke-virtual {p1}, Lio/github/ybshayu/ns/data/DataHub;->isBtMusicConnected()Z

    move-result p1

    .line 206
    invoke-virtual {v0}, Lio/github/ybshayu/ns/data/DataHub$Music;->hasData()Z

    move-result v2

    const/4 v3, 0x4

    const/4 v4, 0x0

    const/4 v5, 0x1

    if-nez v2, :cond_1

    if-ne v1, v3, :cond_0

    if-eqz p1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v2, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 v2, 0x1

    .line 209
    :goto_1
    iget v6, p0, Lio/github/ybshayu/ns/ui/minim/MinimMusicCard;->lastSrc:I

    const/4 v7, 0x2

    if-eq v1, v6, :cond_a

    .line 210
    iput v1, p0, Lio/github/ybshayu/ns/ui/minim/MinimMusicCard;->lastSrc:I

    .line 211
    const/4 v6, 0x0

    :goto_2
    iget-object v8, p0, Lio/github/ybshayu/ns/ui/minim/MinimMusicCard;->srcTags:[Landroid/widget/TextView;

    array-length v9, v8

    if-ge v6, v9, :cond_a

    .line 212
    aget-object v8, v8, v6

    if-nez v8, :cond_2

    goto :goto_7

    .line 213
    :cond_2
    if-nez v6, :cond_3

    if-eq v1, v3, :cond_5

    :cond_3
    if-ne v6, v5, :cond_4

    if-eq v1, v7, :cond_5

    :cond_4
    if-ne v6, v7, :cond_6

    if-ne v1, v5, :cond_6

    :cond_5
    const/4 v8, 0x1

    goto :goto_3

    :cond_6
    const/4 v8, 0x0

    .line 214
    :goto_3
    iget-object v9, p0, Lio/github/ybshayu/ns/ui/minim/MinimMusicCard;->srcTags:[Landroid/widget/TextView;

    aget-object v9, v9, v6

    if-eqz v8, :cond_7

    invoke-static {}, Lio/github/ybshayu/ns/ui/minim/MinimSkin;->acc()I

    move-result v10

    goto :goto_4

    :cond_7
    invoke-static {}, Lio/github/ybshayu/ns/ui/minim/MinimSkin;->tx3()I

    move-result v10

    :goto_4
    invoke-virtual {v9, v10}, Landroid/widget/TextView;->setTextColor(I)V

    .line 215
    iget-object v9, p0, Lio/github/ybshayu/ns/ui/minim/MinimMusicCard;->srcTags:[Landroid/widget/TextView;

    aget-object v9, v9, v6

    const/high16 v10, 0x41000000    # 8.0f

    if-eqz v8, :cond_8

    invoke-static {}, Lio/github/ybshayu/ns/ui/minim/MinimSkin;->accBg()I

    move-result v11

    goto :goto_5

    :cond_8
    invoke-static {v4}, Lio/github/ybshayu/ns/ui/minim/MinimSkin;->chipFill(Z)I

    move-result v11

    .line 216
    :goto_5
    if-eqz v8, :cond_9

    invoke-static {}, Lio/github/ybshayu/ns/ui/minim/MinimSkin;->acc()I

    move-result v8

    goto :goto_6

    :cond_9
    invoke-static {v4}, Lio/github/ybshayu/ns/ui/minim/MinimSkin;->chipBrd(Z)I

    move-result v8

    .line 215
    :goto_6
    invoke-static {v10, v11, v8}, Lio/github/ybshayu/ns/ui/Ui;->glass(FII)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v8

    invoke-virtual {v9, v8}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 211
    :goto_7
    add-int/lit8 v6, v6, 0x1

    goto :goto_2

    .line 220
    :cond_a
    invoke-virtual {v0}, Lio/github/ybshayu/ns/data/DataHub$Music;->hasData()Z

    move-result v6

    if-eqz v6, :cond_f

    .line 221
    iget-object p1, p0, Lio/github/ybshayu/ns/ui/minim/MinimMusicCard;->title:Landroid/widget/TextView;

    iget-object v3, v0, Lio/github/ybshayu/ns/data/DataHub$Music;->title:Ljava/lang/String;

    invoke-static {p1, v3}, Lio/github/ybshayu/ns/ui/Ui;->setText(Landroid/widget/TextView;Ljava/lang/CharSequence;)V

    .line 222
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    .line 223
    iget-object v3, v0, Lio/github/ybshayu/ns/data/DataHub$Music;->artist:Ljava/lang/String;

    if-eqz v3, :cond_b

    iget-object v3, v0, Lio/github/ybshayu/ns/data/DataHub$Music;->artist:Ljava/lang/String;

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v3

    if-lez v3, :cond_b

    iget-object v3, v0, Lio/github/ybshayu/ns/data/DataHub$Music;->artist:Ljava/lang/String;

    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 224
    :cond_b
    iget-object v3, v0, Lio/github/ybshayu/ns/data/DataHub$Music;->album:Ljava/lang/String;

    if-eqz v3, :cond_d

    iget-object v3, v0, Lio/github/ybshayu/ns/data/DataHub$Music;->album:Ljava/lang/String;

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v3

    if-lez v3, :cond_d

    .line 225
    invoke-virtual {p1}, Ljava/lang/StringBuilder;->length()I

    move-result v3

    if-lez v3, :cond_c

    const-string v3, " \u00b7 "

    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 226
    :cond_c
    iget-object v3, v0, Lio/github/ybshayu/ns/data/DataHub$Music;->album:Ljava/lang/String;

    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 228
    :cond_d
    iget-object v3, p0, Lio/github/ybshayu/ns/ui/minim/MinimMusicCard;->artist:Landroid/widget/TextView;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->length()I

    move-result v6

    if-lez v6, :cond_e

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    goto :goto_8

    :cond_e
    const-string p1, "\u672a\u77e5\u6b4c\u624b"

    :goto_8
    invoke-static {v3, p1}, Lio/github/ybshayu/ns/ui/Ui;->setText(Landroid/widget/TextView;Ljava/lang/CharSequence;)V

    .line 229
    goto :goto_a

    :cond_f
    if-ne v1, v3, :cond_10

    if-eqz p1, :cond_10

    .line 230
    iget-object p1, p0, Lio/github/ybshayu/ns/ui/minim/MinimMusicCard;->title:Landroid/widget/TextView;

    const-string v3, "\u84dd\u7259\u5df2\u8fde\u63a5"

    invoke-static {p1, v3}, Lio/github/ybshayu/ns/ui/Ui;->setText(Landroid/widget/TextView;Ljava/lang/CharSequence;)V

    .line 231
    iget-object p1, p0, Lio/github/ybshayu/ns/ui/minim/MinimMusicCard;->artist:Landroid/widget/TextView;

    const-string v3, "\u7b49\u5f85\u66f2\u76ee\u4fe1\u606f\u2026"

    invoke-static {p1, v3}, Lio/github/ybshayu/ns/ui/Ui;->setText(Landroid/widget/TextView;Ljava/lang/CharSequence;)V

    goto :goto_a

    .line 233
    :cond_10
    iget-object p1, p0, Lio/github/ybshayu/ns/ui/minim/MinimMusicCard;->title:Landroid/widget/TextView;

    const-string v3, "\u672a\u5728\u64ad\u653e"

    invoke-static {p1, v3}, Lio/github/ybshayu/ns/ui/Ui;->setText(Landroid/widget/TextView;Ljava/lang/CharSequence;)V

    .line 234
    iget-object p1, p0, Lio/github/ybshayu/ns/ui/minim/MinimMusicCard;->artist:Landroid/widget/TextView;

    if-ne v1, v5, :cond_11

    const-string v3, "\u6536\u97f3\u673a"

    goto :goto_9

    :cond_11
    if-ne v1, v7, :cond_12

    const-string v3, "USB \u97f3\u4e50"

    goto :goto_9

    :cond_12
    const-string v3, "\u624b\u673a\u8fde\u63a5\u84dd\u7259\u540e\u53ef\u63a7\u5236\u64ad\u653e"

    :goto_9
    invoke-static {p1, v3}, Lio/github/ybshayu/ns/ui/Ui;->setText(Landroid/widget/TextView;Ljava/lang/CharSequence;)V

    .line 237
    :goto_a
    iget-wide v8, v0, Lio/github/ybshayu/ns/data/DataHub$Music;->durationMs:J

    const-wide/16 v10, 0x3e8

    div-long/2addr v8, v10

    long-to-int p1, v8

    .line 238
    invoke-virtual {v0}, Lio/github/ybshayu/ns/data/DataHub$Music;->progressSec()I

    move-result v3

    .line 239
    iget-object v6, p0, Lio/github/ybshayu/ns/ui/minim/MinimMusicCard;->cur:Landroid/widget/TextView;

    invoke-static {v3}, Lio/github/ybshayu/ns/ui/minim/MinimMusicCard;->fmt(I)Ljava/lang/String;

    move-result-object v8

    invoke-static {v6, v8}, Lio/github/ybshayu/ns/ui/Ui;->setText(Landroid/widget/TextView;Ljava/lang/CharSequence;)V

    .line 240
    iget-object v6, p0, Lio/github/ybshayu/ns/ui/minim/MinimMusicCard;->dur:Landroid/widget/TextView;

    invoke-static {p1}, Lio/github/ybshayu/ns/ui/minim/MinimMusicCard;->fmt(I)Ljava/lang/String;

    move-result-object v8

    invoke-static {v6, v8}, Lio/github/ybshayu/ns/ui/Ui;->setText(Landroid/widget/TextView;Ljava/lang/CharSequence;)V

    .line 241
    invoke-virtual {p0}, Lio/github/ybshayu/ns/ui/minim/MinimMusicCard;->getWidth()I

    move-result v6

    add-int/lit8 v6, v6, -0x24

    .line 242
    if-lez v6, :cond_14

    .line 243
    if-lez p1, :cond_13

    int-to-float v6, v6

    const/high16 v8, 0x3f800000    # 1.0f

    int-to-float v3, v3

    int-to-float p1, p1

    div-float/2addr v3, p1

    invoke-static {v8, v3}, Ljava/lang/Math;->min(FF)F

    move-result p1

    mul-float v6, v6, p1

    float-to-int p1, v6

    goto :goto_b

    :cond_13
    const/4 p1, 0x0

    .line 244
    :goto_b
    iget v3, p0, Lio/github/ybshayu/ns/ui/minim/MinimMusicCard;->lastProgW:I

    if-eq p1, v3, :cond_14

    .line 245
    iput p1, p0, Lio/github/ybshayu/ns/ui/minim/MinimMusicCard;->lastProgW:I

    .line 246
    iget-object v3, p0, Lio/github/ybshayu/ns/ui/minim/MinimMusicCard;->progFill:Landroid/view/View;

    invoke-virtual {v3}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v3

    .line 247
    invoke-static {v4, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    iput p1, v3, Landroid/view/ViewGroup$LayoutParams;->width:I

    .line 248
    iget-object p1, p0, Lio/github/ybshayu/ns/ui/minim/MinimMusicCard;->progFill:Landroid/view/View;

    invoke-virtual {p1, v3}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 254
    :cond_14
    iget-object p1, v0, Lio/github/ybshayu/ns/data/DataHub$Music;->lyricLine:Ljava/lang/String;

    if-nez p1, :cond_15

    const-string p1, ""

    goto :goto_c

    :cond_15
    iget-object p1, v0, Lio/github/ybshayu/ns/data/DataHub$Music;->lyricLine:Ljava/lang/String;

    .line 256
    :goto_c
    if-nez v2, :cond_18

    if-ne v1, v5, :cond_16

    const-string p1, "\u6536\u97f3\u673a \u00b7 \u672a\u5728\u64ad\u653e"

    goto :goto_d

    .line 257
    :cond_16
    if-ne v1, v7, :cond_17

    const-string p1, "USB \u00b7 \u672a\u5728\u64ad\u653e"

    goto :goto_d

    :cond_17
    const-string p1, "\u84dd\u7259\u97f3\u4e50 \u00b7 \u672a\u8fde\u63a5"

    :goto_d
    goto :goto_e

    .line 258
    :cond_18
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v1

    if-lez v1, :cond_1a

    iget-boolean v1, v0, Lio/github/ybshayu/ns/data/DataHub$Music;->playing:Z

    if-eqz v1, :cond_19

    goto :goto_e

    :cond_19
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u5df2\u6682\u505c \u00b7 "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    goto :goto_e

    .line 259
    :cond_1a
    iget-boolean p1, v0, Lio/github/ybshayu/ns/data/DataHub$Music;->playing:Z

    if-eqz p1, :cond_1b

    const-string p1, "\u6b63\u5728\u64ad\u653e"

    goto :goto_e

    :cond_1b
    const-string p1, "\u5df2\u6682\u505c"

    .line 260
    :goto_e
    iget-object v1, p0, Lio/github/ybshayu/ns/ui/minim/MinimMusicCard;->lastLyricText:Ljava/lang/String;

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1c

    .line 261
    iput-object p1, p0, Lio/github/ybshayu/ns/ui/minim/MinimMusicCard;->lastLyricText:Ljava/lang/String;

    .line 262
    iget-object v1, p0, Lio/github/ybshayu/ns/ui/minim/MinimMusicCard;->lyric:Landroid/widget/TextView;

    invoke-virtual {v1, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 263
    invoke-direct {p0}, Lio/github/ybshayu/ns/ui/minim/MinimMusicCard;->fitLyric()V

    .line 266
    :cond_1c
    iget-boolean p1, v0, Lio/github/ybshayu/ns/data/DataHub$Music;->playing:Z

    iget-boolean v1, p0, Lio/github/ybshayu/ns/ui/minim/MinimMusicCard;->lastPlaying:Z

    if-eq p1, v1, :cond_1e

    .line 267
    iget-boolean p1, v0, Lio/github/ybshayu/ns/data/DataHub$Music;->playing:Z

    iput-boolean p1, p0, Lio/github/ybshayu/ns/ui/minim/MinimMusicCard;->lastPlaying:Z

    .line 268
    iget-object p1, p0, Lio/github/ybshayu/ns/ui/minim/MinimMusicCard;->playIco:Landroid/widget/ImageView;

    .line 269
    iget-boolean v0, v0, Lio/github/ybshayu/ns/data/DataHub$Music;->playing:Z

    if-eqz v0, :cond_1d

    const-string v0, "M9 5.5v13M15 5.5v13"

    goto :goto_f

    .line 270
    :cond_1d
    const-string v0, "M8 5.5v13l11-6.5Z"

    :goto_f
    const/16 v1, 0x1a

    const v2, -0xcdcdce

    const/4 v3, -0x1

    .line 268
    invoke-static {v0, v1, v2, v3}, Lio/github/ybshayu/ns/ui/Vec;->minim(Ljava/lang/String;III)Landroid/graphics/Bitmap;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    .line 273
    :cond_1e
    return-void
.end method
