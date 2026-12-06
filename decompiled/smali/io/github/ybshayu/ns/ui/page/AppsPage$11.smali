.class Lio/github/ybshayu/ns/ui/page/AppsPage$11;
.super Ljava/lang/Object;
.source "AppsPage.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/github/ybshayu/ns/ui/page/AppsPage;->performUninstall(Lio/github/ybshayu/ns/data/AppRepo$Entry;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lio/github/ybshayu/ns/ui/page/AppsPage;

.field final synthetic val$app:Landroid/content/Context;

.field final synthetic val$e:Lio/github/ybshayu/ns/data/AppRepo$Entry;


# direct methods
.method constructor <init>(Lio/github/ybshayu/ns/ui/page/AppsPage;Landroid/content/Context;Lio/github/ybshayu/ns/data/AppRepo$Entry;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 390
    iput-object p1, p0, Lio/github/ybshayu/ns/ui/page/AppsPage$11;->this$0:Lio/github/ybshayu/ns/ui/page/AppsPage;

    iput-object p2, p0, Lio/github/ybshayu/ns/ui/page/AppsPage$11;->val$app:Landroid/content/Context;

    iput-object p3, p0, Lio/github/ybshayu/ns/ui/page/AppsPage$11;->val$e:Lio/github/ybshayu/ns/data/AppRepo$Entry;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 392
    iget-object v0, p0, Lio/github/ybshayu/ns/ui/page/AppsPage$11;->val$app:Landroid/content/Context;

    iget-object v1, p0, Lio/github/ybshayu/ns/ui/page/AppsPage$11;->val$e:Lio/github/ybshayu/ns/data/AppRepo$Entry;

    iget-object v1, v1, Lio/github/ybshayu/ns/data/AppRepo$Entry;->pkg:Ljava/lang/String;

    invoke-static {v0, v1}, Lio/github/ybshayu/ns/data/AppRepo;->uninstallSilently(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v0

    .line 393
    if-eqz v0, :cond_0

    iget-object v1, p0, Lio/github/ybshayu/ns/ui/page/AppsPage$11;->val$app:Landroid/content/Context;

    iget-object v2, p0, Lio/github/ybshayu/ns/ui/page/AppsPage$11;->val$e:Lio/github/ybshayu/ns/data/AppRepo$Entry;

    iget-object v2, v2, Lio/github/ybshayu/ns/data/AppRepo$Entry;->pkg:Ljava/lang/String;

    invoke-static {v1, v2}, Lio/github/ybshayu/ns/data/AppRepo;->isGone(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/4 v1, 0x1

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    .line 394
    :goto_0
    iget-object v2, p0, Lio/github/ybshayu/ns/ui/page/AppsPage$11;->this$0:Lio/github/ybshayu/ns/ui/page/AppsPage;

    invoke-static {v2}, Lio/github/ybshayu/ns/ui/page/AppsPage;->access$1000(Lio/github/ybshayu/ns/ui/page/AppsPage;)Landroid/os/Handler;

    move-result-object v2

    new-instance v3, Lio/github/ybshayu/ns/ui/page/AppsPage$11$1;

    invoke-direct {v3, p0, v1, v0}, Lio/github/ybshayu/ns/ui/page/AppsPage$11$1;-><init>(Lio/github/ybshayu/ns/ui/page/AppsPage$11;ZZ)V

    invoke-virtual {v2, v3}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 413
    return-void
.end method
