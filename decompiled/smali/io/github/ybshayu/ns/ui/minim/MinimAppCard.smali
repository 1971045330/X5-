.class public Lio/github/ybshayu/ns/ui/minim/MinimAppCard;
.super Lio/github/ybshayu/ns/ui/minim/RoundedCard;
.source "MinimAppCard.java"

# interfaces
.implements Lio/github/ybshayu/ns/data/AppRepo$Listener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lio/github/ybshayu/ns/ui/minim/MinimAppCard$Listener;,
        Lio/github/ybshayu/ns/ui/minim/MinimAppCard$PagerFrame;
    }
.end annotation


# static fields
.field private static final DEFAULT_FAV:[Ljava/lang/String;


# instance fields
.field private builtAppKey:Ljava/lang/String;

.field private builtH:I

.field private builtW:I

.field private final clock:Landroid/widget/TextView;

.field private cols:I

.field private final date:Landroid/widget/TextView;

.field private dirty:Z

.field private final dots:Landroid/widget/LinearLayout;

.field private iconRetry:I

.field private lastWeatherKey:Ljava/lang/String;

.field private listener:Lio/github/ybshayu/ns/ui/minim/MinimAppCard$Listener;

.field private final location:Landroid/widget/TextView;

.field private final meta:Landroid/widget/TextView;

.field private page:I

.field private final pager:Landroid/widget/FrameLayout;

.field private final prefs:Lio/github/ybshayu/ns/data/Prefs;

.field private final repo:Lio/github/ybshayu/ns/data/AppRepo;

.field private sc:F

.field private final strip:Landroid/widget/LinearLayout;

.field private final temp:Landroid/widget/TextView;

.field private final tempUnit:Landroid/widget/TextView;

.field private final update:Landroid/widget/TextView;

.field private final wx:Landroid/widget/TextView;

.field private final wxIco:Landroid/widget/ImageView;


# direct methods
.method static constructor <clinit>()V
    .locals 3

    .line 53
    const/4 v0, 0x4

    new-array v0, v0, [Ljava/lang/String;

    const/4 v1, 0x0

    const-string v2, "com.autonavi.amapauto"

    aput-object v2, v0, v1

    const/4 v1, 0x1

    const-string v2, "cn.kuwo.kwmusiccar"

    aput-object v2, v0, v1

    const/4 v1, 0x2

    const-string v2, "com.iflytek.cutefly.speechclient"

    aput-object v2, v0, v1

    const/4 v1, 0x3

    const-string v2, "com.hsae.d531mc.airconditioner"

    aput-object v2, v0, v1

    sput-object v0, Lio/github/ybshayu/ns/ui/minim/MinimAppCard;->DEFAULT_FAV:[Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Lio/github/ybshayu/ns/data/AppRepo;Lio/github/ybshayu/ns/data/Prefs;)V
    .locals 24

    .line 90
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    invoke-direct/range {p0 .. p1}, Lio/github/ybshayu/ns/ui/minim/RoundedCard;-><init>(Landroid/content/Context;)V

    .line 75
    const/4 v3, 0x2

    iput v3, v0, Lio/github/ybshayu/ns/ui/minim/MinimAppCard;->cols:I

    .line 77
    const/4 v4, -0x1

    iput v4, v0, Lio/github/ybshayu/ns/ui/minim/MinimAppCard;->builtW:I

    .line 78
    iput v4, v0, Lio/github/ybshayu/ns/ui/minim/MinimAppCard;->builtH:I

    .line 79
    const/high16 v5, 0x3f800000    # 1.0f

    iput v5, v0, Lio/github/ybshayu/ns/ui/minim/MinimAppCard;->sc:F

    .line 81
    const/4 v6, 0x1

    iput-boolean v6, v0, Lio/github/ybshayu/ns/ui/minim/MinimAppCard;->dirty:Z

    .line 91
    iput-object v2, v0, Lio/github/ybshayu/ns/ui/minim/MinimAppCard;->repo:Lio/github/ybshayu/ns/data/AppRepo;

    .line 92
    move-object/from16 v7, p3

    iput-object v7, v0, Lio/github/ybshayu/ns/ui/minim/MinimAppCard;->prefs:Lio/github/ybshayu/ns/data/Prefs;

    .line 93
    new-instance v7, Landroid/graphics/drawable/GradientDrawable;

    sget-object v8, Landroid/graphics/drawable/GradientDrawable$Orientation;->TOP_BOTTOM:Landroid/graphics/drawable/GradientDrawable$Orientation;

    .line 95
    invoke-static {}, Lio/github/ybshayu/ns/ui/minim/MinimSkin;->night()Z

    move-result v9

    if-eqz v9, :cond_0

    .line 96
    new-array v3, v3, [I

    fill-array-data v3, :array_0

    goto :goto_0

    .line 97
    :cond_0
    new-array v3, v3, [I

    fill-array-data v3, :array_1

    :goto_0
    invoke-direct {v7, v8, v3}, Landroid/graphics/drawable/GradientDrawable;-><init>(Landroid/graphics/drawable/GradientDrawable$Orientation;[I)V

    .line 93
    invoke-virtual {v0, v7}, Lio/github/ybshayu/ns/ui/minim/MinimAppCard;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 98
    invoke-static/range {p0 .. p0}, Lio/github/ybshayu/ns/ui/minim/MinimSkin;->tintCardBg(Landroid/view/View;)V

    .line 100
    invoke-static/range {p1 .. p1}, Lio/github/ybshayu/ns/ui/Ui;->col(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v3

    .line 101
    const/16 v7, 0xc

    const/16 v8, 0x14

    const/16 v9, 0x10

    invoke-virtual {v3, v8, v9, v8, v7}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 102
    new-instance v7, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v7, v4, v4}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v3, v7}, Lio/github/ybshayu/ns/ui/minim/MinimAppCard;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 105
    invoke-static/range {p1 .. p1}, Lio/github/ybshayu/ns/ui/Ui;->col(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v7

    .line 108
    invoke-static/range {p1 .. p1}, Lio/github/ybshayu/ns/ui/Ui;->col(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v8

    .line 109
    const/16 v10, 0x11

    invoke-virtual {v8, v10}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 110
    const/high16 v11, 0x42c00000    # 96.0f

    invoke-static {}, Lio/github/ybshayu/ns/ui/minim/MinimSkin;->tx()I

    move-result v12

    const-string v13, "--:--"

    invoke-static {v1, v13, v11, v12, v6}, Lio/github/ybshayu/ns/ui/Ui;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v11

    iput-object v11, v0, Lio/github/ybshayu/ns/ui/minim/MinimAppCard;->clock:Landroid/widget/TextView;

    .line 111
    const/4 v12, 0x0

    invoke-virtual {v11, v12}, Landroid/widget/TextView;->setIncludeFontPadding(Z)V

    .line 112
    iget-object v11, v0, Lio/github/ybshayu/ns/ui/minim/MinimAppCard;->clock:Landroid/widget/TextView;

    invoke-virtual {v11, v10}, Landroid/widget/TextView;->setGravity(I)V

    .line 113
    iget-object v11, v0, Lio/github/ybshayu/ns/ui/minim/MinimAppCard;->clock:Landroid/widget/TextView;

    invoke-virtual {v8, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 114
    const/high16 v11, 0x41e00000    # 28.0f

    invoke-static {}, Lio/github/ybshayu/ns/ui/minim/MinimSkin;->tx()I

    move-result v13

    const-string v14, ""

    invoke-static {v1, v14, v11, v13, v6}, Lio/github/ybshayu/ns/ui/Ui;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v11

    iput-object v11, v0, Lio/github/ybshayu/ns/ui/minim/MinimAppCard;->date:Landroid/widget/TextView;

    .line 115
    invoke-virtual {v11, v6}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 116
    iget-object v11, v0, Lio/github/ybshayu/ns/ui/minim/MinimAppCard;->date:Landroid/widget/TextView;

    sget-object v13, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v11, v13}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 118
    invoke-static/range {p1 .. p1}, Lio/github/ybshayu/ns/ui/Ui;->row(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v11

    .line 119
    invoke-virtual {v11, v9}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 120
    iget-object v13, v0, Lio/github/ybshayu/ns/ui/minim/MinimAppCard;->date:Landroid/widget/TextView;

    invoke-virtual {v11, v13}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 121
    invoke-static {}, Lio/github/ybshayu/ns/ui/minim/MinimSkin;->tx2()I

    move-result v13

    const/high16 v15, 0x41900000    # 18.0f

    invoke-static {v1, v14, v15, v13, v12}, Lio/github/ybshayu/ns/ui/Ui;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v13

    iput-object v13, v0, Lio/github/ybshayu/ns/ui/minim/MinimAppCard;->location:Landroid/widget/TextView;

    .line 122
    invoke-virtual {v13, v6}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 123
    iget-object v13, v0, Lio/github/ybshayu/ns/ui/minim/MinimAppCard;->location:Landroid/widget/TextView;

    sget-object v5, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v13, v5}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 124
    iget-object v5, v0, Lio/github/ybshayu/ns/ui/minim/MinimAppCard;->location:Landroid/widget/TextView;

    const/16 v13, 0x64

    invoke-virtual {v5, v13}, Landroid/widget/TextView;->setMaxWidth(I)V

    .line 125
    iget-object v5, v0, Lio/github/ybshayu/ns/ui/minim/MinimAppCard;->location:Landroid/widget/TextView;

    const/16 v17, -0x2

    const/16 v18, -0x2

    const/16 v19, 0x0

    const/16 v20, 0xa

    const/16 v21, 0x0

    const/16 v22, 0x0

    const/16 v23, 0x0

    invoke-static/range {v17 .. v23}, Lio/github/ybshayu/ns/ui/Ui;->lpm(IIFIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v13

    invoke-virtual {v11, v5, v13}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 127
    const/16 v20, 0x0

    const/16 v21, 0x6

    invoke-static/range {v17 .. v23}, Lio/github/ybshayu/ns/ui/Ui;->lpm(IIFIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v5

    invoke-virtual {v8, v11, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 129
    const v5, 0x3f8ccccd    # 1.1f

    invoke-static {v4, v12, v5}, Lio/github/ybshayu/ns/ui/Ui;->lp(IIF)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v5

    invoke-virtual {v7, v8, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 132
    invoke-static/range {p1 .. p1}, Lio/github/ybshayu/ns/ui/Ui;->col(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v5

    .line 133
    invoke-virtual {v5, v10}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 134
    invoke-static/range {p1 .. p1}, Lio/github/ybshayu/ns/ui/Ui;->row(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v8

    .line 135
    invoke-virtual {v8, v10}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 136
    new-instance v11, Landroid/widget/ImageView;

    invoke-direct {v11, v1}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    iput-object v11, v0, Lio/github/ybshayu/ns/ui/minim/MinimAppCard;->wxIco:Landroid/widget/ImageView;

    .line 137
    sget-object v13, Landroid/widget/ImageView$ScaleType;->FIT_CENTER:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v11, v13}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    .line 138
    iget-object v11, v0, Lio/github/ybshayu/ns/ui/minim/MinimAppCard;->wxIco:Landroid/widget/ImageView;

    const/16 v13, 0x48

    invoke-static {v13, v13}, Lio/github/ybshayu/ns/ui/Ui;->lp(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v13

    invoke-virtual {v8, v11, v13}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 139
    const/high16 v11, 0x42a80000    # 84.0f

    invoke-static {}, Lio/github/ybshayu/ns/ui/minim/MinimSkin;->tx()I

    move-result v13

    const-string v10, "--"

    invoke-static {v1, v10, v11, v13, v6}, Lio/github/ybshayu/ns/ui/Ui;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v10

    iput-object v10, v0, Lio/github/ybshayu/ns/ui/minim/MinimAppCard;->temp:Landroid/widget/TextView;

    .line 140
    invoke-virtual {v10, v12}, Landroid/widget/TextView;->setIncludeFontPadding(Z)V

    .line 141
    iget-object v10, v0, Lio/github/ybshayu/ns/ui/minim/MinimAppCard;->temp:Landroid/widget/TextView;

    const/16 v20, 0xc

    const/16 v21, 0x0

    invoke-static/range {v17 .. v23}, Lio/github/ybshayu/ns/ui/Ui;->lpm(IIFIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v11

    invoke-virtual {v8, v10, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 142
    const/high16 v10, 0x41c00000    # 24.0f

    invoke-static {}, Lio/github/ybshayu/ns/ui/minim/MinimSkin;->tx2()I

    move-result v11

    const-string v13, "\u2103"

    invoke-static {v1, v13, v10, v11, v12}, Lio/github/ybshayu/ns/ui/Ui;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v10

    iput-object v10, v0, Lio/github/ybshayu/ns/ui/minim/MinimAppCard;->tempUnit:Landroid/widget/TextView;

    .line 143
    invoke-virtual {v8, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 144
    const/high16 v10, 0x41f00000    # 30.0f

    invoke-static {}, Lio/github/ybshayu/ns/ui/minim/MinimSkin;->tx2()I

    move-result v11

    invoke-static {v1, v14, v10, v11, v12}, Lio/github/ybshayu/ns/ui/Ui;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v10

    iput-object v10, v0, Lio/github/ybshayu/ns/ui/minim/MinimAppCard;->wx:Landroid/widget/TextView;

    .line 145
    invoke-virtual {v10, v6}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 146
    iget-object v10, v0, Lio/github/ybshayu/ns/ui/minim/MinimAppCard;->wx:Landroid/widget/TextView;

    invoke-virtual {v10, v12}, Landroid/widget/TextView;->setIncludeFontPadding(Z)V

    .line 147
    iget-object v10, v0, Lio/github/ybshayu/ns/ui/minim/MinimAppCard;->wx:Landroid/widget/TextView;

    invoke-static/range {v17 .. v23}, Lio/github/ybshayu/ns/ui/Ui;->lpm(IIFIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v11

    invoke-virtual {v8, v10, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 148
    const/4 v10, -0x2

    invoke-static {v4, v10}, Lio/github/ybshayu/ns/ui/Ui;->lp(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v11

    invoke-virtual {v5, v8, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 150
    invoke-static/range {p1 .. p1}, Lio/github/ybshayu/ns/ui/Ui;->row(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v8

    .line 151
    invoke-virtual {v8, v9}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 152
    invoke-static {}, Lio/github/ybshayu/ns/ui/minim/MinimSkin;->tx3()I

    move-result v9

    const-string v11, "\u70b9\u5929\u6c14\u53ef\u624b\u52a8\u5237\u65b0"

    invoke-static {v1, v11, v15, v9, v12}, Lio/github/ybshayu/ns/ui/Ui;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v9

    iput-object v9, v0, Lio/github/ybshayu/ns/ui/minim/MinimAppCard;->meta:Landroid/widget/TextView;

    .line 153
    invoke-virtual {v9, v6}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 154
    iget-object v9, v0, Lio/github/ybshayu/ns/ui/minim/MinimAppCard;->meta:Landroid/widget/TextView;

    sget-object v11, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v9, v11}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 155
    iget-object v9, v0, Lio/github/ybshayu/ns/ui/minim/MinimAppCard;->meta:Landroid/widget/TextView;

    const/4 v11, 0x4

    invoke-virtual {v9, v12, v11, v12, v11}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 156
    iget-object v9, v0, Lio/github/ybshayu/ns/ui/minim/MinimAppCard;->meta:Landroid/widget/TextView;

    new-instance v11, Lio/github/ybshayu/ns/ui/minim/MinimAppCard$1;

    invoke-direct {v11, v0}, Lio/github/ybshayu/ns/ui/minim/MinimAppCard$1;-><init>(Lio/github/ybshayu/ns/ui/minim/MinimAppCard;)V

    invoke-virtual {v9, v11}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 164
    iget-object v9, v0, Lio/github/ybshayu/ns/ui/minim/MinimAppCard;->meta:Landroid/widget/TextView;

    const/high16 v11, 0x3f800000    # 1.0f

    invoke-static {v12, v10, v11}, Lio/github/ybshayu/ns/ui/Ui;->lp(IIF)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v13

    invoke-virtual {v8, v9, v13}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 165
    invoke-static {}, Lio/github/ybshayu/ns/ui/minim/MinimSkin;->tx3()I

    move-result v9

    invoke-static {v1, v14, v15, v9, v12}, Lio/github/ybshayu/ns/ui/Ui;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v9

    iput-object v9, v0, Lio/github/ybshayu/ns/ui/minim/MinimAppCard;->update:Landroid/widget/TextView;

    .line 166
    invoke-virtual {v9, v6}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 167
    iget-object v9, v0, Lio/github/ybshayu/ns/ui/minim/MinimAppCard;->update:Landroid/widget/TextView;

    sget-object v11, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v9, v11}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 168
    iget-object v9, v0, Lio/github/ybshayu/ns/ui/minim/MinimAppCard;->update:Landroid/widget/TextView;

    invoke-virtual {v8, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 169
    const/16 v17, -0x1

    const/16 v20, 0x0

    const/16 v21, 0xa

    invoke-static/range {v17 .. v23}, Lio/github/ybshayu/ns/ui/Ui;->lpm(IIFIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v9

    invoke-virtual {v5, v8, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 171
    const/high16 v8, 0x3f800000    # 1.0f

    invoke-static {v4, v12, v8}, Lio/github/ybshayu/ns/ui/Ui;->lp(IIF)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v8

    invoke-virtual {v7, v5, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 173
    const/4 v11, -0x1

    const/high16 v13, 0x3f800000    # 1.0f

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x0

    invoke-static/range {v11 .. v17}, Lio/github/ybshayu/ns/ui/Ui;->lpm(IIFIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v5

    invoke-virtual {v3, v7, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 175
    invoke-static {}, Lio/github/ybshayu/ns/ui/minim/MinimSkin;->divider()I

    move-result v5

    invoke-static {v1, v4, v6, v5}, Lio/github/ybshayu/ns/ui/Ui;->divider(Landroid/content/Context;III)Landroid/view/View;

    move-result-object v5

    const/4 v12, 0x1

    const/4 v13, 0x0

    const/16 v15, 0xa

    const/16 v17, 0xa

    .line 176
    invoke-static/range {v11 .. v17}, Lio/github/ybshayu/ns/ui/Ui;->lpm(IIFIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v6

    .line 175
    invoke-virtual {v3, v5, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 180
    new-instance v5, Lio/github/ybshayu/ns/ui/minim/MinimAppCard$PagerFrame;

    invoke-direct {v5, v0, v1}, Lio/github/ybshayu/ns/ui/minim/MinimAppCard$PagerFrame;-><init>(Lio/github/ybshayu/ns/ui/minim/MinimAppCard;Landroid/content/Context;)V

    iput-object v5, v0, Lio/github/ybshayu/ns/ui/minim/MinimAppCard;->pager:Landroid/widget/FrameLayout;

    .line 181
    invoke-static/range {p1 .. p1}, Lio/github/ybshayu/ns/ui/Ui;->col(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v5

    iput-object v5, v0, Lio/github/ybshayu/ns/ui/minim/MinimAppCard;->strip:Landroid/widget/LinearLayout;

    .line 182
    iget-object v6, v0, Lio/github/ybshayu/ns/ui/minim/MinimAppCard;->pager:Landroid/widget/FrameLayout;

    new-instance v7, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v7, v4, v10}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v6, v5, v7}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 183
    iget-object v4, v0, Lio/github/ybshayu/ns/ui/minim/MinimAppCard;->pager:Landroid/widget/FrameLayout;

    const/4 v5, -0x1

    const/4 v6, 0x0

    const/high16 v7, 0x3f800000    # 1.0f

    const/4 v8, 0x0

    const/4 v9, 0x2

    const/4 v10, 0x0

    const/4 v11, 0x0

    invoke-static/range {v5 .. v11}, Lio/github/ybshayu/ns/ui/Ui;->lpm(IIFIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v5

    invoke-virtual {v3, v4, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 185
    invoke-static/range {p1 .. p1}, Lio/github/ybshayu/ns/ui/Ui;->row(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v1

    iput-object v1, v0, Lio/github/ybshayu/ns/ui/minim/MinimAppCard;->dots:Landroid/widget/LinearLayout;

    .line 186
    const/16 v4, 0x11

    invoke-virtual {v1, v4}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 187
    iget-object v1, v0, Lio/github/ybshayu/ns/ui/minim/MinimAppCard;->dots:Landroid/widget/LinearLayout;

    const/4 v4, -0x1

    const/4 v5, -0x2

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x2

    const/4 v9, 0x0

    const/4 v10, 0x2

    invoke-static/range {v4 .. v10}, Lio/github/ybshayu/ns/ui/Ui;->lpm(IIFIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v4

    invoke-virtual {v3, v1, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 189
    invoke-virtual {v2, v0}, Lio/github/ybshayu/ns/data/AppRepo;->addListener(Lio/github/ybshayu/ns/data/AppRepo$Listener;)V

    .line 190
    return-void

    nop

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

.method static synthetic access$000(Lio/github/ybshayu/ns/ui/minim/MinimAppCard;)Lio/github/ybshayu/ns/ui/minim/MinimAppCard$Listener;
    .locals 0

    .line 46
    iget-object p0, p0, Lio/github/ybshayu/ns/ui/minim/MinimAppCard;->listener:Lio/github/ybshayu/ns/ui/minim/MinimAppCard$Listener;

    return-object p0
.end method

.method static synthetic access$100(Lio/github/ybshayu/ns/ui/minim/MinimAppCard;)V
    .locals 0

    .line 46
    invoke-direct {p0}, Lio/github/ybshayu/ns/ui/minim/MinimAppCard;->rebuild()V

    return-void
.end method

.method static synthetic access$200(Lio/github/ybshayu/ns/ui/minim/MinimAppCard;)I
    .locals 0

    .line 46
    iget p0, p0, Lio/github/ybshayu/ns/ui/minim/MinimAppCard;->page:I

    return p0
.end method

.method static synthetic access$202(Lio/github/ybshayu/ns/ui/minim/MinimAppCard;I)I
    .locals 0

    .line 46
    iput p1, p0, Lio/github/ybshayu/ns/ui/minim/MinimAppCard;->page:I

    return p1
.end method

.method static synthetic access$300(Lio/github/ybshayu/ns/ui/minim/MinimAppCard;)I
    .locals 0

    .line 46
    invoke-direct {p0}, Lio/github/ybshayu/ns/ui/minim/MinimAppCard;->pageCount()I

    move-result p0

    return p0
.end method

.method static synthetic access$400(Lio/github/ybshayu/ns/ui/minim/MinimAppCard;)Landroid/widget/LinearLayout;
    .locals 0

    .line 46
    iget-object p0, p0, Lio/github/ybshayu/ns/ui/minim/MinimAppCard;->strip:Landroid/widget/LinearLayout;

    return-object p0
.end method

.method static synthetic access$500(Lio/github/ybshayu/ns/ui/minim/MinimAppCard;I)I
    .locals 0

    .line 46
    invoke-direct {p0, p1}, Lio/github/ybshayu/ns/ui/minim/MinimAppCard;->clampPage(I)I

    move-result p0

    return p0
.end method

.method static synthetic access$600(Lio/github/ybshayu/ns/ui/minim/MinimAppCard;)V
    .locals 0

    .line 46
    invoke-direct {p0}, Lio/github/ybshayu/ns/ui/minim/MinimAppCard;->snap()V

    return-void
.end method

.method private static appKey(Ljava/util/List;)Ljava/lang/String;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lio/github/ybshayu/ns/data/AppRepo$Entry;",
            ">;)",
            "Ljava/lang/String;"
        }
    .end annotation

    .line 331
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 332
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lio/github/ybshayu/ns/data/AppRepo$Entry;

    iget-object v2, v1, Lio/github/ybshayu/ns/data/AppRepo$Entry;->pkg:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v2, 0x7c

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    iget-object v1, v1, Lio/github/ybshayu/ns/data/AppRepo$Entry;->label:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v1, 0x3b

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_0

    .line 333
    :cond_0
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private clampPage(I)I
    .locals 1

    .line 300
    invoke-direct {p0}, Lio/github/ybshayu/ns/ui/minim/MinimAppCard;->pageCount()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    invoke-static {v0, p1}, Ljava/lang/Math;->min(II)I

    move-result p1

    const/4 v0, 0x0

    invoke-static {v0, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    return p1
.end method

.method private ordered()Ljava/util/ArrayList;
    .locals 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/ArrayList<",
            "Lio/github/ybshayu/ns/data/AppRepo$Entry;",
            ">;"
        }
    .end annotation

    .line 315
    iget-object v0, p0, Lio/github/ybshayu/ns/ui/minim/MinimAppCard;->repo:Lio/github/ybshayu/ns/data/AppRepo;

    invoke-virtual {v0}, Lio/github/ybshayu/ns/data/AppRepo;->apps()Ljava/util/List;

    move-result-object v0

    .line 316
    iget-object v1, p0, Lio/github/ybshayu/ns/ui/minim/MinimAppCard;->prefs:Lio/github/ybshayu/ns/data/Prefs;

    if-eqz v1, :cond_0

    invoke-virtual {v1}, Lio/github/ybshayu/ns/data/Prefs;->getFavApps()Ljava/util/ArrayList;

    move-result-object v1

    goto :goto_0

    :cond_0
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 317
    :goto_0
    invoke-virtual {v1}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v2

    const/4 v3, 0x0

    if-nez v2, :cond_1

    new-array v2, v3, [Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [Ljava/lang/String;

    goto :goto_1

    :cond_1
    sget-object v1, Lio/github/ybshayu/ns/ui/minim/MinimAppCard;->DEFAULT_FAV:[Ljava/lang/String;

    .line 318
    :goto_1
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 319
    new-instance v4, Ljava/util/HashSet;

    invoke-direct {v4}, Ljava/util/HashSet;-><init>()V

    .line 320
    array-length v5, v1

    :goto_2
    if-ge v3, v5, :cond_4

    aget-object v6, v1, v3

    .line 321
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v7

    :goto_3
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_3

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lio/github/ybshayu/ns/data/AppRepo$Entry;

    .line 322
    iget-object v9, v8, Lio/github/ybshayu/ns/data/AppRepo$Entry;->pkg:Ljava/lang/String;

    invoke-virtual {v9, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_2

    invoke-interface {v4, v6}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_2

    invoke-virtual {v2, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 323
    :cond_2
    goto :goto_3

    .line 320
    :cond_3
    add-int/lit8 v3, v3, 0x1

    goto :goto_2

    .line 325
    :cond_4
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_5
    :goto_4
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_6

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lio/github/ybshayu/ns/data/AppRepo$Entry;

    iget-object v3, v1, Lio/github/ybshayu/ns/data/AppRepo$Entry;->pkg:Ljava/lang/String;

    invoke-interface {v4, v3}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_5

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_4

    .line 326
    :cond_6
    return-object v2
.end method

.method private pageCount()I
    .locals 3

    .line 294
    iget v0, p0, Lio/github/ybshayu/ns/ui/minim/MinimAppCard;->cols:I

    mul-int/lit8 v0, v0, 0x3

    .line 295
    invoke-direct {p0}, Lio/github/ybshayu/ns/ui/minim/MinimAppCard;->ordered()Ljava/util/ArrayList;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    .line 296
    add-int/2addr v1, v0

    const/4 v2, 0x1

    sub-int/2addr v1, v2

    div-int/2addr v1, v0

    invoke-static {v2, v1}, Ljava/lang/Math;->max(II)I

    move-result v0

    return v0
.end method

.method private paintDots()V
    .locals 4

    .line 309
    const/4 v0, 0x0

    const/4 v1, 0x0

    :goto_0
    iget-object v2, p0, Lio/github/ybshayu/ns/ui/minim/MinimAppCard;->dots:Landroid/widget/LinearLayout;

    invoke-virtual {v2}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v2

    if-ge v1, v2, :cond_1

    .line 310
    iget-object v2, p0, Lio/github/ybshayu/ns/ui/minim/MinimAppCard;->dots:Landroid/widget/LinearLayout;

    invoke-virtual {v2, v1}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    iget v3, p0, Lio/github/ybshayu/ns/ui/minim/MinimAppCard;->page:I

    if-ne v1, v3, :cond_0

    invoke-static {}, Lio/github/ybshayu/ns/ui/minim/MinimSkin;->acc()I

    move-result v3

    goto :goto_1

    :cond_0
    invoke-static {}, Lio/github/ybshayu/ns/ui/minim/MinimSkin;->tx3()I

    move-result v3

    :goto_1
    invoke-static {v3, v0}, Lio/github/ybshayu/ns/ui/Ui;->oval(II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 309
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 312
    :cond_1
    return-void
.end method

.method private rebuild()V
    .locals 18

    .line 340
    move-object/from16 v0, p0

    invoke-virtual/range {p0 .. p0}, Lio/github/ybshayu/ns/ui/minim/MinimAppCard;->isAttachedToWindow()Z

    move-result v1

    const/4 v2, 0x1

    if-eqz v1, :cond_c

    invoke-virtual/range {p0 .. p0}, Lio/github/ybshayu/ns/ui/minim/MinimAppCard;->getVisibility()I

    move-result v1

    if-eqz v1, :cond_0

    const/4 v1, 0x1

    goto/16 :goto_8

    .line 344
    :cond_0
    iget-object v1, v0, Lio/github/ybshayu/ns/ui/minim/MinimAppCard;->pager:Landroid/widget/FrameLayout;

    invoke-virtual {v1}, Landroid/widget/FrameLayout;->getWidth()I

    move-result v1

    iget-object v3, v0, Lio/github/ybshayu/ns/ui/minim/MinimAppCard;->pager:Landroid/widget/FrameLayout;

    invoke-virtual {v3}, Landroid/widget/FrameLayout;->getHeight()I

    move-result v3

    .line 345
    if-lez v1, :cond_b

    if-gtz v3, :cond_1

    goto/16 :goto_7

    .line 354
    :cond_1
    iput v1, v0, Lio/github/ybshayu/ns/ui/minim/MinimAppCard;->builtW:I

    .line 355
    iput v3, v0, Lio/github/ybshayu/ns/ui/minim/MinimAppCard;->builtH:I

    .line 356
    invoke-direct/range {p0 .. p0}, Lio/github/ybshayu/ns/ui/minim/MinimAppCard;->ordered()Ljava/util/ArrayList;

    move-result-object v4

    .line 357
    invoke-static {v4}, Lio/github/ybshayu/ns/ui/minim/MinimAppCard;->appKey(Ljava/util/List;)Ljava/lang/String;

    move-result-object v5

    iput-object v5, v0, Lio/github/ybshayu/ns/ui/minim/MinimAppCard;->builtAppKey:Ljava/lang/String;

    .line 358
    nop

    .line 359
    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    :goto_0
    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    move-result v8

    if-ge v6, v8, :cond_3

    .line 360
    iget-object v8, v0, Lio/github/ybshayu/ns/ui/minim/MinimAppCard;->repo:Lio/github/ybshayu/ns/data/AppRepo;

    invoke-virtual {v4, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lio/github/ybshayu/ns/data/AppRepo$Entry;

    invoke-virtual {v8, v9}, Lio/github/ybshayu/ns/data/AppRepo;->iconOf(Lio/github/ybshayu/ns/data/AppRepo$Entry;)Landroid/graphics/drawable/Drawable;

    move-result-object v8

    if-nez v8, :cond_2

    add-int/lit8 v7, v7, 0x1

    .line 359
    :cond_2
    add-int/lit8 v6, v6, 0x1

    goto :goto_0

    .line 362
    :cond_3
    iget v6, v0, Lio/github/ybshayu/ns/ui/minim/MinimAppCard;->cols:I

    const/4 v8, 0x3

    mul-int/lit8 v6, v6, 0x3

    .line 363
    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    move-result v9

    add-int/2addr v9, v6

    sub-int/2addr v9, v2

    div-int/2addr v9, v6

    invoke-static {v2, v9}, Ljava/lang/Math;->max(II)I

    move-result v9

    .line 364
    iget v10, v0, Lio/github/ybshayu/ns/ui/minim/MinimAppCard;->page:I

    add-int/lit8 v11, v9, -0x1

    invoke-static {v10, v11}, Ljava/lang/Math;->min(II)I

    move-result v10

    invoke-direct {v0, v10}, Lio/github/ybshayu/ns/ui/minim/MinimAppCard;->clampPage(I)I

    move-result v10

    iput v10, v0, Lio/github/ybshayu/ns/ui/minim/MinimAppCard;->page:I

    .line 366
    iget-object v10, v0, Lio/github/ybshayu/ns/ui/minim/MinimAppCard;->strip:Landroid/widget/LinearLayout;

    invoke-virtual {v10}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 367
    invoke-virtual/range {p0 .. p0}, Lio/github/ybshayu/ns/ui/minim/MinimAppCard;->getContext()Landroid/content/Context;

    move-result-object v10

    .line 368
    iget v11, v0, Lio/github/ybshayu/ns/ui/minim/MinimAppCard;->cols:I

    div-int v11, v1, v11

    .line 369
    nop

    .line 370
    const/16 v12, 0x3c

    div-int/lit8 v13, v3, 0x3

    invoke-static {v12, v13}, Ljava/lang/Math;->max(II)I

    move-result v12

    .line 371
    const/4 v13, 0x0

    :goto_1
    if-ge v13, v9, :cond_5

    .line 372
    new-instance v14, Landroid/widget/GridLayout;

    invoke-direct {v14, v10}, Landroid/widget/GridLayout;-><init>(Landroid/content/Context;)V

    .line 373
    iget v15, v0, Lio/github/ybshayu/ns/ui/minim/MinimAppCard;->cols:I

    invoke-virtual {v14, v15}, Landroid/widget/GridLayout;->setColumnCount(I)V

    .line 374
    invoke-virtual {v14, v8}, Landroid/widget/GridLayout;->setRowCount(I)V

    .line 375
    mul-int v15, v13, v6

    :goto_2
    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    move-result v8

    add-int/lit8 v17, v13, 0x1

    mul-int v2, v17, v6

    invoke-static {v8, v2}, Ljava/lang/Math;->min(II)I

    move-result v2

    if-ge v15, v2, :cond_4

    .line 376
    invoke-virtual {v4, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lio/github/ybshayu/ns/data/AppRepo$Entry;

    invoke-direct {v0, v10, v2, v11}, Lio/github/ybshayu/ns/ui/minim/MinimAppCard;->tile(Landroid/content/Context;Lio/github/ybshayu/ns/data/AppRepo$Entry;I)Landroid/view/View;

    move-result-object v2

    .line 377
    new-instance v8, Landroid/widget/GridLayout$LayoutParams;

    invoke-direct {v8}, Landroid/widget/GridLayout$LayoutParams;-><init>()V

    .line 378
    iput v11, v8, Landroid/widget/GridLayout$LayoutParams;->width:I

    .line 379
    iput v12, v8, Landroid/widget/GridLayout$LayoutParams;->height:I

    .line 380
    invoke-virtual {v14, v2, v8}, Landroid/widget/GridLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 375
    add-int/lit8 v15, v15, 0x1

    const/4 v2, 0x1

    const/4 v8, 0x3

    goto :goto_2

    .line 382
    :cond_4
    invoke-static {v10}, Lio/github/ybshayu/ns/ui/Ui;->frame(Landroid/content/Context;)Landroid/widget/FrameLayout;

    move-result-object v2

    .line 383
    new-instance v8, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v8, v1, v3}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v14, v8}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 384
    iget-object v8, v0, Lio/github/ybshayu/ns/ui/minim/MinimAppCard;->strip:Landroid/widget/LinearLayout;

    new-instance v13, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v13, v1, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v8, v2, v13}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 371
    move/from16 v13, v17

    const/4 v2, 0x1

    const/4 v8, 0x3

    goto :goto_1

    .line 386
    :cond_5
    iget-object v2, v0, Lio/github/ybshayu/ns/ui/minim/MinimAppCard;->strip:Landroid/widget/LinearLayout;

    invoke-virtual {v2}, Landroid/widget/LinearLayout;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v2

    check-cast v2, Landroid/widget/FrameLayout$LayoutParams;

    .line 387
    iput v1, v2, Landroid/widget/FrameLayout$LayoutParams;->width:I

    .line 388
    mul-int v1, v3, v9

    iput v1, v2, Landroid/widget/FrameLayout$LayoutParams;->height:I

    .line 389
    iget-object v1, v0, Lio/github/ybshayu/ns/ui/minim/MinimAppCard;->strip:Landroid/widget/LinearLayout;

    invoke-virtual {v1}, Landroid/widget/LinearLayout;->requestLayout()V

    .line 390
    iget-object v1, v0, Lio/github/ybshayu/ns/ui/minim/MinimAppCard;->strip:Landroid/widget/LinearLayout;

    iget v2, v0, Lio/github/ybshayu/ns/ui/minim/MinimAppCard;->page:I

    neg-int v2, v2

    mul-int v2, v2, v3

    int-to-float v2, v2

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setTranslationY(F)V

    .line 392
    iget-object v1, v0, Lio/github/ybshayu/ns/ui/minim/MinimAppCard;->dots:Landroid/widget/LinearLayout;

    invoke-virtual {v1}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 393
    const/4 v1, 0x0

    :goto_3
    if-ge v1, v9, :cond_8

    .line 394
    new-instance v2, Landroid/view/View;

    invoke-direct {v2, v10}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 395
    iget v3, v0, Lio/github/ybshayu/ns/ui/minim/MinimAppCard;->page:I

    if-ne v1, v3, :cond_6

    invoke-static {}, Lio/github/ybshayu/ns/ui/minim/MinimSkin;->acc()I

    move-result v3

    goto :goto_4

    :cond_6
    invoke-static {}, Lio/github/ybshayu/ns/ui/minim/MinimSkin;->tx3()I

    move-result v3

    :goto_4
    invoke-static {v3, v5}, Lio/github/ybshayu/ns/ui/Ui;->oval(II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 396
    iget-object v3, v0, Lio/github/ybshayu/ns/ui/minim/MinimAppCard;->dots:Landroid/widget/LinearLayout;

    const/4 v11, 0x5

    const/4 v12, 0x5

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    if-nez v1, :cond_7

    const/16 v16, 0x0

    goto :goto_5

    :cond_7
    const/4 v4, 0x6

    const/16 v16, 0x6

    :goto_5
    const/16 v17, 0x0

    invoke-static/range {v11 .. v17}, Lio/github/ybshayu/ns/ui/Ui;->lpm(IIFIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v4

    invoke-virtual {v3, v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 393
    add-int/lit8 v1, v1, 0x1

    goto :goto_3

    .line 398
    :cond_8
    iput-boolean v5, v0, Lio/github/ybshayu/ns/ui/minim/MinimAppCard;->dirty:Z

    .line 400
    if-lez v7, :cond_9

    iget v1, v0, Lio/github/ybshayu/ns/ui/minim/MinimAppCard;->iconRetry:I

    const/4 v2, 0x2

    if-ge v1, v2, :cond_9

    .line 401
    const/4 v2, 0x1

    add-int/2addr v1, v2

    iput v1, v0, Lio/github/ybshayu/ns/ui/minim/MinimAppCard;->iconRetry:I

    .line 402
    new-instance v1, Lio/github/ybshayu/ns/ui/minim/MinimAppCard$3;

    invoke-direct {v1, v0}, Lio/github/ybshayu/ns/ui/minim/MinimAppCard$3;-><init>(Lio/github/ybshayu/ns/ui/minim/MinimAppCard;)V

    const-wide/16 v2, 0x2bc

    invoke-virtual {v0, v1, v2, v3}, Lio/github/ybshayu/ns/ui/minim/MinimAppCard;->postDelayed(Ljava/lang/Runnable;J)Z

    goto :goto_6

    .line 407
    :cond_9
    if-nez v7, :cond_a

    .line 408
    iput v5, v0, Lio/github/ybshayu/ns/ui/minim/MinimAppCard;->iconRetry:I

    .line 410
    :cond_a
    :goto_6
    return-void

    .line 346
    :cond_b
    :goto_7
    const/4 v1, 0x1

    iput-boolean v1, v0, Lio/github/ybshayu/ns/ui/minim/MinimAppCard;->dirty:Z

    .line 347
    new-instance v1, Lio/github/ybshayu/ns/ui/minim/MinimAppCard$2;

    invoke-direct {v1, v0}, Lio/github/ybshayu/ns/ui/minim/MinimAppCard$2;-><init>(Lio/github/ybshayu/ns/ui/minim/MinimAppCard;)V

    invoke-virtual {v0, v1}, Lio/github/ybshayu/ns/ui/minim/MinimAppCard;->post(Ljava/lang/Runnable;)Z

    .line 352
    return-void

    .line 340
    :cond_c
    const/4 v1, 0x1

    .line 341
    :goto_8
    iput-boolean v1, v0, Lio/github/ybshayu/ns/ui/minim/MinimAppCard;->dirty:Z

    .line 342
    return-void
.end method

.method private snap()V
    .locals 3

    .line 304
    iget-object v0, p0, Lio/github/ybshayu/ns/ui/minim/MinimAppCard;->strip:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    iget v1, p0, Lio/github/ybshayu/ns/ui/minim/MinimAppCard;->page:I

    neg-int v1, v1

    iget-object v2, p0, Lio/github/ybshayu/ns/ui/minim/MinimAppCard;->pager:Landroid/widget/FrameLayout;

    invoke-virtual {v2}, Landroid/widget/FrameLayout;->getHeight()I

    move-result v2

    mul-int v1, v1, v2

    int-to-float v1, v1

    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->translationY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const-wide/16 v1, 0xb4

    invoke-virtual {v0, v1, v2}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->start()V

    .line 305
    invoke-direct {p0}, Lio/github/ybshayu/ns/ui/minim/MinimAppCard;->paintDots()V

    .line 306
    return-void
.end method

.method private tile(Landroid/content/Context;Lio/github/ybshayu/ns/data/AppRepo$Entry;I)Landroid/view/View;
    .locals 9

    .line 413
    invoke-static {p1}, Lio/github/ybshayu/ns/ui/Ui;->col(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v0

    .line 414
    const/16 v1, 0x11

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 415
    const/4 v2, 0x4

    const/16 v3, 0x8

    invoke-virtual {v0, v2, v3, v2, v3}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 416
    new-instance v2, Lio/github/ybshayu/ns/ui/minim/MinimAppCard$4;

    invoke-direct {v2, p0, p2}, Lio/github/ybshayu/ns/ui/minim/MinimAppCard$4;-><init>(Lio/github/ybshayu/ns/ui/minim/MinimAppCard;Lio/github/ybshayu/ns/data/AppRepo$Entry;)V

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 421
    invoke-static {p1}, Lio/github/ybshayu/ns/ui/Ui;->frame(Landroid/content/Context;)Landroid/widget/FrameLayout;

    move-result-object v2

    .line 423
    invoke-static {}, Lio/github/ybshayu/ns/ui/minim/MinimSkin;->iconFill()I

    move-result v3

    invoke-static {}, Lio/github/ybshayu/ns/ui/minim/MinimSkin;->panelBrd()I

    move-result v4

    const/high16 v5, 0x41500000    # 13.0f

    invoke-static {v5, v3, v4}, Lio/github/ybshayu/ns/ui/Ui;->glass(FII)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/widget/FrameLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 424
    iget-object v3, p0, Lio/github/ybshayu/ns/ui/minim/MinimAppCard;->repo:Lio/github/ybshayu/ns/data/AppRepo;

    invoke-virtual {v3, p2}, Lio/github/ybshayu/ns/data/AppRepo;->iconOf(Lio/github/ybshayu/ns/data/AppRepo$Entry;)Landroid/graphics/drawable/Drawable;

    move-result-object v3

    .line 425
    const/4 v4, 0x0

    const/4 v5, 0x1

    const/16 v6, 0x2c

    if-eqz v3, :cond_0

    .line 426
    new-instance v7, Landroid/widget/ImageView;

    invoke-direct {v7, p1}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 427
    invoke-virtual {v7, v3}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 428
    sget-object v3, Landroid/widget/ImageView$ScaleType;->FIT_CENTER:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v7, v3}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    .line 429
    invoke-static {v6, v6, v1}, Lio/github/ybshayu/ns/ui/Ui;->flGravity(III)Landroid/widget/FrameLayout$LayoutParams;

    move-result-object v1

    invoke-virtual {v2, v7, v1}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 430
    goto :goto_1

    .line 432
    :cond_0
    nop

    .line 433
    iget-object v3, p2, Lio/github/ybshayu/ns/data/AppRepo$Entry;->label:Ljava/lang/String;

    if-eqz v3, :cond_1

    iget-object v3, p2, Lio/github/ybshayu/ns/data/AppRepo$Entry;->label:Ljava/lang/String;

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v3

    if-lez v3, :cond_1

    iget-object v3, p2, Lio/github/ybshayu/ns/data/AppRepo$Entry;->label:Ljava/lang/String;

    invoke-virtual {v3, v4, v5}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v3

    goto :goto_0

    :cond_1
    const-string v3, "?"

    :goto_0
    const/high16 v7, 0x41b00000    # 22.0f

    .line 434
    invoke-static {}, Lio/github/ybshayu/ns/ui/minim/MinimSkin;->tx2()I

    move-result v8

    .line 432
    invoke-static {p1, v3, v7, v8, v5}, Lio/github/ybshayu/ns/ui/Ui;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v3

    .line 435
    invoke-virtual {v3, v1}, Landroid/widget/TextView;->setGravity(I)V

    .line 436
    invoke-static {v6, v6, v1}, Lio/github/ybshayu/ns/ui/Ui;->flGravity(III)Landroid/widget/FrameLayout$LayoutParams;

    move-result-object v1

    invoke-virtual {v2, v3, v1}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 438
    :goto_1
    iget v1, p0, Lio/github/ybshayu/ns/ui/minim/MinimAppCard;->sc:F

    const/high16 v3, 0x42480000    # 50.0f

    mul-float v6, v1, v3

    float-to-int v6, v6

    mul-float v1, v1, v3

    float-to-int v1, v1

    invoke-static {v6, v1}, Lio/github/ybshayu/ns/ui/Ui;->lp(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v1

    invoke-virtual {v0, v2, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 439
    iget-object p2, p2, Lio/github/ybshayu/ns/data/AppRepo$Entry;->label:Ljava/lang/String;

    const/high16 v1, 0x41300000    # 11.0f

    iget v2, p0, Lio/github/ybshayu/ns/ui/minim/MinimAppCard;->sc:F

    mul-float v2, v2, v1

    float-to-int v1, v2

    int-to-float v1, v1

    invoke-static {}, Lio/github/ybshayu/ns/ui/minim/MinimSkin;->tx2()I

    move-result v2

    invoke-static {p1, p2, v1, v2, v4}, Lio/github/ybshayu/ns/ui/Ui;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object p1

    .line 440
    invoke-virtual {p1, v5}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 441
    sget-object p2, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 442
    const/16 p2, 0x28

    add-int/lit8 p3, p3, -0xe

    invoke-static {p2, p3}, Ljava/lang/Math;->max(II)I

    move-result p2

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setMaxWidth(I)V

    .line 443
    const/4 v1, -0x2

    const/4 v2, -0x2

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x6

    const/4 v6, 0x0

    const/4 v7, 0x0

    invoke-static/range {v1 .. v7}, Lio/github/ybshayu/ns/ui/Ui;->lpm(IIFIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object p2

    invoke-virtual {v0, p1, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 444
    return-object v0
.end method


# virtual methods
.method public handlesHorizontal(II)Z
    .locals 0

    .line 290
    const/4 p1, 0x0

    return p1
.end method

.method public onAppsChanged()V
    .locals 1

    .line 198
    const/4 v0, 0x0

    iput v0, p0, Lio/github/ybshayu/ns/ui/minim/MinimAppCard;->iconRetry:I

    .line 199
    invoke-direct {p0}, Lio/github/ybshayu/ns/ui/minim/MinimAppCard;->rebuild()V

    .line 200
    return-void
.end method

.method public onShown()V
    .locals 2

    .line 280
    iget-boolean v0, p0, Lio/github/ybshayu/ns/ui/minim/MinimAppCard;->dirty:Z

    if-nez v0, :cond_0

    iget-object v0, p0, Lio/github/ybshayu/ns/ui/minim/MinimAppCard;->strip:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v0

    if-eqz v0, :cond_0

    iget v0, p0, Lio/github/ybshayu/ns/ui/minim/MinimAppCard;->builtW:I

    iget-object v1, p0, Lio/github/ybshayu/ns/ui/minim/MinimAppCard;->pager:Landroid/widget/FrameLayout;

    .line 281
    invoke-virtual {v1}, Landroid/widget/FrameLayout;->getWidth()I

    move-result v1

    if-ne v0, v1, :cond_0

    iget v0, p0, Lio/github/ybshayu/ns/ui/minim/MinimAppCard;->builtH:I

    iget-object v1, p0, Lio/github/ybshayu/ns/ui/minim/MinimAppCard;->pager:Landroid/widget/FrameLayout;

    invoke-virtual {v1}, Landroid/widget/FrameLayout;->getHeight()I

    move-result v1

    if-ne v0, v1, :cond_0

    iget-object v0, p0, Lio/github/ybshayu/ns/ui/minim/MinimAppCard;->builtAppKey:Ljava/lang/String;

    if-eqz v0, :cond_0

    .line 282
    invoke-direct {p0}, Lio/github/ybshayu/ns/ui/minim/MinimAppCard;->ordered()Ljava/util/ArrayList;

    move-result-object v1

    invoke-static {v1}, Lio/github/ybshayu/ns/ui/minim/MinimAppCard;->appKey(Ljava/util/List;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 283
    :cond_0
    invoke-direct {p0}, Lio/github/ybshayu/ns/ui/minim/MinimAppCard;->rebuild()V

    .line 285
    :cond_1
    return-void
.end method

.method protected onSizeChanged(IIII)V
    .locals 0

    .line 449
    invoke-super {p0, p1, p2, p3, p4}, Lio/github/ybshayu/ns/ui/minim/RoundedCard;->onSizeChanged(IIII)V

    .line 450
    iget p3, p0, Lio/github/ybshayu/ns/ui/minim/MinimAppCard;->builtW:I

    if-ne p1, p3, :cond_0

    iget p1, p0, Lio/github/ybshayu/ns/ui/minim/MinimAppCard;->builtH:I

    if-eq p2, p1, :cond_1

    :cond_0
    invoke-direct {p0}, Lio/github/ybshayu/ns/ui/minim/MinimAppCard;->rebuild()V

    .line 451
    :cond_1
    return-void
.end method

.method public refresh()V
    .locals 1

    .line 204
    const/4 v0, 0x0

    iput v0, p0, Lio/github/ybshayu/ns/ui/minim/MinimAppCard;->iconRetry:I

    .line 205
    invoke-direct {p0}, Lio/github/ybshayu/ns/ui/minim/MinimAppCard;->rebuild()V

    .line 206
    return-void
.end method

.method public setClock(Ljava/lang/String;)V
    .locals 1

    .line 215
    iget-object v0, p0, Lio/github/ybshayu/ns/ui/minim/MinimAppCard;->clock:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 216
    return-void
.end method

.method public setDate(Ljava/lang/String;)V
    .locals 1

    .line 210
    iget-object v0, p0, Lio/github/ybshayu/ns/ui/minim/MinimAppCard;->date:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 211
    return-void
.end method

.method public setExpanded(Z)V
    .locals 5

    .line 219
    if-eqz p1, :cond_0

    const/4 v0, 0x3

    goto :goto_0

    :cond_0
    const/4 v0, 0x2

    .line 220
    :goto_0
    iget v1, p0, Lio/github/ybshayu/ns/ui/minim/MinimAppCard;->cols:I

    const v2, 0x3f9c28f6    # 1.22f

    const/high16 v3, 0x3f800000    # 1.0f

    if-ne v0, v1, :cond_2

    iget v1, p0, Lio/github/ybshayu/ns/ui/minim/MinimAppCard;->sc:F

    if-eqz p1, :cond_1

    const v4, 0x3f9c28f6    # 1.22f

    goto :goto_1

    :cond_1
    const/high16 v4, 0x3f800000    # 1.0f

    :goto_1
    sub-float/2addr v1, v4

    invoke-static {v1}, Ljava/lang/Math;->abs(F)F

    move-result v1

    const v4, 0x3c23d70a    # 0.01f

    cmpg-float v1, v1, v4

    if-gez v1, :cond_2

    return-void

    .line 221
    :cond_2
    if-eqz p1, :cond_3

    goto :goto_2

    :cond_3
    const/high16 v2, 0x3f800000    # 1.0f

    :goto_2
    iput v2, p0, Lio/github/ybshayu/ns/ui/minim/MinimAppCard;->sc:F

    .line 222
    iput v0, p0, Lio/github/ybshayu/ns/ui/minim/MinimAppCard;->cols:I

    .line 223
    iget-object p1, p0, Lio/github/ybshayu/ns/ui/minim/MinimAppCard;->temp:Landroid/widget/TextView;

    const/high16 v0, 0x42a80000    # 84.0f

    mul-float v2, v2, v0

    const/4 v0, 0x0

    invoke-virtual {p1, v0, v2}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 224
    iget-object p1, p0, Lio/github/ybshayu/ns/ui/minim/MinimAppCard;->date:Landroid/widget/TextView;

    const/high16 v1, 0x41e00000    # 28.0f

    iget v2, p0, Lio/github/ybshayu/ns/ui/minim/MinimAppCard;->sc:F

    mul-float v2, v2, v1

    invoke-virtual {p1, v0, v2}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 225
    iget-object p1, p0, Lio/github/ybshayu/ns/ui/minim/MinimAppCard;->clock:Landroid/widget/TextView;

    const/high16 v1, 0x42c00000    # 96.0f

    iget v2, p0, Lio/github/ybshayu/ns/ui/minim/MinimAppCard;->sc:F

    mul-float v2, v2, v1

    invoke-virtual {p1, v0, v2}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 226
    iget-object p1, p0, Lio/github/ybshayu/ns/ui/minim/MinimAppCard;->location:Landroid/widget/TextView;

    const/high16 v1, 0x41900000    # 18.0f

    iget v2, p0, Lio/github/ybshayu/ns/ui/minim/MinimAppCard;->sc:F

    mul-float v2, v2, v1

    invoke-virtual {p1, v0, v2}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 227
    invoke-direct {p0}, Lio/github/ybshayu/ns/ui/minim/MinimAppCard;->rebuild()V

    .line 228
    return-void
.end method

.method public setListener(Lio/github/ybshayu/ns/ui/minim/MinimAppCard$Listener;)V
    .locals 0

    .line 193
    iput-object p1, p0, Lio/github/ybshayu/ns/ui/minim/MinimAppCard;->listener:Lio/github/ybshayu/ns/ui/minim/MinimAppCard$Listener;

    .line 194
    return-void
.end method

.method public update(Lio/github/ybshayu/ns/data/DataHub;)V
    .locals 6

    .line 232
    iget-object p1, p1, Lio/github/ybshayu/ns/data/DataHub;->weather:Lio/github/ybshayu/ns/data/DataHub$Weather;

    .line 233
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 234
    invoke-virtual {p1}, Lio/github/ybshayu/ns/data/DataHub$Weather;->usable()Z

    move-result v1

    if-eqz v1, :cond_2

    .line 235
    iget-object v1, p1, Lio/github/ybshayu/ns/data/DataHub$Weather;->windDir:Ljava/lang/String;

    if-eqz v1, :cond_1

    iget-object v1, p1, Lio/github/ybshayu/ns/data/DataHub$Weather;->windDir:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    if-lez v1, :cond_1

    .line 236
    iget-object v1, p1, Lio/github/ybshayu/ns/data/DataHub$Weather;->windDir:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 237
    iget-object v1, p1, Lio/github/ybshayu/ns/data/DataHub$Weather;->windDir:Ljava/lang/String;

    const-string v2, "\u98ce"

    invoke-virtual {v1, v2}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 238
    :cond_0
    const-string v1, " "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 240
    :cond_1
    iget-object v1, p1, Lio/github/ybshayu/ns/data/DataHub$Weather;->windPower:Ljava/lang/String;

    if-eqz v1, :cond_2

    iget-object v1, p1, Lio/github/ybshayu/ns/data/DataHub$Weather;->windPower:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    if-lez v1, :cond_2

    iget-object v1, p1, Lio/github/ybshayu/ns/data/DataHub$Weather;->windPower:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " \u7ea7"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 242
    :cond_2
    invoke-virtual {p1}, Lio/github/ybshayu/ns/data/DataHub$Weather;->usable()Z

    move-result v1

    if-eqz v1, :cond_3

    .line 243
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget v2, p1, Lio/github/ybshayu/ns/data/DataHub$Weather;->temp:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, "|"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p1, Lio/github/ybshayu/ns/data/DataHub$Weather;->text:Ljava/lang/String;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p1, Lio/github/ybshayu/ns/data/DataHub$Weather;->city:Ljava/lang/String;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p1, Lio/github/ybshayu/ns/data/DataHub$Weather;->reportTime:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    goto :goto_0

    .line 244
    :cond_3
    iget-boolean v1, p1, Lio/github/ybshayu/ns/data/DataHub$Weather;->loading:Z

    if-eqz v1, :cond_4

    const-string v1, "loading"

    goto :goto_0

    :cond_4
    const-string v1, "none"

    .line 245
    :goto_0
    iget-object v2, p0, Lio/github/ybshayu/ns/ui/minim/MinimAppCard;->lastWeatherKey:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_5

    return-void

    .line 246
    :cond_5
    iput-object v1, p0, Lio/github/ybshayu/ns/ui/minim/MinimAppCard;->lastWeatherKey:Ljava/lang/String;

    .line 251
    iget-object v1, p0, Lio/github/ybshayu/ns/ui/minim/MinimAppCard;->wxIco:Landroid/widget/ImageView;

    invoke-virtual {p1}, Lio/github/ybshayu/ns/data/DataHub$Weather;->usable()Z

    move-result v2

    if-eqz v2, :cond_6

    iget v2, p1, Lio/github/ybshayu/ns/data/DataHub$Weather;->code:I

    goto :goto_1

    :cond_6
    const/4 v2, -0x1

    :goto_1
    invoke-static {v2}, Lio/github/ybshayu/ns/ui/IconPaths;->weather(I)Ljava/lang/String;

    move-result-object v2

    const/16 v3, 0x48

    .line 252
    invoke-static {}, Lio/github/ybshayu/ns/ui/minim/MinimSkin;->tx()I

    move-result v4

    invoke-static {}, Lio/github/ybshayu/ns/ui/minim/MinimSkin;->tx()I

    move-result v5

    .line 251
    invoke-static {v2, v3, v4, v5}, Lio/github/ybshayu/ns/ui/Vec;->minim(Ljava/lang/String;III)Landroid/graphics/Bitmap;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    .line 253
    invoke-virtual {p1}, Lio/github/ybshayu/ns/data/DataHub$Weather;->usable()Z

    move-result v1

    const-string v2, ""

    if-eqz v1, :cond_9

    .line 254
    iget-object v1, p0, Lio/github/ybshayu/ns/ui/minim/MinimAppCard;->temp:Landroid/widget/TextView;

    iget v3, p1, Lio/github/ybshayu/ns/data/DataHub$Weather;->temp:I

    invoke-static {v3}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3}, Lio/github/ybshayu/ns/ui/Ui;->setText(Landroid/widget/TextView;Ljava/lang/CharSequence;)V

    .line 255
    iget-object v1, p0, Lio/github/ybshayu/ns/ui/minim/MinimAppCard;->tempUnit:Landroid/widget/TextView;

    const/4 v3, 0x0

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setVisibility(I)V

    .line 256
    iget-object v1, p0, Lio/github/ybshayu/ns/ui/minim/MinimAppCard;->wx:Landroid/widget/TextView;

    iget-object v3, p1, Lio/github/ybshayu/ns/data/DataHub$Weather;->text:Ljava/lang/String;

    invoke-static {v1, v3}, Lio/github/ybshayu/ns/ui/Ui;->setText(Landroid/widget/TextView;Ljava/lang/CharSequence;)V

    .line 257
    iget-object v1, p0, Lio/github/ybshayu/ns/ui/minim/MinimAppCard;->location:Landroid/widget/TextView;

    iget-object v3, p1, Lio/github/ybshayu/ns/data/DataHub$Weather;->city:Ljava/lang/String;

    invoke-static {v1, v3}, Lio/github/ybshayu/ns/ui/Ui;->setText(Landroid/widget/TextView;Ljava/lang/CharSequence;)V

    .line 258
    iget-object v1, p0, Lio/github/ybshayu/ns/ui/minim/MinimAppCard;->meta:Landroid/widget/TextView;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result v3

    if-lez v3, :cond_7

    goto :goto_2

    :cond_7
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v3, p1, Lio/github/ybshayu/ns/data/DataHub$Weather;->city:Ljava/lang/String;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, " \u00b7 \u70b9\u51fb\u5237\u65b0"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :goto_2
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lio/github/ybshayu/ns/ui/Ui;->setText(Landroid/widget/TextView;Ljava/lang/CharSequence;)V

    .line 259
    iget-object v0, p0, Lio/github/ybshayu/ns/ui/minim/MinimAppCard;->update:Landroid/widget/TextView;

    iget-object v1, p1, Lio/github/ybshayu/ns/data/DataHub$Weather;->reportTime:Ljava/lang/String;

    if-eqz v1, :cond_8

    iget-object v1, p1, Lio/github/ybshayu/ns/data/DataHub$Weather;->reportTime:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    const/16 v3, 0x10

    if-lt v1, v3, :cond_8

    .line 260
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object p1, p1, Lio/github/ybshayu/ns/data/DataHub$Weather;->reportTime:Ljava/lang/String;

    const/16 v2, 0xb

    invoke-virtual {p1, v2, v3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " \u66f4\u65b0"

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    goto :goto_3

    :cond_8
    nop

    .line 259
    :goto_3
    invoke-static {v0, v2}, Lio/github/ybshayu/ns/ui/Ui;->setText(Landroid/widget/TextView;Ljava/lang/CharSequence;)V

    goto :goto_4

    .line 261
    :cond_9
    iget-boolean p1, p1, Lio/github/ybshayu/ns/data/DataHub$Weather;->loading:Z

    const/16 v0, 0x8

    const-string v1, "--"

    if-eqz p1, :cond_a

    .line 262
    iget-object p1, p0, Lio/github/ybshayu/ns/ui/minim/MinimAppCard;->temp:Landroid/widget/TextView;

    invoke-static {p1, v1}, Lio/github/ybshayu/ns/ui/Ui;->setText(Landroid/widget/TextView;Ljava/lang/CharSequence;)V

    .line 263
    iget-object p1, p0, Lio/github/ybshayu/ns/ui/minim/MinimAppCard;->tempUnit:Landroid/widget/TextView;

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setVisibility(I)V

    .line 264
    iget-object p1, p0, Lio/github/ybshayu/ns/ui/minim/MinimAppCard;->wx:Landroid/widget/TextView;

    invoke-static {p1, v2}, Lio/github/ybshayu/ns/ui/Ui;->setText(Landroid/widget/TextView;Ljava/lang/CharSequence;)V

    .line 265
    iget-object p1, p0, Lio/github/ybshayu/ns/ui/minim/MinimAppCard;->location:Landroid/widget/TextView;

    invoke-static {p1, v2}, Lio/github/ybshayu/ns/ui/Ui;->setText(Landroid/widget/TextView;Ljava/lang/CharSequence;)V

    .line 266
    iget-object p1, p0, Lio/github/ybshayu/ns/ui/minim/MinimAppCard;->meta:Landroid/widget/TextView;

    const-string v0, "\u5929\u6c14\u83b7\u53d6\u4e2d\u2026"

    invoke-static {p1, v0}, Lio/github/ybshayu/ns/ui/Ui;->setText(Landroid/widget/TextView;Ljava/lang/CharSequence;)V

    .line 267
    iget-object p1, p0, Lio/github/ybshayu/ns/ui/minim/MinimAppCard;->update:Landroid/widget/TextView;

    invoke-static {p1, v2}, Lio/github/ybshayu/ns/ui/Ui;->setText(Landroid/widget/TextView;Ljava/lang/CharSequence;)V

    goto :goto_4

    .line 269
    :cond_a
    iget-object p1, p0, Lio/github/ybshayu/ns/ui/minim/MinimAppCard;->temp:Landroid/widget/TextView;

    invoke-static {p1, v1}, Lio/github/ybshayu/ns/ui/Ui;->setText(Landroid/widget/TextView;Ljava/lang/CharSequence;)V

    .line 270
    iget-object p1, p0, Lio/github/ybshayu/ns/ui/minim/MinimAppCard;->tempUnit:Landroid/widget/TextView;

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setVisibility(I)V

    .line 271
    iget-object p1, p0, Lio/github/ybshayu/ns/ui/minim/MinimAppCard;->wx:Landroid/widget/TextView;

    invoke-static {p1, v2}, Lio/github/ybshayu/ns/ui/Ui;->setText(Landroid/widget/TextView;Ljava/lang/CharSequence;)V

    .line 272
    iget-object p1, p0, Lio/github/ybshayu/ns/ui/minim/MinimAppCard;->location:Landroid/widget/TextView;

    invoke-static {p1, v2}, Lio/github/ybshayu/ns/ui/Ui;->setText(Landroid/widget/TextView;Ljava/lang/CharSequence;)V

    .line 273
    iget-object p1, p0, Lio/github/ybshayu/ns/ui/minim/MinimAppCard;->meta:Landroid/widget/TextView;

    const-string v0, "\u5929\u6c14\u6682\u65e0 \u00b7 \u70b9\u51fb\u91cd\u8bd5"

    invoke-static {p1, v0}, Lio/github/ybshayu/ns/ui/Ui;->setText(Landroid/widget/TextView;Ljava/lang/CharSequence;)V

    .line 274
    iget-object p1, p0, Lio/github/ybshayu/ns/ui/minim/MinimAppCard;->update:Landroid/widget/TextView;

    invoke-static {p1, v2}, Lio/github/ybshayu/ns/ui/Ui;->setText(Landroid/widget/TextView;Ljava/lang/CharSequence;)V

    .line 276
    :goto_4
    return-void
.end method
