.class Lio/github/ybshayu/ns/ui/page/Page$1;
.super Ljava/lang/Object;
.source "Page.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/github/ybshayu/ns/ui/page/Page;-><init>(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lio/github/ybshayu/ns/ui/page/Page;


# direct methods
.method constructor <init>(Lio/github/ybshayu/ns/ui/page/Page;)V
    .locals 0

    .line 69
    iput-object p1, p0, Lio/github/ybshayu/ns/ui/page/Page$1;->this$0:Lio/github/ybshayu/ns/ui/page/Page;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 0

    .line 71
    iget-object p1, p0, Lio/github/ybshayu/ns/ui/page/Page$1;->this$0:Lio/github/ybshayu/ns/ui/page/Page;

    iget-object p1, p1, Lio/github/ybshayu/ns/ui/page/Page;->host:Lio/github/ybshayu/ns/ui/page/Page$Host;

    if-eqz p1, :cond_0

    iget-object p1, p0, Lio/github/ybshayu/ns/ui/page/Page$1;->this$0:Lio/github/ybshayu/ns/ui/page/Page;

    iget-object p1, p1, Lio/github/ybshayu/ns/ui/page/Page;->host:Lio/github/ybshayu/ns/ui/page/Page$Host;

    invoke-interface {p1}, Lio/github/ybshayu/ns/ui/page/Page$Host;->onBack()V

    .line 72
    :cond_0
    return-void
.end method
