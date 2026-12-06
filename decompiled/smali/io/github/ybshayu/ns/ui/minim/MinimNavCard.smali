.class public Lio/github/ybshayu/ns/ui/minim/MinimNavCard;
.super Lio/github/ybshayu/ns/ui/minim/RoundedCard;
.source "MinimNavCard.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lio/github/ybshayu/ns/ui/minim/MinimNavCard$Listener;
    }
.end annotation


# static fields
.field private static final MAX_LANES:I = 0x8


# instance fields
.field private final arrow:Landroid/widget/ImageView;

.field private final camDistVal:Landroid/widget/TextView;

.field private final camLimit:Landroid/widget/TextView;

.field private final camPanel:Landroid/widget/LinearLayout;

.field private final camSpeedVal:Landroid/widget/TextView;

.field private final car:Lio/github/ybshayu/ns/ui/minim/MinimCarView;

.field private final cjBar:Landroid/widget/LinearLayout;

.field private final cjEst:Landroid/widget/TextView;

.field private final cjJy:Landroid/widget/ImageView;

.field private final cjRemain:Landroid/widget/TextView;

.field private final dist:Landroid/widget/TextView;

.field private expanded:Z

.field private final hldLamp:Landroid/widget/ImageView;

.field private final hldRow:Landroid/widget/LinearLayout;

.field private final hldSec:Landroid/widget/TextView;

.field private final hldTxt:Landroid/widget/TextView;

.field private final laneRow:Landroid/widget/LinearLayout;

.field private final laneTip:Landroid/widget/TextView;

.field private lastArrowRes:I

.field private lastHldStatus:I

.field private lastLaneAdv:[Z

.field private lastLaneCount:I

.field private lastLaneIcons:[I

.field private lastTmcHash:I

.field private listener:Lio/github/ybshayu/ns/ui/minim/MinimNavCard$Listener;

.field private final nvMain:Landroid/widget/LinearLayout;

.field private final quickRow:Landroid/widget/LinearLayout;

.field private final roadName:Landroid/widget/TextView;

.field private sc:F

.field private final spdWrap:Landroid/widget/LinearLayout;

.field private final speed:Landroid/widget/TextView;

.field private final speedUnit:Landroid/widget/TextView;

.field private final textsCol:Landroid/widget/LinearLayout;

.field private final tmcBar:Landroid/widget/LinearLayout;

.field private final topCard:Landroid/widget/LinearLayout;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 34

    .line 94
    move-object/from16 v1, p0

    move-object/from16 v2, p1

    invoke-direct/range {p0 .. p1}, Lio/github/ybshayu/ns/ui/minim/RoundedCard;-><init>(Landroid/content/Context;)V

    .line 83
    const/high16 v3, 0x3f800000    # 1.0f

    iput v3, v1, Lio/github/ybshayu/ns/ui/minim/MinimNavCard;->sc:F

    .line 86
    const/4 v4, -0x1

    iput v4, v1, Lio/github/ybshayu/ns/ui/minim/MinimNavCard;->lastLaneCount:I

    .line 87
    const/4 v5, 0x0

    new-array v0, v5, [I

    iput-object v0, v1, Lio/github/ybshayu/ns/ui/minim/MinimNavCard;->lastLaneIcons:[I

    .line 88
    new-array v0, v5, [Z

    iput-object v0, v1, Lio/github/ybshayu/ns/ui/minim/MinimNavCard;->lastLaneAdv:[Z

    .line 89
    const/high16 v0, -0x80000000

    iput v0, v1, Lio/github/ybshayu/ns/ui/minim/MinimNavCard;->lastTmcHash:I

    .line 90
    iput v0, v1, Lio/github/ybshayu/ns/ui/minim/MinimNavCard;->lastArrowRes:I

    .line 91
    const/16 v0, -0x63

    iput v0, v1, Lio/github/ybshayu/ns/ui/minim/MinimNavCard;->lastHldStatus:I

    .line 96
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    sget-object v6, Landroid/graphics/drawable/GradientDrawable$Orientation;->TOP_BOTTOM:Landroid/graphics/drawable/GradientDrawable$Orientation;

    .line 99
    invoke-static {}, Lio/github/ybshayu/ns/ui/minim/MinimSkin;->night()Z

    move-result v7

    const/4 v8, 0x2

    if-eqz v7, :cond_0

    .line 100
    new-array v7, v8, [I

    fill-array-data v7, :array_0

    goto :goto_0

    .line 101
    :cond_0
    new-array v7, v8, [I

    fill-array-data v7, :array_1

    :goto_0
    invoke-direct {v0, v6, v7}, Landroid/graphics/drawable/GradientDrawable;-><init>(Landroid/graphics/drawable/GradientDrawable$Orientation;[I)V

    .line 102
    const/4 v6, 0x0

    invoke-virtual {v0, v6}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 103
    invoke-virtual {v1, v0}, Lio/github/ybshayu/ns/ui/minim/MinimNavCard;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 109
    invoke-static/range {p1 .. p1}, Lio/github/ybshayu/ns/ui/Ui;->col(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v6

    .line 110
    new-instance v0, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v0, v4, v4}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v6, v0}, Lio/github/ybshayu/ns/ui/minim/MinimNavCard;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 112
    new-instance v0, Lio/github/ybshayu/ns/ui/minim/MinimCarView;

    invoke-direct {v0, v2}, Lio/github/ybshayu/ns/ui/minim/MinimCarView;-><init>(Landroid/content/Context;)V

    iput-object v0, v1, Lio/github/ybshayu/ns/ui/minim/MinimNavCard;->car:Lio/github/ybshayu/ns/ui/minim/MinimCarView;

    .line 115
    invoke-static/range {p1 .. p1}, Lio/github/ybshayu/ns/ui/Ui;->col(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v0

    iput-object v0, v1, Lio/github/ybshayu/ns/ui/minim/MinimNavCard;->topCard:Landroid/widget/LinearLayout;

    .line 116
    new-instance v7, Landroid/graphics/drawable/GradientDrawable;

    sget-object v9, Landroid/graphics/drawable/GradientDrawable$Orientation;->TOP_BOTTOM:Landroid/graphics/drawable/GradientDrawable$Orientation;

    .line 118
    invoke-static {}, Lio/github/ybshayu/ns/ui/minim/MinimSkin;->night()Z

    move-result v10

    if-eqz v10, :cond_1

    .line 119
    new-array v10, v8, [I

    fill-array-data v10, :array_2

    goto :goto_1

    .line 120
    :cond_1
    new-array v10, v8, [I

    fill-array-data v10, :array_3

    :goto_1
    invoke-direct {v7, v9, v10}, Landroid/graphics/drawable/GradientDrawable;-><init>(Landroid/graphics/drawable/GradientDrawable$Orientation;[I)V

    .line 116
    invoke-virtual {v0, v7}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 121
    nop

    .line 123
    :try_start_0
    iget-object v0, v1, Lio/github/ybshayu/ns/ui/minim/MinimNavCard;->topCard:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    check-cast v0, Landroid/graphics/drawable/GradientDrawable;

    .line 124
    const/high16 v7, 0x41900000    # 18.0f

    invoke-direct {v1, v7}, Lio/github/ybshayu/ns/ui/minim/MinimNavCard;->s(F)I

    move-result v7

    int-to-float v7, v7

    invoke-virtual {v0, v7}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 126
    goto :goto_2

    .line 125
    :catchall_0
    move-exception v0

    .line 128
    :goto_2
    invoke-static/range {p1 .. p1}, Lio/github/ybshayu/ns/ui/Ui;->row(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v0

    iput-object v0, v1, Lio/github/ybshayu/ns/ui/minim/MinimNavCard;->nvMain:Landroid/widget/LinearLayout;

    .line 129
    const/16 v7, 0x10

    invoke-virtual {v0, v7}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 131
    new-instance v0, Landroid/widget/ImageView;

    invoke-direct {v0, v2}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    iput-object v0, v1, Lio/github/ybshayu/ns/ui/minim/MinimNavCard;->arrow:Landroid/widget/ImageView;

    .line 132
    sget-object v9, Landroid/widget/ImageView$ScaleType;->FIT_CENTER:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v0, v9}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    .line 133
    iget-object v0, v1, Lio/github/ybshayu/ns/ui/minim/MinimNavCard;->arrow:Landroid/widget/ImageView;

    const/16 v9, 0x8

    invoke-virtual {v0, v9}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 134
    iget-object v0, v1, Lio/github/ybshayu/ns/ui/minim/MinimNavCard;->nvMain:Landroid/widget/LinearLayout;

    iget-object v10, v1, Lio/github/ybshayu/ns/ui/minim/MinimNavCard;->arrow:Landroid/widget/ImageView;

    const/16 v11, 0x60

    invoke-static {v11, v11}, Lio/github/ybshayu/ns/ui/Ui;->lp(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v11

    invoke-virtual {v0, v10, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 136
    invoke-static/range {p1 .. p1}, Lio/github/ybshayu/ns/ui/Ui;->col(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v0

    iput-object v0, v1, Lio/github/ybshayu/ns/ui/minim/MinimNavCard;->textsCol:Landroid/widget/LinearLayout;

    .line 137
    invoke-virtual {v0, v9}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 138
    invoke-static {}, Lio/github/ybshayu/ns/ui/minim/MinimSkin;->tx()I

    move-result v0

    const-string v10, ""

    const/high16 v11, 0x42080000    # 34.0f

    const/4 v12, 0x1

    invoke-static {v2, v10, v11, v0, v12}, Lio/github/ybshayu/ns/ui/Ui;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v0

    iput-object v0, v1, Lio/github/ybshayu/ns/ui/minim/MinimNavCard;->dist:Landroid/widget/TextView;

    .line 139
    invoke-virtual {v0, v12}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 140
    iget-object v0, v1, Lio/github/ybshayu/ns/ui/minim/MinimNavCard;->dist:Landroid/widget/TextView;

    sget-object v13, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v0, v13}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 141
    const/high16 v0, 0x41700000    # 15.0f

    invoke-static {}, Lio/github/ybshayu/ns/ui/minim/MinimSkin;->tx2()I

    move-result v13

    invoke-static {v2, v10, v0, v13, v5}, Lio/github/ybshayu/ns/ui/Ui;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v0

    iput-object v0, v1, Lio/github/ybshayu/ns/ui/minim/MinimNavCard;->roadName:Landroid/widget/TextView;

    .line 142
    invoke-virtual {v0, v12}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 143
    iget-object v0, v1, Lio/github/ybshayu/ns/ui/minim/MinimNavCard;->roadName:Landroid/widget/TextView;

    sget-object v13, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v0, v13}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 144
    iget-object v0, v1, Lio/github/ybshayu/ns/ui/minim/MinimNavCard;->textsCol:Landroid/widget/LinearLayout;

    iget-object v13, v1, Lio/github/ybshayu/ns/ui/minim/MinimNavCard;->dist:Landroid/widget/TextView;

    invoke-virtual {v0, v13}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 145
    iget-object v0, v1, Lio/github/ybshayu/ns/ui/minim/MinimNavCard;->textsCol:Landroid/widget/LinearLayout;

    iget-object v13, v1, Lio/github/ybshayu/ns/ui/minim/MinimNavCard;->roadName:Landroid/widget/TextView;

    const/4 v14, -0x2

    const/4 v15, -0x2

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x4

    const/16 v19, 0x0

    const/16 v20, 0x0

    invoke-static/range {v14 .. v20}, Lio/github/ybshayu/ns/ui/Ui;->lpm(IIFIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v14

    invoke-virtual {v0, v13, v14}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 146
    iget-object v0, v1, Lio/github/ybshayu/ns/ui/minim/MinimNavCard;->nvMain:Landroid/widget/LinearLayout;

    iget-object v13, v1, Lio/github/ybshayu/ns/ui/minim/MinimNavCard;->textsCol:Landroid/widget/LinearLayout;

    const/4 v14, 0x0

    const/high16 v16, 0x3f800000    # 1.0f

    const/16 v17, 0xe

    const/16 v18, 0x0

    invoke-static/range {v14 .. v20}, Lio/github/ybshayu/ns/ui/Ui;->lpm(IIFIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v14

    invoke-virtual {v0, v13, v14}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 148
    invoke-static/range {p1 .. p1}, Lio/github/ybshayu/ns/ui/Ui;->row(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v0

    iput-object v0, v1, Lio/github/ybshayu/ns/ui/minim/MinimNavCard;->spdWrap:Landroid/widget/LinearLayout;

    .line 149
    const/16 v13, 0x11

    invoke-virtual {v0, v13}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 150
    const/high16 v0, 0x42a00000    # 80.0f

    invoke-static {}, Lio/github/ybshayu/ns/ui/minim/MinimSkin;->tx()I

    move-result v14

    const-string v15, "0"

    invoke-static {v2, v15, v0, v14, v12}, Lio/github/ybshayu/ns/ui/Ui;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v0

    iput-object v0, v1, Lio/github/ybshayu/ns/ui/minim/MinimNavCard;->speed:Landroid/widget/TextView;

    .line 151
    invoke-virtual {v0, v12}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 152
    iget-object v0, v1, Lio/github/ybshayu/ns/ui/minim/MinimNavCard;->spdWrap:Landroid/widget/LinearLayout;

    iget-object v14, v1, Lio/github/ybshayu/ns/ui/minim/MinimNavCard;->speed:Landroid/widget/TextView;

    invoke-virtual {v0, v14}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 153
    invoke-static {}, Lio/github/ybshayu/ns/ui/minim/MinimSkin;->tx2()I

    move-result v0

    const-string v14, "km/h"

    const/high16 v15, 0x41800000    # 16.0f

    invoke-static {v2, v14, v15, v0, v5}, Lio/github/ybshayu/ns/ui/Ui;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v0

    iput-object v0, v1, Lio/github/ybshayu/ns/ui/minim/MinimNavCard;->speedUnit:Landroid/widget/TextView;

    .line 154
    iget-object v8, v1, Lio/github/ybshayu/ns/ui/minim/MinimNavCard;->spdWrap:Landroid/widget/LinearLayout;

    const/16 v17, -0x2

    const/16 v18, -0x2

    const/16 v19, 0x0

    const/16 v20, 0x6

    const/16 v21, 0x0

    const/16 v22, 0x0

    const/16 v23, 0x0

    invoke-static/range {v17 .. v23}, Lio/github/ybshayu/ns/ui/Ui;->lpm(IIFIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v11

    invoke-virtual {v8, v0, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 155
    iget-object v0, v1, Lio/github/ybshayu/ns/ui/minim/MinimNavCard;->nvMain:Landroid/widget/LinearLayout;

    iget-object v8, v1, Lio/github/ybshayu/ns/ui/minim/MinimNavCard;->spdWrap:Landroid/widget/LinearLayout;

    const/4 v11, -0x2

    invoke-static {v5, v11, v3}, Lio/github/ybshayu/ns/ui/Ui;->lp(IIF)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v7

    invoke-virtual {v0, v8, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 157
    iget-object v0, v1, Lio/github/ybshayu/ns/ui/minim/MinimNavCard;->topCard:Landroid/widget/LinearLayout;

    iget-object v7, v1, Lio/github/ybshayu/ns/ui/minim/MinimNavCard;->nvMain:Landroid/widget/LinearLayout;

    invoke-static {v4, v11}, Lio/github/ybshayu/ns/ui/Ui;->lp(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v8

    invoke-virtual {v0, v7, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 160
    invoke-static/range {p1 .. p1}, Lio/github/ybshayu/ns/ui/Ui;->row(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v0

    iput-object v0, v1, Lio/github/ybshayu/ns/ui/minim/MinimNavCard;->laneRow:Landroid/widget/LinearLayout;

    .line 161
    invoke-virtual {v0, v13}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 162
    iget-object v0, v1, Lio/github/ybshayu/ns/ui/minim/MinimNavCard;->laneRow:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v9}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 163
    iget-object v0, v1, Lio/github/ybshayu/ns/ui/minim/MinimNavCard;->topCard:Landroid/widget/LinearLayout;

    iget-object v7, v1, Lio/github/ybshayu/ns/ui/minim/MinimNavCard;->laneRow:Landroid/widget/LinearLayout;

    invoke-static {v4, v11}, Lio/github/ybshayu/ns/ui/Ui;->lp(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v8

    invoke-virtual {v0, v7, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 164
    invoke-static {}, Lio/github/ybshayu/ns/ui/minim/MinimSkin;->acc()I

    move-result v0

    invoke-static {v2, v10, v15, v0, v12}, Lio/github/ybshayu/ns/ui/Ui;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v0

    iput-object v0, v1, Lio/github/ybshayu/ns/ui/minim/MinimNavCard;->laneTip:Landroid/widget/TextView;

    .line 165
    invoke-virtual {v0, v13}, Landroid/widget/TextView;->setGravity(I)V

    .line 166
    iget-object v0, v1, Lio/github/ybshayu/ns/ui/minim/MinimNavCard;->laneTip:Landroid/widget/TextView;

    invoke-virtual {v0, v12}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 167
    iget-object v0, v1, Lio/github/ybshayu/ns/ui/minim/MinimNavCard;->laneTip:Landroid/widget/TextView;

    sget-object v7, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v0, v7}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 168
    iget-object v0, v1, Lio/github/ybshayu/ns/ui/minim/MinimNavCard;->laneTip:Landroid/widget/TextView;

    invoke-virtual {v0, v9}, Landroid/widget/TextView;->setVisibility(I)V

    .line 169
    iget-object v0, v1, Lio/github/ybshayu/ns/ui/minim/MinimNavCard;->topCard:Landroid/widget/LinearLayout;

    iget-object v7, v1, Lio/github/ybshayu/ns/ui/minim/MinimNavCard;->laneTip:Landroid/widget/TextView;

    const/16 v25, -0x1

    const/16 v26, -0x2

    const/16 v27, 0x0

    const/16 v28, 0x0

    const/16 v29, 0x4

    const/16 v30, 0x0

    const/16 v31, 0x0

    invoke-static/range {v25 .. v31}, Lio/github/ybshayu/ns/ui/Ui;->lpm(IIFIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v8

    invoke-virtual {v0, v7, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 171
    iget-object v0, v1, Lio/github/ybshayu/ns/ui/minim/MinimNavCard;->topCard:Landroid/widget/LinearLayout;

    const/16 v28, 0x18

    const/16 v29, 0x32

    const/16 v30, 0x18

    invoke-static/range {v25 .. v31}, Lio/github/ybshayu/ns/ui/Ui;->lpm(IIFIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v7

    invoke-virtual {v6, v0, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 174
    invoke-static/range {p1 .. p1}, Lio/github/ybshayu/ns/ui/Ui;->row(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v0

    iput-object v0, v1, Lio/github/ybshayu/ns/ui/minim/MinimNavCard;->hldRow:Landroid/widget/LinearLayout;

    .line 175
    invoke-virtual {v0, v13}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 176
    iget-object v0, v1, Lio/github/ybshayu/ns/ui/minim/MinimNavCard;->hldRow:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v9}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 177
    iget-object v0, v1, Lio/github/ybshayu/ns/ui/minim/MinimNavCard;->hldRow:Landroid/widget/LinearLayout;

    const/16 v7, 0x12

    const/4 v8, 0x6

    const/16 v11, 0x10

    invoke-virtual {v0, v11, v8, v7, v8}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 178
    iget-object v0, v1, Lio/github/ybshayu/ns/ui/minim/MinimNavCard;->hldRow:Landroid/widget/LinearLayout;

    invoke-static {}, Lio/github/ybshayu/ns/ui/minim/MinimSkin;->panelFill()I

    move-result v7

    invoke-static {}, Lio/github/ybshayu/ns/ui/minim/MinimSkin;->panelBrd()I

    move-result v11

    const/high16 v8, 0x41400000    # 12.0f

    invoke-static {v8, v7, v11}, Lio/github/ybshayu/ns/ui/Ui;->glass(FII)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v7

    invoke-virtual {v0, v7}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 179
    new-instance v0, Landroid/widget/ImageView;

    invoke-direct {v0, v2}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    iput-object v0, v1, Lio/github/ybshayu/ns/ui/minim/MinimNavCard;->hldLamp:Landroid/widget/ImageView;

    .line 180
    sget-object v7, Landroid/widget/ImageView$ScaleType;->FIT_CENTER:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v0, v7}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    .line 181
    iget-object v0, v1, Lio/github/ybshayu/ns/ui/minim/MinimNavCard;->hldRow:Landroid/widget/LinearLayout;

    iget-object v7, v1, Lio/github/ybshayu/ns/ui/minim/MinimNavCard;->hldLamp:Landroid/widget/ImageView;

    const/16 v25, 0x28

    const/16 v26, 0x28

    const/16 v28, 0x0

    const/16 v29, 0x0

    const/16 v30, 0x0

    invoke-static/range {v25 .. v31}, Lio/github/ybshayu/ns/ui/Ui;->lpm(IIFIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v11

    invoke-virtual {v0, v7, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 182
    invoke-static {}, Lio/github/ybshayu/ns/ui/minim/MinimSkin;->tx()I

    move-result v0

    const/high16 v7, 0x42080000    # 34.0f

    invoke-static {v2, v10, v7, v0, v12}, Lio/github/ybshayu/ns/ui/Ui;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v0

    iput-object v0, v1, Lio/github/ybshayu/ns/ui/minim/MinimNavCard;->hldSec:Landroid/widget/TextView;

    .line 183
    iget-object v7, v1, Lio/github/ybshayu/ns/ui/minim/MinimNavCard;->hldRow:Landroid/widget/LinearLayout;

    const/16 v19, -0x2

    const/16 v20, -0x2

    const/16 v21, 0x0

    const/16 v22, 0xa

    const/16 v24, 0x0

    const/16 v25, 0x0

    invoke-static/range {v19 .. v25}, Lio/github/ybshayu/ns/ui/Ui;->lpm(IIFIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v11

    invoke-virtual {v7, v0, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 184
    invoke-static {}, Lio/github/ybshayu/ns/ui/minim/MinimSkin;->tx2()I

    move-result v0

    const/high16 v7, 0x41600000    # 14.0f

    invoke-static {v2, v10, v7, v0, v5}, Lio/github/ybshayu/ns/ui/Ui;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v0

    iput-object v0, v1, Lio/github/ybshayu/ns/ui/minim/MinimNavCard;->hldTxt:Landroid/widget/TextView;

    .line 185
    iget-object v11, v1, Lio/github/ybshayu/ns/ui/minim/MinimNavCard;->hldRow:Landroid/widget/LinearLayout;

    const/16 v22, 0x8

    const/16 v23, 0x1

    invoke-static/range {v19 .. v25}, Lio/github/ybshayu/ns/ui/Ui;->lpm(IIFIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v7

    invoke-virtual {v11, v0, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 186
    iget-object v0, v1, Lio/github/ybshayu/ns/ui/minim/MinimNavCard;->hldRow:Landroid/widget/LinearLayout;

    const/16 v19, -0x1

    const/16 v22, 0x18

    const/16 v23, 0xe

    const/16 v24, 0x18

    invoke-static/range {v19 .. v25}, Lio/github/ybshayu/ns/ui/Ui;->lpm(IIFIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v7

    invoke-virtual {v6, v0, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 189
    invoke-static/range {p1 .. p1}, Lio/github/ybshayu/ns/ui/Ui;->row(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v0

    iput-object v0, v1, Lio/github/ybshayu/ns/ui/minim/MinimNavCard;->camPanel:Landroid/widget/LinearLayout;

    .line 190
    const/16 v7, 0x10

    invoke-virtual {v0, v7}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 191
    iget-object v0, v1, Lio/github/ybshayu/ns/ui/minim/MinimNavCard;->camPanel:Landroid/widget/LinearLayout;

    const/16 v11, 0xc

    invoke-virtual {v0, v11, v9, v7, v9}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 192
    iget-object v0, v1, Lio/github/ybshayu/ns/ui/minim/MinimNavCard;->camPanel:Landroid/widget/LinearLayout;

    invoke-static {}, Lio/github/ybshayu/ns/ui/minim/MinimSkin;->panelFill()I

    move-result v7

    invoke-static {}, Lio/github/ybshayu/ns/ui/minim/MinimSkin;->panelBrd()I

    move-result v11

    invoke-static {v15, v7, v11}, Lio/github/ybshayu/ns/ui/Ui;->glass(FII)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v7

    invoke-virtual {v0, v7}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 193
    iget-object v0, v1, Lio/github/ybshayu/ns/ui/minim/MinimNavCard;->camPanel:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v9}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 194
    const/high16 v0, 0x41c00000    # 24.0f

    const v7, -0xddddde

    const-string v11, "60"

    invoke-static {v2, v11, v0, v7, v12}, Lio/github/ybshayu/ns/ui/Ui;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v0

    iput-object v0, v1, Lio/github/ybshayu/ns/ui/minim/MinimNavCard;->camLimit:Landroid/widget/TextView;

    .line 195
    invoke-virtual {v0, v13}, Landroid/widget/TextView;->setGravity(I)V

    .line 196
    iget-object v0, v1, Lio/github/ybshayu/ns/ui/minim/MinimNavCard;->camLimit:Landroid/widget/TextView;

    const v7, 0x7f010076

    invoke-virtual {v0, v7}, Landroid/widget/TextView;->setBackgroundResource(I)V

    .line 197
    iget-object v0, v1, Lio/github/ybshayu/ns/ui/minim/MinimNavCard;->camPanel:Landroid/widget/LinearLayout;

    iget-object v7, v1, Lio/github/ybshayu/ns/ui/minim/MinimNavCard;->camLimit:Landroid/widget/TextView;

    const/16 v11, 0x40

    invoke-static {v11, v11}, Lio/github/ybshayu/ns/ui/Ui;->lp(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v11

    invoke-virtual {v0, v7, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 199
    invoke-static/range {p1 .. p1}, Lio/github/ybshayu/ns/ui/Ui;->col(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v0

    .line 200
    invoke-virtual {v0, v12}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 201
    invoke-static {}, Lio/github/ybshayu/ns/ui/minim/MinimSkin;->tx3()I

    move-result v7

    const-string v11, "\u5f53\u524d\u8f66\u901f"

    invoke-static {v2, v11, v8, v7, v5}, Lio/github/ybshayu/ns/ui/Ui;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v7

    invoke-virtual {v0, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 202
    invoke-static/range {p1 .. p1}, Lio/github/ybshayu/ns/ui/Ui;->row(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v7

    .line 203
    const/16 v11, 0x10

    invoke-virtual {v7, v11}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 204
    invoke-static {}, Lio/github/ybshayu/ns/ui/minim/MinimSkin;->tx()I

    move-result v11

    const-string v13, "--"

    const/high16 v15, 0x41e00000    # 28.0f

    invoke-static {v2, v13, v15, v11, v12}, Lio/github/ybshayu/ns/ui/Ui;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v11

    iput-object v11, v1, Lio/github/ybshayu/ns/ui/minim/MinimNavCard;->camSpeedVal:Landroid/widget/TextView;

    .line 205
    invoke-virtual {v7, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 206
    const/high16 v11, 0x41300000    # 11.0f

    invoke-static {}, Lio/github/ybshayu/ns/ui/minim/MinimSkin;->tx3()I

    move-result v9

    invoke-static {v2, v14, v11, v9, v5}, Lio/github/ybshayu/ns/ui/Ui;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v9

    const/16 v27, -0x2

    const/16 v28, -0x2

    const/16 v29, 0x0

    const/16 v30, 0x4

    const/16 v32, 0x0

    const/16 v33, 0x0

    .line 207
    invoke-static/range {v27 .. v33}, Lio/github/ybshayu/ns/ui/Ui;->lpm(IIFIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v11

    .line 206
    invoke-virtual {v7, v9, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 208
    invoke-virtual {v0, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 209
    iget-object v7, v1, Lio/github/ybshayu/ns/ui/minim/MinimNavCard;->camPanel:Landroid/widget/LinearLayout;

    const/16 v30, 0xc

    invoke-static/range {v27 .. v33}, Lio/github/ybshayu/ns/ui/Ui;->lpm(IIFIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v9

    invoke-virtual {v7, v0, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 212
    invoke-static/range {p1 .. p1}, Lio/github/ybshayu/ns/ui/Ui;->col(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v0

    .line 213
    invoke-virtual {v0, v12}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 214
    invoke-static {}, Lio/github/ybshayu/ns/ui/minim/MinimSkin;->tx3()I

    move-result v7

    const-string v9, "\u5269\u4f59\u8ddd\u79bb"

    invoke-static {v2, v9, v8, v7, v5}, Lio/github/ybshayu/ns/ui/Ui;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v7

    invoke-virtual {v0, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 215
    invoke-static/range {p1 .. p1}, Lio/github/ybshayu/ns/ui/Ui;->row(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v7

    .line 216
    const/16 v8, 0x10

    invoke-virtual {v7, v8}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 217
    invoke-static {}, Lio/github/ybshayu/ns/ui/minim/MinimSkin;->tx()I

    move-result v8

    invoke-static {v2, v13, v15, v8, v12}, Lio/github/ybshayu/ns/ui/Ui;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v8

    iput-object v8, v1, Lio/github/ybshayu/ns/ui/minim/MinimNavCard;->camDistVal:Landroid/widget/TextView;

    .line 218
    invoke-virtual {v7, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 219
    const/high16 v8, 0x41300000    # 11.0f

    invoke-static {}, Lio/github/ybshayu/ns/ui/minim/MinimSkin;->tx3()I

    move-result v9

    const-string v11, "m"

    invoke-static {v2, v11, v8, v9, v5}, Lio/github/ybshayu/ns/ui/Ui;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v8

    const/16 v30, 0x4

    .line 220
    invoke-static/range {v27 .. v33}, Lio/github/ybshayu/ns/ui/Ui;->lpm(IIFIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v9

    .line 219
    invoke-virtual {v7, v8, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 221
    invoke-virtual {v0, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 222
    iget-object v7, v1, Lio/github/ybshayu/ns/ui/minim/MinimNavCard;->camPanel:Landroid/widget/LinearLayout;

    const/16 v30, 0x14

    invoke-static/range {v27 .. v33}, Lio/github/ybshayu/ns/ui/Ui;->lpm(IIFIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v8

    invoke-virtual {v7, v0, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 228
    iget-object v0, v1, Lio/github/ybshayu/ns/ui/minim/MinimNavCard;->camPanel:Landroid/widget/LinearLayout;

    const/16 v30, 0x18

    const/16 v31, 0xa

    invoke-static/range {v27 .. v33}, Lio/github/ybshayu/ns/ui/Ui;->lpm(IIFIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v7

    invoke-virtual {v6, v0, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 232
    iget-object v0, v1, Lio/github/ybshayu/ns/ui/minim/MinimNavCard;->car:Lio/github/ybshayu/ns/ui/minim/MinimCarView;

    invoke-static {v4, v5, v3}, Lio/github/ybshayu/ns/ui/Ui;->lp(IIF)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v4

    invoke-virtual {v6, v0, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 235
    invoke-static/range {p1 .. p1}, Lio/github/ybshayu/ns/ui/Ui;->row(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v0

    iput-object v0, v1, Lio/github/ybshayu/ns/ui/minim/MinimNavCard;->cjBar:Landroid/widget/LinearLayout;

    .line 236
    const/16 v4, 0x10

    invoke-virtual {v0, v4}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 237
    iget-object v0, v1, Lio/github/ybshayu/ns/ui/minim/MinimNavCard;->cjBar:Landroid/widget/LinearLayout;

    const/16 v4, 0x8

    invoke-virtual {v0, v4}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 238
    iget-object v0, v1, Lio/github/ybshayu/ns/ui/minim/MinimNavCard;->cjBar:Landroid/widget/LinearLayout;

    new-instance v4, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v4}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    invoke-virtual {v0, v4}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 240
    iget-object v0, v1, Lio/github/ybshayu/ns/ui/minim/MinimNavCard;->cjBar:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    check-cast v0, Landroid/graphics/drawable/GradientDrawable;

    .line 241
    invoke-virtual {v0, v5}, Landroid/graphics/drawable/GradientDrawable;->setShape(I)V

    .line 242
    invoke-static {}, Lio/github/ybshayu/ns/ui/minim/MinimSkin;->night()Z

    move-result v4

    if-eqz v4, :cond_2

    const v4, 0x33203045

    goto :goto_3

    :cond_2
    const v4, -0x1d1710

    :goto_3
    invoke-virtual {v0, v4}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 243
    const/high16 v4, 0x42480000    # 50.0f

    invoke-direct {v1, v4}, Lio/github/ybshayu/ns/ui/minim/MinimNavCard;->s(F)I

    move-result v4

    int-to-float v4, v4

    invoke-virtual {v0, v4}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 245
    new-instance v0, Landroid/widget/ImageView;

    invoke-direct {v0, v2}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    iput-object v0, v1, Lio/github/ybshayu/ns/ui/minim/MinimNavCard;->cjJy:Landroid/widget/ImageView;

    .line 246
    const/16 v4, 0x28

    const v7, -0xcdcdce

    const-string v8, "M6 5.5v13M18 5.5v13L9.5 12Z"

    invoke-static {v8, v4, v7}, Lio/github/ybshayu/ns/ui/Vec;->stroked(Ljava/lang/String;II)Landroid/graphics/Bitmap;

    move-result-object v4

    invoke-virtual {v0, v4}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    .line 249
    iget-object v0, v1, Lio/github/ybshayu/ns/ui/minim/MinimNavCard;->cjJy:Landroid/widget/ImageView;

    sget-object v4, Landroid/widget/ImageView$ScaleType;->FIT_CENTER:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v0, v4}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    .line 250
    iget-object v0, v1, Lio/github/ybshayu/ns/ui/minim/MinimNavCard;->cjBar:Landroid/widget/LinearLayout;

    iget-object v4, v1, Lio/github/ybshayu/ns/ui/minim/MinimNavCard;->cjJy:Landroid/widget/ImageView;

    const/16 v27, 0x16

    const/16 v28, 0x16

    const/16 v29, 0x0

    const/16 v30, 0x0

    const/16 v31, 0x0

    const/16 v32, 0x0

    const/16 v33, 0x0

    invoke-static/range {v27 .. v33}, Lio/github/ybshayu/ns/ui/Ui;->lpm(IIFIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v7

    invoke-virtual {v0, v4, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 251
    const/high16 v0, 0x41880000    # 17.0f

    invoke-static {}, Lio/github/ybshayu/ns/ui/minim/MinimSkin;->tx()I

    move-result v4

    invoke-static {v2, v10, v0, v4, v12}, Lio/github/ybshayu/ns/ui/Ui;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v0

    iput-object v0, v1, Lio/github/ybshayu/ns/ui/minim/MinimNavCard;->cjRemain:Landroid/widget/TextView;

    .line 252
    iget-object v4, v1, Lio/github/ybshayu/ns/ui/minim/MinimNavCard;->cjBar:Landroid/widget/LinearLayout;

    const/16 v27, -0x2

    const/16 v28, -0x2

    const/16 v30, 0xa

    invoke-static/range {v27 .. v33}, Lio/github/ybshayu/ns/ui/Ui;->lpm(IIFIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v7

    invoke-virtual {v4, v0, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 253
    iget-object v0, v1, Lio/github/ybshayu/ns/ui/minim/MinimNavCard;->cjBar:Landroid/widget/LinearLayout;

    invoke-static/range {p1 .. p1}, Lio/github/ybshayu/ns/ui/Ui;->spacer(Landroid/content/Context;)Landroid/view/View;

    move-result-object v4

    invoke-virtual {v0, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 254
    const/high16 v0, 0x41880000    # 17.0f

    invoke-static {}, Lio/github/ybshayu/ns/ui/minim/MinimSkin;->tx()I

    move-result v4

    invoke-static {v2, v10, v0, v4, v12}, Lio/github/ybshayu/ns/ui/Ui;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v0

    iput-object v0, v1, Lio/github/ybshayu/ns/ui/minim/MinimNavCard;->cjEst:Landroid/widget/TextView;

    .line 255
    iget-object v4, v1, Lio/github/ybshayu/ns/ui/minim/MinimNavCard;->cjBar:Landroid/widget/LinearLayout;

    invoke-virtual {v4, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 256
    new-instance v0, Landroid/widget/ImageView;

    invoke-direct {v0, v2}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 257
    const/16 v4, 0x28

    const v7, -0xc5b59d

    const v8, -0x282016

    const-string v9, "M6 6l12 12M18 6L6 18"

    invoke-static {v9, v4, v7, v8}, Lio/github/ybshayu/ns/ui/Vec;->minim(Ljava/lang/String;III)Landroid/graphics/Bitmap;

    move-result-object v4

    invoke-virtual {v0, v4}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    .line 260
    sget-object v4, Landroid/widget/ImageView$ScaleType;->FIT_CENTER:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v0, v4}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    .line 261
    const/high16 v4, 0x41000000    # 8.0f

    invoke-direct {v1, v4}, Lio/github/ybshayu/ns/ui/minim/MinimNavCard;->s(F)I

    move-result v7

    invoke-direct {v1, v4}, Lio/github/ybshayu/ns/ui/minim/MinimNavCard;->s(F)I

    move-result v8

    invoke-direct {v1, v4}, Lio/github/ybshayu/ns/ui/minim/MinimNavCard;->s(F)I

    move-result v9

    invoke-direct {v1, v4}, Lio/github/ybshayu/ns/ui/minim/MinimNavCard;->s(F)I

    move-result v4

    invoke-virtual {v0, v7, v8, v9, v4}, Landroid/widget/ImageView;->setPadding(IIII)V

    .line 262
    new-instance v4, Lio/github/ybshayu/ns/ui/minim/MinimNavCard$1;

    invoke-direct {v4, v1}, Lio/github/ybshayu/ns/ui/minim/MinimNavCard$1;-><init>(Lio/github/ybshayu/ns/ui/minim/MinimNavCard;)V

    invoke-virtual {v0, v4}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 267
    iget-object v4, v1, Lio/github/ybshayu/ns/ui/minim/MinimNavCard;->cjBar:Landroid/widget/LinearLayout;

    const/16 v27, 0x22

    const/16 v28, 0x22

    const/16 v30, 0xc

    invoke-static/range {v27 .. v33}, Lio/github/ybshayu/ns/ui/Ui;->lpm(IIFIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v7

    invoke-virtual {v4, v0, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 268
    iget-object v0, v1, Lio/github/ybshayu/ns/ui/minim/MinimNavCard;->cjBar:Landroid/widget/LinearLayout;

    const/16 v27, -0x1

    const/16 v28, -0x2

    const/16 v30, 0x18

    const/16 v31, 0xe

    const/16 v32, 0x18

    invoke-static/range {v27 .. v33}, Lio/github/ybshayu/ns/ui/Ui;->lpm(IIFIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v4

    invoke-virtual {v6, v0, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 271
    invoke-static/range {p1 .. p1}, Lio/github/ybshayu/ns/ui/Ui;->row(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v0

    iput-object v0, v1, Lio/github/ybshayu/ns/ui/minim/MinimNavCard;->quickRow:Landroid/widget/LinearLayout;

    .line 272
    const-string v4, "M21 3L3.6 10.3l6.2 2.6L12.4 19Z M9.8 12.9 21 3"

    const-string v7, "\u9ad8\u5fb7"

    invoke-direct {v1, v2, v4, v7, v5}, Lio/github/ybshayu/ns/ui/minim/MinimNavCard;->quickBtn(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;I)Landroid/view/View;

    move-result-object v4

    const/16 v7, 0x34

    invoke-static {v5, v7, v3}, Lio/github/ybshayu/ns/ui/Ui;->lp(IIF)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v7

    invoke-virtual {v0, v4, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 273
    iget-object v0, v1, Lio/github/ybshayu/ns/ui/minim/MinimNavCard;->quickRow:Landroid/widget/LinearLayout;

    const-string v4, "M4.5 11 12 4l7.5 7M6.5 9.8V20h11V9.8"

    const-string v7, "\u56de\u5bb6"

    invoke-direct {v1, v2, v4, v7, v12}, Lio/github/ybshayu/ns/ui/minim/MinimNavCard;->quickBtn(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;I)Landroid/view/View;

    move-result-object v4

    const/16 v27, 0x0

    const/16 v28, 0x34

    const/high16 v29, 0x3f800000    # 1.0f

    const/16 v30, 0xc

    const/16 v31, 0x0

    const/16 v32, 0x0

    invoke-static/range {v27 .. v33}, Lio/github/ybshayu/ns/ui/Ui;->lpm(IIFIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v7

    invoke-virtual {v0, v4, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 274
    iget-object v0, v1, Lio/github/ybshayu/ns/ui/minim/MinimNavCard;->quickRow:Landroid/widget/LinearLayout;

    sget-object v4, Lio/github/ybshayu/ns/ui/IconPaths;->OFFICE:Ljava/lang/String;

    const-string v7, "\u516c\u53f8"

    const/4 v8, 0x2

    invoke-direct {v1, v2, v4, v7, v8}, Lio/github/ybshayu/ns/ui/minim/MinimNavCard;->quickBtn(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;I)Landroid/view/View;

    move-result-object v4

    invoke-static/range {v27 .. v33}, Lio/github/ybshayu/ns/ui/Ui;->lpm(IIFIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v7

    invoke-virtual {v0, v4, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 275
    iget-object v0, v1, Lio/github/ybshayu/ns/ui/minim/MinimNavCard;->quickRow:Landroid/widget/LinearLayout;

    const/16 v27, -0x1

    const/16 v28, -0x2

    const/16 v29, 0x0

    const/16 v30, 0x14

    const/16 v31, 0xe

    const/16 v32, 0x14

    const/16 v33, 0x16

    invoke-static/range {v27 .. v33}, Lio/github/ybshayu/ns/ui/Ui;->lpm(IIFIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v4

    invoke-virtual {v6, v0, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 278
    invoke-static/range {p1 .. p1}, Lio/github/ybshayu/ns/ui/Ui;->row(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v0

    iput-object v0, v1, Lio/github/ybshayu/ns/ui/minim/MinimNavCard;->tmcBar:Landroid/widget/LinearLayout;

    .line 279
    const/16 v4, 0x8

    invoke-virtual {v0, v4}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 280
    iget-object v0, v1, Lio/github/ybshayu/ns/ui/minim/MinimNavCard;->tmcBar:Landroid/widget/LinearLayout;

    const/high16 v4, 0x40400000    # 3.0f

    invoke-static {v5}, Lio/github/ybshayu/ns/ui/minim/MinimSkin;->chipFill(Z)I

    move-result v7

    invoke-static {v4, v7, v5}, Lio/github/ybshayu/ns/ui/Ui;->glass(FII)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v4

    invoke-virtual {v0, v4}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 281
    iget-object v0, v1, Lio/github/ybshayu/ns/ui/minim/MinimNavCard;->tmcBar:Landroid/widget/LinearLayout;

    const/16 v19, -0x1

    const/16 v20, 0x6

    const/16 v21, 0x0

    const/16 v22, 0x23

    const/16 v23, 0x8

    const/16 v24, 0x23

    const/16 v25, 0xa

    invoke-static/range {v19 .. v25}, Lio/github/ybshayu/ns/ui/Ui;->lpm(IIFIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v4

    invoke-virtual {v6, v0, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 285
    invoke-static {}, Lio/github/ybshayu/ns/ui/minim/MinimSkin;->tx2()I

    move-result v0

    const-string v4, "NiSA"

    const/high16 v5, 0x41600000    # 14.0f

    invoke-static {v2, v4, v5, v0, v12}, Lio/github/ybshayu/ns/ui/Ui;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v0

    .line 287
    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setAlpha(F)V

    .line 288
    const/4 v2, 0x6

    const/4 v3, 0x2

    invoke-virtual {v0, v2, v3, v2, v3}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 289
    new-instance v2, Lio/github/ybshayu/ns/ui/minim/MinimNavCard$2;

    invoke-direct {v2, v1}, Lio/github/ybshayu/ns/ui/minim/MinimNavCard$2;-><init>(Lio/github/ybshayu/ns/ui/minim/MinimNavCard;)V

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 294
    const/4 v3, -0x2

    const/4 v4, -0x2

    const v5, 0x800033

    const/16 v6, 0x16

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    invoke-static/range {v3 .. v9}, Lio/github/ybshayu/ns/ui/Ui;->flpm(IIIIIII)Landroid/widget/FrameLayout$LayoutParams;

    move-result-object v2

    invoke-virtual {v1, v0, v2}, Lio/github/ybshayu/ns/ui/minim/MinimNavCard;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 297
    invoke-direct/range {p0 .. p0}, Lio/github/ybshayu/ns/ui/minim/MinimNavCard;->applySizes()V

    .line 298
    return-void

    nop

    :array_0
    .array-data 4
        -0xd5c3a7
        -0xd7cdbb
    .end array-data

    :array_1
    .array-data 4
        -0x2d2211
        -0xb0908
    .end array-data

    :array_2
    .array-data 4
        0x26203045
        0x26203045
    .end array-data

    :array_3
    .array-data 4
        -0x3327201a
        -0x3327201a
    .end array-data
.end method

.method static synthetic access$000(Lio/github/ybshayu/ns/ui/minim/MinimNavCard;)Lio/github/ybshayu/ns/ui/minim/MinimNavCard$Listener;
    .locals 0

    .line 39
    iget-object p0, p0, Lio/github/ybshayu/ns/ui/minim/MinimNavCard;->listener:Lio/github/ybshayu/ns/ui/minim/MinimNavCard$Listener;

    return-object p0
.end method

.method private applySizes()V
    .locals 8

    .line 341
    iget-object v0, p0, Lio/github/ybshayu/ns/ui/minim/MinimNavCard;->arrow:Landroid/widget/ImageView;

    const/high16 v1, 0x42d80000    # 108.0f

    invoke-direct {p0, v1}, Lio/github/ybshayu/ns/ui/minim/MinimNavCard;->s(F)I

    move-result v2

    invoke-direct {p0, v1}, Lio/github/ybshayu/ns/ui/minim/MinimNavCard;->s(F)I

    move-result v1

    invoke-static {v2, v1}, Lio/github/ybshayu/ns/ui/Ui;->lp(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 342
    iget-object v0, p0, Lio/github/ybshayu/ns/ui/minim/MinimNavCard;->nvMain:Landroid/widget/LinearLayout;

    const/high16 v1, 0x430c0000    # 140.0f

    invoke-direct {p0, v1}, Lio/github/ybshayu/ns/ui/minim/MinimNavCard;->s(F)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setMinimumHeight(I)V

    .line 343
    iget-object v0, p0, Lio/github/ybshayu/ns/ui/minim/MinimNavCard;->speed:Landroid/widget/TextView;

    const/high16 v1, 0x42c00000    # 96.0f

    invoke-direct {p0, v1}, Lio/github/ybshayu/ns/ui/minim/MinimNavCard;->s(F)I

    move-result v1

    int-to-float v1, v1

    const/4 v2, 0x0

    invoke-virtual {v0, v2, v1}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 344
    iget-object v0, p0, Lio/github/ybshayu/ns/ui/minim/MinimNavCard;->speedUnit:Landroid/widget/TextView;

    const/high16 v1, 0x41900000    # 18.0f

    invoke-direct {p0, v1}, Lio/github/ybshayu/ns/ui/minim/MinimNavCard;->s(F)I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {v0, v2, v1}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 345
    iget-object v0, p0, Lio/github/ybshayu/ns/ui/minim/MinimNavCard;->dist:Landroid/widget/TextView;

    const/high16 v1, 0x42200000    # 40.0f

    invoke-direct {p0, v1}, Lio/github/ybshayu/ns/ui/minim/MinimNavCard;->s(F)I

    move-result v3

    int-to-float v3, v3

    invoke-virtual {v0, v2, v3}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 346
    iget-object v0, p0, Lio/github/ybshayu/ns/ui/minim/MinimNavCard;->roadName:Landroid/widget/TextView;

    const/high16 v3, 0x41880000    # 17.0f

    invoke-direct {p0, v3}, Lio/github/ybshayu/ns/ui/minim/MinimNavCard;->s(F)I

    move-result v3

    int-to-float v3, v3

    invoke-virtual {v0, v2, v3}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 347
    iget-object v0, p0, Lio/github/ybshayu/ns/ui/minim/MinimNavCard;->hldSec:Landroid/widget/TextView;

    const/high16 v3, 0x42080000    # 34.0f

    invoke-direct {p0, v3}, Lio/github/ybshayu/ns/ui/minim/MinimNavCard;->s(F)I

    move-result v3

    int-to-float v3, v3

    invoke-virtual {v0, v2, v3}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 348
    iget-object v0, p0, Lio/github/ybshayu/ns/ui/minim/MinimNavCard;->hldLamp:Landroid/widget/ImageView;

    invoke-direct {p0, v1}, Lio/github/ybshayu/ns/ui/minim/MinimNavCard;->s(F)I

    move-result v3

    invoke-direct {p0, v1}, Lio/github/ybshayu/ns/ui/minim/MinimNavCard;->s(F)I

    move-result v1

    invoke-static {v0, v3, v1}, Lio/github/ybshayu/ns/ui/minim/MinimNavCard;->uiSize(Landroid/view/View;II)V

    .line 349
    iget-object v0, p0, Lio/github/ybshayu/ns/ui/minim/MinimNavCard;->hldTxt:Landroid/widget/TextView;

    const/high16 v1, 0x41600000    # 14.0f

    invoke-direct {p0, v1}, Lio/github/ybshayu/ns/ui/minim/MinimNavCard;->s(F)I

    move-result v3

    int-to-float v3, v3

    invoke-virtual {v0, v2, v3}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 350
    iget-object v0, p0, Lio/github/ybshayu/ns/ui/minim/MinimNavCard;->laneTip:Landroid/widget/TextView;

    const/high16 v3, 0x41800000    # 16.0f

    invoke-direct {p0, v3}, Lio/github/ybshayu/ns/ui/minim/MinimNavCard;->s(F)I

    move-result v3

    int-to-float v3, v3

    invoke-virtual {v0, v2, v3}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 351
    iget-object v0, p0, Lio/github/ybshayu/ns/ui/minim/MinimNavCard;->cjRemain:Landroid/widget/TextView;

    const/high16 v3, 0x41980000    # 19.0f

    invoke-direct {p0, v3}, Lio/github/ybshayu/ns/ui/minim/MinimNavCard;->s(F)I

    move-result v4

    int-to-float v4, v4

    invoke-virtual {v0, v2, v4}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 352
    iget-object v0, p0, Lio/github/ybshayu/ns/ui/minim/MinimNavCard;->cjEst:Landroid/widget/TextView;

    invoke-direct {p0, v3}, Lio/github/ybshayu/ns/ui/minim/MinimNavCard;->s(F)I

    move-result v3

    int-to-float v3, v3

    invoke-virtual {v0, v2, v3}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 353
    iget-object v0, p0, Lio/github/ybshayu/ns/ui/minim/MinimNavCard;->cjJy:Landroid/widget/ImageView;

    const/high16 v3, 0x41c00000    # 24.0f

    invoke-direct {p0, v3}, Lio/github/ybshayu/ns/ui/minim/MinimNavCard;->s(F)I

    move-result v4

    invoke-direct {p0, v3}, Lio/github/ybshayu/ns/ui/minim/MinimNavCard;->s(F)I

    move-result v5

    invoke-static {v0, v4, v5}, Lio/github/ybshayu/ns/ui/minim/MinimNavCard;->uiSize(Landroid/view/View;II)V

    .line 354
    iget-object v0, p0, Lio/github/ybshayu/ns/ui/minim/MinimNavCard;->camLimit:Landroid/widget/TextView;

    invoke-direct {p0, v3}, Lio/github/ybshayu/ns/ui/minim/MinimNavCard;->s(F)I

    move-result v4

    int-to-float v4, v4

    invoke-virtual {v0, v2, v4}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 355
    iget-object v0, p0, Lio/github/ybshayu/ns/ui/minim/MinimNavCard;->camLimit:Landroid/widget/TextView;

    const/high16 v4, 0x42800000    # 64.0f

    invoke-direct {p0, v4}, Lio/github/ybshayu/ns/ui/minim/MinimNavCard;->s(F)I

    move-result v5

    invoke-direct {p0, v4}, Lio/github/ybshayu/ns/ui/minim/MinimNavCard;->s(F)I

    move-result v4

    invoke-static {v0, v5, v4}, Lio/github/ybshayu/ns/ui/minim/MinimNavCard;->uiSize(Landroid/view/View;II)V

    .line 356
    iget-object v0, p0, Lio/github/ybshayu/ns/ui/minim/MinimNavCard;->camSpeedVal:Landroid/widget/TextView;

    const/high16 v4, 0x41e00000    # 28.0f

    invoke-direct {p0, v4}, Lio/github/ybshayu/ns/ui/minim/MinimNavCard;->s(F)I

    move-result v5

    int-to-float v5, v5

    invoke-virtual {v0, v2, v5}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 357
    iget-object v0, p0, Lio/github/ybshayu/ns/ui/minim/MinimNavCard;->camDistVal:Landroid/widget/TextView;

    invoke-direct {p0, v4}, Lio/github/ybshayu/ns/ui/minim/MinimNavCard;->s(F)I

    move-result v4

    int-to-float v4, v4

    invoke-virtual {v0, v2, v4}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 359
    iget-object v0, p0, Lio/github/ybshayu/ns/ui/minim/MinimNavCard;->topCard:Landroid/widget/LinearLayout;

    invoke-direct {p0, v3}, Lio/github/ybshayu/ns/ui/minim/MinimNavCard;->s(F)I

    move-result v4

    const/high16 v5, 0x41a00000    # 20.0f

    invoke-direct {p0, v5}, Lio/github/ybshayu/ns/ui/minim/MinimNavCard;->s(F)I

    move-result v6

    invoke-direct {p0, v3}, Lio/github/ybshayu/ns/ui/minim/MinimNavCard;->s(F)I

    move-result v7

    invoke-static {v0, v4, v6, v7, v2}, Lio/github/ybshayu/ns/ui/Ui;->margin(Landroid/view/View;IIII)V

    .line 360
    iget-object v0, p0, Lio/github/ybshayu/ns/ui/minim/MinimNavCard;->cjBar:Landroid/widget/LinearLayout;

    invoke-direct {p0, v3}, Lio/github/ybshayu/ns/ui/minim/MinimNavCard;->s(F)I

    move-result v4

    invoke-direct {p0, v1}, Lio/github/ybshayu/ns/ui/minim/MinimNavCard;->s(F)I

    move-result v6

    invoke-direct {p0, v3}, Lio/github/ybshayu/ns/ui/minim/MinimNavCard;->s(F)I

    move-result v7

    invoke-static {v0, v4, v6, v7, v2}, Lio/github/ybshayu/ns/ui/Ui;->margin(Landroid/view/View;IIII)V

    .line 361
    iget-object v0, p0, Lio/github/ybshayu/ns/ui/minim/MinimNavCard;->quickRow:Landroid/widget/LinearLayout;

    invoke-direct {p0, v5}, Lio/github/ybshayu/ns/ui/minim/MinimNavCard;->s(F)I

    move-result v4

    invoke-direct {p0, v1}, Lio/github/ybshayu/ns/ui/minim/MinimNavCard;->s(F)I

    move-result v1

    invoke-direct {p0, v5}, Lio/github/ybshayu/ns/ui/minim/MinimNavCard;->s(F)I

    move-result v5

    const/high16 v6, 0x41b00000    # 22.0f

    invoke-direct {p0, v6}, Lio/github/ybshayu/ns/ui/minim/MinimNavCard;->s(F)I

    move-result v6

    invoke-static {v0, v4, v1, v5, v6}, Lio/github/ybshayu/ns/ui/Ui;->margin(Landroid/view/View;IIII)V

    .line 362
    iget-object v0, p0, Lio/github/ybshayu/ns/ui/minim/MinimNavCard;->tmcBar:Landroid/widget/LinearLayout;

    const/high16 v1, 0x420c0000    # 35.0f

    invoke-direct {p0, v1}, Lio/github/ybshayu/ns/ui/minim/MinimNavCard;->s(F)I

    move-result v4

    const/high16 v5, 0x41000000    # 8.0f

    invoke-direct {p0, v5}, Lio/github/ybshayu/ns/ui/minim/MinimNavCard;->s(F)I

    move-result v5

    invoke-direct {p0, v1}, Lio/github/ybshayu/ns/ui/minim/MinimNavCard;->s(F)I

    move-result v1

    const/high16 v6, 0x41200000    # 10.0f

    invoke-direct {p0, v6}, Lio/github/ybshayu/ns/ui/minim/MinimNavCard;->s(F)I

    move-result v7

    invoke-static {v0, v4, v5, v1, v7}, Lio/github/ybshayu/ns/ui/Ui;->margin(Landroid/view/View;IIII)V

    .line 363
    iget-object v0, p0, Lio/github/ybshayu/ns/ui/minim/MinimNavCard;->camPanel:Landroid/widget/LinearLayout;

    invoke-direct {p0, v3}, Lio/github/ybshayu/ns/ui/minim/MinimNavCard;->s(F)I

    move-result v1

    invoke-direct {p0, v6}, Lio/github/ybshayu/ns/ui/minim/MinimNavCard;->s(F)I

    move-result v3

    invoke-static {v0, v1, v3, v2, v2}, Lio/github/ybshayu/ns/ui/Ui;->margin(Landroid/view/View;IIII)V

    .line 364
    nop

    :goto_0
    iget-object v0, p0, Lio/github/ybshayu/ns/ui/minim/MinimNavCard;->quickRow:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v0

    if-ge v2, v0, :cond_1

    .line 365
    iget-object v0, p0, Lio/github/ybshayu/ns/ui/minim/MinimNavCard;->quickRow:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    .line 366
    invoke-virtual {v0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v1

    check-cast v1, Landroid/widget/LinearLayout$LayoutParams;

    .line 367
    if-eqz v1, :cond_0

    .line 368
    const/high16 v3, 0x42500000    # 52.0f

    invoke-direct {p0, v3}, Lio/github/ybshayu/ns/ui/minim/MinimNavCard;->s(F)I

    move-result v3

    iput v3, v1, Landroid/widget/LinearLayout$LayoutParams;->height:I

    .line 369
    invoke-virtual {v0, v1}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 364
    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 373
    :cond_1
    iget-object v0, p0, Lio/github/ybshayu/ns/ui/minim/MinimNavCard;->laneRow:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v0

    if-lez v0, :cond_2

    invoke-direct {p0}, Lio/github/ybshayu/ns/ui/minim/MinimNavCard;->updateLaneSizes()V

    .line 374
    :cond_2
    return-void
.end method

.method private quickBtn(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;I)Landroid/view/View;
    .locals 8

    .line 301
    invoke-static {p1}, Lio/github/ybshayu/ns/ui/Ui;->row(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v0

    .line 302
    const/16 v1, 0x11

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 303
    invoke-static {}, Lio/github/ybshayu/ns/ui/minim/MinimSkin;->panelFill()I

    move-result v1

    invoke-static {}, Lio/github/ybshayu/ns/ui/minim/MinimSkin;->panelBrd()I

    move-result v2

    const/high16 v3, 0x41600000    # 14.0f

    invoke-static {v3, v1, v2}, Lio/github/ybshayu/ns/ui/Ui;->glass(FII)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 304
    new-instance v1, Landroid/widget/ImageView;

    invoke-direct {v1, p1}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 305
    const/16 v2, 0x16

    const v3, -0xc5b59d

    const v4, -0x282016

    invoke-static {p2, v2, v3, v4}, Lio/github/ybshayu/ns/ui/Vec;->minim(Ljava/lang/String;III)Landroid/graphics/Bitmap;

    move-result-object p2

    invoke-virtual {v1, p2}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    .line 307
    sget-object p2, Landroid/widget/ImageView$ScaleType;->FIT_CENTER:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v1, p2}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    .line 308
    invoke-static {v2, v2}, Lio/github/ybshayu/ns/ui/Ui;->lp(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object p2

    invoke-virtual {v0, v1, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 309
    invoke-static {}, Lio/github/ybshayu/ns/ui/minim/MinimSkin;->tx()I

    move-result p2

    const/high16 v1, 0x41500000    # 13.0f

    const/4 v2, 0x0

    invoke-static {p1, p3, v1, p2, v2}, Lio/github/ybshayu/ns/ui/Ui;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object p1

    .line 310
    const/4 v1, -0x2

    const/4 v2, -0x2

    const/4 v3, 0x0

    const/4 v4, 0x7

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    invoke-static/range {v1 .. v7}, Lio/github/ybshayu/ns/ui/Ui;->lpm(IIFIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object p2

    invoke-virtual {v0, p1, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 311
    new-instance p1, Lio/github/ybshayu/ns/ui/minim/MinimNavCard$3;

    invoke-direct {p1, p0, p4}, Lio/github/ybshayu/ns/ui/minim/MinimNavCard$3;-><init>(Lio/github/ybshayu/ns/ui/minim/MinimNavCard;I)V

    invoke-virtual {v0, p1}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 319
    return-object v0
.end method

.method private s(F)I
    .locals 1

    .line 327
    iget v0, p0, Lio/github/ybshayu/ns/ui/minim/MinimNavCard;->sc:F

    mul-float p1, p1, v0

    const/high16 v0, 0x3f000000    # 0.5f

    add-float/2addr p1, v0

    float-to-int p1, p1

    return p1
.end method

.method private static uiSize(Landroid/view/View;II)V
    .locals 1

    .line 389
    invoke-virtual {p0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    .line 390
    if-eqz v0, :cond_0

    .line 391
    iput p1, v0, Landroid/view/ViewGroup$LayoutParams;->width:I

    .line 392
    iput p2, v0, Landroid/view/ViewGroup$LayoutParams;->height:I

    .line 393
    invoke-virtual {p0, v0}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 395
    :cond_0
    return-void
.end method

.method private updateCam(Lio/github/ybshayu/ns/data/DataHub;)V
    .locals 3

    .line 582
    iget-object v0, p1, Lio/github/ybshayu/ns/data/DataHub;->guide:Lio/github/ybshayu/ns/data/DataHub$Guide;

    .line 584
    invoke-virtual {p1}, Lio/github/ybshayu/ns/data/DataHub;->cameraVisible()Z

    move-result p1

    const/16 v1, 0x8

    if-nez p1, :cond_0

    .line 585
    iget-object p1, p0, Lio/github/ybshayu/ns/ui/minim/MinimNavCard;->camPanel:Landroid/widget/LinearLayout;

    invoke-virtual {p1, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 586
    return-void

    .line 588
    :cond_0
    iget-object p1, p0, Lio/github/ybshayu/ns/ui/minim/MinimNavCard;->camPanel:Landroid/widget/LinearLayout;

    const/4 v2, 0x0

    invoke-virtual {p1, v2}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 589
    iget p1, v0, Lio/github/ybshayu/ns/data/DataHub$Guide;->cameraSpeed:I

    if-lez p1, :cond_1

    .line 590
    iget-object p1, p0, Lio/github/ybshayu/ns/ui/minim/MinimNavCard;->camLimit:Landroid/widget/TextView;

    invoke-virtual {p1, v2}, Landroid/widget/TextView;->setVisibility(I)V

    .line 591
    iget-object p1, p0, Lio/github/ybshayu/ns/ui/minim/MinimNavCard;->camLimit:Landroid/widget/TextView;

    iget v1, v0, Lio/github/ybshayu/ns/data/DataHub$Guide;->cameraSpeed:I

    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    invoke-static {p1, v1}, Lio/github/ybshayu/ns/ui/Ui;->setText(Landroid/widget/TextView;Ljava/lang/CharSequence;)V

    goto :goto_0

    .line 593
    :cond_1
    iget-object p1, p0, Lio/github/ybshayu/ns/ui/minim/MinimNavCard;->camLimit:Landroid/widget/TextView;

    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 595
    :goto_0
    iget-object p1, p0, Lio/github/ybshayu/ns/ui/minim/MinimNavCard;->camSpeedVal:Landroid/widget/TextView;

    iget v1, v0, Lio/github/ybshayu/ns/data/DataHub$Guide;->curSpeed:I

    const-string v2, "--"

    if-ltz v1, :cond_2

    iget v1, v0, Lio/github/ybshayu/ns/data/DataHub$Guide;->curSpeed:I

    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    goto :goto_1

    :cond_2
    move-object v1, v2

    :goto_1
    invoke-static {p1, v1}, Lio/github/ybshayu/ns/ui/Ui;->setText(Landroid/widget/TextView;Ljava/lang/CharSequence;)V

    .line 596
    iget-object p1, p0, Lio/github/ybshayu/ns/ui/minim/MinimNavCard;->camDistVal:Landroid/widget/TextView;

    iget v1, v0, Lio/github/ybshayu/ns/data/DataHub$Guide;->cameraDist:I

    if-ltz v1, :cond_3

    iget v0, v0, Lio/github/ybshayu/ns/data/DataHub$Guide;->cameraDist:I

    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v2

    :cond_3
    invoke-static {p1, v2}, Lio/github/ybshayu/ns/ui/Ui;->setText(Landroid/widget/TextView;Ljava/lang/CharSequence;)V

    .line 597
    return-void
.end method

.method private updateHld(Lio/github/ybshayu/ns/data/DataHub;)V
    .locals 5

    .line 561
    iget-object v0, p1, Lio/github/ybshayu/ns/data/DataHub;->tl:Lio/github/ybshayu/ns/data/DataHub$TrafficLight;

    .line 564
    invoke-virtual {p1}, Lio/github/ybshayu/ns/data/DataHub;->tlVisible()Z

    move-result p1

    if-nez p1, :cond_0

    .line 565
    iget-object p1, p0, Lio/github/ybshayu/ns/ui/minim/MinimNavCard;->hldRow:Landroid/widget/LinearLayout;

    const/16 v0, 0x8

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 566
    return-void

    .line 568
    :cond_0
    iget p1, v0, Lio/github/ybshayu/ns/data/DataHub$TrafficLight;->status:I

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-ne p1, v2, :cond_1

    const/4 p1, 0x1

    goto :goto_0

    :cond_1
    const/4 p1, 0x0

    .line 569
    :goto_0
    iget-object v3, p0, Lio/github/ybshayu/ns/ui/minim/MinimNavCard;->hldRow:Landroid/widget/LinearLayout;

    invoke-virtual {v3, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 570
    iget-object v3, p0, Lio/github/ybshayu/ns/ui/minim/MinimNavCard;->hldSec:Landroid/widget/TextView;

    invoke-virtual {v0}, Lio/github/ybshayu/ns/data/DataHub$TrafficLight;->leftNow()I

    move-result v4

    invoke-static {v1, v4}, Ljava/lang/Math;->max(II)I

    move-result v1

    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    invoke-static {v3, v1}, Lio/github/ybshayu/ns/ui/Ui;->setText(Landroid/widget/TextView;Ljava/lang/CharSequence;)V

    .line 571
    iget-object v1, p0, Lio/github/ybshayu/ns/ui/minim/MinimNavCard;->hldTxt:Landroid/widget/TextView;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "\u79d2 \u00b7 "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-eqz p1, :cond_2

    const-string v4, "\u7ea2\u706f"

    goto :goto_1

    :cond_2
    const-string v4, "\u7eff\u706f"

    :goto_1
    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3}, Lio/github/ybshayu/ns/ui/Ui;->setText(Landroid/widget/TextView;Ljava/lang/CharSequence;)V

    .line 572
    iget v1, p0, Lio/github/ybshayu/ns/ui/minim/MinimNavCard;->lastHldStatus:I

    iget v3, v0, Lio/github/ybshayu/ns/data/DataHub$TrafficLight;->status:I

    if-eq v1, v3, :cond_5

    .line 573
    iget v0, v0, Lio/github/ybshayu/ns/data/DataHub$TrafficLight;->status:I

    iput v0, p0, Lio/github/ybshayu/ns/ui/minim/MinimNavCard;->lastHldStatus:I

    .line 574
    iget-object v0, p0, Lio/github/ybshayu/ns/ui/minim/MinimNavCard;->hldLamp:Landroid/widget/ImageView;

    .line 575
    if-eqz p1, :cond_3

    goto :goto_2

    .line 576
    :cond_3
    nop

    :goto_2
    const/16 v1, 0x28

    .line 577
    if-eqz p1, :cond_4

    const p1, -0x1cb2b3

    goto :goto_3

    :cond_4
    const p1, -0xaa3190

    :goto_3
    const/4 v3, 0x0

    .line 574
    const-string v4, "M25 25m-20 0a20 20 0 1 0 40 0a20 20 0 1 0 -40 0"

    invoke-static {v4, v1, p1, v3, v2}, Lio/github/ybshayu/ns/ui/Vec;->bitmap(Ljava/lang/String;IIFZ)Landroid/graphics/Bitmap;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    .line 579
    :cond_5
    return-void
.end method

.method private updateLaneSizes()V
    .locals 6

    .line 377
    const/4 v0, 0x0

    :goto_0
    iget-object v1, p0, Lio/github/ybshayu/ns/ui/minim/MinimNavCard;->laneRow:Landroid/widget/LinearLayout;

    invoke-virtual {v1}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v1

    if-ge v0, v1, :cond_3

    .line 378
    iget-object v1, p0, Lio/github/ybshayu/ns/ui/minim/MinimNavCard;->laneRow:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    .line 379
    invoke-virtual {v1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v2

    check-cast v2, Landroid/widget/LinearLayout$LayoutParams;

    .line 380
    if-nez v2, :cond_0

    goto :goto_3

    .line 381
    :cond_0
    instance-of v3, v1, Landroid/widget/ImageView;

    .line 382
    const/4 v4, 0x1

    xor-int/2addr v3, v4

    if-eqz v3, :cond_1

    const/high16 v5, 0x3f800000    # 1.0f

    invoke-direct {p0, v5}, Lio/github/ybshayu/ns/ui/minim/MinimNavCard;->s(F)I

    move-result v5

    invoke-static {v4, v5}, Ljava/lang/Math;->max(II)I

    move-result v4

    goto :goto_1

    :cond_1
    const/high16 v4, 0x41c00000    # 24.0f

    invoke-direct {p0, v4}, Lio/github/ybshayu/ns/ui/minim/MinimNavCard;->s(F)I

    move-result v4

    :goto_1
    iput v4, v2, Landroid/widget/LinearLayout$LayoutParams;->width:I

    .line 383
    if-eqz v3, :cond_2

    const/high16 v3, 0x41a00000    # 20.0f

    goto :goto_2

    :cond_2
    const/high16 v3, 0x42080000    # 34.0f

    :goto_2
    invoke-direct {p0, v3}, Lio/github/ybshayu/ns/ui/minim/MinimNavCard;->s(F)I

    move-result v3

    iput v3, v2, Landroid/widget/LinearLayout$LayoutParams;->height:I

    .line 384
    invoke-virtual {v1, v2}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 377
    :goto_3
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 386
    :cond_3
    return-void
.end method

.method private updateLanes(Lio/github/ybshayu/ns/data/DataHub;)V
    .locals 26

    .line 476
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    iget-object v2, v1, Lio/github/ybshayu/ns/data/DataHub;->lanes:[Lio/github/ybshayu/ns/data/DataHub$Lane;

    .line 479
    invoke-virtual/range {p1 .. p1}, Lio/github/ybshayu/ns/data/DataHub;->laneVisible()Z

    move-result v1

    .line 480
    const/16 v3, 0x8

    if-eqz v1, :cond_0

    array-length v1, v2

    invoke-static {v1, v3}, Ljava/lang/Math;->min(II)I

    move-result v1

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    .line 481
    :goto_0
    if-nez v1, :cond_2

    .line 482
    iget-object v1, v0, Lio/github/ybshayu/ns/ui/minim/MinimNavCard;->laneRow:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 483
    iget-object v1, v0, Lio/github/ybshayu/ns/ui/minim/MinimNavCard;->laneTip:Landroid/widget/TextView;

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setVisibility(I)V

    .line 484
    iget v1, v0, Lio/github/ybshayu/ns/ui/minim/MinimNavCard;->lastLaneCount:I

    const/4 v2, -0x1

    if-eq v1, v2, :cond_1

    .line 485
    iget-object v1, v0, Lio/github/ybshayu/ns/ui/minim/MinimNavCard;->laneRow:Landroid/widget/LinearLayout;

    invoke-virtual {v1}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 486
    iput v2, v0, Lio/github/ybshayu/ns/ui/minim/MinimNavCard;->lastLaneCount:I

    .line 488
    :cond_1
    return-void

    .line 490
    :cond_2
    iget v5, v0, Lio/github/ybshayu/ns/ui/minim/MinimNavCard;->lastLaneCount:I

    const/4 v6, 0x1

    if-eq v1, v5, :cond_3

    const/4 v5, 0x1

    goto :goto_1

    :cond_3
    const/4 v5, 0x0

    .line 491
    :goto_1
    if-nez v5, :cond_6

    .line 492
    const/4 v7, 0x0

    :goto_2
    if-ge v7, v1, :cond_6

    .line 493
    aget-object v8, v2, v7

    iget v8, v8, Lio/github/ybshayu/ns/data/DataHub$Lane;->backIcon:I

    iget-object v9, v0, Lio/github/ybshayu/ns/ui/minim/MinimNavCard;->lastLaneIcons:[I

    aget v9, v9, v7

    if-ne v8, v9, :cond_5

    aget-object v8, v2, v7

    iget-boolean v8, v8, Lio/github/ybshayu/ns/data/DataHub$Lane;->advised:Z

    iget-object v9, v0, Lio/github/ybshayu/ns/ui/minim/MinimNavCard;->lastLaneAdv:[Z

    aget-boolean v9, v9, v7

    if-eq v8, v9, :cond_4

    goto :goto_3

    .line 492
    :cond_4
    add-int/lit8 v7, v7, 0x1

    goto :goto_2

    .line 495
    :cond_5
    :goto_3
    nop

    .line 496
    goto :goto_4

    .line 500
    :cond_6
    move v6, v5

    :goto_4
    if-eqz v6, :cond_10

    .line 501
    iput v1, v0, Lio/github/ybshayu/ns/ui/minim/MinimNavCard;->lastLaneCount:I

    .line 502
    new-array v5, v1, [I

    iput-object v5, v0, Lio/github/ybshayu/ns/ui/minim/MinimNavCard;->lastLaneIcons:[I

    .line 503
    new-array v5, v1, [Z

    iput-object v5, v0, Lio/github/ybshayu/ns/ui/minim/MinimNavCard;->lastLaneAdv:[Z

    .line 504
    iget-object v5, v0, Lio/github/ybshayu/ns/ui/minim/MinimNavCard;->laneRow:Landroid/widget/LinearLayout;

    invoke-virtual {v5}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 505
    invoke-virtual/range {p0 .. p0}, Lio/github/ybshayu/ns/ui/minim/MinimNavCard;->getContext()Landroid/content/Context;

    move-result-object v5

    .line 506
    const/4 v6, 0x5

    if-le v1, v6, :cond_7

    const/high16 v7, 0x41e00000    # 28.0f

    goto :goto_5

    :cond_7
    const/high16 v7, 0x42100000    # 36.0f

    :goto_5
    invoke-direct {v0, v7}, Lio/github/ybshayu/ns/ui/minim/MinimNavCard;->s(F)I

    move-result v7

    .line 507
    if-le v1, v6, :cond_8

    const/high16 v8, 0x42200000    # 40.0f

    goto :goto_6

    :cond_8
    const/high16 v8, 0x42480000    # 50.0f

    :goto_6
    invoke-direct {v0, v8}, Lio/github/ybshayu/ns/ui/minim/MinimNavCard;->s(F)I

    move-result v8

    .line 508
    const/high16 v9, 0x41000000    # 8.0f

    if-le v1, v6, :cond_9

    const/high16 v6, 0x40800000    # 4.0f

    invoke-direct {v0, v6}, Lio/github/ybshayu/ns/ui/minim/MinimNavCard;->s(F)I

    move-result v6

    goto :goto_7

    :cond_9
    invoke-direct {v0, v9}, Lio/github/ybshayu/ns/ui/minim/MinimNavCard;->s(F)I

    move-result v6

    .line 509
    :goto_7
    new-instance v15, Ljava/lang/StringBuilder;

    invoke-direct {v15}, Ljava/lang/StringBuilder;-><init>()V

    .line 513
    invoke-static {}, Lio/github/ybshayu/ns/ui/Palette;->laneAdvColor()I

    move-result v14

    .line 514
    invoke-static {v14}, Lio/github/ybshayu/ns/ui/Palette;->onColor(I)I

    move-result v17

    .line 518
    invoke-direct {v0, v9}, Lio/github/ybshayu/ns/ui/minim/MinimNavCard;->s(F)I

    move-result v10

    add-int v18, v7, v10

    .line 519
    invoke-direct {v0, v9}, Lio/github/ybshayu/ns/ui/minim/MinimNavCard;->s(F)I

    move-result v9

    add-int/2addr v9, v8

    .line 520
    invoke-static {}, Lio/github/ybshayu/ns/ui/minim/MinimSkin;->tx()I

    move-result v10

    const/16 v11, 0x10

    invoke-static {v10, v11}, Lio/github/ybshayu/ns/ui/Palette;->alpha(II)I

    move-result v13

    .line 521
    invoke-static {}, Lio/github/ybshayu/ns/ui/minim/MinimSkin;->tx()I

    move-result v10

    const/16 v11, 0x24

    invoke-static {v10, v11}, Lio/github/ybshayu/ns/ui/Palette;->alpha(II)I

    move-result v12

    .line 525
    invoke-static {}, Lio/github/ybshayu/ns/ui/minim/MinimSkin;->tx()I

    move-result v10

    const/16 v11, 0xb4

    invoke-static {v10, v11}, Lio/github/ybshayu/ns/ui/Palette;->alpha(II)I

    move-result v19

    .line 526
    const/4 v11, 0x0

    :goto_8
    if-ge v11, v1, :cond_e

    .line 530
    aget-object v10, v2, v11

    iget-boolean v10, v10, Lio/github/ybshayu/ns/data/DataHub$Lane;->advised:Z

    .line 531
    iget-object v3, v0, Lio/github/ybshayu/ns/ui/minim/MinimNavCard;->lastLaneIcons:[I

    aget-object v4, v2, v11

    iget v4, v4, Lio/github/ybshayu/ns/data/DataHub$Lane;->backIcon:I

    aput v4, v3, v11

    .line 532
    iget-object v3, v0, Lio/github/ybshayu/ns/ui/minim/MinimNavCard;->lastLaneAdv:[Z

    aget-object v4, v2, v11

    iget-boolean v4, v4, Lio/github/ybshayu/ns/data/DataHub$Lane;->advised:Z

    aput-boolean v4, v3, v11

    .line 533
    if-eqz v10, :cond_b

    .line 534
    invoke-virtual {v15}, Ljava/lang/StringBuilder;->length()I

    move-result v3

    if-lez v3, :cond_a

    const-string v3, "\u3001"

    invoke-virtual {v15, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 535
    :cond_a
    add-int/lit8 v3, v11, 0x1

    invoke-virtual {v15, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 538
    :cond_b
    invoke-static {v5}, Lio/github/ybshayu/ns/ui/Ui;->frame(Landroid/content/Context;)Landroid/widget/FrameLayout;

    move-result-object v3

    .line 541
    const/high16 v4, 0x41200000    # 10.0f

    if-eqz v10, :cond_c

    .line 542
    move/from16 v20, v1

    const/4 v1, 0x0

    invoke-static {v4, v14, v1}, Lio/github/ybshayu/ns/ui/Ui;->glass(FII)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v4

    goto :goto_9

    .line 543
    :cond_c
    move/from16 v20, v1

    invoke-static {v4, v13, v12}, Lio/github/ybshayu/ns/ui/Ui;->glass(FII)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v4

    .line 541
    :goto_9
    invoke-virtual {v3, v4}, Landroid/widget/FrameLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 544
    new-instance v1, Lio/github/ybshayu/ns/ui/LanePainterView;

    invoke-direct {v1, v5}, Lio/github/ybshayu/ns/ui/LanePainterView;-><init>(Landroid/content/Context;)V

    .line 546
    aget-object v4, v2, v11

    iget v4, v4, Lio/github/ybshayu/ns/data/DataHub$Lane;->backIcon:I

    if-eqz v10, :cond_d

    move/from16 v10, v17

    goto :goto_a

    :cond_d
    move/from16 v10, v19

    :goto_a
    invoke-virtual {v1, v4, v10}, Lio/github/ybshayu/ns/ui/LanePainterView;->setLane(II)V

    .line 547
    const/16 v4, 0x11

    invoke-static {v7, v8, v4}, Lio/github/ybshayu/ns/ui/Ui;->flGravity(III)Landroid/widget/FrameLayout$LayoutParams;

    move-result-object v4

    invoke-virtual {v3, v1, v4}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 548
    iget-object v1, v0, Lio/github/ybshayu/ns/ui/minim/MinimNavCard;->laneRow:Landroid/widget/LinearLayout;

    const/4 v4, 0x0

    const/16 v16, 0x0

    const/16 v21, 0x0

    move/from16 v10, v18

    move/from16 v22, v11

    move v11, v9

    move/from16 v23, v12

    move v12, v4

    move v4, v13

    move v13, v6

    move/from16 v24, v14

    move/from16 v14, v16

    move-object/from16 v25, v15

    move v15, v6

    move/from16 v16, v21

    invoke-static/range {v10 .. v16}, Lio/github/ybshayu/ns/ui/Ui;->lpm(IIFIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v10

    invoke-virtual {v1, v3, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 526
    add-int/lit8 v11, v22, 0x1

    move v13, v4

    move/from16 v1, v20

    move/from16 v12, v23

    move/from16 v14, v24

    move-object/from16 v15, v25

    const/16 v3, 0x8

    goto/16 :goto_8

    .line 550
    :cond_e
    move-object/from16 v25, v15

    invoke-virtual/range {v25 .. v25}, Ljava/lang/StringBuilder;->length()I

    move-result v1

    if-lez v1, :cond_f

    .line 551
    iget-object v1, v0, Lio/github/ybshayu/ns/ui/minim/MinimNavCard;->laneTip:Landroid/widget/TextView;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\u8bf7\u8d70\u7b2c "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-object/from16 v3, v25

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v3, " \u8f66\u9053"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lio/github/ybshayu/ns/ui/Ui;->setText(Landroid/widget/TextView;Ljava/lang/CharSequence;)V

    .line 552
    iget-object v1, v0, Lio/github/ybshayu/ns/ui/minim/MinimNavCard;->laneTip:Landroid/widget/TextView;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setVisibility(I)V

    goto :goto_b

    .line 554
    :cond_f
    const/4 v2, 0x0

    iget-object v1, v0, Lio/github/ybshayu/ns/ui/minim/MinimNavCard;->laneTip:Landroid/widget/TextView;

    const/16 v3, 0x8

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setVisibility(I)V

    goto :goto_b

    .line 500
    :cond_10
    const/4 v2, 0x0

    .line 557
    :goto_b
    iget-object v1, v0, Lio/github/ybshayu/ns/ui/minim/MinimNavCard;->laneRow:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 558
    return-void
.end method

.method private updateTmc(Lio/github/ybshayu/ns/data/DataHub;Z)V
    .locals 6

    .line 600
    iget-object p1, p1, Lio/github/ybshayu/ns/data/DataHub;->tmc:Lio/github/ybshayu/ns/data/DataHub$Tmc;

    .line 601
    if-eqz p2, :cond_8

    invoke-virtual {p1}, Lio/github/ybshayu/ns/data/DataHub$Tmc;->fresh()Z

    move-result p2

    if-eqz p2, :cond_8

    iget-boolean p2, p1, Lio/github/ybshayu/ns/data/DataHub$Tmc;->enabled:Z

    if-eqz p2, :cond_8

    iget-object p2, p1, Lio/github/ybshayu/ns/data/DataHub$Tmc;->segs:[Lio/github/ybshayu/ns/data/DataHub$TmcSeg;

    if-eqz p2, :cond_8

    iget-object p2, p1, Lio/github/ybshayu/ns/data/DataHub$Tmc;->segs:[Lio/github/ybshayu/ns/data/DataHub$TmcSeg;

    array-length p2, p2

    if-nez p2, :cond_0

    goto/16 :goto_3

    .line 609
    :cond_0
    const/16 p2, 0x11

    .line 610
    iget-object v0, p1, Lio/github/ybshayu/ns/data/DataHub$Tmc;->segs:[Lio/github/ybshayu/ns/data/DataHub$TmcSeg;

    array-length v1, v0

    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v1, :cond_1

    aget-object v4, v0, v3

    .line 611
    mul-int/lit8 p2, p2, 0x1f

    iget v5, v4, Lio/github/ybshayu/ns/data/DataHub$TmcSeg;->status:I

    mul-int/lit8 v5, v5, 0x7

    add-int/2addr p2, v5

    iget v5, v4, Lio/github/ybshayu/ns/data/DataHub$TmcSeg;->percent:I

    mul-int/lit8 v5, v5, 0xd

    add-int/2addr p2, v5

    iget v4, v4, Lio/github/ybshayu/ns/data/DataHub$TmcSeg;->number:I

    add-int/2addr p2, v4

    .line 610
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 613
    :cond_1
    iget v0, p0, Lio/github/ybshayu/ns/ui/minim/MinimNavCard;->lastTmcHash:I

    if-ne p2, v0, :cond_2

    .line 614
    iget-object p1, p0, Lio/github/ybshayu/ns/ui/minim/MinimNavCard;->tmcBar:Landroid/widget/LinearLayout;

    invoke-virtual {p1, v2}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 615
    return-void

    .line 617
    :cond_2
    iput p2, p0, Lio/github/ybshayu/ns/ui/minim/MinimNavCard;->lastTmcHash:I

    .line 618
    iget-object p2, p0, Lio/github/ybshayu/ns/ui/minim/MinimNavCard;->tmcBar:Landroid/widget/LinearLayout;

    invoke-virtual {p2, v2}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 619
    iget-object p2, p0, Lio/github/ybshayu/ns/ui/minim/MinimNavCard;->tmcBar:Landroid/widget/LinearLayout;

    invoke-virtual {p2}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 620
    const/4 p2, 0x0

    :goto_1
    iget-object v0, p1, Lio/github/ybshayu/ns/data/DataHub$Tmc;->segs:[Lio/github/ybshayu/ns/data/DataHub$TmcSeg;

    array-length v0, v0

    if-ge p2, v0, :cond_7

    .line 621
    iget-object v0, p1, Lio/github/ybshayu/ns/data/DataHub$Tmc;->segs:[Lio/github/ybshayu/ns/data/DataHub$TmcSeg;

    aget-object v0, v0, p2

    .line 622
    new-instance v1, Landroid/view/View;

    invoke-virtual {p0}, Lio/github/ybshayu/ns/ui/minim/MinimNavCard;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-direct {v1, v3}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 625
    iget v3, v0, Lio/github/ybshayu/ns/data/DataHub$TmcSeg;->status:I

    const/4 v4, 0x1

    if-ne v3, v4, :cond_3

    const v3, -0xcb3885

    goto :goto_2

    :cond_3
    iget v3, v0, Lio/github/ybshayu/ns/data/DataHub$TmcSeg;->status:I

    const/4 v4, 0x2

    if-ne v3, v4, :cond_4

    const/16 v3, -0x4ec3

    goto :goto_2

    .line 626
    :cond_4
    iget v3, v0, Lio/github/ybshayu/ns/data/DataHub$TmcSeg;->status:I

    const/4 v4, 0x3

    if-ne v3, v4, :cond_5

    const v3, -0xa2a3

    goto :goto_2

    :cond_5
    iget v3, v0, Lio/github/ybshayu/ns/data/DataHub$TmcSeg;->status:I

    const/4 v4, 0x4

    if-ne v3, v4, :cond_6

    const v3, -0x74e5e6

    goto :goto_2

    :cond_6
    const v3, -0x655b4e

    .line 625
    :goto_2
    invoke-virtual {v1, v3}, Landroid/view/View;->setBackgroundColor(I)V

    .line 627
    iget-object v3, p0, Lio/github/ybshayu/ns/ui/minim/MinimNavCard;->tmcBar:Landroid/widget/LinearLayout;

    const/4 v4, 0x6

    const/high16 v5, 0x3f800000    # 1.0f

    iget v0, v0, Lio/github/ybshayu/ns/data/DataHub$TmcSeg;->percent:I

    int-to-float v0, v0

    invoke-static {v5, v0}, Ljava/lang/Math;->max(FF)F

    move-result v0

    invoke-static {v2, v4, v0}, Lio/github/ybshayu/ns/ui/Ui;->lp(IIF)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v0

    invoke-virtual {v3, v1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 620
    add-int/lit8 p2, p2, 0x1

    goto :goto_1

    .line 629
    :cond_7
    return-void

    .line 602
    :cond_8
    :goto_3
    iget-object p1, p0, Lio/github/ybshayu/ns/ui/minim/MinimNavCard;->tmcBar:Landroid/widget/LinearLayout;

    invoke-virtual {p1}, Landroid/widget/LinearLayout;->getVisibility()I

    move-result p1

    const/16 p2, 0x8

    if-eq p1, p2, :cond_9

    .line 603
    iget-object p1, p0, Lio/github/ybshayu/ns/ui/minim/MinimNavCard;->tmcBar:Landroid/widget/LinearLayout;

    invoke-virtual {p1, p2}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 604
    iget-object p1, p0, Lio/github/ybshayu/ns/ui/minim/MinimNavCard;->tmcBar:Landroid/widget/LinearLayout;

    invoke-virtual {p1}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 606
    :cond_9
    const/high16 p1, -0x80000000

    iput p1, p0, Lio/github/ybshayu/ns/ui/minim/MinimNavCard;->lastTmcHash:I

    .line 607
    return-void
.end method


# virtual methods
.method public setExpanded(Z)V
    .locals 1

    .line 332
    iget-boolean v0, p0, Lio/github/ybshayu/ns/ui/minim/MinimNavCard;->expanded:Z

    if-ne v0, p1, :cond_0

    return-void

    .line 333
    :cond_0
    iput-boolean p1, p0, Lio/github/ybshayu/ns/ui/minim/MinimNavCard;->expanded:Z

    .line 334
    if-eqz p1, :cond_1

    const p1, 0x3f9c28f6    # 1.22f

    goto :goto_0

    :cond_1
    const/high16 p1, 0x3f800000    # 1.0f

    :goto_0
    iput p1, p0, Lio/github/ybshayu/ns/ui/minim/MinimNavCard;->sc:F

    .line 335
    invoke-direct {p0}, Lio/github/ybshayu/ns/ui/minim/MinimNavCard;->applySizes()V

    .line 336
    invoke-virtual {p0}, Lio/github/ybshayu/ns/ui/minim/MinimNavCard;->requestLayout()V

    .line 337
    return-void
.end method

.method public setListener(Lio/github/ybshayu/ns/ui/minim/MinimNavCard$Listener;)V
    .locals 0

    .line 323
    iput-object p1, p0, Lio/github/ybshayu/ns/ui/minim/MinimNavCard;->listener:Lio/github/ybshayu/ns/ui/minim/MinimNavCard$Listener;

    .line 324
    return-void
.end method

.method public update(Lio/github/ybshayu/ns/data/DataHub;)V
    .locals 11

    .line 399
    iget-object v0, p1, Lio/github/ybshayu/ns/data/DataHub;->guide:Lio/github/ybshayu/ns/data/DataHub$Guide;

    .line 401
    invoke-virtual {p1}, Lio/github/ybshayu/ns/data/DataHub;->navigating()Z

    move-result v1

    .line 402
    invoke-virtual {p1}, Lio/github/ybshayu/ns/data/DataHub;->cruising()Z

    move-result v2

    .line 403
    iget-object v3, p1, Lio/github/ybshayu/ns/data/DataHub;->car:Lio/github/ybshayu/ns/data/DataHub$Car;

    iget v3, v3, Lio/github/ybshayu/ns/data/DataHub$Car;->speed:I

    const/4 v4, -0x1

    if-ltz v3, :cond_0

    iget-object v3, p1, Lio/github/ybshayu/ns/data/DataHub;->car:Lio/github/ybshayu/ns/data/DataHub$Car;

    iget v3, v3, Lio/github/ybshayu/ns/data/DataHub$Car;->speed:I

    goto :goto_0

    :cond_0
    invoke-virtual {v0}, Lio/github/ybshayu/ns/data/DataHub$Guide;->fresh()Z

    move-result v3

    if-eqz v3, :cond_1

    iget v3, v0, Lio/github/ybshayu/ns/data/DataHub$Guide;->curSpeed:I

    goto :goto_0

    :cond_1
    const/4 v3, -0x1

    .line 405
    :goto_0
    const-string v5, ""

    const/16 v6, 0x8

    const/4 v7, 0x0

    if-eqz v1, :cond_9

    .line 406
    iget-object v2, p0, Lio/github/ybshayu/ns/ui/minim/MinimNavCard;->arrow:Landroid/widget/ImageView;

    invoke-virtual {v2, v7}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 407
    iget-object v2, p0, Lio/github/ybshayu/ns/ui/minim/MinimNavCard;->textsCol:Landroid/widget/LinearLayout;

    invoke-virtual {v2, v7}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 408
    iget-object v2, p0, Lio/github/ybshayu/ns/ui/minim/MinimNavCard;->spdWrap:Landroid/widget/LinearLayout;

    invoke-virtual {v2, v6}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 409
    iget v2, v0, Lio/github/ybshayu/ns/data/DataHub$Guide;->newIcon:I

    if-ltz v2, :cond_2

    iget v2, v0, Lio/github/ybshayu/ns/data/DataHub$Guide;->newIcon:I

    goto :goto_1

    :cond_2
    iget v2, v0, Lio/github/ybshayu/ns/data/DataHub$Guide;->icon:I

    .line 411
    :goto_1
    iget v3, v0, Lio/github/ybshayu/ns/data/DataHub$Guide;->roundaboutNum:I

    invoke-static {v2, v3}, Lio/github/ybshayu/ns/ui/IconAssets;->roundabout(II)I

    move-result v3

    .line 412
    if-eqz v3, :cond_4

    .line 414
    iget-object v3, p0, Lio/github/ybshayu/ns/ui/minim/MinimNavCard;->arrow:Landroid/widget/ImageView;

    invoke-virtual {v3}, Landroid/widget/ImageView;->getWidth()I

    move-result v3

    if-lez v3, :cond_3

    iget-object v3, p0, Lio/github/ybshayu/ns/ui/minim/MinimNavCard;->arrow:Landroid/widget/ImageView;

    invoke-virtual {v3}, Landroid/widget/ImageView;->getWidth()I

    move-result v3

    goto :goto_2

    :cond_3
    const/high16 v3, 0x43480000    # 200.0f

    invoke-direct {p0, v3}, Lio/github/ybshayu/ns/ui/minim/MinimNavCard;->s(F)I

    move-result v3

    .line 415
    :goto_2
    iget-object v8, p0, Lio/github/ybshayu/ns/ui/minim/MinimNavCard;->arrow:Landroid/widget/ImageView;

    iget v9, v0, Lio/github/ybshayu/ns/data/DataHub$Guide;->roundaboutNum:I

    .line 416
    invoke-static {}, Lio/github/ybshayu/ns/ui/minim/MinimSkin;->tx()I

    move-result v10

    .line 415
    invoke-static {v9, v3, v10}, Lio/github/ybshayu/ns/ui/RoundaboutPainter;->bitmap(III)Landroid/graphics/Bitmap;

    move-result-object v3

    invoke-virtual {v8, v3}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    .line 417
    iput v4, p0, Lio/github/ybshayu/ns/ui/minim/MinimNavCard;->lastArrowRes:I

    .line 418
    goto :goto_3

    .line 419
    :cond_4
    invoke-static {v2}, Lio/github/ybshayu/ns/ui/minim/MinimAssets;->turn(I)I

    move-result v3

    .line 420
    iget v8, p0, Lio/github/ybshayu/ns/ui/minim/MinimNavCard;->lastArrowRes:I

    if-eq v3, v8, :cond_5

    .line 421
    iput v3, p0, Lio/github/ybshayu/ns/ui/minim/MinimNavCard;->lastArrowRes:I

    .line 422
    iget-object v8, p0, Lio/github/ybshayu/ns/ui/minim/MinimNavCard;->arrow:Landroid/widget/ImageView;

    invoke-virtual {v8, v3}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 425
    :cond_5
    :goto_3
    iget-object v3, p0, Lio/github/ybshayu/ns/ui/minim/MinimNavCard;->dist:Landroid/widget/TextView;

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    iget v9, v0, Lio/github/ybshayu/ns/data/DataHub$Guide;->segRemainDis:I

    invoke-static {v9}, Lio/github/ybshayu/ns/ui/home/NavCard;->fmtDist(I)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v9, " \u540e"

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v3, v8}, Lio/github/ybshayu/ns/ui/Ui;->setText(Landroid/widget/TextView;Ljava/lang/CharSequence;)V

    .line 426
    iget v3, v0, Lio/github/ybshayu/ns/data/DataHub$Guide;->roundaboutNum:I

    invoke-static {v2, v3}, Lio/github/ybshayu/ns/ui/IconPaths;->roundaboutText(II)Ljava/lang/String;

    move-result-object v3

    .line 427
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    .line 428
    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v9

    if-lez v9, :cond_6

    invoke-virtual {v8, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, " \u00b7 "

    invoke-virtual {v8, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 429
    :cond_6
    iget-object v3, v0, Lio/github/ybshayu/ns/data/DataHub$Guide;->nextRoad:Ljava/lang/String;

    if-eqz v3, :cond_7

    iget-object v3, v0, Lio/github/ybshayu/ns/data/DataHub$Guide;->nextRoad:Ljava/lang/String;

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v3

    if-lez v3, :cond_7

    iget-object v3, v0, Lio/github/ybshayu/ns/data/DataHub$Guide;->nextRoad:Ljava/lang/String;

    invoke-virtual {v8, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 430
    :cond_7
    invoke-virtual {v8}, Ljava/lang/StringBuilder;->length()I

    move-result v3

    if-nez v3, :cond_8

    invoke-static {v2}, Lio/github/ybshayu/ns/ui/IconPaths;->turnText(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v8, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 431
    :cond_8
    iget-object v2, p0, Lio/github/ybshayu/ns/ui/minim/MinimNavCard;->roadName:Landroid/widget/TextView;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Lio/github/ybshayu/ns/ui/Ui;->setText(Landroid/widget/TextView;Ljava/lang/CharSequence;)V

    .line 432
    goto/16 :goto_7

    :cond_9
    if-eqz v2, :cond_e

    .line 435
    iget-object v2, p0, Lio/github/ybshayu/ns/ui/minim/MinimNavCard;->arrow:Landroid/widget/ImageView;

    invoke-virtual {v2, v7}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 436
    iget-object v2, p0, Lio/github/ybshayu/ns/ui/minim/MinimNavCard;->textsCol:Landroid/widget/LinearLayout;

    invoke-virtual {v2, v7}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 437
    iget-object v2, p0, Lio/github/ybshayu/ns/ui/minim/MinimNavCard;->spdWrap:Landroid/widget/LinearLayout;

    invoke-virtual {v2, v6}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 438
    const/16 v2, 0x9

    invoke-static {v2}, Lio/github/ybshayu/ns/ui/minim/MinimAssets;->turn(I)I

    move-result v2

    .line 439
    iget v8, p0, Lio/github/ybshayu/ns/ui/minim/MinimNavCard;->lastArrowRes:I

    if-eq v2, v8, :cond_a

    .line 440
    iput v2, p0, Lio/github/ybshayu/ns/ui/minim/MinimNavCard;->lastArrowRes:I

    .line 441
    iget-object v8, p0, Lio/github/ybshayu/ns/ui/minim/MinimNavCard;->arrow:Landroid/widget/ImageView;

    invoke-virtual {v8, v2}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 443
    :cond_a
    iget-object v2, v0, Lio/github/ybshayu/ns/data/DataHub$Guide;->cruiseRoad:Ljava/lang/String;

    if-eqz v2, :cond_b

    iget-object v2, v0, Lio/github/ybshayu/ns/data/DataHub$Guide;->cruiseRoad:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v2

    if-lez v2, :cond_b

    iget-object v2, v0, Lio/github/ybshayu/ns/data/DataHub$Guide;->cruiseRoad:Ljava/lang/String;

    goto :goto_4

    :cond_b
    move-object v2, v5

    .line 444
    :goto_4
    iget-object v8, p0, Lio/github/ybshayu/ns/ui/minim/MinimNavCard;->dist:Landroid/widget/TextView;

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v9

    const-string v10, "\u5de1\u822a\u4e2d"

    if-lez v9, :cond_c

    goto :goto_5

    :cond_c
    move-object v2, v10

    :goto_5
    invoke-static {v8, v2}, Lio/github/ybshayu/ns/ui/Ui;->setText(Landroid/widget/TextView;Ljava/lang/CharSequence;)V

    .line 445
    iget-object v2, p0, Lio/github/ybshayu/ns/ui/minim/MinimNavCard;->roadName:Landroid/widget/TextView;

    if-ltz v3, :cond_d

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "\u5de1\u822a\u4e2d \u00b7 "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, " km/h"

    invoke-virtual {v8, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    :cond_d
    invoke-static {v2, v10}, Lio/github/ybshayu/ns/ui/Ui;->setText(Landroid/widget/TextView;Ljava/lang/CharSequence;)V

    .line 446
    goto :goto_7

    .line 447
    :cond_e
    iget-object v2, p0, Lio/github/ybshayu/ns/ui/minim/MinimNavCard;->arrow:Landroid/widget/ImageView;

    invoke-virtual {v2, v6}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 448
    iget-object v2, p0, Lio/github/ybshayu/ns/ui/minim/MinimNavCard;->textsCol:Landroid/widget/LinearLayout;

    invoke-virtual {v2, v6}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 449
    iget-object v2, p0, Lio/github/ybshayu/ns/ui/minim/MinimNavCard;->spdWrap:Landroid/widget/LinearLayout;

    invoke-virtual {v2, v7}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 450
    iget-object v2, p0, Lio/github/ybshayu/ns/ui/minim/MinimNavCard;->speed:Landroid/widget/TextView;

    if-ltz v3, :cond_f

    invoke-static {v3}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v3

    goto :goto_6

    :cond_f
    const-string v3, "0"

    :goto_6
    invoke-static {v2, v3}, Lio/github/ybshayu/ns/ui/Ui;->setText(Landroid/widget/TextView;Ljava/lang/CharSequence;)V

    .line 453
    :goto_7
    invoke-direct {p0, p1}, Lio/github/ybshayu/ns/ui/minim/MinimNavCard;->updateLanes(Lio/github/ybshayu/ns/data/DataHub;)V

    .line 454
    invoke-direct {p0, p1}, Lio/github/ybshayu/ns/ui/minim/MinimNavCard;->updateHld(Lio/github/ybshayu/ns/data/DataHub;)V

    .line 455
    invoke-direct {p0, p1}, Lio/github/ybshayu/ns/ui/minim/MinimNavCard;->updateCam(Lio/github/ybshayu/ns/data/DataHub;)V

    .line 456
    invoke-direct {p0, p1, v1}, Lio/github/ybshayu/ns/ui/minim/MinimNavCard;->updateTmc(Lio/github/ybshayu/ns/data/DataHub;Z)V

    .line 459
    iget-object p1, p0, Lio/github/ybshayu/ns/ui/minim/MinimNavCard;->cjBar:Landroid/widget/LinearLayout;

    if-eqz v1, :cond_10

    const/4 v2, 0x0

    goto :goto_8

    :cond_10
    const/16 v2, 0x8

    :goto_8
    invoke-virtual {p1, v2}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 460
    iget-object p1, p0, Lio/github/ybshayu/ns/ui/minim/MinimNavCard;->quickRow:Landroid/widget/LinearLayout;

    if-eqz v1, :cond_11

    goto :goto_9

    :cond_11
    const/4 v6, 0x0

    :goto_9
    invoke-virtual {p1, v6}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 461
    if-eqz v1, :cond_14

    .line 462
    iget-object p1, p0, Lio/github/ybshayu/ns/ui/minim/MinimNavCard;->cjRemain:Landroid/widget/TextView;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u5269\u4f59 "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, v0, Lio/github/ybshayu/ns/data/DataHub$Guide;->routeRemainDis:I

    invoke-static {v2}, Lio/github/ybshayu/ns/ui/home/NavCard;->fmtDist(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {p1, v1}, Lio/github/ybshayu/ns/ui/Ui;->setText(Landroid/widget/TextView;Ljava/lang/CharSequence;)V

    .line 463
    iget p1, v0, Lio/github/ybshayu/ns/data/DataHub$Guide;->routeRemainTime:I

    if-lez p1, :cond_12

    const/4 p1, 0x1

    iget v0, v0, Lio/github/ybshayu/ns/data/DataHub$Guide;->routeRemainTime:I

    div-int/lit8 v0, v0, 0x3c

    invoke-static {p1, v0}, Ljava/lang/Math;->max(II)I

    move-result v4

    .line 464
    :cond_12
    iget-object p1, p0, Lio/github/ybshayu/ns/ui/minim/MinimNavCard;->cjEst:Landroid/widget/TextView;

    if-lez v4, :cond_13

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u9884\u8ba1 "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " \u5206\u949f"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    :cond_13
    invoke-static {p1, v5}, Lio/github/ybshayu/ns/ui/Ui;->setText(Landroid/widget/TextView;Ljava/lang/CharSequence;)V

    .line 466
    :cond_14
    return-void
.end method
