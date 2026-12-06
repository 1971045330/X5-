.class Lio/github/ybshayu/ns/HomeActivity$24;
.super Ljava/lang/Object;
.source "HomeActivity.java"

# interfaces
.implements Lio/github/ybshayu/ns/ui/page/WallpaperPage$Listener;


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

    .line 734
    iput-object p1, p0, Lio/github/ybshayu/ns/HomeActivity$24;->this$0:Lio/github/ybshayu/ns/HomeActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onModeChanged(I)V
    .locals 1

    .line 740
    iget-object p1, p0, Lio/github/ybshayu/ns/HomeActivity$24;->this$0:Lio/github/ybshayu/ns/HomeActivity;

    const/4 v0, 0x1

    invoke-static {p1, v0}, Lio/github/ybshayu/ns/HomeActivity;->access$1500(Lio/github/ybshayu/ns/HomeActivity;Z)V

    .line 741
    return-void
.end method

.method public onWallpaperChanged()V
    .locals 2

    .line 736
    iget-object v0, p0, Lio/github/ybshayu/ns/HomeActivity$24;->this$0:Lio/github/ybshayu/ns/HomeActivity;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lio/github/ybshayu/ns/HomeActivity;->access$1500(Lio/github/ybshayu/ns/HomeActivity;Z)V

    .line 737
    return-void
.end method

.method public toast(Ljava/lang/String;)V
    .locals 1

    .line 744
    iget-object v0, p0, Lio/github/ybshayu/ns/HomeActivity$24;->this$0:Lio/github/ybshayu/ns/HomeActivity;

    invoke-virtual {v0, p1}, Lio/github/ybshayu/ns/HomeActivity;->toast(Ljava/lang/String;)V

    .line 745
    return-void
.end method
