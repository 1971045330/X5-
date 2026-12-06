.class Lio/github/ybshayu/ns/ui/page/WallpaperPage$11;
.super Ljava/lang/Object;
.source "WallpaperPage.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/github/ybshayu/ns/ui/page/WallpaperPage;->confirmDelete(Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lio/github/ybshayu/ns/ui/page/WallpaperPage;

.field final synthetic val$path:Ljava/lang/String;


# direct methods
.method constructor <init>(Lio/github/ybshayu/ns/ui/page/WallpaperPage;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 534
    iput-object p1, p0, Lio/github/ybshayu/ns/ui/page/WallpaperPage$11;->this$0:Lio/github/ybshayu/ns/ui/page/WallpaperPage;

    iput-object p2, p0, Lio/github/ybshayu/ns/ui/page/WallpaperPage$11;->val$path:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 536
    iget-object p1, p0, Lio/github/ybshayu/ns/ui/page/WallpaperPage$11;->this$0:Lio/github/ybshayu/ns/ui/page/WallpaperPage;

    invoke-static {p1}, Lio/github/ybshayu/ns/ui/page/WallpaperPage;->access$900(Lio/github/ybshayu/ns/ui/page/WallpaperPage;)V

    .line 537
    iget-object p1, p0, Lio/github/ybshayu/ns/ui/page/WallpaperPage$11;->this$0:Lio/github/ybshayu/ns/ui/page/WallpaperPage;

    iget-object v0, p0, Lio/github/ybshayu/ns/ui/page/WallpaperPage$11;->val$path:Ljava/lang/String;

    invoke-static {p1, v0}, Lio/github/ybshayu/ns/ui/page/WallpaperPage;->access$1000(Lio/github/ybshayu/ns/ui/page/WallpaperPage;Ljava/lang/String;)V

    .line 538
    return-void
.end method
