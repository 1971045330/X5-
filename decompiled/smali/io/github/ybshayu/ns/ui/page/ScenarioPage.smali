.class public Lio/github/ybshayu/ns/ui/page/ScenarioPage;
.super Lio/github/ybshayu/ns/ui/page/Page;
.source "ScenarioPage.java"


# static fields
.field private static final SCN:[[Ljava/lang/String;


# instance fields
.field private prefs:Lio/github/ybshayu/ns/data/Prefs;

.field private final switches:[Landroid/view/View;


# direct methods
.method static constructor <clinit>()V
    .locals 8

    .line 24
    const/4 v0, 0x6

    new-array v0, v0, [[Ljava/lang/String;

    const/4 v1, 0x3

    new-array v2, v1, [Ljava/lang/String;

    const-string v3, "\u4e0a\u8f66\u95ee\u5019"

    const/4 v4, 0x0

    aput-object v3, v2, v4

    const-string v3, "ACC \u4e0a\u7535 \u2192 \u6309\u65f6\u6bb5\u95ee\u5019\uff08\u65e9\u4e0a\u597d / \u4e0b\u5348\u597d / \u665a\u4e0a\u597d\uff09"

    const/4 v5, 0x1

    aput-object v3, v2, v5

    const-string v3, "ACC \u4e0a\u7535"

    const/4 v6, 0x2

    aput-object v3, v2, v6

    aput-object v2, v0, v4

    const/4 v2, 0x4

    new-array v3, v2, [Ljava/lang/String;

    const-string v7, "\u4e0b\u73ed\u56de\u5bb6"

    aput-object v7, v3, v4

    const-string v7, "\u5de5\u4f5c\u65e5 17:00\u201320:00 \u4e0a\u7535 \u2192 \u63d0\u793a\u5e76\u6253\u5f00\u9ad8\u5fb7"

    aput-object v7, v3, v5

    const-string v7, "\u5de5\u4f5c\u65e5"

    aput-object v7, v3, v6

    const-string v7, "17:00 \u540e"

    aput-object v7, v3, v1

    aput-object v3, v0, v5

    new-array v3, v1, [Ljava/lang/String;

    const-string v7, "\u591c\u95f4\u81ea\u52a8"

    aput-object v7, v3, v4

    const-string v7, "\u8f66\u706f\u70b9\u4eae \u2192 \u591c\u95f4\u58c1\u7eb8\uff08\u5173\u6389\u5219\u53ea\u6309 18:00\u201306:00 \u65f6\u6bb5\uff09"

    aput-object v7, v3, v5

    const-string v7, "\u8f66\u706f\u4fe1\u53f7"

    aput-object v7, v3, v6

    aput-object v3, v0, v6

    new-array v3, v2, [Ljava/lang/String;

    const-string v7, "\u505c\u8f66\u6682\u505c\u97f3\u4e50"

    aput-object v7, v3, v4

    const-string v7, "P \u6321\u9759\u6b62 1 \u5206\u949f \u2192 \u81ea\u52a8\u6682\u505c\u84dd\u7259\u97f3\u4e50"

    aput-object v7, v3, v5

    const-string v7, "P \u6321"

    aput-object v7, v3, v6

    const-string v7, "\u9759\u6b62 1 \u5206\u949f"

    aput-object v7, v3, v1

    aput-object v3, v0, v1

    new-array v3, v1, [Ljava/lang/String;

    const-string v7, "\u84dd\u7259\u8fde\u63a5\u63d0\u793a"

    aput-object v7, v3, v4

    const-string v7, "\u624b\u673a\u84dd\u7259\u8fde\u4e0a \u2192 \u63d0\u793a\u8bbe\u5907\u540d"

    aput-object v7, v3, v5

    const-string v7, "A2DP / \u84dd\u7259\u97f3\u4e50"

    aput-object v7, v3, v6

    aput-object v3, v0, v2

    new-array v2, v2, [Ljava/lang/String;

    const-string v3, "\u8d85\u901f\u63d0\u9192"

    aput-object v3, v2, v4

    const-string v3, "\u8f66\u901f\u8d85\u8fc7\u9ad8\u5fb7\u62a5\u7684\u9650\u901f \u2192 \u63d0\u793a\uff0860 \u79d2\u6700\u591a\u4e00\u6b21\uff09"

    aput-object v3, v2, v5

    const-string v3, "\u9ad8\u5fb7\u9650\u901f"

    aput-object v3, v2, v6

    const-string v3, "\u5b9e\u65f6\u8f66\u901f"

    aput-object v3, v2, v1

    const/4 v1, 0x5

    aput-object v2, v0, v1

    sput-object v0, Lio/github/ybshayu/ns/ui/page/ScenarioPage;->SCN:[[Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 14

    .line 37
    const-string v0, "\u573a\u666f\u52a9\u624b"

    const-string v1, "\u771f\u5b9e\u89e6\u53d1 \u00b7 \u53ea\u5217\u672c\u8f66\u505a\u5f97\u5230\u7684"

    invoke-direct {p0, p1, v0, v1}, Lio/github/ybshayu/ns/ui/page/Page;-><init>(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    .line 34
    sget-object v0, Lio/github/ybshayu/ns/ui/page/ScenarioPage;->SCN:[[Ljava/lang/String;

    array-length v0, v0

    new-array v0, v0, [Landroid/view/View;

    iput-object v0, p0, Lio/github/ybshayu/ns/ui/page/ScenarioPage;->switches:[Landroid/view/View;

    .line 39
    new-instance v0, Landroid/widget/ScrollView;

    invoke-direct {v0, p1}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    .line 40
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/ScrollView;->setVerticalScrollBarEnabled(Z)V

    .line 41
    const/4 v2, 0x2

    invoke-virtual {v0, v2}, Landroid/widget/ScrollView;->setOverScrollMode(I)V

    .line 42
    invoke-static {p1}, Lio/github/ybshayu/ns/ui/Ui;->col(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v2

    .line 43
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v4, -0x1

    const/4 v5, -0x2

    invoke-direct {v3, v4, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v2, v3}, Landroid/widget/ScrollView;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 45
    iget-object v3, p0, Lio/github/ybshayu/ns/ui/page/ScenarioPage;->body:Landroid/widget/LinearLayout;

    const/high16 v5, 0x3f800000    # 1.0f

    invoke-static {v4, v1, v5}, Lio/github/ybshayu/ns/ui/Ui;->lp(IIF)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v4

    invoke-virtual {v3, v0, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 47
    const/4 v0, 0x0

    :goto_0
    sget-object v3, Lio/github/ybshayu/ns/ui/page/ScenarioPage;->SCN:[[Ljava/lang/String;

    array-length v3, v3

    if-ge v0, v3, :cond_5

    .line 48
    invoke-static {p1}, Lio/github/ybshayu/ns/ui/Ui;->row(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v3

    .line 49
    const/4 v4, 0x0

    :goto_1
    const/4 v5, 0x3

    const/16 v6, 0xe

    if-ge v4, v5, :cond_3

    .line 50
    add-int v5, v0, v4

    .line 51
    sget-object v7, Lio/github/ybshayu/ns/ui/page/ScenarioPage;->SCN:[[Ljava/lang/String;

    array-length v7, v7

    if-ge v5, v7, :cond_1

    .line 52
    invoke-direct {p0, p1, v5}, Lio/github/ybshayu/ns/ui/page/ScenarioPage;->card(Landroid/content/Context;I)Landroid/view/View;

    move-result-object v5

    const/4 v7, 0x0

    const/4 v8, -0x2

    const/high16 v9, 0x3f800000    # 1.0f

    .line 53
    if-nez v4, :cond_0

    const/4 v10, 0x0

    goto :goto_2

    :cond_0
    const/16 v10, 0xe

    :goto_2
    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    invoke-static/range {v7 .. v13}, Lio/github/ybshayu/ns/ui/Ui;->lpm(IIFIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v6

    .line 52
    invoke-virtual {v3, v5, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    goto :goto_4

    .line 55
    :cond_1
    invoke-static {p1}, Lio/github/ybshayu/ns/ui/Ui;->spacer(Landroid/content/Context;)Landroid/view/View;

    move-result-object v5

    const/4 v7, 0x0

    const/4 v8, 0x1

    const/high16 v9, 0x3f800000    # 1.0f

    if-nez v4, :cond_2

    const/4 v10, 0x0

    goto :goto_3

    :cond_2
    const/16 v10, 0xe

    :goto_3
    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    invoke-static/range {v7 .. v13}, Lio/github/ybshayu/ns/ui/Ui;->lpm(IIFIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v6

    invoke-virtual {v3, v5, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 49
    :goto_4
    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    .line 58
    :cond_3
    const/4 v5, -0x1

    const/4 v4, -0x2

    const/4 v7, 0x0

    const/4 v8, 0x0

    .line 59
    if-nez v0, :cond_4

    const/4 v9, 0x0

    goto :goto_5

    :cond_4
    const/16 v9, 0xe

    :goto_5
    const/4 v10, 0x0

    const/4 v11, 0x0

    .line 58
    move v6, v4

    invoke-static/range {v5 .. v11}, Lio/github/ybshayu/ns/ui/Ui;->lpm(IIFIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v4

    invoke-virtual {v2, v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 47
    add-int/lit8 v0, v0, 0x3

    goto :goto_0

    .line 61
    :cond_5
    return-void
.end method

.method static synthetic access$000(Lio/github/ybshayu/ns/ui/page/ScenarioPage;)Lio/github/ybshayu/ns/data/Prefs;
    .locals 0

    .line 18
    iget-object p0, p0, Lio/github/ybshayu/ns/ui/page/ScenarioPage;->prefs:Lio/github/ybshayu/ns/data/Prefs;

    return-object p0
.end method

.method private card(Landroid/content/Context;I)Landroid/view/View;
    .locals 19

    .line 64
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v2, p2

    sget-object v3, Lio/github/ybshayu/ns/ui/page/ScenarioPage;->SCN:[[Ljava/lang/String;

    aget-object v3, v3, v2

    .line 65
    invoke-static/range {p1 .. p1}, Lio/github/ybshayu/ns/ui/Ui;->col(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v4

    .line 66
    sget v5, Lio/github/ybshayu/ns/ui/Ui;->TAG_CARD:I

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-virtual {v4, v5}, Landroid/widget/LinearLayout;->setTag(Ljava/lang/Object;)V

    .line 67
    invoke-static {}, Lio/github/ybshayu/ns/ui/Palette;->card()I

    move-result v5

    const/high16 v6, 0x41900000    # 18.0f

    const v7, 0x21ffffff

    invoke-static {v6, v5, v7}, Lio/github/ybshayu/ns/ui/Ui;->glass(FII)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v5

    invoke-virtual {v4, v5}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 68
    const/16 v5, 0x12

    invoke-virtual {v4, v5, v5, v5, v5}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 70
    invoke-static/range {p1 .. p1}, Lio/github/ybshayu/ns/ui/Ui;->row(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v5

    .line 71
    const/16 v6, 0x10

    invoke-virtual {v5, v6}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 72
    const/4 v6, 0x0

    aget-object v7, v3, v6

    const/high16 v8, 0x41700000    # 15.0f

    const v9, -0xd0a07

    const/4 v10, 0x1

    invoke-static {v1, v7, v8, v9, v10}, Lio/github/ybshayu/ns/ui/Ui;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v7

    .line 73
    invoke-virtual {v5, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 74
    invoke-static/range {p1 .. p1}, Lio/github/ybshayu/ns/ui/Ui;->spacer(Landroid/content/Context;)Landroid/view/View;

    move-result-object v7

    invoke-virtual {v5, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 75
    iget-object v7, v0, Lio/github/ybshayu/ns/ui/page/ScenarioPage;->switches:[Landroid/view/View;

    new-instance v8, Lio/github/ybshayu/ns/ui/page/ScenarioPage$1;

    invoke-direct {v8, v0, v2}, Lio/github/ybshayu/ns/ui/page/ScenarioPage$1;-><init>(Lio/github/ybshayu/ns/ui/page/ScenarioPage;I)V

    invoke-virtual {v0, v1, v6, v8}, Lio/github/ybshayu/ns/ui/page/ScenarioPage;->toggle(Landroid/content/Context;ZLandroid/view/View$OnClickListener;)Landroid/view/View;

    move-result-object v8

    aput-object v8, v7, v2

    .line 82
    iget-object v7, v0, Lio/github/ybshayu/ns/ui/page/ScenarioPage;->switches:[Landroid/view/View;

    aget-object v2, v7, v2

    const/16 v7, 0x2e

    const/16 v8, 0x1a

    invoke-static {v7, v8}, Lio/github/ybshayu/ns/ui/Ui;->lp(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v7

    invoke-virtual {v5, v2, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 83
    const/4 v2, -0x1

    const/4 v7, -0x2

    invoke-static {v2, v7}, Lio/github/ybshayu/ns/ui/Ui;->lp(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v2

    invoke-virtual {v4, v5, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 85
    aget-object v2, v3, v10

    const/high16 v5, 0x41400000    # 12.0f

    invoke-static {v1, v2, v5, v9, v6}, Lio/github/ybshayu/ns/ui/Ui;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v2

    .line 86
    const v5, 0x3f19999a    # 0.6f

    invoke-virtual {v2, v5}, Landroid/widget/TextView;->setAlpha(F)V

    .line 87
    const/4 v5, 0x0

    const v7, 0x3fd9999a    # 1.7f

    invoke-virtual {v2, v5, v7}, Landroid/widget/TextView;->setLineSpacing(FF)V

    .line 90
    const/4 v5, 0x2

    invoke-virtual {v2, v5}, Landroid/widget/TextView;->setMinLines(I)V

    .line 91
    const/4 v10, -0x1

    const/4 v11, -0x2

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/16 v14, 0x8

    const/4 v15, 0x0

    const/16 v16, 0x0

    invoke-static/range {v10 .. v16}, Lio/github/ybshayu/ns/ui/Ui;->lpm(IIFIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v7

    invoke-virtual {v4, v2, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 93
    invoke-static/range {p1 .. p1}, Lio/github/ybshayu/ns/ui/Ui;->row(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v2

    .line 94
    const/4 v7, 0x2

    :goto_0
    array-length v8, v3

    if-ge v7, v8, :cond_1

    .line 95
    aget-object v8, v3, v7

    const/high16 v10, 0x41300000    # 11.0f

    invoke-static {v1, v8, v10, v9, v6}, Lio/github/ybshayu/ns/ui/Ui;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v8

    .line 96
    const v10, 0x3f266666    # 0.65f

    invoke-virtual {v8, v10}, Landroid/widget/TextView;->setAlpha(F)V

    .line 97
    const/high16 v10, 0x41000000    # 8.0f

    const v11, 0xfffffff

    const v12, 0x2effffff

    invoke-static {v10, v11, v12}, Lio/github/ybshayu/ns/ui/Ui;->glass(FII)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v10

    invoke-virtual {v8, v10}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 98
    const/16 v10, 0xa

    const/4 v11, 0x3

    invoke-virtual {v8, v10, v11, v10, v11}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 99
    const/4 v12, -0x2

    const/4 v13, -0x2

    const/4 v14, 0x0

    .line 100
    if-ne v7, v5, :cond_0

    const/4 v15, 0x0

    goto :goto_1

    :cond_0
    const/4 v10, 0x6

    const/4 v15, 0x6

    :goto_1
    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    .line 99
    invoke-static/range {v12 .. v18}, Lio/github/ybshayu/ns/ui/Ui;->lpm(IIFIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v10

    invoke-virtual {v2, v8, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 94
    add-int/lit8 v7, v7, 0x1

    goto :goto_0

    .line 102
    :cond_1
    const/4 v10, -0x1

    const/4 v11, -0x2

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/16 v14, 0xa

    const/4 v15, 0x0

    const/16 v16, 0x0

    invoke-static/range {v10 .. v16}, Lio/github/ybshayu/ns/ui/Ui;->lpm(IIFIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v1

    invoke-virtual {v4, v2, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 103
    return-object v4
.end method


# virtual methods
.method public bind(Lio/github/ybshayu/ns/data/Prefs;)V
    .locals 3

    .line 107
    iput-object p1, p0, Lio/github/ybshayu/ns/ui/page/ScenarioPage;->prefs:Lio/github/ybshayu/ns/data/Prefs;

    .line 108
    const/4 v0, 0x0

    :goto_0
    iget-object v1, p0, Lio/github/ybshayu/ns/ui/page/ScenarioPage;->switches:[Landroid/view/View;

    array-length v2, v1

    if-ge v0, v2, :cond_1

    .line 109
    aget-object v2, v1, v0

    if-eqz v2, :cond_0

    aget-object v1, v1, v0

    invoke-virtual {p1, v0}, Lio/github/ybshayu/ns/data/Prefs;->getScenario(I)Z

    move-result v2

    invoke-static {v1, v2}, Lio/github/ybshayu/ns/ui/page/ScenarioPage;->setToggleState(Landroid/view/View;Z)V

    .line 108
    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 111
    :cond_1
    return-void
.end method
