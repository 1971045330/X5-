.class Lio/github/ybshayu/ns/ui/page/AppsPage$1;
.super Ljava/lang/Object;
.source "AppsPage.java"

# interfaces
.implements Landroid/view/ViewTreeObserver$OnScrollChangedListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/github/ybshayu/ns/ui/page/AppsPage;-><init>(Landroid/content/Context;Lio/github/ybshayu/ns/data/AppRepo;Lio/github/ybshayu/ns/data/Prefs;)V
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

    .line 118
    iput-object p1, p0, Lio/github/ybshayu/ns/ui/page/AppsPage$1;->this$0:Lio/github/ybshayu/ns/ui/page/AppsPage;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onScrollChanged()V
    .locals 1

    .line 120
    iget-object v0, p0, Lio/github/ybshayu/ns/ui/page/AppsPage$1;->this$0:Lio/github/ybshayu/ns/ui/page/AppsPage;

    invoke-static {v0}, Lio/github/ybshayu/ns/ui/page/AppsPage;->access$000(Lio/github/ybshayu/ns/ui/page/AppsPage;)V

    .line 121
    return-void
.end method
