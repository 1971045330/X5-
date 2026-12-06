.class Lio/github/ybshayu/ns/ui/page/WallpaperPage$25;
.super Ljava/lang/Object;
.source "WallpaperPage.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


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

.field final synthetic val$paint:Ljava/lang/Runnable;

.field final synthetic val$path:Ljava/lang/String;

.field final synthetic val$sel:[Z


# direct methods
.method constructor <init>(Lio/github/ybshayu/ns/ui/page/WallpaperPage;Ljava/lang/String;[ZLjava/lang/Runnable;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 1096
    iput-object p1, p0, Lio/github/ybshayu/ns/ui/page/WallpaperPage$25;->this$0:Lio/github/ybshayu/ns/ui/page/WallpaperPage;

    iput-object p2, p0, Lio/github/ybshayu/ns/ui/page/WallpaperPage$25;->val$path:Ljava/lang/String;

    iput-object p3, p0, Lio/github/ybshayu/ns/ui/page/WallpaperPage$25;->val$sel:[Z

    iput-object p4, p0, Lio/github/ybshayu/ns/ui/page/WallpaperPage$25;->val$paint:Ljava/lang/Runnable;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 3

    .line 1098
    iget-object p1, p0, Lio/github/ybshayu/ns/ui/page/WallpaperPage$25;->this$0:Lio/github/ybshayu/ns/ui/page/WallpaperPage;

    invoke-static {p1}, Lio/github/ybshayu/ns/ui/page/WallpaperPage;->access$1600(Lio/github/ybshayu/ns/ui/page/WallpaperPage;)Ljava/util/List;

    move-result-object p1

    iget-object v0, p0, Lio/github/ybshayu/ns/ui/page/WallpaperPage$25;->val$path:Ljava/lang/String;

    invoke-interface {p1, v0}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    iget-object p1, p0, Lio/github/ybshayu/ns/ui/page/WallpaperPage$25;->this$0:Lio/github/ybshayu/ns/ui/page/WallpaperPage;

    invoke-static {p1}, Lio/github/ybshayu/ns/ui/page/WallpaperPage;->access$1600(Lio/github/ybshayu/ns/ui/page/WallpaperPage;)Ljava/util/List;

    move-result-object p1

    iget-object v0, p0, Lio/github/ybshayu/ns/ui/page/WallpaperPage$25;->val$path:Ljava/lang/String;

    invoke-interface {p1, v0}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    goto :goto_0

    .line 1099
    :cond_0
    iget-object p1, p0, Lio/github/ybshayu/ns/ui/page/WallpaperPage$25;->this$0:Lio/github/ybshayu/ns/ui/page/WallpaperPage;

    invoke-static {p1}, Lio/github/ybshayu/ns/ui/page/WallpaperPage;->access$1600(Lio/github/ybshayu/ns/ui/page/WallpaperPage;)Ljava/util/List;

    move-result-object p1

    iget-object v0, p0, Lio/github/ybshayu/ns/ui/page/WallpaperPage$25;->val$path:Ljava/lang/String;

    invoke-interface {p1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1100
    :goto_0
    iget-object p1, p0, Lio/github/ybshayu/ns/ui/page/WallpaperPage$25;->val$sel:[Z

    const/4 v0, 0x0

    iget-object v1, p0, Lio/github/ybshayu/ns/ui/page/WallpaperPage$25;->this$0:Lio/github/ybshayu/ns/ui/page/WallpaperPage;

    invoke-static {v1}, Lio/github/ybshayu/ns/ui/page/WallpaperPage;->access$1600(Lio/github/ybshayu/ns/ui/page/WallpaperPage;)Ljava/util/List;

    move-result-object v1

    iget-object v2, p0, Lio/github/ybshayu/ns/ui/page/WallpaperPage$25;->val$path:Ljava/lang/String;

    invoke-interface {v1, v2}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v1

    aput-boolean v1, p1, v0

    .line 1101
    iget-object p1, p0, Lio/github/ybshayu/ns/ui/page/WallpaperPage$25;->val$paint:Ljava/lang/Runnable;

    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    .line 1102
    iget-object p1, p0, Lio/github/ybshayu/ns/ui/page/WallpaperPage$25;->this$0:Lio/github/ybshayu/ns/ui/page/WallpaperPage;

    invoke-static {p1}, Lio/github/ybshayu/ns/ui/page/WallpaperPage;->access$1700(Lio/github/ybshayu/ns/ui/page/WallpaperPage;)Landroid/widget/TextView;

    move-result-object p1

    if-eqz p1, :cond_1

    iget-object p1, p0, Lio/github/ybshayu/ns/ui/page/WallpaperPage$25;->this$0:Lio/github/ybshayu/ns/ui/page/WallpaperPage;

    invoke-static {p1}, Lio/github/ybshayu/ns/ui/page/WallpaperPage;->access$1700(Lio/github/ybshayu/ns/ui/page/WallpaperPage;)Landroid/widget/TextView;

    move-result-object p1

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u5df2\u9009 "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lio/github/ybshayu/ns/ui/page/WallpaperPage$25;->this$0:Lio/github/ybshayu/ns/ui/page/WallpaperPage;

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

    .line 1103
    :cond_1
    return-void
.end method
