.class Lio/github/ybshayu/ns/data/ConnectivityProvider$2;
.super Landroid/content/BroadcastReceiver;
.source "ConnectivityProvider.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/github/ybshayu/ns/data/ConnectivityProvider;->start()V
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

    .line 73
    iput-object p1, p0, Lio/github/ybshayu/ns/data/ConnectivityProvider$2;->this$0:Lio/github/ybshayu/ns/data/ConnectivityProvider;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 0

    .line 76
    iget-object p1, p0, Lio/github/ybshayu/ns/data/ConnectivityProvider$2;->this$0:Lio/github/ybshayu/ns/data/ConnectivityProvider;

    invoke-static {p1}, Lio/github/ybshayu/ns/data/ConnectivityProvider;->access$200(Lio/github/ybshayu/ns/data/ConnectivityProvider;)V

    .line 77
    return-void
.end method
