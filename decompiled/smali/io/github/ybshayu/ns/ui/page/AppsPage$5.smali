.class Lio/github/ybshayu/ns/ui/page/AppsPage$5;
.super Ljava/lang/Object;
.source "AppsPage.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/github/ybshayu/ns/ui/page/AppsPage;->item(Landroid/content/Context;Lio/github/ybshayu/ns/data/AppRepo$Entry;)Landroid/view/View;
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

    .line 284
    iput-object p1, p0, Lio/github/ybshayu/ns/ui/page/AppsPage$5;->this$0:Lio/github/ybshayu/ns/ui/page/AppsPage;

    iput-object p2, p0, Lio/github/ybshayu/ns/ui/page/AppsPage$5;->val$e:Lio/github/ybshayu/ns/data/AppRepo$Entry;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 286
    iget-object p1, p0, Lio/github/ybshayu/ns/ui/page/AppsPage$5;->this$0:Lio/github/ybshayu/ns/ui/page/AppsPage;

    invoke-static {p1}, Lio/github/ybshayu/ns/ui/page/AppsPage;->access$200(Lio/github/ybshayu/ns/ui/page/AppsPage;)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 287
    iget-object p1, p0, Lio/github/ybshayu/ns/ui/page/AppsPage$5;->this$0:Lio/github/ybshayu/ns/ui/page/AppsPage;

    iget-object v0, p0, Lio/github/ybshayu/ns/ui/page/AppsPage$5;->val$e:Lio/github/ybshayu/ns/data/AppRepo$Entry;

    iget-object v0, v0, Lio/github/ybshayu/ns/data/AppRepo$Entry;->pkg:Ljava/lang/String;

    invoke-static {p1, v0}, Lio/github/ybshayu/ns/ui/page/AppsPage;->access$300(Lio/github/ybshayu/ns/ui/page/AppsPage;Ljava/lang/String;)V

    .line 288
    return-void

    .line 290
    :cond_0
    iget-object p1, p0, Lio/github/ybshayu/ns/ui/page/AppsPage$5;->this$0:Lio/github/ybshayu/ns/ui/page/AppsPage;

    invoke-static {p1}, Lio/github/ybshayu/ns/ui/page/AppsPage;->access$400(Lio/github/ybshayu/ns/ui/page/AppsPage;)Lio/github/ybshayu/ns/ui/page/AppsPage$Listener;

    move-result-object p1

    if-eqz p1, :cond_1

    iget-object p1, p0, Lio/github/ybshayu/ns/ui/page/AppsPage$5;->this$0:Lio/github/ybshayu/ns/ui/page/AppsPage;

    invoke-static {p1}, Lio/github/ybshayu/ns/ui/page/AppsPage;->access$400(Lio/github/ybshayu/ns/ui/page/AppsPage;)Lio/github/ybshayu/ns/ui/page/AppsPage$Listener;

    move-result-object p1

    iget-object v0, p0, Lio/github/ybshayu/ns/ui/page/AppsPage$5;->val$e:Lio/github/ybshayu/ns/data/AppRepo$Entry;

    iget-object v0, v0, Lio/github/ybshayu/ns/data/AppRepo$Entry;->pkg:Ljava/lang/String;

    iget-object v1, p0, Lio/github/ybshayu/ns/ui/page/AppsPage$5;->val$e:Lio/github/ybshayu/ns/data/AppRepo$Entry;

    iget-object v1, v1, Lio/github/ybshayu/ns/data/AppRepo$Entry;->label:Ljava/lang/String;

    invoke-interface {p1, v0, v1}, Lio/github/ybshayu/ns/ui/page/AppsPage$Listener;->onApp(Ljava/lang/String;Ljava/lang/String;)V

    .line 291
    :cond_1
    return-void
.end method
