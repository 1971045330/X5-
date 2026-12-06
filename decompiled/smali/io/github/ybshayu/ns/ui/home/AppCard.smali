.class public Lio/github/ybshayu/ns/ui/home/AppCard;
.super Landroid/widget/FrameLayout;
.source "AppCard.java"

# interfaces
.implements Lio/github/ybshayu/ns/data/AppRepo$Listener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lio/github/ybshayu/ns/ui/home/AppCard$Listener;
    }
.end annotation


# static fields
.field private static final DEFAULT_FAV:[Ljava/lang/String;


# instance fields
.field private final hs:Landroid/widget/HorizontalScrollView;

.field private listener:Lio/github/ybshayu/ns/ui/home/AppCard$Listener;

.field private final prefs:Lio/github/ybshayu/ns/data/Prefs;

.field private final repo:Lio/github/ybshayu/ns/data/AppRepo;

.field private final strip:Landroid/widget/LinearLayout;


# direct methods
.method static constructor <clinit>()V
    .locals 3

    .line 39
    const/4 v0, 0x4

    new-array v0, v0, [Ljava/lang/String;

    const/4 v1, 0x0

    const-string v2, "com.autonavi.amapauto"

    aput-object v2, v0, v1

    const/4 v1, 0x1

    const-string v2, "cn.kuwo.kwmusiccar"

    aput-object v2, v0, v1

    const/4 v1, 0x2

    const-string v2, "com.iflytek.cutefly.speechclient"

    aput-object v2, v0, v1

    const/4 v1, 0x3

    const-string v2, "com.hsae.d531mc.airconditioner"

    aput-object v2, v0, v1

    sput-object v0, Lio/github/ybshayu/ns/ui/home/AppCard;->DEFAULT_FAV:[Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Lio/github/ybshayu/ns/data/AppRepo;Lio/github/ybshayu/ns/data/Prefs;)V
    .locals 7

    .line 52
    invoke-direct {p0, p1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 53
    iput-object p2, p0, Lio/github/ybshayu/ns/ui/home/AppCard;->repo:Lio/github/ybshayu/ns/data/AppRepo;

    .line 54
    iput-object p3, p0, Lio/github/ybshayu/ns/ui/home/AppCard;->prefs:Lio/github/ybshayu/ns/data/Prefs;

    .line 55
    invoke-static {p0}, Lio/github/ybshayu/ns/ui/Ui;->cardTagged(Landroid/view/View;)Landroid/graphics/drawable/GradientDrawable;

    move-result-object p3

    invoke-virtual {p0, p3}, Lio/github/ybshayu/ns/ui/home/AppCard;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 56
    const/16 p3, 0x14

    const/16 v0, 0x10

    invoke-virtual {p0, p3, v0, p3, v0}, Lio/github/ybshayu/ns/ui/home/AppCard;->setPadding(IIII)V

    .line 58
    invoke-static {p1}, Lio/github/ybshayu/ns/ui/Ui;->col(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object p3

    .line 59
    new-instance v1, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v2, -0x1

    invoke-direct {v1, v2, v2}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p0, p3, v1}, Lio/github/ybshayu/ns/ui/home/AppCard;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 64
    new-instance v1, Landroid/widget/HorizontalScrollView;

    invoke-direct {v1, p1}, Landroid/widget/HorizontalScrollView;-><init>(Landroid/content/Context;)V

    iput-object v1, p0, Lio/github/ybshayu/ns/ui/home/AppCard;->hs:Landroid/widget/HorizontalScrollView;

    .line 65
    const/4 v3, 0x0

    invoke-virtual {v1, v3}, Landroid/widget/HorizontalScrollView;->setHorizontalScrollBarEnabled(Z)V

    .line 66
    iget-object v1, p0, Lio/github/ybshayu/ns/ui/home/AppCard;->hs:Landroid/widget/HorizontalScrollView;

    const/4 v4, 0x2

    invoke-virtual {v1, v4}, Landroid/widget/HorizontalScrollView;->setOverScrollMode(I)V

    .line 67
    invoke-static {p1}, Lio/github/ybshayu/ns/ui/Ui;->row(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object p1

    iput-object p1, p0, Lio/github/ybshayu/ns/ui/home/AppCard;->strip:Landroid/widget/LinearLayout;

    .line 68
    invoke-virtual {p1, v3, v4, v3, v4}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 69
    iget-object p1, p0, Lio/github/ybshayu/ns/ui/home/AppCard;->hs:Landroid/widget/HorizontalScrollView;

    iget-object v1, p0, Lio/github/ybshayu/ns/ui/home/AppCard;->strip:Landroid/widget/LinearLayout;

    new-instance v3, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v4, -0x2

    invoke-direct {v3, v4, v2}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p1, v1, v3}, Landroid/widget/HorizontalScrollView;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 71
    iget-object p1, p0, Lio/github/ybshayu/ns/ui/home/AppCard;->strip:Landroid/widget/LinearLayout;

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 72
    iget-object p1, p0, Lio/github/ybshayu/ns/ui/home/AppCard;->hs:Landroid/widget/HorizontalScrollView;

    const/4 v0, -0x1

    const/4 v1, 0x0

    const/high16 v2, 0x3f800000    # 1.0f

    const/4 v3, 0x0

    const/16 v4, 0xa

    const/4 v5, 0x0

    const/4 v6, 0x0

    invoke-static/range {v0 .. v6}, Lio/github/ybshayu/ns/ui/Ui;->lpm(IIFIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v0

    invoke-virtual {p3, p1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 74
    invoke-virtual {p2, p0}, Lio/github/ybshayu/ns/data/AppRepo;->addListener(Lio/github/ybshayu/ns/data/AppRepo$Listener;)V

    .line 75
    invoke-direct {p0}, Lio/github/ybshayu/ns/ui/home/AppCard;->build()V

    .line 76
    return-void
.end method

.method static synthetic access$000(Lio/github/ybshayu/ns/ui/home/AppCard;)Lio/github/ybshayu/ns/ui/home/AppCard$Listener;
    .locals 0

    .line 31
    iget-object p0, p0, Lio/github/ybshayu/ns/ui/home/AppCard;->listener:Lio/github/ybshayu/ns/ui/home/AppCard$Listener;

    return-object p0
.end method

.method private build()V
    .locals 12

    .line 121
    iget-object v0, p0, Lio/github/ybshayu/ns/ui/home/AppCard;->strip:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 122
    invoke-virtual {p0}, Lio/github/ybshayu/ns/ui/home/AppCard;->getContext()Landroid/content/Context;

    move-result-object v0

    .line 124
    iget-object v1, p0, Lio/github/ybshayu/ns/ui/home/AppCard;->repo:Lio/github/ybshayu/ns/data/AppRepo;

    invoke-virtual {v1}, Lio/github/ybshayu/ns/data/AppRepo;->apps()Ljava/util/List;

    move-result-object v1

    .line 125
    iget-object v2, p0, Lio/github/ybshayu/ns/ui/home/AppCard;->prefs:Lio/github/ybshayu/ns/data/Prefs;

    if-eqz v2, :cond_0

    invoke-virtual {v2}, Lio/github/ybshayu/ns/data/Prefs;->getFavApps()Ljava/util/ArrayList;

    move-result-object v2

    goto :goto_0

    :cond_0
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 126
    :goto_0
    invoke-virtual {v2}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v3

    .line 127
    const/4 v4, 0x1

    xor-int/2addr v3, v4

    const/4 v5, 0x0

    if-eqz v3, :cond_1

    new-array v3, v5, [Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [Ljava/lang/String;

    goto :goto_1

    :cond_1
    sget-object v2, Lio/github/ybshayu/ns/ui/home/AppCard;->DEFAULT_FAV:[Ljava/lang/String;

    .line 129
    :goto_1
    new-instance v3, Ljava/util/HashSet;

    invoke-direct {v3}, Ljava/util/HashSet;-><init>()V

    .line 131
    array-length v6, v2

    const/4 v7, 0x0

    :goto_2
    if-ge v7, v6, :cond_4

    aget-object v8, v2, v7

    .line 132
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v9

    :goto_3
    invoke-interface {v9}, Ljava/util/Iterator;->hasNext()Z

    move-result v10

    if-eqz v10, :cond_3

    invoke-interface {v9}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Lio/github/ybshayu/ns/data/AppRepo$Entry;

    .line 133
    iget-object v11, v10, Lio/github/ybshayu/ns/data/AppRepo$Entry;->pkg:Ljava/lang/String;

    invoke-virtual {v11, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_2

    invoke-interface {v3, v8}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_2

    .line 134
    iget-object v8, p0, Lio/github/ybshayu/ns/ui/home/AppCard;->strip:Landroid/widget/LinearLayout;

    invoke-direct {p0, v0, v10, v4}, Lio/github/ybshayu/ns/ui/home/AppCard;->item(Landroid/content/Context;Lio/github/ybshayu/ns/data/AppRepo$Entry;Z)Landroid/view/View;

    move-result-object v9

    invoke-virtual {v8, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 135
    goto :goto_4

    .line 137
    :cond_2
    goto :goto_3

    .line 131
    :cond_3
    :goto_4
    add-int/lit8 v7, v7, 0x1

    goto :goto_2

    .line 140
    :cond_4
    nop

    .line 141
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_5
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_6

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lio/github/ybshayu/ns/data/AppRepo$Entry;

    .line 142
    iget-object v4, v2, Lio/github/ybshayu/ns/data/AppRepo$Entry;->pkg:Ljava/lang/String;

    invoke-interface {v3, v4}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_5

    goto :goto_5

    .line 143
    :cond_5
    iget-object v4, p0, Lio/github/ybshayu/ns/ui/home/AppCard;->strip:Landroid/widget/LinearLayout;

    invoke-direct {p0, v0, v2, v5}, Lio/github/ybshayu/ns/ui/home/AppCard;->item(Landroid/content/Context;Lio/github/ybshayu/ns/data/AppRepo$Entry;Z)Landroid/view/View;

    move-result-object v2

    invoke-virtual {v4, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 144
    nop

    .line 145
    goto :goto_5

    .line 147
    :cond_6
    return-void
.end method

.method private item(Landroid/content/Context;Lio/github/ybshayu/ns/data/AppRepo$Entry;Z)Landroid/view/View;
    .locals 12

    .line 150
    invoke-static {p1}, Lio/github/ybshayu/ns/ui/Ui;->col(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v0

    .line 151
    const/16 v1, 0x11

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 152
    const/4 v2, 0x4

    const/16 v3, 0xa

    invoke-virtual {v0, v2, v3, v2, v3}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 153
    const/16 v2, 0x6c

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setMinimumWidth(I)V

    .line 154
    new-instance v2, Lio/github/ybshayu/ns/ui/home/AppCard$1;

    invoke-direct {v2, p0, p2}, Lio/github/ybshayu/ns/ui/home/AppCard$1;-><init>(Lio/github/ybshayu/ns/ui/home/AppCard;Lio/github/ybshayu/ns/data/AppRepo$Entry;)V

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 160
    invoke-static {p1}, Lio/github/ybshayu/ns/ui/Ui;->frame(Landroid/content/Context;)Landroid/widget/FrameLayout;

    move-result-object v2

    .line 161
    iget-object v3, p0, Lio/github/ybshayu/ns/ui/home/AppCard;->repo:Lio/github/ybshayu/ns/data/AppRepo;

    invoke-virtual {v3, p2}, Lio/github/ybshayu/ns/data/AppRepo;->iconOf(Lio/github/ybshayu/ns/data/AppRepo$Entry;)Landroid/graphics/drawable/Drawable;

    move-result-object v3

    .line 162
    const v4, -0xd0a07

    if-eqz v3, :cond_0

    .line 163
    new-instance v1, Landroid/widget/ImageView;

    invoke-direct {v1, p1}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 164
    invoke-virtual {v1, v3}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 165
    sget-object v3, Landroid/widget/ImageView$ScaleType;->FIT_CENTER:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v1, v3}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    .line 166
    const/16 v5, 0x3e

    const/16 v6, 0x3e

    const/16 v7, 0x11

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    invoke-static/range {v5 .. v11}, Lio/github/ybshayu/ns/ui/Ui;->flpm(IIIIIII)Landroid/widget/FrameLayout$LayoutParams;

    move-result-object v3

    invoke-virtual {v2, v1, v3}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 167
    goto :goto_1

    .line 168
    :cond_0
    iget-object v3, p2, Lio/github/ybshayu/ns/data/AppRepo$Entry;->iconPath:Ljava/lang/String;

    if-eqz v3, :cond_1

    iget-object v3, p2, Lio/github/ybshayu/ns/data/AppRepo$Entry;->iconPath:Ljava/lang/String;

    goto :goto_0

    :cond_1
    sget-object v3, Lio/github/ybshayu/ns/ui/IconPaths;->GRID:Ljava/lang/String;

    :goto_0
    const/high16 v5, 0x42380000    # 46.0f

    invoke-static {p1, v3, v5, v4}, Lio/github/ybshayu/ns/ui/Ui;->icon(Landroid/content/Context;Ljava/lang/String;FI)Lio/github/ybshayu/ns/ui/IconView;

    move-result-object v3

    .line 169
    const/16 v5, 0x3e

    invoke-static {v5, v5, v1}, Lio/github/ybshayu/ns/ui/Ui;->flGravity(III)Landroid/widget/FrameLayout$LayoutParams;

    move-result-object v1

    invoke-virtual {v2, v3, v1}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 171
    :goto_1
    const/16 v1, 0x48

    invoke-static {v1, v1}, Lio/github/ybshayu/ns/ui/Ui;->lp(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v1

    invoke-virtual {v0, v2, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 173
    iget-object p2, p2, Lio/github/ybshayu/ns/data/AppRepo$Entry;->label:Ljava/lang/String;

    const/high16 v1, 0x41400000    # 12.0f

    invoke-static {p1, p2, v1, v4, p3}, Lio/github/ybshayu/ns/ui/Ui;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object p1

    .line 174
    if-eqz p3, :cond_2

    const p2, 0x3f666666    # 0.9f

    goto :goto_2

    :cond_2
    const p2, 0x3f266666    # 0.65f

    :goto_2
    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setAlpha(F)V

    .line 175
    const/4 p2, 0x1

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 176
    sget-object p2, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 177
    const/4 v1, -0x2

    const/4 v2, -0x2

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/16 v5, 0x9

    const/4 v6, 0x0

    const/4 v7, 0x0

    invoke-static/range {v1 .. v7}, Lio/github/ybshayu/ns/ui/Ui;->lpm(IIFIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object p2

    invoke-virtual {v0, p1, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 178
    return-object v0
.end method


# virtual methods
.method public canSwipeAppsAt(FI)Z
    .locals 3

    .line 99
    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    .line 100
    iget-object v1, p0, Lio/github/ybshayu/ns/ui/home/AppCard;->hs:Landroid/widget/HorizontalScrollView;

    invoke-virtual {v1, v0}, Landroid/widget/HorizontalScrollView;->getGlobalVisibleRect(Landroid/graphics/Rect;)Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_0

    return v2

    .line 104
    :cond_0
    iget v1, v0, Landroid/graphics/Rect;->left:I

    int-to-float v1, v1

    cmpg-float v1, p1, v1

    if-ltz v1, :cond_4

    iget v0, v0, Landroid/graphics/Rect;->right:I

    int-to-float v0, v0

    cmpl-float p1, p1, v0

    if-lez p1, :cond_1

    goto :goto_0

    .line 105
    :cond_1
    if-gez p2, :cond_2

    iget-object p1, p0, Lio/github/ybshayu/ns/ui/home/AppCard;->hs:Landroid/widget/HorizontalScrollView;

    const/4 p2, 0x1

    invoke-virtual {p1, p2}, Landroid/widget/HorizontalScrollView;->canScrollHorizontally(I)Z

    move-result p1

    return p1

    .line 106
    :cond_2
    if-lez p2, :cond_3

    iget-object p1, p0, Lio/github/ybshayu/ns/ui/home/AppCard;->hs:Landroid/widget/HorizontalScrollView;

    const/4 p2, -0x1

    invoke-virtual {p1, p2}, Landroid/widget/HorizontalScrollView;->canScrollHorizontally(I)Z

    move-result p1

    return p1

    .line 107
    :cond_3
    return v2

    .line 104
    :cond_4
    :goto_0
    return v2
.end method

.method public onAppsChanged()V
    .locals 0

    .line 112
    invoke-direct {p0}, Lio/github/ybshayu/ns/ui/home/AppCard;->build()V

    .line 113
    return-void
.end method

.method public refresh()V
    .locals 0

    .line 117
    invoke-direct {p0}, Lio/github/ybshayu/ns/ui/home/AppCard;->build()V

    .line 118
    return-void
.end method

.method public setListener(Lio/github/ybshayu/ns/ui/home/AppCard$Listener;)V
    .locals 0

    .line 79
    iput-object p1, p0, Lio/github/ybshayu/ns/ui/home/AppCard;->listener:Lio/github/ybshayu/ns/ui/home/AppCard$Listener;

    .line 80
    return-void
.end method
