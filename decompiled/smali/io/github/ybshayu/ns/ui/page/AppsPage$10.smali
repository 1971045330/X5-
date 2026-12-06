.class Lio/github/ybshayu/ns/ui/page/AppsPage$10;
.super Ljava/lang/Object;
.source "AppsPage.java"

# interfaces
.implements Ljava/lang/Runnable;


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

    .line 363
    iput-object p1, p0, Lio/github/ybshayu/ns/ui/page/AppsPage$10;->this$0:Lio/github/ybshayu/ns/ui/page/AppsPage;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .line 365
    iget-object v0, p0, Lio/github/ybshayu/ns/ui/page/AppsPage$10;->this$0:Lio/github/ybshayu/ns/ui/page/AppsPage;

    invoke-virtual {v0}, Lio/github/ybshayu/ns/ui/page/AppsPage;->dismissUninstallOverlay()V

    .line 366
    return-void
.end method
