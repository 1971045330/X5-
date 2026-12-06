.class Lio/github/ybshayu/ns/data/DataHub$1;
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

    .line 419
    iput-object p1, p0, Lio/github/ybshayu/ns/data/DataHub$1;->this$0:Lio/github/ybshayu/ns/data/DataHub;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 7

    .line 422
    iget-object v0, p0, Lio/github/ybshayu/ns/data/DataHub$1;->this$0:Lio/github/ybshayu/ns/data/DataHub;

    invoke-static {v0}, Lio/github/ybshayu/ns/data/DataHub;->access$000(Lio/github/ybshayu/ns/data/DataHub;)Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 423
    :cond_0
    iget-object v0, p0, Lio/github/ybshayu/ns/data/DataHub$1;->this$0:Lio/github/ybshayu/ns/data/DataHub;

    invoke-static {v0}, Lio/github/ybshayu/ns/data/DataHub;->access$100(Lio/github/ybshayu/ns/data/DataHub;)Ljava/util/HashMap;

    move-result-object v0

    monitor-enter v0

    .line 424
    :try_start_0
    iget-object v1, p0, Lio/github/ybshayu/ns/data/DataHub$1;->this$0:Lio/github/ybshayu/ns/data/DataHub;

    invoke-static {v1}, Lio/github/ybshayu/ns/data/DataHub;->access$200(Lio/github/ybshayu/ns/data/DataHub;)I

    move-result v1

    if-lez v1, :cond_4

    .line 425
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 426
    new-instance v2, Ljava/util/ArrayList;

    iget-object v3, p0, Lio/github/ybshayu/ns/data/DataHub$1;->this$0:Lio/github/ybshayu/ns/data/DataHub;

    .line 428
    invoke-static {v3}, Lio/github/ybshayu/ns/data/DataHub;->access$100(Lio/github/ybshayu/ns/data/DataHub;)Ljava/util/HashMap;

    move-result-object v3

    invoke-virtual {v3}, Ljava/util/HashMap;->entrySet()Ljava/util/Set;

    move-result-object v3

    invoke-direct {v2, v3}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 429
    new-instance v3, Lio/github/ybshayu/ns/data/DataHub$1$1;

    invoke-direct {v3, p0}, Lio/github/ybshayu/ns/data/DataHub$1$1;-><init>(Lio/github/ybshayu/ns/data/DataHub$1;)V

    invoke-static {v2, v3}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    .line 437
    nop

    .line 438
    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    const/4 v3, 0x0

    const/4 v4, 0x0

    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_3

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/Map$Entry;

    .line 439
    add-int/lit8 v6, v4, 0x1

    if-lez v4, :cond_1

    const/16 v4, 0x20

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 440
    :cond_1
    invoke-interface {v5}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v4

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const/16 v4, 0x78

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-interface {v5}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v4

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 441
    const/16 v4, 0xc

    if-lt v6, v4, :cond_2

    goto :goto_1

    .line 442
    :cond_2
    move v4, v6

    goto :goto_0

    .line 443
    :cond_3
    :goto_1
    iget-object v2, p0, Lio/github/ybshayu/ns/data/DataHub$1;->this$0:Lio/github/ybshayu/ns/data/DataHub;

    invoke-virtual {v2}, Lio/github/ybshayu/ns/data/DataHub;->fl()Lio/github/ybshayu/ns/diag/FlightLog;

    move-result-object v2

    const-string v4, "ANAVI"

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "60s KEY_TYPE \u76f4\u65b9\u56fe (\u603b"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v6, p0, Lio/github/ybshayu/ns/data/DataHub$1;->this$0:Lio/github/ybshayu/ns/data/DataHub;

    invoke-static {v6}, Lio/github/ybshayu/ns/data/DataHub;->access$200(Lio/github/ybshayu/ns/data/DataHub;)I

    move-result v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v6, "): "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v4, v1}, Lio/github/ybshayu/ns/diag/FlightLog;->log(Ljava/lang/String;Ljava/lang/String;)V

    .line 444
    iget-object v1, p0, Lio/github/ybshayu/ns/data/DataHub$1;->this$0:Lio/github/ybshayu/ns/data/DataHub;

    invoke-static {v1}, Lio/github/ybshayu/ns/data/DataHub;->access$100(Lio/github/ybshayu/ns/data/DataHub;)Ljava/util/HashMap;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/HashMap;->clear()V

    .line 445
    iget-object v1, p0, Lio/github/ybshayu/ns/data/DataHub$1;->this$0:Lio/github/ybshayu/ns/data/DataHub;

    invoke-static {v1, v3}, Lio/github/ybshayu/ns/data/DataHub;->access$202(Lio/github/ybshayu/ns/data/DataHub;I)I

    .line 447
    :cond_4
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 448
    iget-object v0, p0, Lio/github/ybshayu/ns/data/DataHub$1;->this$0:Lio/github/ybshayu/ns/data/DataHub;

    invoke-static {v0}, Lio/github/ybshayu/ns/data/DataHub;->access$300(Lio/github/ybshayu/ns/data/DataHub;)Landroid/os/Handler;

    move-result-object v0

    const-wide/32 v1, 0xea60

    invoke-virtual {v0, p0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 449
    return-void

    .line 447
    :catchall_0
    move-exception v1

    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_3

    :goto_2
    throw v1

    :goto_3
    goto :goto_2
.end method
