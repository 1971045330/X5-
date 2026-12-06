.class public Lio/github/ybshayu/ns/ui/page/WallpaperPage;
.super Lio/github/ybshayu/ns/ui/page/Page;
.source "WallpaperPage.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lio/github/ybshayu/ns/ui/page/WallpaperPage$Listener;,
        Lio/github/ybshayu/ns/ui/page/WallpaperPage$ScanItem;
    }
.end annotation


# static fields
.field private static final SCAN_MAX_BYTES:J = 0x1e00000L

.field private static final SCAN_MAX_RESULTS:I = 0xf0

.field private static final SCAN_MAX_VISITED:I = 0x1770

.field private static final SCAN_MIN_H:I = 0x2d0

.field private static final SCAN_MIN_W:I = 0x500

.field private static final THUMB_CACHE:Landroid/util/LruCache;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/LruCache<",
            "Ljava/lang/String;",
            "Landroid/graphics/Bitmap;",
            ">;"
        }
    .end annotation
.end field

.field private static final THUMB_POOL:Ljava/util/concurrent/ExecutorService;


# instance fields
.field private final daySlotName:Landroid/widget/TextView;

.field private final dayThumbs:Landroid/widget/LinearLayout;

.field private deleteOverlay:Landroid/view/View;

.field private lastSlotResetAt:J

.field private listener:Lio/github/ybshayu/ns/ui/page/WallpaperPage$Listener;

.field private final main:Landroid/os/Handler;

.field private mediaWatcher:Landroid/content/BroadcastReceiver;

.field private final mineGrid:Landroid/widget/LinearLayout;

.field private final modeRow:Landroid/widget/LinearLayout;

.field private final nightSlotName:Landroid/widget/TextView;

.field private final nightThumbs:Landroid/widget/LinearLayout;

.field private final picked:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private pickedCount:Landroid/widget/TextView;

.field private picker:Landroid/widget/FrameLayout;

.field private pickerDir:Ljava/io/File;

.field private pickerList:Landroid/widget/LinearLayout;

.field private pickerPath:Landroid/widget/TextView;

.field private prefs:Lio/github/ybshayu/ns/data/Prefs;

.field private volatile scanToken:I


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 59
    new-instance v0, Landroid/util/LruCache;

    const/16 v1, 0x18

    invoke-direct {v0, v1}, Landroid/util/LruCache;-><init>(I)V

    sput-object v0, Lio/github/ybshayu/ns/ui/page/WallpaperPage;->THUMB_CACHE:Landroid/util/LruCache;

    .line 60
    const/4 v0, 0x2

    invoke-static {v0}, Ljava/util/concurrent/Executors;->newFixedThreadPool(I)Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    sput-object v0, Lio/github/ybshayu/ns/ui/page/WallpaperPage;->THUMB_POOL:Ljava/util/concurrent/ExecutorService;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 25

    .line 103
    move-object/from16 v1, p0

    move-object/from16 v0, p1

    const-string v2, "\u58c1\u7eb8"

    const-string v3, "\u70b9=\u8bbe\u663c\u95f4 \u00b7 \u957f\u6309=\u8bbe\u591c\u95f4"

    invoke-direct {v1, v0, v2, v3}, Lio/github/ybshayu/ns/ui/page/Page;-><init>(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    .line 73
    new-instance v2, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v3

    invoke-direct {v2, v3}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v2, v1, Lio/github/ybshayu/ns/ui/page/WallpaperPage;->main:Landroid/os/Handler;

    .line 83
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    iput-object v2, v1, Lio/github/ybshayu/ns/ui/page/WallpaperPage;->picked:Ljava/util/List;

    .line 105
    invoke-static/range {p1 .. p1}, Lio/github/ybshayu/ns/ui/Ui;->row(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v2

    .line 106
    iget-object v3, v1, Lio/github/ybshayu/ns/ui/page/WallpaperPage;->body:Landroid/widget/LinearLayout;

    const/4 v4, -0x1

    const/4 v5, 0x0

    const/high16 v6, 0x3f800000    # 1.0f

    invoke-static {v4, v5, v6}, Lio/github/ybshayu/ns/ui/Ui;->lp(IIF)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v7

    invoke-virtual {v3, v2, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 108
    new-instance v3, Landroid/widget/ScrollView;

    invoke-direct {v3, v0}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    .line 109
    invoke-virtual {v3, v5}, Landroid/widget/ScrollView;->setVerticalScrollBarEnabled(Z)V

    .line 110
    const/4 v7, 0x2

    invoke-virtual {v3, v7}, Landroid/widget/ScrollView;->setOverScrollMode(I)V

    .line 111
    invoke-static/range {p1 .. p1}, Lio/github/ybshayu/ns/ui/Ui;->col(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v7

    .line 112
    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v9, -0x2

    invoke-direct {v8, v4, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v3, v7, v8}, Landroid/widget/ScrollView;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 116
    invoke-virtual/range {p0 .. p1}, Lio/github/ybshayu/ns/ui/page/WallpaperPage;->panel(Landroid/content/Context;)Landroid/widget/FrameLayout;

    move-result-object v8

    .line 117
    invoke-static/range {p1 .. p1}, Lio/github/ybshayu/ns/ui/Ui;->col(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v10

    .line 118
    new-instance v11, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v11, v4, v9}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v8, v10, v11}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 120
    const-string v11, "\u58c1\u7eb8\u6a21\u5f0f"

    invoke-virtual {v1, v0, v11}, Lio/github/ybshayu/ns/ui/page/WallpaperPage;->panelTitle(Landroid/content/Context;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v11

    invoke-virtual {v10, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 121
    invoke-static/range {p1 .. p1}, Lio/github/ybshayu/ns/ui/Ui;->row(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v11

    iput-object v11, v1, Lio/github/ybshayu/ns/ui/page/WallpaperPage;->modeRow:Landroid/widget/LinearLayout;

    .line 122
    const/4 v12, -0x1

    const/4 v13, -0x2

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v16, 0xa

    const/16 v17, 0x0

    const/16 v18, 0x0

    invoke-static/range {v12 .. v18}, Lio/github/ybshayu/ns/ui/Ui;->lpm(IIFIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v12

    invoke-virtual {v10, v11, v12}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 123
    invoke-static {v4, v9}, Lio/github/ybshayu/ns/ui/Ui;->lp(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v10

    invoke-virtual {v7, v8, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 126
    invoke-virtual/range {p0 .. p1}, Lio/github/ybshayu/ns/ui/page/WallpaperPage;->panel(Landroid/content/Context;)Landroid/widget/FrameLayout;

    move-result-object v8

    .line 127
    invoke-static/range {p1 .. p1}, Lio/github/ybshayu/ns/ui/Ui;->col(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v10

    .line 128
    new-instance v11, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v11, v4, v9}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v8, v10, v11}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 130
    invoke-static/range {p1 .. p1}, Lio/github/ybshayu/ns/ui/Ui;->row(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v11

    .line 131
    const/16 v12, 0x10

    invoke-virtual {v11, v12}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 132
    const-string v13, "\u663c\u95f4\u58c1\u7eb8"

    invoke-virtual {v1, v0, v13}, Lio/github/ybshayu/ns/ui/page/WallpaperPage;->panelTitle(Landroid/content/Context;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v13

    invoke-virtual {v11, v13}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 133
    invoke-static/range {p1 .. p1}, Lio/github/ybshayu/ns/ui/Ui;->spacer(Landroid/content/Context;)Landroid/view/View;

    move-result-object v13

    invoke-virtual {v11, v13}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 134
    const-string v13, ""

    const/high16 v14, 0x41300000    # 11.0f

    const v15, -0xd0a07

    invoke-static {v0, v13, v14, v15, v5}, Lio/github/ybshayu/ns/ui/Ui;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v6

    iput-object v6, v1, Lio/github/ybshayu/ns/ui/page/WallpaperPage;->daySlotName:Landroid/widget/TextView;

    .line 135
    const/high16 v14, 0x3f000000    # 0.5f

    invoke-virtual {v6, v14}, Landroid/widget/TextView;->setAlpha(F)V

    .line 136
    iget-object v6, v1, Lio/github/ybshayu/ns/ui/page/WallpaperPage;->daySlotName:Landroid/widget/TextView;

    const/16 v18, -0x2

    const/16 v19, -0x2

    const/16 v20, 0x0

    const/16 v21, 0x0

    const/16 v22, 0x0

    const/16 v23, 0xa

    const/16 v24, 0x0

    invoke-static/range {v18 .. v24}, Lio/github/ybshayu/ns/ui/Ui;->lpm(IIFIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v14

    invoke-virtual {v11, v6, v14}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 137
    invoke-direct {v1, v0, v5}, Lio/github/ybshayu/ns/ui/page/WallpaperPage;->resetBtn(Landroid/content/Context;Z)Landroid/view/View;

    move-result-object v6

    invoke-virtual {v11, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 138
    invoke-static {v4, v9}, Lio/github/ybshayu/ns/ui/Ui;->lp(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v6

    invoke-virtual {v10, v11, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 139
    invoke-static/range {p1 .. p1}, Lio/github/ybshayu/ns/ui/Ui;->row(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v6

    iput-object v6, v1, Lio/github/ybshayu/ns/ui/page/WallpaperPage;->dayThumbs:Landroid/widget/LinearLayout;

    .line 140
    const/16 v18, -0x1

    const/16 v22, 0xa

    const/16 v23, 0x0

    invoke-static/range {v18 .. v24}, Lio/github/ybshayu/ns/ui/Ui;->lpm(IIFIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v11

    invoke-virtual {v10, v6, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 141
    const/16 v22, 0xe

    invoke-static/range {v18 .. v24}, Lio/github/ybshayu/ns/ui/Ui;->lpm(IIFIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v6

    invoke-virtual {v7, v8, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 144
    invoke-virtual/range {p0 .. p1}, Lio/github/ybshayu/ns/ui/page/WallpaperPage;->panel(Landroid/content/Context;)Landroid/widget/FrameLayout;

    move-result-object v6

    .line 145
    invoke-static/range {p1 .. p1}, Lio/github/ybshayu/ns/ui/Ui;->col(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v8

    .line 146
    new-instance v10, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v10, v4, v9}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v6, v8, v10}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 148
    invoke-static/range {p1 .. p1}, Lio/github/ybshayu/ns/ui/Ui;->row(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v10

    .line 149
    invoke-virtual {v10, v12}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 150
    const-string v11, "\u591c\u95f4\u58c1\u7eb8"

    invoke-virtual {v1, v0, v11}, Lio/github/ybshayu/ns/ui/page/WallpaperPage;->panelTitle(Landroid/content/Context;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v11

    invoke-virtual {v10, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 151
    invoke-static/range {p1 .. p1}, Lio/github/ybshayu/ns/ui/Ui;->spacer(Landroid/content/Context;)Landroid/view/View;

    move-result-object v11

    invoke-virtual {v10, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 152
    const/high16 v11, 0x41300000    # 11.0f

    invoke-static {v0, v13, v11, v15, v5}, Lio/github/ybshayu/ns/ui/Ui;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v13

    iput-object v13, v1, Lio/github/ybshayu/ns/ui/page/WallpaperPage;->nightSlotName:Landroid/widget/TextView;

    .line 153
    const/high16 v11, 0x3f000000    # 0.5f

    invoke-virtual {v13, v11}, Landroid/widget/TextView;->setAlpha(F)V

    .line 154
    iget-object v11, v1, Lio/github/ybshayu/ns/ui/page/WallpaperPage;->nightSlotName:Landroid/widget/TextView;

    const/16 v18, -0x2

    const/16 v22, 0x0

    const/16 v23, 0xa

    invoke-static/range {v18 .. v24}, Lio/github/ybshayu/ns/ui/Ui;->lpm(IIFIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v13

    invoke-virtual {v10, v11, v13}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 155
    const/4 v11, 0x1

    invoke-direct {v1, v0, v11}, Lio/github/ybshayu/ns/ui/page/WallpaperPage;->resetBtn(Landroid/content/Context;Z)Landroid/view/View;

    move-result-object v13

    invoke-virtual {v10, v13}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 156
    invoke-static {v4, v9}, Lio/github/ybshayu/ns/ui/Ui;->lp(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v13

    invoke-virtual {v8, v10, v13}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 157
    invoke-static/range {p1 .. p1}, Lio/github/ybshayu/ns/ui/Ui;->row(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v10

    iput-object v10, v1, Lio/github/ybshayu/ns/ui/page/WallpaperPage;->nightThumbs:Landroid/widget/LinearLayout;

    .line 158
    const/16 v18, -0x1

    const/16 v22, 0xa

    const/16 v23, 0x0

    invoke-static/range {v18 .. v24}, Lio/github/ybshayu/ns/ui/Ui;->lpm(IIFIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v13

    invoke-virtual {v8, v10, v13}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 159
    const/16 v22, 0xe

    invoke-static/range {v18 .. v24}, Lio/github/ybshayu/ns/ui/Ui;->lpm(IIFIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v8

    invoke-virtual {v7, v6, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 162
    invoke-virtual/range {p0 .. p1}, Lio/github/ybshayu/ns/ui/page/WallpaperPage;->panel(Landroid/content/Context;)Landroid/widget/FrameLayout;

    move-result-object v6

    .line 163
    invoke-static/range {p1 .. p1}, Lio/github/ybshayu/ns/ui/Ui;->col(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v8

    .line 164
    new-instance v10, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v10, v4, v9}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v6, v8, v10}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 167
    invoke-static/range {p1 .. p1}, Lio/github/ybshayu/ns/ui/Ui;->row(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v10

    .line 168
    invoke-virtual {v10, v12}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 169
    const-string v12, "\u6211\u7684\u56fe\u7247"

    invoke-virtual {v1, v0, v12}, Lio/github/ybshayu/ns/ui/page/WallpaperPage;->panelTitle(Landroid/content/Context;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v12

    invoke-virtual {v10, v12}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 170
    invoke-static/range {p1 .. p1}, Lio/github/ybshayu/ns/ui/Ui;->spacer(Landroid/content/Context;)Landroid/view/View;

    move-result-object v12

    invoke-virtual {v10, v12}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 171
    const-string v12, "\uff0b \u6dfb\u52a0\u58c1\u7eb8"

    const/high16 v13, 0x41500000    # 13.0f

    invoke-static {v0, v12, v13, v15, v11}, Lio/github/ybshayu/ns/ui/Ui;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v11

    .line 172
    const v12, 0x1affffff

    const v13, 0x33ffffff

    const/high16 v14, 0x41300000    # 11.0f

    invoke-static {v14, v12, v13}, Lio/github/ybshayu/ns/ui/Ui;->glass(FII)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v12

    invoke-virtual {v11, v12}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 173
    const/16 v12, 0xf

    const/16 v13, 0x8

    invoke-virtual {v11, v12, v13, v12, v13}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 174
    new-instance v12, Lio/github/ybshayu/ns/ui/page/WallpaperPage$1;

    invoke-direct {v12, v1}, Lio/github/ybshayu/ns/ui/page/WallpaperPage$1;-><init>(Lio/github/ybshayu/ns/ui/page/WallpaperPage;)V

    invoke-virtual {v11, v12}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 179
    invoke-virtual {v10, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 180
    invoke-static {v4, v9}, Lio/github/ybshayu/ns/ui/Ui;->lp(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v9

    invoke-virtual {v8, v10, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 182
    invoke-static/range {p1 .. p1}, Lio/github/ybshayu/ns/ui/Ui;->col(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v9

    iput-object v9, v1, Lio/github/ybshayu/ns/ui/page/WallpaperPage;->mineGrid:Landroid/widget/LinearLayout;

    .line 183
    const/16 v22, 0xa

    invoke-static/range {v18 .. v24}, Lio/github/ybshayu/ns/ui/Ui;->lpm(IIFIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v10

    invoke-virtual {v8, v9, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 185
    const-string v9, "\u70b9\u7f29\u7565\u56fe\u8bbe\u4e3a\u663c\u95f4\uff0c\u957f\u6309\u8bbe\u4e3a\u591c\u95f4\uff0c\u53f3\u4e0a\u89d2 \u00d7 \u5220\u9664\u3002\u5bfc\u5165\u540e\u5b58\u8f66\u673a\u5185\u90e8\u5b58\u50a8\uff0c\u62d4 U \u76d8\u4e0d\u5f71\u54cd\u3002"

    const/high16 v10, 0x41300000    # 11.0f

    invoke-static {v0, v9, v10, v15, v5}, Lio/github/ybshayu/ns/ui/Ui;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v9

    .line 187
    const v10, 0x3ee66666    # 0.45f

    invoke-virtual {v9, v10}, Landroid/widget/TextView;->setAlpha(F)V

    .line 188
    const/4 v10, 0x0

    const/high16 v11, 0x3fc00000    # 1.5f

    invoke-virtual {v9, v10, v11}, Landroid/widget/TextView;->setLineSpacing(FF)V

    .line 189
    const/16 v17, -0x1

    const/16 v18, -0x2

    const/16 v19, 0x0

    const/16 v20, 0x0

    const/16 v21, 0x8

    const/16 v22, 0x0

    invoke-static/range {v17 .. v23}, Lio/github/ybshayu/ns/ui/Ui;->lpm(IIFIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v10

    invoke-virtual {v8, v9, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 190
    const/16 v21, 0xe

    invoke-static/range {v17 .. v23}, Lio/github/ybshayu/ns/ui/Ui;->lpm(IIFIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v8

    invoke-virtual {v7, v6, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 192
    const/high16 v6, 0x3f800000    # 1.0f

    invoke-static {v5, v4, v6}, Lio/github/ybshayu/ns/ui/Ui;->lp(IIF)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v4

    invoke-virtual {v2, v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 198
    new-instance v2, Lio/github/ybshayu/ns/ui/page/WallpaperPage$2;

    invoke-direct {v2, v1}, Lio/github/ybshayu/ns/ui/page/WallpaperPage$2;-><init>(Lio/github/ybshayu/ns/ui/page/WallpaperPage;)V

    iput-object v2, v1, Lio/github/ybshayu/ns/ui/page/WallpaperPage;->mediaWatcher:Landroid/content/BroadcastReceiver;

    .line 212
    new-instance v2, Landroid/content/IntentFilter;

    invoke-direct {v2}, Landroid/content/IntentFilter;-><init>()V

    .line 213
    const-string v3, "android.intent.action.MEDIA_MOUNTED"

    invoke-virtual {v2, v3}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 214
    const-string v3, "file"

    invoke-virtual {v2, v3}, Landroid/content/IntentFilter;->addDataScheme(Ljava/lang/String;)V

    .line 216
    :try_start_0
    iget-object v3, v1, Lio/github/ybshayu/ns/ui/page/WallpaperPage;->mediaWatcher:Landroid/content/BroadcastReceiver;

    invoke-virtual {v0, v3, v2}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 218
    goto :goto_0

    .line 217
    :catchall_0
    move-exception v0

    .line 219
    :goto_0
    return-void
.end method

.method static synthetic access$000(Lio/github/ybshayu/ns/ui/page/WallpaperPage;)V
    .locals 0

    .line 50
    invoke-direct {p0}, Lio/github/ybshayu/ns/ui/page/WallpaperPage;->showPicker()V

    return-void
.end method

.method static synthetic access$100()Landroid/util/LruCache;
    .locals 1

    .line 50
    sget-object v0, Lio/github/ybshayu/ns/ui/page/WallpaperPage;->THUMB_CACHE:Landroid/util/LruCache;

    return-object v0
.end method

.method static synthetic access$1000(Lio/github/ybshayu/ns/ui/page/WallpaperPage;Ljava/lang/String;)V
    .locals 0

    .line 50
    invoke-direct {p0, p1}, Lio/github/ybshayu/ns/ui/page/WallpaperPage;->deleteImage(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$1100(Lio/github/ybshayu/ns/ui/page/WallpaperPage;)Ljava/io/File;
    .locals 0

    .line 50
    iget-object p0, p0, Lio/github/ybshayu/ns/ui/page/WallpaperPage;->pickerDir:Ljava/io/File;

    return-object p0
.end method

.method static synthetic access$1200(Lio/github/ybshayu/ns/ui/page/WallpaperPage;Ljava/io/File;)V
    .locals 0

    .line 50
    invoke-direct {p0, p1}, Lio/github/ybshayu/ns/ui/page/WallpaperPage;->openDir(Ljava/io/File;)V

    return-void
.end method

.method static synthetic access$1300(Lio/github/ybshayu/ns/ui/page/WallpaperPage;)Landroid/widget/FrameLayout;
    .locals 0

    .line 50
    iget-object p0, p0, Lio/github/ybshayu/ns/ui/page/WallpaperPage;->picker:Landroid/widget/FrameLayout;

    return-object p0
.end method

.method static synthetic access$1400(Lio/github/ybshayu/ns/ui/page/WallpaperPage;)V
    .locals 0

    .line 50
    invoke-direct {p0}, Lio/github/ybshayu/ns/ui/page/WallpaperPage;->startAutoScan()V

    return-void
.end method

.method static synthetic access$1500(Lio/github/ybshayu/ns/ui/page/WallpaperPage;)V
    .locals 0

    .line 50
    invoke-direct {p0}, Lio/github/ybshayu/ns/ui/page/WallpaperPage;->confirmPick()V

    return-void
.end method

.method static synthetic access$1600(Lio/github/ybshayu/ns/ui/page/WallpaperPage;)Ljava/util/List;
    .locals 0

    .line 50
    iget-object p0, p0, Lio/github/ybshayu/ns/ui/page/WallpaperPage;->picked:Ljava/util/List;

    return-object p0
.end method

.method static synthetic access$1700(Lio/github/ybshayu/ns/ui/page/WallpaperPage;)Landroid/widget/TextView;
    .locals 0

    .line 50
    iget-object p0, p0, Lio/github/ybshayu/ns/ui/page/WallpaperPage;->pickedCount:Landroid/widget/TextView;

    return-object p0
.end method

.method static synthetic access$1800(Lio/github/ybshayu/ns/ui/page/WallpaperPage;)Ljava/util/List;
    .locals 0

    .line 50
    invoke-direct {p0}, Lio/github/ybshayu/ns/ui/page/WallpaperPage;->scanWallpapers()Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$1900(Lio/github/ybshayu/ns/ui/page/WallpaperPage;)I
    .locals 0

    .line 50
    iget p0, p0, Lio/github/ybshayu/ns/ui/page/WallpaperPage;->scanToken:I

    return p0
.end method

.method static synthetic access$200(Lio/github/ybshayu/ns/ui/page/WallpaperPage;)Landroid/os/Handler;
    .locals 0

    .line 50
    iget-object p0, p0, Lio/github/ybshayu/ns/ui/page/WallpaperPage;->main:Landroid/os/Handler;

    return-object p0
.end method

.method static synthetic access$2000(Lio/github/ybshayu/ns/ui/page/WallpaperPage;Ljava/util/List;)V
    .locals 0

    .line 50
    invoke-direct {p0, p1}, Lio/github/ybshayu/ns/ui/page/WallpaperPage;->showScanResults(Ljava/util/List;)V

    return-void
.end method

.method static synthetic access$300(Lio/github/ybshayu/ns/ui/page/WallpaperPage;Landroid/content/Context;)Z
    .locals 0

    .line 50
    invoke-direct {p0, p1}, Lio/github/ybshayu/ns/ui/page/WallpaperPage;->migrateLegacy(Landroid/content/Context;)Z

    move-result p0

    return p0
.end method

.method static synthetic access$400(Lio/github/ybshayu/ns/ui/page/WallpaperPage;)Lio/github/ybshayu/ns/ui/page/WallpaperPage$Listener;
    .locals 0

    .line 50
    iget-object p0, p0, Lio/github/ybshayu/ns/ui/page/WallpaperPage;->listener:Lio/github/ybshayu/ns/ui/page/WallpaperPage$Listener;

    return-object p0
.end method

.method static synthetic access$500(Lio/github/ybshayu/ns/ui/page/WallpaperPage;)Lio/github/ybshayu/ns/data/Prefs;
    .locals 0

    .line 50
    iget-object p0, p0, Lio/github/ybshayu/ns/ui/page/WallpaperPage;->prefs:Lio/github/ybshayu/ns/data/Prefs;

    return-object p0
.end method

.method static synthetic access$600(Lio/github/ybshayu/ns/ui/page/WallpaperPage;)J
    .locals 2

    .line 50
    iget-wide v0, p0, Lio/github/ybshayu/ns/ui/page/WallpaperPage;->lastSlotResetAt:J

    return-wide v0
.end method

.method static synthetic access$602(Lio/github/ybshayu/ns/ui/page/WallpaperPage;J)J
    .locals 0

    .line 50
    iput-wide p1, p0, Lio/github/ybshayu/ns/ui/page/WallpaperPage;->lastSlotResetAt:J

    return-wide p1
.end method

.method static synthetic access$700(Lio/github/ybshayu/ns/ui/page/WallpaperPage;Ljava/lang/String;Z)V
    .locals 0

    .line 50
    invoke-direct {p0, p1, p2}, Lio/github/ybshayu/ns/ui/page/WallpaperPage;->applyImage(Ljava/lang/String;Z)V

    return-void
.end method

.method static synthetic access$800(Lio/github/ybshayu/ns/ui/page/WallpaperPage;Ljava/lang/String;)V
    .locals 0

    .line 50
    invoke-direct {p0, p1}, Lio/github/ybshayu/ns/ui/page/WallpaperPage;->confirmDelete(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$900(Lio/github/ybshayu/ns/ui/page/WallpaperPage;)V
    .locals 0

    .line 50
    invoke-direct {p0}, Lio/github/ybshayu/ns/ui/page/WallpaperPage;->dismissDeleteOverlay()V

    return-void
.end method

.method private applyImage(Ljava/lang/String;Z)V
    .locals 1

    .line 610
    invoke-direct {p0, p1}, Lio/github/ybshayu/ns/ui/page/WallpaperPage;->toLocal(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 611
    if-nez p1, :cond_1

    .line 612
    iget-object p1, p0, Lio/github/ybshayu/ns/ui/page/WallpaperPage;->listener:Lio/github/ybshayu/ns/ui/page/WallpaperPage$Listener;

    if-eqz p1, :cond_0

    const-string p2, "\u8bbe\u7f6e\u5931\u8d25\uff1a\u56fe\u7247\u65e0\u6cd5\u8bfb\u53d6"

    invoke-interface {p1, p2}, Lio/github/ybshayu/ns/ui/page/WallpaperPage$Listener;->toast(Ljava/lang/String;)V

    .line 613
    :cond_0
    return-void

    .line 615
    :cond_1
    iget-object v0, p0, Lio/github/ybshayu/ns/ui/page/WallpaperPage;->prefs:Lio/github/ybshayu/ns/data/Prefs;

    invoke-virtual {v0, p2, p1}, Lio/github/ybshayu/ns/data/Prefs;->setWallpaperImage(ZLjava/lang/String;)V

    .line 616
    invoke-virtual {p0}, Lio/github/ybshayu/ns/ui/page/WallpaperPage;->rebuild()V

    .line 617
    iget-object p1, p0, Lio/github/ybshayu/ns/ui/page/WallpaperPage;->listener:Lio/github/ybshayu/ns/ui/page/WallpaperPage$Listener;

    if-eqz p1, :cond_3

    .line 618
    invoke-interface {p1}, Lio/github/ybshayu/ns/ui/page/WallpaperPage$Listener;->onWallpaperChanged()V

    .line 619
    iget-object p1, p0, Lio/github/ybshayu/ns/ui/page/WallpaperPage;->listener:Lio/github/ybshayu/ns/ui/page/WallpaperPage$Listener;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    if-eqz p2, :cond_2

    const-string p2, "\u591c\u95f4"

    goto :goto_0

    :cond_2
    const-string p2, "\u663c\u95f4"

    :goto_0
    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, "\u58c1\u7eb8\u5df2\u8bbe\u7f6e"

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-interface {p1, p2}, Lio/github/ybshayu/ns/ui/page/WallpaperPage$Listener;->toast(Ljava/lang/String;)V

    .line 621
    :cond_3
    return-void
.end method

.method private static confirmBtn(Landroid/content/Context;Ljava/lang/String;IILandroid/view/View$OnClickListener;)Landroid/widget/LinearLayout;
    .locals 3

    .line 556
    invoke-static {p0}, Lio/github/ybshayu/ns/ui/Ui;->row(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v0

    .line 557
    const/16 v1, 0x11

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 558
    new-instance v1, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v1}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 560
    const/high16 v2, 0x41a00000    # 20.0f

    invoke-virtual {v1, v2}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 561
    invoke-virtual {v1, p2}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 562
    const/4 p2, 0x2

    const v2, 0x33ffffff

    invoke-virtual {v1, p2, v2}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 563
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 564
    const/16 p2, 0x1a

    const/16 v1, 0xc

    invoke-virtual {v0, p2, v1, p2, v1}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 565
    const/high16 p2, 0x41800000    # 16.0f

    const/4 v1, 0x1

    invoke-static {p0, p1, p2, p3, v1}, Lio/github/ybshayu/ns/ui/Ui;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object p0

    invoke-virtual {v0, p0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 566
    invoke-virtual {v0, p4}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 567
    return-object v0
.end method

.method private confirmDelete(Ljava/lang/String;)V
    .locals 18

    .line 493
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-direct/range {p0 .. p0}, Lio/github/ybshayu/ns/ui/page/WallpaperPage;->dismissDeleteOverlay()V

    .line 494
    invoke-virtual/range {p0 .. p0}, Lio/github/ybshayu/ns/ui/page/WallpaperPage;->getContext()Landroid/content/Context;

    move-result-object v2

    .line 496
    invoke-static {v2}, Lio/github/ybshayu/ns/ui/Ui;->frame(Landroid/content/Context;)Landroid/widget/FrameLayout;

    move-result-object v3

    .line 497
    const/high16 v4, -0x67000000

    invoke-virtual {v3, v4}, Landroid/widget/FrameLayout;->setBackgroundColor(I)V

    .line 498
    const/4 v4, 0x1

    invoke-virtual {v3, v4}, Landroid/widget/FrameLayout;->setClickable(Z)V

    .line 500
    invoke-static {v2}, Lio/github/ybshayu/ns/ui/Ui;->col(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v5

    .line 501
    const/high16 v6, 0x41a00000    # 20.0f

    const v7, -0xdf2efe8

    const v8, 0x28ffffff

    invoke-static {v6, v7, v8}, Lio/github/ybshayu/ns/ui/Ui;->glass(FII)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v6

    invoke-virtual {v5, v6}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 502
    const/16 v6, 0x1e

    const/16 v7, 0x18

    invoke-virtual {v5, v6, v7, v6, v7}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 503
    const/16 v6, 0x11

    invoke-virtual {v5, v6}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 505
    const-string v7, "\u5220\u9664\u8fd9\u5f20\u58c1\u7eb8\uff1f"

    const/high16 v8, 0x41880000    # 17.0f

    const v9, -0xd0a07

    invoke-static {v2, v7, v8, v9, v4}, Lio/github/ybshayu/ns/ui/Ui;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v7

    invoke-virtual {v5, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 507
    new-instance v7, Ljava/io/File;

    invoke-direct {v7, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v7

    const/high16 v8, 0x41400000    # 12.0f

    const/4 v10, 0x0

    invoke-static {v2, v7, v8, v9, v10}, Lio/github/ybshayu/ns/ui/Ui;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v7

    .line 508
    const v8, 0x3f0ccccd    # 0.55f

    invoke-virtual {v7, v8}, Landroid/widget/TextView;->setAlpha(F)V

    .line 509
    invoke-virtual {v7, v4}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 510
    sget-object v8, Landroid/text/TextUtils$TruncateAt;->MIDDLE:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v7, v8}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 511
    invoke-virtual {v7, v6}, Landroid/widget/TextView;->setGravity(I)V

    .line 512
    const/16 v8, 0x168

    invoke-virtual {v7, v8}, Landroid/widget/TextView;->setMaxWidth(I)V

    .line 513
    const/4 v11, -0x2

    const/4 v12, -0x2

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x6

    const/16 v16, 0x0

    const/16 v17, 0x0

    invoke-static/range {v11 .. v17}, Lio/github/ybshayu/ns/ui/Ui;->lpm(IIFIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v8

    invoke-virtual {v5, v7, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 515
    iget-object v7, v0, Lio/github/ybshayu/ns/ui/page/WallpaperPage;->prefs:Lio/github/ybshayu/ns/data/Prefs;

    invoke-virtual {v7, v10}, Lio/github/ybshayu/ns/data/Prefs;->getWallpaperImage(Z)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v1, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_1

    iget-object v7, v0, Lio/github/ybshayu/ns/ui/page/WallpaperPage;->prefs:Lio/github/ybshayu/ns/data/Prefs;

    .line 516
    invoke-virtual {v7, v4}, Lio/github/ybshayu/ns/data/Prefs;->getWallpaperImage(Z)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v1, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_0

    goto :goto_0

    :cond_0
    const/4 v4, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    nop

    .line 517
    :goto_1
    invoke-static {v2, v1}, Lio/github/ybshayu/ns/data/WallpaperStore;->isManaged(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v7

    .line 518
    if-eqz v4, :cond_2

    .line 519
    const-string v4, "\u6b63\u5728\u7528\u4f5c\u663c\u95f4/\u591c\u95f4\u58c1\u7eb8\uff0c\u5220\u9664\u540e\u8be5\u69fd\u4f4d\u6062\u590d\u9884\u8bbe\u3002"

    goto :goto_2

    .line 520
    :cond_2
    if-eqz v7, :cond_3

    const-string v4, "\u6587\u4ef6\u4f1a\u4ece\u8f66\u673a\u5b58\u50a8\u91cc\u5220\u6389\u3002"

    goto :goto_2

    :cond_3
    const-string v4, "\u53ea\u4ece\u5217\u8868\u91cc\u79fb\u9664\uff0cU \u76d8\u4e0a\u7684\u539f\u6587\u4ef6\u4e0d\u52a8\u3002"

    .line 521
    :goto_2
    const/high16 v7, 0x41300000    # 11.0f

    invoke-static {v2, v4, v7, v9, v10}, Lio/github/ybshayu/ns/ui/Ui;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v4

    .line 522
    const/high16 v7, 0x3f000000    # 0.5f

    invoke-virtual {v4, v7}, Landroid/widget/TextView;->setAlpha(F)V

    .line 523
    invoke-virtual {v4, v6}, Landroid/widget/TextView;->setGravity(I)V

    .line 524
    const/4 v7, 0x0

    const/high16 v8, 0x3fc00000    # 1.5f

    invoke-virtual {v4, v7, v8}, Landroid/widget/TextView;->setLineSpacing(FF)V

    .line 525
    const/4 v9, -0x2

    const/4 v10, -0x2

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/16 v13, 0xc

    const/4 v14, 0x0

    const/4 v15, 0x0

    invoke-static/range {v9 .. v15}, Lio/github/ybshayu/ns/ui/Ui;->lpm(IIFIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v7

    invoke-virtual {v5, v4, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 527
    invoke-static {v2}, Lio/github/ybshayu/ns/ui/Ui;->row(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v4

    .line 528
    invoke-virtual {v4, v6}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 529
    const v7, -0x1ac5bbb0

    new-instance v8, Lio/github/ybshayu/ns/ui/page/WallpaperPage$10;

    invoke-direct {v8, v0}, Lio/github/ybshayu/ns/ui/page/WallpaperPage$10;-><init>(Lio/github/ybshayu/ns/ui/page/WallpaperPage;)V

    const-string v9, "\u53d6\u6d88"

    const/4 v10, -0x1

    invoke-static {v2, v9, v7, v10, v8}, Lio/github/ybshayu/ns/ui/page/WallpaperPage;->confirmBtn(Landroid/content/Context;Ljava/lang/String;IILandroid/view/View$OnClickListener;)Landroid/widget/LinearLayout;

    move-result-object v7

    const/4 v11, -0x2

    const/4 v12, -0x2

    const/4 v13, 0x0

    const/16 v16, 0xc

    const/16 v17, 0x0

    .line 533
    invoke-static/range {v11 .. v17}, Lio/github/ybshayu/ns/ui/Ui;->lpm(IIFIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v8

    .line 529
    invoke-virtual {v4, v7, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 534
    const v7, -0x1a4cd9e2

    new-instance v8, Lio/github/ybshayu/ns/ui/page/WallpaperPage$11;

    invoke-direct {v8, v0, v1}, Lio/github/ybshayu/ns/ui/page/WallpaperPage$11;-><init>(Lio/github/ybshayu/ns/ui/page/WallpaperPage;Ljava/lang/String;)V

    const-string v1, "\u5220\u9664"

    invoke-static {v2, v1, v7, v10, v8}, Lio/github/ybshayu/ns/ui/page/WallpaperPage;->confirmBtn(Landroid/content/Context;Ljava/lang/String;IILandroid/view/View$OnClickListener;)Landroid/widget/LinearLayout;

    move-result-object v1

    const/16 v14, 0xc

    const/16 v16, 0x0

    .line 539
    invoke-static/range {v11 .. v17}, Lio/github/ybshayu/ns/ui/Ui;->lpm(IIFIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v2

    .line 534
    invoke-virtual {v4, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 540
    invoke-virtual {v5, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 542
    new-instance v1, Lio/github/ybshayu/ns/ui/page/WallpaperPage$12;

    invoke-direct {v1, v0}, Lio/github/ybshayu/ns/ui/page/WallpaperPage$12;-><init>(Lio/github/ybshayu/ns/ui/page/WallpaperPage;)V

    invoke-virtual {v3, v1}, Landroid/widget/FrameLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 547
    const/4 v1, -0x2

    invoke-static {v1, v1, v6}, Lio/github/ybshayu/ns/ui/Ui;->flGravity(III)Landroid/widget/FrameLayout$LayoutParams;

    move-result-object v1

    invoke-virtual {v3, v5, v1}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 549
    new-instance v1, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v1, v10, v10}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v3, v1}, Lio/github/ybshayu/ns/ui/page/WallpaperPage;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 551
    iput-object v3, v0, Lio/github/ybshayu/ns/ui/page/WallpaperPage;->deleteOverlay:Landroid/view/View;

    .line 552
    return-void
.end method

.method private confirmPick()V
    .locals 5

    .line 951
    iget-object v0, p0, Lio/github/ybshayu/ns/ui/page/WallpaperPage;->picked:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 952
    iget-object v0, p0, Lio/github/ybshayu/ns/ui/page/WallpaperPage;->listener:Lio/github/ybshayu/ns/ui/page/WallpaperPage$Listener;

    if-eqz v0, :cond_0

    const-string v1, "\u8fd8\u6ca1\u9009\u56fe\u7247"

    invoke-interface {v0, v1}, Lio/github/ybshayu/ns/ui/page/WallpaperPage$Listener;->toast(Ljava/lang/String;)V

    .line 953
    :cond_0
    return-void

    .line 955
    :cond_1
    invoke-virtual {p0}, Lio/github/ybshayu/ns/ui/page/WallpaperPage;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    .line 956
    new-instance v1, Ljava/util/ArrayList;

    iget-object v2, p0, Lio/github/ybshayu/ns/ui/page/WallpaperPage;->picked:Ljava/util/List;

    invoke-direct {v1, v2}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 957
    iget-object v2, p0, Lio/github/ybshayu/ns/ui/page/WallpaperPage;->picked:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->clear()V

    .line 958
    iget-object v2, p0, Lio/github/ybshayu/ns/ui/page/WallpaperPage;->pickedCount:Landroid/widget/TextView;

    const-string v3, "\u5df2\u9009 0 \u5f20"

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 959
    iget-object v2, p0, Lio/github/ybshayu/ns/ui/page/WallpaperPage;->listener:Lio/github/ybshayu/ns/ui/page/WallpaperPage$Listener;

    if-eqz v2, :cond_2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "\u6b63\u5728\u5bfc\u5165 "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, " \u5f20\u2026"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-interface {v2, v3}, Lio/github/ybshayu/ns/ui/page/WallpaperPage$Listener;->toast(Ljava/lang/String;)V

    .line 961
    :cond_2
    new-instance v2, Ljava/lang/Thread;

    new-instance v3, Lio/github/ybshayu/ns/ui/page/WallpaperPage$22;

    invoke-direct {v3, p0, v1, v0}, Lio/github/ybshayu/ns/ui/page/WallpaperPage$22;-><init>(Lio/github/ybshayu/ns/ui/page/WallpaperPage;Ljava/util/List;Landroid/content/Context;)V

    const-string v0, "wp-import"

    invoke-direct {v2, v3, v0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 995
    invoke-virtual {v2}, Ljava/lang/Thread;->start()V

    .line 996
    return-void
.end method

.method static decode(Ljava/lang/String;I)Landroid/graphics/Bitmap;
    .locals 5

    .line 648
    const/4 v0, 0x0

    if-eqz p0, :cond_3

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    if-nez v1, :cond_0

    goto :goto_1

    .line 650
    :cond_0
    :try_start_0
    new-instance v1, Landroid/graphics/BitmapFactory$Options;

    invoke-direct {v1}, Landroid/graphics/BitmapFactory$Options;-><init>()V

    .line 651
    const/4 v2, 0x1

    iput-boolean v2, v1, Landroid/graphics/BitmapFactory$Options;->inJustDecodeBounds:Z

    .line 652
    invoke-static {p0, v1}, Landroid/graphics/BitmapFactory;->decodeFile(Ljava/lang/String;Landroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    .line 653
    iget v3, v1, Landroid/graphics/BitmapFactory$Options;->outWidth:I

    if-gtz v3, :cond_1

    return-object v0

    .line 654
    :cond_1
    nop

    .line 655
    :goto_0
    iget v3, v1, Landroid/graphics/BitmapFactory$Options;->outWidth:I

    mul-int/lit8 v4, v2, 0x2

    div-int/2addr v3, v4

    if-lt v3, p1, :cond_2

    move v2, v4

    goto :goto_0

    .line 656
    :cond_2
    new-instance p1, Landroid/graphics/BitmapFactory$Options;

    invoke-direct {p1}, Landroid/graphics/BitmapFactory$Options;-><init>()V

    .line 657
    iput v2, p1, Landroid/graphics/BitmapFactory$Options;->inSampleSize:I

    .line 658
    invoke-static {p0, p1}, Landroid/graphics/BitmapFactory;->decodeFile(Ljava/lang/String;Landroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p0

    .line 659
    :catchall_0
    move-exception p0

    .line 660
    return-object v0

    .line 648
    :cond_3
    :goto_1
    return-object v0
.end method

.method private deleteImage(Ljava/lang/String;)V
    .locals 3

    .line 579
    iget-object v0, p0, Lio/github/ybshayu/ns/ui/page/WallpaperPage;->prefs:Lio/github/ybshayu/ns/data/Prefs;

    if-nez v0, :cond_0

    return-void

    .line 581
    :cond_0
    invoke-virtual {v0}, Lio/github/ybshayu/ns/data/Prefs;->getWallpaperList()Ljava/util/ArrayList;

    move-result-object v0

    .line 582
    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    move-result v1

    .line 583
    if-eqz v1, :cond_1

    iget-object v1, p0, Lio/github/ybshayu/ns/ui/page/WallpaperPage;->prefs:Lio/github/ybshayu/ns/data/Prefs;

    invoke-virtual {v1, v0}, Lio/github/ybshayu/ns/data/Prefs;->setWallpaperList(Ljava/util/ArrayList;)V

    .line 585
    :cond_1
    nop

    .line 586
    iget-object v0, p0, Lio/github/ybshayu/ns/ui/page/WallpaperPage;->prefs:Lio/github/ybshayu/ns/data/Prefs;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lio/github/ybshayu/ns/data/Prefs;->getWallpaperImage(Z)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v2, 0x1

    if-eqz v0, :cond_2

    .line 587
    iget-object v0, p0, Lio/github/ybshayu/ns/ui/page/WallpaperPage;->prefs:Lio/github/ybshayu/ns/data/Prefs;

    invoke-virtual {v0, v1}, Lio/github/ybshayu/ns/data/Prefs;->clearWallpaperImage(Z)V

    .line 588
    const/4 v1, 0x1

    .line 590
    :cond_2
    iget-object v0, p0, Lio/github/ybshayu/ns/ui/page/WallpaperPage;->prefs:Lio/github/ybshayu/ns/data/Prefs;

    invoke-virtual {v0, v2}, Lio/github/ybshayu/ns/data/Prefs;->getWallpaperImage(Z)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 591
    iget-object v0, p0, Lio/github/ybshayu/ns/ui/page/WallpaperPage;->prefs:Lio/github/ybshayu/ns/data/Prefs;

    invoke-virtual {v0, v2}, Lio/github/ybshayu/ns/data/Prefs;->clearWallpaperImage(Z)V

    .line 592
    goto :goto_0

    .line 590
    :cond_3
    move v2, v1

    .line 595
    :goto_0
    sget-object v0, Lio/github/ybshayu/ns/ui/page/WallpaperPage;->THUMB_CACHE:Landroid/util/LruCache;

    invoke-virtual {v0, p1}, Landroid/util/LruCache;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 596
    invoke-virtual {p0}, Lio/github/ybshayu/ns/ui/page/WallpaperPage;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0, p1}, Lio/github/ybshayu/ns/data/WallpaperStore;->delete(Landroid/content/Context;Ljava/lang/String;)Z

    move-result p1

    .line 597
    invoke-virtual {p0}, Lio/github/ybshayu/ns/ui/page/WallpaperPage;->rebuild()V

    .line 599
    iget-object v0, p0, Lio/github/ybshayu/ns/ui/page/WallpaperPage;->listener:Lio/github/ybshayu/ns/ui/page/WallpaperPage$Listener;

    if-eqz v0, :cond_7

    .line 600
    if-eqz v2, :cond_4

    invoke-interface {v0}, Lio/github/ybshayu/ns/ui/page/WallpaperPage$Listener;->onWallpaperChanged()V

    .line 601
    :cond_4
    if-eqz p1, :cond_6

    .line 602
    iget-object p1, p0, Lio/github/ybshayu/ns/ui/page/WallpaperPage;->listener:Lio/github/ybshayu/ns/ui/page/WallpaperPage$Listener;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u5df2\u5220\u9664"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-eqz v2, :cond_5

    const-string v1, "\uff0c\u8be5\u69fd\u4f4d\u5df2\u6062\u590d\u9884\u8bbe"

    goto :goto_1

    :cond_5
    const-string v1, ""

    :goto_1
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-interface {p1, v0}, Lio/github/ybshayu/ns/ui/page/WallpaperPage$Listener;->toast(Ljava/lang/String;)V

    goto :goto_2

    .line 604
    :cond_6
    iget-object p1, p0, Lio/github/ybshayu/ns/ui/page/WallpaperPage;->listener:Lio/github/ybshayu/ns/ui/page/WallpaperPage$Listener;

    const-string v0, "\u5df2\u4ece\u5217\u8868\u79fb\u9664\uff08\u539f\u6587\u4ef6\u4e0d\u5728\u8f66\u673a\u5b58\u50a8\u91cc\uff09"

    invoke-interface {p1, v0}, Lio/github/ybshayu/ns/ui/page/WallpaperPage$Listener;->toast(Ljava/lang/String;)V

    .line 607
    :cond_7
    :goto_2
    return-void
.end method

.method private dismissDeleteOverlay()V
    .locals 2

    .line 571
    iget-object v0, p0, Lio/github/ybshayu/ns/ui/page/WallpaperPage;->deleteOverlay:Landroid/view/View;

    if-nez v0, :cond_0

    return-void

    .line 572
    :cond_0
    invoke-virtual {v0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    .line 573
    if-eqz v0, :cond_1

    iget-object v1, p0, Lio/github/ybshayu/ns/ui/page/WallpaperPage;->deleteOverlay:Landroid/view/View;

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    .line 574
    :cond_1
    const/4 v0, 0x0

    iput-object v0, p0, Lio/github/ybshayu/ns/ui/page/WallpaperPage;->deleteOverlay:Landroid/view/View;

    .line 575
    return-void
.end method

.method private fillMine()V
    .locals 15

    .line 393
    invoke-virtual {p0}, Lio/github/ybshayu/ns/ui/page/WallpaperPage;->getContext()Landroid/content/Context;

    move-result-object v0

    .line 394
    iget-object v1, p0, Lio/github/ybshayu/ns/ui/page/WallpaperPage;->mineGrid:Landroid/widget/LinearLayout;

    invoke-virtual {v1}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 395
    iget-object v1, p0, Lio/github/ybshayu/ns/ui/page/WallpaperPage;->prefs:Lio/github/ybshayu/ns/data/Prefs;

    invoke-virtual {v1}, Lio/github/ybshayu/ns/data/Prefs;->getWallpaperList()Ljava/util/ArrayList;

    move-result-object v1

    .line 397
    invoke-virtual {v1}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v2

    const/4 v3, 0x0

    if-eqz v2, :cond_0

    .line 398
    const/high16 v1, 0x41400000    # 12.0f

    const v2, -0xd0a07

    const-string v4, "\u8fd8\u6ca1\u6709\u5bfc\u5165\u56fe\u7247\u3002\u70b9\u53f3\u4e0a\u300c\uff0b \u6dfb\u52a0\u58c1\u7eb8\u300d\u4ece\u8f66\u673a\u6216 U \u76d8\u9009\u3002"

    invoke-static {v0, v4, v1, v2, v3}, Lio/github/ybshayu/ns/ui/Ui;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v0

    .line 400
    const v1, 0x3ee66666    # 0.45f

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setAlpha(F)V

    .line 401
    const/4 v1, 0x0

    const v2, 0x3fcccccd    # 1.6f

    invoke-virtual {v0, v1, v2}, Landroid/widget/TextView;->setLineSpacing(FF)V

    .line 402
    iget-object v1, p0, Lio/github/ybshayu/ns/ui/page/WallpaperPage;->mineGrid:Landroid/widget/LinearLayout;

    const/4 v2, -0x1

    const/4 v3, -0x2

    invoke-static {v2, v3}, Lio/github/ybshayu/ns/ui/Ui;->lp(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v2

    invoke-virtual {v1, v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 403
    return-void

    .line 407
    :cond_0
    const/4 v2, 0x0

    :goto_0
    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v4

    if-ge v2, v4, :cond_6

    .line 408
    invoke-static {v0}, Lio/github/ybshayu/ns/ui/Ui;->row(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v4

    .line 409
    const/4 v5, 0x0

    :goto_1
    const/4 v6, 0x4

    const/16 v7, 0xa

    if-ge v5, v6, :cond_4

    .line 410
    add-int v6, v2, v5

    .line 411
    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v8

    if-ge v6, v8, :cond_2

    .line 412
    invoke-virtual {v1, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    invoke-direct {p0, v0, v6}, Lio/github/ybshayu/ns/ui/page/WallpaperPage;->imageCell(Landroid/content/Context;Ljava/lang/String;)Landroid/view/View;

    move-result-object v6

    const/4 v8, 0x0

    const/4 v9, -0x2

    const/high16 v10, 0x3f800000    # 1.0f

    .line 413
    if-nez v5, :cond_1

    const/4 v11, 0x0

    goto :goto_2

    :cond_1
    const/16 v11, 0xa

    :goto_2
    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    invoke-static/range {v8 .. v14}, Lio/github/ybshayu/ns/ui/Ui;->lpm(IIFIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v7

    .line 412
    invoke-virtual {v4, v6, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    goto :goto_4

    .line 415
    :cond_2
    invoke-static {v0}, Lio/github/ybshayu/ns/ui/Ui;->spacer(Landroid/content/Context;)Landroid/view/View;

    move-result-object v6

    const/4 v8, 0x0

    const/4 v9, 0x1

    const/high16 v10, 0x3f800000    # 1.0f

    if-nez v5, :cond_3

    const/4 v11, 0x0

    goto :goto_3

    :cond_3
    const/16 v11, 0xa

    :goto_3
    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    invoke-static/range {v8 .. v14}, Lio/github/ybshayu/ns/ui/Ui;->lpm(IIFIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v7

    invoke-virtual {v4, v6, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 409
    :goto_4
    add-int/lit8 v5, v5, 0x1

    goto :goto_1

    .line 418
    :cond_4
    iget-object v5, p0, Lio/github/ybshayu/ns/ui/page/WallpaperPage;->mineGrid:Landroid/widget/LinearLayout;

    const/4 v8, -0x1

    const/4 v9, -0x2

    const/4 v10, 0x0

    const/4 v11, 0x0

    .line 419
    if-nez v2, :cond_5

    const/4 v12, 0x0

    goto :goto_5

    :cond_5
    const/16 v12, 0xa

    :goto_5
    const/4 v13, 0x0

    const/4 v14, 0x0

    .line 418
    invoke-static/range {v8 .. v14}, Lio/github/ybshayu/ns/ui/Ui;->lpm(IIFIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v6

    invoke-virtual {v5, v4, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 407
    add-int/lit8 v2, v2, 0x4

    goto :goto_0

    .line 421
    :cond_6
    return-void
.end method

.method private fillPresets(Landroid/widget/LinearLayout;[IZ)V
    .locals 25

    .line 321
    move-object/from16 v0, p0

    move-object/from16 v1, p2

    move/from16 v2, p3

    invoke-virtual/range {p0 .. p0}, Lio/github/ybshayu/ns/ui/page/WallpaperPage;->getContext()Landroid/content/Context;

    move-result-object v3

    .line 322
    invoke-virtual/range {p1 .. p1}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 323
    iget-object v4, v0, Lio/github/ybshayu/ns/ui/page/WallpaperPage;->prefs:Lio/github/ybshayu/ns/data/Prefs;

    invoke-virtual {v4, v2}, Lio/github/ybshayu/ns/data/Prefs;->getWallpaperPreset(Z)I

    move-result v4

    .line 324
    iget-object v5, v0, Lio/github/ybshayu/ns/ui/page/WallpaperPage;->prefs:Lio/github/ybshayu/ns/data/Prefs;

    invoke-virtual {v5, v2}, Lio/github/ybshayu/ns/data/Prefs;->getWallpaperImage(Z)Ljava/lang/String;

    move-result-object v5

    .line 325
    const/4 v7, 0x0

    if-eqz v5, :cond_0

    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v5

    if-lez v5, :cond_0

    const/4 v5, 0x1

    goto :goto_0

    :cond_0
    const/4 v5, 0x0

    .line 327
    :goto_0
    const/4 v8, 0x0

    :goto_1
    array-length v9, v1

    if-ge v8, v9, :cond_5

    .line 328
    aget v9, v1, v8

    .line 329
    if-nez v5, :cond_1

    if-ne v4, v9, :cond_1

    const/4 v10, 0x1

    goto :goto_2

    :cond_1
    const/4 v10, 0x0

    .line 331
    :goto_2
    invoke-static {v3}, Lio/github/ybshayu/ns/ui/Ui;->frame(Landroid/content/Context;)Landroid/widget/FrameLayout;

    move-result-object v11

    .line 332
    const/high16 v12, 0x41600000    # 14.0f

    const/high16 v13, 0x33000000

    if-eqz v10, :cond_2

    const v14, -0xb25c01

    goto :goto_3

    :cond_2
    const v14, 0x1affffff

    :goto_3
    invoke-static {v12, v13, v14}, Lio/github/ybshayu/ns/ui/Ui;->glass(FII)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v12

    invoke-virtual {v11, v12}, Landroid/widget/FrameLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 333
    new-instance v12, Lio/github/ybshayu/ns/ui/WallpaperView;

    invoke-direct {v12, v3}, Lio/github/ybshayu/ns/ui/WallpaperView;-><init>(Landroid/content/Context;)V

    .line 334
    invoke-virtual {v12, v9}, Lio/github/ybshayu/ns/ui/WallpaperView;->setPreset(I)V

    .line 335
    new-instance v13, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v14, -0x1

    invoke-direct {v13, v14, v14}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v11, v12, v13}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 337
    sget-object v12, Lio/github/ybshayu/ns/ui/WallpaperView;->NAMES:[Ljava/lang/String;

    aget-object v12, v12, v9

    const/high16 v13, 0x41300000    # 11.0f

    const v14, -0xd0a07

    invoke-static {v3, v12, v13, v14, v7}, Lio/github/ybshayu/ns/ui/Ui;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v12

    .line 338
    const/high16 v15, -0x74000000

    const/high16 v6, 0x40e00000    # 7.0f

    invoke-static {v6, v15, v7}, Lio/github/ybshayu/ns/ui/Ui;->glass(FII)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v15

    invoke-virtual {v12, v15}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 339
    const/16 v15, 0xa

    const/4 v6, 0x3

    invoke-virtual {v12, v15, v6, v15, v6}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 340
    const/16 v18, -0x2

    const/16 v19, -0x2

    const v20, 0x800033

    const/16 v21, 0xa

    const/16 v22, 0x8

    const/16 v23, 0x0

    const/16 v24, 0x0

    invoke-static/range {v18 .. v24}, Lio/github/ybshayu/ns/ui/Ui;->flpm(IIIIIII)Landroid/widget/FrameLayout$LayoutParams;

    move-result-object v6

    invoke-virtual {v11, v12, v6}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 342
    if-eqz v10, :cond_3

    .line 343
    const-string v6, "\u5f53\u524d"

    const/4 v10, 0x1

    invoke-static {v3, v6, v13, v14, v10}, Lio/github/ybshayu/ns/ui/Ui;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v6

    .line 344
    const v12, -0x33b25c01    # -5.3907452E7f

    const/high16 v13, 0x40e00000    # 7.0f

    invoke-static {v13, v12, v7}, Lio/github/ybshayu/ns/ui/Ui;->glass(FII)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v12

    invoke-virtual {v6, v12}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 345
    const/4 v12, 0x3

    invoke-virtual {v6, v15, v12, v15, v12}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 346
    const/16 v16, -0x2

    const/16 v17, -0x2

    const v18, 0x800035

    const/16 v19, 0x0

    const/16 v20, 0x8

    const/16 v21, 0xa

    const/16 v22, 0x0

    invoke-static/range {v16 .. v22}, Lio/github/ybshayu/ns/ui/Ui;->flpm(IIIIIII)Landroid/widget/FrameLayout$LayoutParams;

    move-result-object v12

    invoke-virtual {v11, v6, v12}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    goto :goto_4

    .line 342
    :cond_3
    const/4 v10, 0x1

    .line 349
    :goto_4
    new-instance v6, Lio/github/ybshayu/ns/ui/page/WallpaperPage$5;

    invoke-direct {v6, v0, v2, v9}, Lio/github/ybshayu/ns/ui/page/WallpaperPage$5;-><init>(Lio/github/ybshayu/ns/ui/page/WallpaperPage;ZI)V

    invoke-virtual {v11, v6}, Landroid/widget/FrameLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 361
    const/16 v12, 0x12c

    const/16 v13, 0xa9

    const/4 v14, 0x0

    if-nez v8, :cond_4

    const/4 v15, 0x0

    goto :goto_5

    :cond_4
    const/16 v6, 0x12

    const/16 v15, 0x12

    :goto_5
    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    invoke-static/range {v12 .. v18}, Lio/github/ybshayu/ns/ui/Ui;->lpm(IIFIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v6

    move-object/from16 v9, p1

    invoke-virtual {v9, v11, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 327
    add-int/lit8 v8, v8, 0x1

    goto/16 :goto_1

    .line 363
    :cond_5
    return-void
.end method

.method private imageCell(Landroid/content/Context;Ljava/lang/String;)Landroid/view/View;
    .locals 21

    .line 424
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    invoke-static/range {p1 .. p1}, Lio/github/ybshayu/ns/ui/Ui;->frame(Landroid/content/Context;)Landroid/widget/FrameLayout;

    move-result-object v3

    .line 425
    const/high16 v4, 0x41600000    # 14.0f

    const v5, 0x14203040

    const v6, 0x1affffff

    invoke-static {v4, v5, v6}, Lio/github/ybshayu/ns/ui/Ui;->glass(FII)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/widget/FrameLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 427
    invoke-static/range {p1 .. p1}, Lio/github/ybshayu/ns/ui/Ui;->col(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v4

    .line 428
    const/16 v5, 0x11

    invoke-virtual {v4, v5}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 429
    new-instance v6, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v7, -0x1

    const/4 v8, -0x2

    invoke-direct {v6, v7, v8}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v3, v4, v6}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 432
    new-instance v6, Landroid/widget/ImageView;

    invoke-direct {v6, v1}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 433
    sget-object v8, Landroid/widget/ImageView$ScaleType;->CENTER_CROP:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v6, v8}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    .line 434
    invoke-direct {v0, v6, v2}, Lio/github/ybshayu/ns/ui/page/WallpaperPage;->loadThumb(Landroid/widget/ImageView;Ljava/lang/String;)V

    .line 435
    const/16 v8, 0xa5

    invoke-static {v7, v8}, Lio/github/ybshayu/ns/ui/Ui;->lp(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v7

    invoke-virtual {v4, v6, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 437
    iget-object v6, v0, Lio/github/ybshayu/ns/ui/page/WallpaperPage;->prefs:Lio/github/ybshayu/ns/data/Prefs;

    const/4 v7, 0x0

    invoke-virtual {v6, v7}, Lio/github/ybshayu/ns/data/Prefs;->getWallpaperImage(Z)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v2, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    .line 438
    iget-object v8, v0, Lio/github/ybshayu/ns/ui/page/WallpaperPage;->prefs:Lio/github/ybshayu/ns/data/Prefs;

    const/4 v9, 0x1

    invoke-virtual {v8, v9}, Lio/github/ybshayu/ns/data/Prefs;->getWallpaperImage(Z)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v2, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    .line 439
    new-instance v10, Ljava/io/File;

    invoke-direct {v10, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v10}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v10

    .line 440
    const/high16 v11, 0x41300000    # 11.0f

    const v12, -0xd0a07

    invoke-static {v1, v10, v11, v12, v7}, Lio/github/ybshayu/ns/ui/Ui;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v11

    .line 441
    invoke-virtual {v11, v9}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 442
    sget-object v13, Landroid/text/TextUtils$TruncateAt;->MIDDLE:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v11, v13}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 443
    invoke-virtual {v11, v5}, Landroid/widget/TextView;->setGravity(I)V

    .line 444
    const v13, 0x3f333333    # 0.7f

    invoke-virtual {v11, v13}, Landroid/widget/TextView;->setAlpha(F)V

    .line 445
    const/4 v14, -0x1

    const/4 v15, -0x2

    const/16 v16, 0x0

    const/16 v17, 0x4

    const/16 v18, 0x6

    const/16 v19, 0x4

    const/16 v20, 0x4

    invoke-static/range {v14 .. v20}, Lio/github/ybshayu/ns/ui/Ui;->lpm(IIFIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v13

    invoke-virtual {v4, v11, v13}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 447
    if-nez v6, :cond_0

    if-eqz v8, :cond_4

    .line 450
    :cond_0
    if-eqz v6, :cond_1

    if-eqz v8, :cond_1

    const-string v4, "\u663c/\u591c\u4f7f\u7528\u4e2d"

    goto :goto_0

    :cond_1
    if-eqz v6, :cond_2

    const-string v4, "\u663c\u95f4\u4f7f\u7528\u4e2d"

    goto :goto_0

    :cond_2
    const-string v4, "\u591c\u95f4\u4f7f\u7528\u4e2d"

    :goto_0
    const/high16 v8, 0x41200000    # 10.0f

    invoke-static {v1, v4, v8, v12, v9}, Lio/github/ybshayu/ns/ui/Ui;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v4

    .line 452
    const v8, 0x4479c000    # 999.0f

    if-eqz v6, :cond_3

    const v6, -0x330060bd

    goto :goto_1

    :cond_3
    const v6, -0x33a48301    # -5.7537532E7f

    :goto_1
    invoke-static {v8, v6, v7}, Lio/github/ybshayu/ns/ui/Ui;->glass(FII)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v6

    invoke-virtual {v4, v6}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 453
    const/16 v6, 0x8

    const/4 v7, 0x2

    invoke-virtual {v4, v6, v7, v6, v7}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 454
    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setGravity(I)V

    .line 455
    const/4 v13, -0x2

    const/4 v14, -0x2

    const v15, 0x800033

    const/16 v16, 0x6

    const/16 v17, 0x6

    const/16 v18, 0x0

    const/16 v19, 0x0

    invoke-static/range {v13 .. v19}, Lio/github/ybshayu/ns/ui/Ui;->flpm(IIIIIII)Landroid/widget/FrameLayout$LayoutParams;

    move-result-object v6

    invoke-virtual {v3, v4, v6}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 459
    :cond_4
    new-instance v4, Lio/github/ybshayu/ns/ui/page/WallpaperPage$7;

    invoke-direct {v4, v0, v2}, Lio/github/ybshayu/ns/ui/page/WallpaperPage$7;-><init>(Lio/github/ybshayu/ns/ui/page/WallpaperPage;Ljava/lang/String;)V

    invoke-virtual {v3, v4}, Landroid/widget/FrameLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 464
    new-instance v4, Lio/github/ybshayu/ns/ui/page/WallpaperPage$8;

    invoke-direct {v4, v0, v2}, Lio/github/ybshayu/ns/ui/page/WallpaperPage$8;-><init>(Lio/github/ybshayu/ns/ui/page/WallpaperPage;Ljava/lang/String;)V

    invoke-virtual {v3, v4}, Landroid/widget/FrameLayout;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V

    .line 473
    invoke-static/range {p1 .. p1}, Lio/github/ybshayu/ns/ui/Ui;->frame(Landroid/content/Context;)Landroid/widget/FrameLayout;

    move-result-object v4

    .line 474
    const/high16 v6, -0x4d000000

    const v7, 0x40ffffff    # 7.9999995f

    invoke-static {v6, v7}, Lio/github/ybshayu/ns/ui/Ui;->oval(II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v6

    invoke-virtual {v4, v6}, Landroid/widget/FrameLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 475
    const/high16 v6, 0x41500000    # 13.0f

    const-string v7, "M6 6l12 12M18 6L6 18"

    invoke-static {v1, v7, v6, v12}, Lio/github/ybshayu/ns/ui/Ui;->icon(Landroid/content/Context;Ljava/lang/String;FI)Lio/github/ybshayu/ns/ui/IconView;

    move-result-object v1

    .line 476
    const/16 v6, 0xd

    invoke-static {v6, v6, v5}, Lio/github/ybshayu/ns/ui/Ui;->flGravity(III)Landroid/widget/FrameLayout$LayoutParams;

    move-result-object v5

    .line 475
    invoke-virtual {v4, v1, v5}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 477
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "\u5220\u9664 "

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v4, v1}, Landroid/widget/FrameLayout;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 478
    new-instance v1, Lio/github/ybshayu/ns/ui/page/WallpaperPage$9;

    invoke-direct {v1, v0, v2}, Lio/github/ybshayu/ns/ui/page/WallpaperPage$9;-><init>(Lio/github/ybshayu/ns/ui/page/WallpaperPage;Ljava/lang/String;)V

    invoke-virtual {v4, v1}, Landroid/widget/FrameLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 483
    const/16 v5, 0x1c

    const/16 v6, 0x1c

    const v7, 0x800035

    const/4 v8, 0x0

    const/4 v9, 0x6

    const/4 v10, 0x6

    const/4 v11, 0x0

    invoke-static/range {v5 .. v11}, Lio/github/ybshayu/ns/ui/Ui;->flpm(IIIIIII)Landroid/widget/FrameLayout$LayoutParams;

    move-result-object v1

    invoke-virtual {v3, v4, v1}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 484
    return-object v3
.end method

.method private imgRow(Landroid/content/Context;Ljava/io/File;)Landroid/view/View;
    .locals 13

    .line 910
    invoke-virtual {p2}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v0

    .line 911
    invoke-static {p1}, Lio/github/ybshayu/ns/ui/Ui;->row(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v1

    .line 912
    const/16 v2, 0x10

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 913
    const/16 v2, 0xc

    const/16 v3, 0x8

    invoke-virtual {v1, v2, v3, v2, v3}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 914
    const/high16 v2, 0x41400000    # 12.0f

    const v3, 0xfffffff

    const v4, 0x14ffffff

    invoke-static {v2, v3, v4}, Lio/github/ybshayu/ns/ui/Ui;->glass(FII)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 916
    new-instance v2, Landroid/widget/ImageView;

    invoke-direct {v2, p1}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 917
    sget-object v3, Landroid/widget/ImageView$ScaleType;->CENTER_CROP:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v2, v3}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    .line 918
    const/high16 v3, 0x22000000

    invoke-virtual {v2, v3}, Landroid/widget/ImageView;->setBackgroundColor(I)V

    .line 919
    invoke-direct {p0, v2, v0}, Lio/github/ybshayu/ns/ui/page/WallpaperPage;->loadThumb(Landroid/widget/ImageView;Ljava/lang/String;)V

    .line 920
    const/16 v3, 0x60

    const/16 v4, 0x36

    invoke-static {v3, v4}, Lio/github/ybshayu/ns/ui/Ui;->lp(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 922
    invoke-virtual {p2}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object p2

    const/high16 v2, 0x41500000    # 13.0f

    const v3, -0xd0a07

    const/4 v4, 0x0

    invoke-static {p1, p2, v2, v3, v4}, Lio/github/ybshayu/ns/ui/Ui;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object p2

    .line 923
    const/4 v5, 0x1

    invoke-virtual {p2, v5}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 924
    sget-object v5, Landroid/text/TextUtils$TruncateAt;->MIDDLE:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {p2, v5}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 925
    const/4 v6, 0x0

    const/4 v7, -0x2

    const/high16 v8, 0x3f800000    # 1.0f

    const/16 v9, 0xe

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    invoke-static/range {v6 .. v12}, Lio/github/ybshayu/ns/ui/Ui;->lpm(IIFIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v5

    invoke-virtual {v1, p2, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 927
    const-string p2, "\u70b9\u9009"

    invoke-static {p1, p2, v2, v3, v4}, Lio/github/ybshayu/ns/ui/Ui;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object p1

    .line 928
    const p2, 0x3f19999a    # 0.6f

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setAlpha(F)V

    .line 929
    invoke-virtual {v1, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 931
    new-instance p2, Lio/github/ybshayu/ns/ui/page/WallpaperPage$21;

    invoke-direct {p2, p0, v0, v1, p1}, Lio/github/ybshayu/ns/ui/page/WallpaperPage$21;-><init>(Lio/github/ybshayu/ns/ui/page/WallpaperPage;Ljava/lang/String;Landroid/widget/LinearLayout;Landroid/widget/TextView;)V

    invoke-virtual {v1, p2}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 947
    return-object v1
.end method

.method private static isImage(Ljava/lang/String;)Z
    .locals 1

    .line 1199
    invoke-virtual {p0}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object p0

    .line 1200
    const-string v0, ".jpg"

    invoke-virtual {p0, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, ".jpeg"

    invoke-virtual {p0, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, ".png"

    invoke-virtual {p0, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 1201
    const-string v0, ".bmp"

    invoke-virtual {p0, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, ".webp"

    invoke-virtual {p0, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 p0, 0x1

    .line 1200
    :goto_1
    return p0
.end method

.method private loadThumb(Landroid/widget/ImageView;Ljava/lang/String;)V
    .locals 3

    .line 626
    if-nez p2, :cond_0

    const-string v0, ""

    goto :goto_0

    :cond_0
    move-object v0, p2

    .line 627
    :goto_0
    sget-object v1, Lio/github/ybshayu/ns/ui/page/WallpaperPage;->THUMB_CACHE:Landroid/util/LruCache;

    invoke-virtual {v1, v0}, Landroid/util/LruCache;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/graphics/Bitmap;

    .line 628
    if-eqz v1, :cond_1

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v2

    if-nez v2, :cond_1

    .line 629
    invoke-virtual {p1, v1}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    .line 630
    return-void

    .line 632
    :cond_1
    sget-object v1, Lio/github/ybshayu/ns/ui/page/WallpaperPage;->THUMB_POOL:Ljava/util/concurrent/ExecutorService;

    new-instance v2, Lio/github/ybshayu/ns/ui/page/WallpaperPage$13;

    invoke-direct {v2, p0, p2, v0, p1}, Lio/github/ybshayu/ns/ui/page/WallpaperPage$13;-><init>(Lio/github/ybshayu/ns/ui/page/WallpaperPage;Ljava/lang/String;Ljava/lang/String;Landroid/widget/ImageView;)V

    invoke-interface {v1, v2}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 644
    return-void
.end method

.method private migrateLegacy(Landroid/content/Context;)Z
    .locals 7

    .line 676
    const/4 v0, 0x0

    :try_start_0
    iget-object v1, p0, Lio/github/ybshayu/ns/ui/page/WallpaperPage;->prefs:Lio/github/ybshayu/ns/data/Prefs;

    invoke-virtual {v1}, Lio/github/ybshayu/ns/data/Prefs;->getWallpaperList()Ljava/util/ArrayList;

    move-result-object v1

    .line 677
    nop

    .line 678
    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_0
    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v4

    const/4 v5, 0x1

    if-ge v2, v4, :cond_3

    .line 679
    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    .line 680
    invoke-static {p1, v4}, Lio/github/ybshayu/ns/data/WallpaperStore;->isManaged(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_0

    goto :goto_1

    .line 681
    :cond_0
    invoke-static {v4}, Lio/github/ybshayu/ns/data/WallpaperStore;->isRemovable(Ljava/lang/String;)Z

    move-result v6

    if-nez v6, :cond_1

    goto :goto_1

    .line 682
    :cond_1
    invoke-static {p1, v4}, Lio/github/ybshayu/ns/data/WallpaperStore;->rescue(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    .line 683
    if-eqz v6, :cond_2

    invoke-virtual {v6, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_2

    .line 684
    invoke-virtual {v1, v2, v6}, Ljava/util/ArrayList;->set(ILjava/lang/Object;)Ljava/lang/Object;

    .line 685
    const/4 v3, 0x1

    .line 678
    :cond_2
    :goto_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 688
    :cond_3
    if-eqz v3, :cond_4

    iget-object v2, p0, Lio/github/ybshayu/ns/ui/page/WallpaperPage;->prefs:Lio/github/ybshayu/ns/data/Prefs;

    invoke-virtual {v2, v1}, Lio/github/ybshayu/ns/data/Prefs;->setWallpaperList(Ljava/util/ArrayList;)V

    .line 690
    :cond_4
    iget-object v1, p0, Lio/github/ybshayu/ns/ui/page/WallpaperPage;->prefs:Lio/github/ybshayu/ns/data/Prefs;

    invoke-virtual {v1, v0}, Lio/github/ybshayu/ns/data/Prefs;->getWallpaperImage(Z)Ljava/lang/String;

    move-result-object v1

    .line 691
    iget-object v2, p0, Lio/github/ybshayu/ns/ui/page/WallpaperPage;->prefs:Lio/github/ybshayu/ns/data/Prefs;

    invoke-virtual {v2, v5}, Lio/github/ybshayu/ns/data/Prefs;->getWallpaperImage(Z)Ljava/lang/String;

    move-result-object v2

    .line 692
    nop

    .line 693
    if-eqz v1, :cond_5

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v4

    if-lez v4, :cond_5

    invoke-static {p1, v1}, Lio/github/ybshayu/ns/data/WallpaperStore;->isManaged(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_5

    .line 694
    invoke-static {v1}, Lio/github/ybshayu/ns/data/WallpaperStore;->isRemovable(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_5

    .line 695
    invoke-static {p1, v1}, Lio/github/ybshayu/ns/data/WallpaperStore;->rescue(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 696
    if-eqz v1, :cond_5

    .line 697
    iget-object v4, p0, Lio/github/ybshayu/ns/ui/page/WallpaperPage;->prefs:Lio/github/ybshayu/ns/data/Prefs;

    invoke-virtual {v4, v0, v1}, Lio/github/ybshayu/ns/data/Prefs;->setWallpaperImage(ZLjava/lang/String;)V

    .line 698
    const/4 v1, 0x1

    goto :goto_2

    .line 701
    :cond_5
    const/4 v1, 0x0

    :goto_2
    if-eqz v2, :cond_6

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v4

    if-lez v4, :cond_6

    invoke-static {p1, v2}, Lio/github/ybshayu/ns/data/WallpaperStore;->isManaged(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_6

    .line 702
    invoke-static {v2}, Lio/github/ybshayu/ns/data/WallpaperStore;->isRemovable(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_6

    .line 703
    invoke-static {p1, v2}, Lio/github/ybshayu/ns/data/WallpaperStore;->rescue(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 704
    if-eqz p1, :cond_6

    .line 705
    iget-object v1, p0, Lio/github/ybshayu/ns/ui/page/WallpaperPage;->prefs:Lio/github/ybshayu/ns/data/Prefs;

    invoke-virtual {v1, v5, p1}, Lio/github/ybshayu/ns/data/Prefs;->setWallpaperImage(ZLjava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 706
    const/4 v1, 0x1

    .line 709
    :cond_6
    if-nez v3, :cond_7

    if-eqz v1, :cond_8

    :cond_7
    const/4 v0, 0x1

    :cond_8
    return v0

    .line 710
    :catchall_0
    move-exception p1

    .line 712
    return v0
.end method

.method private migrateLegacyAsync()V
    .locals 3

    .line 259
    invoke-virtual {p0}, Lio/github/ybshayu/ns/ui/page/WallpaperPage;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    .line 260
    new-instance v1, Ljava/lang/Thread;

    new-instance v2, Lio/github/ybshayu/ns/ui/page/WallpaperPage$3;

    invoke-direct {v2, p0, v0}, Lio/github/ybshayu/ns/ui/page/WallpaperPage$3;-><init>(Lio/github/ybshayu/ns/ui/page/WallpaperPage;Landroid/content/Context;)V

    const-string v0, "wp-rescue"

    invoke-direct {v1, v2, v0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 271
    invoke-virtual {v1}, Ljava/lang/Thread;->start()V

    .line 272
    return-void
.end method

.method private openDir(Ljava/io/File;)V
    .locals 14

    .line 844
    if-eqz p1, :cond_9

    invoke-virtual {p1}, Ljava/io/File;->isDirectory()Z

    move-result v0

    if-nez v0, :cond_0

    goto/16 :goto_4

    .line 845
    :cond_0
    iget v0, p0, Lio/github/ybshayu/ns/ui/page/WallpaperPage;->scanToken:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lio/github/ybshayu/ns/ui/page/WallpaperPage;->scanToken:I

    .line 846
    iput-object p1, p0, Lio/github/ybshayu/ns/ui/page/WallpaperPage;->pickerDir:Ljava/io/File;

    .line 847
    iget-object v0, p0, Lio/github/ybshayu/ns/ui/page/WallpaperPage;->pickerPath:Landroid/widget/TextView;

    invoke-virtual {p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 848
    iget-object v0, p0, Lio/github/ybshayu/ns/ui/page/WallpaperPage;->pickerList:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 849
    invoke-virtual {p0}, Lio/github/ybshayu/ns/ui/page/WallpaperPage;->getContext()Landroid/content/Context;

    move-result-object v0

    .line 851
    invoke-virtual {p1}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object p1

    .line 852
    const/high16 v1, 0x41500000    # 13.0f

    const v2, -0xd0a07

    const/4 v3, 0x0

    if-nez p1, :cond_1

    .line 853
    iget-object p1, p0, Lio/github/ybshayu/ns/ui/page/WallpaperPage;->pickerList:Landroid/widget/LinearLayout;

    const-string v4, "\u65e0\u6cd5\u8bfb\u53d6\u8be5\u76ee\u5f55"

    invoke-static {v0, v4, v1, v2, v3}, Lio/github/ybshayu/ns/ui/Ui;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v0

    const/4 v1, -0x1

    const/4 v2, -0x2

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/16 v5, 0x14

    const/4 v6, 0x0

    const/4 v7, 0x0

    .line 854
    invoke-static/range {v1 .. v7}, Lio/github/ybshayu/ns/ui/Ui;->lpm(IIFIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v1

    .line 853
    invoke-virtual {p1, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 855
    return-void

    .line 858
    :cond_1
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    .line 859
    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    .line 860
    nop

    .line 861
    array-length v6, p1

    const/4 v7, 0x0

    const/4 v8, 0x0

    :goto_0
    if-ge v7, v6, :cond_5

    aget-object v9, p1, v7

    .line 862
    invoke-virtual {v9}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v10

    .line 863
    const-string v11, "."

    invoke-virtual {v10, v11}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v11

    if-eqz v11, :cond_2

    goto :goto_1

    .line 864
    :cond_2
    invoke-virtual {v9}, Ljava/io/File;->isDirectory()Z

    move-result v11

    if-eqz v11, :cond_3

    .line 865
    invoke-interface {v4, v9}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_1

    .line 866
    :cond_3
    invoke-static {v10}, Lio/github/ybshayu/ns/ui/page/WallpaperPage;->isImage(Ljava/lang/String;)Z

    move-result v10

    if-eqz v10, :cond_4

    .line 867
    const/16 v10, 0x12c

    if-ge v8, v10, :cond_4

    .line 868
    invoke-interface {v5, v9}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 869
    add-int/lit8 v8, v8, 0x1

    .line 861
    :cond_4
    :goto_1
    add-int/lit8 v7, v7, 0x1

    goto :goto_0

    .line 873
    :cond_5
    new-instance p1, Lio/github/ybshayu/ns/ui/page/WallpaperPage$19;

    invoke-direct {p1, p0}, Lio/github/ybshayu/ns/ui/page/WallpaperPage$19;-><init>(Lio/github/ybshayu/ns/ui/page/WallpaperPage;)V

    .line 878
    invoke-static {v4, p1}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    .line 879
    invoke-static {v5, p1}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    .line 881
    invoke-interface {v4}, Ljava/util/List;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_6

    invoke-interface {v5}, Ljava/util/List;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_6

    .line 882
    iget-object p1, p0, Lio/github/ybshayu/ns/ui/page/WallpaperPage;->pickerList:Landroid/widget/LinearLayout;

    const-string v4, "\u6b64\u76ee\u5f55\u6ca1\u6709\u56fe\u7247\uff0c\u53ef\u7528\u300c\u8fd4\u56de\u4e0a\u7ea7\u300d\u6362\u76ee\u5f55"

    invoke-static {v0, v4, v1, v2, v3}, Lio/github/ybshayu/ns/ui/Ui;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v0

    const/4 v1, -0x1

    const/4 v2, -0x2

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/16 v5, 0x14

    const/4 v6, 0x0

    const/4 v7, 0x0

    .line 884
    invoke-static/range {v1 .. v7}, Lio/github/ybshayu/ns/ui/Ui;->lpm(IIFIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v1

    .line 882
    invoke-virtual {p1, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 885
    return-void

    .line 888
    :cond_6
    invoke-interface {v4}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_2
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_7

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/io/File;

    .line 889
    invoke-static {v0}, Lio/github/ybshayu/ns/ui/Ui;->row(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v4

    .line 890
    const/16 v6, 0x10

    invoke-virtual {v4, v6}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 891
    const/high16 v7, 0x41400000    # 12.0f

    const v8, 0xfffffff

    const v9, 0x14ffffff

    invoke-static {v7, v8, v9}, Lio/github/ybshayu/ns/ui/Ui;->glass(FII)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v7

    invoke-virtual {v4, v7}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 892
    const/16 v7, 0xc

    invoke-virtual {v4, v6, v7, v6, v7}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 893
    const/high16 v6, 0x41900000    # 18.0f

    const-string v7, "M3 7a2 2 0 0 1 2-2h4l2 2h8a2 2 0 0 1 2 2v8a2 2 0 0 1-2 2H5a2 2 0 0 1-2-2Z"

    invoke-static {v0, v7, v6, v2}, Lio/github/ybshayu/ns/ui/Ui;->icon(Landroid/content/Context;Ljava/lang/String;FI)Lio/github/ybshayu/ns/ui/IconView;

    move-result-object v6

    const/16 v7, 0x12

    const/16 v8, 0x12

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/16 v12, 0xa

    const/4 v13, 0x0

    invoke-static/range {v7 .. v13}, Lio/github/ybshayu/ns/ui/Ui;->lpm(IIFIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v7

    invoke-virtual {v4, v6, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 894
    invoke-virtual {v1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v6

    const/high16 v7, 0x41600000    # 14.0f

    invoke-static {v0, v6, v7, v2, v3}, Lio/github/ybshayu/ns/ui/Ui;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v6

    invoke-virtual {v4, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 895
    new-instance v6, Lio/github/ybshayu/ns/ui/page/WallpaperPage$20;

    invoke-direct {v6, p0, v1}, Lio/github/ybshayu/ns/ui/page/WallpaperPage$20;-><init>(Lio/github/ybshayu/ns/ui/page/WallpaperPage;Ljava/io/File;)V

    invoke-virtual {v4, v6}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 900
    iget-object v1, p0, Lio/github/ybshayu/ns/ui/page/WallpaperPage;->pickerList:Landroid/widget/LinearLayout;

    const/4 v6, -0x1

    const/4 v7, -0x2

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v11, 0x6

    const/4 v12, 0x0

    invoke-static/range {v6 .. v12}, Lio/github/ybshayu/ns/ui/Ui;->lpm(IIFIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v6

    invoke-virtual {v1, v4, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 902
    goto :goto_2

    .line 903
    :cond_7
    invoke-interface {v5}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_3
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_8

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/io/File;

    .line 904
    iget-object v2, p0, Lio/github/ybshayu/ns/ui/page/WallpaperPage;->pickerList:Landroid/widget/LinearLayout;

    invoke-direct {p0, v0, v1}, Lio/github/ybshayu/ns/ui/page/WallpaperPage;->imgRow(Landroid/content/Context;Ljava/io/File;)Landroid/view/View;

    move-result-object v1

    const/4 v3, -0x1

    const/4 v4, -0x2

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x6

    const/4 v9, 0x0

    invoke-static/range {v3 .. v9}, Lio/github/ybshayu/ns/ui/Ui;->lpm(IIFIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v3

    invoke-virtual {v2, v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 906
    goto :goto_3

    .line 907
    :cond_8
    return-void

    .line 844
    :cond_9
    :goto_4
    return-void
.end method

.method private resetBtn(Landroid/content/Context;Z)Landroid/view/View;
    .locals 4

    .line 367
    const-string v0, "\u6062\u590d\u9ed8\u8ba4"

    const/high16 v1, 0x41300000    # 11.0f

    const v2, -0xd0a07

    const/4 v3, 0x0

    invoke-static {p1, v0, v1, v2, v3}, Lio/github/ybshayu/ns/ui/Ui;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object p1

    .line 368
    const v0, 0x4479c000    # 999.0f

    const v1, -0x33c5bbb0    # -4.8828736E7f

    invoke-static {v0, v1, v3}, Lio/github/ybshayu/ns/ui/Ui;->glass(FII)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 369
    const/16 v0, 0xc

    const/4 v1, 0x4

    invoke-virtual {p1, v0, v1, v0, v1}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 370
    new-instance v0, Lio/github/ybshayu/ns/ui/page/WallpaperPage$6;

    invoke-direct {v0, p0, p2}, Lio/github/ybshayu/ns/ui/page/WallpaperPage$6;-><init>(Lio/github/ybshayu/ns/ui/page/WallpaperPage;Z)V

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 387
    return-object p1
.end method

.method private scanCell(Landroid/content/Context;Lio/github/ybshayu/ns/ui/page/WallpaperPage$ScanItem;)Landroid/view/View;
    .locals 17

    .line 1063
    move-object/from16 v6, p0

    move-object/from16 v0, p1

    move-object/from16 v5, p2

    iget-object v1, v5, Lio/github/ybshayu/ns/ui/page/WallpaperPage$ScanItem;->file:Ljava/io/File;

    invoke-virtual {v1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v7

    .line 1064
    invoke-static/range {p1 .. p1}, Lio/github/ybshayu/ns/ui/Ui;->col(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v8

    .line 1065
    const/16 v1, 0x8

    invoke-virtual {v8, v1, v1, v1, v1}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 1067
    new-instance v1, Landroid/widget/ImageView;

    invoke-direct {v1, v0}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 1068
    sget-object v2, Landroid/widget/ImageView$ScaleType;->CENTER_CROP:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v1, v2}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    .line 1069
    const/high16 v2, 0x22000000

    invoke-virtual {v1, v2}, Landroid/widget/ImageView;->setBackgroundColor(I)V

    .line 1070
    invoke-direct {v6, v1, v7}, Lio/github/ybshayu/ns/ui/page/WallpaperPage;->loadThumb(Landroid/widget/ImageView;Ljava/lang/String;)V

    .line 1071
    const/4 v2, -0x1

    const/16 v3, 0x96

    invoke-static {v2, v3}, Lio/github/ybshayu/ns/ui/Ui;->lp(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v2

    invoke-virtual {v8, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1073
    iget-object v1, v5, Lio/github/ybshayu/ns/ui/page/WallpaperPage$ScanItem;->file:Ljava/io/File;

    invoke-virtual {v1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v1

    const/high16 v2, 0x41300000    # 11.0f

    const v3, -0xd0a07

    const/4 v4, 0x0

    invoke-static {v0, v1, v2, v3, v4}, Lio/github/ybshayu/ns/ui/Ui;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v1

    .line 1074
    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 1075
    sget-object v9, Landroid/text/TextUtils$TruncateAt;->MIDDLE:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v1, v9}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 1076
    const/4 v10, -0x1

    const/4 v11, -0x2

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x6

    const/4 v15, 0x0

    const/16 v16, 0x0

    invoke-static/range {v10 .. v16}, Lio/github/ybshayu/ns/ui/Ui;->lpm(IIFIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v9

    invoke-virtual {v8, v1, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1079
    const-string v1, ""

    const/high16 v9, 0x41100000    # 9.0f

    invoke-static {v0, v1, v9, v3, v4}, Lio/github/ybshayu/ns/ui/Ui;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v9

    .line 1080
    invoke-virtual {v8, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1082
    new-array v10, v2, [Z

    iget-object v0, v6, Lio/github/ybshayu/ns/ui/page/WallpaperPage;->picked:Ljava/util/List;

    invoke-interface {v0, v7}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v0

    aput-boolean v0, v10, v4

    .line 1083
    new-instance v11, Lio/github/ybshayu/ns/ui/page/WallpaperPage$24;

    move-object v0, v11

    move-object/from16 v1, p0

    move-object v2, v8

    move-object v3, v10

    move-object v4, v9

    invoke-direct/range {v0 .. v5}, Lio/github/ybshayu/ns/ui/page/WallpaperPage$24;-><init>(Lio/github/ybshayu/ns/ui/page/WallpaperPage;Landroid/widget/LinearLayout;[ZLandroid/widget/TextView;Lio/github/ybshayu/ns/ui/page/WallpaperPage$ScanItem;)V

    .line 1094
    invoke-interface {v11}, Ljava/lang/Runnable;->run()V

    .line 1096
    new-instance v0, Lio/github/ybshayu/ns/ui/page/WallpaperPage$25;

    invoke-direct {v0, v6, v7, v10, v11}, Lio/github/ybshayu/ns/ui/page/WallpaperPage$25;-><init>(Lio/github/ybshayu/ns/ui/page/WallpaperPage;Ljava/lang/String;[ZLjava/lang/Runnable;)V

    invoke-virtual {v8, v0}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1105
    return-object v8
.end method

.method private scanWallpapers()Ljava/util/List;
    .locals 14
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lio/github/ybshayu/ns/ui/page/WallpaperPage$ScanItem;",
            ">;"
        }
    .end annotation

    .line 1110
    new-instance v8, Ljava/util/LinkedHashMap;

    invoke-direct {v8}, Ljava/util/LinkedHashMap;-><init>()V

    .line 1111
    new-instance v9, Ljava/util/HashSet;

    invoke-direct {v9}, Ljava/util/HashSet;-><init>()V

    .line 1112
    invoke-static {}, Lio/github/ybshayu/ns/ui/page/WallpaperPage;->udiskRoot()Ljava/lang/String;

    move-result-object v10

    .line 1114
    new-instance v11, Ljava/util/ArrayList;

    invoke-direct {v11}, Ljava/util/ArrayList;-><init>()V

    .line 1115
    new-instance v12, Ljava/util/ArrayList;

    invoke-direct {v12}, Ljava/util/ArrayList;-><init>()V

    .line 1116
    const/4 v0, 0x4

    .line 1118
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    .line 1116
    if-eqz v10, :cond_0

    .line 1117
    invoke-virtual {v11, v10}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 1118
    invoke-virtual {v12, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 1120
    :cond_0
    const/4 v2, 0x6

    new-array v3, v2, [Ljava/lang/String;

    const-string v4, "/sdcard/Pictures"

    const/4 v5, 0x0

    aput-object v4, v3, v5

    const-string v4, "/sdcard/DCIM"

    const/4 v6, 0x1

    aput-object v4, v3, v6

    const-string v4, "/sdcard/Download"

    const/4 v6, 0x2

    aput-object v4, v3, v6

    const/4 v4, 0x3

    const-string v7, "/sdcard/Images"

    aput-object v7, v3, v4

    const-string v4, "/sdcard/\u58c1\u7eb8"

    aput-object v4, v3, v0

    const/4 v0, 0x5

    const-string v4, "/sdcard/wallpaper"

    aput-object v4, v3, v0

    .line 1122
    const/4 v0, 0x0

    :goto_0
    if-ge v0, v2, :cond_2

    aget-object v4, v3, v0

    .line 1123
    new-instance v7, Ljava/io/File;

    invoke-direct {v7, v4}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7}, Ljava/io/File;->isDirectory()Z

    move-result v7

    if-eqz v7, :cond_1

    invoke-virtual {v11, v4}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_1

    .line 1124
    invoke-virtual {v11, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 1125
    invoke-virtual {v12, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 1122
    :cond_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 1128
    :cond_2
    new-instance v0, Ljava/io/File;

    const-string v1, "/sdcard"

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->isDirectory()Z

    move-result v0

    if-eqz v0, :cond_3

    invoke-virtual {v11, v1}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_3

    .line 1129
    invoke-virtual {v11, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 1130
    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v12, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 1133
    :cond_3
    nop

    .line 1134
    const/4 v7, 0x0

    const/4 v13, 0x0

    :goto_1
    invoke-virtual {v11}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-ge v13, v0, :cond_5

    invoke-virtual {v8}, Ljava/util/LinkedHashMap;->size()I

    move-result v0

    const/16 v1, 0xf0

    if-ge v0, v1, :cond_5

    .line 1135
    new-instance v1, Ljava/io/File;

    invoke-virtual {v11, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-direct {v1, v0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    const/4 v2, 0x0

    invoke-virtual {v12, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v3

    move-object v0, p0

    move-object v4, v8

    move-object v5, v9

    move-object v6, v10

    invoke-direct/range {v0 .. v7}, Lio/github/ybshayu/ns/ui/page/WallpaperPage;->walk(Ljava/io/File;IILjava/util/LinkedHashMap;Ljava/util/Set;Ljava/lang/String;I)I

    move-result v7

    .line 1136
    const/16 v0, 0x1770

    if-lt v7, v0, :cond_4

    goto :goto_2

    .line 1134
    :cond_4
    add-int/lit8 v13, v13, 0x1

    goto :goto_1

    .line 1138
    :cond_5
    :goto_2
    new-instance v0, Ljava/util/ArrayList;

    invoke-virtual {v8}, Ljava/util/LinkedHashMap;->values()Ljava/util/Collection;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    return-object v0
.end method

.method private showPicker()V
    .locals 31

    .line 718
    move-object/from16 v0, p0

    invoke-virtual/range {p0 .. p0}, Lio/github/ybshayu/ns/ui/page/WallpaperPage;->getContext()Landroid/content/Context;

    move-result-object v1

    .line 719
    iget-object v2, v0, Lio/github/ybshayu/ns/ui/page/WallpaperPage;->picker:Landroid/widget/FrameLayout;

    const/4 v3, 0x0

    if-eqz v2, :cond_0

    .line 720
    invoke-virtual {v2, v3}, Landroid/widget/FrameLayout;->setVisibility(I)V

    .line 721
    return-void

    .line 723
    :cond_0
    invoke-static {v1}, Lio/github/ybshayu/ns/ui/Ui;->frame(Landroid/content/Context;)Landroid/widget/FrameLayout;

    move-result-object v2

    iput-object v2, v0, Lio/github/ybshayu/ns/ui/page/WallpaperPage;->picker:Landroid/widget/FrameLayout;

    .line 724
    const v4, -0xdf7f4ee

    invoke-virtual {v2, v4}, Landroid/widget/FrameLayout;->setBackgroundColor(I)V

    .line 728
    iget-object v2, v0, Lio/github/ybshayu/ns/ui/page/WallpaperPage;->picker:Landroid/widget/FrameLayout;

    const/16 v4, 0x50

    const/16 v5, 0x74

    const/16 v6, 0x1c

    invoke-virtual {v2, v6, v4, v6, v5}, Landroid/widget/FrameLayout;->setPadding(IIII)V

    .line 730
    invoke-static {v1}, Lio/github/ybshayu/ns/ui/Ui;->col(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v2

    .line 731
    iget-object v4, v0, Lio/github/ybshayu/ns/ui/page/WallpaperPage;->picker:Landroid/widget/FrameLayout;

    new-instance v5, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v6, -0x1

    invoke-direct {v5, v6, v6}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v4, v2, v5}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 735
    invoke-static {v1}, Lio/github/ybshayu/ns/ui/Ui;->row(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v4

    .line 736
    const/16 v5, 0x10

    invoke-virtual {v4, v5}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 737
    const-string v7, "\u8fd4\u56de\u4e0a\u7ea7"

    const/high16 v8, 0x41600000    # 14.0f

    const v9, -0xd0a07

    invoke-static {v1, v7, v8, v9, v3}, Lio/github/ybshayu/ns/ui/Ui;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v7

    .line 738
    const/high16 v10, 0x41400000    # 12.0f

    const v11, 0xfffffff

    const v12, 0x28ffffff

    invoke-static {v10, v11, v12}, Lio/github/ybshayu/ns/ui/Ui;->glass(FII)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v13

    invoke-virtual {v7, v13}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 739
    const/16 v13, 0xe

    const/16 v14, 0x8

    invoke-virtual {v7, v13, v14, v13, v14}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 740
    new-instance v15, Lio/github/ybshayu/ns/ui/page/WallpaperPage$14;

    invoke-direct {v15, v0}, Lio/github/ybshayu/ns/ui/page/WallpaperPage$14;-><init>(Lio/github/ybshayu/ns/ui/page/WallpaperPage;)V

    invoke-virtual {v7, v15}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 746
    invoke-virtual {v4, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 748
    const-string v7, ""

    const/high16 v15, 0x41700000    # 15.0f

    const/4 v5, 0x1

    invoke-static {v1, v7, v15, v9, v5}, Lio/github/ybshayu/ns/ui/Ui;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v7

    iput-object v7, v0, Lio/github/ybshayu/ns/ui/page/WallpaperPage;->pickerPath:Landroid/widget/TextView;

    .line 749
    invoke-virtual {v7, v5}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 750
    iget-object v7, v0, Lio/github/ybshayu/ns/ui/page/WallpaperPage;->pickerPath:Landroid/widget/TextView;

    sget-object v15, Landroid/text/TextUtils$TruncateAt;->START:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v7, v15}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 751
    iget-object v7, v0, Lio/github/ybshayu/ns/ui/page/WallpaperPage;->pickerPath:Landroid/widget/TextView;

    const/16 v16, 0x0

    const/16 v17, -0x2

    const/high16 v18, 0x3f800000    # 1.0f

    const/16 v19, 0x10

    const/16 v20, 0x0

    const/16 v21, 0x0

    const/16 v22, 0x0

    invoke-static/range {v16 .. v22}, Lio/github/ybshayu/ns/ui/Ui;->lpm(IIFIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v15

    invoke-virtual {v4, v7, v15}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 753
    const-string v7, "\u5173\u95ed"

    invoke-static {v1, v7, v8, v9, v3}, Lio/github/ybshayu/ns/ui/Ui;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v7

    .line 754
    invoke-static {v10, v11, v12}, Lio/github/ybshayu/ns/ui/Ui;->glass(FII)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v11

    invoke-virtual {v7, v11}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 755
    invoke-virtual {v7, v13, v14, v13, v14}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 756
    new-instance v11, Lio/github/ybshayu/ns/ui/page/WallpaperPage$15;

    invoke-direct {v11, v0}, Lio/github/ybshayu/ns/ui/page/WallpaperPage$15;-><init>(Lio/github/ybshayu/ns/ui/page/WallpaperPage;)V

    invoke-virtual {v7, v11}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 761
    invoke-virtual {v4, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 762
    const/4 v7, -0x2

    invoke-static {v6, v7}, Lio/github/ybshayu/ns/ui/Ui;->lp(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v11

    invoke-virtual {v2, v4, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 765
    invoke-static {v1}, Lio/github/ybshayu/ns/ui/Ui;->row(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v4

    .line 767
    const-string v11, "\u81ea\u52a8\u626b\u63cf U \u76d8/\u8f66\u673a"

    invoke-static {v1, v11, v10, v9, v5}, Lio/github/ybshayu/ns/ui/Ui;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v11

    .line 768
    const v12, 0x334da3ff

    const v14, 0x4479c000    # 999.0f

    const v15, -0xb25c01

    invoke-static {v14, v12, v15}, Lio/github/ybshayu/ns/ui/Ui;->glass(FII)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v12

    invoke-virtual {v11, v12}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 769
    const/4 v12, 0x7

    invoke-virtual {v11, v13, v12, v13, v12}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 770
    new-instance v15, Lio/github/ybshayu/ns/ui/page/WallpaperPage$16;

    invoke-direct {v15, v0}, Lio/github/ybshayu/ns/ui/page/WallpaperPage$16;-><init>(Lio/github/ybshayu/ns/ui/page/WallpaperPage;)V

    invoke-virtual {v11, v15}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 775
    const/16 v18, -0x2

    const/16 v19, 0x0

    const/16 v22, 0xa

    const/16 v23, 0x0

    invoke-static/range {v17 .. v23}, Lio/github/ybshayu/ns/ui/Ui;->lpm(IIFIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v15

    invoke-virtual {v4, v11, v15}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 776
    const/4 v11, 0x5

    new-array v15, v11, [[Ljava/lang/String;

    const/4 v8, 0x2

    new-array v6, v8, [Ljava/lang/String;

    const-string v19, "\u76f8\u518c"

    aput-object v19, v6, v3

    const-string v7, "/sdcard/Pictures"

    aput-object v7, v6, v5

    aput-object v6, v15, v3

    new-array v6, v8, [Ljava/lang/String;

    const-string v20, "\u76f8\u673a"

    aput-object v20, v6, v3

    const-string v20, "/sdcard/DCIM"

    aput-object v20, v6, v5

    aput-object v6, v15, v5

    new-array v6, v8, [Ljava/lang/String;

    const-string v20, "\u4e0b\u8f7d"

    aput-object v20, v6, v3

    const-string v20, "/sdcard/Download"

    aput-object v20, v6, v5

    aput-object v6, v15, v8

    const/4 v6, 0x3

    new-array v12, v8, [Ljava/lang/String;

    const-string v21, "\u5b58\u50a8\u6839\u76ee\u5f55"

    aput-object v21, v12, v3

    const-string v13, "/sdcard"

    aput-object v13, v12, v5

    aput-object v12, v15, v6

    const/4 v6, 0x4

    new-array v8, v8, [Ljava/lang/String;

    const-string v12, "U \u76d8"

    aput-object v12, v8, v3

    .line 781
    invoke-static {}, Lio/github/ybshayu/ns/ui/page/WallpaperPage;->udiskRoot()Ljava/lang/String;

    move-result-object v12

    aput-object v12, v8, v5

    aput-object v8, v15, v6

    .line 783
    const/4 v6, 0x0

    :goto_0
    if-ge v6, v11, :cond_3

    aget-object v8, v15, v6

    .line 784
    aget-object v12, v8, v5

    if-eqz v12, :cond_2

    new-instance v12, Ljava/io/File;

    aget-object v11, v8, v5

    invoke-direct {v12, v11}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v12}, Ljava/io/File;->isDirectory()Z

    move-result v11

    if-nez v11, :cond_1

    const/16 v12, 0xe

    goto :goto_1

    .line 785
    :cond_1
    aget-object v11, v8, v5

    .line 786
    aget-object v8, v8, v3

    invoke-static {v1, v8, v10, v9, v3}, Lio/github/ybshayu/ns/ui/Ui;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v8

    .line 787
    const v12, 0x14ffffff

    const v10, 0x1affffff

    invoke-static {v14, v12, v10}, Lio/github/ybshayu/ns/ui/Ui;->glass(FII)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v10

    invoke-virtual {v8, v10}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 788
    const/4 v10, 0x7

    const/16 v12, 0xe

    invoke-virtual {v8, v12, v10, v12, v10}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 789
    new-instance v10, Lio/github/ybshayu/ns/ui/page/WallpaperPage$17;

    invoke-direct {v10, v0, v11}, Lio/github/ybshayu/ns/ui/page/WallpaperPage$17;-><init>(Lio/github/ybshayu/ns/ui/page/WallpaperPage;Ljava/lang/String;)V

    invoke-virtual {v8, v10}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 794
    const/16 v24, -0x2

    const/16 v25, -0x2

    const/16 v26, 0x0

    const/16 v27, 0x0

    const/16 v28, 0x0

    const/16 v29, 0xa

    const/16 v30, 0x0

    invoke-static/range {v24 .. v30}, Lio/github/ybshayu/ns/ui/Ui;->lpm(IIFIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v10

    invoke-virtual {v4, v8, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    goto :goto_1

    .line 784
    :cond_2
    const/16 v12, 0xe

    .line 783
    :goto_1
    add-int/lit8 v6, v6, 0x1

    const/high16 v10, 0x41400000    # 12.0f

    const/4 v11, 0x5

    goto :goto_0

    .line 796
    :cond_3
    const/16 v24, -0x1

    const/16 v25, -0x2

    const/16 v26, 0x0

    const/16 v27, 0x0

    const/16 v28, 0xc

    const/16 v29, 0x0

    const/16 v30, 0x0

    invoke-static/range {v24 .. v30}, Lio/github/ybshayu/ns/ui/Ui;->lpm(IIFIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v6

    invoke-virtual {v2, v4, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 799
    new-instance v4, Landroid/widget/ScrollView;

    invoke-direct {v4, v1}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    .line 800
    invoke-virtual {v4, v3}, Landroid/widget/ScrollView;->setVerticalScrollBarEnabled(Z)V

    .line 801
    invoke-static {v1}, Lio/github/ybshayu/ns/ui/Ui;->col(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v6

    iput-object v6, v0, Lio/github/ybshayu/ns/ui/page/WallpaperPage;->pickerList:Landroid/widget/LinearLayout;

    .line 803
    const/16 v8, 0x1a

    invoke-virtual {v6, v3, v3, v3, v8}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 804
    iget-object v6, v0, Lio/github/ybshayu/ns/ui/page/WallpaperPage;->pickerList:Landroid/widget/LinearLayout;

    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v10, -0x2

    const/4 v11, -0x1

    invoke-direct {v8, v11, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v4, v6, v8}, Landroid/widget/ScrollView;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 806
    const/16 v20, -0x1

    const/16 v21, 0x0

    const/high16 v22, 0x3f800000    # 1.0f

    const/16 v23, 0x0

    const/16 v24, 0x0

    const/16 v25, 0x0

    const/16 v26, 0x0

    invoke-static/range {v20 .. v26}, Lio/github/ybshayu/ns/ui/Ui;->lpm(IIFIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v6

    invoke-virtual {v2, v4, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 809
    invoke-static {v1}, Lio/github/ybshayu/ns/ui/Ui;->row(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v4

    .line 810
    const/16 v6, 0x10

    invoke-virtual {v4, v6}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 811
    const-string v6, "\u5df2\u9009 0 \u5f20"

    const/high16 v8, 0x41600000    # 14.0f

    invoke-static {v1, v6, v8, v9, v5}, Lio/github/ybshayu/ns/ui/Ui;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v6

    iput-object v6, v0, Lio/github/ybshayu/ns/ui/page/WallpaperPage;->pickedCount:Landroid/widget/TextView;

    .line 812
    const/high16 v8, 0x3f800000    # 1.0f

    const/4 v10, -0x2

    invoke-static {v3, v10, v8}, Lio/github/ybshayu/ns/ui/Ui;->lp(IIF)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v3

    invoke-virtual {v4, v6, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 813
    const-string v3, "\u52a0\u5165\u58c1\u7eb8\u5217\u8868"

    const/high16 v6, 0x41700000    # 15.0f

    invoke-static {v1, v3, v6, v9, v5}, Lio/github/ybshayu/ns/ui/Ui;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v1

    .line 814
    const/high16 v3, 0x41500000    # 13.0f

    const v5, 0x3d4da3ff

    const v6, -0xb25c01

    invoke-static {v3, v5, v6}, Lio/github/ybshayu/ns/ui/Ui;->glass(FII)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v3

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 815
    const/16 v3, 0x18

    const/16 v5, 0xb

    invoke-virtual {v1, v3, v5, v3, v5}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 816
    new-instance v3, Lio/github/ybshayu/ns/ui/page/WallpaperPage$18;

    invoke-direct {v3, v0}, Lio/github/ybshayu/ns/ui/page/WallpaperPage$18;-><init>(Lio/github/ybshayu/ns/ui/page/WallpaperPage;)V

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 821
    invoke-virtual {v4, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 822
    const/16 v19, -0x1

    const/16 v20, -0x2

    const/16 v21, 0x0

    const/16 v22, 0x0

    const/16 v23, 0xc

    invoke-static/range {v19 .. v25}, Lio/github/ybshayu/ns/ui/Ui;->lpm(IIFIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v1

    invoke-virtual {v2, v4, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 824
    iget-object v1, v0, Lio/github/ybshayu/ns/ui/page/WallpaperPage;->picker:Landroid/widget/FrameLayout;

    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v3, -0x1

    invoke-direct {v2, v3, v3}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1, v2}, Lio/github/ybshayu/ns/ui/page/WallpaperPage;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 827
    new-instance v1, Ljava/io/File;

    invoke-direct {v1, v7}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 828
    invoke-virtual {v1}, Ljava/io/File;->isDirectory()Z

    move-result v1

    if-nez v1, :cond_4

    new-instance v1, Ljava/io/File;

    invoke-direct {v1, v13}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 830
    :cond_4
    invoke-direct/range {p0 .. p0}, Lio/github/ybshayu/ns/ui/page/WallpaperPage;->startAutoScan()V

    .line 831
    return-void
.end method

.method private showScanResults(Ljava/util/List;)V
    .locals 17
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lio/github/ybshayu/ns/ui/page/WallpaperPage$ScanItem;",
            ">;)V"
        }
    .end annotation

    .line 1027
    move-object/from16 v0, p0

    iget-object v1, v0, Lio/github/ybshayu/ns/ui/page/WallpaperPage;->pickerList:Landroid/widget/LinearLayout;

    if-nez v1, :cond_0

    return-void

    .line 1028
    :cond_0
    invoke-virtual {v1}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 1029
    invoke-virtual/range {p0 .. p0}, Lio/github/ybshayu/ns/ui/page/WallpaperPage;->getContext()Landroid/content/Context;

    move-result-object v1

    .line 1030
    invoke-interface/range {p1 .. p1}, Ljava/util/List;->isEmpty()Z

    move-result v2

    const/4 v3, 0x0

    if-eqz v2, :cond_1

    .line 1031
    iget-object v2, v0, Lio/github/ybshayu/ns/ui/page/WallpaperPage;->pickerPath:Landroid/widget/TextView;

    const-string v4, "\u81ea\u52a8\u626b\u63cf\uff1a\u6ca1\u6709\u627e\u5230\u7b26\u5408\u8981\u6c42\u7684\u56fe\u7247"

    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1032
    const/high16 v2, 0x41500000    # 13.0f

    const v4, -0xd0a07

    const-string v5, "\u6ca1\u6709\u627e\u5230\u7b26\u5408\u8981\u6c42\u7684\u56fe\u7247\u3002\n\u8981\u6c42\uff1a\u6a2a\u5c4f\u3001\u5206\u8fa8\u7387 \u2265 1280\u00d7720\uff1b\u652f\u6301 jpg / png / bmp / webp\u3002\n\u4e5f\u53ef\u4ee5\u70b9\u4e0a\u9762\u7684\u300c\u76f8\u518c / \u4e0b\u8f7d / U \u76d8\u300d\u624b\u52a8\u6d4f\u89c8\u3002"

    invoke-static {v1, v5, v2, v4, v3}, Lio/github/ybshayu/ns/ui/Ui;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v1

    .line 1036
    const v2, 0x3f333333    # 0.7f

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setAlpha(F)V

    .line 1037
    const/4 v2, 0x0

    const v3, 0x3fcccccd    # 1.6f

    invoke-virtual {v1, v2, v3}, Landroid/widget/TextView;->setLineSpacing(FF)V

    .line 1038
    iget-object v2, v0, Lio/github/ybshayu/ns/ui/page/WallpaperPage;->pickerList:Landroid/widget/LinearLayout;

    const/4 v3, -0x1

    const/4 v4, -0x2

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/16 v7, 0x12

    const/4 v8, 0x0

    const/4 v9, 0x0

    invoke-static/range {v3 .. v9}, Lio/github/ybshayu/ns/ui/Ui;->lpm(IIFIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v3

    invoke-virtual {v2, v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1040
    return-void

    .line 1042
    :cond_1
    iget-object v2, v0, Lio/github/ybshayu/ns/ui/page/WallpaperPage;->pickerPath:Landroid/widget/TextView;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "\u626b\u63cf\u5230 "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-interface/range {p1 .. p1}, Ljava/util/List;->size()I

    move-result v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v5, " \u5f20 \u00b7 \u70b9\u9009\u540e\u52a0\u5165"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1044
    const/4 v2, 0x4

    .line 1045
    const/4 v4, 0x0

    :goto_0
    invoke-interface/range {p1 .. p1}, Ljava/util/List;->size()I

    move-result v5

    if-ge v4, v5, :cond_6

    .line 1046
    invoke-static {v1}, Lio/github/ybshayu/ns/ui/Ui;->row(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v5

    .line 1047
    const/4 v6, 0x0

    :goto_1
    if-ge v6, v2, :cond_5

    .line 1048
    add-int v7, v4, v6

    .line 1049
    invoke-interface/range {p1 .. p1}, Ljava/util/List;->size()I

    move-result v8

    const/16 v9, 0xa

    if-ge v7, v8, :cond_3

    .line 1050
    move-object/from16 v8, p1

    invoke-interface {v8, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lio/github/ybshayu/ns/ui/page/WallpaperPage$ScanItem;

    invoke-direct {v0, v1, v7}, Lio/github/ybshayu/ns/ui/page/WallpaperPage;->scanCell(Landroid/content/Context;Lio/github/ybshayu/ns/ui/page/WallpaperPage$ScanItem;)Landroid/view/View;

    move-result-object v7

    const/4 v10, 0x0

    const/4 v11, -0x2

    const/high16 v12, 0x3f800000    # 1.0f

    .line 1051
    if-nez v6, :cond_2

    const/4 v13, 0x0

    goto :goto_2

    :cond_2
    const/16 v13, 0xa

    :goto_2
    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v16, 0xa

    invoke-static/range {v10 .. v16}, Lio/github/ybshayu/ns/ui/Ui;->lpm(IIFIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v9

    .line 1050
    invoke-virtual {v5, v7, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    goto :goto_4

    .line 1053
    :cond_3
    move-object/from16 v8, p1

    invoke-static {v1}, Lio/github/ybshayu/ns/ui/Ui;->spacer(Landroid/content/Context;)Landroid/view/View;

    move-result-object v7

    const/4 v10, 0x0

    const/4 v11, 0x1

    const/high16 v12, 0x3f800000    # 1.0f

    .line 1054
    if-nez v6, :cond_4

    const/4 v13, 0x0

    goto :goto_3

    :cond_4
    const/16 v13, 0xa

    :goto_3
    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v16, 0xa

    invoke-static/range {v10 .. v16}, Lio/github/ybshayu/ns/ui/Ui;->lpm(IIFIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v9

    .line 1053
    invoke-virtual {v5, v7, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1047
    :goto_4
    add-int/lit8 v6, v6, 0x1

    goto :goto_1

    .line 1057
    :cond_5
    move-object/from16 v8, p1

    iget-object v6, v0, Lio/github/ybshayu/ns/ui/page/WallpaperPage;->pickerList:Landroid/widget/LinearLayout;

    const/4 v7, -0x1

    const/4 v9, -0x2

    invoke-static {v7, v9}, Lio/github/ybshayu/ns/ui/Ui;->lp(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v7

    invoke-virtual {v6, v5, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1045
    add-int/lit8 v4, v4, 0x4

    goto :goto_0

    .line 1059
    :cond_6
    return-void
.end method

.method private slotLabel(Z)Ljava/lang/String;
    .locals 3

    .line 311
    iget-object v0, p0, Lio/github/ybshayu/ns/ui/page/WallpaperPage;->prefs:Lio/github/ybshayu/ns/data/Prefs;

    invoke-virtual {v0, p1}, Lio/github/ybshayu/ns/data/Prefs;->getWallpaperImage(Z)Ljava/lang/String;

    move-result-object v0

    .line 312
    if-eqz v0, :cond_0

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    if-lez v1, :cond_0

    .line 313
    new-instance p1, Ljava/io/File;

    invoke-direct {p1, v0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 315
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u9884\u8bbe \u00b7 "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v1, Lio/github/ybshayu/ns/ui/WallpaperView;->NAMES:[Ljava/lang/String;

    iget-object v2, p0, Lio/github/ybshayu/ns/ui/page/WallpaperPage;->prefs:Lio/github/ybshayu/ns/data/Prefs;

    invoke-virtual {v2, p1}, Lio/github/ybshayu/ns/data/Prefs;->getWallpaperPreset(Z)I

    move-result p1

    aget-object p1, v1, p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method private startAutoScan()V
    .locals 10

    .line 1002
    iget v0, p0, Lio/github/ybshayu/ns/ui/page/WallpaperPage;->scanToken:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lio/github/ybshayu/ns/ui/page/WallpaperPage;->scanToken:I

    .line 1003
    const/4 v1, 0x0

    iput-object v1, p0, Lio/github/ybshayu/ns/ui/page/WallpaperPage;->pickerDir:Ljava/io/File;

    .line 1004
    iget-object v1, p0, Lio/github/ybshayu/ns/ui/page/WallpaperPage;->pickerPath:Landroid/widget/TextView;

    if-eqz v1, :cond_0

    const-string v2, "\u81ea\u52a8\u626b\u63cf\uff1aU \u76d8 + \u8f66\u673a"

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1005
    :cond_0
    iget-object v1, p0, Lio/github/ybshayu/ns/ui/page/WallpaperPage;->pickerList:Landroid/widget/LinearLayout;

    if-nez v1, :cond_1

    return-void

    .line 1006
    :cond_1
    invoke-virtual {v1}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 1007
    invoke-virtual {p0}, Lio/github/ybshayu/ns/ui/page/WallpaperPage;->getContext()Landroid/content/Context;

    move-result-object v1

    .line 1008
    const/high16 v2, 0x41500000    # 13.0f

    const v3, -0xd0a07

    const/4 v4, 0x0

    const-string v5, "\u6b63\u5728\u626b\u63cf U \u76d8\u548c\u8f66\u673a\u4e0a\u7684\u58c1\u7eb8\u2026"

    invoke-static {v1, v5, v2, v3, v4}, Lio/github/ybshayu/ns/ui/Ui;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v1

    .line 1009
    const v2, 0x3f333333    # 0.7f

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setAlpha(F)V

    .line 1010
    iget-object v2, p0, Lio/github/ybshayu/ns/ui/page/WallpaperPage;->pickerList:Landroid/widget/LinearLayout;

    const/4 v3, -0x1

    const/4 v4, -0x2

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/16 v7, 0x12

    const/4 v8, 0x0

    const/4 v9, 0x0

    invoke-static/range {v3 .. v9}, Lio/github/ybshayu/ns/ui/Ui;->lpm(IIFIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v3

    invoke-virtual {v2, v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1013
    new-instance v1, Ljava/lang/Thread;

    new-instance v2, Lio/github/ybshayu/ns/ui/page/WallpaperPage$23;

    invoke-direct {v2, p0, v0}, Lio/github/ybshayu/ns/ui/page/WallpaperPage$23;-><init>(Lio/github/ybshayu/ns/ui/page/WallpaperPage;I)V

    const-string v0, "wp-scan"

    invoke-direct {v1, v2, v0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 1023
    invoke-virtual {v1}, Ljava/lang/Thread;->start()V

    .line 1024
    return-void
.end method

.method private toLocal(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    .line 666
    if-eqz p1, :cond_2

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 667
    :cond_0
    invoke-virtual {p0}, Lio/github/ybshayu/ns/ui/page/WallpaperPage;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0, p1}, Lio/github/ybshayu/ns/data/WallpaperStore;->isManaged(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1

    return-object p1

    .line 668
    :cond_1
    invoke-virtual {p0}, Lio/github/ybshayu/ns/ui/page/WallpaperPage;->getContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "pick"

    invoke-static {v0, p1, v1}, Lio/github/ybshayu/ns/data/WallpaperStore;->importImage(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 666
    :cond_2
    :goto_0
    const/4 p1, 0x0

    return-object p1
.end method

.method static udiskRoot()Ljava/lang/String;
    .locals 5

    .line 835
    const/4 v0, 0x5

    new-array v1, v0, [Ljava/lang/String;

    const-string v2, "/storage/udisk"

    const/4 v3, 0x0

    aput-object v2, v1, v3

    const-string v2, "/mnt/usb"

    const/4 v4, 0x1

    aput-object v2, v1, v4

    const/4 v2, 0x2

    const-string v4, "/storage/usb0"

    aput-object v4, v1, v2

    const/4 v2, 0x3

    const-string v4, "/mnt/usb_storage"

    aput-object v4, v1, v2

    const/4 v2, 0x4

    const-string v4, "/storage/usbhost"

    aput-object v4, v1, v2

    .line 837
    nop

    :goto_0
    if-ge v3, v0, :cond_1

    aget-object v2, v1, v3

    .line 838
    new-instance v4, Ljava/io/File;

    invoke-direct {v4, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4}, Ljava/io/File;->isDirectory()Z

    move-result v4

    if-eqz v4, :cond_0

    return-object v2

    .line 837
    :cond_0
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 840
    :cond_1
    const/4 v0, 0x0

    return-object v0
.end method

.method private walk(Ljava/io/File;IILjava/util/LinkedHashMap;Ljava/util/Set;Ljava/lang/String;I)I
    .locals 19
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/io/File;",
            "II",
            "Ljava/util/LinkedHashMap<",
            "Ljava/lang/String;",
            "Lio/github/ybshayu/ns/ui/page/WallpaperPage$ScanItem;",
            ">;",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/lang/String;",
            "I)I"
        }
    .end annotation

    .line 1144
    move/from16 v1, p2

    move-object/from16 v10, p6

    move/from16 v2, p7

    if-eqz p1, :cond_11

    invoke-virtual/range {p1 .. p1}, Ljava/io/File;->isDirectory()Z

    move-result v0

    if-eqz v0, :cond_11

    move/from16 v11, p3

    if-gt v1, v11, :cond_11

    const/16 v12, 0x1770

    if-ge v2, v12, :cond_11

    .line 1145
    invoke-virtual/range {p4 .. p4}, Ljava/util/LinkedHashMap;->size()I

    move-result v0

    const/16 v13, 0xf0

    if-lt v0, v13, :cond_0

    goto/16 :goto_6

    .line 1150
    :cond_0
    :try_start_0
    invoke-virtual/range {p1 .. p1}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v14
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    .line 1153
    nop

    .line 1154
    if-nez v14, :cond_1

    return v2

    .line 1156
    :cond_1
    array-length v15, v14

    const/16 v16, 0x0

    move v9, v2

    const/4 v8, 0x0

    :goto_0
    if-ge v8, v15, :cond_10

    aget-object v3, v14, v8

    .line 1157
    if-ge v9, v12, :cond_10

    invoke-virtual/range {p4 .. p4}, Ljava/util/LinkedHashMap;->size()I

    move-result v0

    if-lt v0, v13, :cond_2

    goto/16 :goto_5

    .line 1158
    :cond_2
    invoke-virtual {v3}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v0

    .line 1159
    const-string v2, "."

    invoke-virtual {v0, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_3

    move/from16 v17, v8

    goto :goto_1

    .line 1160
    :cond_3
    invoke-virtual {v3}, Ljava/io/File;->isDirectory()Z

    move-result v2

    const/4 v4, 0x1

    if-eqz v2, :cond_7

    .line 1161
    const-string v2, "Android"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_6

    const-string v2, "LOST.DIR"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_6

    .line 1162
    const-string v2, "System Volume Information"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_5

    .line 1163
    const-string v2, "nisalog"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_4

    .line 1164
    move/from16 v17, v8

    goto :goto_1

    .line 1166
    :cond_4
    add-int/2addr v4, v1

    move-object/from16 v2, p0

    move/from16 v5, p3

    move-object/from16 v6, p4

    move-object/from16 v7, p5

    move/from16 v17, v8

    move-object/from16 v8, p6

    invoke-direct/range {v2 .. v9}, Lio/github/ybshayu/ns/ui/page/WallpaperPage;->walk(Ljava/io/File;IILjava/util/LinkedHashMap;Ljava/util/Set;Ljava/lang/String;I)I

    move-result v0

    .line 1167
    move-object/from16 v3, p4

    move-object/from16 v2, p5

    move v9, v0

    goto/16 :goto_4

    .line 1162
    :cond_5
    move/from16 v17, v8

    goto :goto_1

    .line 1161
    :cond_6
    move/from16 v17, v8

    .line 1156
    :goto_1
    move-object/from16 v3, p4

    move-object/from16 v2, p5

    goto/16 :goto_4

    .line 1169
    :cond_7
    move/from16 v17, v8

    add-int/lit8 v9, v9, 0x1

    .line 1170
    invoke-static {v0}, Lio/github/ybshayu/ns/ui/page/WallpaperPage;->isImage(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_8

    move-object/from16 v3, p4

    move-object/from16 v2, p5

    goto/16 :goto_4

    .line 1174
    :cond_8
    :try_start_1
    invoke-virtual {v3}, Ljava/io/File;->getCanonicalPath()Ljava/lang/String;

    move-result-object v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 1177
    goto :goto_2

    .line 1175
    :catchall_0
    move-exception v0

    .line 1176
    invoke-virtual {v3}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v0

    .line 1178
    :goto_2
    move-object/from16 v2, p5

    invoke-interface {v2, v0}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_9

    move-object/from16 v3, p4

    goto :goto_4

    .line 1179
    :cond_9
    invoke-virtual/range {p0 .. p0}, Lio/github/ybshayu/ns/ui/page/WallpaperPage;->getContext()Landroid/content/Context;

    move-result-object v5

    invoke-static {v5, v0}, Lio/github/ybshayu/ns/data/WallpaperStore;->isManaged(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_a

    move-object/from16 v3, p4

    goto :goto_4

    .line 1180
    :cond_a
    invoke-virtual {v3}, Ljava/io/File;->length()J

    move-result-wide v5

    .line 1181
    const-wide/16 v7, 0x0

    cmp-long v18, v5, v7

    if-lez v18, :cond_f

    const-wide/32 v7, 0x1e00000

    cmp-long v18, v5, v7

    if-lez v18, :cond_b

    move-object/from16 v3, p4

    goto :goto_4

    .line 1183
    :cond_b
    new-instance v5, Landroid/graphics/BitmapFactory$Options;

    invoke-direct {v5}, Landroid/graphics/BitmapFactory$Options;-><init>()V

    .line 1184
    iput-boolean v4, v5, Landroid/graphics/BitmapFactory$Options;->inJustDecodeBounds:Z

    .line 1186
    :try_start_2
    invoke-static {v0, v5}, Landroid/graphics/BitmapFactory;->decodeFile(Ljava/lang/String;Landroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 1189
    nop

    .line 1190
    iget v6, v5, Landroid/graphics/BitmapFactory$Options;->outWidth:I

    iget v5, v5, Landroid/graphics/BitmapFactory$Options;->outHeight:I

    .line 1191
    const/16 v7, 0x500

    if-lt v6, v7, :cond_e

    const/16 v7, 0x2d0

    if-lt v5, v7, :cond_e

    if-ge v6, v5, :cond_c

    move-object/from16 v3, p4

    goto :goto_4

    .line 1192
    :cond_c
    if-eqz v10, :cond_d

    invoke-virtual {v0, v10}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_d

    goto :goto_3

    :cond_d
    const/4 v4, 0x0

    .line 1193
    :goto_3
    new-instance v7, Lio/github/ybshayu/ns/ui/page/WallpaperPage$ScanItem;

    invoke-direct {v7, v3, v6, v5, v4}, Lio/github/ybshayu/ns/ui/page/WallpaperPage$ScanItem;-><init>(Ljava/io/File;IIZ)V

    move-object/from16 v3, p4

    invoke-virtual {v3, v0, v7}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_4

    .line 1191
    :cond_e
    move-object/from16 v3, p4

    goto :goto_4

    .line 1187
    :catchall_1
    move-exception v0

    move-object/from16 v3, p4

    .line 1188
    goto :goto_4

    .line 1181
    :cond_f
    move-object/from16 v3, p4

    .line 1156
    :goto_4
    add-int/lit8 v8, v17, 0x1

    goto/16 :goto_0

    .line 1195
    :cond_10
    :goto_5
    return v9

    .line 1151
    :catchall_2
    move-exception v0

    .line 1152
    return v2

    .line 1146
    :cond_11
    :goto_6
    return v2
.end method


# virtual methods
.method public bind(Lio/github/ybshayu/ns/data/Prefs;)V
    .locals 0

    .line 247
    iput-object p1, p0, Lio/github/ybshayu/ns/ui/page/WallpaperPage;->prefs:Lio/github/ybshayu/ns/data/Prefs;

    .line 248
    invoke-virtual {p0}, Lio/github/ybshayu/ns/ui/page/WallpaperPage;->rebuild()V

    .line 249
    invoke-direct {p0}, Lio/github/ybshayu/ns/ui/page/WallpaperPage;->migrateLegacyAsync()V

    .line 250
    return-void
.end method

.method public dismissOverlays()V
    .locals 2

    .line 242
    invoke-direct {p0}, Lio/github/ybshayu/ns/ui/page/WallpaperPage;->dismissDeleteOverlay()V

    .line 243
    iget-object v0, p0, Lio/github/ybshayu/ns/ui/page/WallpaperPage;->picker:Landroid/widget/FrameLayout;

    if-eqz v0, :cond_0

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->setVisibility(I)V

    .line 244
    :cond_0
    return-void
.end method

.method protected onDetachedFromWindow()V
    .locals 2

    .line 223
    invoke-super {p0}, Lio/github/ybshayu/ns/ui/page/Page;->onDetachedFromWindow()V

    .line 225
    :try_start_0
    iget-object v0, p0, Lio/github/ybshayu/ns/ui/page/WallpaperPage;->mediaWatcher:Landroid/content/BroadcastReceiver;

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lio/github/ybshayu/ns/ui/page/WallpaperPage;->getContext()Landroid/content/Context;

    move-result-object v0

    iget-object v1, p0, Lio/github/ybshayu/ns/ui/page/WallpaperPage;->mediaWatcher:Landroid/content/BroadcastReceiver;

    invoke-virtual {v0, v1}, Landroid/content/Context;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 227
    :cond_0
    goto :goto_0

    .line 226
    :catchall_0
    move-exception v0

    .line 228
    :goto_0
    const/4 v0, 0x0

    iput-object v0, p0, Lio/github/ybshayu/ns/ui/page/WallpaperPage;->mediaWatcher:Landroid/content/BroadcastReceiver;

    .line 229
    return-void
.end method

.method public openPickerForDebug()V
    .locals 0

    .line 237
    invoke-direct {p0}, Lio/github/ybshayu/ns/ui/page/WallpaperPage;->showPicker()V

    .line 238
    return-void
.end method

.method public rebuild()V
    .locals 17

    .line 277
    move-object/from16 v0, p0

    iget-object v1, v0, Lio/github/ybshayu/ns/ui/page/WallpaperPage;->prefs:Lio/github/ybshayu/ns/data/Prefs;

    if-nez v1, :cond_0

    return-void

    .line 278
    :cond_0
    invoke-virtual/range {p0 .. p0}, Lio/github/ybshayu/ns/ui/page/WallpaperPage;->getContext()Landroid/content/Context;

    move-result-object v1

    .line 281
    iget-object v2, v0, Lio/github/ybshayu/ns/ui/page/WallpaperPage;->modeRow:Landroid/widget/LinearLayout;

    invoke-virtual {v2}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 282
    iget-object v2, v0, Lio/github/ybshayu/ns/ui/page/WallpaperPage;->prefs:Lio/github/ybshayu/ns/data/Prefs;

    invoke-virtual {v2}, Lio/github/ybshayu/ns/data/Prefs;->getWallpaperMode()I

    move-result v2

    .line 283
    const/4 v3, 0x3

    new-array v4, v3, [Ljava/lang/String;

    const-string v5, "\u81ea\u52a8"

    const/4 v6, 0x0

    aput-object v5, v4, v6

    const-string v5, "\u767d\u5929"

    const/4 v7, 0x1

    aput-object v5, v4, v7

    const/4 v5, 0x2

    const-string v8, "\u591c\u95f4"

    aput-object v8, v4, v5

    .line 284
    const/4 v5, 0x0

    :goto_0
    if-ge v5, v3, :cond_5

    .line 285
    nop

    .line 286
    aget-object v8, v4, v5

    const/high16 v9, 0x41600000    # 14.0f

    const v10, -0xd0a07

    if-ne v2, v5, :cond_1

    const/4 v11, 0x1

    goto :goto_1

    :cond_1
    const/4 v11, 0x0

    :goto_1
    invoke-static {v1, v8, v9, v10, v11}, Lio/github/ybshayu/ns/ui/Ui;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v8

    .line 287
    const/high16 v9, 0x41500000    # 13.0f

    if-ne v2, v5, :cond_2

    const v10, 0x3d4da3ff

    goto :goto_2

    :cond_2
    const v10, 0x17ffffff

    .line 288
    :goto_2
    if-ne v2, v5, :cond_3

    const v11, -0xb25c01

    goto :goto_3

    :cond_3
    const v11, 0x1affffff

    .line 287
    :goto_3
    invoke-static {v9, v10, v11}, Lio/github/ybshayu/ns/ui/Ui;->glass(FII)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v9

    invoke-virtual {v8, v9}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 289
    const/16 v9, 0x14

    const/16 v10, 0xb

    invoke-virtual {v8, v9, v10, v9, v10}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 290
    new-instance v9, Lio/github/ybshayu/ns/ui/page/WallpaperPage$4;

    invoke-direct {v9, v0, v5}, Lio/github/ybshayu/ns/ui/page/WallpaperPage$4;-><init>(Lio/github/ybshayu/ns/ui/page/WallpaperPage;I)V

    invoke-virtual {v8, v9}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 297
    iget-object v9, v0, Lio/github/ybshayu/ns/ui/page/WallpaperPage;->modeRow:Landroid/widget/LinearLayout;

    const/4 v10, -0x2

    const/4 v11, -0x2

    const/4 v12, 0x0

    .line 298
    if-nez v5, :cond_4

    const/4 v13, 0x0

    goto :goto_4

    :cond_4
    const/16 v13, 0xa

    :goto_4
    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x0

    .line 297
    invoke-static/range {v10 .. v16}, Lio/github/ybshayu/ns/ui/Ui;->lpm(IIFIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v10

    invoke-virtual {v9, v8, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 284
    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    .line 301
    :cond_5
    iget-object v1, v0, Lio/github/ybshayu/ns/ui/page/WallpaperPage;->daySlotName:Landroid/widget/TextView;

    invoke-direct {v0, v6}, Lio/github/ybshayu/ns/ui/page/WallpaperPage;->slotLabel(Z)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 302
    iget-object v1, v0, Lio/github/ybshayu/ns/ui/page/WallpaperPage;->nightSlotName:Landroid/widget/TextView;

    invoke-direct {v0, v7}, Lio/github/ybshayu/ns/ui/page/WallpaperPage;->slotLabel(Z)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 304
    iget-object v1, v0, Lio/github/ybshayu/ns/ui/page/WallpaperPage;->dayThumbs:Landroid/widget/LinearLayout;

    sget-object v2, Lio/github/ybshayu/ns/ui/WallpaperView;->DAY_PRESETS:[I

    invoke-direct {v0, v1, v2, v6}, Lio/github/ybshayu/ns/ui/page/WallpaperPage;->fillPresets(Landroid/widget/LinearLayout;[IZ)V

    .line 305
    iget-object v1, v0, Lio/github/ybshayu/ns/ui/page/WallpaperPage;->nightThumbs:Landroid/widget/LinearLayout;

    sget-object v2, Lio/github/ybshayu/ns/ui/WallpaperView;->NIGHT_PRESETS:[I

    invoke-direct {v0, v1, v2, v7}, Lio/github/ybshayu/ns/ui/page/WallpaperPage;->fillPresets(Landroid/widget/LinearLayout;[IZ)V

    .line 306
    invoke-direct/range {p0 .. p0}, Lio/github/ybshayu/ns/ui/page/WallpaperPage;->fillMine()V

    .line 307
    return-void
.end method

.method public setListener(Lio/github/ybshayu/ns/ui/page/WallpaperPage$Listener;)V
    .locals 0

    .line 232
    iput-object p1, p0, Lio/github/ybshayu/ns/ui/page/WallpaperPage;->listener:Lio/github/ybshayu/ns/ui/page/WallpaperPage$Listener;

    .line 233
    return-void
.end method
