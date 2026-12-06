.class public Lio/github/ybshayu/ns/ui/home/NavPanels;
.super Landroid/widget/FrameLayout;
.source "NavPanels.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lio/github/ybshayu/ns/ui/home/NavPanels$Listener;
    }
.end annotation


# static fields
.field private static final CLOCK_W:I = 0xa6

.field private static final LEFT_X:I = 0x1a

.field private static final S:F = 0.6666667f

.field private static final TOP:I = 0x3c

.field private static final TOP_ROW_Y:I = 0x4c

.field private static final TS_CLOCK_SUB:I = 0x16

.field private static final TS_TIME:I = 0x38


# instance fields
.field private final clockBox:Landroid/widget/LinearLayout;

.field private final dateText:Landroid/widget/TextView;

.field private lastWeatherCode:I

.field private final timeText:Landroid/widget/TextView;

.field private final weatherBox:Landroid/widget/LinearLayout;

.field private final weatherIcon:Lio/github/ybshayu/ns/ui/IconView;

.field private final weatherTemp:Landroid/widget/TextView;

.field private final weatherText:Landroid/widget/TextView;

.field private final weatherWind:Landroid/widget/TextView;

.field private final weekdayText:Landroid/widget/TextView;

.field private final zone:Lio/github/ybshayu/ns/ui/home/NavZone;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 17

    .line 48
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-direct/range {p0 .. p1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 42
    const/4 v2, -0x2

    iput v2, v0, Lio/github/ybshayu/ns/ui/home/NavPanels;->lastWeatherCode:I

    .line 51
    new-instance v2, Lio/github/ybshayu/ns/ui/home/NavZone;

    invoke-direct {v2, v1}, Lio/github/ybshayu/ns/ui/home/NavZone;-><init>(Landroid/content/Context;)V

    iput-object v2, v0, Lio/github/ybshayu/ns/ui/home/NavPanels;->zone:Lio/github/ybshayu/ns/ui/home/NavZone;

    .line 52
    new-instance v3, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v4, -0x1

    invoke-direct {v3, v4, v4}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v2, v3}, Lio/github/ybshayu/ns/ui/home/NavPanels;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 57
    invoke-static/range {p1 .. p1}, Lio/github/ybshayu/ns/ui/Ui;->col(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v2

    iput-object v2, v0, Lio/github/ybshayu/ns/ui/home/NavPanels;->clockBox:Landroid/widget/LinearLayout;

    .line 58
    const-string v2, "--:--"

    const/high16 v3, 0x42600000    # 56.0f

    const v4, -0xd0a07

    const/4 v5, 0x1

    invoke-static {v1, v2, v3, v4, v5}, Lio/github/ybshayu/ns/ui/Ui;->shadowText(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v2

    iput-object v2, v0, Lio/github/ybshayu/ns/ui/home/NavPanels;->timeText:Landroid/widget/TextView;

    .line 59
    invoke-virtual {v2}, Landroid/widget/TextView;->getTypeface()Landroid/graphics/Typeface;

    move-result-object v6

    invoke-virtual {v2, v6, v5}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    .line 60
    iget-object v2, v0, Lio/github/ybshayu/ns/ui/home/NavPanels;->clockBox:Landroid/widget/LinearLayout;

    iget-object v6, v0, Lio/github/ybshayu/ns/ui/home/NavPanels;->timeText:Landroid/widget/TextView;

    invoke-virtual {v2, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 61
    invoke-static/range {p1 .. p1}, Lio/github/ybshayu/ns/ui/Ui;->row(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v2

    .line 62
    const/16 v6, 0x10

    invoke-virtual {v2, v6}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 63
    const-string v7, "\u5468\u4e00"

    const/high16 v8, 0x41b00000    # 22.0f

    const/4 v9, 0x0

    invoke-static {v1, v7, v8, v4, v9}, Lio/github/ybshayu/ns/ui/Ui;->shadowText(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v7

    iput-object v7, v0, Lio/github/ybshayu/ns/ui/home/NavPanels;->weekdayText:Landroid/widget/TextView;

    .line 64
    invoke-virtual {v2, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 65
    const-string v7, "1\u67081\u65e5"

    invoke-static {v1, v7, v8, v4, v9}, Lio/github/ybshayu/ns/ui/Ui;->shadowText(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v7

    iput-object v7, v0, Lio/github/ybshayu/ns/ui/home/NavPanels;->dateText:Landroid/widget/TextView;

    .line 66
    const/4 v10, -0x2

    const/4 v11, -0x2

    const/4 v12, 0x0

    const/16 v13, 0xc

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x0

    invoke-static/range {v10 .. v16}, Lio/github/ybshayu/ns/ui/Ui;->lpm(IIFIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v10

    invoke-virtual {v2, v7, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 68
    iget-object v7, v0, Lio/github/ybshayu/ns/ui/home/NavPanels;->clockBox:Landroid/widget/LinearLayout;

    const/4 v10, -0x2

    const/4 v13, 0x5

    invoke-static/range {v10 .. v16}, Lio/github/ybshayu/ns/ui/Ui;->lpm(IIFIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v10

    invoke-virtual {v7, v2, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 70
    iget-object v2, v0, Lio/github/ybshayu/ns/ui/home/NavPanels;->clockBox:Landroid/widget/LinearLayout;

    const/16 v10, 0xa6

    const v12, 0x800033

    const/16 v13, 0x1a

    const/16 v14, 0x4c

    invoke-static/range {v10 .. v16}, Lio/github/ybshayu/ns/ui/Ui;->flpm(IIIIIII)Landroid/widget/FrameLayout$LayoutParams;

    move-result-object v7

    invoke-virtual {v0, v2, v7}, Lio/github/ybshayu/ns/ui/home/NavPanels;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 74
    invoke-static/range {p1 .. p1}, Lio/github/ybshayu/ns/ui/Ui;->col(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v2

    iput-object v2, v0, Lio/github/ybshayu/ns/ui/home/NavPanels;->weatherBox:Landroid/widget/LinearLayout;

    .line 75
    const/16 v7, 0x8

    invoke-virtual {v2, v7}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 76
    invoke-static/range {p1 .. p1}, Lio/github/ybshayu/ns/ui/Ui;->row(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v2

    .line 77
    invoke-virtual {v2, v6}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 78
    sget-object v7, Lio/github/ybshayu/ns/ui/IconPaths;->SUN:Ljava/lang/String;

    const/high16 v10, 0x42200000    # 40.0f

    const/16 v11, -0x4ec3

    invoke-static {v1, v7, v10, v11}, Lio/github/ybshayu/ns/ui/Ui;->icon(Landroid/content/Context;Ljava/lang/String;FI)Lio/github/ybshayu/ns/ui/IconView;

    move-result-object v7

    iput-object v7, v0, Lio/github/ybshayu/ns/ui/home/NavPanels;->weatherIcon:Lio/github/ybshayu/ns/ui/IconView;

    .line 79
    const/16 v10, 0x28

    invoke-static {v10, v10}, Lio/github/ybshayu/ns/ui/Ui;->lp(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v10

    invoke-virtual {v2, v7, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 80
    const-string v7, "--\u00b0"

    invoke-static {v1, v7, v3, v4, v5}, Lio/github/ybshayu/ns/ui/Ui;->shadowText(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v3

    iput-object v3, v0, Lio/github/ybshayu/ns/ui/home/NavPanels;->weatherTemp:Landroid/widget/TextView;

    .line 81
    const/4 v10, -0x2

    const/4 v11, -0x2

    const/4 v12, 0x0

    const/4 v13, 0x6

    const/4 v14, 0x0

    invoke-static/range {v10 .. v16}, Lio/github/ybshayu/ns/ui/Ui;->lpm(IIFIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v5

    invoke-virtual {v2, v3, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 83
    iget-object v3, v0, Lio/github/ybshayu/ns/ui/home/NavPanels;->weatherBox:Landroid/widget/LinearLayout;

    invoke-virtual {v3, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 84
    invoke-static/range {p1 .. p1}, Lio/github/ybshayu/ns/ui/Ui;->row(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v2

    .line 85
    invoke-virtual {v2, v6}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 86
    const-string v3, ""

    invoke-static {v1, v3, v8, v4, v9}, Lio/github/ybshayu/ns/ui/Ui;->shadowText(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v4

    iput-object v4, v0, Lio/github/ybshayu/ns/ui/home/NavPanels;->weatherText:Landroid/widget/TextView;

    .line 87
    invoke-virtual {v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 88
    const/high16 v4, 0x41800000    # 16.0f

    const v5, -0x615748

    invoke-static {v1, v3, v4, v5, v9}, Lio/github/ybshayu/ns/ui/Ui;->shadowText(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v1

    iput-object v1, v0, Lio/github/ybshayu/ns/ui/home/NavPanels;->weatherWind:Landroid/widget/TextView;

    .line 89
    const/4 v3, -0x2

    const/4 v4, -0x2

    const/4 v5, 0x0

    const/16 v6, 0x8

    const/4 v7, 0x0

    const/4 v8, 0x0

    invoke-static/range {v3 .. v9}, Lio/github/ybshayu/ns/ui/Ui;->lpm(IIFIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v3

    invoke-virtual {v2, v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 91
    iget-object v1, v0, Lio/github/ybshayu/ns/ui/home/NavPanels;->weatherBox:Landroid/widget/LinearLayout;

    const/4 v3, -0x2

    const/4 v6, 0x0

    const/4 v7, 0x4

    invoke-static/range {v3 .. v9}, Lio/github/ybshayu/ns/ui/Ui;->lpm(IIFIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 93
    iget-object v1, v0, Lio/github/ybshayu/ns/ui/home/NavPanels;->weatherBox:Landroid/widget/LinearLayout;

    const/16 v2, 0xa6

    const/4 v3, -0x2

    const v4, 0x800033

    const/16 v5, 0x1a

    const/16 v6, 0x4c

    const/4 v7, 0x0

    invoke-static/range {v2 .. v8}, Lio/github/ybshayu/ns/ui/Ui;->flpm(IIIIIII)Landroid/widget/FrameLayout$LayoutParams;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lio/github/ybshayu/ns/ui/home/NavPanels;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 95
    return-void
.end method


# virtual methods
.method public setClock(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    .line 106
    if-eqz p1, :cond_0

    iget-object v0, p0, Lio/github/ybshayu/ns/ui/home/NavPanels;->timeText:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v0

    invoke-interface {v0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lio/github/ybshayu/ns/ui/home/NavPanels;->timeText:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 107
    :cond_0
    if-eqz p2, :cond_1

    iget-object p1, p0, Lio/github/ybshayu/ns/ui/home/NavPanels;->weekdayText:Landroid/widget/TextView;

    invoke-virtual {p1}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object p1

    invoke-interface {p1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_1

    .line 108
    iget-object p1, p0, Lio/github/ybshayu/ns/ui/home/NavPanels;->weekdayText:Landroid/widget/TextView;

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 109
    :cond_1
    if-eqz p3, :cond_2

    iget-object p1, p0, Lio/github/ybshayu/ns/ui/home/NavPanels;->dateText:Landroid/widget/TextView;

    invoke-virtual {p1}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object p1

    invoke-interface {p1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p3, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_2

    iget-object p1, p0, Lio/github/ybshayu/ns/ui/home/NavPanels;->dateText:Landroid/widget/TextView;

    invoke-virtual {p1, p3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 110
    :cond_2
    return-void
.end method

.method public setListener(Lio/github/ybshayu/ns/ui/home/NavPanels$Listener;)V
    .locals 2

    .line 98
    iget-object v0, p0, Lio/github/ybshayu/ns/ui/home/NavPanels;->zone:Lio/github/ybshayu/ns/ui/home/NavZone;

    new-instance v1, Lio/github/ybshayu/ns/ui/home/NavPanels$1;

    invoke-direct {v1, p0, p1}, Lio/github/ybshayu/ns/ui/home/NavPanels$1;-><init>(Lio/github/ybshayu/ns/ui/home/NavPanels;Lio/github/ybshayu/ns/ui/home/NavPanels$Listener;)V

    invoke-virtual {v0, v1}, Lio/github/ybshayu/ns/ui/home/NavZone;->setListener(Lio/github/ybshayu/ns/ui/home/NavZone$Listener;)V

    .line 103
    return-void
.end method

.method public setNavInfoEnabled(Z)V
    .locals 1

    .line 154
    iget-object v0, p0, Lio/github/ybshayu/ns/ui/home/NavPanels;->zone:Lio/github/ybshayu/ns/ui/home/NavZone;

    invoke-virtual {v0, p1}, Lio/github/ybshayu/ns/ui/home/NavZone;->setUserEnabled(Z)V

    .line 155
    return-void
.end method

.method public setNavTextLight(Z)V
    .locals 1

    .line 149
    iget-object v0, p0, Lio/github/ybshayu/ns/ui/home/NavPanels;->zone:Lio/github/ybshayu/ns/ui/home/NavZone;

    invoke-virtual {v0, p1}, Lio/github/ybshayu/ns/ui/home/NavZone;->setTextLight(Z)V

    .line 150
    return-void
.end method

.method public setWeather(Lio/github/ybshayu/ns/data/DataHub$Weather;)V
    .locals 6

    .line 117
    const/4 v0, 0x0

    if-eqz p1, :cond_0

    invoke-virtual {p1}, Lio/github/ybshayu/ns/data/DataHub$Weather;->usable()Z

    move-result v1

    if-eqz v1, :cond_0

    const/4 v1, 0x1

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    .line 118
    :goto_0
    if-eqz v1, :cond_6

    .line 119
    iget v2, p0, Lio/github/ybshayu/ns/ui/home/NavPanels;->lastWeatherCode:I

    iget v3, p1, Lio/github/ybshayu/ns/data/DataHub$Weather;->code:I

    if-eq v2, v3, :cond_1

    .line 120
    iget v2, p1, Lio/github/ybshayu/ns/data/DataHub$Weather;->code:I

    iput v2, p0, Lio/github/ybshayu/ns/ui/home/NavPanels;->lastWeatherCode:I

    .line 121
    iget-object v2, p0, Lio/github/ybshayu/ns/ui/home/NavPanels;->weatherIcon:Lio/github/ybshayu/ns/ui/IconView;

    iget v3, p1, Lio/github/ybshayu/ns/data/DataHub$Weather;->code:I

    invoke-static {v3}, Lio/github/ybshayu/ns/ui/IconPaths;->weather(I)Ljava/lang/String;

    move-result-object v3

    const v4, 0x3fd9999a    # 1.7f

    const/high16 v5, 0x41c00000    # 24.0f

    invoke-virtual {v2, v3, v5, v5, v4}, Lio/github/ybshayu/ns/ui/IconView;->setPath(Ljava/lang/String;FFF)V

    .line 124
    :cond_1
    iget-object v2, p0, Lio/github/ybshayu/ns/ui/home/NavPanels;->weatherIcon:Lio/github/ybshayu/ns/ui/IconView;

    const/16 v3, -0x4ec3

    invoke-virtual {v2, v3}, Lio/github/ybshayu/ns/ui/IconView;->setColor(I)V

    .line 125
    iget-object v2, p0, Lio/github/ybshayu/ns/ui/home/NavPanels;->weatherTemp:Landroid/widget/TextView;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    iget v4, p1, Lio/github/ybshayu/ns/data/DataHub$Weather;->temp:I

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, "\u00b0"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Lio/github/ybshayu/ns/ui/Ui;->setText(Landroid/widget/TextView;Ljava/lang/CharSequence;)V

    .line 126
    iget-object v2, p0, Lio/github/ybshayu/ns/ui/home/NavPanels;->weatherText:Landroid/widget/TextView;

    iget-object v3, p1, Lio/github/ybshayu/ns/data/DataHub$Weather;->text:Ljava/lang/String;

    if-nez v3, :cond_2

    const-string v3, ""

    goto :goto_1

    :cond_2
    iget-object v3, p1, Lio/github/ybshayu/ns/data/DataHub$Weather;->text:Ljava/lang/String;

    :goto_1
    invoke-static {v2, v3}, Lio/github/ybshayu/ns/ui/Ui;->setText(Landroid/widget/TextView;Ljava/lang/CharSequence;)V

    .line 127
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    .line 128
    iget-object v3, p1, Lio/github/ybshayu/ns/data/DataHub$Weather;->windDir:Ljava/lang/String;

    if-eqz v3, :cond_3

    iget-object v3, p1, Lio/github/ybshayu/ns/data/DataHub$Weather;->windDir:Ljava/lang/String;

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v3

    if-lez v3, :cond_3

    .line 129
    iget-object v3, p1, Lio/github/ybshayu/ns/data/DataHub$Weather;->windDir:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 130
    iget-object v3, p1, Lio/github/ybshayu/ns/data/DataHub$Weather;->windDir:Ljava/lang/String;

    const-string v4, "\u98ce"

    invoke-virtual {v3, v4}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_3

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 132
    :cond_3
    iget-object v3, p1, Lio/github/ybshayu/ns/data/DataHub$Weather;->windPower:Ljava/lang/String;

    if-eqz v3, :cond_5

    iget-object v3, p1, Lio/github/ybshayu/ns/data/DataHub$Weather;->windPower:Ljava/lang/String;

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v3

    if-lez v3, :cond_5

    .line 133
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->length()I

    move-result v3

    if-lez v3, :cond_4

    const-string v3, " "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 134
    :cond_4
    iget-object p1, p1, Lio/github/ybshayu/ns/data/DataHub$Weather;->windPower:Ljava/lang/String;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "\u7ea7"

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 136
    :cond_5
    iget-object p1, p0, Lio/github/ybshayu/ns/ui/home/NavPanels;->weatherWind:Landroid/widget/TextView;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {p1, v2}, Lio/github/ybshayu/ns/ui/Ui;->setText(Landroid/widget/TextView;Ljava/lang/CharSequence;)V

    .line 138
    :cond_6
    iget-object p1, p0, Lio/github/ybshayu/ns/ui/home/NavPanels;->weatherBox:Landroid/widget/LinearLayout;

    const/16 v2, 0x8

    if-eqz v1, :cond_7

    const/4 v3, 0x0

    goto :goto_2

    :cond_7
    const/16 v3, 0x8

    :goto_2
    invoke-virtual {p1, v3}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 139
    iget-object p1, p0, Lio/github/ybshayu/ns/ui/home/NavPanels;->clockBox:Landroid/widget/LinearLayout;

    if-eqz v1, :cond_8

    const/16 v0, 0x8

    :cond_8
    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 140
    return-void
.end method

.method public updateNav(Lio/github/ybshayu/ns/data/DataHub;)V
    .locals 1

    .line 144
    iget-object v0, p0, Lio/github/ybshayu/ns/ui/home/NavPanels;->zone:Lio/github/ybshayu/ns/ui/home/NavZone;

    invoke-virtual {v0, p1}, Lio/github/ybshayu/ns/ui/home/NavZone;->updateNav(Lio/github/ybshayu/ns/data/DataHub;)V

    .line 145
    return-void
.end method
