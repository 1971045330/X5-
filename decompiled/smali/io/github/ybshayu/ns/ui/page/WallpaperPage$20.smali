.class Lio/github/ybshayu/ns/ui/page/WallpaperPage$20;
.super Ljava/lang/Object;
.source "WallpaperPage.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/github/ybshayu/ns/ui/page/WallpaperPage;->openDir(Ljava/io/File;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lio/github/ybshayu/ns/ui/page/WallpaperPage;

.field final synthetic val$d:Ljava/io/File;


# direct methods
.method constructor <init>(Lio/github/ybshayu/ns/ui/page/WallpaperPage;Ljava/io/File;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 895
    iput-object p1, p0, Lio/github/ybshayu/ns/ui/page/WallpaperPage$20;->this$0:Lio/github/ybshayu/ns/ui/page/WallpaperPage;

    iput-object p2, p0, Lio/github/ybshayu/ns/ui/page/WallpaperPage$20;->val$d:Ljava/io/File;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 897
    iget-object p1, p0, Lio/github/ybshayu/ns/ui/page/WallpaperPage$20;->this$0:Lio/github/ybshayu/ns/ui/page/WallpaperPage;

    iget-object v0, p0, Lio/github/ybshayu/ns/ui/page/WallpaperPage$20;->val$d:Ljava/io/File;

    invoke-static {p1, v0}, Lio/github/ybshayu/ns/ui/page/WallpaperPage;->access$1200(Lio/github/ybshayu/ns/ui/page/WallpaperPage;Ljava/io/File;)V

    .line 898
    return-void
.end method
