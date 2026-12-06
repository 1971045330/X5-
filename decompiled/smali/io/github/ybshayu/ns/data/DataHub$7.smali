.class Lio/github/ybshayu/ns/data/DataHub$7;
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

    .line 856
    iput-object p1, p0, Lio/github/ybshayu/ns/data/DataHub$7;->this$0:Lio/github/ybshayu/ns/data/DataHub;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 858
    iget-object v0, p0, Lio/github/ybshayu/ns/data/DataHub$7;->this$0:Lio/github/ybshayu/ns/data/DataHub;

    invoke-static {v0}, Lio/github/ybshayu/ns/data/DataHub;->access$000(Lio/github/ybshayu/ns/data/DataHub;)Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 859
    :cond_0
    iget-object v0, p0, Lio/github/ybshayu/ns/data/DataHub$7;->this$0:Lio/github/ybshayu/ns/data/DataHub;

    invoke-static {v0}, Lio/github/ybshayu/ns/data/DataHub;->access$800(Lio/github/ybshayu/ns/data/DataHub;)V

    .line 860
    iget-object v0, p0, Lio/github/ybshayu/ns/data/DataHub$7;->this$0:Lio/github/ybshayu/ns/data/DataHub;

    invoke-static {v0}, Lio/github/ybshayu/ns/data/DataHub;->access$300(Lio/github/ybshayu/ns/data/DataHub;)Landroid/os/Handler;

    move-result-object v0

    const-wide/16 v1, 0x7530

    invoke-virtual {v0, p0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 861
    return-void
.end method
