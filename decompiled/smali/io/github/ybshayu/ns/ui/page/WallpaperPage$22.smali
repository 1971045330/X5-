.class Lio/github/ybshayu/ns/ui/page/WallpaperPage$22;
.super Ljava/lang/Object;
.source "WallpaperPage.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/github/ybshayu/ns/ui/page/WallpaperPage;->confirmPick()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lio/github/ybshayu/ns/ui/page/WallpaperPage;

.field final synthetic val$app:Landroid/content/Context;

.field final synthetic val$batch:Ljava/util/List;


# direct methods
.method constructor <init>(Lio/github/ybshayu/ns/ui/page/WallpaperPage;Ljava/util/List;Landroid/content/Context;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 961
    iput-object p1, p0, Lio/github/ybshayu/ns/ui/page/WallpaperPage$22;->this$0:Lio/github/ybshayu/ns/ui/page/WallpaperPage;

    iput-object p2, p0, Lio/github/ybshayu/ns/ui/page/WallpaperPage$22;->val$batch:Ljava/util/List;

    iput-object p3, p0, Lio/github/ybshayu/ns/ui/page/WallpaperPage$22;->val$app:Landroid/content/Context;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 7

    .line 963
    iget-object v0, p0, Lio/github/ybshayu/ns/ui/page/WallpaperPage$22;->this$0:Lio/github/ybshayu/ns/ui/page/WallpaperPage;

    invoke-static {v0}, Lio/github/ybshayu/ns/ui/page/WallpaperPage;->access$500(Lio/github/ybshayu/ns/ui/page/WallpaperPage;)Lio/github/ybshayu/ns/data/Prefs;

    move-result-object v0

    invoke-virtual {v0}, Lio/github/ybshayu/ns/data/Prefs;->getWallpaperList()Ljava/util/ArrayList;

    move-result-object v0

    .line 964
    nop

    .line 965
    iget-object v1, p0, Lio/github/ybshayu/ns/ui/page/WallpaperPage$22;->val$batch:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_3

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    .line 966
    iget-object v5, p0, Lio/github/ybshayu/ns/ui/page/WallpaperPage$22;->val$app:Landroid/content/Context;

    invoke-static {v5, v4}, Lio/github/ybshayu/ns/data/WallpaperStore;->isManaged(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_0

    .line 967
    goto :goto_1

    :cond_0
    iget-object v5, p0, Lio/github/ybshayu/ns/ui/page/WallpaperPage$22;->val$app:Landroid/content/Context;

    const-string v6, "pick"

    invoke-static {v5, v4, v6}, Lio/github/ybshayu/ns/data/WallpaperStore;->importImage(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 968
    :goto_1
    if-nez v4, :cond_1

    .line 969
    add-int/lit8 v3, v3, 0x1

    .line 970
    goto :goto_0

    .line 972
    :cond_1
    invoke-virtual {v0, v4}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_2

    .line 973
    invoke-virtual {v0, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 974
    add-int/lit8 v2, v2, 0x1

    .line 976
    :cond_2
    goto :goto_0

    .line 977
    :cond_3
    if-lez v2, :cond_4

    iget-object v1, p0, Lio/github/ybshayu/ns/ui/page/WallpaperPage$22;->this$0:Lio/github/ybshayu/ns/ui/page/WallpaperPage;

    invoke-static {v1}, Lio/github/ybshayu/ns/ui/page/WallpaperPage;->access$500(Lio/github/ybshayu/ns/ui/page/WallpaperPage;)Lio/github/ybshayu/ns/data/Prefs;

    move-result-object v1

    invoke-virtual {v1, v0}, Lio/github/ybshayu/ns/data/Prefs;->setWallpaperList(Ljava/util/ArrayList;)V

    .line 978
    :cond_4
    nop

    .line 979
    iget-object v0, p0, Lio/github/ybshayu/ns/ui/page/WallpaperPage$22;->this$0:Lio/github/ybshayu/ns/ui/page/WallpaperPage;

    invoke-static {v0}, Lio/github/ybshayu/ns/ui/page/WallpaperPage;->access$200(Lio/github/ybshayu/ns/ui/page/WallpaperPage;)Landroid/os/Handler;

    move-result-object v0

    new-instance v1, Lio/github/ybshayu/ns/ui/page/WallpaperPage$22$1;

    invoke-direct {v1, p0, v2, v3}, Lio/github/ybshayu/ns/ui/page/WallpaperPage$22$1;-><init>(Lio/github/ybshayu/ns/ui/page/WallpaperPage$22;II)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 994
    return-void
.end method
