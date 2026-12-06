.class Lio/github/ybshayu/ns/ui/page/WallpaperPage$17;
.super Ljava/lang/Object;
.source "WallpaperPage.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/github/ybshayu/ns/ui/page/WallpaperPage;->showPicker()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lio/github/ybshayu/ns/ui/page/WallpaperPage;

.field final synthetic val$dir:Ljava/lang/String;


# direct methods
.method constructor <init>(Lio/github/ybshayu/ns/ui/page/WallpaperPage;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 789
    iput-object p1, p0, Lio/github/ybshayu/ns/ui/page/WallpaperPage$17;->this$0:Lio/github/ybshayu/ns/ui/page/WallpaperPage;

    iput-object p2, p0, Lio/github/ybshayu/ns/ui/page/WallpaperPage$17;->val$dir:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 791
    iget-object p1, p0, Lio/github/ybshayu/ns/ui/page/WallpaperPage$17;->this$0:Lio/github/ybshayu/ns/ui/page/WallpaperPage;

    new-instance v0, Ljava/io/File;

    iget-object v1, p0, Lio/github/ybshayu/ns/ui/page/WallpaperPage$17;->val$dir:Ljava/lang/String;

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-static {p1, v0}, Lio/github/ybshayu/ns/ui/page/WallpaperPage;->access$1200(Lio/github/ybshayu/ns/ui/page/WallpaperPage;Ljava/io/File;)V

    .line 792
    return-void
.end method
