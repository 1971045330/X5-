.class public Lio/github/ybshayu/ns/ui/home/TravelCard;
.super Landroid/widget/FrameLayout;
.source "TravelCard.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lio/github/ybshayu/ns/ui/home/TravelCard$Listener;
    }
.end annotation


# instance fields
.field private final cond:Landroid/widget/TextView;

.field private final detail:Landroid/widget/TextView;

.field private listener:Lio/github/ybshayu/ns/ui/home/TravelCard$Listener;

.field private final temp:Landroid/widget/TextView;

.field private final weatherBox:Landroid/widget/LinearLayout;

.field private final weatherHint:Landroid/widget/TextView;

.field private final weatherIcon:Lio/github/ybshayu/ns/ui/IconView;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 18

    .line 45
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-direct/range {p0 .. p1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 46
    invoke-static/range {p0 .. p0}, Lio/github/ybshayu/ns/ui/Ui;->cardTagged(Landroid/view/View;)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v2

    invoke-virtual {v0, v2}, Lio/github/ybshayu/ns/ui/home/TravelCard;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 47
    const/16 v2, 0x14

    const/16 v3, 0x10

    invoke-virtual {v0, v2, v3, v2, v3}, Lio/github/ybshayu/ns/ui/home/TravelCard;->setPadding(IIII)V

    .line 49
    invoke-static/range {p1 .. p1}, Lio/github/ybshayu/ns/ui/Ui;->col(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v2

    .line 50
    new-instance v4, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v5, -0x1

    invoke-direct {v4, v5, v5}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v2, v4}, Lio/github/ybshayu/ns/ui/home/TravelCard;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 55
    invoke-static/range {p1 .. p1}, Lio/github/ybshayu/ns/ui/Ui;->row(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v4

    iput-object v4, v0, Lio/github/ybshayu/ns/ui/home/TravelCard;->weatherBox:Landroid/widget/LinearLayout;

    .line 56
    invoke-virtual {v4, v3}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 57
    const-string v4, "M6.5 19a4 4 0 0 1-.6-7.95 5.5 5.5 0 0 1 10.6 1.1A3.5 3.5 0 0 1 16 19Z"

    const/high16 v6, 0x42200000    # 40.0f

    const v7, -0xd0a07

    invoke-static {v1, v4, v6, v7}, Lio/github/ybshayu/ns/ui/Ui;->icon(Landroid/content/Context;Ljava/lang/String;FI)Lio/github/ybshayu/ns/ui/IconView;

    move-result-object v4

    iput-object v4, v0, Lio/github/ybshayu/ns/ui/home/TravelCard;->weatherIcon:Lio/github/ybshayu/ns/ui/IconView;

    .line 58
    iget-object v6, v0, Lio/github/ybshayu/ns/ui/home/TravelCard;->weatherBox:Landroid/widget/LinearLayout;

    const/16 v8, 0x28

    invoke-static {v8, v8}, Lio/github/ybshayu/ns/ui/Ui;->lp(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v8

    invoke-virtual {v6, v4, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 60
    const-string v4, ""

    const/high16 v6, 0x42380000    # 46.0f

    const/4 v8, 0x1

    invoke-static {v1, v4, v6, v7, v8}, Lio/github/ybshayu/ns/ui/Ui;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v6

    iput-object v6, v0, Lio/github/ybshayu/ns/ui/home/TravelCard;->temp:Landroid/widget/TextView;

    .line 61
    iget-object v9, v0, Lio/github/ybshayu/ns/ui/home/TravelCard;->weatherBox:Landroid/widget/LinearLayout;

    const/4 v10, -0x2

    const/4 v11, -0x2

    const/4 v12, 0x0

    const/16 v13, 0xc

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x0

    invoke-static/range {v10 .. v16}, Lio/github/ybshayu/ns/ui/Ui;->lpm(IIFIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v10

    invoke-virtual {v9, v6, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 64
    invoke-static/range {p1 .. p1}, Lio/github/ybshayu/ns/ui/Ui;->col(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v6

    .line 65
    invoke-virtual {v6, v3}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 66
    const/high16 v9, 0x41700000    # 15.0f

    invoke-static {v1, v4, v9, v7, v8}, Lio/github/ybshayu/ns/ui/Ui;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v9

    iput-object v9, v0, Lio/github/ybshayu/ns/ui/home/TravelCard;->cond:Landroid/widget/TextView;

    .line 67
    invoke-virtual {v6, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 68
    const/high16 v9, 0x41300000    # 11.0f

    const/4 v10, 0x0

    invoke-static {v1, v4, v9, v7, v10}, Lio/github/ybshayu/ns/ui/Ui;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v9

    iput-object v9, v0, Lio/github/ybshayu/ns/ui/home/TravelCard;->detail:Landroid/widget/TextView;

    .line 69
    const v11, 0x3f0ccccd    # 0.55f

    invoke-virtual {v9, v11}, Landroid/widget/TextView;->setAlpha(F)V

    .line 70
    iget-object v9, v0, Lio/github/ybshayu/ns/ui/home/TravelCard;->detail:Landroid/widget/TextView;

    invoke-virtual {v9, v8}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 71
    iget-object v8, v0, Lio/github/ybshayu/ns/ui/home/TravelCard;->detail:Landroid/widget/TextView;

    sget-object v9, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v8, v9}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 72
    iget-object v8, v0, Lio/github/ybshayu/ns/ui/home/TravelCard;->detail:Landroid/widget/TextView;

    const/4 v11, -0x1

    const/4 v12, -0x2

    const/4 v13, 0x0

    const/4 v15, 0x3

    const/16 v17, 0x0

    invoke-static/range {v11 .. v17}, Lio/github/ybshayu/ns/ui/Ui;->lpm(IIFIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v9

    invoke-virtual {v6, v8, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 73
    iget-object v8, v0, Lio/github/ybshayu/ns/ui/home/TravelCard;->weatherBox:Landroid/widget/LinearLayout;

    const/4 v11, 0x0

    const/high16 v13, 0x3f800000    # 1.0f

    const/16 v14, 0xc

    const/4 v15, 0x0

    invoke-static/range {v11 .. v17}, Lio/github/ybshayu/ns/ui/Ui;->lpm(IIFIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v9

    invoke-virtual {v8, v6, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 75
    iget-object v6, v0, Lio/github/ybshayu/ns/ui/home/TravelCard;->weatherBox:Landroid/widget/LinearLayout;

    const/4 v11, -0x1

    const/4 v12, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x2

    invoke-static/range {v11 .. v17}, Lio/github/ybshayu/ns/ui/Ui;->lpm(IIFIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v8

    invoke-virtual {v2, v6, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 78
    const/high16 v6, 0x41400000    # 12.0f

    invoke-static {v1, v4, v6, v7, v10}, Lio/github/ybshayu/ns/ui/Ui;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v4

    iput-object v4, v0, Lio/github/ybshayu/ns/ui/home/TravelCard;->weatherHint:Landroid/widget/TextView;

    .line 79
    const/high16 v6, 0x3f000000    # 0.5f

    invoke-virtual {v4, v6}, Landroid/widget/TextView;->setAlpha(F)V

    .line 80
    iget-object v4, v0, Lio/github/ybshayu/ns/ui/home/TravelCard;->weatherHint:Landroid/widget/TextView;

    invoke-virtual {v4, v3}, Landroid/widget/TextView;->setGravity(I)V

    .line 81
    iget-object v3, v0, Lio/github/ybshayu/ns/ui/home/TravelCard;->weatherHint:Landroid/widget/TextView;

    new-instance v4, Lio/github/ybshayu/ns/ui/home/TravelCard$1;

    invoke-direct {v4, v0}, Lio/github/ybshayu/ns/ui/home/TravelCard$1;-><init>(Lio/github/ybshayu/ns/ui/home/TravelCard;)V

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 86
    iget-object v3, v0, Lio/github/ybshayu/ns/ui/home/TravelCard;->weatherHint:Landroid/widget/TextView;

    invoke-static/range {v11 .. v17}, Lio/github/ybshayu/ns/ui/Ui;->lpm(IIFIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v4

    invoke-virtual {v2, v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 89
    invoke-static/range {p1 .. p1}, Lio/github/ybshayu/ns/ui/Ui;->row(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v3

    .line 90
    sget-object v4, Lio/github/ybshayu/ns/ui/IconPaths;->SEARCH:Ljava/lang/String;

    new-instance v6, Lio/github/ybshayu/ns/ui/home/TravelCard$2;

    invoke-direct {v6, v0}, Lio/github/ybshayu/ns/ui/home/TravelCard$2;-><init>(Lio/github/ybshayu/ns/ui/home/TravelCard;)V

    const-string v7, "\u641c\u7d22"

    invoke-direct {v0, v1, v4, v7, v6}, Lio/github/ybshayu/ns/ui/home/TravelCard;->chip(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/view/View;

    move-result-object v4

    .line 94
    const/16 v6, 0x2a

    const/high16 v7, 0x3f800000    # 1.0f

    invoke-static {v10, v6, v7}, Lio/github/ybshayu/ns/ui/Ui;->lp(IIF)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v6

    .line 90
    invoke-virtual {v3, v4, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 95
    new-instance v4, Lio/github/ybshayu/ns/ui/home/TravelCard$3;

    invoke-direct {v4, v0}, Lio/github/ybshayu/ns/ui/home/TravelCard$3;-><init>(Lio/github/ybshayu/ns/ui/home/TravelCard;)V

    const-string v6, "M4.5 11 12 4l7.5 7M6.5 9.8V20h11V9.8"

    const-string v7, "\u56de\u5bb6"

    invoke-direct {v0, v1, v6, v7, v4}, Lio/github/ybshayu/ns/ui/home/TravelCard;->chip(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/view/View;

    move-result-object v4

    .line 99
    const/4 v6, 0x0

    const/16 v7, 0x2a

    const/high16 v8, 0x3f800000    # 1.0f

    const/16 v9, 0xa

    const/4 v11, 0x0

    invoke-static/range {v6 .. v12}, Lio/github/ybshayu/ns/ui/Ui;->lpm(IIFIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v6

    .line 95
    invoke-virtual {v3, v4, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 100
    sget-object v4, Lio/github/ybshayu/ns/ui/IconPaths;->CASE:Ljava/lang/String;

    new-instance v6, Lio/github/ybshayu/ns/ui/home/TravelCard$4;

    invoke-direct {v6, v0}, Lio/github/ybshayu/ns/ui/home/TravelCard$4;-><init>(Lio/github/ybshayu/ns/ui/home/TravelCard;)V

    const-string v7, "\u516c\u53f8"

    invoke-direct {v0, v1, v4, v7, v6}, Lio/github/ybshayu/ns/ui/home/TravelCard;->chip(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/view/View;

    move-result-object v1

    .line 104
    const/4 v6, 0x0

    const/16 v7, 0x2a

    invoke-static/range {v6 .. v12}, Lio/github/ybshayu/ns/ui/Ui;->lpm(IIFIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v4

    .line 100
    invoke-virtual {v3, v1, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 105
    const/4 v1, -0x2

    invoke-static {v5, v1}, Lio/github/ybshayu/ns/ui/Ui;->lp(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v1

    invoke-virtual {v2, v3, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 106
    return-void
.end method

.method static synthetic access$000(Lio/github/ybshayu/ns/ui/home/TravelCard;)Lio/github/ybshayu/ns/ui/home/TravelCard$Listener;
    .locals 0

    .line 26
    iget-object p0, p0, Lio/github/ybshayu/ns/ui/home/TravelCard;->listener:Lio/github/ybshayu/ns/ui/home/TravelCard$Listener;

    return-object p0
.end method

.method private chip(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/view/View;
    .locals 8

    .line 109
    invoke-static {p1}, Lio/github/ybshayu/ns/ui/Ui;->row(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v0

    .line 110
    const/16 v1, 0x11

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 111
    invoke-static {}, Lio/github/ybshayu/ns/ui/Ui;->chip()Landroid/graphics/drawable/GradientDrawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 112
    invoke-virtual {v0, p4}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 113
    const/high16 p4, 0x41880000    # 17.0f

    const v1, -0xd0a07

    invoke-static {p1, p2, p4, v1}, Lio/github/ybshayu/ns/ui/Ui;->icon(Landroid/content/Context;Ljava/lang/String;FI)Lio/github/ybshayu/ns/ui/IconView;

    move-result-object p2

    invoke-virtual {v0, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 114
    const/high16 p2, 0x41600000    # 14.0f

    const/4 p4, 0x0

    invoke-static {p1, p3, p2, v1, p4}, Lio/github/ybshayu/ns/ui/Ui;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object p1

    .line 115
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

    .line 116
    return-object v0
.end method

.method private static updateTime(Ljava/lang/String;)Ljava/lang/String;
    .locals 3

    .line 167
    if-eqz p0, :cond_1

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    const/16 v1, 0x10

    if-ge v0, v1, :cond_0

    goto :goto_0

    .line 168
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const/16 v2, 0xb

    invoke-virtual {p0, v2, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, " \u66f4\u65b0"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 167
    :cond_1
    :goto_0
    const-string p0, ""

    return-object p0
.end method


# virtual methods
.method public setListener(Lio/github/ybshayu/ns/ui/home/TravelCard$Listener;)V
    .locals 0

    .line 120
    iput-object p1, p0, Lio/github/ybshayu/ns/ui/home/TravelCard;->listener:Lio/github/ybshayu/ns/ui/home/TravelCard$Listener;

    .line 121
    return-void
.end method

.method public update(Lio/github/ybshayu/ns/data/DataHub;)V
    .locals 4

    .line 127
    iget-object p1, p1, Lio/github/ybshayu/ns/data/DataHub;->weather:Lio/github/ybshayu/ns/data/DataHub$Weather;

    .line 128
    invoke-virtual {p1}, Lio/github/ybshayu/ns/data/DataHub$Weather;->usable()Z

    move-result v0

    const/4 v1, 0x0

    const/16 v2, 0x8

    if-eqz v0, :cond_6

    .line 129
    iget-object v0, p0, Lio/github/ybshayu/ns/ui/home/TravelCard;->weatherBox:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 130
    iget-object v0, p0, Lio/github/ybshayu/ns/ui/home/TravelCard;->weatherHint:Landroid/widget/TextView;

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setVisibility(I)V

    .line 131
    iget-object v0, p0, Lio/github/ybshayu/ns/ui/home/TravelCard;->weatherIcon:Lio/github/ybshayu/ns/ui/IconView;

    iget v1, p1, Lio/github/ybshayu/ns/data/DataHub$Weather;->code:I

    invoke-static {v1}, Lio/github/ybshayu/ns/ui/IconPaths;->weather(I)Ljava/lang/String;

    move-result-object v1

    const v2, 0x3fd9999a    # 1.7f

    const/high16 v3, 0x41c00000    # 24.0f

    invoke-virtual {v0, v1, v3, v3, v2}, Lio/github/ybshayu/ns/ui/IconView;->setPath(Ljava/lang/String;FFF)V

    .line 133
    iget-object v0, p0, Lio/github/ybshayu/ns/ui/home/TravelCard;->weatherIcon:Lio/github/ybshayu/ns/ui/IconView;

    const v1, -0xd0a07

    invoke-virtual {v0, v1}, Lio/github/ybshayu/ns/ui/IconView;->setColor(I)V

    .line 135
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget v1, p1, Lio/github/ybshayu/ns/data/DataHub$Weather;->temp:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, "\u00b0"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 136
    iget-object v1, p0, Lio/github/ybshayu/ns/ui/home/TravelCard;->temp:Landroid/widget/TextView;

    invoke-virtual {v1}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v1

    invoke-interface {v1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_0

    iget-object v1, p0, Lio/github/ybshayu/ns/ui/home/TravelCard;->temp:Landroid/widget/TextView;

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 137
    :cond_0
    iget-object v0, p0, Lio/github/ybshayu/ns/ui/home/TravelCard;->cond:Landroid/widget/TextView;

    iget-object v1, p1, Lio/github/ybshayu/ns/data/DataHub$Weather;->text:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 139
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 140
    iget v1, p1, Lio/github/ybshayu/ns/data/DataHub$Weather;->tempMin:I

    const/high16 v2, -0x80000000

    if-eq v1, v2, :cond_1

    iget v1, p1, Lio/github/ybshayu/ns/data/DataHub$Weather;->tempMax:I

    if-eq v1, v2, :cond_1

    .line 141
    iget v1, p1, Lio/github/ybshayu/ns/data/DataHub$Weather;->tempMin:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, "\u00b0~"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p1, Lio/github/ybshayu/ns/data/DataHub$Weather;->tempMax:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const/16 v1, 0xb0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 143
    :cond_1
    iget-object v1, p1, Lio/github/ybshayu/ns/data/DataHub$Weather;->windDir:Ljava/lang/String;

    const-string v2, " \u00b7 "

    if-eqz v1, :cond_3

    iget-object v1, p1, Lio/github/ybshayu/ns/data/DataHub$Weather;->windDir:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    if-lez v1, :cond_3

    .line 144
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result v1

    if-lez v1, :cond_2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 145
    :cond_2
    iget-object v1, p1, Lio/github/ybshayu/ns/data/DataHub$Weather;->windDir:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 146
    iget-object v1, p1, Lio/github/ybshayu/ns/data/DataHub$Weather;->windPower:Ljava/lang/String;

    if-eqz v1, :cond_3

    iget-object v1, p1, Lio/github/ybshayu/ns/data/DataHub$Weather;->windPower:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    if-lez v1, :cond_3

    .line 147
    const/16 v1, 0x20

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    iget-object v1, p1, Lio/github/ybshayu/ns/data/DataHub$Weather;->windPower:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\u7ea7"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 150
    :cond_3
    iget-object p1, p1, Lio/github/ybshayu/ns/data/DataHub$Weather;->reportTime:Ljava/lang/String;

    invoke-static {p1}, Lio/github/ybshayu/ns/ui/home/TravelCard;->updateTime(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 151
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v1

    if-lez v1, :cond_5

    .line 152
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result v1

    if-lez v1, :cond_4

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 153
    :cond_4
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 155
    :cond_5
    iget-object p1, p0, Lio/github/ybshayu/ns/ui/home/TravelCard;->detail:Landroid/widget/TextView;

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 156
    return-void

    .line 160
    :cond_6
    iget-object v0, p0, Lio/github/ybshayu/ns/ui/home/TravelCard;->weatherBox:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 161
    iget-object v0, p0, Lio/github/ybshayu/ns/ui/home/TravelCard;->weatherHint:Landroid/widget/TextView;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 162
    iget-object v0, p0, Lio/github/ybshayu/ns/ui/home/TravelCard;->weatherHint:Landroid/widget/TextView;

    iget-boolean p1, p1, Lio/github/ybshayu/ns/data/DataHub$Weather;->loading:Z

    if-eqz p1, :cond_7

    const-string p1, "\u5929\u6c14\u83b7\u53d6\u4e2d\u2026"

    goto :goto_0

    :cond_7
    const-string p1, "\u6682\u65e0\u5929\u6c14 \u00b7 \u70b9\u6b64\u91cd\u8bd5"

    :goto_0
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 163
    return-void
.end method
