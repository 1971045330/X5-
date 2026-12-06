.class Lio/github/ybshayu/ns/ui/page/WallpaperPage$13;
.super Ljava/lang/Object;
.source "WallpaperPage.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/github/ybshayu/ns/ui/page/WallpaperPage;->loadThumb(Landroid/widget/ImageView;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lio/github/ybshayu/ns/ui/page/WallpaperPage;

.field final synthetic val$iv:Landroid/widget/ImageView;

.field final synthetic val$key:Ljava/lang/String;

.field final synthetic val$path:Ljava/lang/String;


# direct methods
.method constructor <init>(Lio/github/ybshayu/ns/ui/page/WallpaperPage;Ljava/lang/String;Ljava/lang/String;Landroid/widget/ImageView;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 632
    iput-object p1, p0, Lio/github/ybshayu/ns/ui/page/WallpaperPage$13;->this$0:Lio/github/ybshayu/ns/ui/page/WallpaperPage;

    iput-object p2, p0, Lio/github/ybshayu/ns/ui/page/WallpaperPage$13;->val$path:Ljava/lang/String;

    iput-object p3, p0, Lio/github/ybshayu/ns/ui/page/WallpaperPage$13;->val$key:Ljava/lang/String;

    iput-object p4, p0, Lio/github/ybshayu/ns/ui/page/WallpaperPage$13;->val$iv:Landroid/widget/ImageView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 634
    iget-object v0, p0, Lio/github/ybshayu/ns/ui/page/WallpaperPage$13;->val$path:Ljava/lang/String;

    const/16 v1, 0xc8

    invoke-static {v0, v1}, Lio/github/ybshayu/ns/ui/page/WallpaperPage;->decode(Ljava/lang/String;I)Landroid/graphics/Bitmap;

    move-result-object v0

    .line 635
    if-nez v0, :cond_0

    return-void

    .line 636
    :cond_0
    invoke-static {}, Lio/github/ybshayu/ns/ui/page/WallpaperPage;->access$100()Landroid/util/LruCache;

    move-result-object v1

    iget-object v2, p0, Lio/github/ybshayu/ns/ui/page/WallpaperPage$13;->val$key:Ljava/lang/String;

    invoke-virtual {v1, v2, v0}, Landroid/util/LruCache;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 637
    iget-object v1, p0, Lio/github/ybshayu/ns/ui/page/WallpaperPage$13;->this$0:Lio/github/ybshayu/ns/ui/page/WallpaperPage;

    invoke-static {v1}, Lio/github/ybshayu/ns/ui/page/WallpaperPage;->access$200(Lio/github/ybshayu/ns/ui/page/WallpaperPage;)Landroid/os/Handler;

    move-result-object v1

    new-instance v2, Lio/github/ybshayu/ns/ui/page/WallpaperPage$13$1;

    invoke-direct {v2, p0, v0}, Lio/github/ybshayu/ns/ui/page/WallpaperPage$13$1;-><init>(Lio/github/ybshayu/ns/ui/page/WallpaperPage$13;Landroid/graphics/Bitmap;)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 642
    return-void
.end method
