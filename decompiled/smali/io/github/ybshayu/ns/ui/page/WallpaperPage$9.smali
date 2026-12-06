.class Lio/github/ybshayu/ns/ui/page/WallpaperPage$9;
.super Ljava/lang/Object;
.source "WallpaperPage.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/github/ybshayu/ns/ui/page/WallpaperPage;->imageCell(Landroid/content/Context;Ljava/lang/String;)Landroid/view/View;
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

    .line 478
    iput-object p1, p0, Lio/github/ybshayu/ns/ui/page/WallpaperPage$9;->this$0:Lio/github/ybshayu/ns/ui/page/WallpaperPage;

    iput-object p2, p0, Lio/github/ybshayu/ns/ui/page/WallpaperPage$9;->val$path:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 480
    iget-object p1, p0, Lio/github/ybshayu/ns/ui/page/WallpaperPage$9;->this$0:Lio/github/ybshayu/ns/ui/page/WallpaperPage;

    iget-object v0, p0, Lio/github/ybshayu/ns/ui/page/WallpaperPage$9;->val$path:Ljava/lang/String;

    invoke-static {p1, v0}, Lio/github/ybshayu/ns/ui/page/WallpaperPage;->access$800(Lio/github/ybshayu/ns/ui/page/WallpaperPage;Ljava/lang/String;)V

    .line 481
    return-void
.end method
