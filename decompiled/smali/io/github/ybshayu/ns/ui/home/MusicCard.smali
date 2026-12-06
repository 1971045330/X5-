.class public Lio/github/ybshayu/ns/ui/home/MusicCard;
.super Landroid/widget/LinearLayout;
.source "MusicCard.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lio/github/ybshayu/ns/ui/home/MusicCard$Listener;
    }
.end annotation


# static fields
.field private static final I_NEXT:Ljava/lang/String; = "M16.9 5h2.6v14h-2.6Z M4.5 5L14.8 12 4.5 19Z"

.field private static final I_PAUSE:Ljava/lang/String; = "M8 5h3v14H8Z M13.5 5h3v14h-3Z"

.field private static final I_PLAY:Ljava/lang/String; = "M7 4.5L20 12 7 19.5Z"

.field private static final I_PREV:Ljava/lang/String; = "M4.5 5h2.6v14H4.5Z M19.5 5L9.2 12 19.5 19Z"

.field private static final LYRIC_HI_COMPACT:F = 30.0f

.field private static final LYRIC_HI_WIDE:F = 42.0f

.field private static final LYRIC_LO_COMPACT:F = 12.0f

.field private static final LYRIC_LO_WIDE:F = 16.0f


# instance fields
.field private final artist:Landroid/widget/TextView;

.field private final bigText:Landroid/widget/TextView;

.field private compact:Z

.field private final keyBox:[Landroid/widget/FrameLayout;

.field private final keys:Landroid/widget/LinearLayout;

.field private listener:Lio/github/ybshayu/ns/ui/home/MusicCard$Listener;

.field private final lyric:Landroid/widget/TextView;

.field private final lyricBox:Landroid/widget/FrameLayout;

.field private final midCol:Landroid/widget/LinearLayout;

.field private placeholder:Z

.field private final playIcon:Lio/github/ybshayu/ns/ui/IconView;

.field private playing:Z

.field private final subText:Landroid/widget/TextView;

.field private final timeLabel:Landroid/widget/TextView;

.field private final title:Landroid/widget/TextView;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 19

    .line 81
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-direct/range {p0 .. p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 71
    const/4 v2, 0x3

    new-array v3, v2, [Landroid/widget/FrameLayout;

    iput-object v3, v0, Lio/github/ybshayu/ns/ui/home/MusicCard;->keyBox:[Landroid/widget/FrameLayout;

    .line 82
    const/4 v3, 0x1

    invoke-virtual {v0, v3}, Lio/github/ybshayu/ns/ui/home/MusicCard;->setOrientation(I)V

    .line 83
    invoke-static/range {p0 .. p0}, Lio/github/ybshayu/ns/ui/Ui;->cardTagged(Landroid/view/View;)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v4

    invoke-virtual {v0, v4}, Lio/github/ybshayu/ns/ui/home/MusicCard;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 84
    const/16 v4, 0xe

    const/16 v5, 0x16

    invoke-virtual {v0, v4, v4, v5, v4}, Lio/github/ybshayu/ns/ui/home/MusicCard;->setPadding(IIII)V

    .line 87
    invoke-static/range {p1 .. p1}, Lio/github/ybshayu/ns/ui/Ui;->frame(Landroid/content/Context;)Landroid/widget/FrameLayout;

    move-result-object v4

    .line 88
    invoke-static/range {p1 .. p1}, Lio/github/ybshayu/ns/ui/Ui;->row(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v5

    .line 89
    const/16 v6, 0x11

    invoke-virtual {v5, v6}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 90
    const-string v7, "\u672a\u8fde\u63a5"

    const/high16 v8, 0x41a80000    # 21.0f

    const v9, -0xd0a07

    invoke-static {v1, v7, v8, v9, v3}, Lio/github/ybshayu/ns/ui/Ui;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v7

    iput-object v7, v0, Lio/github/ybshayu/ns/ui/home/MusicCard;->title:Landroid/widget/TextView;

    .line 91
    invoke-virtual {v7, v3}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 92
    iget-object v7, v0, Lio/github/ybshayu/ns/ui/home/MusicCard;->title:Landroid/widget/TextView;

    sget-object v8, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v7, v8}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 93
    iget-object v7, v0, Lio/github/ybshayu/ns/ui/home/MusicCard;->title:Landroid/widget/TextView;

    const/4 v10, -0x2

    const/4 v11, -0x2

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x0

    invoke-static/range {v10 .. v16}, Lio/github/ybshayu/ns/ui/Ui;->lpm(IIFIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v8

    invoke-virtual {v5, v7, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 95
    const-string v7, ""

    const/high16 v8, 0x41500000    # 13.0f

    const/4 v10, 0x0

    invoke-static {v1, v7, v8, v9, v10}, Lio/github/ybshayu/ns/ui/Ui;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v8

    iput-object v8, v0, Lio/github/ybshayu/ns/ui/home/MusicCard;->artist:Landroid/widget/TextView;

    .line 96
    const v11, 0x3f333333    # 0.7f

    invoke-virtual {v8, v11}, Landroid/widget/TextView;->setAlpha(F)V

    .line 97
    iget-object v8, v0, Lio/github/ybshayu/ns/ui/home/MusicCard;->artist:Landroid/widget/TextView;

    invoke-virtual {v8, v3}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 98
    iget-object v8, v0, Lio/github/ybshayu/ns/ui/home/MusicCard;->artist:Landroid/widget/TextView;

    sget-object v11, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v8, v11}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 99
    iget-object v8, v0, Lio/github/ybshayu/ns/ui/home/MusicCard;->artist:Landroid/widget/TextView;

    const/4 v11, -0x2

    const/4 v12, -0x2

    const/4 v13, 0x0

    const/16 v14, 0xa

    const/16 v17, 0x0

    invoke-static/range {v11 .. v17}, Lio/github/ybshayu/ns/ui/Ui;->lpm(IIFIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v11

    invoke-virtual {v5, v8, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 100
    const/4 v8, -0x2

    invoke-static {v8, v8, v6}, Lio/github/ybshayu/ns/ui/Ui;->flGravity(III)Landroid/widget/FrameLayout$LayoutParams;

    move-result-object v11

    invoke-virtual {v4, v5, v11}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 104
    const/high16 v5, 0x41300000    # 11.0f

    invoke-static {v1, v7, v5, v9, v10}, Lio/github/ybshayu/ns/ui/Ui;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v5

    iput-object v5, v0, Lio/github/ybshayu/ns/ui/home/MusicCard;->timeLabel:Landroid/widget/TextView;

    .line 105
    const v11, 0x3ee66666    # 0.45f

    invoke-virtual {v5, v11}, Landroid/widget/TextView;->setAlpha(F)V

    .line 106
    iget-object v5, v0, Lio/github/ybshayu/ns/ui/home/MusicCard;->timeLabel:Landroid/widget/TextView;

    invoke-virtual {v5, v3}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 107
    iget-object v5, v0, Lio/github/ybshayu/ns/ui/home/MusicCard;->timeLabel:Landroid/widget/TextView;

    const v11, 0x800015

    invoke-static {v8, v8, v11}, Lio/github/ybshayu/ns/ui/Ui;->flGravity(III)Landroid/widget/FrameLayout$LayoutParams;

    move-result-object v11

    invoke-virtual {v4, v5, v11}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 112
    const/4 v12, -0x1

    const/4 v13, -0x2

    const/4 v14, 0x0

    const/16 v18, 0x0

    invoke-static/range {v12 .. v18}, Lio/github/ybshayu/ns/ui/Ui;->lpm(IIFIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v5

    invoke-virtual {v0, v4, v5}, Lio/github/ybshayu/ns/ui/home/MusicCard;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 118
    invoke-static/range {p1 .. p1}, Lio/github/ybshayu/ns/ui/Ui;->frame(Landroid/content/Context;)Landroid/widget/FrameLayout;

    move-result-object v4

    iput-object v4, v0, Lio/github/ybshayu/ns/ui/home/MusicCard;->lyricBox:Landroid/widget/FrameLayout;

    .line 119
    const/high16 v4, 0x41c00000    # 24.0f

    invoke-static {v1, v7, v4, v9, v3}, Lio/github/ybshayu/ns/ui/Ui;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v4

    iput-object v4, v0, Lio/github/ybshayu/ns/ui/home/MusicCard;->lyric:Landroid/widget/TextView;

    .line 120
    invoke-virtual {v4, v3}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 121
    iget-object v4, v0, Lio/github/ybshayu/ns/ui/home/MusicCard;->lyric:Landroid/widget/TextView;

    const/4 v5, 0x0

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 122
    iget-object v4, v0, Lio/github/ybshayu/ns/ui/home/MusicCard;->lyric:Landroid/widget/TextView;

    invoke-virtual {v4, v6}, Landroid/widget/TextView;->setGravity(I)V

    .line 123
    iget-object v4, v0, Lio/github/ybshayu/ns/ui/home/MusicCard;->lyric:Landroid/widget/TextView;

    invoke-virtual {v4}, Landroid/widget/TextView;->getTypeface()Landroid/graphics/Typeface;

    move-result-object v5

    invoke-virtual {v4, v5, v3}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    .line 124
    iget-object v4, v0, Lio/github/ybshayu/ns/ui/home/MusicCard;->lyricBox:Landroid/widget/FrameLayout;

    iget-object v5, v0, Lio/github/ybshayu/ns/ui/home/MusicCard;->lyric:Landroid/widget/TextView;

    invoke-static {v8, v8, v6}, Lio/github/ybshayu/ns/ui/Ui;->flGravity(III)Landroid/widget/FrameLayout$LayoutParams;

    move-result-object v11

    invoke-virtual {v4, v5, v11}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 128
    invoke-static/range {p1 .. p1}, Lio/github/ybshayu/ns/ui/Ui;->col(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v4

    iput-object v4, v0, Lio/github/ybshayu/ns/ui/home/MusicCard;->midCol:Landroid/widget/LinearLayout;

    .line 129
    invoke-virtual {v4, v6}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 130
    const/high16 v4, 0x42080000    # 34.0f

    invoke-static {v1, v7, v4, v9, v3}, Lio/github/ybshayu/ns/ui/Ui;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v4

    iput-object v4, v0, Lio/github/ybshayu/ns/ui/home/MusicCard;->bigText:Landroid/widget/TextView;

    .line 131
    invoke-virtual {v4, v3}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 132
    iget-object v4, v0, Lio/github/ybshayu/ns/ui/home/MusicCard;->bigText:Landroid/widget/TextView;

    invoke-virtual {v4, v6}, Landroid/widget/TextView;->setGravity(I)V

    .line 133
    iget-object v4, v0, Lio/github/ybshayu/ns/ui/home/MusicCard;->midCol:Landroid/widget/LinearLayout;

    iget-object v5, v0, Lio/github/ybshayu/ns/ui/home/MusicCard;->bigText:Landroid/widget/TextView;

    const/4 v11, -0x2

    const/4 v12, -0x2

    const/4 v13, 0x0

    const/4 v14, 0x0

    invoke-static/range {v11 .. v17}, Lio/github/ybshayu/ns/ui/Ui;->lpm(IIFIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v11

    invoke-virtual {v4, v5, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 135
    const/high16 v4, 0x41600000    # 14.0f

    invoke-static {v1, v7, v4, v9, v10}, Lio/github/ybshayu/ns/ui/Ui;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v4

    iput-object v4, v0, Lio/github/ybshayu/ns/ui/home/MusicCard;->subText:Landroid/widget/TextView;

    .line 136
    const v5, 0x3f0ccccd    # 0.55f

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setAlpha(F)V

    .line 137
    iget-object v4, v0, Lio/github/ybshayu/ns/ui/home/MusicCard;->subText:Landroid/widget/TextView;

    invoke-virtual {v4, v3}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 138
    iget-object v4, v0, Lio/github/ybshayu/ns/ui/home/MusicCard;->subText:Landroid/widget/TextView;

    invoke-virtual {v4, v6}, Landroid/widget/TextView;->setGravity(I)V

    .line 139
    iget-object v4, v0, Lio/github/ybshayu/ns/ui/home/MusicCard;->midCol:Landroid/widget/LinearLayout;

    iget-object v5, v0, Lio/github/ybshayu/ns/ui/home/MusicCard;->subText:Landroid/widget/TextView;

    const/4 v11, -0x2

    const/4 v15, 0x3

    invoke-static/range {v11 .. v17}, Lio/github/ybshayu/ns/ui/Ui;->lpm(IIFIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v7

    invoke-virtual {v4, v5, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 141
    iget-object v4, v0, Lio/github/ybshayu/ns/ui/home/MusicCard;->midCol:Landroid/widget/LinearLayout;

    const/16 v5, 0x8

    invoke-virtual {v4, v5}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 142
    iget-object v4, v0, Lio/github/ybshayu/ns/ui/home/MusicCard;->lyricBox:Landroid/widget/FrameLayout;

    iget-object v5, v0, Lio/github/ybshayu/ns/ui/home/MusicCard;->midCol:Landroid/widget/LinearLayout;

    invoke-static {v8, v8, v6}, Lio/github/ybshayu/ns/ui/Ui;->flGravity(III)Landroid/widget/FrameLayout$LayoutParams;

    move-result-object v6

    invoke-virtual {v4, v5, v6}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 145
    iget-object v4, v0, Lio/github/ybshayu/ns/ui/home/MusicCard;->lyricBox:Landroid/widget/FrameLayout;

    const/4 v11, -0x1

    const/4 v12, 0x0

    const/high16 v13, 0x3f800000    # 1.0f

    const/4 v15, 0x4

    invoke-static/range {v11 .. v17}, Lio/github/ybshayu/ns/ui/Ui;->lpm(IIFIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v5

    invoke-virtual {v0, v4, v5}, Lio/github/ybshayu/ns/ui/home/MusicCard;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 146
    iget-object v4, v0, Lio/github/ybshayu/ns/ui/home/MusicCard;->lyricBox:Landroid/widget/FrameLayout;

    new-instance v5, Lio/github/ybshayu/ns/ui/home/MusicCard$1;

    invoke-direct {v5, v0}, Lio/github/ybshayu/ns/ui/home/MusicCard$1;-><init>(Lio/github/ybshayu/ns/ui/home/MusicCard;)V

    invoke-virtual {v4, v5}, Landroid/widget/FrameLayout;->addOnLayoutChangeListener(Landroid/view/View$OnLayoutChangeListener;)V

    .line 154
    invoke-static/range {p1 .. p1}, Lio/github/ybshayu/ns/ui/Ui;->row(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v4

    iput-object v4, v0, Lio/github/ybshayu/ns/ui/home/MusicCard;->keys:Landroid/widget/LinearLayout;

    .line 155
    const/16 v5, 0x10

    invoke-virtual {v4, v5}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 156
    iget-object v4, v0, Lio/github/ybshayu/ns/ui/home/MusicCard;->keyBox:[Landroid/widget/FrameLayout;

    new-instance v5, Lio/github/ybshayu/ns/ui/home/MusicCard$2;

    invoke-direct {v5, v0}, Lio/github/ybshayu/ns/ui/home/MusicCard$2;-><init>(Lio/github/ybshayu/ns/ui/home/MusicCard;)V

    const-string v6, "M4.5 5h2.6v14H4.5Z M19.5 5L9.2 12 19.5 19Z"

    invoke-direct {v0, v1, v6, v10, v5}, Lio/github/ybshayu/ns/ui/home/MusicCard;->key(Landroid/content/Context;Ljava/lang/String;ZLandroid/view/View$OnClickListener;)Landroid/widget/FrameLayout;

    move-result-object v5

    aput-object v5, v4, v10

    .line 161
    iget-object v4, v0, Lio/github/ybshayu/ns/ui/home/MusicCard;->keyBox:[Landroid/widget/FrameLayout;

    new-instance v5, Lio/github/ybshayu/ns/ui/home/MusicCard$3;

    invoke-direct {v5, v0}, Lio/github/ybshayu/ns/ui/home/MusicCard$3;-><init>(Lio/github/ybshayu/ns/ui/home/MusicCard;)V

    const-string v6, "M7 4.5L20 12 7 19.5Z"

    invoke-direct {v0, v1, v6, v3, v5}, Lio/github/ybshayu/ns/ui/home/MusicCard;->key(Landroid/content/Context;Ljava/lang/String;ZLandroid/view/View$OnClickListener;)Landroid/widget/FrameLayout;

    move-result-object v5

    aput-object v5, v4, v3

    .line 166
    iget-object v4, v0, Lio/github/ybshayu/ns/ui/home/MusicCard;->keyBox:[Landroid/widget/FrameLayout;

    new-instance v5, Lio/github/ybshayu/ns/ui/home/MusicCard$4;

    invoke-direct {v5, v0}, Lio/github/ybshayu/ns/ui/home/MusicCard$4;-><init>(Lio/github/ybshayu/ns/ui/home/MusicCard;)V

    const-string v6, "M16.9 5h2.6v14h-2.6Z M4.5 5L14.8 12 4.5 19Z"

    invoke-direct {v0, v1, v6, v10, v5}, Lio/github/ybshayu/ns/ui/home/MusicCard;->key(Landroid/content/Context;Ljava/lang/String;ZLandroid/view/View$OnClickListener;)Landroid/widget/FrameLayout;

    move-result-object v1

    const/4 v5, 0x2

    aput-object v1, v4, v5

    .line 171
    const/4 v1, 0x0

    :goto_0
    if-ge v1, v2, :cond_0

    .line 172
    iget-object v4, v0, Lio/github/ybshayu/ns/ui/home/MusicCard;->keys:Landroid/widget/LinearLayout;

    iget-object v5, v0, Lio/github/ybshayu/ns/ui/home/MusicCard;->keyBox:[Landroid/widget/FrameLayout;

    aget-object v5, v5, v1

    const/4 v11, 0x0

    const/4 v12, -0x1

    const/high16 v13, 0x3f800000    # 1.0f

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x0

    invoke-static/range {v11 .. v17}, Lio/github/ybshayu/ns/ui/Ui;->lpm(IIFIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v6

    invoke-virtual {v4, v5, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 171
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 174
    :cond_0
    iget-object v1, v0, Lio/github/ybshayu/ns/ui/home/MusicCard;->keys:Landroid/widget/LinearLayout;

    const/4 v11, -0x1

    const/16 v12, 0x38

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x0

    invoke-static/range {v11 .. v17}, Lio/github/ybshayu/ns/ui/Ui;->lpm(IIFIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lio/github/ybshayu/ns/ui/home/MusicCard;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 176
    iget-object v1, v0, Lio/github/ybshayu/ns/ui/home/MusicCard;->keyBox:[Landroid/widget/FrameLayout;

    aget-object v1, v1, v3

    invoke-virtual {v1, v10}, Landroid/widget/FrameLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Lio/github/ybshayu/ns/ui/IconView;

    iput-object v1, v0, Lio/github/ybshayu/ns/ui/home/MusicCard;->playIcon:Lio/github/ybshayu/ns/ui/IconView;

    .line 177
    invoke-virtual {v0, v10}, Lio/github/ybshayu/ns/ui/home/MusicCard;->setCompact(Z)V

    .line 178
    return-void
.end method

.method static synthetic access$000(Lio/github/ybshayu/ns/ui/home/MusicCard;)V
    .locals 0

    .line 37
    invoke-direct {p0}, Lio/github/ybshayu/ns/ui/home/MusicCard;->fitLyric()V

    return-void
.end method

.method static synthetic access$100(Lio/github/ybshayu/ns/ui/home/MusicCard;)Lio/github/ybshayu/ns/ui/home/MusicCard$Listener;
    .locals 0

    .line 37
    iget-object p0, p0, Lio/github/ybshayu/ns/ui/home/MusicCard;->listener:Lio/github/ybshayu/ns/ui/home/MusicCard$Listener;

    return-object p0
.end method

.method private alignPlaceholder(Z)V
    .locals 2

    .line 373
    iget-object v0, p0, Lio/github/ybshayu/ns/ui/home/MusicCard;->lyric:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Landroid/widget/FrameLayout$LayoutParams;

    .line 374
    if-nez v0, :cond_0

    return-void

    .line 375
    :cond_0
    if-eqz p1, :cond_1

    const/16 v1, 0x31

    goto :goto_0

    :cond_1
    const/16 v1, 0x11

    :goto_0
    iput v1, v0, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    .line 376
    if-eqz p1, :cond_3

    iget-boolean p1, p0, Lio/github/ybshayu/ns/ui/home/MusicCard;->compact:Z

    if-eqz p1, :cond_2

    const/16 p1, 0x8

    goto :goto_1

    :cond_2
    const/16 p1, 0xc

    goto :goto_1

    :cond_3
    const/4 p1, 0x0

    :goto_1
    iput p1, v0, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    .line 377
    iget-object p1, p0, Lio/github/ybshayu/ns/ui/home/MusicCard;->lyric:Landroid/widget/TextView;

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 378
    return-void
.end method

.method private fitLyric()V
    .locals 8

    .line 385
    iget-object v0, p0, Lio/github/ybshayu/ns/ui/home/MusicCard;->lyricBox:Landroid/widget/FrameLayout;

    invoke-virtual {v0}, Landroid/widget/FrameLayout;->getWidth()I

    move-result v0

    .line 386
    if-gtz v0, :cond_0

    .line 387
    iget-object v0, p0, Lio/github/ybshayu/ns/ui/home/MusicCard;->lyricBox:Landroid/widget/FrameLayout;

    new-instance v1, Lio/github/ybshayu/ns/ui/home/MusicCard$5;

    invoke-direct {v1, p0}, Lio/github/ybshayu/ns/ui/home/MusicCard$5;-><init>(Lio/github/ybshayu/ns/ui/home/MusicCard;)V

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->post(Ljava/lang/Runnable;)Z

    .line 392
    return-void

    .line 394
    :cond_0
    iget-boolean v1, p0, Lio/github/ybshayu/ns/ui/home/MusicCard;->placeholder:Z

    const/4 v2, 0x0

    if-eqz v1, :cond_2

    .line 395
    iget-object v0, p0, Lio/github/ybshayu/ns/ui/home/MusicCard;->lyric:Landroid/widget/TextView;

    iget-boolean v1, p0, Lio/github/ybshayu/ns/ui/home/MusicCard;->compact:Z

    if-eqz v1, :cond_1

    const/high16 v1, 0x41a00000    # 20.0f

    goto :goto_0

    :cond_1
    const/high16 v1, 0x41d00000    # 26.0f

    :goto_0
    invoke-virtual {v0, v2, v1}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 396
    return-void

    .line 398
    :cond_2
    iget-object v1, p0, Lio/github/ybshayu/ns/ui/home/MusicCard;->lyric:Landroid/widget/TextView;

    invoke-virtual {v1}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v1

    invoke-interface {v1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v1

    .line 399
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v3

    if-nez v3, :cond_3

    return-void

    .line 400
    :cond_3
    iget-boolean v3, p0, Lio/github/ybshayu/ns/ui/home/MusicCard;->compact:Z

    if-eqz v3, :cond_4

    const/high16 v3, 0x41f00000    # 30.0f

    goto :goto_1

    :cond_4
    const/high16 v3, 0x42280000    # 42.0f

    .line 401
    :goto_1
    iget-boolean v4, p0, Lio/github/ybshayu/ns/ui/home/MusicCard;->compact:Z

    if-eqz v4, :cond_5

    const/high16 v4, 0x41400000    # 12.0f

    goto :goto_2

    :cond_5
    const/high16 v4, 0x41800000    # 16.0f

    .line 402
    :goto_2
    new-instance v5, Landroid/text/TextPaint;

    const/4 v6, 0x1

    invoke-direct {v5, v6}, Landroid/text/TextPaint;-><init>(I)V

    .line 403
    iget-object v6, p0, Lio/github/ybshayu/ns/ui/home/MusicCard;->lyric:Landroid/widget/TextView;

    invoke-virtual {v6}, Landroid/widget/TextView;->getTypeface()Landroid/graphics/Typeface;

    move-result-object v6

    invoke-virtual {v5, v6}, Landroid/text/TextPaint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 404
    nop

    .line 405
    :goto_3
    cmpl-float v6, v3, v4

    if-lez v6, :cond_7

    .line 406
    invoke-virtual {v5, v3}, Landroid/text/TextPaint;->setTextSize(F)V

    .line 407
    invoke-virtual {v5, v1}, Landroid/text/TextPaint;->measureText(Ljava/lang/String;)F

    move-result v6

    int-to-float v7, v0

    cmpg-float v6, v6, v7

    if-gtz v6, :cond_6

    goto :goto_4

    .line 408
    :cond_6
    const/high16 v6, 0x3f000000    # 0.5f

    sub-float/2addr v3, v6

    goto :goto_3

    .line 410
    :cond_7
    :goto_4
    iget-object v0, p0, Lio/github/ybshayu/ns/ui/home/MusicCard;->lyric:Landroid/widget/TextView;

    invoke-virtual {v0, v2, v3}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 411
    return-void
.end method

.method private static fmt(I)Ljava/lang/String;
    .locals 4

    .line 414
    if-gtz p0, :cond_0

    const-string p0, "--:--"

    return-object p0

    .line 415
    :cond_0
    sget-object v0, Ljava/util/Locale;->US:Ljava/util/Locale;

    const/4 v1, 0x2

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    div-int/lit8 v3, p0, 0x3c

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    aput-object v3, v1, v2

    const/4 v2, 0x1

    rem-int/lit8 p0, p0, 0x3c

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    aput-object p0, v1, v2

    const-string p0, "%02d:%02d"

    invoke-static {v0, p0, v1}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private key(Landroid/content/Context;Ljava/lang/String;ZLandroid/view/View$OnClickListener;)Landroid/widget/FrameLayout;
    .locals 3

    .line 182
    invoke-static {p1}, Lio/github/ybshayu/ns/ui/Ui;->frame(Landroid/content/Context;)Landroid/widget/FrameLayout;

    move-result-object v0

    .line 185
    if-eqz p3, :cond_0

    const/high16 v1, 0x42600000    # 56.0f

    goto :goto_0

    :cond_0
    const/high16 v1, 0x42480000    # 50.0f

    :goto_0
    const v2, -0xd0a07

    invoke-static {p1, p2, v1, v2}, Lio/github/ybshayu/ns/ui/Ui;->iconFill(Landroid/content/Context;Ljava/lang/String;FI)Lio/github/ybshayu/ns/ui/IconView;

    move-result-object p1

    .line 186
    const/16 p2, 0x38

    const/16 v1, 0x32

    if-eqz p3, :cond_1

    const/16 v2, 0x38

    goto :goto_1

    :cond_1
    const/16 v2, 0x32

    :goto_1
    if-eqz p3, :cond_2

    goto :goto_2

    :cond_2
    const/16 p2, 0x32

    :goto_2
    const/16 p3, 0x11

    invoke-static {v2, p2, p3}, Lio/github/ybshayu/ns/ui/Ui;->flGravity(III)Landroid/widget/FrameLayout$LayoutParams;

    move-result-object p2

    invoke-virtual {v0, p1, p2}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 187
    invoke-virtual {v0, p4}, Landroid/widget/FrameLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 188
    const/4 p1, 0x1

    invoke-virtual {v0, p1}, Landroid/widget/FrameLayout;->setClickable(Z)V

    .line 189
    return-object v0
.end method

.method private setDimKeys(Z)V
    .locals 2

    .line 342
    if-eqz p1, :cond_0

    const p1, 0x3e8f5c29    # 0.28f

    goto :goto_0

    :cond_0
    const/high16 p1, 0x3f800000    # 1.0f

    .line 343
    :goto_0
    const/4 v0, 0x0

    :goto_1
    const/4 v1, 0x3

    if-ge v0, v1, :cond_1

    iget-object v1, p0, Lio/github/ybshayu/ns/ui/home/MusicCard;->keyBox:[Landroid/widget/FrameLayout;

    aget-object v1, v1, v0

    invoke-virtual {v1, p1}, Landroid/widget/FrameLayout;->setAlpha(F)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    .line 344
    :cond_1
    return-void
.end method

.method private setLyric(Ljava/lang/String;)V
    .locals 2

    .line 347
    if-nez p1, :cond_0

    const-string p1, ""

    .line 348
    :cond_0
    const/4 v0, 0x0

    iput-boolean v0, p0, Lio/github/ybshayu/ns/ui/home/MusicCard;->placeholder:Z

    .line 349
    iget-object v0, p0, Lio/github/ybshayu/ns/ui/home/MusicCard;->lyric:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v0

    invoke-interface {v0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lio/github/ybshayu/ns/ui/home/MusicCard;->lyric:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->getTextSize()F

    move-result v0

    const/4 v1, 0x0

    cmpl-float v0, v0, v1

    if-lez v0, :cond_1

    .line 350
    invoke-direct {p0}, Lio/github/ybshayu/ns/ui/home/MusicCard;->fitLyric()V

    .line 351
    return-void

    .line 353
    :cond_1
    iget-object v0, p0, Lio/github/ybshayu/ns/ui/home/MusicCard;->lyric:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 354
    invoke-direct {p0}, Lio/github/ybshayu/ns/ui/home/MusicCard;->fitLyric()V

    .line 355
    return-void
.end method

.method private setPlaying(Z)V
    .locals 3

    .line 333
    iget-boolean v0, p0, Lio/github/ybshayu/ns/ui/home/MusicCard;->playing:Z

    if-ne p1, v0, :cond_0

    return-void

    .line 334
    :cond_0
    iput-boolean p1, p0, Lio/github/ybshayu/ns/ui/home/MusicCard;->playing:Z

    .line 335
    iget-object v0, p0, Lio/github/ybshayu/ns/ui/home/MusicCard;->playIcon:Lio/github/ybshayu/ns/ui/IconView;

    if-eqz p1, :cond_1

    const-string p1, "M8 5h3v14H8Z M13.5 5h3v14h-3Z"

    goto :goto_0

    :cond_1
    const-string p1, "M7 4.5L20 12 7 19.5Z"

    :goto_0
    const/4 v1, 0x0

    const/high16 v2, 0x41c00000    # 24.0f

    invoke-virtual {v0, p1, v2, v2, v1}, Lio/github/ybshayu/ns/ui/IconView;->setPath(Ljava/lang/String;FFF)V

    .line 336
    iget-object p1, p0, Lio/github/ybshayu/ns/ui/home/MusicCard;->playIcon:Lio/github/ybshayu/ns/ui/IconView;

    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Lio/github/ybshayu/ns/ui/IconView;->setFillMode(Z)V

    .line 337
    iget-object p1, p0, Lio/github/ybshayu/ns/ui/home/MusicCard;->playIcon:Lio/github/ybshayu/ns/ui/IconView;

    const v0, -0xd0a07

    invoke-virtual {p1, v0}, Lio/github/ybshayu/ns/ui/IconView;->setColor(I)V

    .line 338
    return-void
.end method

.method private showPlaceholder(Ljava/lang/String;)V
    .locals 3

    .line 359
    const/4 v0, 0x1

    iput-boolean v0, p0, Lio/github/ybshayu/ns/ui/home/MusicCard;->placeholder:Z

    .line 360
    iget-object v1, p0, Lio/github/ybshayu/ns/ui/home/MusicCard;->lyric:Landroid/widget/TextView;

    invoke-virtual {v1}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v1

    invoke-interface {v1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_0

    iget-object v1, p0, Lio/github/ybshayu/ns/ui/home/MusicCard;->lyric:Landroid/widget/TextView;

    invoke-virtual {v1, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 361
    :cond_0
    iget-object p1, p0, Lio/github/ybshayu/ns/ui/home/MusicCard;->lyric:Landroid/widget/TextView;

    const/4 v1, 0x0

    iget-boolean v2, p0, Lio/github/ybshayu/ns/ui/home/MusicCard;->compact:Z

    if-eqz v2, :cond_1

    const/high16 v2, 0x41a00000    # 20.0f

    goto :goto_0

    :cond_1
    const/high16 v2, 0x41d00000    # 26.0f

    :goto_0
    invoke-virtual {p1, v1, v2}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 362
    invoke-direct {p0, v0}, Lio/github/ybshayu/ns/ui/home/MusicCard;->alignPlaceholder(Z)V

    .line 363
    return-void
.end method

.method private updateBt(Lio/github/ybshayu/ns/data/DataHub$Music;)V
    .locals 4

    .line 239
    iget-object v0, p0, Lio/github/ybshayu/ns/ui/home/MusicCard;->midCol:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getVisibility()I

    move-result v0

    const/16 v1, 0x8

    const/4 v2, 0x0

    if-eq v0, v1, :cond_0

    .line 240
    iget-object v0, p0, Lio/github/ybshayu/ns/ui/home/MusicCard;->midCol:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 241
    iget-object v0, p0, Lio/github/ybshayu/ns/ui/home/MusicCard;->lyric:Landroid/widget/TextView;

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setVisibility(I)V

    .line 243
    :cond_0
    invoke-virtual {p1}, Lio/github/ybshayu/ns/data/DataHub$Music;->hasData()Z

    move-result v0

    .line 245
    const-string v1, ""

    if-nez v0, :cond_3

    .line 246
    iget-object p1, p0, Lio/github/ybshayu/ns/ui/home/MusicCard;->title:Landroid/widget/TextView;

    invoke-virtual {p1}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object p1

    invoke-interface {p1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "\u672a\u8fde\u63a5"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_1

    .line 247
    iget-object p1, p0, Lio/github/ybshayu/ns/ui/home/MusicCard;->title:Landroid/widget/TextView;

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 248
    iget-object p1, p0, Lio/github/ybshayu/ns/ui/home/MusicCard;->title:Landroid/widget/TextView;

    const/high16 v0, 0x3f000000    # 0.5f

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setAlpha(F)V

    .line 250
    :cond_1
    iget-object p1, p0, Lio/github/ybshayu/ns/ui/home/MusicCard;->artist:Landroid/widget/TextView;

    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 251
    const-string p1, "\u672a\u5728\u64ad\u653e"

    invoke-direct {p0, p1}, Lio/github/ybshayu/ns/ui/home/MusicCard;->showPlaceholder(Ljava/lang/String;)V

    .line 252
    iget-object p1, p0, Lio/github/ybshayu/ns/ui/home/MusicCard;->timeLabel:Landroid/widget/TextView;

    invoke-virtual {p1}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object p1

    invoke-interface {p1}, Ljava/lang/CharSequence;->length()I

    move-result p1

    if-lez p1, :cond_2

    iget-object p1, p0, Lio/github/ybshayu/ns/ui/home/MusicCard;->timeLabel:Landroid/widget/TextView;

    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 253
    :cond_2
    invoke-direct {p0, v2}, Lio/github/ybshayu/ns/ui/home/MusicCard;->setPlaying(Z)V

    .line 254
    const/4 p1, 0x1

    invoke-direct {p0, p1}, Lio/github/ybshayu/ns/ui/home/MusicCard;->setDimKeys(Z)V

    .line 255
    return-void

    .line 258
    :cond_3
    invoke-direct {p0, v2}, Lio/github/ybshayu/ns/ui/home/MusicCard;->setDimKeys(Z)V

    .line 259
    invoke-direct {p0, v2}, Lio/github/ybshayu/ns/ui/home/MusicCard;->alignPlaceholder(Z)V

    .line 260
    iget-object v0, p0, Lio/github/ybshayu/ns/ui/home/MusicCard;->title:Landroid/widget/TextView;

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setAlpha(F)V

    .line 261
    iget-object v0, p1, Lio/github/ybshayu/ns/data/DataHub$Music;->title:Ljava/lang/String;

    if-nez v0, :cond_4

    move-object v0, v1

    goto :goto_0

    :cond_4
    iget-object v0, p1, Lio/github/ybshayu/ns/data/DataHub$Music;->title:Ljava/lang/String;

    .line 262
    :goto_0
    iget-object v2, p1, Lio/github/ybshayu/ns/data/DataHub$Music;->artist:Ljava/lang/String;

    if-nez v2, :cond_5

    move-object v2, v1

    goto :goto_1

    :cond_5
    iget-object v2, p1, Lio/github/ybshayu/ns/data/DataHub$Music;->artist:Ljava/lang/String;

    .line 263
    :goto_1
    iget-object v3, p0, Lio/github/ybshayu/ns/ui/home/MusicCard;->title:Landroid/widget/TextView;

    invoke-virtual {v3}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v3

    invoke-interface {v3}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_6

    iget-object v3, p0, Lio/github/ybshayu/ns/ui/home/MusicCard;->title:Landroid/widget/TextView;

    invoke-virtual {v3, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 264
    :cond_6
    iget-object v3, p0, Lio/github/ybshayu/ns/ui/home/MusicCard;->artist:Landroid/widget/TextView;

    invoke-virtual {v3}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v3

    invoke-interface {v3}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_7

    iget-object v3, p0, Lio/github/ybshayu/ns/ui/home/MusicCard;->artist:Landroid/widget/TextView;

    invoke-virtual {v3, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 266
    :cond_7
    iget-object v2, p1, Lio/github/ybshayu/ns/data/DataHub$Music;->lyricLine:Ljava/lang/String;

    if-nez v2, :cond_8

    goto :goto_2

    :cond_8
    iget-object v1, p1, Lio/github/ybshayu/ns/data/DataHub$Music;->lyricLine:Ljava/lang/String;

    .line 267
    :goto_2
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v2

    if-lez v2, :cond_9

    move-object v0, v1

    :cond_9
    invoke-direct {p0, v0}, Lio/github/ybshayu/ns/ui/home/MusicCard;->setLyric(Ljava/lang/String;)V

    .line 269
    iget-boolean v0, p1, Lio/github/ybshayu/ns/data/DataHub$Music;->playing:Z

    invoke-direct {p0, v0}, Lio/github/ybshayu/ns/ui/home/MusicCard;->setPlaying(Z)V

    .line 270
    iget-wide v0, p1, Lio/github/ybshayu/ns/data/DataHub$Music;->durationMs:J

    const-wide/16 v2, 0x3e8

    div-long/2addr v0, v2

    long-to-int v1, v0

    .line 271
    invoke-virtual {p1}, Lio/github/ybshayu/ns/data/DataHub$Music;->progressSec()I

    move-result p1

    .line 272
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {p1}, Lio/github/ybshayu/ns/ui/home/MusicCard;->fmt(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " / "

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v1}, Lio/github/ybshayu/ns/ui/home/MusicCard;->fmt(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 273
    iget-object v0, p0, Lio/github/ybshayu/ns/ui/home/MusicCard;->timeLabel:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v0

    invoke-interface {v0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_a

    iget-object v0, p0, Lio/github/ybshayu/ns/ui/home/MusicCard;->timeLabel:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 274
    :cond_a
    return-void
.end method

.method private updateNonBt(Lio/github/ybshayu/ns/data/DataHub$Music;)V
    .locals 9

    .line 283
    iget v0, p1, Lio/github/ybshayu/ns/data/DataHub$Music;->source:I

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 284
    :goto_0
    if-eqz v0, :cond_2

    iget-wide v3, p1, Lio/github/ybshayu/ns/data/DataHub$Music;->freq:D

    const-wide/16 v5, 0x0

    cmpl-double v7, v3, v5

    if-lez v7, :cond_1

    const/4 v3, 0x1

    goto :goto_1

    :cond_1
    const/4 v3, 0x0

    goto :goto_1

    :cond_2
    invoke-virtual {p1}, Lio/github/ybshayu/ns/data/DataHub$Music;->hasData()Z

    move-result v3

    .line 286
    :goto_1
    iget-object v4, p0, Lio/github/ybshayu/ns/ui/home/MusicCard;->lyric:Landroid/widget/TextView;

    invoke-virtual {v4}, Landroid/widget/TextView;->getVisibility()I

    move-result v4

    const/16 v5, 0x8

    if-eq v4, v5, :cond_3

    iget-object v4, p0, Lio/github/ybshayu/ns/ui/home/MusicCard;->lyric:Landroid/widget/TextView;

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setVisibility(I)V

    .line 287
    :cond_3
    iget-object v4, p0, Lio/github/ybshayu/ns/ui/home/MusicCard;->midCol:Landroid/widget/LinearLayout;

    invoke-virtual {v4}, Landroid/widget/LinearLayout;->getVisibility()I

    move-result v4

    if-eqz v4, :cond_4

    iget-object v4, p0, Lio/github/ybshayu/ns/ui/home/MusicCard;->midCol:Landroid/widget/LinearLayout;

    invoke-virtual {v4, v2}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 289
    :cond_4
    const-string v4, ""

    if-nez v3, :cond_7

    .line 290
    iget-object p1, p0, Lio/github/ybshayu/ns/ui/home/MusicCard;->title:Landroid/widget/TextView;

    invoke-virtual {p1}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object p1

    invoke-interface {p1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "\u672a\u8fde\u63a5"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_5

    .line 291
    iget-object p1, p0, Lio/github/ybshayu/ns/ui/home/MusicCard;->title:Landroid/widget/TextView;

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 292
    iget-object p1, p0, Lio/github/ybshayu/ns/ui/home/MusicCard;->title:Landroid/widget/TextView;

    const/high16 v0, 0x3f000000    # 0.5f

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setAlpha(F)V

    .line 294
    :cond_5
    iget-object p1, p0, Lio/github/ybshayu/ns/ui/home/MusicCard;->artist:Landroid/widget/TextView;

    invoke-virtual {p1, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 295
    iget-object p1, p0, Lio/github/ybshayu/ns/ui/home/MusicCard;->bigText:Landroid/widget/TextView;

    invoke-virtual {p1, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 296
    iget-object p1, p0, Lio/github/ybshayu/ns/ui/home/MusicCard;->subText:Landroid/widget/TextView;

    const-string v0, "\u672a\u5728\u64ad\u653e"

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 297
    iget-object p1, p0, Lio/github/ybshayu/ns/ui/home/MusicCard;->subText:Landroid/widget/TextView;

    invoke-virtual {p1, v2}, Landroid/widget/TextView;->setVisibility(I)V

    .line 298
    iget-object p1, p0, Lio/github/ybshayu/ns/ui/home/MusicCard;->timeLabel:Landroid/widget/TextView;

    invoke-virtual {p1}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object p1

    invoke-interface {p1}, Ljava/lang/CharSequence;->length()I

    move-result p1

    if-lez p1, :cond_6

    iget-object p1, p0, Lio/github/ybshayu/ns/ui/home/MusicCard;->timeLabel:Landroid/widget/TextView;

    invoke-virtual {p1, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 299
    :cond_6
    invoke-direct {p0, v2}, Lio/github/ybshayu/ns/ui/home/MusicCard;->setPlaying(Z)V

    .line 300
    invoke-direct {p0, v1}, Lio/github/ybshayu/ns/ui/home/MusicCard;->setDimKeys(Z)V

    .line 301
    return-void

    .line 304
    :cond_7
    invoke-direct {p0, v2}, Lio/github/ybshayu/ns/ui/home/MusicCard;->setDimKeys(Z)V

    .line 305
    iget-object v1, p0, Lio/github/ybshayu/ns/ui/home/MusicCard;->title:Landroid/widget/TextView;

    const/high16 v3, 0x3f800000    # 1.0f

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setAlpha(F)V

    .line 307
    if-eqz v0, :cond_e

    .line 308
    const-string v0, "\u6536\u97f3\u673a"

    .line 309
    iget-object v1, p0, Lio/github/ybshayu/ns/ui/home/MusicCard;->title:Landroid/widget/TextView;

    invoke-virtual {v1}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v1

    invoke-interface {v1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_8

    iget-object v1, p0, Lio/github/ybshayu/ns/ui/home/MusicCard;->title:Landroid/widget/TextView;

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 310
    :cond_8
    iget v0, p1, Lio/github/ybshayu/ns/data/DataHub$Music;->band:I

    invoke-static {v0}, Lio/github/ybshayu/ns/binder/RadioClient;->bandName(I)Ljava/lang/String;

    move-result-object v0

    .line 311
    iget-object v1, p0, Lio/github/ybshayu/ns/ui/home/MusicCard;->artist:Landroid/widget/TextView;

    invoke-virtual {v1}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v1

    invoke-interface {v1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_9

    iget-object v1, p0, Lio/github/ybshayu/ns/ui/home/MusicCard;->artist:Landroid/widget/TextView;

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 313
    :cond_9
    iget-object v0, p0, Lio/github/ybshayu/ns/ui/home/MusicCard;->bigText:Landroid/widget/TextView;

    iget v1, p1, Lio/github/ybshayu/ns/data/DataHub$Music;->band:I

    iget-wide v6, p1, Lio/github/ybshayu/ns/data/DataHub$Music;->freq:D

    invoke-static {v1, v6, v7}, Lio/github/ybshayu/ns/data/DataHub;->freqText(ID)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 314
    iget-boolean v0, p1, Lio/github/ybshayu/ns/data/DataHub$Music;->stereo:Z

    if-eqz v0, :cond_a

    const-string v0, "\u7acb\u4f53\u58f0"

    goto :goto_2

    :cond_a
    move-object v0, v4

    .line 315
    :goto_2
    iget-object v1, p0, Lio/github/ybshayu/ns/ui/home/MusicCard;->subText:Landroid/widget/TextView;

    invoke-virtual {v1}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v1

    invoke-interface {v1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_b

    iget-object v1, p0, Lio/github/ybshayu/ns/ui/home/MusicCard;->subText:Landroid/widget/TextView;

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 316
    :cond_b
    iget-object v1, p0, Lio/github/ybshayu/ns/ui/home/MusicCard;->subText:Landroid/widget/TextView;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_c

    goto :goto_3

    :cond_c
    const/16 v2, 0x8

    :goto_3
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setVisibility(I)V

    .line 317
    iget-object v0, p0, Lio/github/ybshayu/ns/ui/home/MusicCard;->timeLabel:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v0

    invoke-interface {v0}, Ljava/lang/CharSequence;->length()I

    move-result v0

    if-lez v0, :cond_d

    iget-object v0, p0, Lio/github/ybshayu/ns/ui/home/MusicCard;->timeLabel:Landroid/widget/TextView;

    invoke-virtual {v0, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 318
    :cond_d
    goto/16 :goto_6

    .line 319
    :cond_e
    iget-object v0, p1, Lio/github/ybshayu/ns/data/DataHub$Music;->title:Ljava/lang/String;

    if-nez v0, :cond_f

    move-object v0, v4

    goto :goto_4

    :cond_f
    iget-object v0, p1, Lio/github/ybshayu/ns/data/DataHub$Music;->title:Ljava/lang/String;

    .line 320
    :goto_4
    iget-object v1, p0, Lio/github/ybshayu/ns/ui/home/MusicCard;->title:Landroid/widget/TextView;

    invoke-virtual {v1}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v1

    invoke-interface {v1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_10

    iget-object v1, p0, Lio/github/ybshayu/ns/ui/home/MusicCard;->title:Landroid/widget/TextView;

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 321
    :cond_10
    iget-object v0, p1, Lio/github/ybshayu/ns/data/DataHub$Music;->artist:Ljava/lang/String;

    if-nez v0, :cond_11

    move-object v0, v4

    goto :goto_5

    :cond_11
    iget-object v0, p1, Lio/github/ybshayu/ns/data/DataHub$Music;->artist:Ljava/lang/String;

    .line 322
    :goto_5
    iget-object v1, p0, Lio/github/ybshayu/ns/ui/home/MusicCard;->artist:Landroid/widget/TextView;

    invoke-virtual {v1}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v1

    invoke-interface {v1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_12

    iget-object v1, p0, Lio/github/ybshayu/ns/ui/home/MusicCard;->artist:Landroid/widget/TextView;

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 324
    :cond_12
    iget-object v0, p0, Lio/github/ybshayu/ns/ui/home/MusicCard;->bigText:Landroid/widget/TextView;

    invoke-virtual {p1}, Lio/github/ybshayu/ns/data/DataHub$Music;->progressSec()I

    move-result v1

    invoke-static {v1}, Lio/github/ybshayu/ns/ui/home/MusicCard;->fmt(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 325
    iget-object v0, p0, Lio/github/ybshayu/ns/ui/home/MusicCard;->subText:Landroid/widget/TextView;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "/ "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v5, p1, Lio/github/ybshayu/ns/data/DataHub$Music;->durationMs:J

    const-wide/16 v7, 0x3e8

    div-long/2addr v5, v7

    long-to-int v3, v5

    invoke-static {v3}, Lio/github/ybshayu/ns/ui/home/MusicCard;->fmt(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 326
    iget-object v0, p0, Lio/github/ybshayu/ns/ui/home/MusicCard;->subText:Landroid/widget/TextView;

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setVisibility(I)V

    .line 327
    iget-object v0, p0, Lio/github/ybshayu/ns/ui/home/MusicCard;->timeLabel:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v0

    invoke-interface {v0}, Ljava/lang/CharSequence;->length()I

    move-result v0

    if-lez v0, :cond_13

    iget-object v0, p0, Lio/github/ybshayu/ns/ui/home/MusicCard;->timeLabel:Landroid/widget/TextView;

    invoke-virtual {v0, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 329
    :cond_13
    :goto_6
    iget-boolean p1, p1, Lio/github/ybshayu/ns/data/DataHub$Music;->playing:Z

    invoke-direct {p0, p1}, Lio/github/ybshayu/ns/ui/home/MusicCard;->setPlaying(Z)V

    .line 330
    return-void
.end method


# virtual methods
.method public setCompact(Z)V
    .locals 6

    .line 201
    iput-boolean p1, p0, Lio/github/ybshayu/ns/ui/home/MusicCard;->compact:Z

    .line 202
    if-eqz p1, :cond_0

    const/16 v0, 0x12

    goto :goto_0

    :cond_0
    const/16 v0, 0x16

    .line 203
    :goto_0
    const/16 v1, 0xd

    const/16 v2, 0xe

    if-eqz p1, :cond_1

    const/16 v3, 0xd

    goto :goto_1

    :cond_1
    const/16 v3, 0xe

    :goto_1
    if-eqz p1, :cond_2

    const/16 v4, 0xd

    goto :goto_2

    :cond_2
    const/16 v4, 0xe

    :goto_2
    if-eqz p1, :cond_3

    goto :goto_3

    :cond_3
    const/16 v1, 0xe

    :goto_3
    invoke-virtual {p0, v3, v4, v0, v1}, Lio/github/ybshayu/ns/ui/home/MusicCard;->setPadding(IIII)V

    .line 204
    iget-object v0, p0, Lio/github/ybshayu/ns/ui/home/MusicCard;->title:Landroid/widget/TextView;

    if-eqz p1, :cond_4

    const/high16 v1, 0x41880000    # 17.0f

    goto :goto_4

    :cond_4
    const/high16 v1, 0x41a80000    # 21.0f

    :goto_4
    const/4 v2, 0x0

    invoke-virtual {v0, v2, v1}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 205
    iget-object v0, p0, Lio/github/ybshayu/ns/ui/home/MusicCard;->artist:Landroid/widget/TextView;

    if-eqz p1, :cond_5

    const/high16 v1, 0x41400000    # 12.0f

    goto :goto_5

    :cond_5
    const/high16 v1, 0x41500000    # 13.0f

    :goto_5
    invoke-virtual {v0, v2, v1}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 207
    iget-object v0, p0, Lio/github/ybshayu/ns/ui/home/MusicCard;->keys:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    const/16 v1, 0x38

    if-eqz p1, :cond_6

    const/16 v3, 0x2e

    goto :goto_6

    :cond_6
    const/16 v3, 0x38

    :goto_6
    iput v3, v0, Landroid/view/ViewGroup$LayoutParams;->height:I

    .line 208
    iget-object v0, p0, Lio/github/ybshayu/ns/ui/home/MusicCard;->keys:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->requestLayout()V

    .line 209
    if-eqz p1, :cond_7

    const/16 v0, 0x2c

    goto :goto_7

    :cond_7
    const/16 v0, 0x32

    :goto_7
    if-eqz p1, :cond_8

    const/16 v1, 0x30

    .line 210
    :cond_8
    const/4 p1, 0x0

    :goto_8
    const/4 v3, 0x3

    const/4 v4, 0x1

    if-ge p1, v3, :cond_a

    .line 211
    iget-object v3, p0, Lio/github/ybshayu/ns/ui/home/MusicCard;->keyBox:[Landroid/widget/FrameLayout;

    aget-object v3, v3, p1

    invoke-virtual {v3, v2}, Landroid/widget/FrameLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Lio/github/ybshayu/ns/ui/IconView;

    .line 212
    invoke-virtual {v3}, Lio/github/ybshayu/ns/ui/IconView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v5

    check-cast v5, Landroid/widget/FrameLayout$LayoutParams;

    .line 213
    if-ne p1, v4, :cond_9

    move v4, v1

    goto :goto_9

    :cond_9
    move v4, v0

    .line 214
    :goto_9
    iput v4, v5, Landroid/widget/FrameLayout$LayoutParams;->width:I

    .line 215
    iput v4, v5, Landroid/widget/FrameLayout$LayoutParams;->height:I

    .line 216
    invoke-virtual {v3, v5}, Lio/github/ybshayu/ns/ui/IconView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 210
    add-int/lit8 p1, p1, 0x1

    goto :goto_8

    .line 218
    :cond_a
    iget-boolean p1, p0, Lio/github/ybshayu/ns/ui/home/MusicCard;->placeholder:Z

    if-eqz p1, :cond_b

    invoke-direct {p0, v4}, Lio/github/ybshayu/ns/ui/home/MusicCard;->alignPlaceholder(Z)V

    .line 219
    :cond_b
    invoke-direct {p0}, Lio/github/ybshayu/ns/ui/home/MusicCard;->fitLyric()V

    .line 220
    return-void
.end method

.method public setListener(Lio/github/ybshayu/ns/ui/home/MusicCard$Listener;)V
    .locals 0

    .line 193
    iput-object p1, p0, Lio/github/ybshayu/ns/ui/home/MusicCard;->listener:Lio/github/ybshayu/ns/ui/home/MusicCard$Listener;

    .line 194
    return-void
.end method

.method public update(Lio/github/ybshayu/ns/data/DataHub;)V
    .locals 2

    .line 227
    iget-object p1, p1, Lio/github/ybshayu/ns/data/DataHub;->now:Lio/github/ybshayu/ns/data/DataHub$Music;

    .line 228
    if-nez p1, :cond_0

    return-void

    .line 230
    :cond_0
    iget v0, p1, Lio/github/ybshayu/ns/data/DataHub$Music;->source:I

    const/4 v1, 0x1

    if-eq v0, v1, :cond_2

    iget v0, p1, Lio/github/ybshayu/ns/data/DataHub$Music;->source:I

    const/4 v1, 0x2

    if-ne v0, v1, :cond_1

    goto :goto_0

    .line 234
    :cond_1
    invoke-direct {p0, p1}, Lio/github/ybshayu/ns/ui/home/MusicCard;->updateBt(Lio/github/ybshayu/ns/data/DataHub$Music;)V

    .line 235
    return-void

    .line 231
    :cond_2
    :goto_0
    invoke-direct {p0, p1}, Lio/github/ybshayu/ns/ui/home/MusicCard;->updateNonBt(Lio/github/ybshayu/ns/data/DataHub$Music;)V

    .line 232
    return-void
.end method
