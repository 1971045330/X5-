.class public Lio/github/ybshayu/ns/ui/home/DockBar;
.super Landroid/widget/FrameLayout;
.source "DockBar.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lio/github/ybshayu/ns/ui/home/DockBar$Listener;,
        Lio/github/ybshayu/ns/ui/home/DockBar$AlbumView;
    }
.end annotation


# static fields
.field private static final WRAP:I = -0x2


# instance fields
.field private final artist:Landroid/widget/TextView;

.field private lastX:F

.field private listener:Lio/github/ybshayu/ns/ui/home/DockBar$Listener;

.field private final lyric:Landroid/widget/TextView;

.field private final lyricBox:Landroid/widget/LinearLayout;

.field private final musicGroup:Landroid/view/View;

.field private final musicHint:Landroid/widget/TextView;

.field private final playIcon:Lio/github/ybshayu/ns/ui/IconView;

.field private playing:Z

.field private final progressFill:Landroid/view/View;

.field private final progressTrack:Landroid/widget/FrameLayout;

.field private final song:Landroid/widget/TextView;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 21

    .line 56
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-direct/range {p0 .. p1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 57
    const/high16 v2, 0x41a00000    # 20.0f

    const v3, -0x63f2efe8

    const v4, 0x21ffffff

    invoke-static {v2, v3, v4}, Lio/github/ybshayu/ns/ui/Ui;->glass(FII)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v3

    invoke-virtual {v0, v3}, Lio/github/ybshayu/ns/ui/home/DockBar;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 58
    const/16 v3, 0x10

    const/4 v4, 0x0

    invoke-virtual {v0, v3, v4, v3, v4}, Lio/github/ybshayu/ns/ui/home/DockBar;->setPadding(IIII)V

    .line 60
    invoke-static/range {p1 .. p1}, Lio/github/ybshayu/ns/ui/Ui;->row(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v5

    .line 61
    invoke-virtual {v5, v3}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 62
    new-instance v6, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v7, -0x1

    invoke-direct {v6, v7, v7}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v5, v6}, Lio/github/ybshayu/ns/ui/home/DockBar;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 68
    invoke-static/range {p1 .. p1}, Lio/github/ybshayu/ns/ui/Ui;->row(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v6

    .line 69
    invoke-virtual {v6, v3}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 70
    const/4 v8, 0x5

    const/16 v9, 0xe

    invoke-virtual {v6, v8, v8, v9, v8}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 71
    new-instance v8, Lio/github/ybshayu/ns/ui/home/DockBar$AlbumView;

    invoke-direct {v8, v1}, Lio/github/ybshayu/ns/ui/home/DockBar$AlbumView;-><init>(Landroid/content/Context;)V

    .line 72
    const/16 v9, 0x2e

    invoke-static {v9, v9}, Lio/github/ybshayu/ns/ui/Ui;->lp(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v9

    invoke-virtual {v6, v8, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 73
    invoke-static/range {p1 .. p1}, Lio/github/ybshayu/ns/ui/Ui;->col(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v8

    .line 74
    invoke-virtual {v8, v3}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 75
    const-string v9, "\u672a\u5728\u64ad\u653e"

    const/high16 v10, 0x41600000    # 14.0f

    const v11, -0xd0a07

    const/4 v12, 0x1

    invoke-static {v1, v9, v10, v11, v12}, Lio/github/ybshayu/ns/ui/Ui;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v9

    iput-object v9, v0, Lio/github/ybshayu/ns/ui/home/DockBar;->song:Landroid/widget/TextView;

    .line 76
    invoke-virtual {v9, v12}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 77
    iget-object v9, v0, Lio/github/ybshayu/ns/ui/home/DockBar;->song:Landroid/widget/TextView;

    sget-object v10, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v9, v10}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 78
    iget-object v9, v0, Lio/github/ybshayu/ns/ui/home/DockBar;->song:Landroid/widget/TextView;

    invoke-virtual {v8, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 79
    const-string v9, ""

    const/high16 v10, 0x41300000    # 11.0f

    invoke-static {v1, v9, v10, v11, v4}, Lio/github/ybshayu/ns/ui/Ui;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v10

    iput-object v10, v0, Lio/github/ybshayu/ns/ui/home/DockBar;->artist:Landroid/widget/TextView;

    .line 80
    const v13, 0x3f0ccccd    # 0.55f

    invoke-virtual {v10, v13}, Landroid/widget/TextView;->setAlpha(F)V

    .line 81
    iget-object v10, v0, Lio/github/ybshayu/ns/ui/home/DockBar;->artist:Landroid/widget/TextView;

    invoke-virtual {v10, v12}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 82
    iget-object v10, v0, Lio/github/ybshayu/ns/ui/home/DockBar;->artist:Landroid/widget/TextView;

    sget-object v13, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v10, v13}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 83
    iget-object v10, v0, Lio/github/ybshayu/ns/ui/home/DockBar;->artist:Landroid/widget/TextView;

    const/4 v13, -0x1

    const/4 v14, -0x2

    const/4 v15, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x2

    const/16 v18, 0x0

    const/16 v19, 0x0

    invoke-static/range {v13 .. v19}, Lio/github/ybshayu/ns/ui/Ui;->lpm(IIFIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v13

    invoke-virtual {v8, v10, v13}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 84
    const/16 v14, 0x96

    const/4 v15, -0x2

    const/16 v16, 0x0

    const/16 v17, 0xb

    const/16 v20, 0x0

    invoke-static/range {v14 .. v20}, Lio/github/ybshayu/ns/ui/Ui;->lpm(IIFIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v10

    invoke-virtual {v6, v8, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 85
    const/4 v8, -0x2

    invoke-static {v8, v7}, Lio/github/ybshayu/ns/ui/Ui;->lp(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v10

    invoke-virtual {v5, v6, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 88
    invoke-static/range {p1 .. p1}, Lio/github/ybshayu/ns/ui/Ui;->row(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v6

    iput-object v6, v0, Lio/github/ybshayu/ns/ui/home/DockBar;->lyricBox:Landroid/widget/LinearLayout;

    .line 89
    const/16 v10, 0x11

    invoke-virtual {v6, v10}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 90
    iget-object v6, v0, Lio/github/ybshayu/ns/ui/home/DockBar;->lyricBox:Landroid/widget/LinearLayout;

    invoke-virtual {v6, v3, v4, v3, v4}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 92
    const v6, -0x602f01

    invoke-static {v1, v9, v2, v6, v4}, Lio/github/ybshayu/ns/ui/Ui;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v6

    iput-object v6, v0, Lio/github/ybshayu/ns/ui/home/DockBar;->lyric:Landroid/widget/TextView;

    .line 93
    invoke-virtual {v6, v12}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 94
    iget-object v6, v0, Lio/github/ybshayu/ns/ui/home/DockBar;->lyric:Landroid/widget/TextView;

    sget-object v12, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v6, v12}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 95
    iget-object v6, v0, Lio/github/ybshayu/ns/ui/home/DockBar;->lyricBox:Landroid/widget/LinearLayout;

    iget-object v12, v0, Lio/github/ybshayu/ns/ui/home/DockBar;->lyric:Landroid/widget/TextView;

    invoke-virtual {v6, v12}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 96
    iget-object v6, v0, Lio/github/ybshayu/ns/ui/home/DockBar;->lyricBox:Landroid/widget/LinearLayout;

    const/high16 v12, 0x3f800000    # 1.0f

    invoke-static {v4, v7, v12}, Lio/github/ybshayu/ns/ui/Ui;->lp(IIF)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v12

    invoke-virtual {v5, v6, v12}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 99
    invoke-static/range {p1 .. p1}, Lio/github/ybshayu/ns/ui/Ui;->row(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v6

    iput-object v6, v0, Lio/github/ybshayu/ns/ui/home/DockBar;->musicGroup:Landroid/view/View;

    .line 100
    check-cast v6, Landroid/widget/LinearLayout;

    invoke-virtual {v6, v3}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 102
    const-string v3, "M6 5.5v13M18 5.5v13L9.5 12Z"

    invoke-static {v1, v3, v2, v11}, Lio/github/ybshayu/ns/ui/Ui;->icon(Landroid/content/Context;Ljava/lang/String;FI)Lio/github/ybshayu/ns/ui/IconView;

    move-result-object v3

    .line 103
    const v6, 0x3f666666    # 0.9f

    invoke-virtual {v3, v6}, Lio/github/ybshayu/ns/ui/IconView;->setAlpha(F)V

    .line 104
    new-instance v12, Lio/github/ybshayu/ns/ui/home/DockBar$1;

    invoke-direct {v12, v0}, Lio/github/ybshayu/ns/ui/home/DockBar$1;-><init>(Lio/github/ybshayu/ns/ui/home/DockBar;)V

    invoke-virtual {v3, v12}, Lio/github/ybshayu/ns/ui/IconView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 109
    iget-object v12, v0, Lio/github/ybshayu/ns/ui/home/DockBar;->musicGroup:Landroid/view/View;

    check-cast v12, Landroid/widget/LinearLayout;

    const/16 v13, 0x18

    invoke-static {v13, v13}, Lio/github/ybshayu/ns/ui/Ui;->lp(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v13

    invoke-virtual {v12, v3, v13}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 111
    invoke-static/range {p1 .. p1}, Lio/github/ybshayu/ns/ui/Ui;->frame(Landroid/content/Context;)Landroid/widget/FrameLayout;

    move-result-object v3

    .line 112
    const-string v12, "M8 5.5v13l11-6.5Z"

    const/high16 v13, 0x41b00000    # 22.0f

    invoke-static {v1, v12, v13, v11}, Lio/github/ybshayu/ns/ui/Ui;->iconFill(Landroid/content/Context;Ljava/lang/String;FI)Lio/github/ybshayu/ns/ui/IconView;

    move-result-object v12

    iput-object v12, v0, Lio/github/ybshayu/ns/ui/home/DockBar;->playIcon:Lio/github/ybshayu/ns/ui/IconView;

    .line 113
    const/16 v13, 0x16

    invoke-static {v13, v13, v10}, Lio/github/ybshayu/ns/ui/Ui;->flGravity(III)Landroid/widget/FrameLayout$LayoutParams;

    move-result-object v10

    invoke-virtual {v3, v12, v10}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 114
    new-instance v10, Lio/github/ybshayu/ns/ui/home/DockBar$2;

    invoke-direct {v10, v0}, Lio/github/ybshayu/ns/ui/home/DockBar$2;-><init>(Lio/github/ybshayu/ns/ui/home/DockBar;)V

    invoke-virtual {v3, v10}, Landroid/widget/FrameLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 119
    iget-object v10, v0, Lio/github/ybshayu/ns/ui/home/DockBar;->musicGroup:Landroid/view/View;

    check-cast v10, Landroid/widget/LinearLayout;

    const/16 v12, 0x22

    const/16 v13, 0x22

    const/4 v14, 0x0

    const/16 v15, 0xc

    const/16 v16, 0x0

    const/16 v17, 0x0

    invoke-static/range {v12 .. v18}, Lio/github/ybshayu/ns/ui/Ui;->lpm(IIFIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v12

    invoke-virtual {v10, v3, v12}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 121
    const-string v3, "M18 5.5v13M6 5.5v13l8.5-6.5Z"

    invoke-static {v1, v3, v2, v11}, Lio/github/ybshayu/ns/ui/Ui;->icon(Landroid/content/Context;Ljava/lang/String;FI)Lio/github/ybshayu/ns/ui/IconView;

    move-result-object v2

    .line 122
    invoke-virtual {v2, v6}, Lio/github/ybshayu/ns/ui/IconView;->setAlpha(F)V

    .line 123
    new-instance v3, Lio/github/ybshayu/ns/ui/home/DockBar$3;

    invoke-direct {v3, v0}, Lio/github/ybshayu/ns/ui/home/DockBar$3;-><init>(Lio/github/ybshayu/ns/ui/home/DockBar;)V

    invoke-virtual {v2, v3}, Lio/github/ybshayu/ns/ui/IconView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 128
    iget-object v3, v0, Lio/github/ybshayu/ns/ui/home/DockBar;->musicGroup:Landroid/view/View;

    check-cast v3, Landroid/widget/LinearLayout;

    const/16 v12, 0x18

    const/16 v13, 0x18

    invoke-static/range {v12 .. v18}, Lio/github/ybshayu/ns/ui/Ui;->lpm(IIFIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v6

    invoke-virtual {v3, v2, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 129
    iget-object v2, v0, Lio/github/ybshayu/ns/ui/home/DockBar;->musicGroup:Landroid/view/View;

    invoke-static {v8, v7}, Lio/github/ybshayu/ns/ui/Ui;->lp(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v3

    invoke-virtual {v5, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 131
    const/high16 v2, 0x41400000    # 12.0f

    invoke-static {v1, v9, v2, v11, v4}, Lio/github/ybshayu/ns/ui/Ui;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v2

    iput-object v2, v0, Lio/github/ybshayu/ns/ui/home/DockBar;->musicHint:Landroid/widget/TextView;

    .line 132
    const v3, 0x3ee66666    # 0.45f

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setAlpha(F)V

    .line 133
    iget-object v2, v0, Lio/github/ybshayu/ns/ui/home/DockBar;->musicHint:Landroid/widget/TextView;

    const/16 v3, 0x8

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setVisibility(I)V

    .line 134
    iget-object v2, v0, Lio/github/ybshayu/ns/ui/home/DockBar;->musicHint:Landroid/widget/TextView;

    const/4 v9, -0x2

    const/4 v10, 0x0

    const/16 v11, 0x8

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    invoke-static/range {v8 .. v14}, Lio/github/ybshayu/ns/ui/Ui;->lpm(IIFIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v3

    invoke-virtual {v5, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 137
    new-instance v2, Lio/github/ybshayu/ns/ui/home/DockBar$4;

    invoke-direct {v2, v0}, Lio/github/ybshayu/ns/ui/home/DockBar$4;-><init>(Lio/github/ybshayu/ns/ui/home/DockBar;)V

    const-string v3, "M4.5 11 12 4l7.5 7M6.5 9.8V20h11V9.8"

    const-string v6, "\u56de\u5bb6"

    invoke-direct {v0, v1, v3, v6, v2}, Lio/github/ybshayu/ns/ui/home/DockBar;->pill(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/view/View;

    move-result-object v2

    .line 141
    const/16 v11, 0xa

    invoke-static/range {v8 .. v14}, Lio/github/ybshayu/ns/ui/Ui;->lpm(IIFIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v3

    .line 137
    invoke-virtual {v5, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 142
    sget-object v2, Lio/github/ybshayu/ns/ui/IconPaths;->CASE:Ljava/lang/String;

    new-instance v3, Lio/github/ybshayu/ns/ui/home/DockBar$5;

    invoke-direct {v3, v0}, Lio/github/ybshayu/ns/ui/home/DockBar$5;-><init>(Lio/github/ybshayu/ns/ui/home/DockBar;)V

    const-string v6, "\u516c\u53f8"

    invoke-direct {v0, v1, v2, v6, v3}, Lio/github/ybshayu/ns/ui/home/DockBar;->pill(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/view/View;

    move-result-object v2

    .line 146
    invoke-static/range {v8 .. v14}, Lio/github/ybshayu/ns/ui/Ui;->lpm(IIFIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v3

    .line 142
    invoke-virtual {v5, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 149
    invoke-static/range {p1 .. p1}, Lio/github/ybshayu/ns/ui/Ui;->frame(Landroid/content/Context;)Landroid/widget/FrameLayout;

    move-result-object v2

    iput-object v2, v0, Lio/github/ybshayu/ns/ui/home/DockBar;->progressTrack:Landroid/widget/FrameLayout;

    .line 150
    const v3, 0x1affffff

    invoke-virtual {v2, v3}, Landroid/widget/FrameLayout;->setBackgroundColor(I)V

    .line 151
    new-instance v2, Landroid/view/View;

    invoke-direct {v2, v1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    iput-object v2, v0, Lio/github/ybshayu/ns/ui/home/DockBar;->progressFill:Landroid/view/View;

    .line 152
    const/high16 v1, 0x40000000    # 2.0f

    const v3, -0x833b01

    invoke-static {v1, v3, v4}, Lio/github/ybshayu/ns/ui/Ui;->glass(FII)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v1

    invoke-virtual {v2, v1}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 153
    iget-object v1, v0, Lio/github/ybshayu/ns/ui/home/DockBar;->progressTrack:Landroid/widget/FrameLayout;

    iget-object v2, v0, Lio/github/ybshayu/ns/ui/home/DockBar;->progressFill:Landroid/view/View;

    new-instance v3, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v3, v4, v7}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v2, v3}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 154
    iget-object v1, v0, Lio/github/ybshayu/ns/ui/home/DockBar;->progressTrack:Landroid/widget/FrameLayout;

    new-instance v2, Lio/github/ybshayu/ns/ui/home/DockBar$6;

    invoke-direct {v2, v0}, Lio/github/ybshayu/ns/ui/home/DockBar$6;-><init>(Lio/github/ybshayu/ns/ui/home/DockBar;)V

    invoke-virtual {v1, v2}, Landroid/widget/FrameLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 161
    iget-object v1, v0, Lio/github/ybshayu/ns/ui/home/DockBar;->progressTrack:Landroid/widget/FrameLayout;

    const/4 v2, -0x1

    const/4 v3, 0x3

    const/16 v4, 0x30

    const/16 v5, 0x16

    const/4 v6, 0x0

    const/16 v7, 0x16

    const/4 v8, 0x0

    invoke-static/range {v2 .. v8}, Lio/github/ybshayu/ns/ui/Ui;->flpm(IIIIIII)Landroid/widget/FrameLayout$LayoutParams;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lio/github/ybshayu/ns/ui/home/DockBar;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 162
    return-void
.end method

.method static synthetic access$000(Lio/github/ybshayu/ns/ui/home/DockBar;)Lio/github/ybshayu/ns/ui/home/DockBar$Listener;
    .locals 0

    .line 29
    iget-object p0, p0, Lio/github/ybshayu/ns/ui/home/DockBar;->listener:Lio/github/ybshayu/ns/ui/home/DockBar$Listener;

    return-object p0
.end method

.method static synthetic access$100(Lio/github/ybshayu/ns/ui/home/DockBar;)F
    .locals 0

    .line 29
    iget p0, p0, Lio/github/ybshayu/ns/ui/home/DockBar;->lastX:F

    return p0
.end method

.method private pill(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/view/View;
    .locals 8

    .line 167
    invoke-static {p1}, Lio/github/ybshayu/ns/ui/Ui;->row(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v0

    .line 168
    const/16 v1, 0x10

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 169
    const/high16 v2, 0x41400000    # 12.0f

    const v3, 0x14ffffff

    const v4, 0x12ffffff

    invoke-static {v2, v3, v4}, Lio/github/ybshayu/ns/ui/Ui;->glass(FII)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 170
    const/16 v2, 0xf

    const/16 v3, 0x9

    invoke-virtual {v0, v2, v3, v2, v3}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 171
    invoke-virtual {v0, p4}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 172
    const/high16 p4, 0x41800000    # 16.0f

    const v2, -0xd0a07

    invoke-static {p1, p2, p4, v2}, Lio/github/ybshayu/ns/ui/Ui;->icon(Landroid/content/Context;Ljava/lang/String;FI)Lio/github/ybshayu/ns/ui/IconView;

    move-result-object p2

    invoke-static {v1, v1}, Lio/github/ybshayu/ns/ui/Ui;->lp(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object p4

    invoke-virtual {v0, p2, p4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 173
    const/high16 p2, 0x41600000    # 14.0f

    const/4 p4, 0x0

    invoke-static {p1, p3, p2, v2, p4}, Lio/github/ybshayu/ns/ui/Ui;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object p1

    .line 174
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

    .line 175
    return-object v0
.end method


# virtual methods
.method public onInterceptTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 1

    .line 231
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    iput v0, p0, Lio/github/ybshayu/ns/ui/home/DockBar;->lastX:F

    .line 232
    invoke-super {p0, p1}, Landroid/widget/FrameLayout;->onInterceptTouchEvent(Landroid/view/MotionEvent;)Z

    move-result p1

    return p1
.end method

.method public setListener(Lio/github/ybshayu/ns/ui/home/DockBar$Listener;)V
    .locals 0

    .line 179
    iput-object p1, p0, Lio/github/ybshayu/ns/ui/home/DockBar;->listener:Lio/github/ybshayu/ns/ui/home/DockBar$Listener;

    .line 180
    return-void
.end method

.method public setLyric(Ljava/lang/String;)V
    .locals 1

    .line 202
    if-nez p1, :cond_0

    const-string p1, ""

    .line 203
    :cond_0
    iget-object v0, p0, Lio/github/ybshayu/ns/ui/home/DockBar;->lyric:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v0

    invoke-interface {v0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    return-void

    .line 204
    :cond_1
    iget-object v0, p0, Lio/github/ybshayu/ns/ui/home/DockBar;->lyric:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 205
    return-void
.end method

.method public setMusic(Ljava/lang/String;Ljava/lang/String;Z)V
    .locals 2

    .line 185
    if-eqz p1, :cond_0

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_1

    :cond_0
    const-string p1, "\u672a\u5728\u64ad\u653e"

    .line 186
    :cond_1
    if-nez p2, :cond_2

    const-string p2, ""

    .line 188
    :cond_2
    iget-object v0, p0, Lio/github/ybshayu/ns/ui/home/DockBar;->song:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v0

    invoke-interface {v0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    iget-object v0, p0, Lio/github/ybshayu/ns/ui/home/DockBar;->artist:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v0

    invoke-interface {v0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    iget-boolean v0, p0, Lio/github/ybshayu/ns/ui/home/DockBar;->playing:Z

    if-ne p3, v0, :cond_3

    .line 190
    return-void

    .line 192
    :cond_3
    iput-boolean p3, p0, Lio/github/ybshayu/ns/ui/home/DockBar;->playing:Z

    .line 193
    iget-object v0, p0, Lio/github/ybshayu/ns/ui/home/DockBar;->song:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 194
    iget-object p1, p0, Lio/github/ybshayu/ns/ui/home/DockBar;->artist:Landroid/widget/TextView;

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 195
    iget-object p1, p0, Lio/github/ybshayu/ns/ui/home/DockBar;->playIcon:Lio/github/ybshayu/ns/ui/IconView;

    if-eqz p3, :cond_4

    const-string p2, "M9 5.5v13M15 5.5v13"

    goto :goto_0

    :cond_4
    const-string p2, "M8 5.5v13l11-6.5Z"

    .line 196
    :goto_0
    if-eqz p3, :cond_5

    const v0, 0x3fd9999a    # 1.7f

    goto :goto_1

    :cond_5
    const/4 v0, 0x0

    .line 195
    :goto_1
    const/high16 v1, 0x41c00000    # 24.0f

    invoke-virtual {p1, p2, v1, v1, v0}, Lio/github/ybshayu/ns/ui/IconView;->setPath(Ljava/lang/String;FFF)V

    .line 197
    iget-object p1, p0, Lio/github/ybshayu/ns/ui/home/DockBar;->playIcon:Lio/github/ybshayu/ns/ui/IconView;

    xor-int/lit8 p2, p3, 0x1

    invoke-virtual {p1, p2}, Lio/github/ybshayu/ns/ui/IconView;->setFillMode(Z)V

    .line 198
    iget-object p1, p0, Lio/github/ybshayu/ns/ui/home/DockBar;->playIcon:Lio/github/ybshayu/ns/ui/IconView;

    const p2, -0xd0a07

    invoke-virtual {p1, p2}, Lio/github/ybshayu/ns/ui/IconView;->setColor(I)V

    .line 199
    return-void
.end method

.method public setMusicConnected(Z)V
    .locals 4

    .line 223
    iget-object v0, p0, Lio/github/ybshayu/ns/ui/home/DockBar;->musicGroup:Landroid/view/View;

    const/4 v1, 0x0

    const/16 v2, 0x8

    if-eqz p1, :cond_0

    const/4 v3, 0x0

    goto :goto_0

    :cond_0
    const/16 v3, 0x8

    :goto_0
    invoke-virtual {v0, v3}, Landroid/view/View;->setVisibility(I)V

    .line 224
    iget-object v0, p0, Lio/github/ybshayu/ns/ui/home/DockBar;->musicHint:Landroid/widget/TextView;

    if-eqz p1, :cond_1

    const/16 v1, 0x8

    :cond_1
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 225
    iget-object p1, p0, Lio/github/ybshayu/ns/ui/home/DockBar;->musicHint:Landroid/widget/TextView;

    const-string v0, "\u624b\u673a\u84dd\u7259\u8fde\u63a5\u540e\u64ad\u653e\u97f3\u4e50"

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 226
    return-void
.end method

.method public setProgress(F)V
    .locals 4

    .line 210
    const/4 v0, 0x0

    cmpg-float v1, p1, v0

    if-gez v1, :cond_1

    .line 211
    iget-object p1, p0, Lio/github/ybshayu/ns/ui/home/DockBar;->progressTrack:Landroid/widget/FrameLayout;

    invoke-virtual {p1}, Landroid/widget/FrameLayout;->getVisibility()I

    move-result p1

    const/16 v0, 0x8

    if-eq p1, v0, :cond_0

    iget-object p1, p0, Lio/github/ybshayu/ns/ui/home/DockBar;->progressTrack:Landroid/widget/FrameLayout;

    invoke-virtual {p1, v0}, Landroid/widget/FrameLayout;->setVisibility(I)V

    .line 212
    :cond_0
    return-void

    .line 214
    :cond_1
    iget-object v1, p0, Lio/github/ybshayu/ns/ui/home/DockBar;->progressTrack:Landroid/widget/FrameLayout;

    invoke-virtual {v1}, Landroid/widget/FrameLayout;->getVisibility()I

    move-result v1

    if-eqz v1, :cond_2

    iget-object v1, p0, Lio/github/ybshayu/ns/ui/home/DockBar;->progressTrack:Landroid/widget/FrameLayout;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/widget/FrameLayout;->setVisibility(I)V

    .line 215
    :cond_2
    iget-object v1, p0, Lio/github/ybshayu/ns/ui/home/DockBar;->progressFill:Landroid/view/View;

    invoke-virtual {v1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v1

    check-cast v1, Landroid/widget/FrameLayout$LayoutParams;

    .line 216
    iget-object v2, p0, Lio/github/ybshayu/ns/ui/home/DockBar;->progressTrack:Landroid/widget/FrameLayout;

    invoke-virtual {v2}, Landroid/widget/FrameLayout;->getWidth()I

    move-result v2

    .line 217
    int-to-float v2, v2

    const/high16 v3, 0x3f800000    # 1.0f

    invoke-static {v3, p1}, Ljava/lang/Math;->min(FF)F

    move-result p1

    invoke-static {v0, p1}, Ljava/lang/Math;->max(FF)F

    move-result p1

    mul-float v2, v2, p1

    float-to-int p1, v2

    iput p1, v1, Landroid/widget/FrameLayout$LayoutParams;->width:I

    .line 218
    iget-object p1, p0, Lio/github/ybshayu/ns/ui/home/DockBar;->progressFill:Landroid/view/View;

    invoke-virtual {p1, v1}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 219
    return-void
.end method
