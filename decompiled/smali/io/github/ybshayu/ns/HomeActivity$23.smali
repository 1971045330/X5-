.class Lio/github/ybshayu/ns/HomeActivity$23;
.super Ljava/lang/Object;
.source "HomeActivity.java"

# interfaces
.implements Lio/github/ybshayu/ns/ui/page/AppsPage$Listener;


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

    .line 723
    iput-object p1, p0, Lio/github/ybshayu/ns/HomeActivity$23;->this$0:Lio/github/ybshayu/ns/HomeActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onApp(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    .line 725
    iget-object v0, p0, Lio/github/ybshayu/ns/HomeActivity$23;->this$0:Lio/github/ybshayu/ns/HomeActivity;

    invoke-static {v0, p1, p2}, Lio/github/ybshayu/ns/HomeActivity;->access$2100(Lio/github/ybshayu/ns/HomeActivity;Ljava/lang/String;Ljava/lang/String;)V

    .line 726
    return-void
.end method

.method public onFavChanged()V
    .locals 1

    .line 729
    iget-object v0, p0, Lio/github/ybshayu/ns/HomeActivity$23;->this$0:Lio/github/ybshayu/ns/HomeActivity;

    invoke-static {v0}, Lio/github/ybshayu/ns/HomeActivity;->access$2000(Lio/github/ybshayu/ns/HomeActivity;)Lio/github/ybshayu/ns/ui/home/HomeScreen;

    move-result-object v0

    invoke-virtual {v0}, Lio/github/ybshayu/ns/ui/home/HomeScreen;->refreshApps()V

    .line 730
    return-void
.end method
