.class Lio/github/ybshayu/ns/ui/page/AppsPage$9;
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


# direct methods
.method constructor <init>(Lio/github/ybshayu/ns/ui/page/AppsPage;)V
    .locals 0

    .line 349
    iput-object p1, p0, Lio/github/ybshayu/ns/ui/page/AppsPage$9;->this$0:Lio/github/ybshayu/ns/ui/page/AppsPage;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 0

    .line 351
    iget-object p1, p0, Lio/github/ybshayu/ns/ui/page/AppsPage$9;->this$0:Lio/github/ybshayu/ns/ui/page/AppsPage;

    invoke-virtual {p1}, Lio/github/ybshayu/ns/ui/page/AppsPage;->dismissUninstallOverlay()V

    .line 352
    return-void
.end method
