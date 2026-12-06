.class Lio/github/ybshayu/ns/ui/page/WallpaperPage$24;
.super Ljava/lang/Object;
.source "WallpaperPage.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/github/ybshayu/ns/ui/page/WallpaperPage;->scanCell(Landroid/content/Context;Lio/github/ybshayu/ns/ui/page/WallpaperPage$ScanItem;)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lio/github/ybshayu/ns/ui/page/WallpaperPage;

.field final synthetic val$cell:Landroid/widget/LinearLayout;

.field final synthetic val$item:Lio/github/ybshayu/ns/ui/page/WallpaperPage$ScanItem;

.field final synthetic val$meta:Landroid/widget/TextView;

.field final synthetic val$sel:[Z


# direct methods
.method constructor <init>(Lio/github/ybshayu/ns/ui/page/WallpaperPage;Landroid/widget/LinearLayout;[ZLandroid/widget/TextView;Lio/github/ybshayu/ns/ui/page/WallpaperPage$ScanItem;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 1083
    iput-object p1, p0, Lio/github/ybshayu/ns/ui/page/WallpaperPage$24;->this$0:Lio/github/ybshayu/ns/ui/page/WallpaperPage;

    iput-object p2, p0, Lio/github/ybshayu/ns/ui/page/WallpaperPage$24;->val$cell:Landroid/widget/LinearLayout;

    iput-object p3, p0, Lio/github/ybshayu/ns/ui/page/WallpaperPage$24;->val$sel:[Z

    iput-object p4, p0, Lio/github/ybshayu/ns/ui/page/WallpaperPage$24;->val$meta:Landroid/widget/TextView;

    iput-object p5, p0, Lio/github/ybshayu/ns/ui/page/WallpaperPage$24;->val$item:Lio/github/ybshayu/ns/ui/page/WallpaperPage$ScanItem;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 5

    .line 1085
    iget-object v0, p0, Lio/github/ybshayu/ns/ui/page/WallpaperPage$24;->val$cell:Landroid/widget/LinearLayout;

    .line 1086
    iget-object v1, p0, Lio/github/ybshayu/ns/ui/page/WallpaperPage$24;->val$sel:[Z

    const/4 v2, 0x0

    aget-boolean v1, v1, v2

    if-eqz v1, :cond_0

    const v1, 0x552e6bf0

    goto :goto_0

    :cond_0
    const v1, 0xfffffff

    .line 1087
    :goto_0
    iget-object v3, p0, Lio/github/ybshayu/ns/ui/page/WallpaperPage$24;->val$sel:[Z

    aget-boolean v3, v3, v2

    if-eqz v3, :cond_1

    const v3, -0xb25c01

    goto :goto_1

    :cond_1
    const v3, 0x14ffffff

    .line 1085
    :goto_1
    const/high16 v4, 0x41600000    # 14.0f

    invoke-static {v4, v1, v3}, Lio/github/ybshayu/ns/ui/Ui;->glass(FII)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1088
    iget-object v0, p0, Lio/github/ybshayu/ns/ui/page/WallpaperPage$24;->val$meta:Landroid/widget/TextView;

    iget-object v1, p0, Lio/github/ybshayu/ns/ui/page/WallpaperPage$24;->val$sel:[Z

    aget-boolean v1, v1, v2

    const-string v3, "\u00d7"

    if-eqz v1, :cond_2

    .line 1089
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "\u5df2\u9009 \u00b7 "

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, p0, Lio/github/ybshayu/ns/ui/page/WallpaperPage$24;->val$item:Lio/github/ybshayu/ns/ui/page/WallpaperPage$ScanItem;

    iget v4, v4, Lio/github/ybshayu/ns/ui/page/WallpaperPage$ScanItem;->w:I

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lio/github/ybshayu/ns/ui/page/WallpaperPage$24;->val$item:Lio/github/ybshayu/ns/ui/page/WallpaperPage$ScanItem;

    iget v3, v3, Lio/github/ybshayu/ns/ui/page/WallpaperPage$ScanItem;->h:I

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    goto :goto_3

    .line 1090
    :cond_2
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v4, p0, Lio/github/ybshayu/ns/ui/page/WallpaperPage$24;->val$item:Lio/github/ybshayu/ns/ui/page/WallpaperPage$ScanItem;

    iget v4, v4, Lio/github/ybshayu/ns/ui/page/WallpaperPage$ScanItem;->w:I

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lio/github/ybshayu/ns/ui/page/WallpaperPage$24;->val$item:Lio/github/ybshayu/ns/ui/page/WallpaperPage$ScanItem;

    iget v3, v3, Lio/github/ybshayu/ns/ui/page/WallpaperPage$ScanItem;->h:I

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, " \u00b7 "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lio/github/ybshayu/ns/ui/page/WallpaperPage$24;->val$item:Lio/github/ybshayu/ns/ui/page/WallpaperPage$ScanItem;

    iget-boolean v3, v3, Lio/github/ybshayu/ns/ui/page/WallpaperPage$ScanItem;->usb:Z

    if-eqz v3, :cond_3

    const-string v3, "U \u76d8"

    goto :goto_2

    :cond_3
    const-string v3, "\u8f66\u673a"

    :goto_2
    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 1088
    :goto_3
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1091
    iget-object v0, p0, Lio/github/ybshayu/ns/ui/page/WallpaperPage$24;->val$meta:Landroid/widget/TextView;

    iget-object v1, p0, Lio/github/ybshayu/ns/ui/page/WallpaperPage$24;->val$sel:[Z

    aget-boolean v1, v1, v2

    if-eqz v1, :cond_4

    const/high16 v1, 0x3f800000    # 1.0f

    goto :goto_4

    :cond_4
    const v1, 0x3f0ccccd    # 0.55f

    :goto_4
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setAlpha(F)V

    .line 1092
    return-void
.end method
