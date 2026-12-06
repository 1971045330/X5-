.class Lio/github/ybshayu/ns/ui/page/WallpaperPage$13$1;
.super Ljava/lang/Object;
.source "WallpaperPage.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/github/ybshayu/ns/ui/page/WallpaperPage$13;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lio/github/ybshayu/ns/ui/page/WallpaperPage$13;

.field final synthetic val$b:Landroid/graphics/Bitmap;


# direct methods
.method constructor <init>(Lio/github/ybshayu/ns/ui/page/WallpaperPage$13;Landroid/graphics/Bitmap;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 637
    iput-object p1, p0, Lio/github/ybshayu/ns/ui/page/WallpaperPage$13$1;->this$1:Lio/github/ybshayu/ns/ui/page/WallpaperPage$13;

    iput-object p2, p0, Lio/github/ybshayu/ns/ui/page/WallpaperPage$13$1;->val$b:Landroid/graphics/Bitmap;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 639
    iget-object v0, p0, Lio/github/ybshayu/ns/ui/page/WallpaperPage$13$1;->this$1:Lio/github/ybshayu/ns/ui/page/WallpaperPage$13;

    iget-object v0, v0, Lio/github/ybshayu/ns/ui/page/WallpaperPage$13;->val$iv:Landroid/widget/ImageView;

    iget-object v1, p0, Lio/github/ybshayu/ns/ui/page/WallpaperPage$13$1;->val$b:Landroid/graphics/Bitmap;

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    .line 640
    return-void
.end method
