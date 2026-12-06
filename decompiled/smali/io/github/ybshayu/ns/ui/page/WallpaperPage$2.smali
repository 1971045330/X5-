.class Lio/github/ybshayu/ns/ui/page/WallpaperPage$2;
.super Landroid/content/BroadcastReceiver;
.source "WallpaperPage.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/github/ybshayu/ns/ui/page/WallpaperPage;-><init>(Landroid/content/Context;)V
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

    .line 198
    iput-object p1, p0, Lio/github/ybshayu/ns/ui/page/WallpaperPage$2;->this$0:Lio/github/ybshayu/ns/ui/page/WallpaperPage;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 2

    .line 201
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object p1

    .line 202
    if-eqz p1, :cond_0

    const-string p2, "MEDIA_MOUNTED"

    invoke-virtual {p1, p2}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 203
    invoke-static {}, Lio/github/ybshayu/ns/ui/page/WallpaperPage;->access$100()Landroid/util/LruCache;

    move-result-object p1

    invoke-virtual {p1}, Landroid/util/LruCache;->evictAll()V

    .line 204
    iget-object p1, p0, Lio/github/ybshayu/ns/ui/page/WallpaperPage$2;->this$0:Lio/github/ybshayu/ns/ui/page/WallpaperPage;

    invoke-static {p1}, Lio/github/ybshayu/ns/ui/page/WallpaperPage;->access$200(Lio/github/ybshayu/ns/ui/page/WallpaperPage;)Landroid/os/Handler;

    move-result-object p1

    new-instance p2, Lio/github/ybshayu/ns/ui/page/WallpaperPage$2$1;

    invoke-direct {p2, p0}, Lio/github/ybshayu/ns/ui/page/WallpaperPage$2$1;-><init>(Lio/github/ybshayu/ns/ui/page/WallpaperPage$2;)V

    const-wide/16 v0, 0x7d0

    invoke-virtual {p1, p2, v0, v1}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 210
    :cond_0
    return-void
.end method
