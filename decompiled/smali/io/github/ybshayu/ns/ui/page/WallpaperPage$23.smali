.class Lio/github/ybshayu/ns/ui/page/WallpaperPage$23;
.super Ljava/lang/Object;
.source "WallpaperPage.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/github/ybshayu/ns/ui/page/WallpaperPage;->startAutoScan()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lio/github/ybshayu/ns/ui/page/WallpaperPage;

.field final synthetic val$token:I


# direct methods
.method constructor <init>(Lio/github/ybshayu/ns/ui/page/WallpaperPage;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 1013
    iput-object p1, p0, Lio/github/ybshayu/ns/ui/page/WallpaperPage$23;->this$0:Lio/github/ybshayu/ns/ui/page/WallpaperPage;

    iput p2, p0, Lio/github/ybshayu/ns/ui/page/WallpaperPage$23;->val$token:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 1015
    iget-object v0, p0, Lio/github/ybshayu/ns/ui/page/WallpaperPage$23;->this$0:Lio/github/ybshayu/ns/ui/page/WallpaperPage;

    invoke-static {v0}, Lio/github/ybshayu/ns/ui/page/WallpaperPage;->access$1800(Lio/github/ybshayu/ns/ui/page/WallpaperPage;)Ljava/util/List;

    move-result-object v0

    .line 1016
    iget-object v1, p0, Lio/github/ybshayu/ns/ui/page/WallpaperPage$23;->this$0:Lio/github/ybshayu/ns/ui/page/WallpaperPage;

    invoke-static {v1}, Lio/github/ybshayu/ns/ui/page/WallpaperPage;->access$200(Lio/github/ybshayu/ns/ui/page/WallpaperPage;)Landroid/os/Handler;

    move-result-object v1

    new-instance v2, Lio/github/ybshayu/ns/ui/page/WallpaperPage$23$1;

    invoke-direct {v2, p0, v0}, Lio/github/ybshayu/ns/ui/page/WallpaperPage$23$1;-><init>(Lio/github/ybshayu/ns/ui/page/WallpaperPage$23;Ljava/util/List;)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 1022
    return-void
.end method
