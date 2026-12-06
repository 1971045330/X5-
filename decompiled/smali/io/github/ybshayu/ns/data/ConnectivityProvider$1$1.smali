.class Lio/github/ybshayu/ns/data/ConnectivityProvider$1$1;
.super Ljava/lang/Object;
.source "ConnectivityProvider.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/github/ybshayu/ns/data/ConnectivityProvider$1;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lio/github/ybshayu/ns/data/ConnectivityProvider$1;


# direct methods
.method constructor <init>(Lio/github/ybshayu/ns/data/ConnectivityProvider$1;)V
    .locals 0

    .line 46
    iput-object p1, p0, Lio/github/ybshayu/ns/data/ConnectivityProvider$1$1;->this$1:Lio/github/ybshayu/ns/data/ConnectivityProvider$1;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .line 49
    iget-object v0, p0, Lio/github/ybshayu/ns/data/ConnectivityProvider$1$1;->this$1:Lio/github/ybshayu/ns/data/ConnectivityProvider$1;

    iget-object v0, v0, Lio/github/ybshayu/ns/data/ConnectivityProvider$1;->this$0:Lio/github/ybshayu/ns/data/ConnectivityProvider;

    invoke-virtual {v0}, Lio/github/ybshayu/ns/data/ConnectivityProvider;->refresh()V

    .line 50
    return-void
.end method
