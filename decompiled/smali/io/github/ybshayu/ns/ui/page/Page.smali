.class public abstract Lio/github/ybshayu/ns/ui/page/Page;
.super Landroid/widget/FrameLayout;
.source "Page.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lio/github/ybshayu/ns/ui/page/Page$Host;
    }
.end annotation


# static fields
.field public static final DOCK_SPACE:I = 0x58


# instance fields
.field protected final body:Landroid/widget/LinearLayout;

.field private final chip:Landroid/widget/TextView;

.field protected host:Lio/github/ybshayu/ns/ui/page/Page$Host;

.field private final title:Landroid/widget/TextView;


# direct methods
.method public constructor <init>(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V
    .locals 18

    .line 49
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-direct/range {p0 .. p1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 51
    new-instance v2, Landroid/graphics/drawable/GradientDrawable;

    sget-object v3, Landroid/graphics/drawable/GradientDrawable$Orientation;->TOP_BOTTOM:Landroid/graphics/drawable/GradientDrawable$Orientation;

    const/4 v4, 0x2

    new-array v4, v4, [I

    fill-array-data v4, :array_0

    invoke-direct {v2, v3, v4}, Landroid/graphics/drawable/GradientDrawable;-><init>(Landroid/graphics/drawable/GradientDrawable$Orientation;[I)V

    .line 54
    invoke-virtual {v0, v2}, Lio/github/ybshayu/ns/ui/page/Page;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 56
    invoke-static/range {p1 .. p1}, Lio/github/ybshayu/ns/ui/Ui;->col(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v2

    .line 59
    const/16 v3, 0x1e

    const/16 v4, 0x48

    const/16 v5, 0x6c

    invoke-virtual {v2, v3, v4, v3, v5}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 60
    new-instance v3, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v4, -0x1

    invoke-direct {v3, v4, v4}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v2, v3}, Lio/github/ybshayu/ns/ui/page/Page;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 63
    invoke-static/range {p1 .. p1}, Lio/github/ybshayu/ns/ui/Ui;->row(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v3

    .line 64
    const/16 v5, 0x10

    invoke-virtual {v3, v5}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 66
    const-string v6, "\u2039 \u8fd4\u56de"

    const/high16 v7, 0x41600000    # 14.0f

    const v8, -0xd0a07

    const/4 v9, 0x0

    invoke-static {v1, v6, v7, v8, v9}, Lio/github/ybshayu/ns/ui/Ui;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v6

    .line 67
    const/high16 v7, 0x41400000    # 12.0f

    const v10, 0xfffffff

    const v11, 0x28ffffff

    invoke-static {v7, v10, v11}, Lio/github/ybshayu/ns/ui/Ui;->glass(FII)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v10

    invoke-virtual {v6, v10}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 68
    const/16 v10, 0x8

    invoke-virtual {v6, v5, v10, v5, v10}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 69
    new-instance v5, Lio/github/ybshayu/ns/ui/page/Page$1;

    invoke-direct {v5, v0}, Lio/github/ybshayu/ns/ui/page/Page$1;-><init>(Lio/github/ybshayu/ns/ui/page/Page;)V

    invoke-virtual {v6, v5}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 74
    invoke-virtual {v3, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 76
    const/high16 v5, 0x41b00000    # 22.0f

    const/4 v6, 0x1

    move-object/from16 v11, p2

    invoke-static {v1, v11, v5, v8, v6}, Lio/github/ybshayu/ns/ui/Ui;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v5

    iput-object v5, v0, Lio/github/ybshayu/ns/ui/page/Page;->title:Landroid/widget/TextView;

    .line 77
    const/4 v11, -0x2

    const/4 v12, -0x2

    const/4 v13, 0x0

    const/16 v14, 0xe

    const/4 v15, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x0

    invoke-static/range {v11 .. v17}, Lio/github/ybshayu/ns/ui/Ui;->lpm(IIFIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v6

    invoke-virtual {v3, v5, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 79
    move-object/from16 v5, p3

    invoke-static {v1, v5, v7, v8, v9}, Lio/github/ybshayu/ns/ui/Ui;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v5

    .line 80
    const/high16 v6, 0x3f000000    # 0.5f

    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setAlpha(F)V

    .line 81
    const/16 v14, 0xc

    invoke-static/range {v11 .. v17}, Lio/github/ybshayu/ns/ui/Ui;->lpm(IIFIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v6

    invoke-virtual {v3, v5, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 83
    invoke-static/range {p1 .. p1}, Lio/github/ybshayu/ns/ui/Ui;->spacer(Landroid/content/Context;)Landroid/view/View;

    move-result-object v5

    invoke-virtual {v3, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 85
    const-string v5, ""

    invoke-static {v1, v5, v7, v8, v9}, Lio/github/ybshayu/ns/ui/Ui;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v5

    iput-object v5, v0, Lio/github/ybshayu/ns/ui/page/Page;->chip:Landroid/widget/TextView;

    .line 86
    const v6, 0x3f19999a    # 0.6f

    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setAlpha(F)V

    .line 87
    iget-object v5, v0, Lio/github/ybshayu/ns/ui/page/Page;->chip:Landroid/widget/TextView;

    invoke-virtual {v5, v10}, Landroid/widget/TextView;->setVisibility(I)V

    .line 88
    iget-object v5, v0, Lio/github/ybshayu/ns/ui/page/Page;->chip:Landroid/widget/TextView;

    const/4 v14, 0x0

    const/16 v16, 0xe

    invoke-static/range {v11 .. v17}, Lio/github/ybshayu/ns/ui/Ui;->lpm(IIFIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v6

    invoke-virtual {v3, v5, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 93
    invoke-virtual {v3, v10}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 94
    const/4 v5, -0x2

    invoke-static {v4, v5}, Lio/github/ybshayu/ns/ui/Ui;->lp(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v4

    invoke-virtual {v2, v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 97
    invoke-static/range {p1 .. p1}, Lio/github/ybshayu/ns/ui/Ui;->col(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v1

    iput-object v1, v0, Lio/github/ybshayu/ns/ui/page/Page;->body:Landroid/widget/LinearLayout;

    .line 98
    const/4 v3, -0x1

    const/4 v4, 0x0

    const/high16 v5, 0x3f800000    # 1.0f

    const/4 v6, 0x0

    const/16 v7, 0xe

    const/4 v8, 0x0

    invoke-static/range {v3 .. v9}, Lio/github/ybshayu/ns/ui/Ui;->lpm(IIFIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v3

    invoke-virtual {v2, v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 99
    return-void

    :array_0
    .array-data 4
        -0x73faf8f6
        -0x2efaf8f6
    .end array-data
.end method

.method public static setToggleState(Landroid/view/View;Z)V
    .locals 5

    .line 179
    if-eqz p1, :cond_0

    const v0, -0xcb3885

    goto :goto_0

    :cond_0
    const v0, 0x28ffffff

    :goto_0
    const/high16 v1, 0x41500000    # 13.0f

    const/4 v2, 0x0

    invoke-static {v1, v0, v2}, Lio/github/ybshayu/ns/ui/Ui;->glass(FII)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v0

    invoke-virtual {p0, v0}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 180
    move-object v0, p0

    check-cast v0, Landroid/widget/FrameLayout;

    invoke-virtual {v0, v2}, Landroid/widget/FrameLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    .line 181
    invoke-virtual {v0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v1

    check-cast v1, Landroid/widget/FrameLayout$LayoutParams;

    .line 182
    if-eqz p1, :cond_1

    const v3, 0x800005

    goto :goto_1

    :cond_1
    const v3, 0x800003

    :goto_1
    or-int/lit8 v3, v3, 0x10

    iput v3, v1, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    .line 183
    const/4 v3, 0x3

    if-eqz p1, :cond_2

    const/4 v4, 0x0

    goto :goto_2

    :cond_2
    const/4 v4, 0x3

    :goto_2
    iput v4, v1, Landroid/widget/FrameLayout$LayoutParams;->leftMargin:I

    .line 184
    if-eqz p1, :cond_3

    const/4 v2, 0x3

    :cond_3
    iput v2, v1, Landroid/widget/FrameLayout$LayoutParams;->rightMargin:I

    .line 185
    invoke-virtual {v0, v1}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 186
    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    invoke-virtual {p0, p1}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    .line 187
    return-void
.end method

.method public static toggleOn(Landroid/view/View;)Z
    .locals 1

    .line 190
    invoke-virtual {p0}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object p0

    .line 191
    instance-of v0, p0, Ljava/lang/Boolean;

    if-eqz v0, :cond_0

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method


# virtual methods
.method protected chip(Landroid/content/Context;Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/view/View;
    .locals 3

    .line 196
    const/high16 v0, 0x41600000    # 14.0f

    const v1, -0xd0a07

    const/4 v2, 0x0

    invoke-static {p1, p2, v0, v1, v2}, Lio/github/ybshayu/ns/ui/Ui;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object p1

    .line 197
    invoke-static {}, Lio/github/ybshayu/ns/ui/Ui;->chip()Landroid/graphics/drawable/GradientDrawable;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 198
    const/16 p2, 0x12

    const/16 v0, 0xb

    invoke-virtual {p1, p2, v0, p2, v0}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 199
    invoke-virtual {p1, p3}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 200
    return-object p1
.end method

.method protected panel(Landroid/content/Context;)Landroid/widget/FrameLayout;
    .locals 3

    .line 151
    invoke-static {p1}, Lio/github/ybshayu/ns/ui/Ui;->frame(Landroid/content/Context;)Landroid/widget/FrameLayout;

    move-result-object p1

    .line 152
    sget v0, Lio/github/ybshayu/ns/ui/Ui;->TAG_CARD:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/FrameLayout;->setTag(Ljava/lang/Object;)V

    .line 153
    invoke-static {}, Lio/github/ybshayu/ns/ui/Palette;->card()I

    move-result v0

    const/high16 v1, 0x41a00000    # 20.0f

    const v2, 0x21ffffff

    invoke-static {v1, v0, v2}, Lio/github/ybshayu/ns/ui/Ui;->glass(FII)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/FrameLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 154
    const/16 v0, 0x14

    const/16 v1, 0x12

    invoke-virtual {p1, v0, v1, v0, v1}, Landroid/widget/FrameLayout;->setPadding(IIII)V

    .line 155
    return-object p1
.end method

.method protected panelTitle(Landroid/content/Context;Ljava/lang/String;)Landroid/widget/TextView;
    .locals 3

    .line 160
    const/high16 v0, 0x41600000    # 14.0f

    const v1, -0xd0a07

    const/4 v2, 0x1

    invoke-static {p1, p2, v0, v1, v2}, Lio/github/ybshayu/ns/ui/Ui;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object p1

    .line 161
    const p2, 0x3f19999a    # 0.6f

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setAlpha(F)V

    .line 162
    return-object p1
.end method

.method protected prow(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;I)Landroid/view/View;
    .locals 9

    .line 128
    invoke-static {p1}, Lio/github/ybshayu/ns/ui/Ui;->row(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v0

    .line 129
    const/16 v1, 0x10

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 130
    const/4 v1, 0x2

    const/16 v2, 0xb

    invoke-virtual {v0, v1, v2, v1, v2}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 131
    const/high16 v1, 0x41600000    # 14.0f

    const v2, -0xd0a07

    const/4 v3, 0x0

    invoke-static {p1, p2, v1, v2, v3}, Lio/github/ybshayu/ns/ui/Ui;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object p2

    .line 132
    const/high16 v2, 0x3f400000    # 0.75f

    invoke-virtual {p2, v2}, Landroid/widget/TextView;->setAlpha(F)V

    .line 133
    invoke-virtual {v0, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 134
    invoke-static {p1}, Lio/github/ybshayu/ns/ui/Ui;->spacer(Landroid/content/Context;)Landroid/view/View;

    move-result-object p2

    invoke-virtual {v0, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 135
    const/4 p2, 0x1

    invoke-static {p1, p3, v1, p4, p2}, Lio/github/ybshayu/ns/ui/Ui;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object p3

    .line 136
    invoke-virtual {p3, p2}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 137
    sget-object p2, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {p3, p2}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 138
    invoke-virtual {v0, p3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 139
    new-instance p2, Landroid/view/View;

    invoke-direct {p2, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 140
    const p3, 0x12ffffff

    invoke-virtual {p2, p3}, Landroid/view/View;->setBackgroundColor(I)V

    .line 142
    invoke-static {p1}, Lio/github/ybshayu/ns/ui/Ui;->frame(Landroid/content/Context;)Landroid/widget/FrameLayout;

    move-result-object p1

    .line 143
    new-instance p3, Landroid/widget/FrameLayout$LayoutParams;

    const/4 p4, -0x1

    const/4 v1, -0x2

    invoke-direct {p3, p4, v1}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p1, v0, p3}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 145
    const/4 v2, -0x1

    const/4 v3, 0x1

    const/16 v4, 0x50

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    invoke-static/range {v2 .. v8}, Lio/github/ybshayu/ns/ui/Ui;->flpm(IIIIIII)Landroid/widget/FrameLayout$LayoutParams;

    move-result-object p3

    invoke-virtual {p1, p2, p3}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 146
    return-object p1
.end method

.method public setChip(Ljava/lang/String;)V
    .locals 1

    .line 109
    if-eqz p1, :cond_1

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 113
    :cond_0
    iget-object v0, p0, Lio/github/ybshayu/ns/ui/page/Page;->chip:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 114
    iget-object p1, p0, Lio/github/ybshayu/ns/ui/page/Page;->chip:Landroid/widget/TextView;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setVisibility(I)V

    .line 115
    return-void

    .line 110
    :cond_1
    :goto_0
    iget-object p1, p0, Lio/github/ybshayu/ns/ui/page/Page;->chip:Landroid/widget/TextView;

    const/16 v0, 0x8

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setVisibility(I)V

    .line 111
    return-void
.end method

.method public setClock(Ljava/lang/String;)V
    .locals 0

    .line 118
    return-void
.end method

.method public setHost(Lio/github/ybshayu/ns/ui/page/Page$Host;)V
    .locals 0

    .line 104
    iput-object p1, p0, Lio/github/ybshayu/ns/ui/page/Page;->host:Lio/github/ybshayu/ns/ui/page/Page$Host;

    .line 105
    return-void
.end method

.method public setTitle(Ljava/lang/String;)V
    .locals 1

    .line 121
    iget-object v0, p0, Lio/github/ybshayu/ns/ui/page/Page;->title:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 122
    return-void
.end method

.method protected toggle(Landroid/content/Context;ZLandroid/view/View$OnClickListener;)Landroid/view/View;
    .locals 9

    .line 167
    invoke-static {p1}, Lio/github/ybshayu/ns/ui/Ui;->frame(Landroid/content/Context;)Landroid/widget/FrameLayout;

    move-result-object v0

    .line 168
    if-eqz p2, :cond_0

    const v1, -0xcb3885

    goto :goto_0

    :cond_0
    const v1, 0x28ffffff

    :goto_0
    const/high16 v2, 0x41500000    # 13.0f

    const/4 v3, 0x0

    invoke-static {v2, v1, v3}, Lio/github/ybshayu/ns/ui/Ui;->glass(FII)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 169
    new-instance v1, Landroid/view/View;

    invoke-direct {v1, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 170
    const/4 p1, -0x1

    invoke-static {p1, v3}, Lio/github/ybshayu/ns/ui/Ui;->oval(II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object p1

    invoke-virtual {v1, p1}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 171
    const/16 v2, 0x14

    const/16 v3, 0x14

    const v4, 0x800013

    const/4 v5, 0x3

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    invoke-static/range {v2 .. v8}, Lio/github/ybshayu/ns/ui/Ui;->flpm(IIIIIII)Landroid/widget/FrameLayout$LayoutParams;

    move-result-object p1

    invoke-virtual {v0, v1, p1}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 172
    invoke-static {p2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/FrameLayout;->setTag(Ljava/lang/Object;)V

    .line 173
    if-eqz p3, :cond_1

    invoke-virtual {v0, p3}, Landroid/widget/FrameLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 174
    :cond_1
    return-object v0
.end method
