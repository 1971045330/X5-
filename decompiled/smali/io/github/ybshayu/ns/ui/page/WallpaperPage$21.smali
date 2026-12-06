.class Lio/github/ybshayu/ns/ui/page/WallpaperPage$21;
.super Ljava/lang/Object;
.source "WallpaperPage.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/github/ybshayu/ns/ui/page/WallpaperPage;->imgRow(Landroid/content/Context;Ljava/io/File;)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lio/github/ybshayu/ns/ui/page/WallpaperPage;

.field final synthetic val$mark:Landroid/widget/TextView;

.field final synthetic val$path:Ljava/lang/String;

.field final synthetic val$row:Landroid/widget/LinearLayout;


# direct methods
.method constructor <init>(Lio/github/ybshayu/ns/ui/page/WallpaperPage;Ljava/lang/String;Landroid/widget/LinearLayout;Landroid/widget/TextView;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 931
    iput-object p1, p0, Lio/github/ybshayu/ns/ui/page/WallpaperPage$21;->this$0:Lio/github/ybshayu/ns/ui/page/WallpaperPage;

    iput-object p2, p0, Lio/github/ybshayu/ns/ui/page/WallpaperPage$21;->val$path:Ljava/lang/String;

    iput-object p3, p0, Lio/github/ybshayu/ns/ui/page/WallpaperPage$21;->val$row:Landroid/widget/LinearLayout;

    iput-object p4, p0, Lio/github/ybshayu/ns/ui/page/WallpaperPage$21;->val$mark:Landroid/widget/TextView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 3

    .line 933
    iget-object p1, p0, Lio/github/ybshayu/ns/ui/page/WallpaperPage$21;->this$0:Lio/github/ybshayu/ns/ui/page/WallpaperPage;

    invoke-static {p1}, Lio/github/ybshayu/ns/ui/page/WallpaperPage;->access$1600(Lio/github/ybshayu/ns/ui/page/WallpaperPage;)Ljava/util/List;

    move-result-object p1

    iget-object v0, p0, Lio/github/ybshayu/ns/ui/page/WallpaperPage$21;->val$path:Ljava/lang/String;

    invoke-interface {p1, v0}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result p1

    const/high16 v0, 0x41400000    # 12.0f

    if-eqz p1, :cond_0

    .line 934
    iget-object p1, p0, Lio/github/ybshayu/ns/ui/page/WallpaperPage$21;->this$0:Lio/github/ybshayu/ns/ui/page/WallpaperPage;

    invoke-static {p1}, Lio/github/ybshayu/ns/ui/page/WallpaperPage;->access$1600(Lio/github/ybshayu/ns/ui/page/WallpaperPage;)Ljava/util/List;

    move-result-object p1

    iget-object v1, p0, Lio/github/ybshayu/ns/ui/page/WallpaperPage$21;->val$path:Ljava/lang/String;

    invoke-interface {p1, v1}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    .line 935
    iget-object p1, p0, Lio/github/ybshayu/ns/ui/page/WallpaperPage$21;->val$row:Landroid/widget/LinearLayout;

    const v1, 0xfffffff

    const v2, 0x14ffffff

    invoke-static {v0, v1, v2}, Lio/github/ybshayu/ns/ui/Ui;->glass(FII)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 936
    iget-object p1, p0, Lio/github/ybshayu/ns/ui/page/WallpaperPage$21;->val$mark:Landroid/widget/TextView;

    const-string v0, "\u70b9\u9009"

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 937
    iget-object p1, p0, Lio/github/ybshayu/ns/ui/page/WallpaperPage$21;->val$mark:Landroid/widget/TextView;

    const v0, 0x3f19999a    # 0.6f

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setAlpha(F)V

    goto :goto_0

    .line 939
    :cond_0
    iget-object p1, p0, Lio/github/ybshayu/ns/ui/page/WallpaperPage$21;->this$0:Lio/github/ybshayu/ns/ui/page/WallpaperPage;

    invoke-static {p1}, Lio/github/ybshayu/ns/ui/page/WallpaperPage;->access$1600(Lio/github/ybshayu/ns/ui/page/WallpaperPage;)Ljava/util/List;

    move-result-object p1

    iget-object v1, p0, Lio/github/ybshayu/ns/ui/page/WallpaperPage$21;->val$path:Ljava/lang/String;

    invoke-interface {p1, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 940
    iget-object p1, p0, Lio/github/ybshayu/ns/ui/page/WallpaperPage$21;->val$row:Landroid/widget/LinearLayout;

    const v1, 0x552e6bf0

    const v2, -0xb25c01

    invoke-static {v0, v1, v2}, Lio/github/ybshayu/ns/ui/Ui;->glass(FII)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 941
    iget-object p1, p0, Lio/github/ybshayu/ns/ui/page/WallpaperPage$21;->val$mark:Landroid/widget/TextView;

    const-string v0, "\u5df2\u9009"

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 942
    iget-object p1, p0, Lio/github/ybshayu/ns/ui/page/WallpaperPage$21;->val$mark:Landroid/widget/TextView;

    const/high16 v0, 0x3f800000    # 1.0f

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setAlpha(F)V

    .line 944
    :goto_0
    iget-object p1, p0, Lio/github/ybshayu/ns/ui/page/WallpaperPage$21;->this$0:Lio/github/ybshayu/ns/ui/page/WallpaperPage;

    invoke-static {p1}, Lio/github/ybshayu/ns/ui/page/WallpaperPage;->access$1700(Lio/github/ybshayu/ns/ui/page/WallpaperPage;)Landroid/widget/TextView;

    move-result-object p1

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u5df2\u9009 "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lio/github/ybshayu/ns/ui/page/WallpaperPage$21;->this$0:Lio/github/ybshayu/ns/ui/page/WallpaperPage;

    invoke-static {v1}, Lio/github/ybshayu/ns/ui/page/WallpaperPage;->access$1600(Lio/github/ybshayu/ns/ui/page/WallpaperPage;)Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " \u5f20"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 945
    return-void
.end method
