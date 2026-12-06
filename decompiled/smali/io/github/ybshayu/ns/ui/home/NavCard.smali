.class public Lio/github/ybshayu/ns/ui/home/NavCard;
.super Landroid/widget/FrameLayout;
.source "NavCard.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lio/github/ybshayu/ns/ui/home/NavCard$Listener;
    }
.end annotation


# static fields
.field private static final MAX_LANES:I = 0x8


# instance fields
.field private final act:Landroid/widget/TextView;

.field private final arrow:Lio/github/ybshayu/ns/ui/IconView;

.field private final arrowBox:Landroid/widget/FrameLayout;

.field private final bottomRow:Landroid/widget/LinearLayout;

.field private final camRow:Landroid/widget/TextView;

.field private final curNext:Landroid/widget/TextView;

.field private final dist:Landroid/widget/TextView;

.field private final laneRowWrap:Landroid/widget/LinearLayout;

.field private final laneTip:Landroid/widget/TextView;

.field private final lanesRow:Landroid/widget/LinearLayout;

.field private lastArrowColor:I

.field private lastArrowPath:Ljava/lang/String;

.field private lastLaneAdv:[Z

.field private lastLaneCount:I

.field private lastLaneIcons:[I

.field private lastTlStatus:I

.field private lastTmcHash:I

.field private listener:Lio/github/ybshayu/ns/ui/home/NavCard$Listener;

.field private final remain:Landroid/widget/TextView;

.field private final tlGroup:Landroid/widget/LinearLayout;

.field private final tlLamp:Landroid/view/View;

.field private final tlSec:Landroid/widget/TextView;

.field private final tlTxt:Landroid/widget/TextView;

.field private final tmcBar:Landroid/widget/LinearLayout;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 24

    .line 79
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-direct/range {p0 .. p1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 70
    const/4 v2, -0x1

    iput v2, v0, Lio/github/ybshayu/ns/ui/home/NavCard;->lastLaneCount:I

    .line 71
    const/4 v3, 0x0

    new-array v4, v3, [I

    iput-object v4, v0, Lio/github/ybshayu/ns/ui/home/NavCard;->lastLaneIcons:[I

    .line 72
    new-array v4, v3, [Z

    iput-object v4, v0, Lio/github/ybshayu/ns/ui/home/NavCard;->lastLaneAdv:[Z

    .line 73
    const/high16 v4, -0x80000000

    iput v4, v0, Lio/github/ybshayu/ns/ui/home/NavCard;->lastTmcHash:I

    .line 75
    iput v4, v0, Lio/github/ybshayu/ns/ui/home/NavCard;->lastArrowColor:I

    .line 76
    const/16 v4, -0x63

    iput v4, v0, Lio/github/ybshayu/ns/ui/home/NavCard;->lastTlStatus:I

    .line 80
    invoke-static/range {p0 .. p0}, Lio/github/ybshayu/ns/ui/Ui;->cardTagged(Landroid/view/View;)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v4

    invoke-virtual {v0, v4}, Lio/github/ybshayu/ns/ui/home/NavCard;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 81
    const/16 v4, 0x12

    const/16 v5, 0xa

    invoke-virtual {v0, v4, v5, v4, v5}, Lio/github/ybshayu/ns/ui/home/NavCard;->setPadding(IIII)V

    .line 83
    invoke-static/range {p1 .. p1}, Lio/github/ybshayu/ns/ui/Ui;->col(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v4

    .line 84
    new-instance v5, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v5, v2, v2}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v4, v5}, Lio/github/ybshayu/ns/ui/home/NavCard;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 89
    invoke-static/range {p1 .. p1}, Lio/github/ybshayu/ns/ui/Ui;->col(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v5

    .line 90
    const/16 v6, 0x10

    invoke-virtual {v5, v6}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 93
    invoke-static/range {p1 .. p1}, Lio/github/ybshayu/ns/ui/Ui;->row(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v7

    .line 94
    invoke-virtual {v7, v6}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 95
    invoke-static/range {p1 .. p1}, Lio/github/ybshayu/ns/ui/Ui;->frame(Landroid/content/Context;)Landroid/widget/FrameLayout;

    move-result-object v8

    iput-object v8, v0, Lio/github/ybshayu/ns/ui/home/NavCard;->arrowBox:Landroid/widget/FrameLayout;

    .line 96
    const/high16 v9, 0x41900000    # 18.0f

    const v10, 0x244da3ff

    const v11, 0x4d4da3ff    # 2.15629808E8f

    invoke-static {v9, v10, v11}, Lio/github/ybshayu/ns/ui/Ui;->glass(FII)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v10

    invoke-virtual {v8, v10}, Landroid/widget/FrameLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 97
    const-string v8, "M12 19V5M5 12l7-7 7 7"

    const/high16 v10, 0x42200000    # 40.0f

    const v11, -0xb25c01

    invoke-static {v1, v8, v10, v11}, Lio/github/ybshayu/ns/ui/Ui;->icon(Landroid/content/Context;Ljava/lang/String;FI)Lio/github/ybshayu/ns/ui/IconView;

    move-result-object v8

    iput-object v8, v0, Lio/github/ybshayu/ns/ui/home/NavCard;->arrow:Lio/github/ybshayu/ns/ui/IconView;

    .line 98
    iget-object v10, v0, Lio/github/ybshayu/ns/ui/home/NavCard;->arrowBox:Landroid/widget/FrameLayout;

    const/16 v11, 0x28

    const/16 v12, 0x11

    invoke-static {v11, v11, v12}, Lio/github/ybshayu/ns/ui/Ui;->flGravity(III)Landroid/widget/FrameLayout$LayoutParams;

    move-result-object v11

    invoke-virtual {v10, v8, v11}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 99
    iget-object v8, v0, Lio/github/ybshayu/ns/ui/home/NavCard;->arrowBox:Landroid/widget/FrameLayout;

    const/16 v10, 0x40

    invoke-static {v10, v10}, Lio/github/ybshayu/ns/ui/Ui;->lp(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v10

    invoke-virtual {v7, v8, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 101
    const-string v8, "\u2014"

    const/high16 v10, 0x42100000    # 36.0f

    const v11, -0xd0a07

    const/4 v12, 0x1

    invoke-static {v1, v8, v10, v11, v12}, Lio/github/ybshayu/ns/ui/Ui;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v8

    iput-object v8, v0, Lio/github/ybshayu/ns/ui/home/NavCard;->act:Landroid/widget/TextView;

    .line 102
    invoke-virtual {v8, v12}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 103
    iget-object v8, v0, Lio/github/ybshayu/ns/ui/home/NavCard;->act:Landroid/widget/TextView;

    invoke-virtual {v8, v3}, Landroid/widget/TextView;->setIncludeFontPadding(Z)V

    .line 104
    iget-object v8, v0, Lio/github/ybshayu/ns/ui/home/NavCard;->act:Landroid/widget/TextView;

    const/4 v13, -0x2

    const/4 v14, -0x2

    const/4 v15, 0x0

    const/16 v16, 0xe

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    invoke-static/range {v13 .. v19}, Lio/github/ybshayu/ns/ui/Ui;->lpm(IIFIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v10

    invoke-virtual {v7, v8, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 106
    const-string v8, ""

    const/high16 v10, 0x41a00000    # 20.0f

    invoke-static {v1, v8, v10, v11, v3}, Lio/github/ybshayu/ns/ui/Ui;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v10

    iput-object v10, v0, Lio/github/ybshayu/ns/ui/home/NavCard;->dist:Landroid/widget/TextView;

    .line 107
    const v13, 0x3f4ccccd    # 0.8f

    invoke-virtual {v10, v13}, Landroid/widget/TextView;->setAlpha(F)V

    .line 108
    iget-object v10, v0, Lio/github/ybshayu/ns/ui/home/NavCard;->dist:Landroid/widget/TextView;

    invoke-virtual {v10, v12}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 109
    iget-object v10, v0, Lio/github/ybshayu/ns/ui/home/NavCard;->dist:Landroid/widget/TextView;

    invoke-virtual {v10, v3}, Landroid/widget/TextView;->setIncludeFontPadding(Z)V

    .line 110
    iget-object v10, v0, Lio/github/ybshayu/ns/ui/home/NavCard;->dist:Landroid/widget/TextView;

    sget-object v13, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v10, v13}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 111
    iget-object v10, v0, Lio/github/ybshayu/ns/ui/home/NavCard;->dist:Landroid/widget/TextView;

    const/4 v13, 0x0

    const/high16 v15, 0x3f800000    # 1.0f

    const/16 v16, 0xa

    const/16 v18, 0xa

    invoke-static/range {v13 .. v19}, Lio/github/ybshayu/ns/ui/Ui;->lpm(IIFIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v13

    invoke-virtual {v7, v10, v13}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 113
    invoke-static/range {p1 .. p1}, Lio/github/ybshayu/ns/ui/Ui;->row(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v10

    iput-object v10, v0, Lio/github/ybshayu/ns/ui/home/NavCard;->tlGroup:Landroid/widget/LinearLayout;

    .line 114
    invoke-virtual {v10, v6}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 115
    iget-object v10, v0, Lio/github/ybshayu/ns/ui/home/NavCard;->tlGroup:Landroid/widget/LinearLayout;

    const/high16 v13, 0x41400000    # 12.0f

    const v14, 0x1affffff

    const v15, 0x2effffff

    invoke-static {v13, v14, v15}, Lio/github/ybshayu/ns/ui/Ui;->glass(FII)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v13

    invoke-virtual {v10, v13}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 116
    iget-object v10, v0, Lio/github/ybshayu/ns/ui/home/NavCard;->tlGroup:Landroid/widget/LinearLayout;

    const/16 v13, 0xc

    const/4 v14, 0x5

    const/16 v15, 0xe

    invoke-virtual {v10, v13, v14, v15, v14}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 117
    iget-object v10, v0, Lio/github/ybshayu/ns/ui/home/NavCard;->tlGroup:Landroid/widget/LinearLayout;

    const/16 v14, 0x8

    invoke-virtual {v10, v14}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 118
    new-instance v10, Landroid/view/View;

    invoke-direct {v10, v1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    iput-object v10, v0, Lio/github/ybshayu/ns/ui/home/NavCard;->tlLamp:Landroid/view/View;

    .line 119
    const v15, -0xa2a3

    invoke-static {v15, v3}, Lio/github/ybshayu/ns/ui/Ui;->oval(II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v15

    invoke-virtual {v10, v15}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 120
    iget-object v10, v0, Lio/github/ybshayu/ns/ui/home/NavCard;->tlGroup:Landroid/widget/LinearLayout;

    iget-object v15, v0, Lio/github/ybshayu/ns/ui/home/NavCard;->tlLamp:Landroid/view/View;

    const/16 v13, 0x14

    invoke-static {v13, v13}, Lio/github/ybshayu/ns/ui/Ui;->lp(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v13

    invoke-virtual {v10, v15, v13}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 121
    const/high16 v10, 0x41d00000    # 26.0f

    invoke-static {v1, v8, v10, v11, v12}, Lio/github/ybshayu/ns/ui/Ui;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v10

    iput-object v10, v0, Lio/github/ybshayu/ns/ui/home/NavCard;->tlSec:Landroid/widget/TextView;

    .line 122
    invoke-virtual {v10, v3}, Landroid/widget/TextView;->setIncludeFontPadding(Z)V

    .line 123
    iget-object v10, v0, Lio/github/ybshayu/ns/ui/home/NavCard;->tlGroup:Landroid/widget/LinearLayout;

    iget-object v13, v0, Lio/github/ybshayu/ns/ui/home/NavCard;->tlSec:Landroid/widget/TextView;

    const/16 v17, -0x2

    const/16 v18, -0x2

    const/16 v19, 0x0

    const/16 v20, 0x9

    const/16 v21, 0x0

    const/16 v22, 0x0

    const/16 v23, 0x0

    invoke-static/range {v17 .. v23}, Lio/github/ybshayu/ns/ui/Ui;->lpm(IIFIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v15

    invoke-virtual {v10, v13, v15}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 124
    const/high16 v10, 0x41500000    # 13.0f

    invoke-static {v1, v8, v10, v11, v3}, Lio/github/ybshayu/ns/ui/Ui;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v13

    iput-object v13, v0, Lio/github/ybshayu/ns/ui/home/NavCard;->tlTxt:Landroid/widget/TextView;

    .line 125
    const/high16 v15, 0x3f400000    # 0.75f

    invoke-virtual {v13, v15}, Landroid/widget/TextView;->setAlpha(F)V

    .line 126
    iget-object v13, v0, Lio/github/ybshayu/ns/ui/home/NavCard;->tlGroup:Landroid/widget/LinearLayout;

    iget-object v15, v0, Lio/github/ybshayu/ns/ui/home/NavCard;->tlTxt:Landroid/widget/TextView;

    const/16 v20, 0x6

    invoke-static/range {v17 .. v23}, Lio/github/ybshayu/ns/ui/Ui;->lpm(IIFIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v10

    invoke-virtual {v13, v15, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 127
    iget-object v10, v0, Lio/github/ybshayu/ns/ui/home/NavCard;->tlGroup:Landroid/widget/LinearLayout;

    invoke-virtual {v7, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 128
    const/4 v10, -0x2

    invoke-static {v2, v10}, Lio/github/ybshayu/ns/ui/Ui;->lp(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v13

    invoke-virtual {v5, v7, v13}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 131
    invoke-static/range {p1 .. p1}, Lio/github/ybshayu/ns/ui/Ui;->row(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v7

    .line 132
    invoke-virtual {v7, v6}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 133
    invoke-static {v1, v8, v9, v11, v3}, Lio/github/ybshayu/ns/ui/Ui;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v9

    iput-object v9, v0, Lio/github/ybshayu/ns/ui/home/NavCard;->remain:Landroid/widget/TextView;

    .line 134
    const v13, 0x3f59999a    # 0.85f

    invoke-virtual {v9, v13}, Landroid/widget/TextView;->setAlpha(F)V

    .line 135
    iget-object v9, v0, Lio/github/ybshayu/ns/ui/home/NavCard;->remain:Landroid/widget/TextView;

    invoke-virtual {v9, v12}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 136
    iget-object v9, v0, Lio/github/ybshayu/ns/ui/home/NavCard;->remain:Landroid/widget/TextView;

    invoke-virtual {v9, v3}, Landroid/widget/TextView;->setIncludeFontPadding(Z)V

    .line 137
    iget-object v9, v0, Lio/github/ybshayu/ns/ui/home/NavCard;->remain:Landroid/widget/TextView;

    sget-object v15, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v9, v15}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 138
    iget-object v9, v0, Lio/github/ybshayu/ns/ui/home/NavCard;->remain:Landroid/widget/TextView;

    invoke-virtual {v9, v14}, Landroid/widget/TextView;->setVisibility(I)V

    .line 139
    iget-object v9, v0, Lio/github/ybshayu/ns/ui/home/NavCard;->remain:Landroid/widget/TextView;

    const/high16 v15, 0x40000000    # 2.0f

    invoke-static {v3, v10, v15}, Lio/github/ybshayu/ns/ui/Ui;->lp(IIF)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v15

    invoke-virtual {v7, v9, v15}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 140
    const/high16 v9, 0x41500000    # 13.0f

    invoke-static {v1, v8, v9, v11, v3}, Lio/github/ybshayu/ns/ui/Ui;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v9

    iput-object v9, v0, Lio/github/ybshayu/ns/ui/home/NavCard;->curNext:Landroid/widget/TextView;

    .line 141
    const v15, 0x3f19999a    # 0.6f

    invoke-virtual {v9, v15}, Landroid/widget/TextView;->setAlpha(F)V

    .line 142
    iget-object v9, v0, Lio/github/ybshayu/ns/ui/home/NavCard;->curNext:Landroid/widget/TextView;

    invoke-virtual {v9, v12}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 143
    iget-object v9, v0, Lio/github/ybshayu/ns/ui/home/NavCard;->curNext:Landroid/widget/TextView;

    invoke-virtual {v9, v3}, Landroid/widget/TextView;->setIncludeFontPadding(Z)V

    .line 144
    iget-object v9, v0, Lio/github/ybshayu/ns/ui/home/NavCard;->curNext:Landroid/widget/TextView;

    sget-object v15, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v9, v15}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 145
    iget-object v9, v0, Lio/github/ybshayu/ns/ui/home/NavCard;->curNext:Landroid/widget/TextView;

    invoke-virtual {v9, v14}, Landroid/widget/TextView;->setVisibility(I)V

    .line 146
    iget-object v9, v0, Lio/github/ybshayu/ns/ui/home/NavCard;->curNext:Landroid/widget/TextView;

    const/high16 v15, 0x3f800000    # 1.0f

    invoke-static {v3, v10, v15}, Lio/github/ybshayu/ns/ui/Ui;->lp(IIF)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v10

    invoke-virtual {v7, v9, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 147
    const/16 v17, -0x1

    const/16 v20, 0x0

    const/16 v21, 0x4

    invoke-static/range {v17 .. v23}, Lio/github/ybshayu/ns/ui/Ui;->lpm(IIFIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v9

    invoke-virtual {v5, v7, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 148
    invoke-static {v2, v3, v15}, Lio/github/ybshayu/ns/ui/Ui;->lp(IIF)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v2

    invoke-virtual {v4, v5, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 151
    invoke-static/range {p1 .. p1}, Lio/github/ybshayu/ns/ui/Ui;->row(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v2

    .line 152
    invoke-virtual {v2, v6}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 153
    invoke-virtual {v2, v14}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 154
    iput-object v2, v0, Lio/github/ybshayu/ns/ui/home/NavCard;->laneRowWrap:Landroid/widget/LinearLayout;

    .line 155
    invoke-static/range {p1 .. p1}, Lio/github/ybshayu/ns/ui/Ui;->row(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v5

    iput-object v5, v0, Lio/github/ybshayu/ns/ui/home/NavCard;->lanesRow:Landroid/widget/LinearLayout;

    .line 156
    invoke-virtual {v5, v6}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 157
    iget-object v5, v0, Lio/github/ybshayu/ns/ui/home/NavCard;->lanesRow:Landroid/widget/LinearLayout;

    invoke-virtual {v5, v14}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 158
    iget-object v5, v0, Lio/github/ybshayu/ns/ui/home/NavCard;->lanesRow:Landroid/widget/LinearLayout;

    invoke-virtual {v2, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 159
    invoke-static/range {p1 .. p1}, Lio/github/ybshayu/ns/ui/Ui;->spacer(Landroid/content/Context;)Landroid/view/View;

    move-result-object v5

    invoke-virtual {v2, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 160
    const/high16 v5, 0x41800000    # 16.0f

    invoke-static {v1, v8, v5, v11, v12}, Lio/github/ybshayu/ns/ui/Ui;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v7

    iput-object v7, v0, Lio/github/ybshayu/ns/ui/home/NavCard;->laneTip:Landroid/widget/TextView;

    .line 161
    invoke-virtual {v7, v13}, Landroid/widget/TextView;->setAlpha(F)V

    .line 162
    iget-object v7, v0, Lio/github/ybshayu/ns/ui/home/NavCard;->laneTip:Landroid/widget/TextView;

    invoke-virtual {v7, v12}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 163
    iget-object v7, v0, Lio/github/ybshayu/ns/ui/home/NavCard;->laneTip:Landroid/widget/TextView;

    invoke-virtual {v7, v3}, Landroid/widget/TextView;->setIncludeFontPadding(Z)V

    .line 164
    iget-object v7, v0, Lio/github/ybshayu/ns/ui/home/NavCard;->laneTip:Landroid/widget/TextView;

    invoke-virtual {v2, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 165
    const/16 v18, 0x28

    invoke-static/range {v17 .. v23}, Lio/github/ybshayu/ns/ui/Ui;->lpm(IIFIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v7

    invoke-virtual {v4, v2, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 168
    invoke-static/range {p1 .. p1}, Lio/github/ybshayu/ns/ui/Ui;->row(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v2

    iput-object v2, v0, Lio/github/ybshayu/ns/ui/home/NavCard;->bottomRow:Landroid/widget/LinearLayout;

    .line 169
    invoke-virtual {v2, v6}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 170
    iget-object v2, v0, Lio/github/ybshayu/ns/ui/home/NavCard;->bottomRow:Landroid/widget/LinearLayout;

    invoke-virtual {v2, v14}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 171
    const/16 v2, -0x4c4d

    invoke-static {v1, v8, v5, v2, v3}, Lio/github/ybshayu/ns/ui/Ui;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v2

    iput-object v2, v0, Lio/github/ybshayu/ns/ui/home/NavCard;->camRow:Landroid/widget/TextView;

    .line 172
    invoke-virtual {v2, v14}, Landroid/widget/TextView;->setVisibility(I)V

    .line 173
    iget-object v2, v0, Lio/github/ybshayu/ns/ui/home/NavCard;->camRow:Landroid/widget/TextView;

    invoke-virtual {v2, v6}, Landroid/widget/TextView;->setGravity(I)V

    .line 174
    iget-object v2, v0, Lio/github/ybshayu/ns/ui/home/NavCard;->camRow:Landroid/widget/TextView;

    const/high16 v5, 0x41200000    # 10.0f

    const v6, 0x14ff3c3c

    const v7, 0x73ff5a5a

    invoke-static {v5, v6, v7}, Lio/github/ybshayu/ns/ui/Ui;->glass(FII)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v5

    invoke-virtual {v2, v5}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 175
    iget-object v2, v0, Lio/github/ybshayu/ns/ui/home/NavCard;->camRow:Landroid/widget/TextView;

    const/4 v5, 0x3

    const/16 v6, 0xc

    invoke-virtual {v2, v6, v5, v6, v5}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 176
    iget-object v2, v0, Lio/github/ybshayu/ns/ui/home/NavCard;->camRow:Landroid/widget/TextView;

    invoke-virtual {v2, v12}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 177
    iget-object v2, v0, Lio/github/ybshayu/ns/ui/home/NavCard;->camRow:Landroid/widget/TextView;

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setIncludeFontPadding(Z)V

    .line 178
    iget-object v2, v0, Lio/github/ybshayu/ns/ui/home/NavCard;->camRow:Landroid/widget/TextView;

    sget-object v5, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v2, v5}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 179
    iget-object v2, v0, Lio/github/ybshayu/ns/ui/home/NavCard;->bottomRow:Landroid/widget/LinearLayout;

    iget-object v5, v0, Lio/github/ybshayu/ns/ui/home/NavCard;->camRow:Landroid/widget/TextView;

    const/4 v6, -0x2

    const/4 v7, -0x2

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/16 v11, 0xc

    const/4 v12, 0x0

    invoke-static/range {v6 .. v12}, Lio/github/ybshayu/ns/ui/Ui;->lpm(IIFIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v6

    invoke-virtual {v2, v5, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 180
    invoke-static/range {p1 .. p1}, Lio/github/ybshayu/ns/ui/Ui;->row(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v1

    iput-object v1, v0, Lio/github/ybshayu/ns/ui/home/NavCard;->tmcBar:Landroid/widget/LinearLayout;

    .line 181
    invoke-virtual {v1, v14}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 182
    iget-object v1, v0, Lio/github/ybshayu/ns/ui/home/NavCard;->tmcBar:Landroid/widget/LinearLayout;

    const/high16 v2, 0x40800000    # 4.0f

    const v5, 0x14ffffff

    invoke-static {v2, v5, v3}, Lio/github/ybshayu/ns/ui/Ui;->glass(FII)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 183
    iget-object v1, v0, Lio/github/ybshayu/ns/ui/home/NavCard;->bottomRow:Landroid/widget/LinearLayout;

    iget-object v2, v0, Lio/github/ybshayu/ns/ui/home/NavCard;->tmcBar:Landroid/widget/LinearLayout;

    invoke-static {v3, v14, v15}, Lio/github/ybshayu/ns/ui/Ui;->lp(IIF)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 184
    iget-object v1, v0, Lio/github/ybshayu/ns/ui/home/NavCard;->bottomRow:Landroid/widget/LinearLayout;

    const/4 v5, -0x1

    const/16 v6, 0x1c

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x4

    const/4 v11, 0x0

    invoke-static/range {v5 .. v11}, Lio/github/ybshayu/ns/ui/Ui;->lpm(IIFIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v2

    invoke-virtual {v4, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 186
    new-instance v1, Lio/github/ybshayu/ns/ui/home/NavCard$1;

    invoke-direct {v1, v0}, Lio/github/ybshayu/ns/ui/home/NavCard$1;-><init>(Lio/github/ybshayu/ns/ui/home/NavCard;)V

    invoke-virtual {v0, v1}, Lio/github/ybshayu/ns/ui/home/NavCard;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 192
    return-void
.end method

.method static synthetic access$000(Lio/github/ybshayu/ns/ui/home/NavCard;)Lio/github/ybshayu/ns/ui/home/NavCard$Listener;
    .locals 0

    .line 38
    iget-object p0, p0, Lio/github/ybshayu/ns/ui/home/NavCard;->listener:Lio/github/ybshayu/ns/ui/home/NavCard$Listener;

    return-object p0
.end method

.method public static fmtDist(I)Ljava/lang/String;
    .locals 4

    .line 457
    if-gez p0, :cond_0

    const-string p0, "\u2014"

    return-object p0

    .line 458
    :cond_0
    const/16 v0, 0x3e8

    if-lt p0, v0, :cond_1

    .line 459
    sget-object v0, Ljava/util/Locale;->US:Ljava/util/Locale;

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    int-to-float p0, p0

    const/high16 v3, 0x447a0000    # 1000.0f

    div-float/2addr p0, v3

    invoke-static {p0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p0

    aput-object p0, v1, v2

    const-string p0, "%.1f \u516c\u91cc"

    invoke-static {v0, p0, v1}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 461
    :cond_1
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p0, " \u7c73"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static roadLine(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    .line 300
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 301
    if-eqz p0, :cond_0

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    if-lez v1, :cond_0

    const-string v1, "\u5f53\u524d "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 302
    :cond_0
    if-eqz p1, :cond_2

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p0

    if-lez p0, :cond_2

    .line 303
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result p0

    if-lez p0, :cond_1

    const-string p0, " \u00b7 "

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 304
    :cond_1
    const-string p0, "\u968f\u540e "

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 306
    :cond_2
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static routeRemainText(Lio/github/ybshayu/ns/data/DataHub$Guide;)Ljava/lang/String;
    .locals 2

    .line 466
    if-eqz p0, :cond_2

    iget v0, p0, Lio/github/ybshayu/ns/data/DataHub$Guide;->routeRemainDis:I

    if-gtz v0, :cond_0

    goto :goto_0

    .line 467
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "\u5269\u4f59 "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v1, p0, Lio/github/ybshayu/ns/data/DataHub$Guide;->routeRemainDis:I

    invoke-static {v1}, Lio/github/ybshayu/ns/ui/home/NavCard;->fmtDist(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 468
    iget v1, p0, Lio/github/ybshayu/ns/data/DataHub$Guide;->routeRemainTime:I

    if-lez v1, :cond_1

    .line 469
    const-string v1, " \u00b7 \u9884\u8ba1 "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v1, 0x1

    iget p0, p0, Lio/github/ybshayu/ns/data/DataHub$Guide;->routeRemainTime:I

    div-int/lit8 p0, p0, 0x3c

    invoke-static {v1, p0}, Ljava/lang/Math;->max(II)I

    move-result p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p0, " \u5206\u949f"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 471
    :cond_1
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 466
    :cond_2
    :goto_0
    const-string p0, ""

    return-object p0
.end method

.method private setTextSize(FF)V
    .locals 2

    .line 200
    iget-object v0, p0, Lio/github/ybshayu/ns/ui/home/NavCard;->act:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->getTextSize()F

    move-result v0

    const/4 v1, 0x0

    cmpl-float v0, v0, p1

    if-eqz v0, :cond_0

    .line 201
    iget-object v0, p0, Lio/github/ybshayu/ns/ui/home/NavCard;->act:Landroid/widget/TextView;

    invoke-virtual {v0, v1, p1}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 203
    :cond_0
    iget-object p1, p0, Lio/github/ybshayu/ns/ui/home/NavCard;->dist:Landroid/widget/TextView;

    invoke-virtual {p1}, Landroid/widget/TextView;->getTextSize()F

    move-result p1

    cmpl-float p1, p1, p2

    if-eqz p1, :cond_1

    .line 204
    iget-object p1, p0, Lio/github/ybshayu/ns/ui/home/NavCard;->dist:Landroid/widget/TextView;

    invoke-virtual {p1, v1, p2}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 206
    :cond_1
    return-void
.end method

.method private updateBottomRow()V
    .locals 2

    .line 450
    iget-object v0, p0, Lio/github/ybshayu/ns/ui/home/NavCard;->camRow:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->getVisibility()I

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lio/github/ybshayu/ns/ui/home/NavCard;->tmcBar:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getVisibility()I

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 v0, 0x1

    .line 451
    :goto_1
    if-eqz v0, :cond_2

    goto :goto_2

    :cond_2
    const/16 v1, 0x8

    .line 452
    :goto_2
    iget-object v0, p0, Lio/github/ybshayu/ns/ui/home/NavCard;->bottomRow:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getVisibility()I

    move-result v0

    if-eq v0, v1, :cond_3

    iget-object v0, p0, Lio/github/ybshayu/ns/ui/home/NavCard;->bottomRow:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 453
    :cond_3
    return-void
.end method

.method private updateCamera(Lio/github/ybshayu/ns/data/DataHub;)V
    .locals 2

    .line 433
    iget-object v0, p1, Lio/github/ybshayu/ns/data/DataHub;->guide:Lio/github/ybshayu/ns/data/DataHub$Guide;

    .line 435
    invoke-virtual {p1}, Lio/github/ybshayu/ns/data/DataHub;->cameraVisible()Z

    move-result p1

    if-nez p1, :cond_0

    .line 436
    iget-object p1, p0, Lio/github/ybshayu/ns/ui/home/NavCard;->camRow:Landroid/widget/TextView;

    const/16 v0, 0x8

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setVisibility(I)V

    .line 437
    invoke-direct {p0}, Lio/github/ybshayu/ns/ui/home/NavCard;->updateBottomRow()V

    .line 438
    return-void

    .line 440
    :cond_0
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v1, "\u7535\u5b50\u773c "

    invoke-direct {p1, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 441
    iget v1, v0, Lio/github/ybshayu/ns/data/DataHub$Guide;->cameraDist:I

    invoke-static {v1}, Lio/github/ybshayu/ns/ui/home/NavCard;->fmtDist(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 442
    iget v1, v0, Lio/github/ybshayu/ns/data/DataHub$Guide;->cameraSpeed:I

    if-lez v1, :cond_1

    const-string v1, " \u00b7 \u9650\u901f "

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v0, v0, Lio/github/ybshayu/ns/data/DataHub$Guide;->cameraSpeed:I

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 443
    :cond_1
    iget-object v0, p0, Lio/github/ybshayu/ns/ui/home/NavCard;->camRow:Landroid/widget/TextView;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Lio/github/ybshayu/ns/ui/Ui;->setText(Landroid/widget/TextView;Ljava/lang/CharSequence;)V

    .line 444
    iget-object p1, p0, Lio/github/ybshayu/ns/ui/home/NavCard;->camRow:Landroid/widget/TextView;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setVisibility(I)V

    .line 445
    invoke-direct {p0}, Lio/github/ybshayu/ns/ui/home/NavCard;->updateBottomRow()V

    .line 446
    return-void
.end method

.method private updateLanes(Lio/github/ybshayu/ns/data/DataHub;)V
    .locals 12

    .line 312
    iget-object v0, p1, Lio/github/ybshayu/ns/data/DataHub;->lanes:[Lio/github/ybshayu/ns/data/DataHub$Lane;

    .line 316
    invoke-virtual {p1}, Lio/github/ybshayu/ns/data/DataHub;->laneVisible()Z

    move-result p1

    .line 317
    const/16 v1, 0x8

    const/4 v2, 0x0

    if-eqz p1, :cond_0

    array-length p1, v0

    invoke-static {p1, v1}, Ljava/lang/Math;->min(II)I

    move-result p1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    .line 318
    :goto_0
    if-nez p1, :cond_1

    .line 319
    iget-object p1, p0, Lio/github/ybshayu/ns/ui/home/NavCard;->lanesRow:Landroid/widget/LinearLayout;

    invoke-virtual {p1, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 320
    iget-object p1, p0, Lio/github/ybshayu/ns/ui/home/NavCard;->laneRowWrap:Landroid/widget/LinearLayout;

    invoke-virtual {p1, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 321
    const/4 p1, -0x1

    iput p1, p0, Lio/github/ybshayu/ns/ui/home/NavCard;->lastLaneCount:I

    .line 322
    return-void

    .line 325
    :cond_1
    iget v1, p0, Lio/github/ybshayu/ns/ui/home/NavCard;->lastLaneCount:I

    const/4 v3, 0x1

    if-eq p1, v1, :cond_2

    const/4 v1, 0x1

    goto :goto_1

    :cond_2
    const/4 v1, 0x0

    .line 326
    :goto_1
    if-nez v1, :cond_5

    .line 327
    const/4 v4, 0x0

    :goto_2
    if-ge v4, p1, :cond_5

    .line 328
    aget-object v5, v0, v4

    iget v5, v5, Lio/github/ybshayu/ns/data/DataHub$Lane;->backIcon:I

    iget-object v6, p0, Lio/github/ybshayu/ns/ui/home/NavCard;->lastLaneIcons:[I

    aget v6, v6, v4

    if-ne v5, v6, :cond_4

    aget-object v5, v0, v4

    iget-boolean v5, v5, Lio/github/ybshayu/ns/data/DataHub$Lane;->advised:Z

    iget-object v6, p0, Lio/github/ybshayu/ns/ui/home/NavCard;->lastLaneAdv:[Z

    aget-boolean v6, v6, v4

    if-eq v5, v6, :cond_3

    goto :goto_3

    .line 327
    :cond_3
    add-int/lit8 v4, v4, 0x1

    goto :goto_2

    .line 330
    :cond_4
    :goto_3
    nop

    .line 331
    goto :goto_4

    .line 335
    :cond_5
    move v3, v1

    :goto_4
    if-eqz v3, :cond_f

    .line 336
    iput p1, p0, Lio/github/ybshayu/ns/ui/home/NavCard;->lastLaneCount:I

    .line 337
    new-array v1, p1, [I

    iput-object v1, p0, Lio/github/ybshayu/ns/ui/home/NavCard;->lastLaneIcons:[I

    .line 338
    new-array v1, p1, [Z

    iput-object v1, p0, Lio/github/ybshayu/ns/ui/home/NavCard;->lastLaneAdv:[Z

    .line 339
    iget-object v1, p0, Lio/github/ybshayu/ns/ui/home/NavCard;->lanesRow:Landroid/widget/LinearLayout;

    invoke-virtual {v1}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 340
    const/4 v1, 0x0

    :goto_5
    if-ge v1, p1, :cond_a

    .line 341
    aget-object v3, v0, v1

    .line 342
    iget-object v4, p0, Lio/github/ybshayu/ns/ui/home/NavCard;->lastLaneIcons:[I

    iget v5, v3, Lio/github/ybshayu/ns/data/DataHub$Lane;->backIcon:I

    aput v5, v4, v1

    .line 343
    iget-object v4, p0, Lio/github/ybshayu/ns/ui/home/NavCard;->lastLaneAdv:[Z

    iget-boolean v5, v3, Lio/github/ybshayu/ns/data/DataHub$Lane;->advised:Z

    aput-boolean v5, v4, v1

    .line 344
    invoke-virtual {p0}, Lio/github/ybshayu/ns/ui/home/NavCard;->getContext()Landroid/content/Context;

    move-result-object v4

    invoke-static {v4}, Lio/github/ybshayu/ns/ui/Ui;->frame(Landroid/content/Context;)Landroid/widget/FrameLayout;

    move-result-object v4

    .line 345
    const/high16 v5, 0x41000000    # 8.0f

    .line 346
    iget-boolean v6, v3, Lio/github/ybshayu/ns/data/DataHub$Lane;->advised:Z

    if-eqz v6, :cond_6

    const v6, 0x2e4da3ff

    goto :goto_6

    :cond_6
    const v6, 0xfffffff

    .line 347
    :goto_6
    iget-boolean v7, v3, Lio/github/ybshayu/ns/data/DataHub$Lane;->advised:Z

    if-eqz v7, :cond_7

    const v7, -0xb25c01

    goto :goto_7

    :cond_7
    const v7, 0x24ffffff

    .line 345
    :goto_7
    invoke-static {v5, v6, v7}, Lio/github/ybshayu/ns/ui/Ui;->glass(FII)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v5

    invoke-virtual {v4, v5}, Landroid/widget/FrameLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 348
    new-instance v5, Landroid/widget/ImageView;

    invoke-virtual {p0}, Lio/github/ybshayu/ns/ui/home/NavCard;->getContext()Landroid/content/Context;

    move-result-object v6

    invoke-direct {v5, v6}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 349
    iget v6, v3, Lio/github/ybshayu/ns/data/DataHub$Lane;->backIcon:I

    invoke-static {v6}, Lio/github/ybshayu/ns/ui/IconAssets;->lane(I)I

    move-result v6

    invoke-virtual {v5, v6}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 354
    iget-boolean v3, v3, Lio/github/ybshayu/ns/data/DataHub$Lane;->advised:Z

    .line 355
    if-eqz v3, :cond_8

    invoke-static {}, Lio/github/ybshayu/ns/ui/Palette;->laneAdvColor()I

    move-result v3

    goto :goto_8

    :cond_8
    invoke-static {}, Lio/github/ybshayu/ns/ui/Palette;->laneColor()I

    move-result v3

    :goto_8
    sget-object v6, Landroid/graphics/PorterDuff$Mode;->SRC_IN:Landroid/graphics/PorterDuff$Mode;

    invoke-virtual {v5, v3, v6}, Landroid/widget/ImageView;->setColorFilter(ILandroid/graphics/PorterDuff$Mode;)V

    .line 357
    const/16 v3, 0x1e

    const/16 v6, 0x22

    const/16 v7, 0x11

    invoke-static {v3, v6, v7}, Lio/github/ybshayu/ns/ui/Ui;->flGravity(III)Landroid/widget/FrameLayout$LayoutParams;

    move-result-object v3

    invoke-virtual {v4, v5, v3}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 358
    iget-object v3, p0, Lio/github/ybshayu/ns/ui/home/NavCard;->lanesRow:Landroid/widget/LinearLayout;

    const/16 v5, 0x2a

    const/16 v6, 0x28

    const/4 v7, 0x0

    if-nez v1, :cond_9

    const/4 v8, 0x0

    goto :goto_9

    :cond_9
    const/4 v8, 0x6

    :goto_9
    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    invoke-static/range {v5 .. v11}, Lio/github/ybshayu/ns/ui/Ui;->lpm(IIFIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v5

    invoke-virtual {v3, v4, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 340
    add-int/lit8 v1, v1, 0x1

    goto/16 :goto_5

    .line 363
    :cond_a
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 364
    const/4 v3, 0x0

    :goto_a
    if-ge v3, p1, :cond_d

    .line 365
    aget-object v4, v0, v3

    iget-boolean v4, v4, Lio/github/ybshayu/ns/data/DataHub$Lane;->advised:Z

    if-eqz v4, :cond_c

    .line 366
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->length()I

    move-result v4

    if-lez v4, :cond_b

    const-string v4, "\u3001"

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 367
    :cond_b
    add-int/lit8 v4, v3, 0x1

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 364
    :cond_c
    add-int/lit8 v3, v3, 0x1

    goto :goto_a

    .line 370
    :cond_d
    iget-object p1, p0, Lio/github/ybshayu/ns/ui/home/NavCard;->laneTip:Landroid/widget/TextView;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->length()I

    move-result v0

    if-lez v0, :cond_e

    .line 371
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\u8bf7\u8d70\u7b2c "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, " \u8f66\u9053"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_b

    :cond_e
    const-string v0, "\u6309\u9ad8\u5fb7\u8def\u7ebf\u65b9\u5411\u884c\u9a76"

    .line 370
    :goto_b
    invoke-static {p1, v0}, Lio/github/ybshayu/ns/ui/Ui;->setText(Landroid/widget/TextView;Ljava/lang/CharSequence;)V

    .line 373
    :cond_f
    iget-object p1, p0, Lio/github/ybshayu/ns/ui/home/NavCard;->lanesRow:Landroid/widget/LinearLayout;

    invoke-virtual {p1, v2}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 374
    iget-object p1, p0, Lio/github/ybshayu/ns/ui/home/NavCard;->laneRowWrap:Landroid/widget/LinearLayout;

    invoke-virtual {p1, v2}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 375
    return-void
.end method

.method private updateTmc(Lio/github/ybshayu/ns/data/DataHub;Z)V
    .locals 7

    .line 399
    iget-object p1, p1, Lio/github/ybshayu/ns/data/DataHub;->tmc:Lio/github/ybshayu/ns/data/DataHub$Tmc;

    .line 400
    const/16 v0, 0x8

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

    .line 406
    :cond_0
    const/16 p2, 0x11

    .line 407
    iget-object v1, p1, Lio/github/ybshayu/ns/data/DataHub$Tmc;->segs:[Lio/github/ybshayu/ns/data/DataHub$TmcSeg;

    array-length v2, v1

    const/4 v3, 0x0

    const/4 v4, 0x0

    :goto_0
    if-ge v4, v2, :cond_1

    aget-object v5, v1, v4

    .line 408
    mul-int/lit8 p2, p2, 0x1f

    iget v6, v5, Lio/github/ybshayu/ns/data/DataHub$TmcSeg;->status:I

    mul-int/lit8 v6, v6, 0x7

    add-int/2addr p2, v6

    iget v6, v5, Lio/github/ybshayu/ns/data/DataHub$TmcSeg;->percent:I

    mul-int/lit8 v6, v6, 0xd

    add-int/2addr p2, v6

    iget v5, v5, Lio/github/ybshayu/ns/data/DataHub$TmcSeg;->number:I

    add-int/2addr p2, v5

    .line 407
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 410
    :cond_1
    iget v1, p0, Lio/github/ybshayu/ns/ui/home/NavCard;->lastTmcHash:I

    if-ne p2, v1, :cond_2

    .line 411
    iget-object p1, p0, Lio/github/ybshayu/ns/ui/home/NavCard;->tmcBar:Landroid/widget/LinearLayout;

    invoke-virtual {p1, v3}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 412
    invoke-direct {p0}, Lio/github/ybshayu/ns/ui/home/NavCard;->updateBottomRow()V

    .line 413
    return-void

    .line 415
    :cond_2
    iput p2, p0, Lio/github/ybshayu/ns/ui/home/NavCard;->lastTmcHash:I

    .line 416
    iget-object p2, p0, Lio/github/ybshayu/ns/ui/home/NavCard;->tmcBar:Landroid/widget/LinearLayout;

    invoke-virtual {p2}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 417
    iget-object p2, p0, Lio/github/ybshayu/ns/ui/home/NavCard;->tmcBar:Landroid/widget/LinearLayout;

    invoke-virtual {p2, v3}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 418
    const/4 p2, 0x0

    :goto_1
    iget-object v1, p1, Lio/github/ybshayu/ns/data/DataHub$Tmc;->segs:[Lio/github/ybshayu/ns/data/DataHub$TmcSeg;

    array-length v1, v1

    if-ge p2, v1, :cond_7

    .line 419
    iget-object v1, p1, Lio/github/ybshayu/ns/data/DataHub$Tmc;->segs:[Lio/github/ybshayu/ns/data/DataHub$TmcSeg;

    aget-object v1, v1, p2

    .line 420
    new-instance v2, Landroid/view/View;

    invoke-virtual {p0}, Lio/github/ybshayu/ns/ui/home/NavCard;->getContext()Landroid/content/Context;

    move-result-object v4

    invoke-direct {v2, v4}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 422
    iget v4, v1, Lio/github/ybshayu/ns/data/DataHub$TmcSeg;->status:I

    const/4 v5, 0x1

    if-ne v4, v5, :cond_3

    const v4, -0xcb3885

    goto :goto_2

    :cond_3
    iget v4, v1, Lio/github/ybshayu/ns/data/DataHub$TmcSeg;->status:I

    const/4 v5, 0x2

    if-ne v4, v5, :cond_4

    const/16 v4, -0x4ec3

    goto :goto_2

    .line 423
    :cond_4
    iget v4, v1, Lio/github/ybshayu/ns/data/DataHub$TmcSeg;->status:I

    const/4 v5, 0x3

    if-ne v4, v5, :cond_5

    const v4, -0xa2a3

    goto :goto_2

    :cond_5
    iget v4, v1, Lio/github/ybshayu/ns/data/DataHub$TmcSeg;->status:I

    const/4 v5, 0x4

    if-ne v4, v5, :cond_6

    const v4, -0x74e5e6

    goto :goto_2

    :cond_6
    const v4, -0x655b4e

    .line 424
    :goto_2
    invoke-virtual {v2, v4}, Landroid/view/View;->setBackgroundColor(I)V

    .line 425
    iget-object v4, p0, Lio/github/ybshayu/ns/ui/home/NavCard;->tmcBar:Landroid/widget/LinearLayout;

    const/high16 v5, 0x3f800000    # 1.0f

    iget v1, v1, Lio/github/ybshayu/ns/data/DataHub$TmcSeg;->percent:I

    int-to-float v1, v1

    invoke-static {v5, v1}, Ljava/lang/Math;->max(FF)F

    move-result v1

    invoke-static {v3, v0, v1}, Lio/github/ybshayu/ns/ui/Ui;->lp(IIF)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v1

    invoke-virtual {v4, v2, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 418
    add-int/lit8 p2, p2, 0x1

    goto :goto_1

    .line 427
    :cond_7
    invoke-direct {p0}, Lio/github/ybshayu/ns/ui/home/NavCard;->updateBottomRow()V

    .line 428
    return-void

    .line 401
    :cond_8
    :goto_3
    iget-object p1, p0, Lio/github/ybshayu/ns/ui/home/NavCard;->tmcBar:Landroid/widget/LinearLayout;

    invoke-virtual {p1}, Landroid/widget/LinearLayout;->getVisibility()I

    move-result p1

    if-eq p1, v0, :cond_9

    iget-object p1, p0, Lio/github/ybshayu/ns/ui/home/NavCard;->tmcBar:Landroid/widget/LinearLayout;

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 402
    :cond_9
    const/high16 p1, -0x80000000

    iput p1, p0, Lio/github/ybshayu/ns/ui/home/NavCard;->lastTmcHash:I

    .line 403
    invoke-direct {p0}, Lio/github/ybshayu/ns/ui/home/NavCard;->updateBottomRow()V

    .line 404
    return-void
.end method

.method private updateTrafficLight(Lio/github/ybshayu/ns/data/DataHub;)V
    .locals 4

    .line 380
    iget-object v0, p1, Lio/github/ybshayu/ns/data/DataHub;->tl:Lio/github/ybshayu/ns/data/DataHub$TrafficLight;

    .line 382
    invoke-virtual {p1}, Lio/github/ybshayu/ns/data/DataHub;->tlVisible()Z

    move-result p1

    if-nez p1, :cond_0

    .line 383
    iget-object p1, p0, Lio/github/ybshayu/ns/ui/home/NavCard;->tlGroup:Landroid/widget/LinearLayout;

    const/16 v0, 0x8

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 384
    return-void

    .line 386
    :cond_0
    iget p1, v0, Lio/github/ybshayu/ns/data/DataHub$TrafficLight;->status:I

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-ne p1, v1, :cond_1

    goto :goto_0

    :cond_1
    const/4 v1, 0x0

    .line 387
    :goto_0
    iget-object p1, p0, Lio/github/ybshayu/ns/ui/home/NavCard;->tlGroup:Landroid/widget/LinearLayout;

    invoke-virtual {p1, v2}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 388
    iget-object p1, p0, Lio/github/ybshayu/ns/ui/home/NavCard;->tlSec:Landroid/widget/TextView;

    invoke-virtual {v0}, Lio/github/ybshayu/ns/data/DataHub$TrafficLight;->leftNow()I

    move-result v3

    invoke-static {v2, v3}, Ljava/lang/Math;->max(II)I

    move-result v3

    invoke-static {v3}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v3

    invoke-static {p1, v3}, Lio/github/ybshayu/ns/ui/Ui;->setText(Landroid/widget/TextView;Ljava/lang/CharSequence;)V

    .line 389
    iget-object p1, p0, Lio/github/ybshayu/ns/ui/home/NavCard;->tlTxt:Landroid/widget/TextView;

    if-eqz v1, :cond_2

    const-string v3, "\u79d2 \u00b7 \u7ea2\u706f"

    goto :goto_1

    :cond_2
    const-string v3, "\u79d2 \u00b7 \u7eff\u706f"

    :goto_1
    invoke-static {p1, v3}, Lio/github/ybshayu/ns/ui/Ui;->setText(Landroid/widget/TextView;Ljava/lang/CharSequence;)V

    .line 390
    iget p1, p0, Lio/github/ybshayu/ns/ui/home/NavCard;->lastTlStatus:I

    iget v3, v0, Lio/github/ybshayu/ns/data/DataHub$TrafficLight;->status:I

    if-eq p1, v3, :cond_4

    .line 391
    iget p1, v0, Lio/github/ybshayu/ns/data/DataHub$TrafficLight;->status:I

    iput p1, p0, Lio/github/ybshayu/ns/ui/home/NavCard;->lastTlStatus:I

    .line 392
    iget-object p1, p0, Lio/github/ybshayu/ns/ui/home/NavCard;->tlLamp:Landroid/view/View;

    if-eqz v1, :cond_3

    const v0, -0xa2a3

    goto :goto_2

    :cond_3
    const v0, -0xb52180

    :goto_2
    invoke-static {v0, v2}, Lio/github/ybshayu/ns/ui/Ui;->oval(II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 394
    :cond_4
    return-void
.end method


# virtual methods
.method public setListener(Lio/github/ybshayu/ns/ui/home/NavCard$Listener;)V
    .locals 0

    .line 195
    iput-object p1, p0, Lio/github/ybshayu/ns/ui/home/NavCard;->listener:Lio/github/ybshayu/ns/ui/home/NavCard$Listener;

    .line 196
    return-void
.end method

.method public update(Lio/github/ybshayu/ns/data/DataHub;)V
    .locals 13

    .line 210
    iget-object v0, p1, Lio/github/ybshayu/ns/data/DataHub;->guide:Lio/github/ybshayu/ns/data/DataHub$Guide;

    .line 213
    invoke-virtual {p1}, Lio/github/ybshayu/ns/data/DataHub;->navigating()Z

    move-result v1

    .line 214
    invoke-virtual {p1}, Lio/github/ybshayu/ns/data/DataHub;->cruising()Z

    move-result v2

    .line 216
    iget-object v3, p1, Lio/github/ybshayu/ns/data/DataHub;->car:Lio/github/ybshayu/ns/data/DataHub$Car;

    iget v3, v3, Lio/github/ybshayu/ns/data/DataHub$Car;->speed:I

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

    .line 218
    :goto_0
    const/high16 v4, 0x41a00000    # 20.0f

    const/high16 v5, 0x42100000    # 36.0f

    const-string v6, ""

    const v7, 0x3fd9999a    # 1.7f

    const/4 v8, 0x0

    const v9, -0xb25c01

    const/high16 v10, 0x41c00000    # 24.0f

    const/16 v11, 0x8

    if-eqz v1, :cond_c

    .line 219
    invoke-direct {p0, v5, v4}, Lio/github/ybshayu/ns/ui/home/NavCard;->setTextSize(FF)V

    .line 220
    iget-object v2, p0, Lio/github/ybshayu/ns/ui/home/NavCard;->arrowBox:Landroid/widget/FrameLayout;

    invoke-virtual {v2, v8}, Landroid/widget/FrameLayout;->setVisibility(I)V

    .line 221
    iget v2, v0, Lio/github/ybshayu/ns/data/DataHub$Guide;->newIcon:I

    if-ltz v2, :cond_2

    iget v2, v0, Lio/github/ybshayu/ns/data/DataHub$Guide;->newIcon:I

    goto :goto_1

    :cond_2
    iget v2, v0, Lio/github/ybshayu/ns/data/DataHub$Guide;->icon:I

    .line 222
    :goto_1
    invoke-static {v2}, Lio/github/ybshayu/ns/ui/IconPaths;->turn(I)Ljava/lang/String;

    move-result-object v3

    .line 223
    iget-object v4, p0, Lio/github/ybshayu/ns/ui/home/NavCard;->lastArrowPath:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_3

    .line 224
    iput-object v3, p0, Lio/github/ybshayu/ns/ui/home/NavCard;->lastArrowPath:Ljava/lang/String;

    .line 225
    iget-object v4, p0, Lio/github/ybshayu/ns/ui/home/NavCard;->arrow:Lio/github/ybshayu/ns/ui/IconView;

    invoke-virtual {v4, v3, v10, v10, v7}, Lio/github/ybshayu/ns/ui/IconView;->setPath(Ljava/lang/String;FFF)V

    .line 227
    :cond_3
    iget v3, p0, Lio/github/ybshayu/ns/ui/home/NavCard;->lastArrowColor:I

    if-eq v3, v9, :cond_4

    .line 228
    iput v9, p0, Lio/github/ybshayu/ns/ui/home/NavCard;->lastArrowColor:I

    .line 229
    iget-object v3, p0, Lio/github/ybshayu/ns/ui/home/NavCard;->arrow:Lio/github/ybshayu/ns/ui/IconView;

    invoke-virtual {v3, v9}, Lio/github/ybshayu/ns/ui/IconView;->setColor(I)V

    .line 231
    :cond_4
    iget v3, v0, Lio/github/ybshayu/ns/data/DataHub$Guide;->roundaboutNum:I

    invoke-static {v2, v3}, Lio/github/ybshayu/ns/ui/IconPaths;->roundaboutText(II)Ljava/lang/String;

    move-result-object v3

    .line 232
    iget-object v4, p0, Lio/github/ybshayu/ns/ui/home/NavCard;->act:Landroid/widget/TextView;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {v2}, Lio/github/ybshayu/ns/ui/IconPaths;->turnText(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v2

    const-string v7, " \u00b7 "

    if-lez v2, :cond_5

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    goto :goto_2

    :cond_5
    move-object v2, v6

    :goto_2
    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v4, v2}, Lio/github/ybshayu/ns/ui/Ui;->setText(Landroid/widget/TextView;Ljava/lang/CharSequence;)V

    .line 234
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    .line 235
    iget v3, v0, Lio/github/ybshayu/ns/data/DataHub$Guide;->segRemainDis:I

    invoke-static {v3}, Lio/github/ybshayu/ns/ui/home/NavCard;->fmtDist(I)Ljava/lang/String;

    move-result-object v3

    .line 236
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 237
    iget-object v4, v0, Lio/github/ybshayu/ns/data/DataHub$Guide;->nextRoad:Ljava/lang/String;

    if-eqz v4, :cond_7

    iget-object v4, v0, Lio/github/ybshayu/ns/data/DataHub$Guide;->nextRoad:Ljava/lang/String;

    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v4

    if-lez v4, :cond_7

    .line 238
    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v3

    if-lez v3, :cond_6

    const-string v3, " \u00b7 \u8fdb\u5165 "

    goto :goto_3

    :cond_6
    const-string v3, "\u8fdb\u5165 "

    :goto_3
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, v0, Lio/github/ybshayu/ns/data/DataHub$Guide;->nextRoad:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 240
    :cond_7
    iget-object v3, p0, Lio/github/ybshayu/ns/ui/home/NavCard;->dist:Landroid/widget/TextView;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v3, v2}, Lio/github/ybshayu/ns/ui/Ui;->setText(Landroid/widget/TextView;Ljava/lang/CharSequence;)V

    .line 243
    invoke-static {v0}, Lio/github/ybshayu/ns/ui/home/NavCard;->routeRemainText(Lio/github/ybshayu/ns/data/DataHub$Guide;)Ljava/lang/String;

    move-result-object v2

    .line 244
    iget v3, v0, Lio/github/ybshayu/ns/data/DataHub$Guide;->routeAllDis:I

    if-lez v3, :cond_9

    .line 245
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v2

    if-lez v2, :cond_8

    move-object v6, v7

    :cond_8
    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "\u5168\u7a0b "

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, v0, Lio/github/ybshayu/ns/data/DataHub$Guide;->routeAllDis:I

    invoke-static {v2}, Lio/github/ybshayu/ns/ui/home/NavCard;->fmtDist(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 247
    :cond_9
    iget-object v3, p0, Lio/github/ybshayu/ns/ui/home/NavCard;->remain:Landroid/widget/TextView;

    invoke-static {v3, v2}, Lio/github/ybshayu/ns/ui/Ui;->setText(Landroid/widget/TextView;Ljava/lang/CharSequence;)V

    .line 248
    iget-object v3, p0, Lio/github/ybshayu/ns/ui/home/NavCard;->remain:Landroid/widget/TextView;

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v2

    if-lez v2, :cond_a

    const/4 v2, 0x0

    goto :goto_4

    :cond_a
    const/16 v2, 0x8

    :goto_4
    invoke-virtual {v3, v2}, Landroid/widget/TextView;->setVisibility(I)V

    .line 250
    iget-object v2, v0, Lio/github/ybshayu/ns/data/DataHub$Guide;->curRoad:Ljava/lang/String;

    iget-object v0, v0, Lio/github/ybshayu/ns/data/DataHub$Guide;->nextNextRoad:Ljava/lang/String;

    invoke-static {v2, v0}, Lio/github/ybshayu/ns/ui/home/NavCard;->roadLine(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 251
    iget-object v2, p0, Lio/github/ybshayu/ns/ui/home/NavCard;->curNext:Landroid/widget/TextView;

    invoke-static {v2, v0}, Lio/github/ybshayu/ns/ui/Ui;->setText(Landroid/widget/TextView;Ljava/lang/CharSequence;)V

    .line 252
    iget-object v2, p0, Lio/github/ybshayu/ns/ui/home/NavCard;->curNext:Landroid/widget/TextView;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_b

    goto :goto_5

    :cond_b
    const/16 v8, 0x8

    :goto_5
    invoke-virtual {v2, v8}, Landroid/widget/TextView;->setVisibility(I)V

    .line 253
    goto/16 :goto_7

    :cond_c
    const-string v12, "M21 3 10.5 13.5M21 3l-6.8 18-3.7-8.3L2.2 8.8Z"

    if-eqz v2, :cond_12

    .line 256
    invoke-direct {p0, v5, v4}, Lio/github/ybshayu/ns/ui/home/NavCard;->setTextSize(FF)V

    .line 257
    iget-object v2, p0, Lio/github/ybshayu/ns/ui/home/NavCard;->arrowBox:Landroid/widget/FrameLayout;

    invoke-virtual {v2, v8}, Landroid/widget/FrameLayout;->setVisibility(I)V

    .line 258
    iget-object v2, p0, Lio/github/ybshayu/ns/ui/home/NavCard;->lastArrowPath:Ljava/lang/String;

    invoke-virtual {v12, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_d

    .line 259
    iput-object v12, p0, Lio/github/ybshayu/ns/ui/home/NavCard;->lastArrowPath:Ljava/lang/String;

    .line 260
    iget-object v2, p0, Lio/github/ybshayu/ns/ui/home/NavCard;->arrow:Lio/github/ybshayu/ns/ui/IconView;

    invoke-virtual {v2, v12, v10, v10, v7}, Lio/github/ybshayu/ns/ui/IconView;->setPath(Ljava/lang/String;FFF)V

    .line 262
    :cond_d
    iget v2, p0, Lio/github/ybshayu/ns/ui/home/NavCard;->lastArrowColor:I

    if-eq v2, v9, :cond_e

    .line 263
    iput v9, p0, Lio/github/ybshayu/ns/ui/home/NavCard;->lastArrowColor:I

    .line 264
    iget-object v2, p0, Lio/github/ybshayu/ns/ui/home/NavCard;->arrow:Lio/github/ybshayu/ns/ui/IconView;

    invoke-virtual {v2, v9}, Lio/github/ybshayu/ns/ui/IconView;->setColor(I)V

    .line 266
    :cond_e
    iget-object v2, v0, Lio/github/ybshayu/ns/data/DataHub$Guide;->cruiseRoad:Ljava/lang/String;

    if-eqz v2, :cond_f

    iget-object v2, v0, Lio/github/ybshayu/ns/data/DataHub$Guide;->cruiseRoad:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v2

    if-lez v2, :cond_f

    iget-object v6, v0, Lio/github/ybshayu/ns/data/DataHub$Guide;->cruiseRoad:Ljava/lang/String;

    .line 267
    :cond_f
    iget-object v0, p0, Lio/github/ybshayu/ns/ui/home/NavCard;->act:Landroid/widget/TextView;

    invoke-virtual {v6}, Ljava/lang/String;->length()I

    move-result v2

    const-string v4, "\u5de1\u822a\u4e2d"

    if-lez v2, :cond_10

    goto :goto_6

    :cond_10
    move-object v6, v4

    :goto_6
    invoke-static {v0, v6}, Lio/github/ybshayu/ns/ui/Ui;->setText(Landroid/widget/TextView;Ljava/lang/CharSequence;)V

    .line 268
    iget-object v0, p0, Lio/github/ybshayu/ns/ui/home/NavCard;->dist:Landroid/widget/TextView;

    if-ltz v3, :cond_11

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "\u5de1\u822a\u4e2d \u00b7 "

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, " km/h"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    :cond_11
    invoke-static {v0, v4}, Lio/github/ybshayu/ns/ui/Ui;->setText(Landroid/widget/TextView;Ljava/lang/CharSequence;)V

    .line 269
    iget-object v0, p0, Lio/github/ybshayu/ns/ui/home/NavCard;->remain:Landroid/widget/TextView;

    invoke-virtual {v0, v11}, Landroid/widget/TextView;->setVisibility(I)V

    .line 270
    iget-object v0, p0, Lio/github/ybshayu/ns/ui/home/NavCard;->curNext:Landroid/widget/TextView;

    invoke-virtual {v0, v11}, Landroid/widget/TextView;->setVisibility(I)V

    .line 271
    goto :goto_7

    .line 274
    :cond_12
    const/high16 v0, 0x41d00000    # 26.0f

    const/high16 v2, 0x41800000    # 16.0f

    invoke-direct {p0, v0, v2}, Lio/github/ybshayu/ns/ui/home/NavCard;->setTextSize(FF)V

    .line 277
    iget-object v0, p0, Lio/github/ybshayu/ns/ui/home/NavCard;->arrowBox:Landroid/widget/FrameLayout;

    invoke-virtual {v0, v11}, Landroid/widget/FrameLayout;->setVisibility(I)V

    .line 278
    iget-object v0, p0, Lio/github/ybshayu/ns/ui/home/NavCard;->lastArrowPath:Ljava/lang/String;

    invoke-virtual {v12, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_13

    .line 279
    iput-object v12, p0, Lio/github/ybshayu/ns/ui/home/NavCard;->lastArrowPath:Ljava/lang/String;

    .line 280
    iget-object v0, p0, Lio/github/ybshayu/ns/ui/home/NavCard;->arrow:Lio/github/ybshayu/ns/ui/IconView;

    invoke-virtual {v0, v12, v10, v10, v7}, Lio/github/ybshayu/ns/ui/IconView;->setPath(Ljava/lang/String;FFF)V

    .line 282
    :cond_13
    iget v0, p0, Lio/github/ybshayu/ns/ui/home/NavCard;->lastArrowColor:I

    const v2, -0x615748

    if-eq v0, v2, :cond_14

    .line 283
    iput v2, p0, Lio/github/ybshayu/ns/ui/home/NavCard;->lastArrowColor:I

    .line 284
    iget-object v0, p0, Lio/github/ybshayu/ns/ui/home/NavCard;->arrow:Lio/github/ybshayu/ns/ui/IconView;

    invoke-virtual {v0, v2}, Lio/github/ybshayu/ns/ui/IconView;->setColor(I)V

    .line 286
    :cond_14
    iget-object v0, p0, Lio/github/ybshayu/ns/ui/home/NavCard;->act:Landroid/widget/TextView;

    const-string v2, "\u672a\u5728\u5bfc\u822a"

    invoke-static {v0, v2}, Lio/github/ybshayu/ns/ui/Ui;->setText(Landroid/widget/TextView;Ljava/lang/CharSequence;)V

    .line 287
    iget-object v0, p0, Lio/github/ybshayu/ns/ui/home/NavCard;->dist:Landroid/widget/TextView;

    const-string v2, "\u70b9\u51fb\u8fdb\u5165\u5bfc\u822a"

    invoke-static {v0, v2}, Lio/github/ybshayu/ns/ui/Ui;->setText(Landroid/widget/TextView;Ljava/lang/CharSequence;)V

    .line 288
    iget-object v0, p0, Lio/github/ybshayu/ns/ui/home/NavCard;->remain:Landroid/widget/TextView;

    invoke-virtual {v0, v11}, Landroid/widget/TextView;->setVisibility(I)V

    .line 289
    iget-object v0, p0, Lio/github/ybshayu/ns/ui/home/NavCard;->curNext:Landroid/widget/TextView;

    invoke-virtual {v0, v11}, Landroid/widget/TextView;->setVisibility(I)V

    .line 292
    :goto_7
    invoke-direct {p0, p1}, Lio/github/ybshayu/ns/ui/home/NavCard;->updateLanes(Lio/github/ybshayu/ns/data/DataHub;)V

    .line 293
    invoke-direct {p0, p1}, Lio/github/ybshayu/ns/ui/home/NavCard;->updateTrafficLight(Lio/github/ybshayu/ns/data/DataHub;)V

    .line 294
    invoke-direct {p0, p1, v1}, Lio/github/ybshayu/ns/ui/home/NavCard;->updateTmc(Lio/github/ybshayu/ns/data/DataHub;Z)V

    .line 295
    invoke-direct {p0, p1}, Lio/github/ybshayu/ns/ui/home/NavCard;->updateCamera(Lio/github/ybshayu/ns/data/DataHub;)V

    .line 296
    return-void
.end method
