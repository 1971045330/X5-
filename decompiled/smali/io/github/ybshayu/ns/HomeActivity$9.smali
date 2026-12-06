.class Lio/github/ybshayu/ns/HomeActivity$9;
.super Ljava/lang/Object;
.source "HomeActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/github/ybshayu/ns/HomeActivity;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lio/github/ybshayu/ns/HomeActivity;


# direct methods
.method constructor <init>(Lio/github/ybshayu/ns/HomeActivity;)V
    .locals 0

    .line 298
    iput-object p1, p0, Lio/github/ybshayu/ns/HomeActivity$9;->this$0:Lio/github/ybshayu/ns/HomeActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 300
    iget-object v0, p0, Lio/github/ybshayu/ns/HomeActivity$9;->this$0:Lio/github/ybshayu/ns/HomeActivity;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lio/github/ybshayu/ns/HomeActivity;->access$1000(Lio/github/ybshayu/ns/HomeActivity;I)V

    .line 301
    iget-object v0, p0, Lio/github/ybshayu/ns/HomeActivity$9;->this$0:Lio/github/ybshayu/ns/HomeActivity;

    invoke-static {v0}, Lio/github/ybshayu/ns/HomeActivity;->access$900(Lio/github/ybshayu/ns/HomeActivity;)[Lio/github/ybshayu/ns/ui/page/Page;

    move-result-object v0

    aget-object v0, v0, v1

    instance-of v0, v0, Lio/github/ybshayu/ns/ui/page/AppsPage;

    if-eqz v0, :cond_0

    .line 302
    iget-object v0, p0, Lio/github/ybshayu/ns/HomeActivity$9;->this$0:Lio/github/ybshayu/ns/HomeActivity;

    invoke-static {v0}, Lio/github/ybshayu/ns/HomeActivity;->access$900(Lio/github/ybshayu/ns/HomeActivity;)[Lio/github/ybshayu/ns/ui/page/Page;

    move-result-object v0

    aget-object v0, v0, v1

    check-cast v0, Lio/github/ybshayu/ns/ui/page/AppsPage;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lio/github/ybshayu/ns/ui/page/AppsPage;->setArrangeMode(Z)V

    .line 304
    :cond_0
    return-void
.end method
