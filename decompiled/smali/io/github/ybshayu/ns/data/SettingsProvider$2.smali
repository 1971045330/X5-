.class Lio/github/ybshayu/ns/data/SettingsProvider$2;
.super Ljava/lang/Object;
.source "SettingsProvider.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/github/ybshayu/ns/data/SettingsProvider;->start()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lio/github/ybshayu/ns/data/SettingsProvider;


# direct methods
.method constructor <init>(Lio/github/ybshayu/ns/data/SettingsProvider;)V
    .locals 0

    .line 39
    iput-object p1, p0, Lio/github/ybshayu/ns/data/SettingsProvider$2;->this$0:Lio/github/ybshayu/ns/data/SettingsProvider;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 43
    :try_start_0
    iget-object v0, p0, Lio/github/ybshayu/ns/data/SettingsProvider$2;->this$0:Lio/github/ybshayu/ns/data/SettingsProvider;

    new-instance v1, Lio/github/ybshayu/ns/data/SettingsProvider$2$1;

    invoke-direct {v1, p0}, Lio/github/ybshayu/ns/data/SettingsProvider$2$1;-><init>(Lio/github/ybshayu/ns/data/SettingsProvider$2;)V

    invoke-static {v1}, Lio/github/ybshayu/ns/binder/SettingsClient;->connect(Lio/github/ybshayu/ns/binder/SettingsClient$Listener;)Lio/github/ybshayu/ns/binder/SettingsClient;

    move-result-object v1

    invoke-static {v0, v1}, Lio/github/ybshayu/ns/data/SettingsProvider;->access$202(Lio/github/ybshayu/ns/data/SettingsProvider;Lio/github/ybshayu/ns/binder/SettingsClient;)Lio/github/ybshayu/ns/binder/SettingsClient;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 51
    goto :goto_0

    .line 49
    :catchall_0
    move-exception v0

    .line 50
    iget-object v0, p0, Lio/github/ybshayu/ns/data/SettingsProvider$2;->this$0:Lio/github/ybshayu/ns/data/SettingsProvider;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lio/github/ybshayu/ns/data/SettingsProvider;->access$202(Lio/github/ybshayu/ns/data/SettingsProvider;Lio/github/ybshayu/ns/binder/SettingsClient;)Lio/github/ybshayu/ns/binder/SettingsClient;

    .line 52
    :goto_0
    iget-object v0, p0, Lio/github/ybshayu/ns/data/SettingsProvider$2;->this$0:Lio/github/ybshayu/ns/data/SettingsProvider;

    invoke-static {v0}, Lio/github/ybshayu/ns/data/SettingsProvider;->access$200(Lio/github/ybshayu/ns/data/SettingsProvider;)Lio/github/ybshayu/ns/binder/SettingsClient;

    move-result-object v0

    const-string v1, "DN"

    if-nez v0, :cond_0

    .line 53
    iget-object v0, p0, Lio/github/ybshayu/ns/data/SettingsProvider$2;->this$0:Lio/github/ybshayu/ns/data/SettingsProvider;

    invoke-static {v0}, Lio/github/ybshayu/ns/data/SettingsProvider;->access$400(Lio/github/ybshayu/ns/data/SettingsProvider;)Lio/github/ybshayu/ns/data/DataHub;

    move-result-object v0

    invoke-virtual {v0}, Lio/github/ybshayu/ns/data/DataHub;->fl()Lio/github/ybshayu/ns/diag/FlightLog;

    move-result-object v0

    const-string v2, "IBINDER_SETTINGS \u4e0d\u53ef\u7528"

    invoke-virtual {v0, v1, v2}, Lio/github/ybshayu/ns/diag/FlightLog;->log(Ljava/lang/String;Ljava/lang/String;)V

    .line 54
    return-void

    .line 56
    :cond_0
    iget-object v0, p0, Lio/github/ybshayu/ns/data/SettingsProvider$2;->this$0:Lio/github/ybshayu/ns/data/SettingsProvider;

    invoke-static {v0}, Lio/github/ybshayu/ns/data/SettingsProvider;->access$200(Lio/github/ybshayu/ns/data/SettingsProvider;)Lio/github/ybshayu/ns/binder/SettingsClient;

    move-result-object v2

    invoke-virtual {v2}, Lio/github/ybshayu/ns/binder/SettingsClient;->register()Z

    move-result v2

    invoke-static {v0, v2}, Lio/github/ybshayu/ns/data/SettingsProvider;->access$502(Lio/github/ybshayu/ns/data/SettingsProvider;Z)Z

    .line 57
    iget-object v0, p0, Lio/github/ybshayu/ns/data/SettingsProvider$2;->this$0:Lio/github/ybshayu/ns/data/SettingsProvider;

    invoke-static {v0}, Lio/github/ybshayu/ns/data/SettingsProvider;->access$400(Lio/github/ybshayu/ns/data/SettingsProvider;)Lio/github/ybshayu/ns/data/DataHub;

    move-result-object v0

    invoke-virtual {v0}, Lio/github/ybshayu/ns/data/DataHub;->fl()Lio/github/ybshayu/ns/diag/FlightLog;

    move-result-object v0

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Settings \u6ce8\u518c="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lio/github/ybshayu/ns/data/SettingsProvider$2;->this$0:Lio/github/ybshayu/ns/data/SettingsProvider;

    invoke-static {v3}, Lio/github/ybshayu/ns/data/SettingsProvider;->access$500(Lio/github/ybshayu/ns/data/SettingsProvider;)Z

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lio/github/ybshayu/ns/diag/FlightLog;->log(Ljava/lang/String;Ljava/lang/String;)V

    .line 58
    iget-object v0, p0, Lio/github/ybshayu/ns/data/SettingsProvider$2;->this$0:Lio/github/ybshayu/ns/data/SettingsProvider;

    invoke-static {v0}, Lio/github/ybshayu/ns/data/SettingsProvider;->access$000(Lio/github/ybshayu/ns/data/SettingsProvider;)V

    .line 59
    iget-object v0, p0, Lio/github/ybshayu/ns/data/SettingsProvider$2;->this$0:Lio/github/ybshayu/ns/data/SettingsProvider;

    invoke-static {v0}, Lio/github/ybshayu/ns/data/SettingsProvider;->access$100(Lio/github/ybshayu/ns/data/SettingsProvider;)Landroid/os/Handler;

    move-result-object v0

    iget-object v1, p0, Lio/github/ybshayu/ns/data/SettingsProvider$2;->this$0:Lio/github/ybshayu/ns/data/SettingsProvider;

    invoke-static {v1}, Lio/github/ybshayu/ns/data/SettingsProvider;->access$600(Lio/github/ybshayu/ns/data/SettingsProvider;)Ljava/lang/Runnable;

    move-result-object v1

    const-wide/16 v2, 0xbb8

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 60
    return-void
.end method
