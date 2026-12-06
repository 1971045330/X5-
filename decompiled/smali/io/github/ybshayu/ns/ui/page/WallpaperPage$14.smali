.class Lio/github/ybshayu/ns/ui/page/WallpaperPage$14;
.super Ljava/lang/Object;
.source "WallpaperPage.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/github/ybshayu/ns/ui/page/WallpaperPage;->showPicker()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lio/github/ybshayu/ns/ui/page/WallpaperPage;


# direct methods
.method constructor <init>(Lio/github/ybshayu/ns/ui/page/WallpaperPage;)V
    .locals 0

    .line 740
    iput-object p1, p0, Lio/github/ybshayu/ns/ui/page/WallpaperPage$14;->this$0:Lio/github/ybshayu/ns/ui/page/WallpaperPage;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 742
    iget-object p1, p0, Lio/github/ybshayu/ns/ui/page/WallpaperPage$14;->this$0:Lio/github/ybshayu/ns/ui/page/WallpaperPage;

    invoke-static {p1}, Lio/github/ybshayu/ns/ui/page/WallpaperPage;->access$1100(Lio/github/ybshayu/ns/ui/page/WallpaperPage;)Ljava/io/File;

    move-result-object p1

    if-nez p1, :cond_0

    const/4 p1, 0x0

    goto :goto_0

    :cond_0
    iget-object p1, p0, Lio/github/ybshayu/ns/ui/page/WallpaperPage$14;->this$0:Lio/github/ybshayu/ns/ui/page/WallpaperPage;

    invoke-static {p1}, Lio/github/ybshayu/ns/ui/page/WallpaperPage;->access$1100(Lio/github/ybshayu/ns/ui/page/WallpaperPage;)Ljava/io/File;

    move-result-object p1

    invoke-virtual {p1}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object p1

    .line 743
    :goto_0
    if-eqz p1, :cond_1

    invoke-virtual {p1}, Ljava/io/File;->canRead()Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lio/github/ybshayu/ns/ui/page/WallpaperPage$14;->this$0:Lio/github/ybshayu/ns/ui/page/WallpaperPage;

    invoke-static {v0, p1}, Lio/github/ybshayu/ns/ui/page/WallpaperPage;->access$1200(Lio/github/ybshayu/ns/ui/page/WallpaperPage;Ljava/io/File;)V

    .line 744
    :cond_1
    return-void
.end method
