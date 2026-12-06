.class public Lio/github/ybshayu/ns/ui/home/NavZone;
.super Landroid/widget/FrameLayout;
.source "NavZone.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lio/github/ybshayu/ns/ui/home/NavZone$Listener;
    }
.end annotation


# static fields
.field private static final HARD_EXIT_MS:J = 0x2bf20L

.field private static final LAMP_H:I = 0x64

.field private static final LAMP_W:I = 0x92

.field private static final LAMP_X:I = 0xc8

.field private static final LANE_W:I = 0x140

.field private static final LEFT_X:I = 0x1a

.field private static final MOVE_KMH:I = 0x3

.field private static final NAV_H:I = 0x88

.field private static final NAV_W:I = 0x38a

.field private static final NAV_X:I = 0x15a

.field private static final NAV_Y:I = 0x44

.field private static final ROW2_Y:I = 0xcc

.field private static final S:F = 0.6666667f

.field private static final STALE_AFTER_MS:J = 0x7530L

.field private static final STOP_EXIT_MS:J = 0x2710L

.field private static final ST_ACTIVE:I = 0x1

.field private static final ST_IDLE:I = 0x0

.field private static final TOP:I = 0x3c

.field private static final TOP_ROW_Y:I = 0x4c

.field private static final TS_INFO:I = 0x15

.field private static final TS_LANE_TIP:I = 0x15

.field private static final TS_NAV_ACT:I = 0x26

.field private static final TS_NAV_DIST:I = 0x15


# instance fields
.field private final infoCard:Landroid/widget/TextView;

.field private final lamp:Lio/github/ybshayu/ns/ui/home/TrafficLampView;

.field private final laneBox:Landroid/widget/LinearLayout;

.field private final laneRow:Landroid/widget/LinearLayout;

.field private final laneTip:Landroid/widget/TextView;

.field private lastContentAt:J

.field private lastLaneAdv:[Z

.field private lastLaneCount:I

.field private lastLaneIcons:[I

.field private lastNavIconRes:I

.field private lastTmcHash:I

.field private listener:Lio/github/ybshayu/ns/ui/home/NavZone$Listener;

.field private final navAct:Landroid/widget/TextView;

.field private final navDist:Landroid/widget/TextView;

.field private final navIcon:Landroid/widget/ImageView;

.field private final navRemain:Landroid/widget/TextView;

.field private navState:I

.field private final navStrip:Landroid/widget/LinearLayout;

.field private stoppedSince:J

.field private textLight:Z

.field private final tmcBar:Lio/github/ybshayu/ns/ui/home/TmcBarView;

.field private userEnabled:Z


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 21

    .line 81
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-direct/range {p0 .. p1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 74
    const/4 v2, -0x1

    iput v2, v0, Lio/github/ybshayu/ns/ui/home/NavZone;->lastLaneCount:I

    .line 75
    const/4 v2, 0x0

    new-array v3, v2, [Z

    iput-object v3, v0, Lio/github/ybshayu/ns/ui/home/NavZone;->lastLaneAdv:[Z

    .line 76
    new-array v3, v2, [I

    iput-object v3, v0, Lio/github/ybshayu/ns/ui/home/NavZone;->lastLaneIcons:[I

    .line 77
    const/high16 v3, -0x80000000

    iput v3, v0, Lio/github/ybshayu/ns/ui/home/NavZone;->lastNavIconRes:I

    .line 78
    iput v3, v0, Lio/github/ybshayu/ns/ui/home/NavZone;->lastTmcHash:I

    .line 262
    const/4 v3, 0x1

    iput-boolean v3, v0, Lio/github/ybshayu/ns/ui/home/NavZone;->userEnabled:Z

    .line 308
    iput v2, v0, Lio/github/ybshayu/ns/ui/home/NavZone;->navState:I

    .line 84
    new-instance v4, Lio/github/ybshayu/ns/ui/home/TrafficLampView;

    invoke-direct {v4, v1}, Lio/github/ybshayu/ns/ui/home/TrafficLampView;-><init>(Landroid/content/Context;)V

    iput-object v4, v0, Lio/github/ybshayu/ns/ui/home/NavZone;->lamp:Lio/github/ybshayu/ns/ui/home/TrafficLampView;

    .line 85
    const/16 v5, 0x8

    invoke-virtual {v4, v5}, Lio/github/ybshayu/ns/ui/home/TrafficLampView;->setVisibility(I)V

    .line 86
    iget-object v4, v0, Lio/github/ybshayu/ns/ui/home/NavZone;->lamp:Lio/github/ybshayu/ns/ui/home/TrafficLampView;

    const/16 v6, 0x92

    const/16 v7, 0x64

    const v8, 0x800033

    const/16 v9, 0xc8

    const/16 v10, 0x4c

    const/4 v11, 0x0

    const/4 v12, 0x0

    invoke-static/range {v6 .. v12}, Lio/github/ybshayu/ns/ui/Ui;->flpm(IIIIIII)Landroid/widget/FrameLayout$LayoutParams;

    move-result-object v6

    invoke-virtual {v0, v4, v6}, Lio/github/ybshayu/ns/ui/home/NavZone;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 90
    invoke-static/range {p1 .. p1}, Lio/github/ybshayu/ns/ui/Ui;->row(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v4

    .line 91
    const/16 v6, 0x10

    invoke-virtual {v4, v6}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 92
    invoke-static/range {p1 .. p1}, Lio/github/ybshayu/ns/ui/Ui;->frame(Landroid/content/Context;)Landroid/widget/FrameLayout;

    move-result-object v7

    .line 93
    invoke-static {}, Lio/github/ybshayu/ns/ui/Palette;->card()I

    move-result v8

    const/high16 v9, 0x41b00000    # 22.0f

    const v10, 0x21ffffff

    invoke-static {v9, v8, v10}, Lio/github/ybshayu/ns/ui/Ui;->glass(FII)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v8

    invoke-virtual {v7, v8}, Landroid/widget/FrameLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 94
    new-instance v8, Landroid/widget/ImageView;

    invoke-direct {v8, v1}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    iput-object v8, v0, Lio/github/ybshayu/ns/ui/home/NavZone;->navIcon:Landroid/widget/ImageView;

    .line 95
    sget-object v9, Landroid/widget/ImageView$ScaleType;->FIT_CENTER:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v8, v9}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    .line 96
    iget-object v8, v0, Lio/github/ybshayu/ns/ui/home/NavZone;->navIcon:Landroid/widget/ImageView;

    const/16 v9, 0x9

    invoke-static {v9}, Lio/github/ybshayu/ns/ui/IconAssets;->hero(I)I

    move-result v11

    invoke-virtual {v8, v11}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 97
    iget-object v8, v0, Lio/github/ybshayu/ns/ui/home/NavZone;->navIcon:Landroid/widget/ImageView;

    const/16 v11, 0x38

    const/16 v12, 0x11

    invoke-static {v11, v11, v12}, Lio/github/ybshayu/ns/ui/Ui;->flGravity(III)Landroid/widget/FrameLayout$LayoutParams;

    move-result-object v11

    invoke-virtual {v7, v8, v11}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 98
    const/16 v12, 0x55

    const/16 v13, 0x55

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x11

    const/16 v18, 0x0

    invoke-static/range {v12 .. v18}, Lio/github/ybshayu/ns/ui/Ui;->lpm(IIFIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v8

    invoke-virtual {v4, v7, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 101
    invoke-static/range {p1 .. p1}, Lio/github/ybshayu/ns/ui/Ui;->col(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v7

    .line 102
    invoke-virtual {v7, v6}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 103
    const-string v8, "\u672a\u5728\u5bfc\u822a"

    const/high16 v11, 0x42180000    # 38.0f

    const v12, -0xd0a07

    invoke-static {v1, v8, v11, v12, v3}, Lio/github/ybshayu/ns/ui/Ui;->shadowText(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v8

    iput-object v8, v0, Lio/github/ybshayu/ns/ui/home/NavZone;->navAct:Landroid/widget/TextView;

    .line 104
    invoke-virtual {v8, v3}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 105
    iget-object v8, v0, Lio/github/ybshayu/ns/ui/home/NavZone;->navAct:Landroid/widget/TextView;

    sget-object v11, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v8, v11}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 106
    iget-object v8, v0, Lio/github/ybshayu/ns/ui/home/NavZone;->navAct:Landroid/widget/TextView;

    invoke-virtual {v7, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 107
    const-string v8, "\u70b9\u51fb\u8fdb\u5165\u5bfc\u822a"

    const/high16 v11, 0x41a80000    # 21.0f

    invoke-static {v1, v8, v11, v12, v2}, Lio/github/ybshayu/ns/ui/Ui;->shadowText(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v8

    iput-object v8, v0, Lio/github/ybshayu/ns/ui/home/NavZone;->navDist:Landroid/widget/TextView;

    .line 108
    const v13, 0x3f333333    # 0.7f

    invoke-virtual {v8, v13}, Landroid/widget/TextView;->setAlpha(F)V

    .line 109
    iget-object v8, v0, Lio/github/ybshayu/ns/ui/home/NavZone;->navDist:Landroid/widget/TextView;

    invoke-virtual {v8, v3}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 110
    iget-object v8, v0, Lio/github/ybshayu/ns/ui/home/NavZone;->navDist:Landroid/widget/TextView;

    sget-object v14, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v8, v14}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 111
    iget-object v8, v0, Lio/github/ybshayu/ns/ui/home/NavZone;->navDist:Landroid/widget/TextView;

    const/4 v14, -0x2

    const/4 v15, -0x2

    const/16 v16, 0x0

    const/16 v17, 0x5

    const/16 v19, 0x0

    const/16 v20, 0x0

    invoke-static/range {v14 .. v20}, Lio/github/ybshayu/ns/ui/Ui;->lpm(IIFIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v14

    invoke-virtual {v7, v8, v14}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 113
    const-string v8, ""

    invoke-static {v1, v8, v11, v12, v2}, Lio/github/ybshayu/ns/ui/Ui;->shadowText(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v2

    iput-object v2, v0, Lio/github/ybshayu/ns/ui/home/NavZone;->navRemain:Landroid/widget/TextView;

    .line 114
    invoke-virtual {v2, v13}, Landroid/widget/TextView;->setAlpha(F)V

    .line 115
    iget-object v2, v0, Lio/github/ybshayu/ns/ui/home/NavZone;->navRemain:Landroid/widget/TextView;

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 116
    iget-object v2, v0, Lio/github/ybshayu/ns/ui/home/NavZone;->navRemain:Landroid/widget/TextView;

    sget-object v13, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v2, v13}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 117
    iget-object v2, v0, Lio/github/ybshayu/ns/ui/home/NavZone;->navRemain:Landroid/widget/TextView;

    invoke-virtual {v2, v5}, Landroid/widget/TextView;->setVisibility(I)V

    .line 118
    iget-object v2, v0, Lio/github/ybshayu/ns/ui/home/NavZone;->navRemain:Landroid/widget/TextView;

    const/4 v13, -0x2

    const/4 v14, -0x2

    const/4 v15, 0x0

    const/16 v16, 0x2

    const/16 v17, 0x0

    invoke-static/range {v13 .. v19}, Lio/github/ybshayu/ns/ui/Ui;->lpm(IIFIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v13

    invoke-virtual {v7, v2, v13}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 120
    const/4 v14, 0x0

    const/4 v15, -0x2

    const/high16 v16, 0x3f800000    # 1.0f

    const/16 v19, 0x14

    invoke-static/range {v14 .. v20}, Lio/github/ybshayu/ns/ui/Ui;->lpm(IIFIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v2

    invoke-virtual {v4, v7, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 123
    invoke-virtual {v4, v3}, Landroid/widget/LinearLayout;->setClickable(Z)V

    .line 124
    invoke-virtual {v4, v3}, Landroid/widget/LinearLayout;->setFocusable(Z)V

    .line 125
    new-instance v2, Lio/github/ybshayu/ns/ui/home/NavZone$1;

    invoke-direct {v2, v0}, Lio/github/ybshayu/ns/ui/home/NavZone$1;-><init>(Lio/github/ybshayu/ns/ui/home/NavZone;)V

    invoke-virtual {v4, v2}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 130
    const/16 v13, 0x38a

    const/16 v14, 0x88

    const v15, 0x800033

    const/16 v16, 0x15a

    const/16 v17, 0x44

    const/16 v19, 0x0

    invoke-static/range {v13 .. v19}, Lio/github/ybshayu/ns/ui/Ui;->flpm(IIIIIII)Landroid/widget/FrameLayout$LayoutParams;

    move-result-object v2

    invoke-virtual {v0, v4, v2}, Lio/github/ybshayu/ns/ui/home/NavZone;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 131
    iput-object v4, v0, Lio/github/ybshayu/ns/ui/home/NavZone;->navStrip:Landroid/widget/LinearLayout;

    .line 134
    invoke-static {v1, v8, v11, v12, v3}, Lio/github/ybshayu/ns/ui/Ui;->shadowText(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v2

    iput-object v2, v0, Lio/github/ybshayu/ns/ui/home/NavZone;->infoCard:Landroid/widget/TextView;

    .line 135
    const/high16 v4, 0x41400000    # 12.0f

    const v7, 0x59ff3b30

    const v13, -0xa2a3

    invoke-static {v4, v7, v13}, Lio/github/ybshayu/ns/ui/Ui;->glass(FII)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v4

    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 136
    iget-object v2, v0, Lio/github/ybshayu/ns/ui/home/NavZone;->infoCard:Landroid/widget/TextView;

    const/16 v4, 0x14

    invoke-virtual {v2, v4, v5, v4, v5}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 137
    iget-object v2, v0, Lio/github/ybshayu/ns/ui/home/NavZone;->infoCard:Landroid/widget/TextView;

    invoke-virtual {v2, v5}, Landroid/widget/TextView;->setVisibility(I)V

    .line 138
    iget-object v2, v0, Lio/github/ybshayu/ns/ui/home/NavZone;->infoCard:Landroid/widget/TextView;

    const/4 v13, -0x2

    const/4 v14, -0x2

    const/16 v15, 0x31

    const/16 v16, 0x0

    const/16 v17, 0xcc

    invoke-static/range {v13 .. v19}, Lio/github/ybshayu/ns/ui/Ui;->flpm(IIIIIII)Landroid/widget/FrameLayout$LayoutParams;

    move-result-object v4

    invoke-virtual {v0, v2, v4}, Lio/github/ybshayu/ns/ui/home/NavZone;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 143
    invoke-static/range {p1 .. p1}, Lio/github/ybshayu/ns/ui/Ui;->col(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v2

    iput-object v2, v0, Lio/github/ybshayu/ns/ui/home/NavZone;->laneBox:Landroid/widget/LinearLayout;

    .line 144
    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 145
    iget-object v2, v0, Lio/github/ybshayu/ns/ui/home/NavZone;->laneBox:Landroid/widget/LinearLayout;

    invoke-static {}, Lio/github/ybshayu/ns/ui/Palette;->card()I

    move-result v4

    const/high16 v7, 0x41500000    # 13.0f

    invoke-static {v7, v4, v10}, Lio/github/ybshayu/ns/ui/Ui;->glass(FII)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v4

    invoke-virtual {v2, v4}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 146
    iget-object v2, v0, Lio/github/ybshayu/ns/ui/home/NavZone;->laneBox:Landroid/widget/LinearLayout;

    const/16 v4, 0xa

    invoke-virtual {v2, v6, v9, v6, v4}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 147
    iget-object v2, v0, Lio/github/ybshayu/ns/ui/home/NavZone;->laneBox:Landroid/widget/LinearLayout;

    invoke-virtual {v2, v5}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 149
    invoke-static/range {p1 .. p1}, Lio/github/ybshayu/ns/ui/Ui;->row(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v2

    iput-object v2, v0, Lio/github/ybshayu/ns/ui/home/NavZone;->laneRow:Landroid/widget/LinearLayout;

    .line 150
    invoke-virtual {v2, v6}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 151
    iget-object v2, v0, Lio/github/ybshayu/ns/ui/home/NavZone;->laneBox:Landroid/widget/LinearLayout;

    iget-object v4, v0, Lio/github/ybshayu/ns/ui/home/NavZone;->laneRow:Landroid/widget/LinearLayout;

    const/4 v13, -0x1

    const/16 v14, 0x50

    const/4 v15, 0x0

    const/16 v16, 0x6

    const/16 v17, 0x0

    invoke-static/range {v13 .. v19}, Lio/github/ybshayu/ns/ui/Ui;->lpm(IIFIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v5

    invoke-virtual {v2, v4, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 154
    new-instance v2, Lio/github/ybshayu/ns/ui/home/TmcBarView;

    invoke-direct {v2, v1}, Lio/github/ybshayu/ns/ui/home/TmcBarView;-><init>(Landroid/content/Context;)V

    iput-object v2, v0, Lio/github/ybshayu/ns/ui/home/NavZone;->tmcBar:Lio/github/ybshayu/ns/ui/home/TmcBarView;

    .line 155
    iget-object v4, v0, Lio/github/ybshayu/ns/ui/home/NavZone;->laneBox:Landroid/widget/LinearLayout;

    const/16 v14, 0x1d

    invoke-static/range {v13 .. v19}, Lio/github/ybshayu/ns/ui/Ui;->lpm(IIFIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v5

    invoke-virtual {v4, v2, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 158
    invoke-static {v1, v8, v11, v12, v3}, Lio/github/ybshayu/ns/ui/Ui;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v1

    iput-object v1, v0, Lio/github/ybshayu/ns/ui/home/NavZone;->laneTip:Landroid/widget/TextView;

    .line 159
    const/high16 v2, 0x3f400000    # 0.75f

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setAlpha(F)V

    .line 160
    iget-object v1, v0, Lio/github/ybshayu/ns/ui/home/NavZone;->laneBox:Landroid/widget/LinearLayout;

    iget-object v2, v0, Lio/github/ybshayu/ns/ui/home/NavZone;->laneTip:Landroid/widget/TextView;

    const/4 v3, -0x2

    const/4 v4, -0x2

    const/4 v5, 0x0

    const/4 v6, 0x4

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    invoke-static/range {v3 .. v9}, Lio/github/ybshayu/ns/ui/Ui;->lpm(IIFIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 163
    iget-object v1, v0, Lio/github/ybshayu/ns/ui/home/NavZone;->laneBox:Landroid/widget/LinearLayout;

    const/16 v2, 0x140

    const/4 v3, -0x2

    const v4, 0x800033

    const/16 v5, 0x1a

    const/16 v6, 0xcc

    invoke-static/range {v2 .. v8}, Lio/github/ybshayu/ns/ui/Ui;->flpm(IIIIIII)Landroid/widget/FrameLayout$LayoutParams;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lio/github/ybshayu/ns/ui/home/NavZone;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 165
    return-void
.end method

.method static synthetic access$000(Lio/github/ybshayu/ns/ui/home/NavZone;)Lio/github/ybshayu/ns/ui/home/NavZone$Listener;
    .locals 0

    .line 35
    iget-object p0, p0, Lio/github/ybshayu/ns/ui/home/NavZone;->listener:Lio/github/ybshayu/ns/ui/home/NavZone$Listener;

    return-object p0
.end method

.method private applyTextTint()V
    .locals 5

    .line 295
    iget-boolean v0, p0, Lio/github/ybshayu/ns/ui/home/NavZone;->textLight:Z

    if-eqz v0, :cond_0

    const v0, -0xe4dbd0

    goto :goto_0

    :cond_0
    const v0, -0xd0a07

    .line 296
    :goto_0
    iget-object v1, p0, Lio/github/ybshayu/ns/ui/home/NavZone;->navAct:Landroid/widget/TextView;

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setTextColor(I)V

    .line 297
    iget-object v1, p0, Lio/github/ybshayu/ns/ui/home/NavZone;->navDist:Landroid/widget/TextView;

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setTextColor(I)V

    .line 298
    iget-object v1, p0, Lio/github/ybshayu/ns/ui/home/NavZone;->navRemain:Landroid/widget/TextView;

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setTextColor(I)V

    .line 299
    iget-boolean v0, p0, Lio/github/ybshayu/ns/ui/home/NavZone;->textLight:Z

    .line 300
    const/high16 v0, 0x40200000    # 2.5f

    iget-boolean v1, p0, Lio/github/ybshayu/ns/ui/home/NavZone;->textLight:Z

    if-eqz v1, :cond_1

    const/high16 v1, 0x3f800000    # 1.0f

    goto :goto_1

    :cond_1
    const v1, 0x3f99999a    # 1.2f

    .line 301
    :goto_1
    iget-boolean v2, p0, Lio/github/ybshayu/ns/ui/home/NavZone;->textLight:Z

    if-eqz v2, :cond_2

    const v2, 0x70ffffff

    goto :goto_2

    :cond_2
    const/high16 v2, -0x39000000    # -32768.0f

    .line 302
    :goto_2
    iget-object v3, p0, Lio/github/ybshayu/ns/ui/home/NavZone;->navAct:Landroid/widget/TextView;

    const/4 v4, 0x0

    invoke-virtual {v3, v0, v4, v1, v2}, Landroid/widget/TextView;->setShadowLayer(FFFI)V

    .line 303
    iget-object v3, p0, Lio/github/ybshayu/ns/ui/home/NavZone;->navDist:Landroid/widget/TextView;

    invoke-virtual {v3, v0, v4, v1, v2}, Landroid/widget/TextView;->setShadowLayer(FFFI)V

    .line 304
    iget-object v3, p0, Lio/github/ybshayu/ns/ui/home/NavZone;->navRemain:Landroid/widget/TextView;

    invoke-virtual {v3, v0, v4, v1, v2}, Landroid/widget/TextView;->setShadowLayer(FFFI)V

    .line 306
    return-void
.end method

.method private static cameraTip(Lio/github/ybshayu/ns/data/DataHub;)Ljava/lang/String;
    .locals 3

    .line 545
    iget-object v0, p0, Lio/github/ybshayu/ns/data/DataHub;->guide:Lio/github/ybshayu/ns/data/DataHub$Guide;

    .line 546
    invoke-virtual {p0}, Lio/github/ybshayu/ns/data/DataHub;->driving()Z

    move-result p0

    const-string v1, ""

    if-nez p0, :cond_0

    return-object v1

    .line 547
    :cond_0
    invoke-virtual {v0}, Lio/github/ybshayu/ns/data/DataHub$Guide;->cameraFresh()Z

    move-result p0

    if-nez p0, :cond_1

    iget p0, v0, Lio/github/ybshayu/ns/data/DataHub$Guide;->curSpeed:I

    if-gez p0, :cond_1

    return-object v1

    .line 548
    :cond_1
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    .line 549
    iget v1, v0, Lio/github/ybshayu/ns/data/DataHub$Guide;->curSpeed:I

    if-ltz v1, :cond_2

    const-string v1, "\u8f66\u901f "

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, v0, Lio/github/ybshayu/ns/data/DataHub$Guide;->curSpeed:I

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 550
    :cond_2
    invoke-virtual {v0}, Lio/github/ybshayu/ns/data/DataHub$Guide;->cameraFresh()Z

    move-result v1

    if-eqz v1, :cond_7

    .line 551
    invoke-virtual {p0}, Ljava/lang/StringBuilder;->length()I

    move-result v1

    if-lez v1, :cond_3

    const-string v1, " \u00b7 "

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 553
    :cond_3
    iget v1, v0, Lio/github/ybshayu/ns/data/DataHub$Guide;->cameraType:I

    const/16 v2, 0x3f7

    if-ne v1, v2, :cond_4

    const-string v1, "\u524d\u65b9\u6d4b\u901f"

    goto :goto_0

    .line 554
    :cond_4
    iget v1, v0, Lio/github/ybshayu/ns/data/DataHub$Guide;->cameraType:I

    const/16 v2, 0x3f9

    if-ne v1, v2, :cond_5

    const-string v1, "\u524d\u65b9\u76d1\u63a7"

    goto :goto_0

    .line 555
    :cond_5
    const-string v1, "\u524d\u65b9\u7535\u5b50\u773c"

    .line 556
    :goto_0
    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 557
    iget v1, v0, Lio/github/ybshayu/ns/data/DataHub$Guide;->cameraDist:I

    invoke-static {v1}, Lio/github/ybshayu/ns/ui/home/NavZone;->fmtDis(I)Ljava/lang/String;

    move-result-object v1

    .line 558
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v2

    if-lez v2, :cond_6

    const/16 v2, 0x20

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 559
    :cond_6
    iget v1, v0, Lio/github/ybshayu/ns/data/DataHub$Guide;->limitedSpeed:I

    if-lez v1, :cond_7

    const-string v1, " \u00b7 \u9650\u901f"

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v0, v0, Lio/github/ybshayu/ns/data/DataHub$Guide;->limitedSpeed:I

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 561
    :cond_7
    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static fmtDis(I)Ljava/lang/String;
    .locals 7

    .line 405
    if-gtz p0, :cond_0

    const-string p0, ""

    return-object p0

    .line 406
    :cond_0
    const/16 v0, 0x3e8

    if-lt p0, v0, :cond_1

    sget-object v0, Ljava/util/Locale;->US:Ljava/util/Locale;

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    int-to-double v3, p0

    const-wide v5, 0x408f400000000000L    # 1000.0

    invoke-static {v3, v4}, Ljava/lang/Double;->isNaN(D)Z

    div-double/2addr v3, v5

    invoke-static {v3, v4}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object p0

    aput-object p0, v1, v2

    const-string p0, "%.1fkm"

    invoke-static {v0, p0, v1}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    goto :goto_0

    :cond_1
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p0, "m"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    :goto_0
    return-object p0
.end method

.method private hideAll()V
    .locals 2

    .line 272
    iget-object v0, p0, Lio/github/ybshayu/ns/ui/home/NavZone;->navStrip:Landroid/widget/LinearLayout;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 273
    iget-object v0, p0, Lio/github/ybshayu/ns/ui/home/NavZone;->lamp:Lio/github/ybshayu/ns/ui/home/TrafficLampView;

    invoke-virtual {v0, v1}, Lio/github/ybshayu/ns/ui/home/TrafficLampView;->setVisibility(I)V

    .line 274
    iget-object v0, p0, Lio/github/ybshayu/ns/ui/home/NavZone;->lamp:Lio/github/ybshayu/ns/ui/home/TrafficLampView;

    invoke-virtual {v0}, Lio/github/ybshayu/ns/ui/home/TrafficLampView;->hide()V

    .line 275
    iget-object v0, p0, Lio/github/ybshayu/ns/ui/home/NavZone;->infoCard:Landroid/widget/TextView;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 276
    iget-object v0, p0, Lio/github/ybshayu/ns/ui/home/NavZone;->laneBox:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 277
    iget-object v0, p0, Lio/github/ybshayu/ns/ui/home/NavZone;->tmcBar:Lio/github/ybshayu/ns/ui/home/TmcBarView;

    invoke-virtual {v0}, Lio/github/ybshayu/ns/ui/home/TmcBarView;->hide()V

    .line 278
    iget-object v0, p0, Lio/github/ybshayu/ns/ui/home/NavZone;->tmcBar:Lio/github/ybshayu/ns/ui/home/TmcBarView;

    invoke-virtual {v0, v1}, Lio/github/ybshayu/ns/ui/home/TmcBarView;->setVisibility(I)V

    .line 279
    const/4 v0, -0x1

    iput v0, p0, Lio/github/ybshayu/ns/ui/home/NavZone;->lastLaneCount:I

    .line 280
    const/high16 v0, -0x80000000

    iput v0, p0, Lio/github/ybshayu/ns/ui/home/NavZone;->lastTmcHash:I

    .line 281
    const/4 v0, 0x0

    iput v0, p0, Lio/github/ybshayu/ns/ui/home/NavZone;->navState:I

    .line 282
    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lio/github/ybshayu/ns/ui/home/NavZone;->stoppedSince:J

    .line 283
    return-void
.end method

.method private static n(Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 410
    if-nez p0, :cond_0

    const-string p0, ""

    :cond_0
    return-object p0
.end method

.method private navIconSizePx()I
    .locals 1

    .line 396
    iget-object v0, p0, Lio/github/ybshayu/ns/ui/home/NavZone;->navIcon:Landroid/widget/ImageView;

    invoke-virtual {v0}, Landroid/widget/ImageView;->getWidth()I

    move-result v0

    .line 397
    if-lez v0, :cond_0

    goto :goto_0

    :cond_0
    const/16 v0, 0xc8

    :goto_0
    return v0
.end method

.method private navIconTint()I
    .locals 1

    .line 401
    const v0, -0xd0a07

    return v0
.end method

.method private navVisibility(Lio/github/ybshayu/ns/data/DataHub;Lio/github/ybshayu/ns/data/DataHub$Guide;)I
    .locals 18

    .line 324
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v3

    .line 326
    invoke-virtual/range {p2 .. p2}, Lio/github/ybshayu/ns/data/DataHub$Guide;->fresh()Z

    move-result v5

    const/4 v6, 0x1

    const/4 v7, 0x0

    if-eqz v5, :cond_1

    iget v5, v2, Lio/github/ybshayu/ns/data/DataHub$Guide;->icon:I

    if-gtz v5, :cond_0

    iget v5, v2, Lio/github/ybshayu/ns/data/DataHub$Guide;->routeRemainDis:I

    if-lez v5, :cond_1

    :cond_0
    const/4 v5, 0x1

    goto :goto_0

    :cond_1
    const/4 v5, 0x0

    .line 327
    :goto_0
    invoke-virtual/range {p2 .. p2}, Lio/github/ybshayu/ns/data/DataHub$Guide;->cruiseRoadFresh()Z

    move-result v8

    if-eqz v8, :cond_2

    iget-object v8, v2, Lio/github/ybshayu/ns/data/DataHub$Guide;->cruiseRoad:Ljava/lang/String;

    if-eqz v8, :cond_2

    iget-object v8, v2, Lio/github/ybshayu/ns/data/DataHub$Guide;->cruiseRoad:Ljava/lang/String;

    invoke-virtual {v8}, Ljava/lang/String;->length()I

    move-result v8

    if-lez v8, :cond_2

    const/4 v8, 0x1

    goto :goto_1

    :cond_2
    const/4 v8, 0x0

    .line 333
    :goto_1
    iget v9, v2, Lio/github/ybshayu/ns/data/DataHub$Guide;->amapState:I

    const-wide/32 v10, 0xea60

    const/16 v12, 0xf

    if-ne v9, v12, :cond_3

    iget-wide v13, v2, Lio/github/ybshayu/ns/data/DataHub$Guide;->amapStateAt:J

    sub-long v13, v3, v13

    cmp-long v9, v13, v10

    if-gez v9, :cond_3

    const/4 v9, 0x1

    goto :goto_2

    :cond_3
    const/4 v9, 0x0

    .line 335
    :goto_2
    if-nez v5, :cond_5

    if-nez v8, :cond_5

    if-eqz v9, :cond_4

    goto :goto_3

    :cond_4
    const/4 v5, 0x0

    goto :goto_4

    :cond_5
    :goto_3
    const/4 v5, 0x1

    .line 340
    :goto_4
    iget-object v8, v1, Lio/github/ybshayu/ns/data/DataHub;->car:Lio/github/ybshayu/ns/data/DataHub$Car;

    iget v8, v8, Lio/github/ybshayu/ns/data/DataHub$Car;->speed:I

    const/4 v9, 0x3

    if-ge v8, v9, :cond_7

    .line 341
    invoke-virtual/range {p2 .. p2}, Lio/github/ybshayu/ns/data/DataHub$Guide;->fresh()Z

    move-result v8

    if-eqz v8, :cond_6

    iget v8, v2, Lio/github/ybshayu/ns/data/DataHub$Guide;->curSpeed:I

    if-lt v8, v9, :cond_6

    goto :goto_5

    :cond_6
    const/4 v8, 0x0

    goto :goto_6

    :cond_7
    :goto_5
    const/4 v8, 0x1

    .line 342
    :goto_6
    iget-object v9, v1, Lio/github/ybshayu/ns/data/DataHub;->car:Lio/github/ybshayu/ns/data/DataHub$Car;

    iget-wide v13, v9, Lio/github/ybshayu/ns/data/DataHub$Car;->updatedMs:J

    const-wide/16 v10, 0x0

    cmp-long v9, v13, v10

    if-lez v9, :cond_8

    iget-object v1, v1, Lio/github/ybshayu/ns/data/DataHub;->car:Lio/github/ybshayu/ns/data/DataHub$Car;

    iget-boolean v1, v1, Lio/github/ybshayu/ns/data/DataHub$Car;->acc:Z

    if-nez v1, :cond_8

    const/4 v1, 0x1

    goto :goto_7

    :cond_8
    const/4 v1, 0x0

    .line 344
    :goto_7
    if-eqz v5, :cond_9

    .line 345
    iput v6, v0, Lio/github/ybshayu/ns/ui/home/NavZone;->navState:I

    .line 346
    iput-wide v3, v0, Lio/github/ybshayu/ns/ui/home/NavZone;->lastContentAt:J

    .line 347
    iput-wide v10, v0, Lio/github/ybshayu/ns/ui/home/NavZone;->stoppedSince:J

    .line 348
    return v6

    .line 350
    :cond_9
    iget v5, v0, Lio/github/ybshayu/ns/ui/home/NavZone;->navState:I

    const/4 v9, -0x1

    if-nez v5, :cond_a

    return v9

    .line 353
    :cond_a
    if-eqz v1, :cond_b

    .line 354
    iput v7, v0, Lio/github/ybshayu/ns/ui/home/NavZone;->navState:I

    .line 355
    iput-wide v10, v0, Lio/github/ybshayu/ns/ui/home/NavZone;->stoppedSince:J

    .line 356
    return v9

    .line 358
    :cond_b
    if-eqz v8, :cond_c

    .line 359
    iput-wide v10, v0, Lio/github/ybshayu/ns/ui/home/NavZone;->stoppedSince:J

    goto :goto_8

    .line 361
    :cond_c
    iget-wide v13, v0, Lio/github/ybshayu/ns/ui/home/NavZone;->stoppedSince:J

    cmp-long v1, v13, v10

    if-nez v1, :cond_d

    iput-wide v3, v0, Lio/github/ybshayu/ns/ui/home/NavZone;->stoppedSince:J

    .line 362
    :cond_d
    iget-wide v13, v0, Lio/github/ybshayu/ns/ui/home/NavZone;->stoppedSince:J

    sub-long v13, v3, v13

    const-wide/16 v16, 0x2710

    cmp-long v1, v13, v16

    if-ltz v1, :cond_e

    .line 363
    iput v7, v0, Lio/github/ybshayu/ns/ui/home/NavZone;->navState:I

    .line 364
    iput-wide v10, v0, Lio/github/ybshayu/ns/ui/home/NavZone;->stoppedSince:J

    .line 365
    return v9

    .line 370
    :cond_e
    :goto_8
    iget v1, v2, Lio/github/ybshayu/ns/data/DataHub$Guide;->amapState:I

    if-ltz v1, :cond_f

    iget v1, v2, Lio/github/ybshayu/ns/data/DataHub$Guide;->amapState:I

    if-eq v1, v12, :cond_f

    iget v1, v2, Lio/github/ybshayu/ns/data/DataHub$Guide;->amapState:I

    const/16 v5, 0x28

    if-eq v1, v5, :cond_f

    iget-wide v1, v2, Lio/github/ybshayu/ns/data/DataHub$Guide;->amapStateAt:J

    sub-long v1, v3, v1

    const-wide/32 v12, 0xea60

    cmp-long v5, v1, v12

    if-gez v5, :cond_f

    const/4 v1, 0x1

    goto :goto_9

    :cond_f
    const/4 v1, 0x0

    .line 372
    :goto_9
    iget-wide v12, v0, Lio/github/ybshayu/ns/ui/home/NavZone;->lastContentAt:J

    sub-long v12, v3, v12

    const-wide/32 v14, 0x2bf20

    cmp-long v2, v12, v14

    if-ltz v2, :cond_10

    if-eqz v1, :cond_10

    .line 373
    iput v7, v0, Lio/github/ybshayu/ns/ui/home/NavZone;->navState:I

    .line 374
    iput-wide v10, v0, Lio/github/ybshayu/ns/ui/home/NavZone;->stoppedSince:J

    .line 375
    return v9

    .line 378
    :cond_10
    iget-wide v1, v0, Lio/github/ybshayu/ns/ui/home/NavZone;->lastContentAt:J

    sub-long/2addr v3, v1

    const-wide/16 v1, 0x7530

    cmp-long v5, v3, v1

    if-ltz v5, :cond_11

    const/4 v6, 0x0

    :cond_11
    return v6
.end method

.method private setInfoCard(Ljava/lang/String;)V
    .locals 2

    .line 533
    if-eqz p1, :cond_2

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 540
    :cond_0
    iget-object v0, p0, Lio/github/ybshayu/ns/ui/home/NavZone;->infoCard:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v0

    invoke-interface {v0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p0, Lio/github/ybshayu/ns/ui/home/NavZone;->infoCard:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 541
    :cond_1
    iget-object p1, p0, Lio/github/ybshayu/ns/ui/home/NavZone;->infoCard:Landroid/widget/TextView;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setVisibility(I)V

    .line 542
    return-void

    .line 534
    :cond_2
    :goto_0
    iget-object p1, p0, Lio/github/ybshayu/ns/ui/home/NavZone;->infoCard:Landroid/widget/TextView;

    invoke-virtual {p1}, Landroid/widget/TextView;->getVisibility()I

    move-result p1

    const/16 v0, 0x8

    if-eq p1, v0, :cond_3

    .line 535
    iget-object p1, p0, Lio/github/ybshayu/ns/ui/home/NavZone;->infoCard:Landroid/widget/TextView;

    const-string v1, ""

    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 536
    iget-object p1, p0, Lio/github/ybshayu/ns/ui/home/NavZone;->infoCard:Landroid/widget/TextView;

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setVisibility(I)V

    .line 538
    :cond_3
    return-void
.end method

.method private setNavIcon(I)V
    .locals 2

    .line 382
    iget v0, p0, Lio/github/ybshayu/ns/ui/home/NavZone;->lastNavIconRes:I

    if-eq p1, v0, :cond_0

    .line 383
    iput p1, p0, Lio/github/ybshayu/ns/ui/home/NavZone;->lastNavIconRes:I

    .line 384
    iget-object v0, p0, Lio/github/ybshayu/ns/ui/home/NavZone;->navIcon:Landroid/widget/ImageView;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    .line 385
    iget-object v0, p0, Lio/github/ybshayu/ns/ui/home/NavZone;->navIcon:Landroid/widget/ImageView;

    invoke-virtual {v0, p1}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 387
    :cond_0
    return-void
.end method

.method private setNavIconBitmap(Landroid/graphics/Bitmap;)V
    .locals 1

    .line 390
    const/4 v0, -0x1

    iput v0, p0, Lio/github/ybshayu/ns/ui/home/NavZone;->lastNavIconRes:I

    .line 391
    iget-object v0, p0, Lio/github/ybshayu/ns/ui/home/NavZone;->navIcon:Landroid/widget/ImageView;

    invoke-virtual {v0, p1}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    .line 392
    return-void
.end method

.method private static tmcTip(II)Ljava/lang/String;
    .locals 1

    .line 527
    const/4 v0, 0x3

    if-lt p0, v0, :cond_0

    const-string p0, "\u524d\u65b9\u62e5\u5835"

    goto :goto_0

    :cond_0
    const/4 v0, 0x2

    if-ne p0, v0, :cond_1

    const-string p0, "\u524d\u65b9\u7f13\u884c"

    goto :goto_0

    :cond_1
    const-string p0, "\u4e00\u8def\u7545\u901a"

    .line 528
    :goto_0
    invoke-static {p1}, Lio/github/ybshayu/ns/ui/home/NavZone;->fmtDis(I)Ljava/lang/String;

    move-result-object p1

    .line 529
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_2

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " \u00b7 "

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    :cond_2
    return-object p0
.end method

.method private updateLamp(Lio/github/ybshayu/ns/data/DataHub;)V
    .locals 4

    .line 476
    iget-object v0, p1, Lio/github/ybshayu/ns/data/DataHub;->tl:Lio/github/ybshayu/ns/data/DataHub$TrafficLight;

    .line 477
    invoke-virtual {p1}, Lio/github/ybshayu/ns/data/DataHub;->tlVisible()Z

    move-result p1

    if-nez p1, :cond_0

    .line 478
    iget-object p1, p0, Lio/github/ybshayu/ns/ui/home/NavZone;->lamp:Lio/github/ybshayu/ns/ui/home/TrafficLampView;

    const/16 v0, 0x8

    invoke-virtual {p1, v0}, Lio/github/ybshayu/ns/ui/home/TrafficLampView;->setVisibility(I)V

    .line 479
    iget-object p1, p0, Lio/github/ybshayu/ns/ui/home/NavZone;->lamp:Lio/github/ybshayu/ns/ui/home/TrafficLampView;

    invoke-virtual {p1}, Lio/github/ybshayu/ns/ui/home/TrafficLampView;->hide()V

    .line 480
    return-void

    .line 482
    :cond_0
    iget-object p1, p0, Lio/github/ybshayu/ns/ui/home/NavZone;->lamp:Lio/github/ybshayu/ns/ui/home/TrafficLampView;

    const/4 v1, 0x0

    invoke-virtual {p1, v1}, Lio/github/ybshayu/ns/ui/home/TrafficLampView;->setVisibility(I)V

    .line 483
    iget-object p1, p0, Lio/github/ybshayu/ns/ui/home/NavZone;->lamp:Lio/github/ybshayu/ns/ui/home/TrafficLampView;

    iget v2, v0, Lio/github/ybshayu/ns/data/DataHub$TrafficLight;->status:I

    const/4 v3, 0x1

    if-ne v2, v3, :cond_1

    const/4 v1, 0x1

    :cond_1
    invoke-virtual {v0}, Lio/github/ybshayu/ns/data/DataHub$TrafficLight;->leftNow()I

    move-result v0

    invoke-virtual {p1, v1, v0}, Lio/github/ybshayu/ns/ui/home/TrafficLampView;->setLamp(ZI)V

    .line 484
    return-void
.end method

.method private updateLanes(Lio/github/ybshayu/ns/data/DataHub;)V
    .locals 10

    .line 414
    iget-object v0, p1, Lio/github/ybshayu/ns/data/DataHub;->lanes:[Lio/github/ybshayu/ns/data/DataHub$Lane;

    .line 415
    invoke-virtual {p1}, Lio/github/ybshayu/ns/data/DataHub;->laneVisible()Z

    move-result p1

    .line 416
    const/4 v1, -0x1

    const/16 v2, 0x8

    if-nez p1, :cond_0

    .line 417
    iget-object p1, p0, Lio/github/ybshayu/ns/ui/home/NavZone;->laneBox:Landroid/widget/LinearLayout;

    invoke-virtual {p1, v2}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 418
    iput v1, p0, Lio/github/ybshayu/ns/ui/home/NavZone;->lastLaneCount:I

    .line 419
    return-void

    .line 421
    :cond_0
    iget-object p1, p0, Lio/github/ybshayu/ns/ui/home/NavZone;->laneBox:Landroid/widget/LinearLayout;

    const/4 v3, 0x0

    invoke-virtual {p1, v3}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 422
    array-length p1, v0

    invoke-static {v2, p1}, Ljava/lang/Math;->min(II)I

    move-result p1

    .line 424
    iget v2, p0, Lio/github/ybshayu/ns/ui/home/NavZone;->lastLaneCount:I

    const/4 v4, 0x1

    if-eq p1, v2, :cond_1

    const/4 v2, 0x1

    goto :goto_0

    :cond_1
    const/4 v2, 0x0

    .line 425
    :goto_0
    if-nez v2, :cond_4

    .line 426
    const/4 v5, 0x0

    :goto_1
    if-ge v5, p1, :cond_4

    .line 427
    aget-object v6, v0, v5

    iget v6, v6, Lio/github/ybshayu/ns/data/DataHub$Lane;->backIcon:I

    iget-object v7, p0, Lio/github/ybshayu/ns/ui/home/NavZone;->lastLaneIcons:[I

    aget v7, v7, v5

    if-ne v6, v7, :cond_3

    aget-object v6, v0, v5

    iget-boolean v6, v6, Lio/github/ybshayu/ns/data/DataHub$Lane;->advised:Z

    iget-object v7, p0, Lio/github/ybshayu/ns/ui/home/NavZone;->lastLaneAdv:[Z

    aget-boolean v7, v7, v5

    if-eq v6, v7, :cond_2

    goto :goto_2

    .line 426
    :cond_2
    add-int/lit8 v5, v5, 0x1

    goto :goto_1

    .line 428
    :cond_3
    :goto_2
    nop

    .line 429
    goto :goto_3

    .line 433
    :cond_4
    move v4, v2

    :goto_3
    if-eqz v4, :cond_7

    .line 434
    iput p1, p0, Lio/github/ybshayu/ns/ui/home/NavZone;->lastLaneCount:I

    .line 435
    new-array v2, p1, [I

    iput-object v2, p0, Lio/github/ybshayu/ns/ui/home/NavZone;->lastLaneIcons:[I

    .line 436
    new-array v2, p1, [Z

    iput-object v2, p0, Lio/github/ybshayu/ns/ui/home/NavZone;->lastLaneAdv:[Z

    .line 437
    iget-object v2, p0, Lio/github/ybshayu/ns/ui/home/NavZone;->laneRow:Landroid/widget/LinearLayout;

    invoke-virtual {v2}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 438
    const/4 v2, 0x0

    :goto_4
    if-ge v2, p1, :cond_7

    .line 439
    if-lez v2, :cond_5

    .line 440
    new-instance v4, Landroid/view/View;

    invoke-virtual {p0}, Lio/github/ybshayu/ns/ui/home/NavZone;->getContext()Landroid/content/Context;

    move-result-object v5

    invoke-direct {v4, v5}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 441
    const v5, 0x2effffff

    invoke-virtual {v4, v5}, Landroid/view/View;->setBackgroundColor(I)V

    .line 442
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v6, 0x2

    const/16 v7, 0x1a

    invoke-direct {v5, v6, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 443
    const/4 v6, 0x5

    iput v6, v5, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 444
    iput v6, v5, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 445
    const/16 v6, 0x10

    iput v6, v5, Landroid/widget/LinearLayout$LayoutParams;->gravity:I

    .line 446
    iget-object v6, p0, Lio/github/ybshayu/ns/ui/home/NavZone;->laneRow:Landroid/widget/LinearLayout;

    invoke-virtual {v6, v4, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 448
    :cond_5
    invoke-virtual {p0}, Lio/github/ybshayu/ns/ui/home/NavZone;->getContext()Landroid/content/Context;

    move-result-object v4

    invoke-static {v4}, Lio/github/ybshayu/ns/ui/Ui;->frame(Landroid/content/Context;)Landroid/widget/FrameLayout;

    move-result-object v4

    .line 449
    new-instance v5, Landroid/widget/ImageView;

    invoke-virtual {p0}, Lio/github/ybshayu/ns/ui/home/NavZone;->getContext()Landroid/content/Context;

    move-result-object v6

    invoke-direct {v5, v6}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 450
    sget-object v6, Landroid/widget/ImageView$ScaleType;->FIT_CENTER:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v5, v6}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    .line 451
    new-instance v6, Landroid/widget/FrameLayout$LayoutParams;

    const/16 v7, 0x2a

    const/16 v8, 0x38

    const/16 v9, 0x11

    invoke-direct {v6, v7, v8, v9}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    invoke-virtual {v4, v5, v6}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 453
    iget-object v6, p0, Lio/github/ybshayu/ns/ui/home/NavZone;->laneRow:Landroid/widget/LinearLayout;

    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v8, 0x3f800000    # 1.0f

    invoke-direct {v7, v3, v1, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v6, v4, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 456
    iget-object v4, p0, Lio/github/ybshayu/ns/ui/home/NavZone;->lastLaneIcons:[I

    aget-object v6, v0, v2

    iget v6, v6, Lio/github/ybshayu/ns/data/DataHub$Lane;->backIcon:I

    aput v6, v4, v2

    .line 457
    iget-object v4, p0, Lio/github/ybshayu/ns/ui/home/NavZone;->lastLaneAdv:[Z

    aget-object v6, v0, v2

    iget-boolean v6, v6, Lio/github/ybshayu/ns/data/DataHub$Lane;->advised:Z

    aput-boolean v6, v4, v2

    .line 458
    aget-object v4, v0, v2

    iget v4, v4, Lio/github/ybshayu/ns/data/DataHub$Lane;->backIcon:I

    invoke-static {v4}, Lio/github/ybshayu/ns/ui/IconAssets;->lane(I)I

    move-result v4

    invoke-virtual {v5, v4}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 459
    aget-object v4, v0, v2

    iget-boolean v4, v4, Lio/github/ybshayu/ns/data/DataHub$Lane;->advised:Z

    .line 460
    if-eqz v4, :cond_6

    invoke-static {}, Lio/github/ybshayu/ns/ui/Palette;->laneAdvColor()I

    move-result v4

    goto :goto_5

    :cond_6
    invoke-static {}, Lio/github/ybshayu/ns/ui/Palette;->laneColor()I

    move-result v4

    :goto_5
    sget-object v6, Landroid/graphics/PorterDuff$Mode;->SRC_IN:Landroid/graphics/PorterDuff$Mode;

    invoke-virtual {v5, v4, v6}, Landroid/widget/ImageView;->setColorFilter(ILandroid/graphics/PorterDuff$Mode;)V

    .line 438
    add-int/lit8 v2, v2, 0x1

    goto/16 :goto_4

    .line 464
    :cond_7
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 465
    nop

    :goto_6
    if-ge v3, p1, :cond_a

    .line 466
    aget-object v2, v0, v3

    iget-boolean v2, v2, Lio/github/ybshayu/ns/data/DataHub$Lane;->advised:Z

    if-eqz v2, :cond_9

    .line 467
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->length()I

    move-result v2

    if-lez v2, :cond_8

    const-string v2, "\u3001"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 468
    :cond_8
    add-int/lit8 v2, v3, 0x1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 465
    :cond_9
    add-int/lit8 v3, v3, 0x1

    goto :goto_6

    .line 471
    :cond_a
    iget-object p1, p0, Lio/github/ybshayu/ns/ui/home/NavZone;->laneTip:Landroid/widget/TextView;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->length()I

    move-result v0

    if-lez v0, :cond_b

    .line 472
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u8bf7\u8d70\u7b2c "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, " \u8f66\u9053"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_7

    :cond_b
    const-string v0, "\u6309\u9ad8\u5fb7\u8def\u7ebf\u65b9\u5411\u884c\u9a76"

    .line 471
    :goto_7
    invoke-static {p1, v0}, Lio/github/ybshayu/ns/ui/Ui;->setText(Landroid/widget/TextView;Ljava/lang/CharSequence;)V

    .line 473
    return-void
.end method

.method private updateTmc(Lio/github/ybshayu/ns/data/DataHub;Z)V
    .locals 12

    .line 487
    iget-object p1, p1, Lio/github/ybshayu/ns/data/DataHub;->tmc:Lio/github/ybshayu/ns/data/DataHub$Tmc;

    .line 488
    const/high16 v0, -0x80000000

    const/16 v1, 0x8

    if-eqz p2, :cond_7

    invoke-virtual {p1}, Lio/github/ybshayu/ns/data/DataHub$Tmc;->fresh()Z

    move-result p2

    if-eqz p2, :cond_7

    iget-boolean p2, p1, Lio/github/ybshayu/ns/data/DataHub$Tmc;->enabled:Z

    if-eqz p2, :cond_7

    iget-object p2, p1, Lio/github/ybshayu/ns/data/DataHub$Tmc;->segs:[Lio/github/ybshayu/ns/data/DataHub$TmcSeg;

    if-eqz p2, :cond_7

    iget-object p2, p1, Lio/github/ybshayu/ns/data/DataHub$Tmc;->segs:[Lio/github/ybshayu/ns/data/DataHub$TmcSeg;

    array-length p2, p2

    if-nez p2, :cond_0

    goto/16 :goto_3

    .line 494
    :cond_0
    iget-object p2, p1, Lio/github/ybshayu/ns/data/DataHub$Tmc;->segs:[Lio/github/ybshayu/ns/data/DataHub$TmcSeg;

    array-length p2, p2

    .line 495
    iget v2, p1, Lio/github/ybshayu/ns/data/DataHub$Tmc;->residualDis:I

    .line 496
    const/4 v3, 0x0

    const/4 v4, 0x0

    :goto_0
    if-ge v4, p2, :cond_1

    .line 497
    iget-object v5, p1, Lio/github/ybshayu/ns/data/DataHub$Tmc;->segs:[Lio/github/ybshayu/ns/data/DataHub$TmcSeg;

    aget-object v5, v5, v4

    .line 498
    mul-int/lit8 v2, v2, 0x1f

    iget v6, v5, Lio/github/ybshayu/ns/data/DataHub$TmcSeg;->status:I

    mul-int/lit8 v6, v6, 0x7

    add-int/2addr v2, v6

    iget v6, v5, Lio/github/ybshayu/ns/data/DataHub$TmcSeg;->percent:I

    mul-int/lit8 v6, v6, 0xd

    add-int/2addr v2, v6

    iget v5, v5, Lio/github/ybshayu/ns/data/DataHub$TmcSeg;->number:I

    add-int/2addr v2, v5

    .line 496
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 500
    :cond_1
    iget v4, p0, Lio/github/ybshayu/ns/ui/home/NavZone;->lastTmcHash:I

    if-ne v2, v4, :cond_2

    .line 501
    iget-object p1, p0, Lio/github/ybshayu/ns/ui/home/NavZone;->tmcBar:Lio/github/ybshayu/ns/ui/home/TmcBarView;

    invoke-virtual {p1, v3}, Lio/github/ybshayu/ns/ui/home/TmcBarView;->setVisibility(I)V

    .line 502
    return-void

    .line 504
    :cond_2
    iput v2, p0, Lio/github/ybshayu/ns/ui/home/NavZone;->lastTmcHash:I

    .line 505
    new-array v2, p2, [I

    .line 506
    new-array v4, p2, [F

    .line 507
    nop

    .line 508
    nop

    .line 509
    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    :goto_1
    if-ge v6, p2, :cond_5

    .line 510
    iget-object v9, p1, Lio/github/ybshayu/ns/data/DataHub$Tmc;->segs:[Lio/github/ybshayu/ns/data/DataHub$TmcSeg;

    aget-object v9, v9, v6

    .line 511
    iget v10, v9, Lio/github/ybshayu/ns/data/DataHub$TmcSeg;->status:I

    aput v10, v2, v6

    .line 512
    iget v10, v9, Lio/github/ybshayu/ns/data/DataHub$TmcSeg;->percent:I

    const/4 v11, 0x1

    if-lez v10, :cond_3

    iget v10, v9, Lio/github/ybshayu/ns/data/DataHub$TmcSeg;->percent:I

    goto :goto_2

    :cond_3
    iget v10, v9, Lio/github/ybshayu/ns/data/DataHub$TmcSeg;->distance:I

    invoke-static {v11, v10}, Ljava/lang/Math;->max(II)I

    move-result v10

    :goto_2
    int-to-float v10, v10

    aput v10, v4, v6

    .line 513
    aget v10, v4, v6

    add-float/2addr v7, v10

    .line 514
    iget v10, v9, Lio/github/ybshayu/ns/data/DataHub$TmcSeg;->status:I

    if-lt v10, v11, :cond_4

    iget v10, v9, Lio/github/ybshayu/ns/data/DataHub$TmcSeg;->status:I

    const/4 v11, 0x4

    if-gt v10, v11, :cond_4

    iget v10, v9, Lio/github/ybshayu/ns/data/DataHub$TmcSeg;->status:I

    if-le v10, v8, :cond_4

    iget v8, v9, Lio/github/ybshayu/ns/data/DataHub$TmcSeg;->status:I

    .line 509
    :cond_4
    add-int/lit8 v6, v6, 0x1

    goto :goto_1

    .line 516
    :cond_5
    cmpg-float p2, v7, v5

    if-gtz p2, :cond_6

    .line 517
    iget-object p1, p0, Lio/github/ybshayu/ns/ui/home/NavZone;->tmcBar:Lio/github/ybshayu/ns/ui/home/TmcBarView;

    invoke-virtual {p1}, Lio/github/ybshayu/ns/ui/home/TmcBarView;->hide()V

    .line 518
    iget-object p1, p0, Lio/github/ybshayu/ns/ui/home/NavZone;->tmcBar:Lio/github/ybshayu/ns/ui/home/TmcBarView;

    invoke-virtual {p1, v1}, Lio/github/ybshayu/ns/ui/home/TmcBarView;->setVisibility(I)V

    .line 519
    iput v0, p0, Lio/github/ybshayu/ns/ui/home/NavZone;->lastTmcHash:I

    .line 520
    return-void

    .line 522
    :cond_6
    iget-object p2, p0, Lio/github/ybshayu/ns/ui/home/NavZone;->tmcBar:Lio/github/ybshayu/ns/ui/home/TmcBarView;

    invoke-virtual {p2, v3}, Lio/github/ybshayu/ns/ui/home/TmcBarView;->setVisibility(I)V

    .line 523
    iget-object p2, p0, Lio/github/ybshayu/ns/ui/home/NavZone;->tmcBar:Lio/github/ybshayu/ns/ui/home/TmcBarView;

    iget p1, p1, Lio/github/ybshayu/ns/data/DataHub$Tmc;->residualDis:I

    invoke-static {v8, p1}, Lio/github/ybshayu/ns/ui/home/NavZone;->tmcTip(II)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, v2, v4, p1}, Lio/github/ybshayu/ns/ui/home/TmcBarView;->setSegments([I[FLjava/lang/String;)V

    .line 524
    return-void

    .line 489
    :cond_7
    :goto_3
    iget-object p1, p0, Lio/github/ybshayu/ns/ui/home/NavZone;->tmcBar:Lio/github/ybshayu/ns/ui/home/TmcBarView;

    invoke-virtual {p1}, Lio/github/ybshayu/ns/ui/home/TmcBarView;->hide()V

    .line 490
    iget-object p1, p0, Lio/github/ybshayu/ns/ui/home/NavZone;->tmcBar:Lio/github/ybshayu/ns/ui/home/TmcBarView;

    invoke-virtual {p1, v1}, Lio/github/ybshayu/ns/ui/home/TmcBarView;->setVisibility(I)V

    .line 491
    iput v0, p0, Lio/github/ybshayu/ns/ui/home/NavZone;->lastTmcHash:I

    .line 492
    return-void
.end method


# virtual methods
.method public setListener(Lio/github/ybshayu/ns/ui/home/NavZone$Listener;)V
    .locals 0

    .line 168
    iput-object p1, p0, Lio/github/ybshayu/ns/ui/home/NavZone;->listener:Lio/github/ybshayu/ns/ui/home/NavZone$Listener;

    .line 169
    return-void
.end method

.method public setTextLight(Z)V
    .locals 1

    .line 289
    iget-boolean v0, p0, Lio/github/ybshayu/ns/ui/home/NavZone;->textLight:Z

    if-ne p1, v0, :cond_0

    return-void

    .line 290
    :cond_0
    iput-boolean p1, p0, Lio/github/ybshayu/ns/ui/home/NavZone;->textLight:Z

    .line 291
    invoke-direct {p0}, Lio/github/ybshayu/ns/ui/home/NavZone;->applyTextTint()V

    .line 292
    return-void
.end method

.method public setUserEnabled(Z)V
    .locals 0

    .line 266
    iput-boolean p1, p0, Lio/github/ybshayu/ns/ui/home/NavZone;->userEnabled:Z

    .line 267
    if-nez p1, :cond_0

    invoke-direct {p0}, Lio/github/ybshayu/ns/ui/home/NavZone;->hideAll()V

    .line 268
    :cond_0
    return-void
.end method

.method public updateNav(Lio/github/ybshayu/ns/data/DataHub;)V
    .locals 13

    .line 185
    iget-boolean v0, p0, Lio/github/ybshayu/ns/ui/home/NavZone;->userEnabled:Z

    if-nez v0, :cond_0

    return-void

    .line 186
    :cond_0
    iget-object v0, p1, Lio/github/ybshayu/ns/data/DataHub;->guide:Lio/github/ybshayu/ns/data/DataHub$Guide;

    .line 187
    invoke-virtual {p1}, Lio/github/ybshayu/ns/data/DataHub;->navigating()Z

    move-result v1

    .line 190
    invoke-direct {p0, p1, v0}, Lio/github/ybshayu/ns/ui/home/NavZone;->navVisibility(Lio/github/ybshayu/ns/data/DataHub;Lio/github/ybshayu/ns/data/DataHub$Guide;)I

    move-result v2

    .line 191
    iget-object v3, p0, Lio/github/ybshayu/ns/ui/home/NavZone;->navStrip:Landroid/widget/LinearLayout;

    const/16 v4, 0x8

    const/4 v5, 0x0

    if-gez v2, :cond_1

    const/16 v6, 0x8

    goto :goto_0

    :cond_1
    const/4 v6, 0x0

    :goto_0
    invoke-virtual {v3, v6}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 192
    iget-object v3, p0, Lio/github/ybshayu/ns/ui/home/NavZone;->navStrip:Landroid/widget/LinearLayout;

    if-nez v2, :cond_2

    const v6, 0x3f333333    # 0.7f

    goto :goto_1

    :cond_2
    const/high16 v6, 0x3f800000    # 1.0f

    :goto_1
    invoke-virtual {v3, v6}, Landroid/widget/LinearLayout;->setAlpha(F)V

    .line 194
    const/16 v3, 0x9

    if-lez v2, :cond_e

    if-eqz v1, :cond_e

    .line 195
    iget v6, v0, Lio/github/ybshayu/ns/data/DataHub$Guide;->icon:I

    const/16 v7, 0xf

    if-ne v6, v7, :cond_3

    const/4 v6, 0x1

    goto :goto_2

    :cond_3
    const/4 v6, 0x0

    .line 196
    :goto_2
    iget v7, v0, Lio/github/ybshayu/ns/data/DataHub$Guide;->segRemainDis:I

    invoke-static {v7}, Lio/github/ybshayu/ns/ui/home/NavZone;->fmtDis(I)Ljava/lang/String;

    move-result-object v7

    .line 197
    const-string v8, "\u524d\u65b9 "

    const-string v9, ""

    if-eqz v6, :cond_5

    .line 198
    invoke-static {v3}, Lio/github/ybshayu/ns/ui/IconAssets;->hero(I)I

    move-result v3

    invoke-direct {p0, v3}, Lio/github/ybshayu/ns/ui/home/NavZone;->setNavIcon(I)V

    .line 199
    iget-object v3, p0, Lio/github/ybshayu/ns/ui/home/NavZone;->navAct:Landroid/widget/TextView;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "\u5373\u5c06\u5230\u8fbe "

    invoke-virtual {v6, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v10, v0, Lio/github/ybshayu/ns/data/DataHub$Guide;->nextRoad:Ljava/lang/String;

    invoke-static {v10}, Lio/github/ybshayu/ns/ui/home/NavZone;->n(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v6, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v3, v6}, Lio/github/ybshayu/ns/ui/Ui;->setText(Landroid/widget/TextView;Ljava/lang/CharSequence;)V

    .line 200
    iget-object v3, p0, Lio/github/ybshayu/ns/ui/home/NavZone;->navDist:Landroid/widget/TextView;

    invoke-virtual {v7}, Ljava/lang/String;->length()I

    move-result v6

    if-lez v6, :cond_4

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    :cond_4
    invoke-static {v3, v9}, Lio/github/ybshayu/ns/ui/Ui;->setText(Landroid/widget/TextView;Ljava/lang/CharSequence;)V

    goto/16 :goto_6

    .line 202
    :cond_5
    iget v3, v0, Lio/github/ybshayu/ns/data/DataHub$Guide;->newIcon:I

    if-ltz v3, :cond_6

    iget v3, v0, Lio/github/ybshayu/ns/data/DataHub$Guide;->newIcon:I

    goto :goto_3

    :cond_6
    iget v3, v0, Lio/github/ybshayu/ns/data/DataHub$Guide;->icon:I

    .line 203
    :goto_3
    iget v6, v0, Lio/github/ybshayu/ns/data/DataHub$Guide;->roundaboutNum:I

    invoke-static {v3, v6}, Lio/github/ybshayu/ns/ui/IconAssets;->roundabout(II)I

    move-result v6

    .line 204
    if-eqz v6, :cond_7

    .line 206
    iget v6, v0, Lio/github/ybshayu/ns/data/DataHub$Guide;->roundaboutNum:I

    .line 207
    invoke-direct {p0}, Lio/github/ybshayu/ns/ui/home/NavZone;->navIconSizePx()I

    move-result v10

    invoke-direct {p0}, Lio/github/ybshayu/ns/ui/home/NavZone;->navIconTint()I

    move-result v11

    .line 206
    invoke-static {v6, v10, v11}, Lio/github/ybshayu/ns/ui/RoundaboutPainter;->bitmap(III)Landroid/graphics/Bitmap;

    move-result-object v6

    invoke-direct {p0, v6}, Lio/github/ybshayu/ns/ui/home/NavZone;->setNavIconBitmap(Landroid/graphics/Bitmap;)V

    goto :goto_4

    .line 209
    :cond_7
    invoke-static {v3}, Lio/github/ybshayu/ns/ui/IconAssets;->hero(I)I

    move-result v6

    invoke-direct {p0, v6}, Lio/github/ybshayu/ns/ui/home/NavZone;->setNavIcon(I)V

    .line 211
    :goto_4
    iget v6, v0, Lio/github/ybshayu/ns/data/DataHub$Guide;->roundaboutNum:I

    invoke-static {v3, v6}, Lio/github/ybshayu/ns/ui/IconPaths;->roundaboutText(II)Ljava/lang/String;

    move-result-object v3

    .line 212
    iget-object v6, p0, Lio/github/ybshayu/ns/ui/home/NavZone;->navAct:Landroid/widget/TextView;

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    const-string v11, "\u8fdb\u5165 "

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v11, v0, Lio/github/ybshayu/ns/data/DataHub$Guide;->nextRoad:Ljava/lang/String;

    invoke-static {v11}, Lio/github/ybshayu/ns/ui/home/NavZone;->n(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v11

    const-string v12, " \u00b7 "

    if-lez v11, :cond_8

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v9, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    :cond_8
    invoke-virtual {v10, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v6, v3}, Lio/github/ybshayu/ns/ui/Ui;->setText(Landroid/widget/TextView;Ljava/lang/CharSequence;)V

    .line 213
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    .line 214
    invoke-virtual {v7}, Ljava/lang/String;->length()I

    move-result v6

    if-lez v6, :cond_9

    invoke-virtual {v3, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 215
    :cond_9
    iget-object v6, v0, Lio/github/ybshayu/ns/data/DataHub$Guide;->curRoad:Ljava/lang/String;

    invoke-static {v6}, Lio/github/ybshayu/ns/ui/home/NavZone;->n(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/String;->length()I

    move-result v6

    if-lez v6, :cond_b

    .line 216
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->length()I

    move-result v6

    if-lez v6, :cond_a

    invoke-virtual {v3, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 217
    :cond_a
    iget-object v6, v0, Lio/github/ybshayu/ns/data/DataHub$Guide;->curRoad:Ljava/lang/String;

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 219
    :cond_b
    iget-object v6, v0, Lio/github/ybshayu/ns/data/DataHub$Guide;->nextNextRoad:Ljava/lang/String;

    invoke-static {v6}, Lio/github/ybshayu/ns/ui/home/NavZone;->n(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/String;->length()I

    move-result v6

    if-lez v6, :cond_d

    .line 220
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->length()I

    move-result v6

    if-lez v6, :cond_c

    invoke-virtual {v3, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 221
    :cond_c
    const-string v6, "\u968f\u540e \u00b7 "

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v6, v0, Lio/github/ybshayu/ns/data/DataHub$Guide;->nextNextRoad:Ljava/lang/String;

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 223
    :cond_d
    iget-object v6, p0, Lio/github/ybshayu/ns/ui/home/NavZone;->navDist:Landroid/widget/TextView;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v6, v3}, Lio/github/ybshayu/ns/ui/Ui;->setText(Landroid/widget/TextView;Ljava/lang/CharSequence;)V

    goto :goto_6

    .line 225
    :cond_e
    if-lez v2, :cond_10

    .line 227
    invoke-virtual {v0}, Lio/github/ybshayu/ns/data/DataHub$Guide;->cruiseRoadFresh()Z

    move-result v6

    if-eqz v6, :cond_f

    iget-object v6, v0, Lio/github/ybshayu/ns/data/DataHub$Guide;->cruiseRoad:Ljava/lang/String;

    invoke-static {v6}, Lio/github/ybshayu/ns/ui/home/NavZone;->n(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/String;->length()I

    move-result v6

    if-lez v6, :cond_f

    .line 228
    iget-object v6, v0, Lio/github/ybshayu/ns/data/DataHub$Guide;->cruiseRoad:Ljava/lang/String;

    goto :goto_5

    :cond_f
    iget-object v6, v0, Lio/github/ybshayu/ns/data/DataHub$Guide;->curRoad:Ljava/lang/String;

    invoke-static {v6}, Lio/github/ybshayu/ns/ui/home/NavZone;->n(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    .line 229
    :goto_5
    invoke-virtual {v6}, Ljava/lang/String;->length()I

    move-result v7

    if-lez v7, :cond_11

    .line 230
    invoke-static {v3}, Lio/github/ybshayu/ns/ui/IconAssets;->hero(I)I

    move-result v3

    invoke-direct {p0, v3}, Lio/github/ybshayu/ns/ui/home/NavZone;->setNavIcon(I)V

    .line 231
    iget-object v3, p0, Lio/github/ybshayu/ns/ui/home/NavZone;->navAct:Landroid/widget/TextView;

    invoke-static {v3, v6}, Lio/github/ybshayu/ns/ui/Ui;->setText(Landroid/widget/TextView;Ljava/lang/CharSequence;)V

    .line 232
    iget-object v3, p0, Lio/github/ybshayu/ns/ui/home/NavZone;->navDist:Landroid/widget/TextView;

    const-string v6, "\u5de1\u822a\u4e2d"

    invoke-static {v3, v6}, Lio/github/ybshayu/ns/ui/Ui;->setText(Landroid/widget/TextView;Ljava/lang/CharSequence;)V

    goto :goto_7

    .line 225
    :cond_10
    :goto_6
    nop

    .line 236
    :cond_11
    :goto_7
    if-lez v2, :cond_13

    .line 237
    invoke-static {v0}, Lio/github/ybshayu/ns/ui/home/NavCard;->routeRemainText(Lio/github/ybshayu/ns/data/DataHub$Guide;)Ljava/lang/String;

    move-result-object v0

    .line 238
    iget-object v2, p0, Lio/github/ybshayu/ns/ui/home/NavZone;->navRemain:Landroid/widget/TextView;

    invoke-static {v2, v0}, Lio/github/ybshayu/ns/ui/Ui;->setText(Landroid/widget/TextView;Ljava/lang/CharSequence;)V

    .line 239
    iget-object v2, p0, Lio/github/ybshayu/ns/ui/home/NavZone;->navRemain:Landroid/widget/TextView;

    if-eqz v1, :cond_12

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_12

    const/4 v4, 0x0

    :cond_12
    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setVisibility(I)V

    .line 243
    :cond_13
    invoke-static {p1}, Lio/github/ybshayu/ns/ui/home/NavZone;->cameraTip(Lio/github/ybshayu/ns/data/DataHub;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lio/github/ybshayu/ns/ui/home/NavZone;->setInfoCard(Ljava/lang/String;)V

    .line 244
    invoke-direct {p0, p1}, Lio/github/ybshayu/ns/ui/home/NavZone;->updateLanes(Lio/github/ybshayu/ns/data/DataHub;)V

    .line 245
    invoke-direct {p0, p1}, Lio/github/ybshayu/ns/ui/home/NavZone;->updateLamp(Lio/github/ybshayu/ns/data/DataHub;)V

    .line 246
    invoke-direct {p0, p1, v1}, Lio/github/ybshayu/ns/ui/home/NavZone;->updateTmc(Lio/github/ybshayu/ns/data/DataHub;Z)V

    .line 247
    return-void
.end method
