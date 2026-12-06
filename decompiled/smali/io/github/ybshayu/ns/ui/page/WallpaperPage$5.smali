.class Lio/github/ybshayu/ns/ui/page/WallpaperPage$5;
.super Ljava/lang/Object;
.source "WallpaperPage.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/github/ybshayu/ns/ui/page/WallpaperPage;->fillPresets(Landroid/widget/LinearLayout;[IZ)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lio/github/ybshayu/ns/ui/page/WallpaperPage;

.field final synthetic val$night:Z

.field final synthetic val$preset:I


# direct methods
.method constructor <init>(Lio/github/ybshayu/ns/ui/page/WallpaperPage;ZI)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 349
    iput-object p1, p0, Lio/github/ybshayu/ns/ui/page/WallpaperPage$5;->this$0:Lio/github/ybshayu/ns/ui/page/WallpaperPage;

    iput-boolean p2, p0, Lio/github/ybshayu/ns/ui/page/WallpaperPage$5;->val$night:Z

    iput p3, p0, Lio/github/ybshayu/ns/ui/page/WallpaperPage$5;->val$preset:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 3

    .line 351
    iget-object p1, p0, Lio/github/ybshayu/ns/ui/page/WallpaperPage$5;->this$0:Lio/github/ybshayu/ns/ui/page/WallpaperPage;

    invoke-static {p1}, Lio/github/ybshayu/ns/ui/page/WallpaperPage;->access$500(Lio/github/ybshayu/ns/ui/page/WallpaperPage;)Lio/github/ybshayu/ns/data/Prefs;

    move-result-object p1

    iget-boolean v0, p0, Lio/github/ybshayu/ns/ui/page/WallpaperPage$5;->val$night:Z

    iget v1, p0, Lio/github/ybshayu/ns/ui/page/WallpaperPage$5;->val$preset:I

    invoke-virtual {p1, v0, v1}, Lio/github/ybshayu/ns/data/Prefs;->setWallpaperPreset(ZI)V

    .line 352
    iget-object p1, p0, Lio/github/ybshayu/ns/ui/page/WallpaperPage$5;->this$0:Lio/github/ybshayu/ns/ui/page/WallpaperPage;

    invoke-static {p1}, Lio/github/ybshayu/ns/ui/page/WallpaperPage;->access$500(Lio/github/ybshayu/ns/ui/page/WallpaperPage;)Lio/github/ybshayu/ns/data/Prefs;

    move-result-object p1

    iget-boolean v0, p0, Lio/github/ybshayu/ns/ui/page/WallpaperPage$5;->val$night:Z

    invoke-virtual {p1, v0}, Lio/github/ybshayu/ns/data/Prefs;->clearWallpaperImage(Z)V

    .line 353
    iget-object p1, p0, Lio/github/ybshayu/ns/ui/page/WallpaperPage$5;->this$0:Lio/github/ybshayu/ns/ui/page/WallpaperPage;

    invoke-virtual {p1}, Lio/github/ybshayu/ns/ui/page/WallpaperPage;->rebuild()V

    .line 354
    iget-object p1, p0, Lio/github/ybshayu/ns/ui/page/WallpaperPage$5;->this$0:Lio/github/ybshayu/ns/ui/page/WallpaperPage;

    invoke-static {p1}, Lio/github/ybshayu/ns/ui/page/WallpaperPage;->access$400(Lio/github/ybshayu/ns/ui/page/WallpaperPage;)Lio/github/ybshayu/ns/ui/page/WallpaperPage$Listener;

    move-result-object p1

    if-eqz p1, :cond_1

    .line 355
    iget-object p1, p0, Lio/github/ybshayu/ns/ui/page/WallpaperPage$5;->this$0:Lio/github/ybshayu/ns/ui/page/WallpaperPage;

    invoke-static {p1}, Lio/github/ybshayu/ns/ui/page/WallpaperPage;->access$400(Lio/github/ybshayu/ns/ui/page/WallpaperPage;)Lio/github/ybshayu/ns/ui/page/WallpaperPage$Listener;

    move-result-object p1

    invoke-interface {p1}, Lio/github/ybshayu/ns/ui/page/WallpaperPage$Listener;->onWallpaperChanged()V

    .line 356
    iget-object p1, p0, Lio/github/ybshayu/ns/ui/page/WallpaperPage$5;->this$0:Lio/github/ybshayu/ns/ui/page/WallpaperPage;

    invoke-static {p1}, Lio/github/ybshayu/ns/ui/page/WallpaperPage;->access$400(Lio/github/ybshayu/ns/ui/page/WallpaperPage;)Lio/github/ybshayu/ns/ui/page/WallpaperPage$Listener;

    move-result-object p1

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-boolean v1, p0, Lio/github/ybshayu/ns/ui/page/WallpaperPage$5;->val$night:Z

    if-eqz v1, :cond_0

    const-string v1, "\u591c\u95f4"

    goto :goto_0

    :cond_0
    const-string v1, "\u663c\u95f4"

    :goto_0
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\u58c1\u7eb8\u5df2\u8bbe\u4e3a\u300c"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v1, Lio/github/ybshayu/ns/ui/WallpaperView;->NAMES:[Ljava/lang/String;

    iget v2, p0, Lio/github/ybshayu/ns/ui/page/WallpaperPage$5;->val$preset:I

    aget-object v1, v1, v2

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\u300d"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-interface {p1, v0}, Lio/github/ybshayu/ns/ui/page/WallpaperPage$Listener;->toast(Ljava/lang/String;)V

    .line 359
    :cond_1
    return-void
.end method
