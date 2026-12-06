.class public Lio/github/ybshayu/ns/ui/page/SettingsPage;
.super Lio/github/ybshayu/ns/ui/page/Page;
.source "SettingsPage.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lio/github/ybshayu/ns/ui/page/SettingsPage$Listener;
    }
.end annotation


# static fields
.field private static final SECTIONS:[[I

.field private static final SECTION_HINTS:[Ljava/lang/String;

.field private static final SECTION_NAMES:[Ljava/lang/String;

.field private static final SWATCHES:[I

.field private static final SWATCH_NAMES:[Ljava/lang/String;

.field private static final SW_COLS:I = 0x6

.field private static final SW_SIZE:I = 0x28


# instance fields
.field private changelogOverlay:Landroid/view/View;

.field private cityOverlay:Landroid/widget/FrameLayout;

.field private final curLabel:[[Landroid/widget/TextView;

.field private diagOverlay:Lio/github/ybshayu/ns/ui/page/NetDiagOverlay;

.field private final dotGrid:[[Landroid/view/View;

.field private healthAmap:Landroid/widget/TextView;

.field private healthBinder:[Landroid/widget/TextView;

.field private healthGps:Landroid/widget/TextView;

.field private healthLog:Landroid/widget/TextView;

.field private healthNet:Landroid/widget/TextView;

.field private final healthRefresh:Ljava/lang/Runnable;

.field private healthWeather:Landroid/widget/TextView;

.field private listener:Lio/github/ybshayu/ns/ui/page/SettingsPage$Listener;

.field private prefs:Lio/github/ybshayu/ns/data/Prefs;

.field private final switches:[Landroid/view/View;

.field private weaDesc:Landroid/widget/TextView;


# direct methods
.method static constructor <clinit>()V
    .locals 7

    .line 52
    const/16 v0, 0x1b

    new-array v1, v0, [I

    fill-array-data v1, :array_0

    sput-object v1, Lio/github/ybshayu/ns/ui/page/SettingsPage;->SWATCHES:[I

    .line 60
    new-array v0, v0, [Ljava/lang/String;

    const-string v1, "\u9ed8\u8ba4"

    const/4 v2, 0x0

    aput-object v1, v0, v2

    const-string v1, "\u767d"

    const/4 v3, 0x1

    aput-object v1, v0, v3

    const-string v1, "\u6d45\u767d"

    const/4 v4, 0x2

    aput-object v1, v0, v4

    const-string v1, "\u94f6\u7070"

    const/4 v5, 0x3

    aput-object v1, v0, v5

    const/4 v1, 0x4

    const-string v6, "\u7070"

    aput-object v6, v0, v1

    const/4 v1, 0x5

    const-string v6, "\u6df1\u7070"

    aput-object v6, v0, v1

    const/4 v1, 0x6

    const-string v6, "\u58a8\u9ed1"

    aput-object v6, v0, v1

    const/4 v1, 0x7

    const-string v6, "\u7ea2"

    aput-object v6, v0, v1

    const/16 v1, 0x8

    const-string v6, "\u6df1\u7ea2"

    aput-object v6, v0, v1

    const/16 v1, 0x9

    const-string v6, "\u6a59"

    aput-object v6, v0, v1

    const/16 v1, 0xa

    const-string v6, "\u7425\u73c0"

    aput-object v6, v0, v1

    const/16 v1, 0xb

    const-string v6, "\u9ec4"

    aput-object v6, v0, v1

    const/16 v1, 0xc

    const-string v6, "\u7eff"

    aput-object v6, v0, v1

    const/16 v1, 0xd

    const-string v6, "\u6df1\u7eff"

    aput-object v6, v0, v1

    const/16 v1, 0xe

    const-string v6, "\u9752"

    aput-object v6, v0, v1

    const/16 v1, 0xf

    const-string v6, "\u8584\u8377"

    aput-object v6, v0, v1

    const/16 v1, 0x10

    const-string v6, "\u5929\u84dd"

    aput-object v6, v0, v1

    const/16 v1, 0x11

    const-string v6, "\u6de1\u84dd"

    aput-object v6, v0, v1

    const/16 v1, 0x12

    const-string v6, "\u84dd"

    aput-object v6, v0, v1

    const/16 v1, 0x13

    const-string v6, "\u975b\u84dd"

    aput-object v6, v0, v1

    const/16 v1, 0x14

    const-string v6, "\u7d2b"

    aput-object v6, v0, v1

    const/16 v1, 0x15

    const-string v6, "\u6de1\u7d2b"

    aput-object v6, v0, v1

    const/16 v1, 0x16

    const-string v6, "\u6df1\u7d2b"

    aput-object v6, v0, v1

    const/16 v1, 0x17

    const-string v6, "\u7c89"

    aput-object v6, v0, v1

    const/16 v1, 0x18

    const-string v6, "\u73ab\u7ea2"

    aput-object v6, v0, v1

    const/16 v1, 0x19

    const-string v6, "\u68d5"

    aput-object v6, v0, v1

    const/16 v1, 0x1a

    const-string v6, "\u7c73"

    aput-object v6, v0, v1

    sput-object v0, Lio/github/ybshayu/ns/ui/page/SettingsPage;->SWATCH_NAMES:[Ljava/lang/String;

    .line 74
    new-array v0, v5, [[I

    new-array v1, v4, [I

    fill-array-data v1, :array_1

    aput-object v1, v0, v2

    new-array v1, v4, [I

    fill-array-data v1, :array_2

    aput-object v1, v0, v3

    new-array v1, v4, [I

    fill-array-data v1, :array_3

    aput-object v1, v0, v4

    sput-object v0, Lio/github/ybshayu/ns/ui/page/SettingsPage;->SECTIONS:[[I

    .line 79
    new-array v0, v5, [Ljava/lang/String;

    const-string v1, "\u5361\u7247\u5e95\u8272"

    aput-object v1, v0, v2

    const-string v1, "\u666e\u901a\u8f66\u9053\u7bad\u5934"

    aput-object v1, v0, v3

    const-string v1, "\u63a8\u8350\u8f66\u9053\u7bad\u5934"

    aput-object v1, v0, v4

    sput-object v0, Lio/github/ybshayu/ns/ui/page/SettingsPage;->SECTION_NAMES:[Ljava/lang/String;

    .line 82
    new-array v0, v5, [Ljava/lang/String;

    const-string v1, "\u5e95\u90e8\u4e09\u5f20\u5361\u4e0e Dock"

    aput-object v1, v0, v2

    const-string v1, "\u8f66\u9053\u6761\u91cc\u666e\u901a\u7bad\u5934"

    aput-object v1, v0, v3

    const-string v1, "\u5bfc\u822a\u65f6\u63a8\u8350\u7684\u90a3\u6761\u8f66\u9053"

    aput-object v1, v0, v4

    sput-object v0, Lio/github/ybshayu/ns/ui/page/SettingsPage;->SECTION_HINTS:[Ljava/lang/String;

    return-void

    nop

    :array_0
    .array-data 4
        0x0
        -0x1
        -0xd0904
        -0x2a241d
        -0x655a4f
        -0xa29484
        -0xe8dfd4
        -0xada9
        -0x39d7d8
        -0x60bd
        -0x4fe0
        -0x2ab3
        -0xd1308c
        -0xe05fa4
        -0xb22f3c
        -0x580c30
        -0xb03c09
        -0x602701
        -0xd19410
        -0xa48301
        -0x4c6225
        -0x263701
        -0x85c010
        -0xb704f
        -0x9463
        -0x4b8900
        -0xa1938
    .end array-data

    :array_1
    .array-data 4
        0x4
        0x5
    .end array-data

    :array_2
    .array-data 4
        0x6
        0x7
    .end array-data

    :array_3
    .array-data 4
        0x8
        0x9
    .end array-data
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 37

    .line 108
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    const-string v2, "\u8bbe\u7f6e"

    const-string v3, "\u684c\u9762\u8bbe\u7f6e \u00b7 \u7cfb\u7edf\u8bbe\u7f6e\u8d70\u539f\u8f66\u5e94\u7528"

    invoke-direct {v0, v1, v2, v3}, Lio/github/ybshayu/ns/ui/page/Page;-><init>(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    .line 49
    const/4 v2, 0x3

    new-array v2, v2, [Landroid/view/View;

    iput-object v2, v0, Lio/github/ybshayu/ns/ui/page/SettingsPage;->switches:[Landroid/view/View;

    .line 89
    sget-object v2, Lio/github/ybshayu/ns/ui/page/SettingsPage;->SECTIONS:[[I

    array-length v2, v2

    const/4 v3, 0x2

    new-array v4, v3, [I

    const/4 v5, 0x1

    aput v3, v4, v5

    const/4 v6, 0x0

    aput v2, v4, v6

    const-class v2, Landroid/view/View;

    invoke-static {v2, v4}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [[Landroid/view/View;

    iput-object v2, v0, Lio/github/ybshayu/ns/ui/page/SettingsPage;->dotGrid:[[Landroid/view/View;

    .line 90
    sget-object v2, Lio/github/ybshayu/ns/ui/page/SettingsPage;->SECTIONS:[[I

    array-length v2, v2

    new-array v4, v3, [I

    aput v3, v4, v5

    aput v2, v4, v6

    const-class v2, Landroid/widget/TextView;

    invoke-static {v2, v4}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [[Landroid/widget/TextView;

    iput-object v2, v0, Lio/github/ybshayu/ns/ui/page/SettingsPage;->curLabel:[[Landroid/widget/TextView;

    .line 100
    new-instance v2, Lio/github/ybshayu/ns/ui/page/SettingsPage$1;

    invoke-direct {v2, v0}, Lio/github/ybshayu/ns/ui/page/SettingsPage$1;-><init>(Lio/github/ybshayu/ns/ui/page/SettingsPage;)V

    iput-object v2, v0, Lio/github/ybshayu/ns/ui/page/SettingsPage;->healthRefresh:Ljava/lang/Runnable;

    .line 110
    invoke-static/range {p1 .. p1}, Lio/github/ybshayu/ns/ui/Ui;->row(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v2

    .line 111
    iget-object v4, v0, Lio/github/ybshayu/ns/ui/page/SettingsPage;->body:Landroid/widget/LinearLayout;

    const/4 v7, -0x1

    const/high16 v8, 0x3f800000    # 1.0f

    invoke-static {v7, v6, v8}, Lio/github/ybshayu/ns/ui/Ui;->lp(IIF)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v8

    invoke-virtual {v4, v2, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 114
    new-instance v4, Landroid/widget/ScrollView;

    invoke-direct {v4, v1}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    .line 115
    invoke-virtual {v4, v6}, Landroid/widget/ScrollView;->setVerticalScrollBarEnabled(Z)V

    .line 116
    invoke-virtual {v4, v3}, Landroid/widget/ScrollView;->setOverScrollMode(I)V

    .line 117
    invoke-static/range {p1 .. p1}, Lio/github/ybshayu/ns/ui/Ui;->col(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v8

    .line 119
    const/16 v9, 0x12

    invoke-virtual {v8, v6, v6, v6, v9}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 120
    new-instance v10, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v11, -0x2

    invoke-direct {v10, v7, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v4, v8, v10}, Landroid/widget/ScrollView;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 122
    const/4 v12, 0x0

    const/4 v13, -0x1

    const/high16 v14, 0x3f800000    # 1.0f

    const/4 v15, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x8

    const/16 v18, 0x0

    invoke-static/range {v12 .. v18}, Lio/github/ybshayu/ns/ui/Ui;->lpm(IIFIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v10

    invoke-virtual {v2, v4, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 125
    invoke-virtual/range {p0 .. p1}, Lio/github/ybshayu/ns/ui/page/SettingsPage;->panel(Landroid/content/Context;)Landroid/widget/FrameLayout;

    move-result-object v4

    .line 126
    invoke-static/range {p1 .. p1}, Lio/github/ybshayu/ns/ui/Ui;->col(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v10

    .line 127
    new-instance v12, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v12, v7, v11}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v4, v10, v12}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 129
    invoke-static {v7, v11}, Lio/github/ybshayu/ns/ui/Ui;->lp(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v12

    invoke-virtual {v8, v4, v12}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 131
    const-string v4, "\u684c\u9762"

    invoke-virtual {v0, v1, v4}, Lio/github/ybshayu/ns/ui/page/SettingsPage;->panelTitle(Landroid/content/Context;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v4

    invoke-virtual {v10, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 136
    const-string v4, "\u5bfc\u822a\u65f6\u538b\u6697\u58c1\u7eb8"

    const-string v12, "\u5bfc\u822a\u4e2d\u964d\u4f4e\u58c1\u7eb8\u4eae\u5ea6"

    invoke-direct {v0, v1, v6, v4, v12}, Lio/github/ybshayu/ns/ui/page/SettingsPage;->rowToggle(Landroid/content/Context;ILjava/lang/String;Ljava/lang/String;)Landroid/view/View;

    move-result-object v4

    .line 137
    invoke-static {v7, v11}, Lio/github/ybshayu/ns/ui/Ui;->lp(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v12

    .line 136
    invoke-virtual {v10, v4, v12}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 138
    const-string v4, "\u5361\u7247\u9875\u663e\u793a\u5bfc\u822a\u4fe1\u606f"

    const-string v12, "\u5bfc\u822a\u6761 \u00b7 \u7ea2\u7eff\u706f \u00b7 \u8f66\u9053 \u00b7 \u8def\u51b5 \u00b7 \u7535\u5b50\u773c"

    invoke-direct {v0, v1, v5, v4, v12}, Lio/github/ybshayu/ns/ui/page/SettingsPage;->rowToggle(Landroid/content/Context;ILjava/lang/String;Ljava/lang/String;)Landroid/view/View;

    move-result-object v4

    .line 139
    invoke-static {v7, v11}, Lio/github/ybshayu/ns/ui/Ui;->lp(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v12

    .line 138
    invoke-virtual {v10, v4, v12}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 140
    const-string v4, "\u4fe1\u606f\u9875\u663e\u793a\u5bfc\u822a\u4fe1\u606f"

    const-string v12, "\u540c\u4e0a\uff0c\u53ea\u5f71\u54cd\u4fe1\u606f\u9875"

    invoke-direct {v0, v1, v3, v4, v12}, Lio/github/ybshayu/ns/ui/page/SettingsPage;->rowToggle(Landroid/content/Context;ILjava/lang/String;Ljava/lang/String;)Landroid/view/View;

    move-result-object v4

    .line 141
    invoke-static {v7, v11}, Lio/github/ybshayu/ns/ui/Ui;->lp(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v12

    .line 140
    invoke-virtual {v10, v4, v12}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 142
    const-string v4, "\u573a\u666f\u52a9\u624b"

    const-string v12, "\u4e0a\u8f66\u6b22\u8fce \u00b7 \u4e0b\u73ed\u56de\u5bb6\u2026"

    invoke-direct {v0, v1, v4, v12, v5}, Lio/github/ybshayu/ns/ui/page/SettingsPage;->link(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;I)Landroid/view/View;

    move-result-object v4

    invoke-virtual {v10, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 143
    const-string v4, "\u58c1\u7eb8"

    const-string v12, "\u663c\u591c\u53cc\u69fd \u00b7 U \u76d8\u5bfc\u5165"

    invoke-direct {v0, v1, v4, v12, v3}, Lio/github/ybshayu/ns/ui/page/SettingsPage;->link(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;I)Landroid/view/View;

    move-result-object v4

    invoke-virtual {v10, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 144
    invoke-direct/range {p0 .. p1}, Lio/github/ybshayu/ns/ui/page/SettingsPage;->weatherRow(Landroid/content/Context;)Landroid/view/View;

    move-result-object v4

    invoke-virtual {v10, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 147
    invoke-virtual/range {p0 .. p1}, Lio/github/ybshayu/ns/ui/page/SettingsPage;->panel(Landroid/content/Context;)Landroid/widget/FrameLayout;

    move-result-object v4

    .line 148
    invoke-static/range {p1 .. p1}, Lio/github/ybshayu/ns/ui/Ui;->col(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v10

    .line 149
    new-instance v12, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v12, v7, v11}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v4, v10, v12}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 151
    const/4 v14, -0x2

    const/4 v15, 0x0

    const/16 v17, 0xe

    const/16 v19, 0x0

    invoke-static/range {v13 .. v19}, Lio/github/ybshayu/ns/ui/Ui;->lpm(IIFIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v12

    invoke-virtual {v8, v4, v12}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 153
    const-string v4, "\u98de\u884c\u65e5\u5fd7"

    invoke-virtual {v0, v1, v4}, Lio/github/ybshayu/ns/ui/page/SettingsPage;->panelTitle(Landroid/content/Context;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v12

    invoke-virtual {v10, v12}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 154
    invoke-virtual/range {p1 .. p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v12

    invoke-static {v12}, Lio/github/ybshayu/ns/diag/FlightLog;->get(Landroid/content/Context;)Lio/github/ybshayu/ns/diag/FlightLog;

    move-result-object v12

    .line 155
    const-string v13, ""

    const/high16 v14, 0x41600000    # 14.0f

    const v15, -0xd0a07

    invoke-static {v1, v13, v14, v15, v5}, Lio/github/ybshayu/ns/ui/Ui;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v13

    .line 156
    invoke-static {}, Lio/github/ybshayu/ns/ui/Ui;->chip()Landroid/graphics/drawable/GradientDrawable;

    move-result-object v3

    invoke-virtual {v13, v3}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 157
    const/16 v3, 0xb

    invoke-virtual {v13, v9, v3, v9, v3}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 158
    const/16 v3, 0x11

    invoke-virtual {v13, v3}, Landroid/widget/TextView;->setGravity(I)V

    .line 159
    invoke-static {v12}, Lio/github/ybshayu/ns/ui/page/SettingsPage;->logLabel(Lio/github/ybshayu/ns/diag/FlightLog;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v13, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 160
    new-instance v3, Lio/github/ybshayu/ns/ui/page/SettingsPage$2;

    invoke-direct {v3, v0, v12, v13}, Lio/github/ybshayu/ns/ui/page/SettingsPage$2;-><init>(Lio/github/ybshayu/ns/ui/page/SettingsPage;Lio/github/ybshayu/ns/diag/FlightLog;Landroid/widget/TextView;)V

    invoke-virtual {v13, v3}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 170
    const/16 v19, -0x1

    const/16 v20, -0x2

    const/16 v21, 0x0

    const/16 v22, 0x0

    const/16 v23, 0xa

    const/16 v24, 0x0

    const/16 v25, 0x0

    invoke-static/range {v19 .. v25}, Lio/github/ybshayu/ns/ui/Ui;->lpm(IIFIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v3

    invoke-virtual {v10, v13, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 178
    invoke-static/range {p1 .. p1}, Lio/github/ybshayu/ns/ui/Ui;->row(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v3

    .line 179
    const/16 v13, 0x10

    invoke-virtual {v3, v13}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 180
    const-string v13, "\u7acb\u5373\u6e05\u7406\u5168\u90e8\u65e5\u5fd7"

    const/high16 v9, 0x41500000    # 13.0f

    invoke-static {v1, v13, v9, v15, v6}, Lio/github/ybshayu/ns/ui/Ui;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v9

    .line 181
    const/high16 v13, 0x41400000    # 12.0f

    const v5, 0xfffffff

    const v14, 0x28ffffff

    invoke-static {v13, v5, v14}, Lio/github/ybshayu/ns/ui/Ui;->glass(FII)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v5

    invoke-virtual {v9, v5}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 182
    const/16 v5, 0xe

    const/16 v14, 0x8

    invoke-virtual {v9, v5, v14, v5, v14}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 183
    new-instance v14, Lio/github/ybshayu/ns/ui/page/SettingsPage$3;

    invoke-direct {v14, v0, v12}, Lio/github/ybshayu/ns/ui/page/SettingsPage$3;-><init>(Lio/github/ybshayu/ns/ui/page/SettingsPage;Lio/github/ybshayu/ns/diag/FlightLog;)V

    invoke-virtual {v9, v14}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 189
    invoke-virtual {v3, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 190
    const-string v9, "\u9ed8\u8ba4\u5173\u95ed\uff0c\u6392\u67e5\u95ee\u9898\u65f6\u518d\u6253\u5f00"

    const/high16 v12, 0x41300000    # 11.0f

    invoke-static {v1, v9, v12, v15, v6}, Lio/github/ybshayu/ns/ui/Ui;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v9

    .line 191
    const v14, 0x3ee66666    # 0.45f

    invoke-virtual {v9, v14}, Landroid/widget/TextView;->setAlpha(F)V

    .line 192
    const/16 v23, 0x0

    const/16 v24, -0x2

    const/high16 v25, 0x3f800000    # 1.0f

    const/16 v26, 0xe

    const/16 v27, 0x0

    const/16 v28, 0x0

    const/16 v29, 0x0

    invoke-static/range {v23 .. v29}, Lio/github/ybshayu/ns/ui/Ui;->lpm(IIFIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v5

    invoke-virtual {v3, v9, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 193
    const/16 v23, -0x1

    const/16 v25, 0x0

    const/16 v26, 0x0

    const/16 v27, 0xa

    invoke-static/range {v23 .. v29}, Lio/github/ybshayu/ns/ui/Ui;->lpm(IIFIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v5

    invoke-virtual {v10, v3, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 195
    const-string v3, "\u65e5\u5fd7\u4f4d\u7f6e\uff1aU \u76d8 / nisalog / log-<\u65e5\u671f>.txt\uff0814 \u5929\u81ea\u52a8\u6e05\u7406\uff09"

    invoke-static {v1, v3, v12, v15, v6}, Lio/github/ybshayu/ns/ui/Ui;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v3

    .line 197
    const v5, 0x3ecccccd    # 0.4f

    invoke-virtual {v3, v5}, Landroid/widget/TextView;->setAlpha(F)V

    .line 198
    const/4 v5, 0x0

    const/high16 v9, 0x3fc00000    # 1.5f

    invoke-virtual {v3, v5, v9}, Landroid/widget/TextView;->setLineSpacing(FF)V

    .line 199
    const/16 v27, 0x8

    invoke-static/range {v23 .. v29}, Lio/github/ybshayu/ns/ui/Ui;->lpm(IIFIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v5

    invoke-virtual {v10, v3, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 205
    invoke-virtual/range {p0 .. p1}, Lio/github/ybshayu/ns/ui/page/SettingsPage;->panel(Landroid/content/Context;)Landroid/widget/FrameLayout;

    move-result-object v3

    .line 206
    invoke-static/range {p1 .. p1}, Lio/github/ybshayu/ns/ui/Ui;->col(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v5

    .line 207
    new-instance v10, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v10, v7, v11}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v3, v5, v10}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 209
    const/16 v27, 0xe

    invoke-static/range {v23 .. v29}, Lio/github/ybshayu/ns/ui/Ui;->lpm(IIFIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v10

    invoke-virtual {v8, v3, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 211
    const-string v3, "\u7cfb\u7edf\u81ea\u68c0"

    invoke-virtual {v0, v1, v3}, Lio/github/ybshayu/ns/ui/page/SettingsPage;->panelTitle(Landroid/content/Context;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v3

    invoke-virtual {v5, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 212
    sget-object v3, Lio/github/ybshayu/ns/data/Health;->BINDERS:[Lio/github/ybshayu/ns/data/Health$Item;

    array-length v3, v3

    new-array v3, v3, [Landroid/widget/TextView;

    iput-object v3, v0, Lio/github/ybshayu/ns/ui/page/SettingsPage;->healthBinder:[Landroid/widget/TextView;

    .line 213
    const/4 v3, 0x0

    :goto_0
    sget-object v10, Lio/github/ybshayu/ns/data/Health;->BINDERS:[Lio/github/ybshayu/ns/data/Health$Item;

    array-length v10, v10

    if-ge v3, v10, :cond_0

    .line 214
    iget-object v10, v0, Lio/github/ybshayu/ns/ui/page/SettingsPage;->healthBinder:[Landroid/widget/TextView;

    sget-object v23, Lio/github/ybshayu/ns/data/Health;->BINDERS:[Lio/github/ybshayu/ns/data/Health$Item;

    aget-object v9, v23, v3

    iget-object v9, v9, Lio/github/ybshayu/ns/data/Health$Item;->label:Ljava/lang/String;

    invoke-direct {v0, v1, v5, v9}, Lio/github/ybshayu/ns/ui/page/SettingsPage;->healthRow(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v9

    aput-object v9, v10, v3

    .line 213
    add-int/lit8 v3, v3, 0x1

    const/high16 v9, 0x3fc00000    # 1.5f

    goto :goto_0

    .line 216
    :cond_0
    const-string v3, "\u9ad8\u5fb7\u5bfc\u822a"

    invoke-direct {v0, v1, v5, v3}, Lio/github/ybshayu/ns/ui/page/SettingsPage;->healthRow(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v3

    iput-object v3, v0, Lio/github/ybshayu/ns/ui/page/SettingsPage;->healthAmap:Landroid/widget/TextView;

    .line 217
    const-string v3, "\u5929\u6c14"

    invoke-direct {v0, v1, v5, v3}, Lio/github/ybshayu/ns/ui/page/SettingsPage;->healthRow(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v3

    iput-object v3, v0, Lio/github/ybshayu/ns/ui/page/SettingsPage;->healthWeather:Landroid/widget/TextView;

    .line 218
    const-string v3, "\u7f51\u7edc"

    invoke-direct {v0, v1, v5, v3}, Lio/github/ybshayu/ns/ui/page/SettingsPage;->healthRow(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v3

    iput-object v3, v0, Lio/github/ybshayu/ns/ui/page/SettingsPage;->healthNet:Landroid/widget/TextView;

    .line 219
    const-string v3, "\u5b9a\u4f4d"

    invoke-direct {v0, v1, v5, v3}, Lio/github/ybshayu/ns/ui/page/SettingsPage;->healthRow(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v3

    iput-object v3, v0, Lio/github/ybshayu/ns/ui/page/SettingsPage;->healthGps:Landroid/widget/TextView;

    .line 220
    invoke-direct {v0, v1, v5, v4}, Lio/github/ybshayu/ns/ui/page/SettingsPage;->healthRow(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v3

    iput-object v3, v0, Lio/github/ybshayu/ns/ui/page/SettingsPage;->healthLog:Landroid/widget/TextView;

    .line 222
    const v3, -0x615748

    const-string v4, "\u6bcf 30 \u79d2\u81ea\u52a8\u5de1\u68c0\uff0c\u670d\u52a1\u91cd\u542f\u540e\u4f1a\u81ea\u52a8\u91cd\u8fde"

    invoke-static {v1, v4, v12, v3, v6}, Lio/github/ybshayu/ns/ui/Ui;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v3

    .line 224
    invoke-virtual {v3, v14}, Landroid/widget/TextView;->setAlpha(F)V

    .line 225
    const/16 v30, -0x1

    const/16 v31, -0x2

    const/16 v32, 0x0

    const/16 v33, 0x0

    const/16 v34, 0xa

    const/16 v35, 0x0

    const/16 v36, 0x0

    invoke-static/range {v30 .. v36}, Lio/github/ybshayu/ns/ui/Ui;->lpm(IIFIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v4

    invoke-virtual {v5, v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 228
    invoke-direct/range {p0 .. p0}, Lio/github/ybshayu/ns/ui/page/SettingsPage;->refreshHealth()V

    .line 229
    iget-object v3, v0, Lio/github/ybshayu/ns/ui/page/SettingsPage;->healthRefresh:Ljava/lang/Runnable;

    const-wide/16 v4, 0x7d0

    invoke-virtual {v0, v3, v4, v5}, Lio/github/ybshayu/ns/ui/page/SettingsPage;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 232
    invoke-virtual/range {p0 .. p1}, Lio/github/ybshayu/ns/ui/page/SettingsPage;->panel(Landroid/content/Context;)Landroid/widget/FrameLayout;

    move-result-object v3

    .line 233
    invoke-static/range {p1 .. p1}, Lio/github/ybshayu/ns/ui/Ui;->col(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v4

    .line 234
    new-instance v5, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v5, v7, v7}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v3, v4, v5}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 236
    const/16 v34, 0xe

    invoke-static/range {v30 .. v36}, Lio/github/ybshayu/ns/ui/Ui;->lpm(IIFIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v5

    invoke-virtual {v8, v3, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 238
    const-string v3, "\u7cfb\u7edf\u8bbe\u7f6e\uff08\u539f\u8f66\uff09"

    invoke-virtual {v0, v1, v3}, Lio/github/ybshayu/ns/ui/page/SettingsPage;->panelTitle(Landroid/content/Context;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v3

    invoke-virtual {v4, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 239
    const-string v3, "WLAN / \u70ed\u70b9"

    const-string v5, "Wi-Fi \u5217\u8868 \u00b7 TCU \u70ed\u70b9"

    const-string v9, "android.settings.WIFI_SETTINGS"

    invoke-direct {v0, v1, v3, v5, v9}, Lio/github/ybshayu/ns/ui/page/SettingsPage;->sys(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/view/View;

    move-result-object v3

    invoke-virtual {v4, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 240
    const-string v3, "\u84dd\u7259"

    const-string v5, "\u914d\u5bf9 \u00b7 \u8fde\u63a5/\u65ad\u5f00"

    const-string v9, "android.settings.BLUETOOTH_SETTINGS"

    invoke-direct {v0, v1, v3, v5, v9}, Lio/github/ybshayu/ns/ui/page/SettingsPage;->sys(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/view/View;

    move-result-object v3

    invoke-virtual {v4, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 241
    const-string v3, "\u663e\u793a"

    const-string v5, "\u4eae\u5ea6 \u00b7 \u81ea\u52a8\u80cc\u5149 \u00b7 \u58c1\u7eb8"

    const-string v9, "android.settings.DISPLAY_SETTINGS"

    invoke-direct {v0, v1, v3, v5, v9}, Lio/github/ybshayu/ns/ui/page/SettingsPage;->sys(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/view/View;

    move-result-object v3

    invoke-virtual {v4, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 242
    const-string v3, "\u58f0\u97f3"

    const-string v5, "5 \u79cd\u97f3\u91cf \u00b7 \u968f\u901f\u97f3\u91cf"

    const-string v9, "android.settings.SOUND_SETTINGS"

    invoke-direct {v0, v1, v3, v5, v9}, Lio/github/ybshayu/ns/ui/page/SettingsPage;->sys(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/view/View;

    move-result-object v3

    invoke-virtual {v4, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 243
    const-string v3, "\u65f6\u95f4"

    const-string v5, "GPS \u81ea\u52a8\u5bf9\u65f6"

    const-string v9, "android.settings.DATE_SETTINGS"

    invoke-direct {v0, v1, v3, v5, v9}, Lio/github/ybshayu/ns/ui/page/SettingsPage;->sys(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/view/View;

    move-result-object v3

    invoke-virtual {v4, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 244
    const/4 v3, 0x0

    const-string v5, "\u884c\u8f66\u89c6\u9891"

    const-string v9, "\u9700\u514d\u8d23\u786e\u8ba4"

    invoke-direct {v0, v1, v5, v9, v3}, Lio/github/ybshayu/ns/ui/page/SettingsPage;->sys(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/view/View;

    move-result-object v3

    invoke-virtual {v4, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 247
    invoke-virtual/range {p0 .. p1}, Lio/github/ybshayu/ns/ui/page/SettingsPage;->panel(Landroid/content/Context;)Landroid/widget/FrameLayout;

    move-result-object v3

    .line 248
    invoke-static/range {p1 .. p1}, Lio/github/ybshayu/ns/ui/Ui;->col(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v4

    .line 249
    new-instance v5, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v5, v7, v11}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v3, v4, v5}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 251
    invoke-static/range {v30 .. v36}, Lio/github/ybshayu/ns/ui/Ui;->lpm(IIFIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v5

    invoke-virtual {v8, v3, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 253
    const-string v3, "\u5173\u4e8e"

    invoke-virtual {v0, v1, v3}, Lio/github/ybshayu/ns/ui/page/SettingsPage;->panelTitle(Landroid/content/Context;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v3

    invoke-virtual {v4, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 254
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "v"

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-direct/range {p0 .. p0}, Lio/github/ybshayu/ns/ui/page/SettingsPage;->appVersionName()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, " ("

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-direct/range {p0 .. p0}, Lio/github/ybshayu/ns/ui/page/SettingsPage;->appVersionCode()I

    move-result v5

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v5, ")"

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const-string v5, "\u7248\u672c"

    invoke-virtual {v0, v1, v5, v3, v15}, Lio/github/ybshayu/ns/ui/page/SettingsPage;->prow(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;I)Landroid/view/View;

    move-result-object v3

    .line 255
    invoke-static {v7, v11}, Lio/github/ybshayu/ns/ui/Ui;->lp(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v5

    .line 254
    invoke-virtual {v4, v3, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 256
    const-string v3, "\u67e5\u770b\u66f4\u65b0\u8bb0\u5f55"

    const/high16 v5, 0x41600000    # 14.0f

    const/4 v8, 0x1

    invoke-static {v1, v3, v5, v15, v8}, Lio/github/ybshayu/ns/ui/Ui;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v3

    .line 257
    invoke-static {}, Lio/github/ybshayu/ns/ui/Ui;->chip()Landroid/graphics/drawable/GradientDrawable;

    move-result-object v5

    invoke-virtual {v3, v5}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 258
    const/16 v5, 0xb

    const/16 v8, 0x12

    invoke-virtual {v3, v8, v5, v8, v5}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 259
    const/16 v5, 0x11

    invoke-virtual {v3, v5}, Landroid/widget/TextView;->setGravity(I)V

    .line 260
    new-instance v5, Lio/github/ybshayu/ns/ui/page/SettingsPage$4;

    invoke-direct {v5, v0}, Lio/github/ybshayu/ns/ui/page/SettingsPage$4;-><init>(Lio/github/ybshayu/ns/ui/page/SettingsPage;)V

    invoke-virtual {v3, v5}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 265
    const/16 v34, 0xa

    invoke-static/range {v30 .. v36}, Lio/github/ybshayu/ns/ui/Ui;->lpm(IIFIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v5

    invoke-virtual {v4, v3, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 266
    const-string v3, "\u66f4\u65b0\u8bb0\u5f55\u5df2\u6253\u5305\u5728 APK \u5185\uff0c\u79bb\u7ebf\u53ef\u770b"

    invoke-static {v1, v3, v12, v15, v6}, Lio/github/ybshayu/ns/ui/Ui;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v3

    .line 268
    invoke-virtual {v3, v14}, Landroid/widget/TextView;->setAlpha(F)V

    .line 269
    invoke-static {v7, v11}, Lio/github/ybshayu/ns/ui/Ui;->lp(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v5

    invoke-virtual {v4, v3, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 272
    new-instance v3, Landroid/widget/ScrollView;

    invoke-direct {v3, v1}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    .line 273
    invoke-virtual {v3, v6}, Landroid/widget/ScrollView;->setVerticalScrollBarEnabled(Z)V

    .line 274
    const/4 v4, 0x2

    invoke-virtual {v3, v4}, Landroid/widget/ScrollView;->setOverScrollMode(I)V

    .line 275
    invoke-static/range {p1 .. p1}, Lio/github/ybshayu/ns/ui/Ui;->col(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v4

    .line 277
    const/16 v5, 0x12

    invoke-virtual {v4, v6, v6, v6, v5}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 278
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v5, v7, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v3, v4, v5}, Landroid/widget/ScrollView;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 280
    const/16 v30, 0x0

    const/16 v31, -0x1

    const v32, 0x3f933333    # 1.15f

    const/16 v33, 0x8

    const/16 v34, 0x0

    invoke-static/range {v30 .. v36}, Lio/github/ybshayu/ns/ui/Ui;->lpm(IIFIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v5

    invoke-virtual {v2, v3, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 282
    invoke-static/range {p1 .. p1}, Lio/github/ybshayu/ns/ui/Ui;->row(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v2

    .line 283
    const/16 v3, 0x10

    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 284
    const/high16 v3, 0x41880000    # 17.0f

    const-string v5, "\u989c\u8272\u81ea\u5b9a\u4e49"

    const/4 v7, 0x1

    invoke-static {v1, v5, v3, v15, v7}, Lio/github/ybshayu/ns/ui/Ui;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 285
    invoke-static/range {p1 .. p1}, Lio/github/ybshayu/ns/ui/Ui;->spacer(Landroid/content/Context;)Landroid/view/View;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 288
    const-string v3, "\u6062\u590d\u9ed8\u8ba4"

    invoke-static {v1, v3, v13, v15, v6}, Lio/github/ybshayu/ns/ui/Ui;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v3

    .line 289
    const v5, 0x1affffff

    const v7, 0x33ffffff

    invoke-static {v12, v5, v7}, Lio/github/ybshayu/ns/ui/Ui;->glass(FII)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v5

    invoke-virtual {v3, v5}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 290
    const/4 v5, 0x7

    const/16 v7, 0xe

    invoke-virtual {v3, v7, v5, v7, v5}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 291
    new-instance v5, Lio/github/ybshayu/ns/ui/page/SettingsPage$5;

    invoke-direct {v5, v0}, Lio/github/ybshayu/ns/ui/page/SettingsPage$5;-><init>(Lio/github/ybshayu/ns/ui/page/SettingsPage;)V

    invoke-virtual {v3, v5}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 296
    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 297
    const/16 v16, -0x1

    const/16 v17, -0x2

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    const/16 v21, 0x0

    const/16 v22, 0x4

    invoke-static/range {v16 .. v22}, Lio/github/ybshayu/ns/ui/Ui;->lpm(IIFIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v3

    invoke-virtual {v4, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 298
    const-string v2, "\u70b9\u8272\u5757\u7acb\u5373\u751f\u6548\uff1b\u53f3\u4e0a\u300c\u6062\u590d\u9ed8\u8ba4\u300d\u6e05\u7a7a\u5168\u90e8\u81ea\u5b9a\u4e49\u3002\u767d\u5929\u9ed1\u591c\u90fd\u770b\u4e0d\u6e05\u65f6\uff0c\u4f18\u5148\u8bd5 \u767d / \u9ec4 / \u5929\u84dd\u3002"

    invoke-static {v1, v2, v12, v15, v6}, Lio/github/ybshayu/ns/ui/Ui;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v2

    .line 300
    const/high16 v3, 0x3f000000    # 0.5f

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setAlpha(F)V

    .line 301
    const/high16 v3, 0x3fc00000    # 1.5f

    const/4 v5, 0x0

    invoke-virtual {v2, v5, v3}, Landroid/widget/TextView;->setLineSpacing(FF)V

    .line 302
    const/4 v7, -0x1

    const/4 v8, -0x2

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/16 v13, 0xa

    invoke-static/range {v7 .. v13}, Lio/github/ybshayu/ns/ui/Ui;->lpm(IIFIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v3

    invoke-virtual {v4, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 304
    const/4 v2, 0x0

    :goto_1
    sget-object v3, Lio/github/ybshayu/ns/ui/page/SettingsPage;->SECTIONS:[[I

    array-length v3, v3

    if-ge v2, v3, :cond_2

    .line 305
    invoke-direct {v0, v1, v2}, Lio/github/ybshayu/ns/ui/page/SettingsPage;->colorSection(Landroid/content/Context;I)Landroid/view/View;

    move-result-object v3

    const/4 v7, -0x1

    const/4 v8, -0x2

    const/4 v9, 0x0

    const/4 v10, 0x0

    .line 306
    if-nez v2, :cond_1

    const/4 v11, 0x0

    goto :goto_2

    :cond_1
    const/16 v5, 0xc

    const/16 v11, 0xc

    :goto_2
    const/4 v12, 0x0

    const/4 v13, 0x0

    .line 305
    invoke-static/range {v7 .. v13}, Lio/github/ybshayu/ns/ui/Ui;->lpm(IIFIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v5

    invoke-virtual {v4, v3, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 304
    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    .line 308
    :cond_2
    return-void
.end method

.method static synthetic access$000(Lio/github/ybshayu/ns/ui/page/SettingsPage;)V
    .locals 0

    .line 35
    invoke-direct {p0}, Lio/github/ybshayu/ns/ui/page/SettingsPage;->refreshHealth()V

    return-void
.end method

.method static synthetic access$100(Lio/github/ybshayu/ns/diag/FlightLog;)Ljava/lang/String;
    .locals 0

    .line 35
    invoke-static {p0}, Lio/github/ybshayu/ns/ui/page/SettingsPage;->logLabel(Lio/github/ybshayu/ns/diag/FlightLog;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$1000(Lio/github/ybshayu/ns/ui/page/SettingsPage;)V
    .locals 0

    .line 35
    invoke-direct {p0}, Lio/github/ybshayu/ns/ui/page/SettingsPage;->showNetDiag()V

    return-void
.end method

.method static synthetic access$1100(Lio/github/ybshayu/ns/ui/page/SettingsPage;)Landroid/widget/FrameLayout;
    .locals 0

    .line 35
    iget-object p0, p0, Lio/github/ybshayu/ns/ui/page/SettingsPage;->cityOverlay:Landroid/widget/FrameLayout;

    return-object p0
.end method

.method static synthetic access$1200(Lio/github/ybshayu/ns/ui/page/SettingsPage;)V
    .locals 0

    .line 35
    invoke-direct {p0}, Lio/github/ybshayu/ns/ui/page/SettingsPage;->dismissChangelog()V

    return-void
.end method

.method static synthetic access$1300(Lio/github/ybshayu/ns/ui/page/SettingsPage;)Lio/github/ybshayu/ns/ui/page/NetDiagOverlay;
    .locals 0

    .line 35
    iget-object p0, p0, Lio/github/ybshayu/ns/ui/page/SettingsPage;->diagOverlay:Lio/github/ybshayu/ns/ui/page/NetDiagOverlay;

    return-object p0
.end method

.method static synthetic access$1302(Lio/github/ybshayu/ns/ui/page/SettingsPage;Lio/github/ybshayu/ns/ui/page/NetDiagOverlay;)Lio/github/ybshayu/ns/ui/page/NetDiagOverlay;
    .locals 0

    .line 35
    iput-object p1, p0, Lio/github/ybshayu/ns/ui/page/SettingsPage;->diagOverlay:Lio/github/ybshayu/ns/ui/page/NetDiagOverlay;

    return-object p1
.end method

.method static synthetic access$1400(Lio/github/ybshayu/ns/ui/page/SettingsPage;)V
    .locals 0

    .line 35
    invoke-direct {p0}, Lio/github/ybshayu/ns/ui/page/SettingsPage;->refreshCityChips()V

    return-void
.end method

.method static synthetic access$200(Lio/github/ybshayu/ns/ui/page/SettingsPage;)Lio/github/ybshayu/ns/ui/page/SettingsPage$Listener;
    .locals 0

    .line 35
    iget-object p0, p0, Lio/github/ybshayu/ns/ui/page/SettingsPage;->listener:Lio/github/ybshayu/ns/ui/page/SettingsPage$Listener;

    return-object p0
.end method

.method static synthetic access$300(Lio/github/ybshayu/ns/ui/page/SettingsPage;)V
    .locals 0

    .line 35
    invoke-direct {p0}, Lio/github/ybshayu/ns/ui/page/SettingsPage;->showChangelog()V

    return-void
.end method

.method static synthetic access$400(Lio/github/ybshayu/ns/ui/page/SettingsPage;)Lio/github/ybshayu/ns/data/Prefs;
    .locals 0

    .line 35
    iget-object p0, p0, Lio/github/ybshayu/ns/ui/page/SettingsPage;->prefs:Lio/github/ybshayu/ns/data/Prefs;

    return-object p0
.end method

.method static synthetic access$500()[I
    .locals 1

    .line 35
    sget-object v0, Lio/github/ybshayu/ns/ui/page/SettingsPage;->SWATCHES:[I

    return-object v0
.end method

.method static synthetic access$600(I)Ljava/lang/String;
    .locals 0

    .line 35
    invoke-static {p0}, Lio/github/ybshayu/ns/ui/page/SettingsPage;->slotName(I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$700()[Ljava/lang/String;
    .locals 1

    .line 35
    sget-object v0, Lio/github/ybshayu/ns/ui/page/SettingsPage;->SWATCH_NAMES:[Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$800(Lio/github/ybshayu/ns/ui/page/SettingsPage;IZ)V
    .locals 0

    .line 35
    invoke-direct {p0, p1, p2}, Lio/github/ybshayu/ns/ui/page/SettingsPage;->apply(IZ)V

    return-void
.end method

.method static synthetic access$900(Lio/github/ybshayu/ns/ui/page/SettingsPage;)V
    .locals 0

    .line 35
    invoke-direct {p0}, Lio/github/ybshayu/ns/ui/page/SettingsPage;->showCityPicker()V

    return-void
.end method

.method private appVersionCode()I
    .locals 3

    .line 647
    :try_start_0
    invoke-virtual {p0}, Lio/github/ybshayu/ns/ui/page/SettingsPage;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    .line 648
    invoke-virtual {p0}, Lio/github/ybshayu/ns/ui/page/SettingsPage;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object v0

    .line 649
    iget v0, v0, Landroid/content/pm/PackageInfo;->versionCode:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return v0

    .line 650
    :catchall_0
    move-exception v0

    .line 651
    const/4 v0, -0x1

    return v0
.end method

.method private appVersionName()Ljava/lang/String;
    .locals 4

    .line 637
    const-string v0, "?"

    :try_start_0
    invoke-virtual {p0}, Lio/github/ybshayu/ns/ui/page/SettingsPage;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v1

    .line 638
    invoke-virtual {p0}, Lio/github/ybshayu/ns/ui/page/SettingsPage;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x0

    invoke-virtual {v1, v2, v3}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object v1

    .line 639
    iget-object v2, v1, Landroid/content/pm/PackageInfo;->versionName:Ljava/lang/String;

    if-nez v2, :cond_0

    goto :goto_0

    :cond_0
    iget-object v0, v1, Landroid/content/pm/PackageInfo;->versionName:Ljava/lang/String;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :goto_0
    return-object v0

    .line 640
    :catchall_0
    move-exception v1

    .line 641
    return-object v0
.end method

.method private apply(IZ)V
    .locals 3

    .line 479
    iget-object v0, p0, Lio/github/ybshayu/ns/ui/page/SettingsPage;->prefs:Lio/github/ybshayu/ns/data/Prefs;

    if-nez v0, :cond_0

    return-void

    .line 480
    :cond_0
    if-eqz p1, :cond_3

    const/4 v1, 0x1

    if-eq p1, v1, :cond_2

    const/4 v2, 0x2

    if-eq p1, v2, :cond_1

    goto :goto_0

    .line 489
    :cond_1
    invoke-virtual {v0, v1, p2}, Lio/github/ybshayu/ns/data/Prefs;->setNavInfoOn(IZ)V

    .line 490
    iget-object p1, p0, Lio/github/ybshayu/ns/ui/page/SettingsPage;->listener:Lio/github/ybshayu/ns/ui/page/SettingsPage$Listener;

    if-eqz p1, :cond_4

    invoke-interface {p1}, Lio/github/ybshayu/ns/ui/page/SettingsPage$Listener;->onNavInfoChanged()V

    goto :goto_0

    .line 485
    :cond_2
    const/4 p1, 0x0

    invoke-virtual {v0, p1, p2}, Lio/github/ybshayu/ns/data/Prefs;->setNavInfoOn(IZ)V

    .line 486
    iget-object p1, p0, Lio/github/ybshayu/ns/ui/page/SettingsPage;->listener:Lio/github/ybshayu/ns/ui/page/SettingsPage$Listener;

    if-eqz p1, :cond_4

    invoke-interface {p1}, Lio/github/ybshayu/ns/ui/page/SettingsPage$Listener;->onNavInfoChanged()V

    goto :goto_0

    .line 482
    :cond_3
    invoke-virtual {v0, p2}, Lio/github/ybshayu/ns/data/Prefs;->setNavDim(Z)V

    .line 483
    nop

    .line 493
    :cond_4
    :goto_0
    iget-object p1, p0, Lio/github/ybshayu/ns/ui/page/SettingsPage;->listener:Lio/github/ybshayu/ns/ui/page/SettingsPage$Listener;

    if-eqz p1, :cond_5

    .line 494
    const-string p2, "\u5df2\u4fdd\u5b58"

    invoke-interface {p1, p2}, Lio/github/ybshayu/ns/ui/page/SettingsPage$Listener;->toast(Ljava/lang/String;)V

    .line 496
    :cond_5
    return-void
.end method

.method private cityChip(Landroid/content/Context;[Ljava/lang/String;)Landroid/view/View;
    .locals 4

    .line 815
    const/4 v0, 0x0

    aget-object v1, p2, v0

    const/high16 v2, 0x41600000    # 14.0f

    const v3, -0xd0a07

    invoke-static {p1, v1, v2, v3, v0}, Lio/github/ybshayu/ns/ui/Ui;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object p1

    .line 816
    const/16 v0, 0x11

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setGravity(I)V

    .line 817
    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setTag(Ljava/lang/Object;)V

    .line 818
    new-instance v0, Lio/github/ybshayu/ns/ui/page/SettingsPage$15;

    invoke-direct {v0, p0, p2}, Lio/github/ybshayu/ns/ui/page/SettingsPage$15;-><init>(Lio/github/ybshayu/ns/ui/page/SettingsPage;[Ljava/lang/String;)V

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 831
    return-object p1
.end method

.method private colorSection(Landroid/content/Context;I)Landroid/view/View;
    .locals 23

    .line 317
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-virtual/range {p0 .. p1}, Lio/github/ybshayu/ns/ui/page/SettingsPage;->panel(Landroid/content/Context;)Landroid/widget/FrameLayout;

    move-result-object v2

    .line 318
    invoke-static/range {p1 .. p1}, Lio/github/ybshayu/ns/ui/Ui;->col(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v3

    .line 319
    new-instance v4, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v5, -0x1

    const/4 v6, -0x2

    invoke-direct {v4, v5, v6}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v3, v4}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 322
    invoke-static/range {p1 .. p1}, Lio/github/ybshayu/ns/ui/Ui;->row(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v4

    .line 323
    const/16 v7, 0x10

    invoke-virtual {v4, v7}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 324
    sget-object v8, Lio/github/ybshayu/ns/ui/page/SettingsPage;->SECTION_NAMES:[Ljava/lang/String;

    aget-object v8, v8, p2

    const/high16 v9, 0x41600000    # 14.0f

    const v10, -0xd0a07

    const/4 v11, 0x1

    invoke-static {v1, v8, v9, v10, v11}, Lio/github/ybshayu/ns/ui/Ui;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v8

    invoke-virtual {v4, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 325
    invoke-static/range {p1 .. p1}, Lio/github/ybshayu/ns/ui/Ui;->spacer(Landroid/content/Context;)Landroid/view/View;

    move-result-object v8

    invoke-virtual {v4, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 326
    sget-object v8, Lio/github/ybshayu/ns/ui/page/SettingsPage;->SECTION_HINTS:[Ljava/lang/String;

    aget-object v8, v8, p2

    const/high16 v9, 0x41300000    # 11.0f

    const/4 v12, 0x0

    invoke-static {v1, v8, v9, v10, v12}, Lio/github/ybshayu/ns/ui/Ui;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v8

    .line 327
    const v13, 0x3ecccccd    # 0.4f

    invoke-virtual {v8, v13}, Landroid/widget/TextView;->setAlpha(F)V

    .line 328
    invoke-virtual {v4, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 329
    invoke-static {v5, v6}, Lio/github/ybshayu/ns/ui/Ui;->lp(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v8

    invoke-virtual {v3, v4, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 331
    invoke-static/range {p1 .. p1}, Lio/github/ybshayu/ns/ui/Ui;->row(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v4

    .line 332
    const/4 v8, 0x0

    :goto_0
    const/4 v13, 0x2

    if-ge v8, v13, :cond_2

    .line 333
    sget-object v13, Lio/github/ybshayu/ns/ui/page/SettingsPage;->SECTIONS:[[I

    aget-object v13, v13, p2

    aget v13, v13, v8

    .line 334
    invoke-static/range {p1 .. p1}, Lio/github/ybshayu/ns/ui/Ui;->col(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v13

    .line 336
    invoke-static/range {p1 .. p1}, Lio/github/ybshayu/ns/ui/Ui;->row(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v14

    .line 337
    invoke-virtual {v14, v7}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 338
    if-nez v8, :cond_0

    const-string v15, "\u663c\u95f4"

    goto :goto_1

    :cond_0
    const-string v15, "\u591c\u95f4"

    :goto_1
    const/high16 v7, 0x41400000    # 12.0f

    invoke-static {v1, v15, v7, v10, v11}, Lio/github/ybshayu/ns/ui/Ui;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v7

    invoke-virtual {v14, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 339
    iget-object v7, v0, Lio/github/ybshayu/ns/ui/page/SettingsPage;->curLabel:[[Landroid/widget/TextView;

    aget-object v7, v7, p2

    const-string v15, "\u9ed8\u8ba4"

    invoke-static {v1, v15, v9, v10, v12}, Lio/github/ybshayu/ns/ui/Ui;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v15

    aput-object v15, v7, v8

    .line 340
    iget-object v7, v0, Lio/github/ybshayu/ns/ui/page/SettingsPage;->curLabel:[[Landroid/widget/TextView;

    aget-object v7, v7, p2

    aget-object v7, v7, v8

    const v15, 0x3f0ccccd    # 0.55f

    invoke-virtual {v7, v15}, Landroid/widget/TextView;->setAlpha(F)V

    .line 341
    iget-object v7, v0, Lio/github/ybshayu/ns/ui/page/SettingsPage;->curLabel:[[Landroid/widget/TextView;

    aget-object v7, v7, p2

    aget-object v7, v7, v8

    const/16 v16, -0x2

    const/16 v17, -0x2

    const/16 v18, 0x0

    const/16 v19, 0x8

    const/16 v20, 0x0

    const/16 v21, 0x0

    const/16 v22, 0x0

    invoke-static/range {v16 .. v22}, Lio/github/ybshayu/ns/ui/Ui;->lpm(IIFIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v15

    invoke-virtual {v14, v7, v15}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 343
    invoke-static {v5, v6}, Lio/github/ybshayu/ns/ui/Ui;->lp(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v7

    invoke-virtual {v13, v14, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 345
    invoke-static/range {p1 .. p1}, Lio/github/ybshayu/ns/ui/Ui;->col(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v7

    .line 346
    iget-object v14, v0, Lio/github/ybshayu/ns/ui/page/SettingsPage;->dotGrid:[[Landroid/view/View;

    aget-object v14, v14, p2

    aput-object v7, v14, v8

    .line 347
    const/16 v16, -0x1

    const/16 v19, 0x0

    const/16 v20, 0x8

    invoke-static/range {v16 .. v22}, Lio/github/ybshayu/ns/ui/Ui;->lpm(IIFIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v14

    invoke-virtual {v13, v7, v14}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 349
    const/16 v16, 0x0

    const/high16 v18, 0x3f800000    # 1.0f

    if-nez v8, :cond_1

    const/16 v19, 0x0

    goto :goto_2

    :cond_1
    const/16 v19, 0x10

    :goto_2
    const/16 v20, 0x0

    const/16 v21, 0x0

    const/16 v22, 0x0

    invoke-static/range {v16 .. v22}, Lio/github/ybshayu/ns/ui/Ui;->lpm(IIFIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v7

    invoke-virtual {v4, v13, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 332
    add-int/lit8 v8, v8, 0x1

    const/16 v7, 0x10

    goto/16 :goto_0

    .line 351
    :cond_2
    invoke-static {v5, v6}, Lio/github/ybshayu/ns/ui/Ui;->lp(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v1

    invoke-virtual {v3, v4, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 352
    return-object v2
.end method

.method private dismissChangelog()V
    .locals 2

    .line 716
    iget-object v0, p0, Lio/github/ybshayu/ns/ui/page/SettingsPage;->changelogOverlay:Landroid/view/View;

    if-nez v0, :cond_0

    return-void

    .line 717
    :cond_0
    invoke-virtual {v0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    .line 718
    instance-of v1, v0, Landroid/view/ViewGroup;

    if-eqz v1, :cond_1

    check-cast v0, Landroid/view/ViewGroup;

    iget-object v1, p0, Lio/github/ybshayu/ns/ui/page/SettingsPage;->changelogOverlay:Landroid/view/View;

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    .line 719
    :cond_1
    const/4 v0, 0x0

    iput-object v0, p0, Lio/github/ybshayu/ns/ui/page/SettingsPage;->changelogOverlay:Landroid/view/View;

    .line 720
    return-void
.end method

.method private healthRow(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;)Landroid/widget/TextView;
    .locals 9

    .line 893
    invoke-static {p1}, Lio/github/ybshayu/ns/ui/Ui;->row(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v0

    .line 894
    const/16 v1, 0x10

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 895
    const/high16 v1, 0x41500000    # 13.0f

    const v2, -0xd0a07

    const/4 v3, 0x0

    invoke-static {p1, p3, v1, v2, v3}, Lio/github/ybshayu/ns/ui/Ui;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object p3

    .line 896
    const v2, 0x3f59999a    # 0.85f

    invoke-virtual {p3, v2}, Landroid/widget/TextView;->setAlpha(F)V

    .line 897
    const-string v2, "--"

    const v3, -0x615748

    const/4 v4, 0x1

    invoke-static {p1, v2, v1, v3, v4}, Lio/github/ybshayu/ns/ui/Ui;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object p1

    .line 898
    const/4 v1, 0x0

    const/4 v2, -0x2

    const/high16 v3, 0x3f800000    # 1.0f

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/16 v6, 0xc

    const/4 v7, 0x0

    invoke-static/range {v1 .. v7}, Lio/github/ybshayu/ns/ui/Ui;->lpm(IIFIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v1

    invoke-virtual {v0, p3, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 899
    invoke-virtual {v0, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 900
    const/4 v2, -0x1

    const/4 v3, -0x2

    const/4 v4, 0x0

    const/16 v6, 0x9

    const/4 v8, 0x0

    invoke-static/range {v2 .. v8}, Lio/github/ybshayu/ns/ui/Ui;->lpm(IIFIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object p3

    invoke-virtual {p2, v0, p3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 902
    return-object p1
.end method

.method private link(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;I)Landroid/view/View;
    .locals 11

    .line 862
    invoke-static {p1}, Lio/github/ybshayu/ns/ui/Ui;->row(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v0

    .line 863
    const/16 v1, 0x10

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 864
    const/4 v1, 0x2

    const/16 v2, 0xb

    invoke-virtual {v0, v1, v2, v1, v2}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 865
    new-instance v1, Lio/github/ybshayu/ns/ui/page/SettingsPage$16;

    invoke-direct {v1, p0, p4}, Lio/github/ybshayu/ns/ui/page/SettingsPage$16;-><init>(Lio/github/ybshayu/ns/ui/page/SettingsPage;I)V

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 870
    invoke-static {p1}, Lio/github/ybshayu/ns/ui/Ui;->col(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object p4

    .line 871
    const/high16 v1, 0x41600000    # 14.0f

    const v2, -0xd0a07

    const/4 v3, 0x0

    invoke-static {p1, p2, v1, v2, v3}, Lio/github/ybshayu/ns/ui/Ui;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object p2

    invoke-virtual {p4, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 872
    const/high16 p2, 0x41300000    # 11.0f

    invoke-static {p1, p3, p2, v2, v3}, Lio/github/ybshayu/ns/ui/Ui;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object p2

    .line 873
    const p3, 0x3ecccccd    # 0.4f

    invoke-virtual {p2, p3}, Landroid/widget/TextView;->setAlpha(F)V

    .line 874
    const/4 v4, -0x2

    const/4 v5, -0x2

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x2

    const/4 v9, 0x0

    const/4 v10, 0x0

    invoke-static/range {v4 .. v10}, Lio/github/ybshayu/ns/ui/Ui;->lpm(IIFIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object p3

    invoke-virtual {p4, p2, p3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 875
    const/4 p2, -0x2

    const/high16 p3, 0x3f800000    # 1.0f

    invoke-static {v3, p2, p3}, Lio/github/ybshayu/ns/ui/Ui;->lp(IIF)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object p3

    invoke-virtual {v0, p4, p3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 876
    const-string p3, "\u203a"

    const/high16 p4, 0x41900000    # 18.0f

    invoke-static {p1, p3, p4, v2, v3}, Lio/github/ybshayu/ns/ui/Ui;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object p3

    .line 877
    const p4, 0x3eb33333    # 0.35f

    invoke-virtual {p3, p4}, Landroid/widget/TextView;->setAlpha(F)V

    .line 878
    invoke-virtual {v0, p3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 880
    invoke-static {p1}, Lio/github/ybshayu/ns/ui/Ui;->frame(Landroid/content/Context;)Landroid/widget/FrameLayout;

    move-result-object p3

    .line 881
    new-instance p4, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v1, -0x1

    invoke-direct {p4, v1, p2}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p3, v0, p4}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 883
    new-instance p2, Landroid/view/View;

    invoke-direct {p2, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 884
    const p1, 0x12ffffff

    invoke-virtual {p2, p1}, Landroid/view/View;->setBackgroundColor(I)V

    .line 885
    const/4 v0, -0x1

    const/4 v1, 0x1

    const/16 v2, 0x50

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    invoke-static/range {v0 .. v6}, Lio/github/ybshayu/ns/ui/Ui;->flpm(IIIIIII)Landroid/widget/FrameLayout$LayoutParams;

    move-result-object p1

    invoke-virtual {p3, p2, p1}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 886
    return-object p3
.end method

.method private static logLabel(Lio/github/ybshayu/ns/diag/FlightLog;)Ljava/lang/String;
    .locals 2

    .line 311
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u98de\u884c\u65e5\u5fd7\uff1a"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Lio/github/ybshayu/ns/diag/FlightLog;->isLogEnabled()Z

    move-result p0

    if-eqz p0, :cond_0

    const-string p0, "\u5f00"

    goto :goto_0

    :cond_0
    const-string p0, "\u5173"

    :goto_0
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static pkgInstalled(Landroid/content/Context;Ljava/lang/String;)Z
    .locals 1

    .line 913
    const/4 v0, 0x0

    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p0

    invoke-virtual {p0, p1, v0}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 914
    const/4 p0, 0x1

    return p0

    .line 915
    :catchall_0
    move-exception p0

    .line 916
    return v0
.end method

.method private readChangelog()Ljava/lang/String;
    .locals 15

    .line 734
    const-string v0, "|"

    const-string v1, ""

    :try_start_0
    invoke-virtual {p0}, Lio/github/ybshayu/ns/ui/page/SettingsPage;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v2

    const-string v3, "changelog.txt"

    invoke-virtual {v2, v3}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v2

    .line 735
    new-instance v3, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v3}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 736
    const/16 v4, 0x1000

    new-array v4, v4, [B

    .line 738
    :goto_0
    invoke-virtual {v2, v4}, Ljava/io/InputStream;->read([B)I

    move-result v5

    const/4 v6, 0x0

    if-lez v5, :cond_0

    invoke-virtual {v3, v4, v6, v5}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_0

    .line 739
    :cond_0
    invoke-virtual {v2}, Ljava/io/InputStream;->close()V

    .line 740
    new-instance v2, Ljava/lang/String;

    invoke-virtual {v3}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v3

    const-string v4, "UTF-8"

    invoke-direct {v2, v3, v4}, Ljava/lang/String;-><init>([BLjava/lang/String;)V

    .line 741
    const-string v3, "**"

    invoke-virtual {v2, v3, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v2

    const-string v3, "`"

    invoke-virtual {v2, v3, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v2

    const-string v3, "\r"

    invoke-virtual {v2, v3, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v2

    .line 742
    const-string v3, "(?m)^#{1,6}\\s*"

    invoke-virtual {v2, v3, v1}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 743
    const-string v3, "(?m)^>\\s?"

    invoke-virtual {v2, v3, v1}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 747
    const-string v3, "(?m)^\\|?[\\s:|-]{6,}\\|?$"

    invoke-virtual {v2, v3, v1}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 748
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    .line 749
    const-string v3, "\n"

    invoke-virtual {v1, v3}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v1

    array-length v3, v1

    const/4 v4, 0x0

    :goto_1
    if-ge v4, v3, :cond_6

    aget-object v5, v1, v4

    .line 750
    invoke-virtual {v5}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v7

    .line 751
    invoke-virtual {v7, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v8

    const/16 v9, 0xa

    if-eqz v8, :cond_4

    invoke-virtual {v7, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v8

    if-eqz v8, :cond_4

    invoke-virtual {v7}, Ljava/lang/String;->length()I

    move-result v8

    const/4 v10, 0x2

    if-le v8, v10, :cond_4

    .line 752
    invoke-virtual {v7}, Ljava/lang/String;->length()I

    move-result v8

    const/4 v10, 0x1

    sub-int/2addr v8, v10

    invoke-virtual {v7, v10, v8}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v8

    const-string v10, "\\|"

    invoke-virtual {v8, v10}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v8

    .line 753
    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    .line 754
    array-length v11, v8

    const/4 v12, 0x0

    :goto_2
    if-ge v12, v11, :cond_3

    aget-object v13, v8, v12

    .line 755
    invoke-virtual {v13}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v13

    .line 756
    invoke-virtual {v13}, Ljava/lang/String;->length()I

    move-result v14

    if-nez v14, :cond_1

    goto :goto_3

    .line 757
    :cond_1
    invoke-virtual {v10}, Ljava/lang/StringBuilder;->length()I

    move-result v14

    if-lez v14, :cond_2

    const-string v14, " \u00b7 "

    invoke-virtual {v10, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 758
    :cond_2
    invoke-virtual {v10, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 754
    :goto_3
    add-int/lit8 v12, v12, 0x1

    goto :goto_2

    .line 760
    :cond_3
    invoke-virtual {v10}, Ljava/lang/StringBuilder;->length()I

    move-result v8

    if-lez v8, :cond_4

    .line 761
    const-string v5, "\u00b7 "

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/CharSequence;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v9}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 762
    goto :goto_4

    .line 765
    :cond_4
    const-string v8, "^-{3,}$"

    invoke-virtual {v7, v8}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_5

    goto :goto_4

    .line 766
    :cond_5
    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v9}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 749
    :goto_4
    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    .line 768
    :cond_6
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "\n{3,}"

    const-string v2, "\n\n"

    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 770
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    const v2, 0xea60

    if-le v1, v2, :cond_7

    .line 771
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v6, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "\n\n\u2026\uff08\u66f4\u65e9\u8bb0\u5f55\u89c1\u4ed3\u5e93 CHANGELOG.md\uff09"

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 773
    :cond_7
    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    .line 774
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    const/16 v2, 0x14

    if-ge v1, v2, :cond_8

    .line 775
    const-string v0, "\u66f4\u65b0\u8bb0\u5f55\u4e3a\u7a7a\u3002\n\n\u8bf4\u660e\uff1a\u6784\u5efa\u65f6\u6ca1\u80fd\u8bfb\u5230\u4ed3\u5e93\u7684 CHANGELOG.md\uff0c\u8bf7\u91cd\u65b0\u6784\u5efa\u4e00\u6b21\uff08build.ps1 \u4f1a\u628a\u6700\u8fd1 4 \u4e2a\u7248\u672c\u6253\u8fdb APK\uff09\u3002"
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object v0

    .line 778
    :cond_8
    return-object v0

    .line 779
    :catchall_0
    move-exception v0

    .line 780
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u6682\u65e0\u66f4\u65b0\u8bb0\u5f55\uff08\u6784\u5efa\u65f6\u672a\u6253\u5305 CHANGELOG\uff09\u3002\n\n\u6280\u672f\u539f\u56e0\uff1a"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 781
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 780
    return-object v0
.end method

.method private refreshCityChips()V
    .locals 3

    .line 835
    iget-object v0, p0, Lio/github/ybshayu/ns/ui/page/SettingsPage;->cityOverlay:Landroid/widget/FrameLayout;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lio/github/ybshayu/ns/ui/page/SettingsPage;->prefs:Lio/github/ybshayu/ns/data/Prefs;

    if-nez v0, :cond_0

    goto :goto_0

    .line 836
    :cond_0
    invoke-virtual {v0}, Lio/github/ybshayu/ns/data/Prefs;->getWeatherManualAdcode()I

    move-result v0

    .line 837
    iget-object v1, p0, Lio/github/ybshayu/ns/ui/page/SettingsPage;->cityOverlay:Landroid/widget/FrameLayout;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/widget/FrameLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/view/ViewGroup;

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/view/ViewGroup;

    .line 838
    invoke-direct {p0, v1, v0}, Lio/github/ybshayu/ns/ui/page/SettingsPage;->retintCityChips(Landroid/view/View;I)V

    .line 839
    return-void

    .line 835
    :cond_1
    :goto_0
    return-void
.end method

.method private refreshHealth()V
    .locals 15

    .line 922
    move-object v0, p0

    invoke-virtual {p0}, Lio/github/ybshayu/ns/ui/page/SettingsPage;->getContext()Landroid/content/Context;

    move-result-object v1

    .line 923
    if-eqz v1, :cond_17

    iget-object v2, v0, Lio/github/ybshayu/ns/ui/page/SettingsPage;->healthBinder:[Landroid/widget/TextView;

    if-nez v2, :cond_0

    goto/16 :goto_e

    .line 924
    :cond_0
    invoke-static {v1}, Lio/github/ybshayu/ns/data/DataHub;->get(Landroid/content/Context;)Lio/github/ybshayu/ns/data/DataHub;

    move-result-object v2

    .line 926
    invoke-virtual {v2}, Lio/github/ybshayu/ns/data/DataHub;->healthSnapshot()[Lio/github/ybshayu/ns/data/Health$Item;

    move-result-object v3

    .line 927
    const/4 v4, 0x0

    :goto_0
    array-length v5, v3

    const v6, -0xa2a3

    const/16 v7, -0x4ec3

    const v8, -0xcb3885

    if-ge v4, v5, :cond_3

    iget-object v5, v0, Lio/github/ybshayu/ns/ui/page/SettingsPage;->healthBinder:[Landroid/widget/TextView;

    array-length v9, v5

    if-ge v4, v9, :cond_3

    .line 928
    aget-object v9, v3, v4

    .line 929
    aget-object v5, v5, v4

    invoke-virtual {v9}, Lio/github/ybshayu/ns/data/Health$Item;->stateText()Ljava/lang/String;

    move-result-object v10

    .line 930
    invoke-virtual {v9}, Lio/github/ybshayu/ns/data/Health$Item;->ok()Z

    move-result v11

    if-eqz v11, :cond_1

    const v6, -0xcb3885

    goto :goto_1

    :cond_1
    iget-boolean v8, v9, Lio/github/ybshayu/ns/data/Health$Item;->core:Z

    if-eqz v8, :cond_2

    goto :goto_1

    :cond_2
    const/16 v6, -0x4ec3

    .line 929
    :goto_1
    invoke-static {v5, v10, v6}, Lio/github/ybshayu/ns/ui/page/SettingsPage;->setHealth(Landroid/widget/TextView;Ljava/lang/String;I)V

    .line 927
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 934
    :cond_3
    const-string v3, "com.autonavi.amapauto"

    invoke-static {v1, v3}, Lio/github/ybshayu/ns/ui/page/SettingsPage;->pkgInstalled(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v3

    const-string v4, " \u5206\u949f\u524d"

    const v5, -0x615748

    const-wide/16 v11, 0x0

    if-nez v3, :cond_4

    .line 935
    iget-object v3, v0, Lio/github/ybshayu/ns/ui/page/SettingsPage;->healthAmap:Landroid/widget/TextView;

    const-string v13, "\u672a\u5b89\u88c5"

    invoke-static {v3, v13, v6}, Lio/github/ybshayu/ns/ui/page/SettingsPage;->setHealth(Landroid/widget/TextView;Ljava/lang/String;I)V

    goto :goto_3

    .line 937
    :cond_4
    iget-object v3, v2, Lio/github/ybshayu/ns/data/DataHub;->guide:Lio/github/ybshayu/ns/data/DataHub$Guide;

    iget-wide v13, v3, Lio/github/ybshayu/ns/data/DataHub$Guide;->updatedMs:J

    cmp-long v3, v13, v11

    if-nez v3, :cond_5

    const-wide/16 v13, -0x1

    goto :goto_2

    .line 938
    :cond_5
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v13

    iget-object v3, v2, Lio/github/ybshayu/ns/data/DataHub;->guide:Lio/github/ybshayu/ns/data/DataHub$Guide;

    iget-wide v9, v3, Lio/github/ybshayu/ns/data/DataHub$Guide;->updatedMs:J

    sub-long/2addr v13, v9

    const-wide/16 v9, 0x3e8

    div-long/2addr v13, v9

    .line 939
    :goto_2
    cmp-long v3, v13, v11

    if-gez v3, :cond_6

    .line 940
    iget-object v3, v0, Lio/github/ybshayu/ns/ui/page/SettingsPage;->healthAmap:Landroid/widget/TextView;

    const-string v6, "\u5df2\u5b89\u88c5 \u00b7 \u6682\u65e0\u6570\u636e"

    invoke-static {v3, v6, v5}, Lio/github/ybshayu/ns/ui/page/SettingsPage;->setHealth(Landroid/widget/TextView;Ljava/lang/String;I)V

    goto :goto_3

    .line 941
    :cond_6
    const-string v3, "\u5df2\u5b89\u88c5 \u00b7 "

    const-wide/16 v9, 0x3c

    cmp-long v6, v13, v9

    if-gez v6, :cond_7

    .line 942
    iget-object v6, v0, Lio/github/ybshayu/ns/ui/page/SettingsPage;->healthAmap:Landroid/widget/TextView;

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v9, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v13, v14}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v3, " \u79d2\u524d"

    invoke-virtual {v9, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v6, v3, v8}, Lio/github/ybshayu/ns/ui/page/SettingsPage;->setHealth(Landroid/widget/TextView;Ljava/lang/String;I)V

    goto :goto_3

    .line 944
    :cond_7
    iget-object v6, v0, Lio/github/ybshayu/ns/ui/page/SettingsPage;->healthAmap:Landroid/widget/TextView;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    div-long/2addr v13, v9

    invoke-virtual {v5, v13, v14}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v6, v3, v7}, Lio/github/ybshayu/ns/ui/page/SettingsPage;->setHealth(Landroid/widget/TextView;Ljava/lang/String;I)V

    .line 949
    :goto_3
    iget-object v3, v2, Lio/github/ybshayu/ns/data/DataHub;->weather:Lio/github/ybshayu/ns/data/DataHub$Weather;

    .line 950
    invoke-virtual {v3}, Lio/github/ybshayu/ns/data/DataHub$Weather;->usable()Z

    move-result v5

    if-eqz v5, :cond_d

    .line 951
    iget-wide v5, v3, Lio/github/ybshayu/ns/data/DataHub$Weather;->fetchedAtMs:J

    cmp-long v9, v5, v11

    if-lez v9, :cond_8

    .line 952
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v5

    iget-wide v9, v3, Lio/github/ybshayu/ns/data/DataHub$Weather;->fetchedAtMs:J

    sub-long/2addr v5, v9

    const-wide/32 v9, 0xea60

    div-long v9, v5, v9

    goto :goto_4

    :cond_8
    const-wide/16 v9, -0x1

    .line 953
    :goto_4
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v6, v3, Lio/github/ybshayu/ns/data/DataHub$Weather;->city:Ljava/lang/String;

    if-eqz v6, :cond_a

    iget-object v6, v3, Lio/github/ybshayu/ns/data/DataHub$Weather;->city:Ljava/lang/String;

    invoke-virtual {v6}, Ljava/lang/String;->length()I

    move-result v6

    if-nez v6, :cond_9

    goto :goto_5

    :cond_9
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v13, v3, Lio/github/ybshayu/ns/data/DataHub$Weather;->city:Ljava/lang/String;

    invoke-virtual {v6, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v13, " "

    invoke-virtual {v6, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    goto :goto_6

    :cond_a
    :goto_5
    const-string v6, ""

    :goto_6
    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v3, v3, Lio/github/ybshayu/ns/data/DataHub$Weather;->temp:I

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, "\u00b0"

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 955
    cmp-long v5, v9, v11

    if-ltz v5, :cond_b

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, " \u00b7 "

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v9, v10}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 956
    :cond_b
    iget-object v4, v0, Lio/github/ybshayu/ns/ui/page/SettingsPage;->healthWeather:Landroid/widget/TextView;

    const-wide/16 v5, 0x1e

    cmp-long v11, v9, v5

    if-lez v11, :cond_c

    const/16 v5, -0x4ec3

    goto :goto_7

    :cond_c
    const v5, -0xcb3885

    :goto_7
    invoke-static {v4, v3, v5}, Lio/github/ybshayu/ns/ui/page/SettingsPage;->setHealth(Landroid/widget/TextView;Ljava/lang/String;I)V

    .line 957
    goto :goto_8

    .line 958
    :cond_d
    iget-object v3, v0, Lio/github/ybshayu/ns/ui/page/SettingsPage;->healthWeather:Landroid/widget/TextView;

    const-string v4, "\u4e0d\u53ef\u7528"

    invoke-static {v3, v4, v7}, Lio/github/ybshayu/ns/ui/page/SettingsPage;->setHealth(Landroid/widget/TextView;Ljava/lang/String;I)V

    .line 962
    :goto_8
    iget-object v3, v2, Lio/github/ybshayu/ns/data/DataHub;->conn:Lio/github/ybshayu/ns/data/DataHub$Conn;

    .line 963
    iget-boolean v4, v3, Lio/github/ybshayu/ns/data/DataHub$Conn;->wifi:Z

    if-eqz v4, :cond_e

    const-string v4, "WiFi"

    goto :goto_9

    :cond_e
    iget-boolean v4, v3, Lio/github/ybshayu/ns/data/DataHub$Conn;->hotspot:Z

    if-eqz v4, :cond_f

    const-string v4, "\u70ed\u70b9"

    goto :goto_9

    :cond_f
    const-string v4, "\u65e0\u7f51\u7edc"

    .line 964
    :goto_9
    iget-boolean v5, v3, Lio/github/ybshayu/ns/data/DataHub$Conn;->bluetooth:Z

    if-eqz v5, :cond_10

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, " \u00b7 \u84dd\u7259\u5f00"

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 965
    :cond_10
    iget-object v5, v0, Lio/github/ybshayu/ns/ui/page/SettingsPage;->healthNet:Landroid/widget/TextView;

    iget-boolean v6, v3, Lio/github/ybshayu/ns/data/DataHub$Conn;->wifi:Z

    if-nez v6, :cond_11

    iget-boolean v3, v3, Lio/github/ybshayu/ns/data/DataHub$Conn;->hotspot:Z

    if-eqz v3, :cond_12

    :cond_11
    const v7, -0xcb3885

    :cond_12
    invoke-static {v5, v4, v7}, Lio/github/ybshayu/ns/ui/page/SettingsPage;->setHealth(Landroid/widget/TextView;Ljava/lang/String;I)V

    .line 967
    iget-object v2, v2, Lio/github/ybshayu/ns/data/DataHub;->carPos:Lio/github/ybshayu/ns/data/DataHub$CarPos;

    invoke-virtual {v2}, Lio/github/ybshayu/ns/data/DataHub$CarPos;->valid()Z

    move-result v2

    .line 968
    iget-object v3, v0, Lio/github/ybshayu/ns/ui/page/SettingsPage;->healthGps:Landroid/widget/TextView;

    if-eqz v2, :cond_13

    const-string v4, "\u5df2\u5b9a\u4f4d\uff08\u9ad8\u5fb7\uff09"

    goto :goto_a

    :cond_13
    const-string v4, "\u65e0\u5b9a\u4f4d"

    .line 969
    :goto_a
    if-eqz v2, :cond_14

    const v2, -0xcb3885

    goto :goto_b

    :cond_14
    const v2, -0x615748

    .line 968
    :goto_b
    invoke-static {v3, v4, v2}, Lio/github/ybshayu/ns/ui/page/SettingsPage;->setHealth(Landroid/widget/TextView;Ljava/lang/String;I)V

    .line 971
    invoke-virtual {v1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1}, Lio/github/ybshayu/ns/diag/FlightLog;->get(Landroid/content/Context;)Lio/github/ybshayu/ns/diag/FlightLog;

    move-result-object v1

    invoke-virtual {v1}, Lio/github/ybshayu/ns/diag/FlightLog;->isLogEnabled()Z

    move-result v1

    .line 972
    iget-object v2, v0, Lio/github/ybshayu/ns/ui/page/SettingsPage;->healthLog:Landroid/widget/TextView;

    if-eqz v1, :cond_15

    const-string v3, "\u5df2\u5f00\u542f"

    goto :goto_c

    :cond_15
    const-string v3, "\u5df2\u5173\u95ed"

    .line 973
    :goto_c
    if-eqz v1, :cond_16

    goto :goto_d

    :cond_16
    const v8, -0x615748

    .line 972
    :goto_d
    invoke-static {v2, v3, v8}, Lio/github/ybshayu/ns/ui/page/SettingsPage;->setHealth(Landroid/widget/TextView;Ljava/lang/String;I)V

    .line 974
    return-void

    .line 923
    :cond_17
    :goto_e
    return-void
.end method

.method private retintCityChips(Landroid/view/View;I)V
    .locals 3

    .line 842
    instance-of v0, p1, Landroid/widget/TextView;

    const/4 v1, 0x0

    if-eqz v0, :cond_4

    invoke-virtual {p1}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v0

    instance-of v0, v0, [Ljava/lang/String;

    if-eqz v0, :cond_4

    .line 843
    invoke-virtual {p1}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ljava/lang/String;

    .line 844
    nop

    .line 846
    const/4 v2, 0x1

    :try_start_0
    aget-object v0, v0, v2

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 848
    goto :goto_0

    .line 847
    :catchall_0
    move-exception v0

    const/4 v0, 0x0

    .line 849
    :goto_0
    if-ne v0, p2, :cond_0

    const/4 v1, 0x1

    .line 850
    :cond_0
    move-object p2, p1

    check-cast p2, Landroid/widget/TextView;

    const v0, -0xb25c01

    if-eqz v1, :cond_1

    const v2, -0xb25c01

    goto :goto_1

    :cond_1
    const v2, -0xd0a07

    :goto_1
    invoke-virtual {p2, v2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 851
    const/high16 p2, 0x41500000    # 13.0f

    if-eqz v1, :cond_2

    const v2, 0x3d4da3ff

    goto :goto_2

    :cond_2
    const v2, 0x17ffffff

    .line 852
    :goto_2
    if-eqz v1, :cond_3

    goto :goto_3

    :cond_3
    const v0, 0x1affffff

    .line 851
    :goto_3
    invoke-static {p2, v2, v0}, Lio/github/ybshayu/ns/ui/Ui;->glass(FII)Landroid/graphics/drawable/GradientDrawable;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 853
    return-void

    .line 855
    :cond_4
    instance-of v0, p1, Landroid/view/ViewGroup;

    if-eqz v0, :cond_5

    .line 856
    check-cast p1, Landroid/view/ViewGroup;

    .line 857
    nop

    :goto_4
    invoke-virtual {p1}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v0

    if-ge v1, v0, :cond_5

    invoke-virtual {p1, v1}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    invoke-direct {p0, v0, p2}, Lio/github/ybshayu/ns/ui/page/SettingsPage;->retintCityChips(Landroid/view/View;I)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_4

    .line 859
    :cond_5
    return-void
.end method

.method private rowToggle(Landroid/content/Context;ILjava/lang/String;Ljava/lang/String;)Landroid/view/View;
    .locals 15

    .line 449
    move-object v0, p0

    move-object/from16 v1, p1

    move/from16 v2, p2

    invoke-static/range {p1 .. p1}, Lio/github/ybshayu/ns/ui/Ui;->row(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v3

    .line 450
    const/16 v4, 0x10

    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 451
    const/4 v4, 0x2

    const/16 v5, 0xb

    invoke-virtual {v3, v4, v5, v4, v5}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 453
    invoke-static/range {p1 .. p1}, Lio/github/ybshayu/ns/ui/Ui;->col(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v4

    .line 454
    const/high16 v5, 0x41600000    # 14.0f

    const v6, -0xd0a07

    const/4 v7, 0x0

    move-object/from16 v8, p3

    invoke-static {v1, v8, v5, v6, v7}, Lio/github/ybshayu/ns/ui/Ui;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v5

    invoke-virtual {v4, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 455
    const/high16 v5, 0x41300000    # 11.0f

    move-object/from16 v8, p4

    invoke-static {v1, v8, v5, v6, v7}, Lio/github/ybshayu/ns/ui/Ui;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v5

    .line 456
    const v6, 0x3ecccccd    # 0.4f

    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setAlpha(F)V

    .line 457
    const/4 v8, -0x2

    const/4 v9, -0x2

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x2

    const/4 v13, 0x0

    const/4 v14, 0x0

    invoke-static/range {v8 .. v14}, Lio/github/ybshayu/ns/ui/Ui;->lpm(IIFIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v6

    invoke-virtual {v4, v5, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 458
    const/4 v5, -0x2

    const/high16 v6, 0x3f800000    # 1.0f

    invoke-static {v7, v5, v6}, Lio/github/ybshayu/ns/ui/Ui;->lp(IIF)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v6

    invoke-virtual {v3, v4, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 460
    iget-object v4, v0, Lio/github/ybshayu/ns/ui/page/SettingsPage;->switches:[Landroid/view/View;

    new-instance v6, Lio/github/ybshayu/ns/ui/page/SettingsPage$7;

    invoke-direct {v6, p0, v2}, Lio/github/ybshayu/ns/ui/page/SettingsPage$7;-><init>(Lio/github/ybshayu/ns/ui/page/SettingsPage;I)V

    invoke-virtual {p0, v1, v7, v6}, Lio/github/ybshayu/ns/ui/page/SettingsPage;->toggle(Landroid/content/Context;ZLandroid/view/View$OnClickListener;)Landroid/view/View;

    move-result-object v6

    aput-object v6, v4, v2

    .line 467
    iget-object v4, v0, Lio/github/ybshayu/ns/ui/page/SettingsPage;->switches:[Landroid/view/View;

    aget-object v2, v4, v2

    const/16 v4, 0x2e

    const/16 v6, 0x1a

    invoke-static {v4, v6}, Lio/github/ybshayu/ns/ui/Ui;->lp(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v4

    invoke-virtual {v3, v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 469
    invoke-static/range {p1 .. p1}, Lio/github/ybshayu/ns/ui/Ui;->frame(Landroid/content/Context;)Landroid/widget/FrameLayout;

    move-result-object v2

    .line 470
    new-instance v4, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v6, -0x1

    invoke-direct {v4, v6, v5}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v3, v4}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 472
    new-instance v3, Landroid/view/View;

    invoke-direct {v3, v1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 473
    const v1, 0x12ffffff

    invoke-virtual {v3, v1}, Landroid/view/View;->setBackgroundColor(I)V

    .line 474
    const/4 v4, -0x1

    const/4 v5, 0x1

    const/16 v6, 0x50

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    invoke-static/range {v4 .. v10}, Lio/github/ybshayu/ns/ui/Ui;->flpm(IIIIIII)Landroid/widget/FrameLayout$LayoutParams;

    move-result-object v1

    invoke-virtual {v2, v3, v1}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 475
    return-object v2
.end method

.method private static setHealth(Landroid/widget/TextView;Ljava/lang/String;I)V
    .locals 1

    .line 906
    if-nez p0, :cond_0

    return-void

    .line 907
    :cond_0
    invoke-virtual {p0}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v0

    invoke-interface {v0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    invoke-virtual {p0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 908
    :cond_1
    invoke-virtual {p0, p2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 909
    return-void
.end method

.method private showChangelog()V
    .locals 18

    .line 664
    move-object/from16 v0, p0

    invoke-direct/range {p0 .. p0}, Lio/github/ybshayu/ns/ui/page/SettingsPage;->dismissChangelog()V

    .line 665
    invoke-virtual/range {p0 .. p0}, Lio/github/ybshayu/ns/ui/page/SettingsPage;->getContext()Landroid/content/Context;

    move-result-object v1

    .line 666
    invoke-static {v1}, Lio/github/ybshayu/ns/ui/Ui;->frame(Landroid/content/Context;)Landroid/widget/FrameLayout;

    move-result-object v2

    .line 669
    const v3, -0x5faf8f6

    invoke-virtual {v2, v3}, Landroid/widget/FrameLayout;->setBackgroundColor(I)V

    .line 670
    const/4 v3, 0x1

    invoke-virtual {v2, v3}, Landroid/widget/FrameLayout;->setClickable(Z)V

    .line 672
    invoke-static {v1}, Lio/github/ybshayu/ns/ui/Ui;->col(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v4

    .line 673
    const/16 v5, 0x24

    const/16 v6, 0x1e

    invoke-virtual {v4, v5, v6, v5, v6}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 674
    new-instance v5, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v6, -0x1

    invoke-direct {v5, v6, v6}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v4, v5}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 677
    invoke-static {v1}, Lio/github/ybshayu/ns/ui/Ui;->row(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v5

    .line 678
    const/16 v7, 0x10

    invoke-virtual {v5, v7}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 679
    const-string v7, "\u66f4\u65b0\u8bb0\u5f55"

    const/high16 v8, 0x41a00000    # 20.0f

    const v9, -0xd0a07

    invoke-static {v1, v7, v8, v9, v3}, Lio/github/ybshayu/ns/ui/Ui;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v3

    invoke-virtual {v5, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 680
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "v"

    invoke-virtual {v3, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-direct/range {p0 .. p0}, Lio/github/ybshayu/ns/ui/page/SettingsPage;->appVersionName()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v3, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v7, " ("

    invoke-virtual {v3, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-direct/range {p0 .. p0}, Lio/github/ybshayu/ns/ui/page/SettingsPage;->appVersionCode()I

    move-result v7

    invoke-virtual {v3, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v7, ")"

    invoke-virtual {v3, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const/high16 v7, 0x41400000    # 12.0f

    const/4 v8, 0x0

    invoke-static {v1, v3, v7, v9, v8}, Lio/github/ybshayu/ns/ui/Ui;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v3

    .line 682
    const v10, 0x3f0ccccd    # 0.55f

    invoke-virtual {v3, v10}, Landroid/widget/TextView;->setAlpha(F)V

    .line 683
    const/4 v11, -0x2

    const/4 v12, -0x2

    const/4 v13, 0x0

    const/16 v14, 0xc

    const/4 v15, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x0

    invoke-static/range {v11 .. v17}, Lio/github/ybshayu/ns/ui/Ui;->lpm(IIFIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v10

    invoke-virtual {v5, v3, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 685
    invoke-static {v1}, Lio/github/ybshayu/ns/ui/Ui;->spacer(Landroid/content/Context;)Landroid/view/View;

    move-result-object v3

    invoke-virtual {v5, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 687
    const-string v3, "\u5173\u95ed"

    const/high16 v10, 0x41600000    # 14.0f

    invoke-static {v1, v3, v10, v9, v8}, Lio/github/ybshayu/ns/ui/Ui;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v3

    .line 688
    const v10, 0xfffffff

    const v11, 0x28ffffff

    invoke-static {v7, v10, v11}, Lio/github/ybshayu/ns/ui/Ui;->glass(FII)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v7

    invoke-virtual {v3, v7}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 689
    const/16 v7, 0x12

    const/16 v10, 0xa

    invoke-virtual {v3, v7, v10, v7, v10}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 690
    new-instance v7, Lio/github/ybshayu/ns/ui/page/SettingsPage$12;

    invoke-direct {v7, v0}, Lio/github/ybshayu/ns/ui/page/SettingsPage$12;-><init>(Lio/github/ybshayu/ns/ui/page/SettingsPage;)V

    invoke-virtual {v3, v7}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 695
    invoke-virtual {v5, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 696
    const/4 v3, -0x2

    invoke-static {v6, v3}, Lio/github/ybshayu/ns/ui/Ui;->lp(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v7

    invoke-virtual {v4, v5, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 698
    new-instance v5, Landroid/widget/ScrollView;

    invoke-direct {v5, v1}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    .line 699
    invoke-virtual {v5, v8}, Landroid/widget/ScrollView;->setVerticalScrollBarEnabled(Z)V

    .line 700
    invoke-direct/range {p0 .. p0}, Lio/github/ybshayu/ns/ui/page/SettingsPage;->readChangelog()Ljava/lang/String;

    move-result-object v7

    const/high16 v10, 0x41500000    # 13.0f

    invoke-static {v1, v7, v10, v9, v8}, Lio/github/ybshayu/ns/ui/Ui;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v1

    .line 701
    const/4 v7, 0x0

    const v8, 0x3fb9999a    # 1.45f

    invoke-virtual {v1, v7, v8}, Landroid/widget/TextView;->setLineSpacing(FF)V

    .line 702
    new-instance v7, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v7, v6, v3}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v5, v1, v7}, Landroid/widget/ScrollView;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 704
    const/4 v8, -0x1

    const/4 v9, 0x0

    const/high16 v10, 0x3f800000    # 1.0f

    const/4 v11, 0x0

    const/16 v12, 0xe

    const/4 v13, 0x0

    const/4 v14, 0x0

    invoke-static/range {v8 .. v14}, Lio/github/ybshayu/ns/ui/Ui;->lpm(IIFIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v1

    invoke-virtual {v4, v5, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 706
    iget-object v1, v0, Lio/github/ybshayu/ns/ui/page/SettingsPage;->host:Lio/github/ybshayu/ns/ui/page/Page$Host;

    if-eqz v1, :cond_0

    iget-object v1, v0, Lio/github/ybshayu/ns/ui/page/SettingsPage;->host:Lio/github/ybshayu/ns/ui/page/Page$Host;

    invoke-interface {v1}, Lio/github/ybshayu/ns/ui/page/Page$Host;->overlayHost()Landroid/view/ViewGroup;

    move-result-object v1

    if-eqz v1, :cond_0

    .line 707
    iget-object v1, v0, Lio/github/ybshayu/ns/ui/page/SettingsPage;->host:Lio/github/ybshayu/ns/ui/page/Page$Host;

    invoke-interface {v1}, Lio/github/ybshayu/ns/ui/page/Page$Host;->overlayHost()Landroid/view/ViewGroup;

    move-result-object v1

    goto :goto_0

    :cond_0
    move-object v1, v0

    .line 708
    :goto_0
    new-instance v3, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v3, v6, v6}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v2, v3}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 710
    invoke-virtual {v2}, Landroid/widget/FrameLayout;->bringToFront()V

    .line 711
    iput-object v2, v0, Lio/github/ybshayu/ns/ui/page/SettingsPage;->changelogOverlay:Landroid/view/View;

    .line 712
    return-void
.end method

.method private showCityPicker()V
    .locals 24

    .line 542
    move-object/from16 v0, p0

    iget-object v1, v0, Lio/github/ybshayu/ns/ui/page/SettingsPage;->cityOverlay:Landroid/widget/FrameLayout;

    const/4 v2, 0x0

    if-eqz v1, :cond_0

    .line 543
    invoke-virtual {v1, v2}, Landroid/widget/FrameLayout;->setVisibility(I)V

    .line 544
    return-void

    .line 546
    :cond_0
    invoke-virtual/range {p0 .. p0}, Lio/github/ybshayu/ns/ui/page/SettingsPage;->getContext()Landroid/content/Context;

    move-result-object v1

    .line 547
    invoke-static {v1}, Lio/github/ybshayu/ns/ui/Ui;->frame(Landroid/content/Context;)Landroid/widget/FrameLayout;

    move-result-object v3

    .line 548
    const v4, -0x19f7f4ee

    invoke-virtual {v3, v4}, Landroid/widget/FrameLayout;->setBackgroundColor(I)V

    .line 549
    const/16 v4, 0x76

    const/16 v5, 0x1e

    invoke-virtual {v3, v5, v5, v5, v4}, Landroid/widget/FrameLayout;->setPadding(IIII)V

    .line 550
    const/4 v4, 0x1

    invoke-virtual {v3, v4}, Landroid/widget/FrameLayout;->setClickable(Z)V

    .line 552
    invoke-static {v1}, Lio/github/ybshayu/ns/ui/Ui;->col(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v5

    .line 553
    new-instance v6, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v7, -0x1

    invoke-direct {v6, v7, v7}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v3, v5, v6}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 556
    invoke-static {v1}, Lio/github/ybshayu/ns/ui/Ui;->row(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v6

    .line 557
    const/16 v8, 0x10

    invoke-virtual {v6, v8}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 558
    const/high16 v8, 0x41a00000    # 20.0f

    const-string v9, "\u5929\u6c14\u57ce\u5e02"

    const v10, -0xd0a07

    invoke-static {v1, v9, v8, v10, v4}, Lio/github/ybshayu/ns/ui/Ui;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v8

    invoke-virtual {v6, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 559
    const/high16 v8, 0x41300000    # 11.0f

    const-string v9, "\u9ad8\u5fb7\u5929\u6c14 \u00b7 \u4e0d\u7528 key \u00b7 \u9ed8\u8ba4\u81ea\u52a8\u5b9a\u4f4d\uff08GPS / \u7f51\u7edc\uff09"

    invoke-static {v1, v9, v8, v10, v2}, Lio/github/ybshayu/ns/ui/Ui;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v8

    .line 561
    const v9, 0x3ee66666    # 0.45f

    invoke-virtual {v8, v9}, Landroid/widget/TextView;->setAlpha(F)V

    .line 562
    const/4 v11, -0x2

    const/4 v12, -0x2

    const/4 v13, 0x0

    const/16 v14, 0xc

    const/4 v15, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x0

    invoke-static/range {v11 .. v17}, Lio/github/ybshayu/ns/ui/Ui;->lpm(IIFIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v9

    invoke-virtual {v6, v8, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 564
    invoke-static {v1}, Lio/github/ybshayu/ns/ui/Ui;->spacer(Landroid/content/Context;)Landroid/view/View;

    move-result-object v8

    invoke-virtual {v6, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 566
    const-string v8, "\u7acb\u5373\u5237\u65b0"

    const/high16 v9, 0x41600000    # 14.0f

    invoke-static {v1, v8, v9, v10, v4}, Lio/github/ybshayu/ns/ui/Ui;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v8

    .line 567
    const/high16 v11, 0x41500000    # 13.0f

    const v12, 0x3d4da3ff

    const v13, -0xb25c01

    invoke-static {v11, v12, v13}, Lio/github/ybshayu/ns/ui/Ui;->glass(FII)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v11

    invoke-virtual {v8, v11}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 568
    const/16 v11, 0x14

    const/16 v12, 0xa

    invoke-virtual {v8, v11, v12, v11, v12}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 569
    new-instance v11, Lio/github/ybshayu/ns/ui/page/SettingsPage$9;

    invoke-direct {v11, v0}, Lio/github/ybshayu/ns/ui/page/SettingsPage$9;-><init>(Lio/github/ybshayu/ns/ui/page/SettingsPage;)V

    invoke-virtual {v8, v11}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 574
    invoke-virtual {v6, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 577
    const-string v8, "\u7f51\u7edc\u8bca\u65ad"

    invoke-static {v1, v8, v9, v10, v2}, Lio/github/ybshayu/ns/ui/Ui;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v8

    .line 578
    const/high16 v11, 0x41400000    # 12.0f

    const v13, 0xfffffff

    const v14, 0x28ffffff

    invoke-static {v11, v13, v14}, Lio/github/ybshayu/ns/ui/Ui;->glass(FII)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v15

    invoke-virtual {v8, v15}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 579
    const/16 v15, 0x12

    invoke-virtual {v8, v15, v12, v15, v12}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 580
    new-instance v4, Lio/github/ybshayu/ns/ui/page/SettingsPage$10;

    invoke-direct {v4, v0}, Lio/github/ybshayu/ns/ui/page/SettingsPage$10;-><init>(Lio/github/ybshayu/ns/ui/page/SettingsPage;)V

    invoke-virtual {v8, v4}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 585
    const/16 v17, -0x2

    const/16 v18, -0x2

    const/16 v19, 0x0

    const/16 v20, 0xc

    const/16 v21, 0x0

    const/16 v22, 0x0

    const/16 v23, 0x0

    invoke-static/range {v17 .. v23}, Lio/github/ybshayu/ns/ui/Ui;->lpm(IIFIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v4

    invoke-virtual {v6, v8, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 588
    const-string v4, "\u5173\u95ed"

    invoke-static {v1, v4, v9, v10, v2}, Lio/github/ybshayu/ns/ui/Ui;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v4

    .line 589
    invoke-static {v11, v13, v14}, Lio/github/ybshayu/ns/ui/Ui;->glass(FII)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v8

    invoke-virtual {v4, v8}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 590
    invoke-virtual {v4, v15, v12, v15, v12}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 591
    new-instance v8, Lio/github/ybshayu/ns/ui/page/SettingsPage$11;

    invoke-direct {v8, v0}, Lio/github/ybshayu/ns/ui/page/SettingsPage$11;-><init>(Lio/github/ybshayu/ns/ui/page/SettingsPage;)V

    invoke-virtual {v4, v8}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 596
    const/4 v9, -0x2

    const/4 v10, -0x2

    const/4 v11, 0x0

    const/16 v12, 0xc

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    invoke-static/range {v9 .. v15}, Lio/github/ybshayu/ns/ui/Ui;->lpm(IIFIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v8

    invoke-virtual {v6, v4, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 598
    const/4 v4, -0x2

    invoke-static {v7, v4}, Lio/github/ybshayu/ns/ui/Ui;->lp(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v8

    invoke-virtual {v5, v6, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 600
    new-instance v6, Landroid/widget/ScrollView;

    invoke-direct {v6, v1}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    .line 601
    invoke-virtual {v6, v2}, Landroid/widget/ScrollView;->setVerticalScrollBarEnabled(Z)V

    .line 602
    invoke-static {v1}, Lio/github/ybshayu/ns/ui/Ui;->col(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v8

    .line 603
    new-instance v9, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v9, v7, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v6, v8, v9}, Landroid/widget/ScrollView;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 605
    const/16 v17, -0x1

    const/16 v18, 0x0

    const/high16 v19, 0x3f800000    # 1.0f

    const/16 v20, 0x0

    const/16 v21, 0xe

    invoke-static/range {v17 .. v23}, Lio/github/ybshayu/ns/ui/Ui;->lpm(IIFIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v4

    invoke-virtual {v5, v6, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 608
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    .line 609
    const/4 v5, 0x2

    new-array v5, v5, [Ljava/lang/String;

    const-string v6, "\u81ea\u52a8\u5b9a\u4f4d"

    aput-object v6, v5, v2

    const-string v6, "0"

    const/4 v9, 0x1

    aput-object v6, v5, v9

    invoke-virtual {v4, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 610
    sget-object v5, Lio/github/ybshayu/ns/data/WeatherCities;->LIST:[[Ljava/lang/String;

    array-length v6, v5

    const/4 v9, 0x0

    :goto_0
    if-ge v9, v6, :cond_1

    aget-object v10, v5, v9

    invoke-virtual {v4, v10}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v9, v9, 0x1

    goto :goto_0

    .line 613
    :cond_1
    const/4 v5, 0x0

    :goto_1
    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    move-result v6

    if-ge v5, v6, :cond_7

    .line 614
    invoke-static {v1}, Lio/github/ybshayu/ns/ui/Ui;->row(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v6

    .line 615
    const/4 v9, 0x0

    :goto_2
    const/4 v10, 0x6

    const/16 v11, 0x8

    if-ge v9, v10, :cond_5

    .line 616
    add-int v10, v5, v9

    .line 617
    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    move-result v12

    if-ge v10, v12, :cond_3

    .line 618
    invoke-virtual {v4, v10}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, [Ljava/lang/String;

    invoke-direct {v0, v1, v10}, Lio/github/ybshayu/ns/ui/page/SettingsPage;->cityChip(Landroid/content/Context;[Ljava/lang/String;)Landroid/view/View;

    move-result-object v10

    const/4 v12, 0x0

    const/16 v13, 0x28

    const/high16 v14, 0x3f800000    # 1.0f

    .line 619
    if-nez v9, :cond_2

    const/4 v15, 0x0

    goto :goto_3

    :cond_2
    const/16 v15, 0x8

    :goto_3
    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    invoke-static/range {v12 .. v18}, Lio/github/ybshayu/ns/ui/Ui;->lpm(IIFIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v11

    .line 618
    invoke-virtual {v6, v10, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    goto :goto_5

    .line 621
    :cond_3
    invoke-static {v1}, Lio/github/ybshayu/ns/ui/Ui;->spacer(Landroid/content/Context;)Landroid/view/View;

    move-result-object v10

    const/4 v12, 0x0

    const/4 v13, 0x1

    const/high16 v14, 0x3f800000    # 1.0f

    if-nez v9, :cond_4

    const/4 v15, 0x0

    goto :goto_4

    :cond_4
    const/16 v15, 0x8

    :goto_4
    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    invoke-static/range {v12 .. v18}, Lio/github/ybshayu/ns/ui/Ui;->lpm(IIFIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v11

    invoke-virtual {v6, v10, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 615
    :goto_5
    add-int/lit8 v9, v9, 0x1

    goto :goto_2

    .line 624
    :cond_5
    const/4 v10, -0x1

    const/16 v9, 0x28

    const/4 v12, 0x0

    const/4 v13, 0x0

    if-nez v5, :cond_6

    const/4 v14, 0x0

    goto :goto_6

    :cond_6
    const/16 v14, 0x8

    :goto_6
    const/4 v15, 0x0

    const/16 v16, 0x0

    move v11, v9

    invoke-static/range {v10 .. v16}, Lio/github/ybshayu/ns/ui/Ui;->lpm(IIFIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v9

    invoke-virtual {v8, v6, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 613
    add-int/lit8 v5, v5, 0x6

    goto :goto_1

    .line 627
    :cond_7
    new-instance v1, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v1, v7, v7}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v3, v1}, Lio/github/ybshayu/ns/ui/page/SettingsPage;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 629
    iput-object v3, v0, Lio/github/ybshayu/ns/ui/page/SettingsPage;->cityOverlay:Landroid/widget/FrameLayout;

    .line 630
    invoke-direct/range {p0 .. p0}, Lio/github/ybshayu/ns/ui/page/SettingsPage;->refreshCityChips()V

    .line 631
    return-void
.end method

.method private showNetDiag()V
    .locals 3

    .line 794
    iget-object v0, p0, Lio/github/ybshayu/ns/ui/page/SettingsPage;->diagOverlay:Lio/github/ybshayu/ns/ui/page/NetDiagOverlay;

    if-eqz v0, :cond_0

    .line 795
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lio/github/ybshayu/ns/ui/page/NetDiagOverlay;->setVisibility(I)V

    .line 796
    return-void

    .line 798
    :cond_0
    new-instance v0, Lio/github/ybshayu/ns/ui/page/NetDiagOverlay;

    invoke-virtual {p0}, Lio/github/ybshayu/ns/ui/page/SettingsPage;->getContext()Landroid/content/Context;

    move-result-object v1

    new-instance v2, Lio/github/ybshayu/ns/ui/page/SettingsPage$14;

    invoke-direct {v2, p0}, Lio/github/ybshayu/ns/ui/page/SettingsPage$14;-><init>(Lio/github/ybshayu/ns/ui/page/SettingsPage;)V

    invoke-direct {v0, v1, v2}, Lio/github/ybshayu/ns/ui/page/NetDiagOverlay;-><init>(Landroid/content/Context;Lio/github/ybshayu/ns/ui/page/NetDiagOverlay$Listener;)V

    iput-object v0, p0, Lio/github/ybshayu/ns/ui/page/SettingsPage;->diagOverlay:Lio/github/ybshayu/ns/ui/page/NetDiagOverlay;

    .line 810
    new-instance v1, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v2, -0x1

    invoke-direct {v1, v2, v2}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p0, v0, v1}, Lio/github/ybshayu/ns/ui/page/SettingsPage;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 812
    return-void
.end method

.method private static slotName(I)Ljava/lang/String;
    .locals 4

    .line 439
    const/4 v0, 0x0

    const/4 v1, 0x0

    :goto_0
    sget-object v2, Lio/github/ybshayu/ns/ui/page/SettingsPage;->SECTIONS:[[I

    array-length v3, v2

    if-ge v1, v3, :cond_2

    .line 440
    aget-object v3, v2, v1

    aget v3, v3, v0

    if-ne v3, p0, :cond_0

    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v0, Lio/github/ybshayu/ns/ui/page/SettingsPage;->SECTION_NAMES:[Ljava/lang/String;

    aget-object v0, v0, v1

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "\u00b7\u663c\u95f4"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 441
    :cond_0
    aget-object v2, v2, v1

    const/4 v3, 0x1

    aget v2, v2, v3

    if-ne v2, p0, :cond_1

    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v0, Lio/github/ybshayu/ns/ui/page/SettingsPage;->SECTION_NAMES:[Ljava/lang/String;

    aget-object v0, v0, v1

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "\u00b7\u591c\u95f4"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 439
    :cond_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 443
    :cond_2
    const-string p0, "\u989c\u8272"

    return-object p0
.end method

.method private swatch(Landroid/content/Context;III)Landroid/view/View;
    .locals 4

    .line 407
    sget-object v0, Lio/github/ybshayu/ns/ui/page/SettingsPage;->SWATCHES:[I

    aget v0, v0, p3

    .line 408
    const/4 v1, 0x1

    if-nez p4, :cond_0

    if-eqz p3, :cond_1

    :cond_0
    if-eqz p4, :cond_2

    if-ne v0, p4, :cond_2

    :cond_1
    const/4 p4, 0x1

    goto :goto_0

    :cond_2
    const/4 p4, 0x0

    .line 410
    :goto_0
    new-instance v2, Landroid/view/View;

    invoke-direct {v2, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 411
    new-instance p1, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {p1}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 412
    invoke-virtual {p1, v1}, Landroid/graphics/drawable/GradientDrawable;->setShape(I)V

    .line 413
    const/4 v3, 0x4

    if-nez p3, :cond_4

    .line 414
    const v0, 0x33888888

    invoke-virtual {p1, v0}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 415
    if-eqz p4, :cond_3

    goto :goto_1

    :cond_3
    const/4 v3, 0x2

    :goto_1
    const p4, -0x777778

    invoke-virtual {p1, v3, p4}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    goto :goto_3

    .line 417
    :cond_4
    invoke-virtual {p1, v0}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 418
    if-eqz p4, :cond_5

    const/4 v1, 0x4

    :cond_5
    if-eqz p4, :cond_6

    const/16 p4, -0x60bd

    goto :goto_2

    :cond_6
    const/high16 p4, 0x66000000

    :goto_2
    invoke-virtual {p1, v1, p4}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 420
    :goto_3
    invoke-virtual {v2, p1}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 421
    new-instance p1, Lio/github/ybshayu/ns/ui/page/SettingsPage$6;

    invoke-direct {p1, p0, p2, p3}, Lio/github/ybshayu/ns/ui/page/SettingsPage$6;-><init>(Lio/github/ybshayu/ns/ui/page/SettingsPage;II)V

    invoke-virtual {v2, p1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 435
    return-object v2
.end method

.method private sys(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/view/View;
    .locals 11

    .line 977
    invoke-static {p1}, Lio/github/ybshayu/ns/ui/Ui;->row(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v0

    .line 978
    const/16 v1, 0x10

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 979
    const/4 v1, 0x2

    const/16 v2, 0xb

    invoke-virtual {v0, v1, v2, v1, v2}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 980
    new-instance v1, Lio/github/ybshayu/ns/ui/page/SettingsPage$17;

    invoke-direct {v1, p0, p4}, Lio/github/ybshayu/ns/ui/page/SettingsPage$17;-><init>(Lio/github/ybshayu/ns/ui/page/SettingsPage;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 995
    invoke-static {p1}, Lio/github/ybshayu/ns/ui/Ui;->col(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object p4

    .line 996
    const/high16 v1, 0x41600000    # 14.0f

    const v2, -0xd0a07

    const/4 v3, 0x0

    invoke-static {p1, p2, v1, v2, v3}, Lio/github/ybshayu/ns/ui/Ui;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object p2

    invoke-virtual {p4, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 997
    const/high16 p2, 0x41300000    # 11.0f

    invoke-static {p1, p3, p2, v2, v3}, Lio/github/ybshayu/ns/ui/Ui;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object p2

    .line 998
    const p3, 0x3ecccccd    # 0.4f

    invoke-virtual {p2, p3}, Landroid/widget/TextView;->setAlpha(F)V

    .line 999
    const/4 v4, -0x2

    const/4 v5, -0x2

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x2

    const/4 v9, 0x0

    const/4 v10, 0x0

    invoke-static/range {v4 .. v10}, Lio/github/ybshayu/ns/ui/Ui;->lpm(IIFIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object p3

    invoke-virtual {p4, p2, p3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1000
    const/4 p2, -0x2

    const/high16 p3, 0x3f800000    # 1.0f

    invoke-static {v3, p2, p3}, Lio/github/ybshayu/ns/ui/Ui;->lp(IIF)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object p3

    invoke-virtual {v0, p4, p3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1001
    const-string p3, "\u203a"

    const/high16 p4, 0x41900000    # 18.0f

    invoke-static {p1, p3, p4, v2, v3}, Lio/github/ybshayu/ns/ui/Ui;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object p3

    .line 1002
    const p4, 0x3eb33333    # 0.35f

    invoke-virtual {p3, p4}, Landroid/widget/TextView;->setAlpha(F)V

    .line 1003
    invoke-virtual {v0, p3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1005
    invoke-static {p1}, Lio/github/ybshayu/ns/ui/Ui;->frame(Landroid/content/Context;)Landroid/widget/FrameLayout;

    move-result-object p3

    .line 1006
    new-instance p4, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v1, -0x1

    invoke-direct {p4, v1, p2}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p3, v0, p4}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1008
    new-instance p2, Landroid/view/View;

    invoke-direct {p2, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 1009
    const p1, 0x12ffffff

    invoke-virtual {p2, p1}, Landroid/view/View;->setBackgroundColor(I)V

    .line 1010
    const/4 v0, -0x1

    const/4 v1, 0x1

    const/16 v2, 0x50

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    invoke-static/range {v0 .. v6}, Lio/github/ybshayu/ns/ui/Ui;->flpm(IIIIIII)Landroid/widget/FrameLayout$LayoutParams;

    move-result-object p1

    invoke-virtual {p3, p2, p1}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1011
    return-object p3
.end method

.method private weatherRow(Landroid/content/Context;)Landroid/view/View;
    .locals 13

    .line 505
    invoke-static {p1}, Lio/github/ybshayu/ns/ui/Ui;->row(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v0

    .line 506
    const/16 v1, 0x10

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 507
    const/4 v1, 0x2

    const/16 v2, 0xb

    invoke-virtual {v0, v1, v2, v1, v2}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 508
    new-instance v1, Lio/github/ybshayu/ns/ui/page/SettingsPage$8;

    invoke-direct {v1, p0}, Lio/github/ybshayu/ns/ui/page/SettingsPage$8;-><init>(Lio/github/ybshayu/ns/ui/page/SettingsPage;)V

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 514
    invoke-static {p1}, Lio/github/ybshayu/ns/ui/Ui;->col(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v1

    .line 515
    const-string v2, "\u5929\u6c14"

    const/high16 v3, 0x41600000    # 14.0f

    const v4, -0xd0a07

    const/4 v5, 0x0

    invoke-static {p1, v2, v3, v4, v5}, Lio/github/ybshayu/ns/ui/Ui;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 516
    const-string v2, "\u81ea\u52a8\u5b9a\u4f4d"

    const/high16 v3, 0x41300000    # 11.0f

    invoke-static {p1, v2, v3, v4, v5}, Lio/github/ybshayu/ns/ui/Ui;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v2

    iput-object v2, p0, Lio/github/ybshayu/ns/ui/page/SettingsPage;->weaDesc:Landroid/widget/TextView;

    .line 517
    const v3, 0x3ecccccd    # 0.4f

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setAlpha(F)V

    .line 518
    iget-object v2, p0, Lio/github/ybshayu/ns/ui/page/SettingsPage;->weaDesc:Landroid/widget/TextView;

    const/4 v6, -0x2

    const/4 v7, -0x2

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x2

    const/4 v11, 0x0

    const/4 v12, 0x0

    invoke-static/range {v6 .. v12}, Lio/github/ybshayu/ns/ui/Ui;->lpm(IIFIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 520
    const/4 v2, -0x2

    const/high16 v3, 0x3f800000    # 1.0f

    invoke-static {v5, v2, v3}, Lio/github/ybshayu/ns/ui/Ui;->lp(IIF)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v3

    invoke-virtual {v0, v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 522
    const-string v1, "\u203a"

    const/high16 v3, 0x41900000    # 18.0f

    invoke-static {p1, v1, v3, v4, v5}, Lio/github/ybshayu/ns/ui/Ui;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v1

    .line 523
    const v3, 0x3eb33333    # 0.35f

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setAlpha(F)V

    .line 524
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 526
    invoke-static {p1}, Lio/github/ybshayu/ns/ui/Ui;->frame(Landroid/content/Context;)Landroid/widget/FrameLayout;

    move-result-object v1

    .line 527
    new-instance v3, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v4, -0x1

    invoke-direct {v3, v4, v2}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v0, v3}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 529
    new-instance v0, Landroid/view/View;

    invoke-direct {v0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 530
    const p1, 0x12ffffff

    invoke-virtual {v0, p1}, Landroid/view/View;->setBackgroundColor(I)V

    .line 531
    const/4 v2, -0x1

    const/4 v3, 0x1

    const/16 v4, 0x50

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    invoke-static/range {v2 .. v8}, Lio/github/ybshayu/ns/ui/Ui;->flpm(IIIIIII)Landroid/widget/FrameLayout$LayoutParams;

    move-result-object p1

    invoke-virtual {v1, v0, p1}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 532
    return-object v1
.end method


# virtual methods
.method public bind(Lio/github/ybshayu/ns/data/Prefs;)V
    .locals 3

    .line 1030
    iput-object p1, p0, Lio/github/ybshayu/ns/ui/page/SettingsPage;->prefs:Lio/github/ybshayu/ns/data/Prefs;

    .line 1031
    iget-object v0, p0, Lio/github/ybshayu/ns/ui/page/SettingsPage;->switches:[Landroid/view/View;

    const/4 v1, 0x0

    aget-object v0, v0, v1

    invoke-virtual {p1}, Lio/github/ybshayu/ns/data/Prefs;->getNavDim()Z

    move-result v2

    invoke-static {v0, v2}, Lio/github/ybshayu/ns/ui/page/SettingsPage;->setToggleState(Landroid/view/View;Z)V

    .line 1032
    iget-object v0, p0, Lio/github/ybshayu/ns/ui/page/SettingsPage;->switches:[Landroid/view/View;

    const/4 v2, 0x1

    aget-object v0, v0, v2

    invoke-virtual {p1, v1}, Lio/github/ybshayu/ns/data/Prefs;->getNavInfoOn(I)Z

    move-result v1

    invoke-static {v0, v1}, Lio/github/ybshayu/ns/ui/page/SettingsPage;->setToggleState(Landroid/view/View;Z)V

    .line 1033
    iget-object v0, p0, Lio/github/ybshayu/ns/ui/page/SettingsPage;->switches:[Landroid/view/View;

    const/4 v1, 0x2

    aget-object v0, v0, v1

    invoke-virtual {p1, v2}, Lio/github/ybshayu/ns/data/Prefs;->getNavInfoOn(I)Z

    move-result p1

    invoke-static {v0, p1}, Lio/github/ybshayu/ns/ui/page/SettingsPage;->setToggleState(Landroid/view/View;Z)V

    .line 1034
    invoke-virtual {p0}, Lio/github/ybshayu/ns/ui/page/SettingsPage;->refreshSwatches()V

    .line 1035
    invoke-direct {p0}, Lio/github/ybshayu/ns/ui/page/SettingsPage;->refreshCityChips()V

    .line 1036
    return-void
.end method

.method public dismissOverlays()V
    .locals 2

    .line 1016
    invoke-direct {p0}, Lio/github/ybshayu/ns/ui/page/SettingsPage;->dismissChangelog()V

    .line 1017
    iget-object v0, p0, Lio/github/ybshayu/ns/ui/page/SettingsPage;->cityOverlay:Landroid/widget/FrameLayout;

    if-eqz v0, :cond_0

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->setVisibility(I)V

    .line 1018
    :cond_0
    iget-object v0, p0, Lio/github/ybshayu/ns/ui/page/SettingsPage;->diagOverlay:Lio/github/ybshayu/ns/ui/page/NetDiagOverlay;

    if-eqz v0, :cond_2

    .line 1019
    invoke-virtual {v0}, Lio/github/ybshayu/ns/ui/page/NetDiagOverlay;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    .line 1020
    if-eqz v0, :cond_1

    iget-object v1, p0, Lio/github/ybshayu/ns/ui/page/SettingsPage;->diagOverlay:Lio/github/ybshayu/ns/ui/page/NetDiagOverlay;

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    .line 1021
    :cond_1
    const/4 v0, 0x0

    iput-object v0, p0, Lio/github/ybshayu/ns/ui/page/SettingsPage;->diagOverlay:Lio/github/ybshayu/ns/ui/page/NetDiagOverlay;

    .line 1023
    :cond_2
    return-void
.end method

.method public refreshSwatches()V
    .locals 20

    .line 376
    move-object/from16 v0, p0

    iget-object v1, v0, Lio/github/ybshayu/ns/ui/page/SettingsPage;->prefs:Lio/github/ybshayu/ns/data/Prefs;

    if-nez v1, :cond_0

    return-void

    .line 377
    :cond_0
    invoke-virtual/range {p0 .. p0}, Lio/github/ybshayu/ns/ui/page/SettingsPage;->getContext()Landroid/content/Context;

    move-result-object v1

    .line 378
    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_0
    sget-object v4, Lio/github/ybshayu/ns/ui/page/SettingsPage;->SECTIONS:[[I

    array-length v4, v4

    if-ge v3, v4, :cond_a

    .line 379
    const/4 v4, 0x0

    :goto_1
    const/4 v5, 0x2

    if-ge v4, v5, :cond_9

    .line 380
    sget-object v5, Lio/github/ybshayu/ns/ui/page/SettingsPage;->SECTIONS:[[I

    aget-object v5, v5, v3

    aget v5, v5, v4

    .line 381
    iget-object v6, v0, Lio/github/ybshayu/ns/ui/page/SettingsPage;->dotGrid:[[Landroid/view/View;

    aget-object v6, v6, v3

    aget-object v6, v6, v4

    check-cast v6, Landroid/widget/LinearLayout;

    .line 382
    if-nez v6, :cond_1

    goto/16 :goto_9

    .line 383
    :cond_1
    invoke-virtual {v6}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 384
    iget-object v7, v0, Lio/github/ybshayu/ns/ui/page/SettingsPage;->prefs:Lio/github/ybshayu/ns/data/Prefs;

    invoke-virtual {v7}, Lio/github/ybshayu/ns/data/Prefs;->getUserColors()[I

    move-result-object v7

    aget v7, v7, v5

    .line 386
    const/4 v8, 0x0

    :goto_2
    sget-object v9, Lio/github/ybshayu/ns/ui/page/SettingsPage;->SWATCHES:[I

    array-length v9, v9

    if-ge v8, v9, :cond_7

    .line 387
    invoke-static {v1}, Lio/github/ybshayu/ns/ui/Ui;->row(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v9

    .line 388
    const/4 v10, 0x0

    :goto_3
    const/4 v11, 0x6

    if-ge v10, v11, :cond_5

    .line 389
    add-int v12, v8, v10

    .line 390
    sget-object v13, Lio/github/ybshayu/ns/ui/page/SettingsPage;->SWATCHES:[I

    array-length v13, v13

    if-lt v12, v13, :cond_3

    .line 391
    invoke-static {v1}, Lio/github/ybshayu/ns/ui/Ui;->spacer(Landroid/content/Context;)Landroid/view/View;

    move-result-object v12

    const/4 v13, 0x0

    const/4 v14, 0x1

    const/high16 v15, 0x3f800000    # 1.0f

    if-nez v10, :cond_2

    const/16 v16, 0x0

    goto :goto_4

    :cond_2
    const/16 v16, 0x6

    :goto_4
    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    invoke-static/range {v13 .. v19}, Lio/github/ybshayu/ns/ui/Ui;->lpm(IIFIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v11

    invoke-virtual {v9, v12, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 392
    goto :goto_6

    .line 394
    :cond_3
    invoke-direct {v0, v1, v5, v12, v7}, Lio/github/ybshayu/ns/ui/page/SettingsPage;->swatch(Landroid/content/Context;III)Landroid/view/View;

    move-result-object v12

    const/4 v13, 0x0

    const/16 v14, 0x28

    const/high16 v15, 0x3f800000    # 1.0f

    .line 395
    if-nez v10, :cond_4

    const/16 v16, 0x0

    goto :goto_5

    :cond_4
    const/16 v16, 0x6

    :goto_5
    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    invoke-static/range {v13 .. v19}, Lio/github/ybshayu/ns/ui/Ui;->lpm(IIFIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v11

    .line 394
    invoke-virtual {v9, v12, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 388
    :goto_6
    add-int/lit8 v10, v10, 0x1

    goto :goto_3

    .line 397
    :cond_5
    const/4 v10, -0x1

    const/16 v12, 0x28

    const/4 v13, 0x0

    const/4 v14, 0x0

    .line 398
    if-nez v8, :cond_6

    const/4 v15, 0x0

    goto :goto_7

    :cond_6
    const/4 v15, 0x6

    :goto_7
    const/16 v16, 0x0

    const/16 v17, 0x0

    .line 397
    move v11, v10

    invoke-static/range {v11 .. v17}, Lio/github/ybshayu/ns/ui/Ui;->lpm(IIFIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v10

    invoke-virtual {v6, v9, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 386
    add-int/lit8 v8, v8, 0x6

    goto :goto_2

    .line 400
    :cond_7
    iget-object v5, v0, Lio/github/ybshayu/ns/ui/page/SettingsPage;->curLabel:[[Landroid/widget/TextView;

    aget-object v5, v5, v3

    aget-object v5, v5, v4

    if-nez v7, :cond_8

    const-string v6, "\u9ed8\u8ba4"

    goto :goto_8

    .line 401
    :cond_8
    const/4 v6, 0x1

    new-array v6, v6, [Ljava/lang/Object;

    const v8, 0xffffff

    and-int/2addr v7, v8

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    aput-object v7, v6, v2

    const-string v7, "#%06X"

    invoke-static {v7, v6}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v6

    .line 400
    :goto_8
    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 379
    :goto_9
    add-int/lit8 v4, v4, 0x1

    goto/16 :goto_1

    .line 378
    :cond_9
    add-int/lit8 v3, v3, 0x1

    goto/16 :goto_0

    .line 404
    :cond_a
    return-void
.end method

.method public resetAllColors()V
    .locals 2

    .line 363
    iget-object v0, p0, Lio/github/ybshayu/ns/ui/page/SettingsPage;->prefs:Lio/github/ybshayu/ns/data/Prefs;

    if-nez v0, :cond_0

    return-void

    .line 364
    :cond_0
    const/16 v1, 0xa

    new-array v1, v1, [I

    .line 365
    invoke-virtual {v0, v1}, Lio/github/ybshayu/ns/data/Prefs;->setUserColors([I)V

    .line 366
    invoke-static {v1}, Lio/github/ybshayu/ns/ui/Palette;->loadUserColors([I)V

    .line 367
    invoke-virtual {p0}, Lio/github/ybshayu/ns/ui/page/SettingsPage;->refreshSwatches()V

    .line 368
    iget-object v0, p0, Lio/github/ybshayu/ns/ui/page/SettingsPage;->listener:Lio/github/ybshayu/ns/ui/page/SettingsPage$Listener;

    if-eqz v0, :cond_1

    .line 369
    invoke-interface {v0}, Lio/github/ybshayu/ns/ui/page/SettingsPage$Listener;->onColorsChanged()V

    .line 370
    iget-object v0, p0, Lio/github/ybshayu/ns/ui/page/SettingsPage;->listener:Lio/github/ybshayu/ns/ui/page/SettingsPage$Listener;

    const-string v1, "\u5df2\u6062\u590d\u9ed8\u8ba4\u914d\u8272"

    invoke-interface {v0, v1}, Lio/github/ybshayu/ns/ui/page/SettingsPage$Listener;->toast(Ljava/lang/String;)V

    .line 372
    :cond_1
    return-void
.end method

.method public setListener(Lio/github/ybshayu/ns/ui/page/SettingsPage$Listener;)V
    .locals 0

    .line 1026
    iput-object p1, p0, Lio/github/ybshayu/ns/ui/page/SettingsPage;->listener:Lio/github/ybshayu/ns/ui/page/SettingsPage$Listener;

    .line 1027
    return-void
.end method

.method public setWeatherState(Ljava/lang/String;)V
    .locals 1

    .line 537
    iget-object v0, p0, Lio/github/ybshayu/ns/ui/page/SettingsPage;->weaDesc:Landroid/widget/TextView;

    if-eqz v0, :cond_0

    if-eqz p1, :cond_0

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 538
    :cond_0
    return-void
.end method

.method public showChangelogForDebug()V
    .locals 1

    .line 724
    new-instance v0, Lio/github/ybshayu/ns/ui/page/SettingsPage$13;

    invoke-direct {v0, p0}, Lio/github/ybshayu/ns/ui/page/SettingsPage$13;-><init>(Lio/github/ybshayu/ns/ui/page/SettingsPage;)V

    invoke-virtual {p0, v0}, Lio/github/ybshayu/ns/ui/page/SettingsPage;->post(Ljava/lang/Runnable;)Z

    .line 729
    return-void
.end method
