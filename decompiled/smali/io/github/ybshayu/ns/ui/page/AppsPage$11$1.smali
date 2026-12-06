.class Lio/github/ybshayu/ns/ui/page/AppsPage$11$1;
.super Ljava/lang/Object;
.source "AppsPage.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/github/ybshayu/ns/ui/page/AppsPage$11;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lio/github/ybshayu/ns/ui/page/AppsPage$11;

.field final synthetic val$gone:Z

.field final synthetic val$triedRoot:Z


# direct methods
.method constructor <init>(Lio/github/ybshayu/ns/ui/page/AppsPage$11;ZZ)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 394
    iput-object p1, p0, Lio/github/ybshayu/ns/ui/page/AppsPage$11$1;->this$1:Lio/github/ybshayu/ns/ui/page/AppsPage$11;

    iput-boolean p2, p0, Lio/github/ybshayu/ns/ui/page/AppsPage$11$1;->val$gone:Z

    iput-boolean p3, p0, Lio/github/ybshayu/ns/ui/page/AppsPage$11$1;->val$triedRoot:Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 396
    iget-boolean v0, p0, Lio/github/ybshayu/ns/ui/page/AppsPage$11$1;->val$gone:Z

    if-eqz v0, :cond_1

    .line 397
    iget-object v0, p0, Lio/github/ybshayu/ns/ui/page/AppsPage$11$1;->this$1:Lio/github/ybshayu/ns/ui/page/AppsPage$11;

    iget-object v0, v0, Lio/github/ybshayu/ns/ui/page/AppsPage$11;->this$0:Lio/github/ybshayu/ns/ui/page/AppsPage;

    iget-object v0, v0, Lio/github/ybshayu/ns/ui/page/AppsPage;->host:Lio/github/ybshayu/ns/ui/page/Page$Host;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lio/github/ybshayu/ns/ui/page/AppsPage$11$1;->this$1:Lio/github/ybshayu/ns/ui/page/AppsPage$11;

    iget-object v0, v0, Lio/github/ybshayu/ns/ui/page/AppsPage$11;->this$0:Lio/github/ybshayu/ns/ui/page/AppsPage;

    iget-object v0, v0, Lio/github/ybshayu/ns/ui/page/AppsPage;->host:Lio/github/ybshayu/ns/ui/page/Page$Host;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u5df2\u5378\u8f7d "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lio/github/ybshayu/ns/ui/page/AppsPage$11$1;->this$1:Lio/github/ybshayu/ns/ui/page/AppsPage$11;

    iget-object v2, v2, Lio/github/ybshayu/ns/ui/page/AppsPage$11;->val$e:Lio/github/ybshayu/ns/data/AppRepo$Entry;

    iget-object v2, v2, Lio/github/ybshayu/ns/data/AppRepo$Entry;->label:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Lio/github/ybshayu/ns/ui/page/Page$Host;->toast(Ljava/lang/String;)V

    .line 398
    :cond_0
    iget-object v0, p0, Lio/github/ybshayu/ns/ui/page/AppsPage$11$1;->this$1:Lio/github/ybshayu/ns/ui/page/AppsPage$11;

    iget-object v0, v0, Lio/github/ybshayu/ns/ui/page/AppsPage$11;->this$0:Lio/github/ybshayu/ns/ui/page/AppsPage;

    invoke-static {v0}, Lio/github/ybshayu/ns/ui/page/AppsPage;->access$800(Lio/github/ybshayu/ns/ui/page/AppsPage;)Lio/github/ybshayu/ns/data/AppRepo;

    move-result-object v0

    invoke-virtual {v0}, Lio/github/ybshayu/ns/data/AppRepo;->reload()V

    .line 399
    iget-object v0, p0, Lio/github/ybshayu/ns/ui/page/AppsPage$11$1;->this$1:Lio/github/ybshayu/ns/ui/page/AppsPage$11;

    iget-object v0, v0, Lio/github/ybshayu/ns/ui/page/AppsPage$11;->this$0:Lio/github/ybshayu/ns/ui/page/AppsPage;

    invoke-static {v0}, Lio/github/ybshayu/ns/ui/page/AppsPage;->access$900(Lio/github/ybshayu/ns/ui/page/AppsPage;)V

    goto :goto_1

    .line 400
    :cond_1
    iget-boolean v0, p0, Lio/github/ybshayu/ns/ui/page/AppsPage$11$1;->val$triedRoot:Z

    if-nez v0, :cond_3

    .line 403
    :try_start_0
    iget-object v0, p0, Lio/github/ybshayu/ns/ui/page/AppsPage$11$1;->this$1:Lio/github/ybshayu/ns/ui/page/AppsPage$11;

    iget-object v0, v0, Lio/github/ybshayu/ns/ui/page/AppsPage$11;->this$0:Lio/github/ybshayu/ns/ui/page/AppsPage;

    invoke-virtual {v0}, Lio/github/ybshayu/ns/ui/page/AppsPage;->getContext()Landroid/content/Context;

    move-result-object v0

    iget-object v1, p0, Lio/github/ybshayu/ns/ui/page/AppsPage$11$1;->this$1:Lio/github/ybshayu/ns/ui/page/AppsPage$11;

    iget-object v1, v1, Lio/github/ybshayu/ns/ui/page/AppsPage$11;->val$e:Lio/github/ybshayu/ns/data/AppRepo$Entry;

    iget-object v1, v1, Lio/github/ybshayu/ns/data/AppRepo$Entry;->pkg:Ljava/lang/String;

    invoke-static {v0, v1}, Lio/github/ybshayu/ns/data/AppRepo;->openSystemUninstaller(Landroid/content/Context;Ljava/lang/String;)V

    .line 404
    iget-object v0, p0, Lio/github/ybshayu/ns/ui/page/AppsPage$11$1;->this$1:Lio/github/ybshayu/ns/ui/page/AppsPage$11;

    iget-object v0, v0, Lio/github/ybshayu/ns/ui/page/AppsPage$11;->this$0:Lio/github/ybshayu/ns/ui/page/AppsPage;

    iget-object v0, v0, Lio/github/ybshayu/ns/ui/page/AppsPage;->host:Lio/github/ybshayu/ns/ui/page/Page$Host;

    if-eqz v0, :cond_2

    iget-object v0, p0, Lio/github/ybshayu/ns/ui/page/AppsPage$11$1;->this$1:Lio/github/ybshayu/ns/ui/page/AppsPage$11;

    iget-object v0, v0, Lio/github/ybshayu/ns/ui/page/AppsPage$11;->this$0:Lio/github/ybshayu/ns/ui/page/AppsPage;

    iget-object v0, v0, Lio/github/ybshayu/ns/ui/page/AppsPage;->host:Lio/github/ybshayu/ns/ui/page/Page$Host;

    const-string v1, "\u8bf7\u5728\u5f39\u51fa\u7684\u9875\u9762\u786e\u8ba4\u5378\u8f7d"

    invoke-interface {v0, v1}, Lio/github/ybshayu/ns/ui/page/Page$Host;->toast(Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 405
    :catchall_0
    move-exception v0

    .line 406
    iget-object v0, p0, Lio/github/ybshayu/ns/ui/page/AppsPage$11$1;->this$1:Lio/github/ybshayu/ns/ui/page/AppsPage$11;

    iget-object v0, v0, Lio/github/ybshayu/ns/ui/page/AppsPage$11;->this$0:Lio/github/ybshayu/ns/ui/page/AppsPage;

    iget-object v0, v0, Lio/github/ybshayu/ns/ui/page/AppsPage;->host:Lio/github/ybshayu/ns/ui/page/Page$Host;

    if-eqz v0, :cond_2

    iget-object v0, p0, Lio/github/ybshayu/ns/ui/page/AppsPage$11$1;->this$1:Lio/github/ybshayu/ns/ui/page/AppsPage$11;

    iget-object v0, v0, Lio/github/ybshayu/ns/ui/page/AppsPage$11;->this$0:Lio/github/ybshayu/ns/ui/page/AppsPage;

    iget-object v0, v0, Lio/github/ybshayu/ns/ui/page/AppsPage;->host:Lio/github/ybshayu/ns/ui/page/Page$Host;

    const-string v1, "\u65e0\u6cd5\u5378\u8f7d\u8be5\u5e94\u7528"

    invoke-interface {v0, v1}, Lio/github/ybshayu/ns/ui/page/Page$Host;->toast(Ljava/lang/String;)V

    .line 407
    :cond_2
    :goto_0
    goto :goto_1

    .line 409
    :cond_3
    iget-object v0, p0, Lio/github/ybshayu/ns/ui/page/AppsPage$11$1;->this$1:Lio/github/ybshayu/ns/ui/page/AppsPage$11;

    iget-object v0, v0, Lio/github/ybshayu/ns/ui/page/AppsPage$11;->this$0:Lio/github/ybshayu/ns/ui/page/AppsPage;

    iget-object v0, v0, Lio/github/ybshayu/ns/ui/page/AppsPage;->host:Lio/github/ybshayu/ns/ui/page/Page$Host;

    if-eqz v0, :cond_4

    iget-object v0, p0, Lio/github/ybshayu/ns/ui/page/AppsPage$11$1;->this$1:Lio/github/ybshayu/ns/ui/page/AppsPage$11;

    iget-object v0, v0, Lio/github/ybshayu/ns/ui/page/AppsPage$11;->this$0:Lio/github/ybshayu/ns/ui/page/AppsPage;

    iget-object v0, v0, Lio/github/ybshayu/ns/ui/page/AppsPage;->host:Lio/github/ybshayu/ns/ui/page/Page$Host;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "root \u5378\u8f7d\u5931\u8d25\uff1a"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lio/github/ybshayu/ns/ui/page/AppsPage$11$1;->this$1:Lio/github/ybshayu/ns/ui/page/AppsPage$11;

    iget-object v2, v2, Lio/github/ybshayu/ns/ui/page/AppsPage$11;->val$e:Lio/github/ybshayu/ns/data/AppRepo$Entry;

    iget-object v2, v2, Lio/github/ybshayu/ns/data/AppRepo$Entry;->label:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Lio/github/ybshayu/ns/ui/page/Page$Host;->toast(Ljava/lang/String;)V

    .line 411
    :cond_4
    :goto_1
    return-void
.end method
