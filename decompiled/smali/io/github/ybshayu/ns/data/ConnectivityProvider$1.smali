.class Lio/github/ybshayu/ns/data/ConnectivityProvider$1;
.super Ljava/lang/Object;
.source "ConnectivityProvider.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lio/github/ybshayu/ns/data/ConnectivityProvider;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lio/github/ybshayu/ns/data/ConnectivityProvider;


# direct methods
.method constructor <init>(Lio/github/ybshayu/ns/data/ConnectivityProvider;)V
    .locals 0

    .line 43
    iput-object p1, p0, Lio/github/ybshayu/ns/data/ConnectivityProvider$1;->this$0:Lio/github/ybshayu/ns/data/ConnectivityProvider;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 46
    iget-object v0, p0, Lio/github/ybshayu/ns/data/ConnectivityProvider$1;->this$0:Lio/github/ybshayu/ns/data/ConnectivityProvider;

    invoke-static {v0}, Lio/github/ybshayu/ns/data/ConnectivityProvider;->access$000(Lio/github/ybshayu/ns/data/ConnectivityProvider;)Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    new-instance v1, Lio/github/ybshayu/ns/data/ConnectivityProvider$1$1;

    invoke-direct {v1, p0}, Lio/github/ybshayu/ns/data/ConnectivityProvider$1$1;-><init>(Lio/github/ybshayu/ns/data/ConnectivityProvider$1;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 52
    iget-object v0, p0, Lio/github/ybshayu/ns/data/ConnectivityProvider$1;->this$0:Lio/github/ybshayu/ns/data/ConnectivityProvider;

    invoke-static {v0}, Lio/github/ybshayu/ns/data/ConnectivityProvider;->access$100(Lio/github/ybshayu/ns/data/ConnectivityProvider;)Landroid/os/Handler;

    move-result-object v0

    const-wide/16 v1, 0xbb8

    invoke-virtual {v0, p0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 53
    return-void
.end method
