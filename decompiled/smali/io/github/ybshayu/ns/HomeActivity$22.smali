.class Lio/github/ybshayu/ns/HomeActivity$22;
.super Ljava/lang/Object;
.source "HomeActivity.java"

# interfaces
.implements Lio/github/ybshayu/ns/ui/page/Page$Host;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/github/ybshayu/ns/HomeActivity;->buildPages()V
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

    .line 699
    iput-object p1, p0, Lio/github/ybshayu/ns/HomeActivity$22;->this$0:Lio/github/ybshayu/ns/HomeActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onBack()V
    .locals 2

    .line 701
    iget-object v0, p0, Lio/github/ybshayu/ns/HomeActivity$22;->this$0:Lio/github/ybshayu/ns/HomeActivity;

    const/4 v1, -0x1

    invoke-static {v0, v1}, Lio/github/ybshayu/ns/HomeActivity;->access$1000(Lio/github/ybshayu/ns/HomeActivity;I)V

    .line 702
    return-void
.end method

.method public overlayHost()Landroid/view/ViewGroup;
    .locals 1

    .line 709
    iget-object v0, p0, Lio/github/ybshayu/ns/HomeActivity$22;->this$0:Lio/github/ybshayu/ns/HomeActivity;

    invoke-static {v0}, Lio/github/ybshayu/ns/HomeActivity;->access$2700(Lio/github/ybshayu/ns/HomeActivity;)Landroid/widget/FrameLayout;

    move-result-object v0

    return-object v0
.end method

.method public toast(Ljava/lang/String;)V
    .locals 1

    .line 705
    iget-object v0, p0, Lio/github/ybshayu/ns/HomeActivity$22;->this$0:Lio/github/ybshayu/ns/HomeActivity;

    invoke-virtual {v0, p1}, Lio/github/ybshayu/ns/HomeActivity;->toast(Ljava/lang/String;)V

    .line 706
    return-void
.end method
