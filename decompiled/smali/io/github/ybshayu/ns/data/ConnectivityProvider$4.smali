.class Lio/github/ybshayu/ns/data/ConnectivityProvider$4;
.super Ljava/lang/Object;
.source "ConnectivityProvider.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/github/ybshayu/ns/data/ConnectivityProvider;->submitRefresh()V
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

    .line 113
    iput-object p1, p0, Lio/github/ybshayu/ns/data/ConnectivityProvider$4;->this$0:Lio/github/ybshayu/ns/data/ConnectivityProvider;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .line 116
    iget-object v0, p0, Lio/github/ybshayu/ns/data/ConnectivityProvider$4;->this$0:Lio/github/ybshayu/ns/data/ConnectivityProvider;

    invoke-virtual {v0}, Lio/github/ybshayu/ns/data/ConnectivityProvider;->refresh()V

    .line 117
    return-void
.end method
