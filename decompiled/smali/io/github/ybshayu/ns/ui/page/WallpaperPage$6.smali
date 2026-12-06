.class Lio/github/ybshayu/ns/ui/page/WallpaperPage$6;
.super Ljava/lang/Object;
.source "WallpaperPage.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/github/ybshayu/ns/ui/page/WallpaperPage;->resetBtn(Landroid/content/Context;Z)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lio/github/ybshayu/ns/ui/page/WallpaperPage;

.field final synthetic val$night:Z


# direct methods
.method constructor <init>(Lio/github/ybshayu/ns/ui/page/WallpaperPage;Z)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 370
    iput-object p1, p0, Lio/github/ybshayu/ns/ui/page/WallpaperPage$6;->this$0:Lio/github/ybshayu/ns/ui/page/WallpaperPage;

    iput-boolean p2, p0, Lio/github/ybshayu/ns/ui/page/WallpaperPage$6;->val$night:Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 6

    .line 372
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    .line 373
    iget-object p1, p0, Lio/github/ybshayu/ns/ui/page/WallpaperPage$6;->this$0:Lio/github/ybshayu/ns/ui/page/WallpaperPage;

    invoke-static {p1}, Lio/github/ybshayu/ns/ui/page/WallpaperPage;->access$600(Lio/github/ybshayu/ns/ui/page/WallpaperPage;)J

    move-result-wide v2

    sub-long v2, v0, v2

    const-wide/16 v4, 0xbb8

    cmp-long p1, v2, v4

    if-gez p1, :cond_1

    .line 374
    iget-object p1, p0, Lio/github/ybshayu/ns/ui/page/WallpaperPage$6;->this$0:Lio/github/ybshayu/ns/ui/page/WallpaperPage;

    invoke-static {p1}, Lio/github/ybshayu/ns/ui/page/WallpaperPage;->access$400(Lio/github/ybshayu/ns/ui/page/WallpaperPage;)Lio/github/ybshayu/ns/ui/page/WallpaperPage$Listener;

    move-result-object p1

    if-eqz p1, :cond_0

    iget-object p1, p0, Lio/github/ybshayu/ns/ui/page/WallpaperPage$6;->this$0:Lio/github/ybshayu/ns/ui/page/WallpaperPage;

    invoke-static {p1}, Lio/github/ybshayu/ns/ui/page/WallpaperPage;->access$400(Lio/github/ybshayu/ns/ui/page/WallpaperPage;)Lio/github/ybshayu/ns/ui/page/WallpaperPage$Listener;

    move-result-object p1

    const-string v0, "\u521a\u64cd\u4f5c\u8fc7\uff0c\u7a0d\u7b49\u4e00\u4e0b"

    invoke-interface {p1, v0}, Lio/github/ybshayu/ns/ui/page/WallpaperPage$Listener;->toast(Ljava/lang/String;)V

    .line 375
    :cond_0
    return-void

    .line 377
    :cond_1
    iget-object p1, p0, Lio/github/ybshayu/ns/ui/page/WallpaperPage$6;->this$0:Lio/github/ybshayu/ns/ui/page/WallpaperPage;

    invoke-static {p1, v0, v1}, Lio/github/ybshayu/ns/ui/page/WallpaperPage;->access$602(Lio/github/ybshayu/ns/ui/page/WallpaperPage;J)J

    .line 378
    iget-object p1, p0, Lio/github/ybshayu/ns/ui/page/WallpaperPage$6;->this$0:Lio/github/ybshayu/ns/ui/page/WallpaperPage;

    invoke-static {p1}, Lio/github/ybshayu/ns/ui/page/WallpaperPage;->access$500(Lio/github/ybshayu/ns/ui/page/WallpaperPage;)Lio/github/ybshayu/ns/data/Prefs;

    move-result-object p1

    iget-boolean v0, p0, Lio/github/ybshayu/ns/ui/page/WallpaperPage$6;->val$night:Z

    if-eqz v0, :cond_2

    const/4 v1, 0x3

    goto :goto_0

    :cond_2
    const/4 v1, 0x0

    :goto_0
    invoke-virtual {p1, v0, v1}, Lio/github/ybshayu/ns/data/Prefs;->setWallpaperPreset(ZI)V

    .line 379
    iget-object p1, p0, Lio/github/ybshayu/ns/ui/page/WallpaperPage$6;->this$0:Lio/github/ybshayu/ns/ui/page/WallpaperPage;

    invoke-static {p1}, Lio/github/ybshayu/ns/ui/page/WallpaperPage;->access$500(Lio/github/ybshayu/ns/ui/page/WallpaperPage;)Lio/github/ybshayu/ns/data/Prefs;

    move-result-object p1

    iget-boolean v0, p0, Lio/github/ybshayu/ns/ui/page/WallpaperPage$6;->val$night:Z

    invoke-virtual {p1, v0}, Lio/github/ybshayu/ns/data/Prefs;->clearWallpaperImage(Z)V

    .line 380
    iget-object p1, p0, Lio/github/ybshayu/ns/ui/page/WallpaperPage$6;->this$0:Lio/github/ybshayu/ns/ui/page/WallpaperPage;

    invoke-virtual {p1}, Lio/github/ybshayu/ns/ui/page/WallpaperPage;->rebuild()V

    .line 381
    iget-object p1, p0, Lio/github/ybshayu/ns/ui/page/WallpaperPage$6;->this$0:Lio/github/ybshayu/ns/ui/page/WallpaperPage;

    invoke-static {p1}, Lio/github/ybshayu/ns/ui/page/WallpaperPage;->access$400(Lio/github/ybshayu/ns/ui/page/WallpaperPage;)Lio/github/ybshayu/ns/ui/page/WallpaperPage$Listener;

    move-result-object p1

    if-eqz p1, :cond_4

    .line 382
    iget-object p1, p0, Lio/github/ybshayu/ns/ui/page/WallpaperPage$6;->this$0:Lio/github/ybshayu/ns/ui/page/WallpaperPage;

    invoke-static {p1}, Lio/github/ybshayu/ns/ui/page/WallpaperPage;->access$400(Lio/github/ybshayu/ns/ui/page/WallpaperPage;)Lio/github/ybshayu/ns/ui/page/WallpaperPage$Listener;

    move-result-object p1

    invoke-interface {p1}, Lio/github/ybshayu/ns/ui/page/WallpaperPage$Listener;->onWallpaperChanged()V

    .line 383
    iget-object p1, p0, Lio/github/ybshayu/ns/ui/page/WallpaperPage$6;->this$0:Lio/github/ybshayu/ns/ui/page/WallpaperPage;

    invoke-static {p1}, Lio/github/ybshayu/ns/ui/page/WallpaperPage;->access$400(Lio/github/ybshayu/ns/ui/page/WallpaperPage;)Lio/github/ybshayu/ns/ui/page/WallpaperPage$Listener;

    move-result-object p1

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-boolean v1, p0, Lio/github/ybshayu/ns/ui/page/WallpaperPage$6;->val$night:Z

    if-eqz v1, :cond_3

    const-string v1, "\u591c\u95f4"

    goto :goto_1

    :cond_3
    const-string v1, "\u663c\u95f4"

    :goto_1
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\u58c1\u7eb8\u5df2\u6062\u590d\u9ed8\u8ba4"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-interface {p1, v0}, Lio/github/ybshayu/ns/ui/page/WallpaperPage$Listener;->toast(Ljava/lang/String;)V

    .line 385
    :cond_4
    return-void
.end method
