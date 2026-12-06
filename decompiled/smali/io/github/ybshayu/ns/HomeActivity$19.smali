.class Lio/github/ybshayu/ns/HomeActivity$19;
.super Ljava/lang/Object;
.source "HomeActivity.java"

# interfaces
.implements Lio/github/ybshayu/ns/data/ScenarioEngine$Ui;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/github/ybshayu/ns/HomeActivity;->onCreate(Landroid/os/Bundle;)V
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

    .line 419
    iput-object p1, p0, Lio/github/ybshayu/ns/HomeActivity$19;->this$0:Lio/github/ybshayu/ns/HomeActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public flashOverspeed()V
    .locals 1

    .line 437
    iget-object v0, p0, Lio/github/ybshayu/ns/HomeActivity$19;->this$0:Lio/github/ybshayu/ns/HomeActivity;

    invoke-static {v0}, Lio/github/ybshayu/ns/HomeActivity;->access$1100(Lio/github/ybshayu/ns/HomeActivity;)Lio/github/ybshayu/ns/ui/EdgeFlashView;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lio/github/ybshayu/ns/HomeActivity$19;->this$0:Lio/github/ybshayu/ns/HomeActivity;

    invoke-static {v0}, Lio/github/ybshayu/ns/HomeActivity;->access$1100(Lio/github/ybshayu/ns/HomeActivity;)Lio/github/ybshayu/ns/ui/EdgeFlashView;

    move-result-object v0

    invoke-virtual {v0}, Lio/github/ybshayu/ns/ui/EdgeFlashView;->flash()V

    .line 438
    :cond_0
    return-void
.end method

.method public log(Ljava/lang/String;)V
    .locals 2

    .line 441
    iget-object v0, p0, Lio/github/ybshayu/ns/HomeActivity$19;->this$0:Lio/github/ybshayu/ns/HomeActivity;

    invoke-static {v0}, Lio/github/ybshayu/ns/HomeActivity;->access$800(Lio/github/ybshayu/ns/HomeActivity;)Lio/github/ybshayu/ns/data/DataHub;

    move-result-object v0

    const-string v1, "SCN"

    invoke-virtual {v0, v1, p1}, Lio/github/ybshayu/ns/data/DataHub;->logPublic(Ljava/lang/String;Ljava/lang/String;)V

    .line 442
    return-void
.end method

.method public openAmap()V
    .locals 3

    .line 429
    iget-object v0, p0, Lio/github/ybshayu/ns/HomeActivity$19;->this$0:Lio/github/ybshayu/ns/HomeActivity;

    sget-object v1, Lio/github/ybshayu/ns/data/Apps;->ALL:[Lio/github/ybshayu/ns/data/Apps$App;

    const/4 v2, 0x0

    aget-object v1, v1, v2

    invoke-static {v0, v1}, Lio/github/ybshayu/ns/HomeActivity;->access$1700(Lio/github/ybshayu/ns/HomeActivity;Lio/github/ybshayu/ns/data/Apps$App;)V

    .line 430
    return-void
.end method

.method public pauseMusic()V
    .locals 1

    .line 433
    iget-object v0, p0, Lio/github/ybshayu/ns/HomeActivity$19;->this$0:Lio/github/ybshayu/ns/HomeActivity;

    invoke-static {v0}, Lio/github/ybshayu/ns/HomeActivity;->access$800(Lio/github/ybshayu/ns/HomeActivity;)Lio/github/ybshayu/ns/data/DataHub;

    move-result-object v0

    invoke-virtual {v0}, Lio/github/ybshayu/ns/data/DataHub;->musicPause()V

    .line 434
    return-void
.end method

.method public toast(Ljava/lang/String;)V
    .locals 1

    .line 421
    iget-object v0, p0, Lio/github/ybshayu/ns/HomeActivity$19;->this$0:Lio/github/ybshayu/ns/HomeActivity;

    invoke-virtual {v0, p1}, Lio/github/ybshayu/ns/HomeActivity;->toast(Ljava/lang/String;)V

    .line 422
    return-void
.end method

.method public toastBig(Ljava/lang/String;)V
    .locals 1

    .line 425
    iget-object v0, p0, Lio/github/ybshayu/ns/HomeActivity$19;->this$0:Lio/github/ybshayu/ns/HomeActivity;

    invoke-virtual {v0, p1}, Lio/github/ybshayu/ns/HomeActivity;->toastBig(Ljava/lang/String;)V

    .line 426
    return-void
.end method
