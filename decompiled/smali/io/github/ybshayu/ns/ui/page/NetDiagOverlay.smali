.class public Lio/github/ybshayu/ns/ui/page/NetDiagOverlay;
.super Landroid/widget/FrameLayout;
.source "NetDiagOverlay.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lio/github/ybshayu/ns/ui/page/NetDiagOverlay$Listener;
    }
.end annotation


# static fields
.field private static final BAD:I = 0x1

.field private static final CONNECT_TIMEOUT:I = 0x1388

.field private static final INFO:I = 0x2

.field private static final OK:I = 0x0

.field private static final READ_TIMEOUT:I = 0x1770

.field private static final UA:Ljava/lang/String; = "Mozilla/5.0 (Linux; Android 4.4.3; NisaLauncher) AppleWebKit/537.36"


# instance fields
.field private final ctx:Landroid/content/Context;

.field private final lines:Landroid/widget/LinearLayout;

.field private listener:Lio/github/ybshayu/ns/ui/page/NetDiagOverlay$Listener;

.field private final log:Lio/github/ybshayu/ns/diag/FlightLog;

.field private final main:Landroid/os/Handler;

.field private final recorded:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private final scroll:Landroid/widget/ScrollView;

.field private volatile stopped:Z


# direct methods
.method public constructor <init>(Landroid/content/Context;Lio/github/ybshayu/ns/ui/page/NetDiagOverlay$Listener;)V
    .locals 23

    .line 71
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    invoke-direct/range {p0 .. p1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 63
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    iput-object v3, v0, Lio/github/ybshayu/ns/ui/page/NetDiagOverlay;->recorded:Ljava/util/ArrayList;

    .line 64
    new-instance v3, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v4

    invoke-direct {v3, v4}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v3, v0, Lio/github/ybshayu/ns/ui/page/NetDiagOverlay;->main:Landroid/os/Handler;

    .line 72
    invoke-virtual/range {p1 .. p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v3

    iput-object v3, v0, Lio/github/ybshayu/ns/ui/page/NetDiagOverlay;->ctx:Landroid/content/Context;

    .line 73
    invoke-static {v3}, Lio/github/ybshayu/ns/diag/FlightLog;->get(Landroid/content/Context;)Lio/github/ybshayu/ns/diag/FlightLog;

    move-result-object v3

    iput-object v3, v0, Lio/github/ybshayu/ns/ui/page/NetDiagOverlay;->log:Lio/github/ybshayu/ns/diag/FlightLog;

    .line 74
    iput-object v2, v0, Lio/github/ybshayu/ns/ui/page/NetDiagOverlay;->listener:Lio/github/ybshayu/ns/ui/page/NetDiagOverlay$Listener;

    .line 76
    const v3, -0xdf7f4ee

    invoke-virtual {v0, v3}, Lio/github/ybshayu/ns/ui/page/NetDiagOverlay;->setBackgroundColor(I)V

    .line 77
    const/16 v3, 0x1e

    const/16 v4, 0x76

    invoke-virtual {v0, v3, v3, v3, v4}, Lio/github/ybshayu/ns/ui/page/NetDiagOverlay;->setPadding(IIII)V

    .line 78
    const/4 v3, 0x1

    invoke-virtual {v0, v3}, Lio/github/ybshayu/ns/ui/page/NetDiagOverlay;->setClickable(Z)V

    .line 80
    invoke-static/range {p1 .. p1}, Lio/github/ybshayu/ns/ui/Ui;->col(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v4

    .line 81
    new-instance v5, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v6, -0x1

    invoke-direct {v5, v6, v6}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v4, v5}, Lio/github/ybshayu/ns/ui/page/NetDiagOverlay;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 84
    invoke-static/range {p1 .. p1}, Lio/github/ybshayu/ns/ui/Ui;->row(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v5

    .line 85
    const/16 v7, 0x10

    invoke-virtual {v5, v7}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 86
    const-string v7, "\u7f51\u7edc\u8bca\u65ad"

    const/high16 v8, 0x41a00000    # 20.0f

    const v9, -0xd0a07

    invoke-static {v1, v7, v8, v9, v3}, Lio/github/ybshayu/ns/ui/Ui;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v7

    invoke-virtual {v5, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 87
    const-string v7, "\u8f66\u673a\u662f\u5b9a\u5411\u6d41\u91cf\uff0c\u8fd9\u9875\u7528\u6765\u770b\u54ea\u4e00\u5c42\u88ab\u62e6"

    const/high16 v8, 0x41300000    # 11.0f

    const/4 v10, 0x0

    invoke-static {v1, v7, v8, v9, v10}, Lio/github/ybshayu/ns/ui/Ui;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v7

    .line 88
    const v8, 0x3ee66666    # 0.45f

    invoke-virtual {v7, v8}, Landroid/widget/TextView;->setAlpha(F)V

    .line 89
    const/4 v11, -0x2

    const/4 v12, -0x2

    const/4 v13, 0x0

    const/16 v14, 0xc

    const/4 v15, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x0

    invoke-static/range {v11 .. v17}, Lio/github/ybshayu/ns/ui/Ui;->lpm(IIFIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v8

    invoke-virtual {v5, v7, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 91
    invoke-static/range {p1 .. p1}, Lio/github/ybshayu/ns/ui/Ui;->spacer(Landroid/content/Context;)Landroid/view/View;

    move-result-object v7

    invoke-virtual {v5, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 93
    const-string v7, "\u91cd\u65b0\u8bca\u65ad"

    const/high16 v8, 0x41600000    # 14.0f

    invoke-static {v1, v7, v8, v9, v3}, Lio/github/ybshayu/ns/ui/Ui;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v3

    .line 94
    const/high16 v7, 0x41500000    # 13.0f

    const v11, 0x3d4da3ff

    const v12, -0xb25c01

    invoke-static {v7, v11, v12}, Lio/github/ybshayu/ns/ui/Ui;->glass(FII)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v7

    invoke-virtual {v3, v7}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 95
    const/16 v7, 0x14

    const/16 v11, 0xa

    invoke-virtual {v3, v7, v11, v7, v11}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 96
    new-instance v7, Lio/github/ybshayu/ns/ui/page/NetDiagOverlay$1;

    invoke-direct {v7, v0}, Lio/github/ybshayu/ns/ui/page/NetDiagOverlay$1;-><init>(Lio/github/ybshayu/ns/ui/page/NetDiagOverlay;)V

    invoke-virtual {v3, v7}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 102
    invoke-virtual {v5, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 107
    const-string v3, "\u843d\u76d8\u5230\u65e5\u5fd7"

    invoke-static {v1, v3, v8, v9, v10}, Lio/github/ybshayu/ns/ui/Ui;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v3

    .line 108
    const/high16 v7, 0x41400000    # 12.0f

    const v12, 0xfffffff

    const v13, 0x28ffffff

    invoke-static {v7, v12, v13}, Lio/github/ybshayu/ns/ui/Ui;->glass(FII)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v14

    invoke-virtual {v3, v14}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 109
    const/16 v14, 0x12

    invoke-virtual {v3, v14, v11, v14, v11}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 110
    new-instance v15, Lio/github/ybshayu/ns/ui/page/NetDiagOverlay$2;

    invoke-direct {v15, v0}, Lio/github/ybshayu/ns/ui/page/NetDiagOverlay$2;-><init>(Lio/github/ybshayu/ns/ui/page/NetDiagOverlay;)V

    invoke-virtual {v3, v15}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 119
    const/16 v16, -0x2

    const/16 v17, -0x2

    const/16 v18, 0x0

    const/16 v19, 0xc

    const/16 v20, 0x0

    const/16 v21, 0x0

    const/16 v22, 0x0

    invoke-static/range {v16 .. v22}, Lio/github/ybshayu/ns/ui/Ui;->lpm(IIFIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v15

    invoke-virtual {v5, v3, v15}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 122
    const-string v3, "\u5173\u95ed"

    invoke-static {v1, v3, v8, v9, v10}, Lio/github/ybshayu/ns/ui/Ui;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v3

    .line 123
    invoke-static {v7, v12, v13}, Lio/github/ybshayu/ns/ui/Ui;->glass(FII)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v7

    invoke-virtual {v3, v7}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 124
    invoke-virtual {v3, v14, v11, v14, v11}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 125
    new-instance v7, Lio/github/ybshayu/ns/ui/page/NetDiagOverlay$3;

    invoke-direct {v7, v0, v2}, Lio/github/ybshayu/ns/ui/page/NetDiagOverlay$3;-><init>(Lio/github/ybshayu/ns/ui/page/NetDiagOverlay;Lio/github/ybshayu/ns/ui/page/NetDiagOverlay$Listener;)V

    invoke-virtual {v3, v7}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 131
    const/4 v11, -0x2

    const/4 v12, -0x2

    const/4 v13, 0x0

    const/16 v14, 0xc

    const/4 v15, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x0

    invoke-static/range {v11 .. v17}, Lio/github/ybshayu/ns/ui/Ui;->lpm(IIFIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v2

    invoke-virtual {v5, v3, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 133
    const/4 v2, -0x2

    invoke-static {v6, v2}, Lio/github/ybshayu/ns/ui/Ui;->lp(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v3

    invoke-virtual {v4, v5, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 135
    new-instance v3, Landroid/widget/ScrollView;

    invoke-direct {v3, v1}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    iput-object v3, v0, Lio/github/ybshayu/ns/ui/page/NetDiagOverlay;->scroll:Landroid/widget/ScrollView;

    .line 136
    invoke-virtual {v3, v10}, Landroid/widget/ScrollView;->setVerticalScrollBarEnabled(Z)V

    .line 137
    invoke-static/range {p1 .. p1}, Lio/github/ybshayu/ns/ui/Ui;->col(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v1

    iput-object v1, v0, Lio/github/ybshayu/ns/ui/page/NetDiagOverlay;->lines:Landroid/widget/LinearLayout;

    .line 138
    iget-object v3, v0, Lio/github/ybshayu/ns/ui/page/NetDiagOverlay;->scroll:Landroid/widget/ScrollView;

    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v5, v6, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v3, v1, v5}, Landroid/widget/ScrollView;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 140
    iget-object v1, v0, Lio/github/ybshayu/ns/ui/page/NetDiagOverlay;->scroll:Landroid/widget/ScrollView;

    const/4 v5, -0x1

    const/4 v6, 0x0

    const/high16 v7, 0x3f800000    # 1.0f

    const/4 v8, 0x0

    const/16 v9, 0xe

    const/4 v11, 0x0

    invoke-static/range {v5 .. v11}, Lio/github/ybshayu/ns/ui/Ui;->lpm(IIFIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v2

    invoke-virtual {v4, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 142
    invoke-direct/range {p0 .. p0}, Lio/github/ybshayu/ns/ui/page/NetDiagOverlay;->start()V

    .line 143
    return-void
.end method

.method static synthetic access$000(Lio/github/ybshayu/ns/ui/page/NetDiagOverlay;)Landroid/widget/LinearLayout;
    .locals 0

    .line 46
    iget-object p0, p0, Lio/github/ybshayu/ns/ui/page/NetDiagOverlay;->lines:Landroid/widget/LinearLayout;

    return-object p0
.end method

.method static synthetic access$100(Lio/github/ybshayu/ns/ui/page/NetDiagOverlay;)V
    .locals 0

    .line 46
    invoke-direct {p0}, Lio/github/ybshayu/ns/ui/page/NetDiagOverlay;->start()V

    return-void
.end method

.method static synthetic access$200(Lio/github/ybshayu/ns/ui/page/NetDiagOverlay;)Lio/github/ybshayu/ns/diag/FlightLog;
    .locals 0

    .line 46
    iget-object p0, p0, Lio/github/ybshayu/ns/ui/page/NetDiagOverlay;->log:Lio/github/ybshayu/ns/diag/FlightLog;

    return-object p0
.end method

.method static synthetic access$300(Lio/github/ybshayu/ns/ui/page/NetDiagOverlay;)Ljava/util/ArrayList;
    .locals 0

    .line 46
    iget-object p0, p0, Lio/github/ybshayu/ns/ui/page/NetDiagOverlay;->recorded:Ljava/util/ArrayList;

    return-object p0
.end method

.method static synthetic access$400(Lio/github/ybshayu/ns/ui/page/NetDiagOverlay;)Lio/github/ybshayu/ns/ui/page/NetDiagOverlay$Listener;
    .locals 0

    .line 46
    iget-object p0, p0, Lio/github/ybshayu/ns/ui/page/NetDiagOverlay;->listener:Lio/github/ybshayu/ns/ui/page/NetDiagOverlay$Listener;

    return-object p0
.end method

.method static synthetic access$500(Lio/github/ybshayu/ns/ui/page/NetDiagOverlay;)Z
    .locals 0

    .line 46
    iget-boolean p0, p0, Lio/github/ybshayu/ns/ui/page/NetDiagOverlay;->stopped:Z

    return p0
.end method

.method static synthetic access$502(Lio/github/ybshayu/ns/ui/page/NetDiagOverlay;Z)Z
    .locals 0

    .line 46
    iput-boolean p1, p0, Lio/github/ybshayu/ns/ui/page/NetDiagOverlay;->stopped:Z

    return p1
.end method

.method static synthetic access$600(Lio/github/ybshayu/ns/ui/page/NetDiagOverlay;)V
    .locals 0

    .line 46
    invoke-direct {p0}, Lio/github/ybshayu/ns/ui/page/NetDiagOverlay;->run2()V

    return-void
.end method

.method static synthetic access$700(Lio/github/ybshayu/ns/ui/page/NetDiagOverlay;Ljava/lang/String;I)V
    .locals 0

    .line 46
    invoke-direct {p0, p1, p2}, Lio/github/ybshayu/ns/ui/page/NetDiagOverlay;->line(Ljava/lang/String;I)V

    return-void
.end method

.method static synthetic access$800(Lio/github/ybshayu/ns/ui/page/NetDiagOverlay;)Landroid/widget/ScrollView;
    .locals 0

    .line 46
    iget-object p0, p0, Lio/github/ybshayu/ns/ui/page/NetDiagOverlay;->scroll:Landroid/widget/ScrollView;

    return-object p0
.end method

.method private http(Ljava/lang/String;Ljava/lang/String;I)V
    .locals 16

    .line 234
    move-object/from16 v1, p0

    move-object/from16 v2, p1

    move/from16 v0, p3

    const-string v3, "ms\uff09"

    const-string v4, "\uff08"

    .line 235
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v5

    .line 237
    const/4 v7, 0x1

    const/4 v8, 0x0

    :try_start_0
    new-instance v9, Ljava/net/URL;

    move-object/from16 v10, p2

    invoke-direct {v9, v10}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    invoke-virtual {v9}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object v9

    check-cast v9, Ljava/net/HttpURLConnection;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 238
    const/16 v8, 0x1388

    :try_start_1
    invoke-virtual {v9, v8}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    .line 239
    const/16 v8, 0x1770

    invoke-virtual {v9, v8}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    .line 240
    const-string v8, "User-Agent"

    const-string v10, "Mozilla/5.0 (Linux; Android 4.4.3; NisaLauncher) AppleWebKit/537.36"

    invoke-virtual {v9, v8, v10}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 241
    invoke-virtual {v9, v7}, Ljava/net/HttpURLConnection;->setInstanceFollowRedirects(Z)V

    .line 242
    invoke-virtual {v9}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v8

    .line 243
    const/16 v10, 0x190

    if-lt v8, v10, :cond_0

    invoke-virtual {v9}, Ljava/net/HttpURLConnection;->getErrorStream()Ljava/io/InputStream;

    move-result-object v10

    goto :goto_0

    :cond_0
    invoke-virtual {v9}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v10
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 244
    :goto_0
    nop

    .line 245
    const-string v11, ""

    if-eqz v10, :cond_3

    .line 246
    :try_start_2
    new-instance v13, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v13}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 247
    const/16 v14, 0x800

    new-array v14, v14, [B

    .line 249
    :goto_1
    invoke-virtual {v10, v14}, Ljava/io/InputStream;->read([B)I

    move-result v15

    if-lez v15, :cond_1

    invoke-virtual {v13}, Ljava/io/ByteArrayOutputStream;->size()I

    move-result v7

    const/16 v12, 0x1000

    if-ge v7, v12, :cond_1

    const/4 v7, 0x0

    invoke-virtual {v13, v14, v7, v15}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    const/4 v7, 0x1

    goto :goto_1

    .line 250
    :cond_1
    invoke-virtual {v10}, Ljava/io/InputStream;->close()V

    .line 251
    new-instance v7, Ljava/lang/String;

    invoke-virtual {v13}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v10

    const-string v12, "UTF-8"

    invoke-direct {v7, v10, v12}, Ljava/lang/String;-><init>([BLjava/lang/String;)V

    const-string v10, "\\s+"

    const-string v12, " "

    invoke-virtual {v7, v10, v12}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    .line 252
    invoke-virtual {v7}, Ljava/lang/String;->length()I

    move-result v10

    if-le v10, v0, :cond_2

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v12, 0x0

    invoke-virtual {v7, v12, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v10, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "\u2026"

    invoke-virtual {v10, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    goto :goto_2

    :cond_2
    const/4 v12, 0x0

    goto :goto_2

    .line 245
    :cond_3
    const/4 v12, 0x0

    move-object v7, v11

    .line 254
    :goto_2
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v10, " \u2192 HTTP "

    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v13

    sub-long/2addr v13, v5

    invoke-virtual {v0, v13, v14}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 255
    invoke-virtual {v7}, Ljava/lang/String;->length()I

    move-result v10

    if-lez v10, :cond_4

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    const-string v11, "\n    "

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    :cond_4
    invoke-virtual {v0, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 256
    const/16 v7, 0xc8

    if-ne v8, v7, :cond_5

    goto :goto_3

    :cond_5
    const/4 v12, 0x1

    .line 254
    :goto_3
    invoke-direct {v1, v0, v12}, Lio/github/ybshayu/ns/ui/page/NetDiagOverlay;->line(Ljava/lang/String;I)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 261
    if-eqz v9, :cond_6

    invoke-virtual {v9}, Ljava/net/HttpURLConnection;->disconnect()V

    goto :goto_5

    .line 257
    :catchall_0
    move-exception v0

    move-object v8, v9

    goto :goto_4

    :catchall_1
    move-exception v0

    .line 258
    :goto_4
    :try_start_3
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " \u2192 \u5931\u8d25\uff1a"

    invoke-virtual {v7, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 259
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v9

    sub-long/2addr v9, v5

    invoke-virtual {v7, v9, v10}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 258
    const/4 v2, 0x1

    invoke-direct {v1, v0, v2}, Lio/github/ybshayu/ns/ui/page/NetDiagOverlay;->line(Ljava/lang/String;I)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    .line 261
    if-eqz v8, :cond_6

    invoke-virtual {v8}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 263
    :cond_6
    :goto_5
    return-void

    .line 261
    :catchall_2
    move-exception v0

    if-eqz v8, :cond_7

    invoke-virtual {v8}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 262
    :cond_7
    goto :goto_7

    :goto_6
    throw v0

    :goto_7
    goto :goto_6
.end method

.method private line(Ljava/lang/String;I)V
    .locals 4

    .line 288
    iget-object v0, p0, Lio/github/ybshayu/ns/ui/page/NetDiagOverlay;->recorded:Ljava/util/ArrayList;

    const/16 v1, 0xa

    const/16 v2, 0x20

    invoke-virtual {p1, v1, v2}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 289
    iget-object v0, p0, Lio/github/ybshayu/ns/ui/page/NetDiagOverlay;->log:Lio/github/ybshayu/ns/diag/FlightLog;

    invoke-virtual {p1, v1, v2}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object v1

    const-string v2, "NET"

    invoke-virtual {v0, v2, v1}, Lio/github/ybshayu/ns/diag/FlightLog;->log(Ljava/lang/String;Ljava/lang/String;)V

    .line 290
    iget-boolean v0, p0, Lio/github/ybshayu/ns/ui/page/NetDiagOverlay;->stopped:Z

    if-eqz v0, :cond_0

    return-void

    .line 291
    :cond_0
    iget-object v0, p0, Lio/github/ybshayu/ns/ui/page/NetDiagOverlay;->main:Landroid/os/Handler;

    new-instance v1, Lio/github/ybshayu/ns/ui/page/NetDiagOverlay$5;

    invoke-direct {v1, p0, p1, p2}, Lio/github/ybshayu/ns/ui/page/NetDiagOverlay$5;-><init>(Lio/github/ybshayu/ns/ui/page/NetDiagOverlay;Ljava/lang/String;I)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 311
    return-void
.end method

.method private localIp()Ljava/lang/String;
    .locals 6

    .line 268
    :try_start_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 269
    invoke-static {}, Ljava/net/NetworkInterface;->getNetworkInterfaces()Ljava/util/Enumeration;

    move-result-object v1

    .line 270
    invoke-static {v1}, Ljava/util/Collections;->list(Ljava/util/Enumeration;)Ljava/util/ArrayList;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_0
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_6

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/net/NetworkInterface;

    .line 271
    invoke-virtual {v2}, Ljava/net/NetworkInterface;->isUp()Z

    move-result v3

    if-eqz v3, :cond_0

    invoke-virtual {v2}, Ljava/net/NetworkInterface;->isLoopback()Z

    move-result v3

    if-eqz v3, :cond_1

    goto :goto_0

    .line 272
    :cond_1
    invoke-virtual {v2}, Ljava/net/NetworkInterface;->getInetAddresses()Ljava/util/Enumeration;

    move-result-object v3

    invoke-static {v3}, Ljava/util/Collections;->list(Ljava/util/Enumeration;)Ljava/util/ArrayList;

    move-result-object v3

    invoke-virtual {v3}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_2
    :goto_1
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_5

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/net/InetAddress;

    .line 273
    invoke-virtual {v4}, Ljava/net/InetAddress;->getHostAddress()Ljava/lang/String;

    move-result-object v4

    .line 274
    if-eqz v4, :cond_2

    const/16 v5, 0x3a

    invoke-virtual {v4, v5}, Ljava/lang/String;->indexOf(I)I

    move-result v5

    if-ltz v5, :cond_3

    goto :goto_1

    .line 275
    :cond_3
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result v5

    if-lez v5, :cond_4

    const-string v5, ", "

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 276
    :cond_4
    invoke-virtual {v2}, Ljava/net/NetworkInterface;->getName()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v5, 0x3d

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 277
    goto :goto_1

    .line 278
    :cond_5
    goto :goto_0

    .line 279
    :cond_6
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result v1

    if-nez v1, :cond_7

    const-string v0, "\u65e0 IPv4 \u5730\u5740"

    goto :goto_2

    :cond_7
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :goto_2
    return-object v0

    .line 280
    :catchall_0
    move-exception v0

    .line 281
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u8bfb\u53d6\u5931\u8d25\uff1a"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private run2()V
    .locals 7

    .line 162
    const-string v0, "www.amap.com"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u2014\u2014 \u7f51\u7edc\u8bca\u65ad "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    new-instance v2, Ljava/text/SimpleDateFormat;

    sget-object v3, Ljava/util/Locale;->US:Ljava/util/Locale;

    const-string v4, "MM-dd HH:mm:ss"

    invoke-direct {v2, v4, v3}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    new-instance v3, Ljava/util/Date;

    invoke-direct {v3}, Ljava/util/Date;-><init>()V

    .line 163
    invoke-virtual {v2, v3}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " \u2014\u2014"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 162
    const/4 v2, 0x2

    invoke-direct {p0, v1, v2}, Lio/github/ybshayu/ns/ui/page/NetDiagOverlay;->line(Ljava/lang/String;I)V

    .line 166
    nop

    .line 168
    const/4 v1, 0x1

    :try_start_0
    iget-object v3, p0, Lio/github/ybshayu/ns/ui/page/NetDiagOverlay;->ctx:Landroid/content/Context;

    const-string v4, "connectivity"

    .line 169
    invoke-virtual {v3, v4}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/net/ConnectivityManager;

    .line 170
    invoke-virtual {v3}, Landroid/net/ConnectivityManager;->getActiveNetworkInfo()Landroid/net/NetworkInfo;

    move-result-object v3
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 173
    goto :goto_0

    .line 171
    :catchall_0
    move-exception v3

    .line 172
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "\u8bfb\u7f51\u7edc\u72b6\u6001\u5931\u8d25\uff1a"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {p0, v3, v1}, Lio/github/ybshayu/ns/ui/page/NetDiagOverlay;->line(Ljava/lang/String;I)V

    const/4 v3, 0x0

    .line 174
    :goto_0
    if-nez v3, :cond_0

    .line 175
    const-string v3, "\u6d3b\u52a8\u7f51\u7edc\uff1a\u65e0\uff08\u7cfb\u7edf\u5c42\u5c31\u6ca1\u8fde\u4e0a\uff09"

    invoke-direct {p0, v3, v1}, Lio/github/ybshayu/ns/ui/page/NetDiagOverlay;->line(Ljava/lang/String;I)V

    goto :goto_2

    .line 177
    :cond_0
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "\u6d3b\u52a8\u7f51\u7edc\uff1a"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Landroid/net/NetworkInfo;->getTypeName()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, " / "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Landroid/net/NetworkInfo;->getState()Landroid/net/NetworkInfo$State;

    move-result-object v6

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 178
    invoke-virtual {v3}, Landroid/net/NetworkInfo;->getExtraInfo()Ljava/lang/String;

    move-result-object v6

    if-eqz v6, :cond_1

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Landroid/net/NetworkInfo;->getExtraInfo()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    goto :goto_1

    :cond_1
    const-string v5, ""

    :goto_1
    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 179
    invoke-virtual {v3}, Landroid/net/NetworkInfo;->isConnected()Z

    move-result v3

    .line 177
    xor-int/2addr v3, v1

    invoke-direct {p0, v4, v3}, Lio/github/ybshayu/ns/ui/page/NetDiagOverlay;->line(Ljava/lang/String;I)V

    .line 181
    :goto_2
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "\u672c\u673a IP\uff1a"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-direct {p0}, Lio/github/ybshayu/ns/ui/page/NetDiagOverlay;->localIp()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {p0, v3, v2}, Lio/github/ybshayu/ns/ui/page/NetDiagOverlay;->line(Ljava/lang/String;I)V

    .line 184
    nop

    .line 186
    const/4 v3, 0x0

    :try_start_1
    invoke-static {v0}, Ljava/net/InetAddress;->getByName(Ljava/lang/String;)Ljava/net/InetAddress;

    move-result-object v4

    .line 187
    invoke-virtual {v4}, Ljava/net/InetAddress;->getHostAddress()Ljava/lang/String;

    move-result-object v4

    .line 188
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "DNS www.amap.com \u2192 "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-direct {p0, v4, v3}, Lio/github/ybshayu/ns/ui/page/NetDiagOverlay;->line(Ljava/lang/String;I)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 191
    goto :goto_3

    .line 189
    :catchall_1
    move-exception v4

    .line 190
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "DNS www.amap.com \u5931\u8d25\uff1a"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-direct {p0, v4, v1}, Lio/github/ybshayu/ns/ui/page/NetDiagOverlay;->line(Ljava/lang/String;I)V

    .line 193
    :goto_3
    :try_start_2
    const-string v4, "www.baidu.com"

    invoke-static {v4}, Ljava/net/InetAddress;->getByName(Ljava/lang/String;)Ljava/net/InetAddress;

    move-result-object v4

    .line 194
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "DNS www.baidu.com \u2192 "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/net/InetAddress;->getHostAddress()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-direct {p0, v4, v3}, Lio/github/ybshayu/ns/ui/page/NetDiagOverlay;->line(Ljava/lang/String;I)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    .line 197
    goto :goto_4

    .line 195
    :catchall_2
    move-exception v3

    .line 196
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "DNS www.baidu.com \u5931\u8d25\uff1a"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {p0, v3, v1}, Lio/github/ybshayu/ns/ui/page/NetDiagOverlay;->line(Ljava/lang/String;I)V

    .line 200
    :goto_4
    const/16 v1, 0x1bb

    invoke-direct {p0, v0, v1}, Lio/github/ybshayu/ns/ui/page/NetDiagOverlay;->tcp(Ljava/lang/String;I)V

    .line 201
    const/16 v1, 0x50

    invoke-direct {p0, v0, v1}, Lio/github/ybshayu/ns/ui/page/NetDiagOverlay;->tcp(Ljava/lang/String;I)V

    .line 202
    const-string v0, "ip-api.com"

    invoke-direct {p0, v0, v1}, Lio/github/ybshayu/ns/ui/page/NetDiagOverlay;->tcp(Ljava/lang/String;I)V

    .line 205
    const-string v0, "\u9ad8\u5fb7\u5929\u6c14"

    const-string v1, "https://www.amap.com/service/weather?adcode=420100"

    const/16 v3, 0x46

    invoke-direct {p0, v0, v1, v3}, Lio/github/ybshayu/ns/ui/page/NetDiagOverlay;->http(Ljava/lang/String;Ljava/lang/String;I)V

    .line 206
    const-string v0, "\u9ad8\u5fb7\u9006\u5730\u7406"

    const-string v1, "https://www.amap.com/service/regeo?longitude=114.31&latitude=30.59"

    invoke-direct {p0, v0, v1, v3}, Lio/github/ybshayu/ns/ui/page/NetDiagOverlay;->http(Ljava/lang/String;Ljava/lang/String;I)V

    .line 207
    const-string v0, "\u9ad8\u5fb7\u5b98\u65b9 restapi"

    const-string v1, "https://restapi.amap.com/v3/ip?key=probe"

    invoke-direct {p0, v0, v1, v3}, Lio/github/ybshayu/ns/ui/page/NetDiagOverlay;->http(Ljava/lang/String;Ljava/lang/String;I)V

    .line 208
    const-string v0, "IP \u5b9a\u4f4d ip-api"

    const-string v1, "http://ip-api.com/json/"

    invoke-direct {p0, v0, v1, v3}, Lio/github/ybshayu/ns/ui/page/NetDiagOverlay;->http(Ljava/lang/String;Ljava/lang/String;I)V

    .line 209
    const/16 v0, 0x32

    const-string v1, "\u5bf9\u7167\u7ec4 \u767e\u5ea6"

    const-string v3, "http://www.baidu.com"

    invoke-direct {p0, v1, v3, v0}, Lio/github/ybshayu/ns/ui/page/NetDiagOverlay;->http(Ljava/lang/String;Ljava/lang/String;I)V

    .line 211
    const-string v0, "\u2014\u2014 \u8bca\u65ad\u7ed3\u675f \u2014\u2014"

    invoke-direct {p0, v0, v2}, Lio/github/ybshayu/ns/ui/page/NetDiagOverlay;->line(Ljava/lang/String;I)V

    .line 212
    const-string v0, "\u628a\u8fd9\u4e00\u9875\u62cd\u7167\u6216\u6284\u4e0b\u6765\u5373\u53ef\u5224\u65ad\u62e6\u622a\u5c42\u7ea7"

    invoke-direct {p0, v0, v2}, Lio/github/ybshayu/ns/ui/page/NetDiagOverlay;->line(Ljava/lang/String;I)V

    .line 213
    return-void
.end method

.method private start()V
    .locals 3

    .line 148
    const/4 v0, 0x0

    iput-boolean v0, p0, Lio/github/ybshayu/ns/ui/page/NetDiagOverlay;->stopped:Z

    .line 149
    iget-object v0, p0, Lio/github/ybshayu/ns/ui/page/NetDiagOverlay;->recorded:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    .line 150
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lio/github/ybshayu/ns/ui/page/NetDiagOverlay$4;

    invoke-direct {v1, p0}, Lio/github/ybshayu/ns/ui/page/NetDiagOverlay$4;-><init>(Lio/github/ybshayu/ns/ui/page/NetDiagOverlay;)V

    const-string v2, "netdiag"

    invoke-direct {v0, v1, v2}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 158
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    .line 159
    return-void
.end method

.method private tcp(Ljava/lang/String;I)V
    .locals 8

    .line 216
    const-string v0, ":"

    const-string v1, "TCP "

    .line 217
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    .line 219
    const/4 v4, 0x0

    :try_start_0
    new-instance v5, Ljava/net/Socket;

    invoke-direct {v5}, Ljava/net/Socket;-><init>()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 220
    :try_start_1
    new-instance v4, Ljava/net/InetSocketAddress;

    invoke-direct {v4, p1, p2}, Ljava/net/InetSocketAddress;-><init>(Ljava/lang/String;I)V

    const/16 v6, 0x1388

    invoke-virtual {v5, v4, v6}, Ljava/net/Socket;->connect(Ljava/net/SocketAddress;I)V

    .line 221
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v6, " \u901a\uff08"

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 222
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v6

    sub-long/2addr v6, v2

    invoke-virtual {v4, v6, v7}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v2, "ms\uff09"

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x0

    .line 221
    invoke-direct {p0, v2, v3}, Lio/github/ybshayu/ns/ui/page/NetDiagOverlay;->line(Ljava/lang/String;I)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 227
    :try_start_2
    invoke-virtual {v5}, Ljava/net/Socket;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    goto :goto_1

    .line 223
    :catchall_0
    move-exception v2

    move-object v4, v5

    goto :goto_0

    :catchall_1
    move-exception v2

    .line 224
    :goto_0
    :try_start_3
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " \u4e0d\u901a\uff1a"

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 p2, 0x1

    invoke-direct {p0, p1, p2}, Lio/github/ybshayu/ns/ui/page/NetDiagOverlay;->line(Ljava/lang/String;I)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_3

    .line 227
    if-eqz v4, :cond_0

    :try_start_4
    invoke-virtual {v4}, Ljava/net/Socket;->close()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    goto :goto_1

    .line 228
    :catchall_2
    move-exception p1

    .line 230
    goto :goto_2

    .line 229
    :cond_0
    :goto_1
    nop

    .line 231
    :goto_2
    return-void

    .line 226
    :catchall_3
    move-exception p1

    .line 227
    if-eqz v4, :cond_1

    :try_start_5
    invoke-virtual {v4}, Ljava/net/Socket;->close()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_4

    goto :goto_3

    .line 228
    :catchall_4
    move-exception p2

    goto :goto_4

    .line 229
    :cond_1
    :goto_3
    nop

    .line 230
    :goto_4
    throw p1
.end method
