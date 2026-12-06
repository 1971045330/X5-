.class final Lio/github/ybshayu/ns/ui/home/StatusBar$Toggle;
.super Landroid/widget/LinearLayout;
.source "StatusBar.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lio/github/ybshayu/ns/ui/home/StatusBar;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "Toggle"
.end annotation


# instance fields
.field final dot:Landroid/view/View;

.field final icon:Lio/github/ybshayu/ns/ui/IconView;

.field final idx:I

.field final label:Landroid/widget/TextView;

.field on:Z

.field final synthetic this$0:Lio/github/ybshayu/ns/ui/home/StatusBar;


# direct methods
.method constructor <init>(Lio/github/ybshayu/ns/ui/home/StatusBar;Landroid/content/Context;I)V
    .locals 11

    .line 296
    iput-object p1, p0, Lio/github/ybshayu/ns/ui/home/StatusBar$Toggle;->this$0:Lio/github/ybshayu/ns/ui/home/StatusBar;

    .line 297
    invoke-direct {p0, p2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 298
    iput p3, p0, Lio/github/ybshayu/ns/ui/home/StatusBar$Toggle;->idx:I

    .line 299
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lio/github/ybshayu/ns/ui/home/StatusBar$Toggle;->setOrientation(I)V

    .line 300
    const/16 v1, 0x10

    invoke-virtual {p0, v1}, Lio/github/ybshayu/ns/ui/home/StatusBar$Toggle;->setGravity(I)V

    .line 302
    invoke-static {}, Lio/github/ybshayu/ns/ui/home/StatusBar;->access$200()[Ljava/lang/String;

    move-result-object v1

    aget-object v1, v1, p3

    const/high16 v2, 0x41600000    # 14.0f

    const v3, -0xd0a07

    invoke-static {p2, v1, v2, v3}, Lio/github/ybshayu/ns/ui/Ui;->icon(Landroid/content/Context;Ljava/lang/String;FI)Lio/github/ybshayu/ns/ui/IconView;

    move-result-object v1

    iput-object v1, p0, Lio/github/ybshayu/ns/ui/home/StatusBar$Toggle;->icon:Lio/github/ybshayu/ns/ui/IconView;

    .line 303
    const/16 v4, 0xe

    const/16 v5, 0xe

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x6

    const/4 v10, 0x0

    invoke-static/range {v4 .. v10}, Lio/github/ybshayu/ns/ui/Ui;->lpm(IIFIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v2

    invoke-virtual {p0, v1, v2}, Lio/github/ybshayu/ns/ui/home/StatusBar$Toggle;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 304
    invoke-static {}, Lio/github/ybshayu/ns/ui/home/StatusBar;->access$300()[Ljava/lang/String;

    move-result-object v1

    aget-object p3, v1, p3

    const/high16 v1, 0x41500000    # 13.0f

    const/4 v2, 0x1

    invoke-static {p2, p3, v1, v3, v2}, Lio/github/ybshayu/ns/ui/Ui;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object p3

    iput-object p3, p0, Lio/github/ybshayu/ns/ui/home/StatusBar$Toggle;->label:Landroid/widget/TextView;

    .line 305
    const/4 v1, -0x2

    const/4 v2, -0x2

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x6

    invoke-static/range {v1 .. v7}, Lio/github/ybshayu/ns/ui/Ui;->lpm(IIFIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v1

    invoke-virtual {p0, p3, v1}, Lio/github/ybshayu/ns/ui/home/StatusBar$Toggle;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 306
    new-instance p3, Landroid/view/View;

    invoke-direct {p3, p2}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    iput-object p3, p0, Lio/github/ybshayu/ns/ui/home/StatusBar$Toggle;->dot:Landroid/view/View;

    .line 307
    const/4 v1, 0x5

    const/4 v2, 0x5

    const/4 v6, 0x0

    invoke-static/range {v1 .. v7}, Lio/github/ybshayu/ns/ui/Ui;->lpm(IIFIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object p2

    invoke-virtual {p0, p3, p2}, Lio/github/ybshayu/ns/ui/home/StatusBar$Toggle;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 309
    new-instance p2, Lio/github/ybshayu/ns/ui/home/StatusBar$Toggle$1;

    invoke-direct {p2, p0, p1}, Lio/github/ybshayu/ns/ui/home/StatusBar$Toggle$1;-><init>(Lio/github/ybshayu/ns/ui/home/StatusBar$Toggle;Lio/github/ybshayu/ns/ui/home/StatusBar;)V

    invoke-virtual {p0, p2}, Lio/github/ybshayu/ns/ui/home/StatusBar$Toggle;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 315
    invoke-virtual {p0, v0}, Lio/github/ybshayu/ns/ui/home/StatusBar$Toggle;->setOn(Z)V

    .line 316
    return-void
.end method


# virtual methods
.method setOn(Z)V
    .locals 3

    .line 319
    iput-boolean p1, p0, Lio/github/ybshayu/ns/ui/home/StatusBar$Toggle;->on:Z

    .line 323
    iget-object v0, p0, Lio/github/ybshayu/ns/ui/home/StatusBar$Toggle;->this$0:Lio/github/ybshayu/ns/ui/home/StatusBar;

    const v1, -0xd0a07

    invoke-static {v0, v1}, Lio/github/ybshayu/ns/ui/home/StatusBar;->access$400(Lio/github/ybshayu/ns/ui/home/StatusBar;I)I

    move-result v0

    .line 324
    iget-object v1, p0, Lio/github/ybshayu/ns/ui/home/StatusBar$Toggle;->label:Landroid/widget/TextView;

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setTextColor(I)V

    .line 325
    iget-object v1, p0, Lio/github/ybshayu/ns/ui/home/StatusBar$Toggle;->icon:Lio/github/ybshayu/ns/ui/IconView;

    invoke-virtual {v1, v0}, Lio/github/ybshayu/ns/ui/IconView;->setColor(I)V

    .line 326
    iget-object v0, p0, Lio/github/ybshayu/ns/ui/home/StatusBar$Toggle;->dot:Landroid/view/View;

    if-eqz p1, :cond_0

    const v1, -0xcb3885

    goto :goto_0

    .line 327
    :cond_0
    iget-object v1, p0, Lio/github/ybshayu/ns/ui/home/StatusBar$Toggle;->this$0:Lio/github/ybshayu/ns/ui/home/StatusBar;

    invoke-static {v1}, Lio/github/ybshayu/ns/ui/home/StatusBar;->access$500(Lio/github/ybshayu/ns/ui/home/StatusBar;)Z

    move-result v1

    if-eqz v1, :cond_1

    const v1, 0x55304060

    goto :goto_0

    :cond_1
    const v1, 0x66ffffff

    :goto_0
    const/4 v2, 0x0

    .line 326
    invoke-static {v1, v2}, Lio/github/ybshayu/ns/ui/Ui;->oval(II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 328
    if-eqz p1, :cond_2

    const/high16 p1, 0x3f800000    # 1.0f

    goto :goto_1

    :cond_2
    const p1, 0x3f47ae14    # 0.78f

    :goto_1
    invoke-virtual {p0, p1}, Lio/github/ybshayu/ns/ui/home/StatusBar$Toggle;->setAlpha(F)V

    .line 329
    return-void
.end method
