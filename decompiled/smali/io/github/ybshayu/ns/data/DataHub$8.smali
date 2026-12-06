.class Lio/github/ybshayu/ns/data/DataHub$8;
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

    .line 876
    iput-object p1, p0, Lio/github/ybshayu/ns/data/DataHub$8;->this$0:Lio/github/ybshayu/ns/data/DataHub;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .line 878
    iget-object v0, p0, Lio/github/ybshayu/ns/data/DataHub$8;->this$0:Lio/github/ybshayu/ns/data/DataHub;

    invoke-static {v0}, Lio/github/ybshayu/ns/data/DataHub;->access$900(Lio/github/ybshayu/ns/data/DataHub;)Lio/github/ybshayu/ns/data/VehicleProvider;

    move-result-object v0

    if-nez v0, :cond_0

    return-void

    .line 879
    :cond_0
    iget-object v0, p0, Lio/github/ybshayu/ns/data/DataHub$8;->this$0:Lio/github/ybshayu/ns/data/DataHub;

    invoke-static {v0}, Lio/github/ybshayu/ns/data/DataHub;->access$900(Lio/github/ybshayu/ns/data/DataHub;)Lio/github/ybshayu/ns/data/VehicleProvider;

    move-result-object v0

    invoke-virtual {v0}, Lio/github/ybshayu/ns/data/VehicleProvider;->stop()V

    .line 880
    iget-object v0, p0, Lio/github/ybshayu/ns/data/DataHub$8;->this$0:Lio/github/ybshayu/ns/data/DataHub;

    invoke-static {v0}, Lio/github/ybshayu/ns/data/DataHub;->access$900(Lio/github/ybshayu/ns/data/DataHub;)Lio/github/ybshayu/ns/data/VehicleProvider;

    move-result-object v0

    invoke-virtual {v0}, Lio/github/ybshayu/ns/data/VehicleProvider;->start()V

    .line 881
    return-void
.end method
