.class Lio/github/ybshayu/ns/HomeActivity$25;
.super Ljava/lang/Object;
.source "HomeActivity.java"

# interfaces
.implements Lio/github/ybshayu/ns/ui/page/SettingsPage$Listener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/github/ybshayu/ns/HomeActivity;->buildPages()V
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

    .line 751
    iput-object p1, p0, Lio/github/ybshayu/ns/HomeActivity$25;->this$0:Lio/github/ybshayu/ns/HomeActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onColorsChanged()V
    .locals 1

    .line 753
    iget-object v0, p0, Lio/github/ybshayu/ns/HomeActivity$25;->this$0:Lio/github/ybshayu/ns/HomeActivity;

    invoke-static {v0}, Lio/github/ybshayu/ns/HomeActivity;->access$1600(Lio/github/ybshayu/ns/HomeActivity;)V

    .line 754
    return-void
.end method

.method public onNavInfoChanged()V
    .locals 1

    .line 758
    iget-object v0, p0, Lio/github/ybshayu/ns/HomeActivity$25;->this$0:Lio/github/ybshayu/ns/HomeActivity;

    invoke-static {v0}, Lio/github/ybshayu/ns/HomeActivity;->access$2000(Lio/github/ybshayu/ns/HomeActivity;)Lio/github/ybshayu/ns/ui/home/HomeScreen;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lio/github/ybshayu/ns/HomeActivity$25;->this$0:Lio/github/ybshayu/ns/HomeActivity;

    invoke-static {v0}, Lio/github/ybshayu/ns/HomeActivity;->access$2000(Lio/github/ybshayu/ns/HomeActivity;)Lio/github/ybshayu/ns/ui/home/HomeScreen;

    move-result-object v0

    invoke-virtual {v0}, Lio/github/ybshayu/ns/ui/home/HomeScreen;->applyNavInfoSwitches()V

    .line 759
    :cond_0
    iget-object v0, p0, Lio/github/ybshayu/ns/HomeActivity$25;->this$0:Lio/github/ybshayu/ns/HomeActivity;

    invoke-static {v0}, Lio/github/ybshayu/ns/HomeActivity;->access$300(Lio/github/ybshayu/ns/HomeActivity;)V

    .line 760
    return-void
.end method

.method public onOpenPage(I)V
    .locals 2

    .line 763
    const/4 v0, 0x2

    const/4 v1, 0x1

    if-eq p1, v1, :cond_1

    if-eq p1, v0, :cond_0

    .line 772
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "NiSA\u684c\u9762 \u00b7 "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, Lio/github/ybshayu/ns/HomeActivity$25;->this$0:Lio/github/ybshayu/ns/HomeActivity;

    invoke-static {v0}, Lio/github/ybshayu/ns/LauncherApp;->versionName(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lio/github/ybshayu/ns/HomeActivity$25;->toast(Ljava/lang/String;)V

    goto :goto_0

    .line 769
    :cond_0
    iget-object p1, p0, Lio/github/ybshayu/ns/HomeActivity$25;->this$0:Lio/github/ybshayu/ns/HomeActivity;

    invoke-static {p1, v1}, Lio/github/ybshayu/ns/HomeActivity;->access$1000(Lio/github/ybshayu/ns/HomeActivity;I)V

    .line 770
    goto :goto_0

    .line 766
    :cond_1
    iget-object p1, p0, Lio/github/ybshayu/ns/HomeActivity$25;->this$0:Lio/github/ybshayu/ns/HomeActivity;

    invoke-static {p1, v0}, Lio/github/ybshayu/ns/HomeActivity;->access$1000(Lio/github/ybshayu/ns/HomeActivity;I)V

    .line 767
    nop

    .line 775
    :goto_0
    return-void
.end method

.method public onWeatherCity(ILjava/lang/String;)V
    .locals 1

    .line 778
    iget-object v0, p0, Lio/github/ybshayu/ns/HomeActivity$25;->this$0:Lio/github/ybshayu/ns/HomeActivity;

    invoke-static {v0}, Lio/github/ybshayu/ns/HomeActivity;->access$800(Lio/github/ybshayu/ns/HomeActivity;)Lio/github/ybshayu/ns/data/DataHub;

    move-result-object v0

    invoke-virtual {v0}, Lio/github/ybshayu/ns/data/DataHub;->weather()Lio/github/ybshayu/ns/data/WeatherProvider;

    move-result-object v0

    if-nez v0, :cond_0

    return-void

    .line 779
    :cond_0
    iget-object v0, p0, Lio/github/ybshayu/ns/HomeActivity$25;->this$0:Lio/github/ybshayu/ns/HomeActivity;

    invoke-static {v0}, Lio/github/ybshayu/ns/HomeActivity;->access$800(Lio/github/ybshayu/ns/HomeActivity;)Lio/github/ybshayu/ns/data/DataHub;

    move-result-object v0

    invoke-virtual {v0}, Lio/github/ybshayu/ns/data/DataHub;->weather()Lio/github/ybshayu/ns/data/WeatherProvider;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Lio/github/ybshayu/ns/data/WeatherProvider;->setManualCity(ILjava/lang/String;)V

    .line 780
    if-nez p1, :cond_1

    const-string p1, "\u5929\u6c14\u57ce\u5e02\uff1a\u81ea\u52a8\u5b9a\u4f4d"

    goto :goto_0

    :cond_1
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "\u5929\u6c14\u57ce\u5e02\uff1a"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    :goto_0
    invoke-virtual {p0, p1}, Lio/github/ybshayu/ns/HomeActivity$25;->toast(Ljava/lang/String;)V

    .line 781
    return-void
.end method

.method public onWeatherRefresh()V
    .locals 2

    .line 784
    iget-object v0, p0, Lio/github/ybshayu/ns/HomeActivity$25;->this$0:Lio/github/ybshayu/ns/HomeActivity;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lio/github/ybshayu/ns/HomeActivity;->access$2200(Lio/github/ybshayu/ns/HomeActivity;Z)V

    .line 785
    return-void
.end method

.method public toast(Ljava/lang/String;)V
    .locals 1

    .line 788
    iget-object v0, p0, Lio/github/ybshayu/ns/HomeActivity$25;->this$0:Lio/github/ybshayu/ns/HomeActivity;

    invoke-virtual {v0, p1}, Lio/github/ybshayu/ns/HomeActivity;->toast(Ljava/lang/String;)V

    .line 789
    return-void
.end method
