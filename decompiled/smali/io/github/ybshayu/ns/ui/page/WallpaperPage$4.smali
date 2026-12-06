.class Lio/github/ybshayu/ns/ui/page/WallpaperPage$4;
.super Ljava/lang/Object;
.source "WallpaperPage.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/github/ybshayu/ns/ui/page/WallpaperPage;->rebuild()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lio/github/ybshayu/ns/ui/page/WallpaperPage;

.field final synthetic val$m:I


# direct methods
.method constructor <init>(Lio/github/ybshayu/ns/ui/page/WallpaperPage;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 290
    iput-object p1, p0, Lio/github/ybshayu/ns/ui/page/WallpaperPage$4;->this$0:Lio/github/ybshayu/ns/ui/page/WallpaperPage;

    iput p2, p0, Lio/github/ybshayu/ns/ui/page/WallpaperPage$4;->val$m:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 292
    iget-object p1, p0, Lio/github/ybshayu/ns/ui/page/WallpaperPage$4;->this$0:Lio/github/ybshayu/ns/ui/page/WallpaperPage;

    invoke-static {p1}, Lio/github/ybshayu/ns/ui/page/WallpaperPage;->access$500(Lio/github/ybshayu/ns/ui/page/WallpaperPage;)Lio/github/ybshayu/ns/data/Prefs;

    move-result-object p1

    iget v0, p0, Lio/github/ybshayu/ns/ui/page/WallpaperPage$4;->val$m:I

    invoke-virtual {p1, v0}, Lio/github/ybshayu/ns/data/Prefs;->setWallpaperMode(I)V

    .line 293
    iget-object p1, p0, Lio/github/ybshayu/ns/ui/page/WallpaperPage$4;->this$0:Lio/github/ybshayu/ns/ui/page/WallpaperPage;

    invoke-virtual {p1}, Lio/github/ybshayu/ns/ui/page/WallpaperPage;->rebuild()V

    .line 294
    iget-object p1, p0, Lio/github/ybshayu/ns/ui/page/WallpaperPage$4;->this$0:Lio/github/ybshayu/ns/ui/page/WallpaperPage;

    invoke-static {p1}, Lio/github/ybshayu/ns/ui/page/WallpaperPage;->access$400(Lio/github/ybshayu/ns/ui/page/WallpaperPage;)Lio/github/ybshayu/ns/ui/page/WallpaperPage$Listener;

    move-result-object p1

    if-eqz p1, :cond_0

    iget-object p1, p0, Lio/github/ybshayu/ns/ui/page/WallpaperPage$4;->this$0:Lio/github/ybshayu/ns/ui/page/WallpaperPage;

    invoke-static {p1}, Lio/github/ybshayu/ns/ui/page/WallpaperPage;->access$400(Lio/github/ybshayu/ns/ui/page/WallpaperPage;)Lio/github/ybshayu/ns/ui/page/WallpaperPage$Listener;

    move-result-object p1

    iget v0, p0, Lio/github/ybshayu/ns/ui/page/WallpaperPage$4;->val$m:I

    invoke-interface {p1, v0}, Lio/github/ybshayu/ns/ui/page/WallpaperPage$Listener;->onModeChanged(I)V

    .line 295
    :cond_0
    return-void
.end method
