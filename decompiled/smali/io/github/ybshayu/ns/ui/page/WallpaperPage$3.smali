.class Lio/github/ybshayu/ns/ui/page/WallpaperPage$3;
.super Ljava/lang/Object;
.source "WallpaperPage.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/github/ybshayu/ns/ui/page/WallpaperPage;->migrateLegacyAsync()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lio/github/ybshayu/ns/ui/page/WallpaperPage;

.field final synthetic val$app:Landroid/content/Context;


# direct methods
.method constructor <init>(Lio/github/ybshayu/ns/ui/page/WallpaperPage;Landroid/content/Context;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 260
    iput-object p1, p0, Lio/github/ybshayu/ns/ui/page/WallpaperPage$3;->this$0:Lio/github/ybshayu/ns/ui/page/WallpaperPage;

    iput-object p2, p0, Lio/github/ybshayu/ns/ui/page/WallpaperPage$3;->val$app:Landroid/content/Context;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 262
    iget-object v0, p0, Lio/github/ybshayu/ns/ui/page/WallpaperPage$3;->this$0:Lio/github/ybshayu/ns/ui/page/WallpaperPage;

    iget-object v1, p0, Lio/github/ybshayu/ns/ui/page/WallpaperPage$3;->val$app:Landroid/content/Context;

    invoke-static {v0, v1}, Lio/github/ybshayu/ns/ui/page/WallpaperPage;->access$300(Lio/github/ybshayu/ns/ui/page/WallpaperPage;Landroid/content/Context;)Z

    move-result v0

    .line 263
    if-nez v0, :cond_0

    return-void

    .line 264
    :cond_0
    iget-object v0, p0, Lio/github/ybshayu/ns/ui/page/WallpaperPage$3;->this$0:Lio/github/ybshayu/ns/ui/page/WallpaperPage;

    invoke-static {v0}, Lio/github/ybshayu/ns/ui/page/WallpaperPage;->access$200(Lio/github/ybshayu/ns/ui/page/WallpaperPage;)Landroid/os/Handler;

    move-result-object v0

    new-instance v1, Lio/github/ybshayu/ns/ui/page/WallpaperPage$3$1;

    invoke-direct {v1, p0}, Lio/github/ybshayu/ns/ui/page/WallpaperPage$3$1;-><init>(Lio/github/ybshayu/ns/ui/page/WallpaperPage$3;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 270
    return-void
.end method
