.class Lio/github/ybshayu/ns/data/DataHub$5;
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

    .line 596
    iput-object p1, p0, Lio/github/ybshayu/ns/data/DataHub$5;->this$0:Lio/github/ybshayu/ns/data/DataHub;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 599
    iget-object v0, p0, Lio/github/ybshayu/ns/data/DataHub$5;->this$0:Lio/github/ybshayu/ns/data/DataHub;

    invoke-static {v0}, Lio/github/ybshayu/ns/data/DataHub;->access$000(Lio/github/ybshayu/ns/data/DataHub;)Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 601
    :cond_0
    :try_start_0
    iget-object v0, p0, Lio/github/ybshayu/ns/data/DataHub$5;->this$0:Lio/github/ybshayu/ns/data/DataHub;

    invoke-static {v0}, Lio/github/ybshayu/ns/data/DataHub;->access$700(Lio/github/ybshayu/ns/data/DataHub;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 604
    goto :goto_0

    .line 602
    :catchall_0
    move-exception v0

    .line 603
    iget-object v1, p0, Lio/github/ybshayu/ns/data/DataHub$5;->this$0:Lio/github/ybshayu/ns/data/DataHub;

    invoke-virtual {v1}, Lio/github/ybshayu/ns/data/DataHub;->fl()Lio/github/ybshayu/ns/diag/FlightLog;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\u4ef2\u88c1\u5f02\u5e38: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v2, "SRC"

    invoke-virtual {v1, v2, v0}, Lio/github/ybshayu/ns/diag/FlightLog;->log(Ljava/lang/String;Ljava/lang/String;)V

    .line 605
    :goto_0
    iget-object v0, p0, Lio/github/ybshayu/ns/data/DataHub$5;->this$0:Lio/github/ybshayu/ns/data/DataHub;

    invoke-static {v0}, Lio/github/ybshayu/ns/data/DataHub;->access$300(Lio/github/ybshayu/ns/data/DataHub;)Landroid/os/Handler;

    move-result-object v0

    const-wide/16 v1, 0x3e8

    invoke-virtual {v0, p0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 606
    return-void
.end method
