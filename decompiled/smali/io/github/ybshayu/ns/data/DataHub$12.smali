.class Lio/github/ybshayu/ns/data/DataHub$12;
.super Ljava/lang/Object;
.source "DataHub.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lio/github/ybshayu/ns/data/DataHub;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lio/github/ybshayu/ns/data/DataHub;


# direct methods
.method constructor <init>(Lio/github/ybshayu/ns/data/DataHub;)V
    .locals 0

    .line 904
    iput-object p1, p0, Lio/github/ybshayu/ns/data/DataHub$12;->this$0:Lio/github/ybshayu/ns/data/DataHub;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 906
    iget-object v0, p0, Lio/github/ybshayu/ns/data/DataHub$12;->this$0:Lio/github/ybshayu/ns/data/DataHub;

    invoke-static {v0}, Lio/github/ybshayu/ns/data/DataHub;->access$1300(Lio/github/ybshayu/ns/data/DataHub;)Lio/github/ybshayu/ns/binder/BtMusicClient;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 908
    :try_start_0
    iget-object v0, p0, Lio/github/ybshayu/ns/data/DataHub$12;->this$0:Lio/github/ybshayu/ns/data/DataHub;

    invoke-static {v0}, Lio/github/ybshayu/ns/data/DataHub;->access$1300(Lio/github/ybshayu/ns/data/DataHub;)Lio/github/ybshayu/ns/binder/BtMusicClient;

    move-result-object v0

    invoke-virtual {v0}, Lio/github/ybshayu/ns/binder/BtMusicClient;->unregister()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 910
    goto :goto_0

    .line 909
    :catchall_0
    move-exception v0

    .line 912
    :cond_0
    :goto_0
    iget-object v0, p0, Lio/github/ybshayu/ns/data/DataHub$12;->this$0:Lio/github/ybshayu/ns/data/DataHub;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lio/github/ybshayu/ns/data/DataHub;->access$1302(Lio/github/ybshayu/ns/data/DataHub;Lio/github/ybshayu/ns/binder/BtMusicClient;)Lio/github/ybshayu/ns/binder/BtMusicClient;

    .line 913
    iget-object v0, p0, Lio/github/ybshayu/ns/data/DataHub$12;->this$0:Lio/github/ybshayu/ns/data/DataHub;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lio/github/ybshayu/ns/data/DataHub;->access$1402(Lio/github/ybshayu/ns/data/DataHub;I)I

    .line 914
    iget-object v0, p0, Lio/github/ybshayu/ns/data/DataHub$12;->this$0:Lio/github/ybshayu/ns/data/DataHub;

    invoke-static {v0}, Lio/github/ybshayu/ns/data/DataHub;->access$300(Lio/github/ybshayu/ns/data/DataHub;)Landroid/os/Handler;

    move-result-object v0

    iget-object v1, p0, Lio/github/ybshayu/ns/data/DataHub$12;->this$0:Lio/github/ybshayu/ns/data/DataHub;

    invoke-static {v1}, Lio/github/ybshayu/ns/data/DataHub;->access$1500(Lio/github/ybshayu/ns/data/DataHub;)Ljava/lang/Runnable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 915
    iget-object v0, p0, Lio/github/ybshayu/ns/data/DataHub$12;->this$0:Lio/github/ybshayu/ns/data/DataHub;

    invoke-static {v0}, Lio/github/ybshayu/ns/data/DataHub;->access$400(Lio/github/ybshayu/ns/data/DataHub;)V

    .line 916
    return-void
.end method
