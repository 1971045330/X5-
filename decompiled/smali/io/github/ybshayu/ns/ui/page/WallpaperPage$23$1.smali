.class Lio/github/ybshayu/ns/ui/page/WallpaperPage$23$1;
.super Ljava/lang/Object;
.source "WallpaperPage.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/github/ybshayu/ns/ui/page/WallpaperPage$23;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lio/github/ybshayu/ns/ui/page/WallpaperPage$23;

.field final synthetic val$found:Ljava/util/List;


# direct methods
.method constructor <init>(Lio/github/ybshayu/ns/ui/page/WallpaperPage$23;Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 1016
    iput-object p1, p0, Lio/github/ybshayu/ns/ui/page/WallpaperPage$23$1;->this$1:Lio/github/ybshayu/ns/ui/page/WallpaperPage$23;

    iput-object p2, p0, Lio/github/ybshayu/ns/ui/page/WallpaperPage$23$1;->val$found:Ljava/util/List;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 1018
    iget-object v0, p0, Lio/github/ybshayu/ns/ui/page/WallpaperPage$23$1;->this$1:Lio/github/ybshayu/ns/ui/page/WallpaperPage$23;

    iget v0, v0, Lio/github/ybshayu/ns/ui/page/WallpaperPage$23;->val$token:I

    iget-object v1, p0, Lio/github/ybshayu/ns/ui/page/WallpaperPage$23$1;->this$1:Lio/github/ybshayu/ns/ui/page/WallpaperPage$23;

    iget-object v1, v1, Lio/github/ybshayu/ns/ui/page/WallpaperPage$23;->this$0:Lio/github/ybshayu/ns/ui/page/WallpaperPage;

    invoke-static {v1}, Lio/github/ybshayu/ns/ui/page/WallpaperPage;->access$1900(Lio/github/ybshayu/ns/ui/page/WallpaperPage;)I

    move-result v1

    if-ne v0, v1, :cond_1

    iget-object v0, p0, Lio/github/ybshayu/ns/ui/page/WallpaperPage$23$1;->this$1:Lio/github/ybshayu/ns/ui/page/WallpaperPage$23;

    iget-object v0, v0, Lio/github/ybshayu/ns/ui/page/WallpaperPage$23;->this$0:Lio/github/ybshayu/ns/ui/page/WallpaperPage;

    invoke-static {v0}, Lio/github/ybshayu/ns/ui/page/WallpaperPage;->access$1300(Lio/github/ybshayu/ns/ui/page/WallpaperPage;)Landroid/widget/FrameLayout;

    move-result-object v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 1019
    :cond_0
    iget-object v0, p0, Lio/github/ybshayu/ns/ui/page/WallpaperPage$23$1;->this$1:Lio/github/ybshayu/ns/ui/page/WallpaperPage$23;

    iget-object v0, v0, Lio/github/ybshayu/ns/ui/page/WallpaperPage$23;->this$0:Lio/github/ybshayu/ns/ui/page/WallpaperPage;

    iget-object v1, p0, Lio/github/ybshayu/ns/ui/page/WallpaperPage$23$1;->val$found:Ljava/util/List;

    invoke-static {v0, v1}, Lio/github/ybshayu/ns/ui/page/WallpaperPage;->access$2000(Lio/github/ybshayu/ns/ui/page/WallpaperPage;Ljava/util/List;)V

    .line 1020
    return-void

    .line 1018
    :cond_1
    :goto_0
    return-void
.end method
