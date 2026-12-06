.class Lio/github/ybshayu/ns/ui/page/AppsPage$6;
.super Ljava/lang/Object;
.source "AppsPage.java"

# interfaces
.implements Landroid/view/View$OnLongClickListener;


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

    .line 293
    iput-object p1, p0, Lio/github/ybshayu/ns/ui/page/AppsPage$6;->this$0:Lio/github/ybshayu/ns/ui/page/AppsPage;

    iput-object p2, p0, Lio/github/ybshayu/ns/ui/page/AppsPage$6;->val$e:Lio/github/ybshayu/ns/data/AppRepo$Entry;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onLongClick(Landroid/view/View;)Z
    .locals 2

    .line 295
    iget-object p1, p0, Lio/github/ybshayu/ns/ui/page/AppsPage$6;->this$0:Lio/github/ybshayu/ns/ui/page/AppsPage;

    invoke-static {p1}, Lio/github/ybshayu/ns/ui/page/AppsPage;->access$200(Lio/github/ybshayu/ns/ui/page/AppsPage;)Z

    move-result p1

    const/4 v0, 0x1

    if-eqz p1, :cond_0

    return v0

    .line 296
    :cond_0
    iget-object p1, p0, Lio/github/ybshayu/ns/ui/page/AppsPage$6;->this$0:Lio/github/ybshayu/ns/ui/page/AppsPage;

    iget-object v1, p0, Lio/github/ybshayu/ns/ui/page/AppsPage$6;->val$e:Lio/github/ybshayu/ns/data/AppRepo$Entry;

    invoke-static {p1, v1}, Lio/github/ybshayu/ns/ui/page/AppsPage;->access$500(Lio/github/ybshayu/ns/ui/page/AppsPage;Lio/github/ybshayu/ns/data/AppRepo$Entry;)V

    .line 297
    return v0
.end method
