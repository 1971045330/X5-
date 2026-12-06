.class Lio/github/ybshayu/ns/ui/page/AppsPage$12;
.super Ljava/lang/Object;
.source "AppsPage.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/github/ybshayu/ns/ui/page/AppsPage;->buildArrangeFab()V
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

    .line 447
    iput-object p1, p0, Lio/github/ybshayu/ns/ui/page/AppsPage$12;->this$0:Lio/github/ybshayu/ns/ui/page/AppsPage;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 449
    iget-object p1, p0, Lio/github/ybshayu/ns/ui/page/AppsPage$12;->this$0:Lio/github/ybshayu/ns/ui/page/AppsPage;

    invoke-static {p1}, Lio/github/ybshayu/ns/ui/page/AppsPage;->access$200(Lio/github/ybshayu/ns/ui/page/AppsPage;)Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    invoke-virtual {p1, v0}, Lio/github/ybshayu/ns/ui/page/AppsPage;->setArrangeMode(Z)V

    .line 450
    return-void
.end method
