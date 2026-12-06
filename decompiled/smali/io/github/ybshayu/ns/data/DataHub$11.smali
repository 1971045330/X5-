.class Lio/github/ybshayu/ns/data/DataHub$11;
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

    .line 897
    iput-object p1, p0, Lio/github/ybshayu/ns/data/DataHub$11;->this$0:Lio/github/ybshayu/ns/data/DataHub;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .line 899
    iget-object v0, p0, Lio/github/ybshayu/ns/data/DataHub$11;->this$0:Lio/github/ybshayu/ns/data/DataHub;

    invoke-static {v0}, Lio/github/ybshayu/ns/data/DataHub;->access$1200(Lio/github/ybshayu/ns/data/DataHub;)Lio/github/ybshayu/ns/data/SettingsProvider;

    move-result-object v0

    if-nez v0, :cond_0

    return-void

    .line 900
    :cond_0
    iget-object v0, p0, Lio/github/ybshayu/ns/data/DataHub$11;->this$0:Lio/github/ybshayu/ns/data/DataHub;

    invoke-static {v0}, Lio/github/ybshayu/ns/data/DataHub;->access$1200(Lio/github/ybshayu/ns/data/DataHub;)Lio/github/ybshayu/ns/data/SettingsProvider;

    move-result-object v0

    invoke-virtual {v0}, Lio/github/ybshayu/ns/data/SettingsProvider;->stop()V

    .line 901
    iget-object v0, p0, Lio/github/ybshayu/ns/data/DataHub$11;->this$0:Lio/github/ybshayu/ns/data/DataHub;

    invoke-static {v0}, Lio/github/ybshayu/ns/data/DataHub;->access$1200(Lio/github/ybshayu/ns/data/DataHub;)Lio/github/ybshayu/ns/data/SettingsProvider;

    move-result-object v0

    invoke-virtual {v0}, Lio/github/ybshayu/ns/data/SettingsProvider;->start()V

    .line 902
    return-void
.end method
