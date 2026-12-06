.class Lio/github/ybshayu/ns/HomeActivity$4;
.super Ljava/lang/Object;
.source "HomeActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lio/github/ybshayu/ns/HomeActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lio/github/ybshayu/ns/HomeActivity;


# direct methods
.method constructor <init>(Lio/github/ybshayu/ns/HomeActivity;)V
    .locals 0

    .line 209
    iput-object p1, p0, Lio/github/ybshayu/ns/HomeActivity$4;->this$0:Lio/github/ybshayu/ns/HomeActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 211
    iget-object v0, p0, Lio/github/ybshayu/ns/HomeActivity$4;->this$0:Lio/github/ybshayu/ns/HomeActivity;

    invoke-static {v0}, Lio/github/ybshayu/ns/HomeActivity;->access$500(Lio/github/ybshayu/ns/HomeActivity;)V

    .line 212
    iget-object v0, p0, Lio/github/ybshayu/ns/HomeActivity$4;->this$0:Lio/github/ybshayu/ns/HomeActivity;

    invoke-static {v0}, Lio/github/ybshayu/ns/HomeActivity;->access$600(Lio/github/ybshayu/ns/HomeActivity;)V

    .line 213
    iget-object v0, p0, Lio/github/ybshayu/ns/HomeActivity$4;->this$0:Lio/github/ybshayu/ns/HomeActivity;

    invoke-static {v0}, Lio/github/ybshayu/ns/HomeActivity;->access$700(Lio/github/ybshayu/ns/HomeActivity;)Lio/github/ybshayu/ns/data/ScenarioEngine;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lio/github/ybshayu/ns/HomeActivity$4;->this$0:Lio/github/ybshayu/ns/HomeActivity;

    invoke-static {v0}, Lio/github/ybshayu/ns/HomeActivity;->access$700(Lio/github/ybshayu/ns/HomeActivity;)Lio/github/ybshayu/ns/data/ScenarioEngine;

    move-result-object v0

    iget-object v1, p0, Lio/github/ybshayu/ns/HomeActivity$4;->this$0:Lio/github/ybshayu/ns/HomeActivity;

    invoke-static {v1}, Lio/github/ybshayu/ns/HomeActivity;->access$800(Lio/github/ybshayu/ns/HomeActivity;)Lio/github/ybshayu/ns/data/DataHub;

    move-result-object v1

    invoke-virtual {v0, v1}, Lio/github/ybshayu/ns/data/ScenarioEngine;->onTick(Lio/github/ybshayu/ns/data/DataHub;)V

    .line 214
    :cond_0
    iget-object v0, p0, Lio/github/ybshayu/ns/HomeActivity$4;->this$0:Lio/github/ybshayu/ns/HomeActivity;

    invoke-static {v0}, Lio/github/ybshayu/ns/HomeActivity;->access$100(Lio/github/ybshayu/ns/HomeActivity;)Landroid/os/Handler;

    move-result-object v0

    const-wide/16 v1, 0x3e8

    invoke-virtual {v0, p0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 215
    return-void
.end method
