.class Lio/github/ybshayu/ns/ui/page/WallpaperPage$3$1;
.super Ljava/lang/Object;
.source "WallpaperPage.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/github/ybshayu/ns/ui/page/WallpaperPage$3;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lio/github/ybshayu/ns/ui/page/WallpaperPage$3;


# direct methods
.method constructor <init>(Lio/github/ybshayu/ns/ui/page/WallpaperPage$3;)V
    .locals 0

    .line 264
    iput-object p1, p0, Lio/github/ybshayu/ns/ui/page/WallpaperPage$3$1;->this$1:Lio/github/ybshayu/ns/ui/page/WallpaperPage$3;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .line 266
    iget-object v0, p0, Lio/github/ybshayu/ns/ui/page/WallpaperPage$3$1;->this$1:Lio/github/ybshayu/ns/ui/page/WallpaperPage$3;

    iget-object v0, v0, Lio/github/ybshayu/ns/ui/page/WallpaperPage$3;->this$0:Lio/github/ybshayu/ns/ui/page/WallpaperPage;

    invoke-virtual {v0}, Lio/github/ybshayu/ns/ui/page/WallpaperPage;->rebuild()V

    .line 267
    iget-object v0, p0, Lio/github/ybshayu/ns/ui/page/WallpaperPage$3$1;->this$1:Lio/github/ybshayu/ns/ui/page/WallpaperPage$3;

    iget-object v0, v0, Lio/github/ybshayu/ns/ui/page/WallpaperPage$3;->this$0:Lio/github/ybshayu/ns/ui/page/WallpaperPage;

    invoke-static {v0}, Lio/github/ybshayu/ns/ui/page/WallpaperPage;->access$400(Lio/github/ybshayu/ns/ui/page/WallpaperPage;)Lio/github/ybshayu/ns/ui/page/WallpaperPage$Listener;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lio/github/ybshayu/ns/ui/page/WallpaperPage$3$1;->this$1:Lio/github/ybshayu/ns/ui/page/WallpaperPage$3;

    iget-object v0, v0, Lio/github/ybshayu/ns/ui/page/WallpaperPage$3;->this$0:Lio/github/ybshayu/ns/ui/page/WallpaperPage;

    invoke-static {v0}, Lio/github/ybshayu/ns/ui/page/WallpaperPage;->access$400(Lio/github/ybshayu/ns/ui/page/WallpaperPage;)Lio/github/ybshayu/ns/ui/page/WallpaperPage$Listener;

    move-result-object v0

    invoke-interface {v0}, Lio/github/ybshayu/ns/ui/page/WallpaperPage$Listener;->onWallpaperChanged()V

    .line 268
    :cond_0
    return-void
.end method
