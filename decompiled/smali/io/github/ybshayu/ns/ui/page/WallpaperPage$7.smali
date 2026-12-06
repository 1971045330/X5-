.class Lio/github/ybshayu/ns/ui/page/WallpaperPage$7;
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

    .line 459
    iput-object p1, p0, Lio/github/ybshayu/ns/ui/page/WallpaperPage$7;->this$0:Lio/github/ybshayu/ns/ui/page/WallpaperPage;

    iput-object p2, p0, Lio/github/ybshayu/ns/ui/page/WallpaperPage$7;->val$path:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 461
    iget-object p1, p0, Lio/github/ybshayu/ns/ui/page/WallpaperPage$7;->this$0:Lio/github/ybshayu/ns/ui/page/WallpaperPage;

    iget-object v0, p0, Lio/github/ybshayu/ns/ui/page/WallpaperPage$7;->val$path:Ljava/lang/String;

    const/4 v1, 0x0

    invoke-static {p1, v0, v1}, Lio/github/ybshayu/ns/ui/page/WallpaperPage;->access$700(Lio/github/ybshayu/ns/ui/page/WallpaperPage;Ljava/lang/String;Z)V

    .line 462
    return-void
.end method
