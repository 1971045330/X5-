.class Lio/github/ybshayu/ns/data/AirProvider$1;
.super Ljava/lang/Object;
.source "AirProvider.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/github/ybshayu/ns/data/AirProvider;->start()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lio/github/ybshayu/ns/data/AirProvider;


# direct methods
.method constructor <init>(Lio/github/ybshayu/ns/data/AirProvider;)V
    .locals 0

    .line 35
    iput-object p1, p0, Lio/github/ybshayu/ns/data/AirProvider$1;->this$0:Lio/github/ybshayu/ns/data/AirProvider;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 39
    :try_start_0
    iget-object v0, p0, Lio/github/ybshayu/ns/data/AirProvider$1;->this$0:Lio/github/ybshayu/ns/data/AirProvider;

    invoke-static {}, Lio/github/ybshayu/ns/binder/AirClient;->connect()Lio/github/ybshayu/ns/binder/AirClient;

    move-result-object v1

    invoke-static {v0, v1}, Lio/github/ybshayu/ns/data/AirProvider;->access$002(Lio/github/ybshayu/ns/data/AirProvider;Lio/github/ybshayu/ns/binder/AirClient;)Lio/github/ybshayu/ns/binder/AirClient;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 42
    goto :goto_0

    .line 40
    :catchall_0
    move-exception v0

    .line 41
    iget-object v0, p0, Lio/github/ybshayu/ns/data/AirProvider$1;->this$0:Lio/github/ybshayu/ns/data/AirProvider;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lio/github/ybshayu/ns/data/AirProvider;->access$002(Lio/github/ybshayu/ns/data/AirProvider;Lio/github/ybshayu/ns/binder/AirClient;)Lio/github/ybshayu/ns/binder/AirClient;

    .line 43
    :goto_0
    iget-object v0, p0, Lio/github/ybshayu/ns/data/AirProvider$1;->this$0:Lio/github/ybshayu/ns/data/AirProvider;

    invoke-static {v0}, Lio/github/ybshayu/ns/data/AirProvider;->access$000(Lio/github/ybshayu/ns/data/AirProvider;)Lio/github/ybshayu/ns/binder/AirClient;

    move-result-object v0

    if-nez v0, :cond_0

    .line 44
    iget-object v0, p0, Lio/github/ybshayu/ns/data/AirProvider$1;->this$0:Lio/github/ybshayu/ns/data/AirProvider;

    iget-object v0, v0, Lio/github/ybshayu/ns/data/AirProvider;->state:Lio/github/ybshayu/ns/data/AirProvider$AirState;

    const/4 v1, 0x0

    iput-boolean v1, v0, Lio/github/ybshayu/ns/data/AirProvider$AirState;->serviceOnline:Z

    .line 45
    return-void

    .line 47
    :cond_0
    iget-object v0, p0, Lio/github/ybshayu/ns/data/AirProvider$1;->this$0:Lio/github/ybshayu/ns/data/AirProvider;

    iget-object v0, v0, Lio/github/ybshayu/ns/data/AirProvider;->state:Lio/github/ybshayu/ns/data/AirProvider$AirState;

    const/4 v1, 0x1

    iput-boolean v1, v0, Lio/github/ybshayu/ns/data/AirProvider$AirState;->serviceOnline:Z

    .line 48
    iget-object v0, p0, Lio/github/ybshayu/ns/data/AirProvider$1;->this$0:Lio/github/ybshayu/ns/data/AirProvider;

    invoke-static {v0}, Lio/github/ybshayu/ns/data/AirProvider;->access$000(Lio/github/ybshayu/ns/data/AirProvider;)Lio/github/ybshayu/ns/binder/AirClient;

    move-result-object v0

    new-instance v1, Lio/github/ybshayu/ns/data/AirProvider$1$1;

    invoke-direct {v1, p0}, Lio/github/ybshayu/ns/data/AirProvider$1$1;-><init>(Lio/github/ybshayu/ns/data/AirProvider$1;)V

    invoke-virtual {v0, v1}, Lio/github/ybshayu/ns/binder/AirClient;->setCallback(Lio/github/ybshayu/ns/binder/AirClient$Callback;)V

    .line 54
    iget-object v0, p0, Lio/github/ybshayu/ns/data/AirProvider$1;->this$0:Lio/github/ybshayu/ns/data/AirProvider;

    invoke-static {v0}, Lio/github/ybshayu/ns/data/AirProvider;->access$000(Lio/github/ybshayu/ns/data/AirProvider;)Lio/github/ybshayu/ns/binder/AirClient;

    move-result-object v1

    invoke-virtual {v1}, Lio/github/ybshayu/ns/binder/AirClient;->register()Z

    move-result v1

    invoke-static {v0, v1}, Lio/github/ybshayu/ns/data/AirProvider;->access$202(Lio/github/ybshayu/ns/data/AirProvider;Z)Z

    .line 55
    iget-object v0, p0, Lio/github/ybshayu/ns/data/AirProvider$1;->this$0:Lio/github/ybshayu/ns/data/AirProvider;

    invoke-virtual {v0}, Lio/github/ybshayu/ns/data/AirProvider;->refresh()V

    .line 56
    return-void
.end method
