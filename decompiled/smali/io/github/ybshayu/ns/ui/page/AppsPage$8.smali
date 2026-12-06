.class Lio/github/ybshayu/ns/ui/page/AppsPage$8;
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

    .line 341
    iput-object p1, p0, Lio/github/ybshayu/ns/ui/page/AppsPage$8;->this$0:Lio/github/ybshayu/ns/ui/page/AppsPage;

    iput-object p2, p0, Lio/github/ybshayu/ns/ui/page/AppsPage$8;->val$e:Lio/github/ybshayu/ns/data/AppRepo$Entry;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 343
    iget-object p1, p0, Lio/github/ybshayu/ns/ui/page/AppsPage$8;->this$0:Lio/github/ybshayu/ns/ui/page/AppsPage;

    invoke-virtual {p1}, Lio/github/ybshayu/ns/ui/page/AppsPage;->dismissUninstallOverlay()V

    .line 344
    iget-object p1, p0, Lio/github/ybshayu/ns/ui/page/AppsPage$8;->this$0:Lio/github/ybshayu/ns/ui/page/AppsPage;

    iget-object v0, p0, Lio/github/ybshayu/ns/ui/page/AppsPage$8;->val$e:Lio/github/ybshayu/ns/data/AppRepo$Entry;

    invoke-static {p1, v0}, Lio/github/ybshayu/ns/ui/page/AppsPage;->access$700(Lio/github/ybshayu/ns/ui/page/AppsPage;Lio/github/ybshayu/ns/data/AppRepo$Entry;)V

    .line 345
    return-void
.end method
