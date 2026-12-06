.class Lio/github/ybshayu/ns/ui/page/AppsPage$7;
.super Ljava/lang/Object;
.source "AppsPage.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/github/ybshayu/ns/ui/page/AppsPage;->showUninstallOverlay(Lio/github/ybshayu/ns/data/AppRepo$Entry;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lio/github/ybshayu/ns/ui/page/AppsPage;

.field final synthetic val$e:Lio/github/ybshayu/ns/data/AppRepo$Entry;


# direct methods
.method constructor <init>(Lio/github/ybshayu/ns/ui/page/AppsPage;Lio/github/ybshayu/ns/data/AppRepo$Entry;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 326
    iput-object p1, p0, Lio/github/ybshayu/ns/ui/page/AppsPage$7;->this$0:Lio/github/ybshayu/ns/ui/page/AppsPage;

    iput-object p2, p0, Lio/github/ybshayu/ns/ui/page/AppsPage$7;->val$e:Lio/github/ybshayu/ns/data/AppRepo$Entry;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 328
    iget-object p1, p0, Lio/github/ybshayu/ns/ui/page/AppsPage$7;->this$0:Lio/github/ybshayu/ns/ui/page/AppsPage;

    invoke-virtual {p1}, Lio/github/ybshayu/ns/ui/page/AppsPage;->dismissUninstallOverlay()V

    .line 329
    iget-object p1, p0, Lio/github/ybshayu/ns/ui/page/AppsPage$7;->this$0:Lio/github/ybshayu/ns/ui/page/AppsPage;

    invoke-static {p1}, Lio/github/ybshayu/ns/ui/page/AppsPage;->access$600(Lio/github/ybshayu/ns/ui/page/AppsPage;)Lio/github/ybshayu/ns/data/Prefs;

    move-result-object p1

    if-nez p1, :cond_0

    return-void

    .line 330
    :cond_0
    iget-object p1, p0, Lio/github/ybshayu/ns/ui/page/AppsPage$7;->this$0:Lio/github/ybshayu/ns/ui/page/AppsPage;

    invoke-static {p1}, Lio/github/ybshayu/ns/ui/page/AppsPage;->access$600(Lio/github/ybshayu/ns/ui/page/AppsPage;)Lio/github/ybshayu/ns/data/Prefs;

    move-result-object p1

    iget-object v0, p0, Lio/github/ybshayu/ns/ui/page/AppsPage$7;->val$e:Lio/github/ybshayu/ns/data/AppRepo$Entry;

    iget-object v0, v0, Lio/github/ybshayu/ns/data/AppRepo$Entry;->pkg:Ljava/lang/String;

    invoke-virtual {p1, v0}, Lio/github/ybshayu/ns/data/Prefs;->toggleFav(Ljava/lang/String;)Z

    move-result p1

    .line 331
    iget-object v0, p0, Lio/github/ybshayu/ns/ui/page/AppsPage$7;->this$0:Lio/github/ybshayu/ns/ui/page/AppsPage;

    iget-object v0, v0, Lio/github/ybshayu/ns/ui/page/AppsPage;->host:Lio/github/ybshayu/ns/ui/page/Page$Host;

    if-eqz v0, :cond_2

    .line 332
    iget-object v0, p0, Lio/github/ybshayu/ns/ui/page/AppsPage$7;->this$0:Lio/github/ybshayu/ns/ui/page/AppsPage;

    iget-object v0, v0, Lio/github/ybshayu/ns/ui/page/AppsPage;->host:Lio/github/ybshayu/ns/ui/page/Page$Host;

    if-eqz p1, :cond_1

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lio/github/ybshayu/ns/ui/page/AppsPage$7;->val$e:Lio/github/ybshayu/ns/data/AppRepo$Entry;

    iget-object v1, v1, Lio/github/ybshayu/ns/data/AppRepo$Entry;->label:Ljava/lang/String;

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " \u5df2\u8bbe\u4e3a\u5e38\u7528"

    goto :goto_0

    :cond_1
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lio/github/ybshayu/ns/ui/page/AppsPage$7;->val$e:Lio/github/ybshayu/ns/data/AppRepo$Entry;

    iget-object v1, v1, Lio/github/ybshayu/ns/data/AppRepo$Entry;->label:Ljava/lang/String;

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " \u5df2\u53d6\u6d88\u5e38\u7528"

    :goto_0
    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-interface {v0, p1}, Lio/github/ybshayu/ns/ui/page/Page$Host;->toast(Ljava/lang/String;)V

    .line 334
    :cond_2
    iget-object p1, p0, Lio/github/ybshayu/ns/ui/page/AppsPage$7;->this$0:Lio/github/ybshayu/ns/ui/page/AppsPage;

    invoke-static {p1}, Lio/github/ybshayu/ns/ui/page/AppsPage;->access$400(Lio/github/ybshayu/ns/ui/page/AppsPage;)Lio/github/ybshayu/ns/ui/page/AppsPage$Listener;

    move-result-object p1

    if-eqz p1, :cond_3

    iget-object p1, p0, Lio/github/ybshayu/ns/ui/page/AppsPage$7;->this$0:Lio/github/ybshayu/ns/ui/page/AppsPage;

    invoke-static {p1}, Lio/github/ybshayu/ns/ui/page/AppsPage;->access$400(Lio/github/ybshayu/ns/ui/page/AppsPage;)Lio/github/ybshayu/ns/ui/page/AppsPage$Listener;

    move-result-object p1

    invoke-interface {p1}, Lio/github/ybshayu/ns/ui/page/AppsPage$Listener;->onFavChanged()V

    .line 335
    :cond_3
    return-void
.end method
