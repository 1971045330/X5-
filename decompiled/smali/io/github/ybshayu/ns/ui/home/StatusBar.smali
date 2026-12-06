.class public Lio/github/ybshayu/ns/ui/home/StatusBar;
.super Landroid/widget/FrameLayout;
.source "StatusBar.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lio/github/ybshayu/ns/ui/home/StatusBar$Listener;,
        Lio/github/ybshayu/ns/ui/home/StatusBar$Toggle;
    }
.end annotation


# static fields
.field private static final PIN:Ljava/lang/String; = "M12 21s7-6.2 7-11a7 7 0 1 0-14 0c0 4.8 7 11 7 11Z"

.field private static final SUN:Ljava/lang/String; = "M12 7.2a4.8 4.8 0 1 0 0 9.6 4.8 4.8 0 0 0 0-9.6ZM12 2v2.2M12 19.8V22M22 12h-2.2M4.2 12H2M19.1 4.9l-1.6 1.6M6.5 17.5l-1.6 1.6M19.1 19.1l-1.6-1.6M6.5 6.5 4.9 4.9"

.field public static final TOGGLE_BLUETOOTH:I = 0x2

.field public static final TOGGLE_HOTSPOT:I = 0x1

.field private static final TOGGLE_ICONS:[Ljava/lang/String;

.field private static final TOGGLE_NAMES:[Ljava/lang/String;

.field public static final TOGGLE_WIFI:I = 0x0

.field private static final WRAP:I = -0x2


# instance fields
.field private activePage:I

.field private final capsule:Landroid/widget/LinearLayout;

.field private final capsuleText:Landroid/widget/TextView;

.field private final clock:Landroid/widget/TextView;

.field private final date:Landroid/widget/TextView;

.field private final dayNightIcon:Lio/github/ybshayu/ns/ui/IconView;

.field private final icons:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lio/github/ybshayu/ns/ui/IconView;",
            ">;"
        }
    .end annotation
.end field

.field private lightMode:Z

.field private listener:Lio/github/ybshayu/ns/ui/home/StatusBar$Listener;

.field private final location:Landroid/widget/TextView;

.field private final navIcons:[Lio/github/ybshayu/ns/ui/IconView;

.field private night:Z

.field private final pinIcon:Lio/github/ybshayu/ns/ui/IconView;

.field private final separators:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Landroid/view/View;",
            ">;"
        }
    .end annotation
.end field

.field private final textViews:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Landroid/widget/TextView;",
            ">;"
        }
    .end annotation
.end field

.field private final toggles:[Lio/github/ybshayu/ns/ui/home/StatusBar$Toggle;

.field private final togglesPill:Landroid/widget/LinearLayout;


# direct methods
.method static constructor <clinit>()V
    .locals 6

    .line 51
    const/4 v0, 0x3

    new-array v1, v0, [Ljava/lang/String;

    const-string v2, "WiFi"

    const/4 v3, 0x0

    aput-object v2, v1, v3

    const-string v2, "\u70ed\u70b9"

    const/4 v4, 0x1

    aput-object v2, v1, v4

    const-string v2, "\u84dd\u7259"

    const/4 v5, 0x2

    aput-object v2, v1, v5

    sput-object v1, Lio/github/ybshayu/ns/ui/home/StatusBar;->TOGGLE_NAMES:[Ljava/lang/String;

    .line 52
    new-array v0, v0, [Ljava/lang/String;

    sget-object v1, Lio/github/ybshayu/ns/ui/IconPaths;->WIFI:Ljava/lang/String;

    aput-object v1, v0, v3

    sget-object v1, Lio/github/ybshayu/ns/ui/IconPaths;->HOTSPOT:Ljava/lang/String;

    aput-object v1, v0, v4

    const-string v1, "M7 8l10 8-5 4V4l5 4L7 16"

    aput-object v1, v0, v5

    sput-object v0, Lio/github/ybshayu/ns/ui/home/StatusBar;->TOGGLE_ICONS:[Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 26

    .line 87
    move-object/from16 v6, p0

    move-object/from16 v7, p1

    invoke-direct/range {p0 .. p1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 70
    const/4 v0, 0x3

    new-array v1, v0, [Lio/github/ybshayu/ns/ui/home/StatusBar$Toggle;

    iput-object v1, v6, Lio/github/ybshayu/ns/ui/home/StatusBar;->toggles:[Lio/github/ybshayu/ns/ui/home/StatusBar$Toggle;

    .line 72
    const/4 v1, 0x4

    new-array v2, v1, [Lio/github/ybshayu/ns/ui/IconView;

    iput-object v2, v6, Lio/github/ybshayu/ns/ui/home/StatusBar;->navIcons:[Lio/github/ybshayu/ns/ui/IconView;

    .line 76
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    iput-object v2, v6, Lio/github/ybshayu/ns/ui/home/StatusBar;->textViews:Ljava/util/ArrayList;

    .line 77
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    iput-object v2, v6, Lio/github/ybshayu/ns/ui/home/StatusBar;->icons:Ljava/util/ArrayList;

    .line 78
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    iput-object v2, v6, Lio/github/ybshayu/ns/ui/home/StatusBar;->separators:Ljava/util/ArrayList;

    .line 84
    const/16 v2, -0x63

    iput v2, v6, Lio/github/ybshayu/ns/ui/home/StatusBar;->activePage:I

    .line 88
    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v3, -0x1

    const/16 v4, 0x3c

    invoke-direct {v2, v3, v4}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v6, v2}, Lio/github/ybshayu/ns/ui/home/StatusBar;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 92
    const/16 v2, 0x20

    const/4 v8, 0x0

    invoke-virtual {v6, v2, v8, v2, v8}, Lio/github/ybshayu/ns/ui/home/StatusBar;->setPadding(IIII)V

    .line 100
    invoke-static/range {p1 .. p1}, Lio/github/ybshayu/ns/ui/Ui;->row(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v9

    .line 101
    const/16 v10, 0x10

    invoke-virtual {v9, v10}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 103
    new-array v2, v1, [Ljava/lang/String;

    const-string v3, "M10 20 L10 14 L14 14 L14 20 L19 20 L19 12 L22 12 L12 3 L2 12 L5 12 L5 20 Z"

    aput-object v3, v2, v8

    sget-object v3, Lio/github/ybshayu/ns/ui/IconPaths;->GRID_FILL:Ljava/lang/String;

    const/4 v11, 0x1

    aput-object v3, v2, v11

    sget-object v3, Lio/github/ybshayu/ns/ui/IconPaths;->IMG:Ljava/lang/String;

    const/4 v4, 0x2

    aput-object v3, v2, v4

    sget-object v3, Lio/github/ybshayu/ns/ui/IconPaths;->GEAR_FILL:Ljava/lang/String;

    aput-object v3, v2, v0

    .line 106
    new-array v3, v1, [Z

    fill-array-data v3, :array_0

    .line 107
    new-array v5, v1, [I

    fill-array-data v5, :array_1

    .line 108
    new-array v12, v1, [Ljava/lang/String;

    const-string v13, "\u9996\u9875"

    aput-object v13, v12, v8

    const-string v13, "\u5e94\u7528"

    aput-object v13, v12, v11

    const-string v13, "\u58c1\u7eb8"

    aput-object v13, v12, v4

    const-string v4, "\u8bbe\u7f6e"

    aput-object v4, v12, v0

    .line 109
    const/4 v0, 0x0

    :goto_0
    const v13, 0x3f733333    # 0.95f

    const v4, -0xd0a07

    const/16 v15, 0x11

    if-ge v0, v1, :cond_3

    .line 110
    nop

    .line 111
    aget v1, v5, v0

    .line 112
    invoke-static/range {p1 .. p1}, Lio/github/ybshayu/ns/ui/Ui;->frame(Landroid/content/Context;)Landroid/widget/FrameLayout;

    move-result-object v14

    .line 113
    aget-boolean v18, v3, v0

    if-eqz v18, :cond_0

    .line 114
    aget-object v8, v2, v0

    int-to-float v10, v1

    invoke-static {v7, v8, v10, v4}, Lio/github/ybshayu/ns/ui/Ui;->iconFill(Landroid/content/Context;Ljava/lang/String;FI)Lio/github/ybshayu/ns/ui/IconView;

    move-result-object v4

    goto :goto_1

    .line 115
    :cond_0
    aget-object v8, v2, v0

    int-to-float v10, v1

    invoke-static {v7, v8, v10, v4}, Lio/github/ybshayu/ns/ui/Ui;->icon(Landroid/content/Context;Ljava/lang/String;FI)Lio/github/ybshayu/ns/ui/IconView;

    move-result-object v4

    .line 116
    :goto_1
    invoke-virtual {v4, v13}, Lio/github/ybshayu/ns/ui/IconView;->setAlpha(F)V

    .line 117
    invoke-static {v1, v1, v15}, Lio/github/ybshayu/ns/ui/Ui;->flGravity(III)Landroid/widget/FrameLayout$LayoutParams;

    move-result-object v1

    invoke-virtual {v14, v4, v1}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 118
    aget-object v1, v12, v0

    invoke-virtual {v14, v1}, Landroid/widget/FrameLayout;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 119
    new-instance v1, Lio/github/ybshayu/ns/ui/home/StatusBar$1;

    invoke-direct {v1, v6, v12, v0}, Lio/github/ybshayu/ns/ui/home/StatusBar$1;-><init>(Lio/github/ybshayu/ns/ui/home/StatusBar;[Ljava/lang/String;I)V

    invoke-virtual {v14, v1}, Landroid/widget/FrameLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 133
    invoke-direct {v6, v14}, Lio/github/ybshayu/ns/ui/home/StatusBar;->addPressFeedback(Landroid/view/View;)V

    .line 134
    if-nez v0, :cond_1

    .line 135
    new-instance v1, Lio/github/ybshayu/ns/ui/home/StatusBar$2;

    invoke-direct {v1, v6}, Lio/github/ybshayu/ns/ui/home/StatusBar$2;-><init>(Lio/github/ybshayu/ns/ui/home/StatusBar;)V

    invoke-virtual {v14, v1}, Landroid/widget/FrameLayout;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V

    .line 142
    :cond_1
    iget-object v1, v6, Lio/github/ybshayu/ns/ui/home/StatusBar;->navIcons:[Lio/github/ybshayu/ns/ui/IconView;

    aput-object v4, v1, v0

    .line 143
    iget-object v1, v6, Lio/github/ybshayu/ns/ui/home/StatusBar;->icons:Ljava/util/ArrayList;

    invoke-virtual {v1, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 148
    const/16 v19, 0x34

    const/16 v20, 0x34

    const/16 v21, 0x0

    if-nez v0, :cond_2

    const/16 v22, 0x0

    goto :goto_2

    :cond_2
    const/16 v22, 0x6

    :goto_2
    const/16 v23, 0x0

    const/16 v24, 0x0

    const/16 v25, 0x0

    invoke-static/range {v19 .. v25}, Lio/github/ybshayu/ns/ui/Ui;->lpm(IIFIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v1

    invoke-virtual {v9, v14, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 109
    add-int/lit8 v0, v0, 0x1

    const/4 v1, 0x4

    const/4 v8, 0x0

    const/16 v10, 0x10

    goto :goto_0

    .line 151
    :cond_3
    invoke-direct/range {p0 .. p1}, Lio/github/ybshayu/ns/ui/home/StatusBar;->separator(Landroid/content/Context;)Landroid/view/View;

    move-result-object v0

    const/16 v19, 0x1

    const/16 v20, 0x16

    const/16 v21, 0x0

    const/16 v22, 0x10

    const/16 v23, 0x0

    const/16 v24, 0x10

    const/16 v25, 0x0

    invoke-static/range {v19 .. v25}, Lio/github/ybshayu/ns/ui/Ui;->lpm(IIFIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v1

    invoke-virtual {v9, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 154
    invoke-static/range {p1 .. p1}, Lio/github/ybshayu/ns/ui/Ui;->frame(Landroid/content/Context;)Landroid/widget/FrameLayout;

    move-result-object v0

    .line 155
    const/high16 v1, 0x41d00000    # 26.0f

    const/16 v2, -0x2b87

    const-string v3, "M12 7.2a4.8 4.8 0 1 0 0 9.6 4.8 4.8 0 0 0 0-9.6ZM12 2v2.2M12 19.8V22M22 12h-2.2M4.2 12H2M19.1 4.9l-1.6 1.6M6.5 17.5l-1.6 1.6M19.1 19.1l-1.6-1.6M6.5 6.5 4.9 4.9"

    invoke-static {v7, v3, v1, v2}, Lio/github/ybshayu/ns/ui/Ui;->icon(Landroid/content/Context;Ljava/lang/String;FI)Lio/github/ybshayu/ns/ui/IconView;

    move-result-object v1

    iput-object v1, v6, Lio/github/ybshayu/ns/ui/home/StatusBar;->dayNightIcon:Lio/github/ybshayu/ns/ui/IconView;

    .line 156
    const/16 v2, 0x1a

    invoke-static {v2, v2, v15}, Lio/github/ybshayu/ns/ui/Ui;->flGravity(III)Landroid/widget/FrameLayout$LayoutParams;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 157
    const-string v1, "\u5207\u6362\u663c\u591c"

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 158
    new-instance v1, Lio/github/ybshayu/ns/ui/home/StatusBar$3;

    invoke-direct {v1, v6}, Lio/github/ybshayu/ns/ui/home/StatusBar$3;-><init>(Lio/github/ybshayu/ns/ui/home/StatusBar;)V

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 164
    invoke-direct {v6, v0}, Lio/github/ybshayu/ns/ui/home/StatusBar;->addPressFeedback(Landroid/view/View;)V

    .line 165
    const/16 v19, 0x34

    const/16 v20, 0x34

    const/16 v22, 0x0

    const/16 v24, 0x0

    invoke-static/range {v19 .. v25}, Lio/github/ybshayu/ns/ui/Ui;->lpm(IIFIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v1

    invoke-virtual {v9, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 167
    invoke-direct/range {p0 .. p1}, Lio/github/ybshayu/ns/ui/home/StatusBar;->separator(Landroid/content/Context;)Landroid/view/View;

    move-result-object v0

    const/16 v19, 0x1

    const/16 v20, 0x16

    const/16 v22, 0x10

    const/16 v24, 0x10

    invoke-static/range {v19 .. v25}, Lio/github/ybshayu/ns/ui/Ui;->lpm(IIFIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v1

    invoke-virtual {v9, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 169
    const/high16 v0, 0x41800000    # 16.0f

    const-string v1, "M12 21s7-6.2 7-11a7 7 0 1 0-14 0c0 4.8 7 11 7 11Z"

    invoke-static {v7, v1, v0, v4}, Lio/github/ybshayu/ns/ui/Ui;->icon(Landroid/content/Context;Ljava/lang/String;FI)Lio/github/ybshayu/ns/ui/IconView;

    move-result-object v0

    iput-object v0, v6, Lio/github/ybshayu/ns/ui/home/StatusBar;->pinIcon:Lio/github/ybshayu/ns/ui/IconView;

    .line 170
    const v8, 0x3f666666    # 0.9f

    invoke-virtual {v0, v8}, Lio/github/ybshayu/ns/ui/IconView;->setAlpha(F)V

    .line 171
    iget-object v0, v6, Lio/github/ybshayu/ns/ui/home/StatusBar;->icons:Ljava/util/ArrayList;

    iget-object v1, v6, Lio/github/ybshayu/ns/ui/home/StatusBar;->pinIcon:Lio/github/ybshayu/ns/ui/IconView;

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 172
    iget-object v0, v6, Lio/github/ybshayu/ns/ui/home/StatusBar;->pinIcon:Lio/github/ybshayu/ns/ui/IconView;

    const/16 v19, 0x10

    const/16 v20, 0x10

    const/16 v22, 0x0

    const/16 v24, 0x8

    invoke-static/range {v19 .. v25}, Lio/github/ybshayu/ns/ui/Ui;->lpm(IIFIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v1

    invoke-virtual {v9, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 174
    const/high16 v4, 0x41880000    # 17.0f

    const/4 v5, 0x0

    const-string v3, ""

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object v2, v9

    invoke-direct/range {v0 .. v5}, Lio/github/ybshayu/ns/ui/home/StatusBar;->addText(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;FZ)Landroid/widget/TextView;

    move-result-object v0

    iput-object v0, v6, Lio/github/ybshayu/ns/ui/home/StatusBar;->location:Landroid/widget/TextView;

    .line 175
    invoke-virtual {v0, v13}, Landroid/widget/TextView;->setAlpha(F)V

    .line 176
    iget-object v0, v6, Lio/github/ybshayu/ns/ui/home/StatusBar;->location:Landroid/widget/TextView;

    invoke-virtual {v0, v11}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 177
    iget-object v0, v6, Lio/github/ybshayu/ns/ui/home/StatusBar;->location:Landroid/widget/TextView;

    sget-object v1, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 178
    iget-object v0, v6, Lio/github/ybshayu/ns/ui/home/StatusBar;->location:Landroid/widget/TextView;

    const/16 v1, 0xb4

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setMaxWidth(I)V

    .line 179
    iget-object v0, v6, Lio/github/ybshayu/ns/ui/home/StatusBar;->location:Landroid/widget/TextView;

    const/16 v10, 0x8

    invoke-virtual {v0, v10}, Landroid/widget/TextView;->setVisibility(I)V

    .line 181
    const v0, 0x800013

    const/4 v11, -0x2

    invoke-static {v11, v11, v0}, Lio/github/ybshayu/ns/ui/Ui;->flGravity(III)Landroid/widget/FrameLayout$LayoutParams;

    move-result-object v0

    invoke-virtual {v6, v9, v0}, Lio/github/ybshayu/ns/ui/home/StatusBar;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 184
    invoke-static/range {p1 .. p1}, Lio/github/ybshayu/ns/ui/Ui;->row(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v9

    .line 185
    const/16 v0, 0x10

    invoke-virtual {v9, v0}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 186
    const/high16 v4, 0x41e80000    # 29.0f

    const/4 v5, 0x1

    const-string v3, "--:--"

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object v2, v9

    invoke-direct/range {v0 .. v5}, Lio/github/ybshayu/ns/ui/home/StatusBar;->addText(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;FZ)Landroid/widget/TextView;

    move-result-object v0

    iput-object v0, v6, Lio/github/ybshayu/ns/ui/home/StatusBar;->clock:Landroid/widget/TextView;

    .line 187
    const/high16 v4, 0x41980000    # 19.0f

    const/4 v5, 0x0

    const-string v3, ""

    move-object/from16 v0, p0

    invoke-direct/range {v0 .. v5}, Lio/github/ybshayu/ns/ui/home/StatusBar;->addText(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;FZ)Landroid/widget/TextView;

    move-result-object v0

    iput-object v0, v6, Lio/github/ybshayu/ns/ui/home/StatusBar;->date:Landroid/widget/TextView;

    .line 188
    invoke-virtual {v0, v8}, Landroid/widget/TextView;->setAlpha(F)V

    .line 189
    iget-object v0, v6, Lio/github/ybshayu/ns/ui/home/StatusBar;->date:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v1, 0xc

    iput v1, v0, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 190
    invoke-static {v11, v11, v15}, Lio/github/ybshayu/ns/ui/Ui;->flGravity(III)Landroid/widget/FrameLayout$LayoutParams;

    move-result-object v0

    invoke-virtual {v6, v9, v0}, Lio/github/ybshayu/ns/ui/home/StatusBar;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 193
    invoke-static/range {p1 .. p1}, Lio/github/ybshayu/ns/ui/Ui;->row(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v8

    .line 194
    const/16 v0, 0x10

    invoke-virtual {v8, v0}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 196
    invoke-static/range {p1 .. p1}, Lio/github/ybshayu/ns/ui/Ui;->row(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v2

    iput-object v2, v6, Lio/github/ybshayu/ns/ui/home/StatusBar;->capsule:Landroid/widget/LinearLayout;

    .line 197
    invoke-virtual {v2, v0}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 198
    iget-object v0, v6, Lio/github/ybshayu/ns/ui/home/StatusBar;->capsule:Landroid/widget/LinearLayout;

    const v2, 0x33ffffff

    const v9, 0x4479c000    # 999.0f

    const/4 v3, 0x0

    invoke-static {v9, v2, v3}, Lio/github/ybshayu/ns/ui/Ui;->glass(FII)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 199
    iget-object v0, v6, Lio/github/ybshayu/ns/ui/home/StatusBar;->capsule:Landroid/widget/LinearLayout;

    const/16 v2, 0xe

    const/4 v3, 0x5

    invoke-virtual {v0, v1, v3, v2, v3}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 200
    iget-object v0, v6, Lio/github/ybshayu/ns/ui/home/StatusBar;->capsule:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v10}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 201
    new-instance v0, Landroid/view/View;

    invoke-direct {v0, v7}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 202
    const v1, -0xcb3885

    const/4 v10, 0x0

    invoke-static {v1, v10}, Lio/github/ybshayu/ns/ui/Ui;->oval(II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 203
    iget-object v1, v6, Lio/github/ybshayu/ns/ui/home/StatusBar;->capsule:Landroid/widget/LinearLayout;

    const/4 v12, 0x7

    invoke-static {v12, v12}, Lio/github/ybshayu/ns/ui/Ui;->lp(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v2

    invoke-virtual {v1, v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 204
    iget-object v2, v6, Lio/github/ybshayu/ns/ui/home/StatusBar;->capsule:Landroid/widget/LinearLayout;

    const/high16 v4, 0x41500000    # 13.0f

    const/4 v5, 0x1

    const-string v3, "\u5bfc\u822a\u4e2d"

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-direct/range {v0 .. v5}, Lio/github/ybshayu/ns/ui/home/StatusBar;->addText(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;FZ)Landroid/widget/TextView;

    move-result-object v0

    iput-object v0, v6, Lio/github/ybshayu/ns/ui/home/StatusBar;->capsuleText:Landroid/widget/TextView;

    .line 205
    invoke-virtual {v0}, Landroid/widget/TextView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout$LayoutParams;

    iput v12, v0, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 206
    iget-object v0, v6, Lio/github/ybshayu/ns/ui/home/StatusBar;->capsule:Landroid/widget/LinearLayout;

    const/16 v19, -0x2

    const/16 v20, -0x2

    const/16 v24, 0xa

    invoke-static/range {v19 .. v25}, Lio/github/ybshayu/ns/ui/Ui;->lpm(IIFIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v1

    invoke-virtual {v8, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 209
    invoke-static/range {p1 .. p1}, Lio/github/ybshayu/ns/ui/Ui;->row(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v0

    iput-object v0, v6, Lio/github/ybshayu/ns/ui/home/StatusBar;->togglesPill:Landroid/widget/LinearLayout;

    .line 210
    const/16 v1, 0x10

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 211
    iget-object v0, v6, Lio/github/ybshayu/ns/ui/home/StatusBar;->togglesPill:Landroid/widget/LinearLayout;

    const v2, 0x1affffff

    const v3, 0x3dffffff    # 0.12499999f

    invoke-static {v9, v2, v3}, Lio/github/ybshayu/ns/ui/Ui;->glass(FII)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 212
    iget-object v0, v6, Lio/github/ybshayu/ns/ui/home/StatusBar;->togglesPill:Landroid/widget/LinearLayout;

    const/4 v2, 0x6

    invoke-virtual {v0, v1, v2, v1, v2}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 213
    const/4 v3, 0x0

    :goto_3
    iget-object v0, v6, Lio/github/ybshayu/ns/ui/home/StatusBar;->toggles:[Lio/github/ybshayu/ns/ui/home/StatusBar$Toggle;

    array-length v2, v0

    if-ge v3, v2, :cond_5

    .line 214
    new-instance v2, Lio/github/ybshayu/ns/ui/home/StatusBar$Toggle;

    invoke-direct {v2, v6, v7, v3}, Lio/github/ybshayu/ns/ui/home/StatusBar$Toggle;-><init>(Lio/github/ybshayu/ns/ui/home/StatusBar;Landroid/content/Context;I)V

    aput-object v2, v0, v3

    .line 215
    iget-object v0, v6, Lio/github/ybshayu/ns/ui/home/StatusBar;->togglesPill:Landroid/widget/LinearLayout;

    iget-object v2, v6, Lio/github/ybshayu/ns/ui/home/StatusBar;->toggles:[Lio/github/ybshayu/ns/ui/home/StatusBar$Toggle;

    aget-object v2, v2, v3

    const/4 v12, -0x2

    const/4 v13, -0x2

    const/4 v14, 0x0

    if-nez v3, :cond_4

    const/4 v15, 0x0

    goto :goto_4

    :cond_4
    const/16 v15, 0x10

    :goto_4
    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    invoke-static/range {v12 .. v18}, Lio/github/ybshayu/ns/ui/Ui;->lpm(IIFIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v4

    invoke-virtual {v0, v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 213
    add-int/lit8 v3, v3, 0x1

    goto :goto_3

    .line 217
    :cond_5
    iget-object v0, v6, Lio/github/ybshayu/ns/ui/home/StatusBar;->togglesPill:Landroid/widget/LinearLayout;

    const/4 v12, -0x2

    const/4 v13, -0x2

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    invoke-static/range {v12 .. v18}, Lio/github/ybshayu/ns/ui/Ui;->lpm(IIFIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v1

    invoke-virtual {v8, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 219
    const v0, 0x800015

    invoke-static {v11, v11, v0}, Lio/github/ybshayu/ns/ui/Ui;->flGravity(III)Landroid/widget/FrameLayout$LayoutParams;

    move-result-object v0

    invoke-virtual {v6, v8, v0}, Lio/github/ybshayu/ns/ui/home/StatusBar;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 220
    return-void

    :array_0
    .array-data 1
        0x1t
        0x1t
        0x0t
        0x1t
    .end array-data

    :array_1
    .array-data 4
        0x1a
        0x1a
        0x1a
        0x1a
    .end array-data
.end method

.method static synthetic access$000(Lio/github/ybshayu/ns/ui/home/StatusBar;)Lio/github/ybshayu/ns/ui/home/StatusBar$Listener;
    .locals 0

    .line 32
    iget-object p0, p0, Lio/github/ybshayu/ns/ui/home/StatusBar;->listener:Lio/github/ybshayu/ns/ui/home/StatusBar$Listener;

    return-object p0
.end method

.method static synthetic access$100(Lio/github/ybshayu/ns/ui/home/StatusBar;Ljava/lang/String;)V
    .locals 0

    .line 32
    invoke-direct {p0, p1}, Lio/github/ybshayu/ns/ui/home/StatusBar;->logTouch(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$200()[Ljava/lang/String;
    .locals 1

    .line 32
    sget-object v0, Lio/github/ybshayu/ns/ui/home/StatusBar;->TOGGLE_ICONS:[Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$300()[Ljava/lang/String;
    .locals 1

    .line 32
    sget-object v0, Lio/github/ybshayu/ns/ui/home/StatusBar;->TOGGLE_NAMES:[Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$400(Lio/github/ybshayu/ns/ui/home/StatusBar;I)I
    .locals 0

    .line 32
    invoke-direct {p0, p1}, Lio/github/ybshayu/ns/ui/home/StatusBar;->tint(I)I

    move-result p0

    return p0
.end method

.method static synthetic access$500(Lio/github/ybshayu/ns/ui/home/StatusBar;)Z
    .locals 0

    .line 32
    iget-boolean p0, p0, Lio/github/ybshayu/ns/ui/home/StatusBar;->lightMode:Z

    return p0
.end method

.method private addPressFeedback(Landroid/view/View;)V
    .locals 1

    .line 237
    new-instance v0, Lio/github/ybshayu/ns/ui/home/StatusBar$4;

    invoke-direct {v0, p0}, Lio/github/ybshayu/ns/ui/home/StatusBar$4;-><init>(Lio/github/ybshayu/ns/ui/home/StatusBar;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    .line 248
    return-void
.end method

.method private addText(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;FZ)Landroid/widget/TextView;
    .locals 1

    .line 276
    const v0, -0xd0a07

    invoke-static {p1, p3, p4, v0, p5}, Lio/github/ybshayu/ns/ui/Ui;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object p1

    .line 277
    invoke-virtual {p2, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 278
    iget-object p2, p0, Lio/github/ybshayu/ns/ui/home/StatusBar;->textViews:Ljava/util/ArrayList;

    invoke-virtual {p2, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 279
    return-object p1
.end method

.method private applyTint()V
    .locals 5

    .line 405
    const v0, -0xd0a07

    invoke-direct {p0, v0}, Lio/github/ybshayu/ns/ui/home/StatusBar;->tint(I)I

    move-result v0

    .line 407
    iget-object v1, p0, Lio/github/ybshayu/ns/ui/home/StatusBar;->textViews:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/widget/TextView;

    invoke-virtual {v2, v0}, Landroid/widget/TextView;->setTextColor(I)V

    goto :goto_0

    .line 408
    :cond_0
    iget-object v1, p0, Lio/github/ybshayu/ns/ui/home/StatusBar;->icons:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_1
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lio/github/ybshayu/ns/ui/IconView;

    invoke-virtual {v2, v0}, Lio/github/ybshayu/ns/ui/IconView;->setColor(I)V

    goto :goto_1

    .line 409
    :cond_1
    iget-object v0, p0, Lio/github/ybshayu/ns/ui/home/StatusBar;->separators:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_2
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    const v2, 0x33232d3b

    if-eqz v1, :cond_3

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/view/View;

    .line 410
    iget-boolean v3, p0, Lio/github/ybshayu/ns/ui/home/StatusBar;->lightMode:Z

    if-eqz v3, :cond_2

    goto :goto_3

    :cond_2
    const v2, 0x4dffffff    # 5.3687088E8f

    :goto_3
    invoke-virtual {v1, v2}, Landroid/view/View;->setBackgroundColor(I)V

    .line 411
    goto :goto_2

    .line 412
    :cond_3
    iget-object v0, p0, Lio/github/ybshayu/ns/ui/home/StatusBar;->togglesPill:Landroid/widget/LinearLayout;

    const v1, 0x4479c000    # 999.0f

    .line 413
    iget-boolean v3, p0, Lio/github/ybshayu/ns/ui/home/StatusBar;->lightMode:Z

    if-eqz v3, :cond_4

    const v3, 0x14ffffff

    goto :goto_4

    :cond_4
    const v3, 0x1affffff

    .line 414
    :goto_4
    iget-boolean v4, p0, Lio/github/ybshayu/ns/ui/home/StatusBar;->lightMode:Z

    if-eqz v4, :cond_5

    goto :goto_5

    :cond_5
    const v2, 0x3dffffff    # 0.12499999f

    .line 412
    :goto_5
    invoke-static {v1, v3, v2}, Lio/github/ybshayu/ns/ui/Ui;->glass(FII)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 415
    iget-object v0, p0, Lio/github/ybshayu/ns/ui/home/StatusBar;->toggles:[Lio/github/ybshayu/ns/ui/home/StatusBar$Toggle;

    array-length v1, v0

    const/4 v2, 0x0

    :goto_6
    if-ge v2, v1, :cond_7

    aget-object v3, v0, v2

    if-eqz v3, :cond_6

    iget-boolean v4, v3, Lio/github/ybshayu/ns/ui/home/StatusBar$Toggle;->on:Z

    invoke-virtual {v3, v4}, Lio/github/ybshayu/ns/ui/home/StatusBar$Toggle;->setOn(Z)V

    :cond_6
    add-int/lit8 v2, v2, 0x1

    goto :goto_6

    .line 418
    :cond_7
    iget v0, p0, Lio/github/ybshayu/ns/ui/home/StatusBar;->activePage:I

    invoke-virtual {p0, v0}, Lio/github/ybshayu/ns/ui/home/StatusBar;->setActive(I)V

    .line 419
    return-void
.end method

.method private logTouch(Ljava/lang/String;)V
    .locals 4

    .line 262
    :try_start_0
    invoke-virtual {p0}, Lio/github/ybshayu/ns/ui/home/StatusBar;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lio/github/ybshayu/ns/diag/FlightLog;->get(Landroid/content/Context;)Lio/github/ybshayu/ns/diag/FlightLog;

    move-result-object v0

    const-string v1, "TOUCH"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\u9876\u680f "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, v1, p1}, Lio/github/ybshayu/ns/diag/FlightLog;->log(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 264
    goto :goto_0

    .line 263
    :catchall_0
    move-exception p1

    .line 265
    :goto_0
    return-void
.end method

.method private separator(Landroid/content/Context;)Landroid/view/View;
    .locals 1

    .line 223
    new-instance v0, Landroid/view/View;

    invoke-direct {v0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 224
    const p1, 0x4dffffff    # 5.3687088E8f

    invoke-virtual {v0, p1}, Landroid/view/View;->setBackgroundColor(I)V

    .line 225
    iget-object p1, p0, Lio/github/ybshayu/ns/ui/home/StatusBar;->separators:Ljava/util/ArrayList;

    invoke-virtual {p1, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 226
    return-object v0
.end method

.method private tint(I)I
    .locals 1

    .line 401
    iget-boolean v0, p0, Lio/github/ybshayu/ns/ui/home/StatusBar;->lightMode:Z

    if-eqz v0, :cond_0

    const p1, -0xdcd2c5

    :cond_0
    return p1
.end method


# virtual methods
.method public isToggleOn(I)Z
    .locals 2

    .line 339
    if-ltz p1, :cond_0

    iget-object v0, p0, Lio/github/ybshayu/ns/ui/home/StatusBar;->toggles:[Lio/github/ybshayu/ns/ui/home/StatusBar$Toggle;

    array-length v1, v0

    if-ge p1, v1, :cond_0

    aget-object v1, v0, p1

    if-eqz v1, :cond_0

    aget-object p1, v0, p1

    iget-boolean p1, p1, Lio/github/ybshayu/ns/ui/home/StatusBar$Toggle;->on:Z

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method public pulseDayNight()V
    .locals 3

    .line 385
    iget-object v0, p0, Lio/github/ybshayu/ns/ui/home/StatusBar;->dayNightIcon:Lio/github/ybshayu/ns/ui/IconView;

    invoke-virtual {v0}, Lio/github/ybshayu/ns/ui/IconView;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->cancel()V

    .line 386
    iget-object v0, p0, Lio/github/ybshayu/ns/ui/home/StatusBar;->dayNightIcon:Lio/github/ybshayu/ns/ui/IconView;

    const v1, 0x3eb33333    # 0.35f

    invoke-virtual {v0, v1}, Lio/github/ybshayu/ns/ui/IconView;->setAlpha(F)V

    .line 387
    iget-object v0, p0, Lio/github/ybshayu/ns/ui/home/StatusBar;->dayNightIcon:Lio/github/ybshayu/ns/ui/IconView;

    invoke-virtual {v0}, Lio/github/ybshayu/ns/ui/IconView;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const-wide/16 v1, 0x1a4

    invoke-virtual {v0, v1, v2}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->start()V

    .line 388
    return-void
.end method

.method public setActive(I)V
    .locals 6

    .line 358
    iput p1, p0, Lio/github/ybshayu/ns/ui/home/StatusBar;->activePage:I

    .line 362
    const/4 v0, 0x4

    new-array v0, v0, [I

    fill-array-data v0, :array_0

    .line 363
    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_0
    iget-object v3, p0, Lio/github/ybshayu/ns/ui/home/StatusBar;->navIcons:[Lio/github/ybshayu/ns/ui/IconView;

    array-length v4, v3

    if-ge v2, v4, :cond_4

    .line 364
    aget-object v3, v3, v2

    if-nez v3, :cond_0

    goto :goto_4

    .line 365
    :cond_0
    aget v3, v0, v2

    if-ne p1, v3, :cond_1

    const/4 v3, 0x1

    goto :goto_1

    :cond_1
    const/4 v3, 0x0

    .line 366
    :goto_1
    iget-object v4, p0, Lio/github/ybshayu/ns/ui/home/StatusBar;->navIcons:[Lio/github/ybshayu/ns/ui/IconView;

    aget-object v4, v4, v2

    if-eqz v3, :cond_2

    const v5, -0xb25c01

    goto :goto_2

    :cond_2
    const v5, -0xd0a07

    invoke-direct {p0, v5}, Lio/github/ybshayu/ns/ui/home/StatusBar;->tint(I)I

    move-result v5

    :goto_2
    invoke-virtual {v4, v5}, Lio/github/ybshayu/ns/ui/IconView;->setColor(I)V

    .line 367
    iget-object v4, p0, Lio/github/ybshayu/ns/ui/home/StatusBar;->navIcons:[Lio/github/ybshayu/ns/ui/IconView;

    aget-object v4, v4, v2

    if-eqz v3, :cond_3

    const/high16 v3, 0x3f800000    # 1.0f

    goto :goto_3

    :cond_3
    const v3, 0x3f733333    # 0.95f

    :goto_3
    invoke-virtual {v4, v3}, Lio/github/ybshayu/ns/ui/IconView;->setAlpha(F)V

    .line 363
    :goto_4
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 369
    :cond_4
    return-void

    :array_0
    .array-data 4
        -0x1
        0x0
        0x1
        0x3
    .end array-data
.end method

.method public setCapsule(I)V
    .locals 5

    .line 450
    if-nez p1, :cond_0

    .line 451
    iget-object p1, p0, Lio/github/ybshayu/ns/ui/home/StatusBar;->capsule:Landroid/widget/LinearLayout;

    const/16 v0, 0x8

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 452
    return-void

    .line 454
    :cond_0
    iget-object v0, p0, Lio/github/ybshayu/ns/ui/home/StatusBar;->capsule:Landroid/widget/LinearLayout;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 455
    iget-object v0, p0, Lio/github/ybshayu/ns/ui/home/StatusBar;->capsuleText:Landroid/widget/TextView;

    const/4 v2, 0x1

    if-ne p1, v2, :cond_1

    const-string v3, "\u5bfc\u822a\u4e2d"

    goto :goto_0

    :cond_1
    const-string v3, "\u5de1\u822a\u4e2d"

    :goto_0
    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 456
    iget-object v0, p0, Lio/github/ybshayu/ns/ui/home/StatusBar;->capsule:Landroid/widget/LinearLayout;

    const v3, 0x4479c000    # 999.0f

    .line 457
    if-ne p1, v2, :cond_2

    const v4, 0x3334c77b

    goto :goto_1

    :cond_2
    const v4, 0x334da3ff

    .line 456
    :goto_1
    invoke-static {v3, v4, v1}, Lio/github/ybshayu/ns/ui/Ui;->glass(FII)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v3

    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 458
    iget-object v0, p0, Lio/github/ybshayu/ns/ui/home/StatusBar;->capsule:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    .line 459
    if-ne p1, v2, :cond_3

    const p1, -0xcb3885

    goto :goto_2

    :cond_3
    const p1, -0xb25c01

    :goto_2
    invoke-static {p1, v1}, Lio/github/ybshayu/ns/ui/Ui;->oval(II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 460
    return-void
.end method

.method public setClock(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    .line 429
    iget-object v0, p0, Lio/github/ybshayu/ns/ui/home/StatusBar;->clock:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v0

    invoke-interface {v0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lio/github/ybshayu/ns/ui/home/StatusBar;->clock:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 430
    :cond_0
    if-eqz p2, :cond_1

    iget-object p1, p0, Lio/github/ybshayu/ns/ui/home/StatusBar;->date:Landroid/widget/TextView;

    invoke-virtual {p1}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object p1

    invoke-interface {p1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_1

    iget-object p1, p0, Lio/github/ybshayu/ns/ui/home/StatusBar;->date:Landroid/widget/TextView;

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 431
    :cond_1
    return-void
.end method

.method public setClockVisible(Z)V
    .locals 4

    .line 424
    iget-object v0, p0, Lio/github/ybshayu/ns/ui/home/StatusBar;->clock:Landroid/widget/TextView;

    const/4 v1, 0x0

    const/16 v2, 0x8

    if-eqz p1, :cond_0

    const/4 v3, 0x0

    goto :goto_0

    :cond_0
    const/16 v3, 0x8

    :goto_0
    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setVisibility(I)V

    .line 425
    iget-object v0, p0, Lio/github/ybshayu/ns/ui/home/StatusBar;->date:Landroid/widget/TextView;

    if-eqz p1, :cond_1

    goto :goto_1

    :cond_1
    const/16 v1, 0x8

    :goto_1
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 426
    return-void
.end method

.method public setGear(I)V
    .locals 0

    .line 434
    return-void
.end method

.method public setLightMode(Z)V
    .locals 1

    .line 395
    iget-boolean v0, p0, Lio/github/ybshayu/ns/ui/home/StatusBar;->lightMode:Z

    if-ne p1, v0, :cond_0

    return-void

    .line 396
    :cond_0
    iput-boolean p1, p0, Lio/github/ybshayu/ns/ui/home/StatusBar;->lightMode:Z

    .line 397
    invoke-direct {p0}, Lio/github/ybshayu/ns/ui/home/StatusBar;->applyTint()V

    .line 398
    return-void
.end method

.method public setListener(Lio/github/ybshayu/ns/ui/home/StatusBar$Listener;)V
    .locals 0

    .line 283
    iput-object p1, p0, Lio/github/ybshayu/ns/ui/home/StatusBar;->listener:Lio/github/ybshayu/ns/ui/home/StatusBar$Listener;

    .line 284
    return-void
.end method

.method public setLocation(Ljava/lang/String;)V
    .locals 4

    .line 441
    if-nez p1, :cond_0

    const-string p1, ""

    .line 442
    :cond_0
    iget-object v0, p0, Lio/github/ybshayu/ns/ui/home/StatusBar;->location:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v0

    invoke-interface {v0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p0, Lio/github/ybshayu/ns/ui/home/StatusBar;->location:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 443
    :cond_1
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p1

    const/4 v0, 0x0

    if-lez p1, :cond_2

    const/4 p1, 0x1

    goto :goto_0

    :cond_2
    const/4 p1, 0x0

    .line 444
    :goto_0
    iget-object v1, p0, Lio/github/ybshayu/ns/ui/home/StatusBar;->location:Landroid/widget/TextView;

    const/16 v2, 0x8

    if-eqz p1, :cond_3

    const/4 v3, 0x0

    goto :goto_1

    :cond_3
    const/16 v3, 0x8

    :goto_1
    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setVisibility(I)V

    .line 445
    iget-object v1, p0, Lio/github/ybshayu/ns/ui/home/StatusBar;->pinIcon:Lio/github/ybshayu/ns/ui/IconView;

    if-eqz p1, :cond_4

    goto :goto_2

    :cond_4
    const/16 v0, 0x8

    :goto_2
    invoke-virtual {v1, v0}, Lio/github/ybshayu/ns/ui/IconView;->setVisibility(I)V

    .line 446
    return-void
.end method

.method public setNight(Z)V
    .locals 4

    .line 375
    iget-boolean v0, p0, Lio/github/ybshayu/ns/ui/home/StatusBar;->night:Z

    if-ne p1, v0, :cond_0

    return-void

    .line 376
    :cond_0
    iput-boolean p1, p0, Lio/github/ybshayu/ns/ui/home/StatusBar;->night:Z

    .line 377
    iget-object v0, p0, Lio/github/ybshayu/ns/ui/home/StatusBar;->dayNightIcon:Lio/github/ybshayu/ns/ui/IconView;

    if-eqz p1, :cond_1

    const-string v1, "M20 13.2A8 8 0 1 1 10.8 4 6.6 6.6 0 0 0 20 13.2Z"

    goto :goto_0

    :cond_1
    const-string v1, "M12 7.2a4.8 4.8 0 1 0 0 9.6 4.8 4.8 0 0 0 0-9.6ZM12 2v2.2M12 19.8V22M22 12h-2.2M4.2 12H2M19.1 4.9l-1.6 1.6M6.5 17.5l-1.6 1.6M19.1 19.1l-1.6-1.6M6.5 6.5 4.9 4.9"

    :goto_0
    const v2, 0x3fd9999a    # 1.7f

    const/high16 v3, 0x41c00000    # 24.0f

    invoke-virtual {v0, v1, v3, v3, v2}, Lio/github/ybshayu/ns/ui/IconView;->setPath(Ljava/lang/String;FFF)V

    .line 379
    iget-object v0, p0, Lio/github/ybshayu/ns/ui/home/StatusBar;->dayNightIcon:Lio/github/ybshayu/ns/ui/IconView;

    if-eqz p1, :cond_2

    const p1, -0x563201

    goto :goto_1

    :cond_2
    const/16 p1, -0x2b87

    :goto_1
    invoke-virtual {v0, p1}, Lio/github/ybshayu/ns/ui/IconView;->setColor(I)V

    .line 380
    invoke-virtual {p0}, Lio/github/ybshayu/ns/ui/home/StatusBar;->pulseDayNight()V

    .line 381
    return-void
.end method

.method public setSpeed(I)V
    .locals 0

    .line 437
    return-void
.end method

.method public setToggle(IZ)V
    .locals 2

    .line 333
    if-ltz p1, :cond_0

    iget-object v0, p0, Lio/github/ybshayu/ns/ui/home/StatusBar;->toggles:[Lio/github/ybshayu/ns/ui/home/StatusBar$Toggle;

    array-length v1, v0

    if-ge p1, v1, :cond_0

    aget-object v1, v0, p1

    if-eqz v1, :cond_0

    .line 334
    aget-object p1, v0, p1

    invoke-virtual {p1, p2}, Lio/github/ybshayu/ns/ui/home/StatusBar$Toggle;->setOn(Z)V

    .line 336
    :cond_0
    return-void
.end method
