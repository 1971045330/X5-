.class Lio/github/ybshayu/ns/ui/page/WallpaperPage$2$1;
.super Ljava/lang/Object;
.source "WallpaperPage.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/github/ybshayu/ns/ui/page/WallpaperPage$2;->onReceive(Landroid/content/Context;Landroid/content/Intent;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lio/github/ybshayu/ns/ui/page/WallpaperPage$2;


# direct methods
.method constructor <init>(Lio/github/ybshayu/ns/ui/page/WallpaperPage$2;)V
    .locals 0

    .line 204
    iput-object p1, p0, Lio/github/ybshayu/ns/ui/page/WallpaperPage$2$1;->this$1:Lio/github/ybshayu/ns/ui/page/WallpaperPage$2;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .line 206
    iget-object v0, p0, Lio/github/ybshayu/ns/ui/page/WallpaperPage$2$1;->this$1:Lio/github/ybshayu/ns/ui/page/WallpaperPage$2;

    iget-object v0, v0, Lio/github/ybshayu/ns/ui/page/WallpaperPage$2;->this$0:Lio/github/ybshayu/ns/ui/page/WallpaperPage;

    invoke-virtual {v0}, Lio/github/ybshayu/ns/ui/page/WallpaperPage;->rebuild()V

    .line 207
    return-void
.end method
