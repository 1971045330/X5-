.class Lio/github/ybshayu/ns/HomeActivity$20;
.super Ljava/lang/Object;
.source "HomeActivity.java"

# interfaces
.implements Lio/github/ybshayu/ns/ui/home/HomeScreen$Listener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/github/ybshayu/ns/HomeActivity;->buildUi()V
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

    .line 527
    iput-object p1, p0, Lio/github/ybshayu/ns/HomeActivity$20;->this$0:Lio/github/ybshayu/ns/HomeActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onExitNav()V
    .locals 3

    .line 601
    iget-object v0, p0, Lio/github/ybshayu/ns/HomeActivity$20;->this$0:Lio/github/ybshayu/ns/HomeActivity;

    invoke-static {v0}, Lio/github/ybshayu/ns/data/AmapControl;->exitNavigation(Landroid/content/Context;)V

    .line 602
    iget-object v0, p0, Lio/github/ybshayu/ns/HomeActivity$20;->this$0:Lio/github/ybshayu/ns/HomeActivity;

    invoke-static {v0}, Lio/github/ybshayu/ns/HomeActivity;->access$800(Lio/github/ybshayu/ns/HomeActivity;)Lio/github/ybshayu/ns/data/DataHub;

    move-result-object v0

    const-string v1, "NAV"

    const-string v2, "\u7528\u6237\u70b9 X \u2192 \u53d1\u9001 10010 \u7ed3\u675f\u9ad8\u5fb7\u5bfc\u822a"

    invoke-virtual {v0, v1, v2}, Lio/github/ybshayu/ns/data/DataHub;->logPublic(Ljava/lang/String;Ljava/lang/String;)V

    .line 603
    iget-object v0, p0, Lio/github/ybshayu/ns/HomeActivity$20;->this$0:Lio/github/ybshayu/ns/HomeActivity;

    invoke-static {v0}, Lio/github/ybshayu/ns/HomeActivity;->access$800(Lio/github/ybshayu/ns/HomeActivity;)Lio/github/ybshayu/ns/data/DataHub;

    move-result-object v0

    invoke-virtual {v0}, Lio/github/ybshayu/ns/data/DataHub;->clearNavigation()V

    .line 604
    iget-object v0, p0, Lio/github/ybshayu/ns/HomeActivity$20;->this$0:Lio/github/ybshayu/ns/HomeActivity;

    const-string v1, "\u5df2\u9000\u51fa\u5bfc\u822a"

    invoke-virtual {v0, v1}, Lio/github/ybshayu/ns/HomeActivity;->toast(Ljava/lang/String;)V

    .line 605
    return-void
.end method

.method public onGoCompany()V
    .locals 2

    .line 570
    iget-object v0, p0, Lio/github/ybshayu/ns/HomeActivity$20;->this$0:Lio/github/ybshayu/ns/HomeActivity;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lio/github/ybshayu/ns/HomeActivity;->access$1200(Lio/github/ybshayu/ns/HomeActivity;Z)V

    .line 571
    return-void
.end method

.method public onGoHome()V
    .locals 2

    .line 566
    iget-object v0, p0, Lio/github/ybshayu/ns/HomeActivity$20;->this$0:Lio/github/ybshayu/ns/HomeActivity;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lio/github/ybshayu/ns/HomeActivity;->access$1200(Lio/github/ybshayu/ns/HomeActivity;Z)V

    .line 567
    return-void
.end method

.method public onMusicNext()V
    .locals 1

    .line 583
    iget-object v0, p0, Lio/github/ybshayu/ns/HomeActivity$20;->this$0:Lio/github/ybshayu/ns/HomeActivity;

    invoke-static {v0}, Lio/github/ybshayu/ns/HomeActivity;->access$800(Lio/github/ybshayu/ns/HomeActivity;)Lio/github/ybshayu/ns/data/DataHub;

    move-result-object v0

    invoke-virtual {v0}, Lio/github/ybshayu/ns/data/DataHub;->musicNext()V

    .line 584
    return-void
.end method

.method public onMusicPrev()V
    .locals 1

    .line 579
    iget-object v0, p0, Lio/github/ybshayu/ns/HomeActivity$20;->this$0:Lio/github/ybshayu/ns/HomeActivity;

    invoke-static {v0}, Lio/github/ybshayu/ns/HomeActivity;->access$800(Lio/github/ybshayu/ns/HomeActivity;)Lio/github/ybshayu/ns/data/DataHub;

    move-result-object v0

    invoke-virtual {v0}, Lio/github/ybshayu/ns/data/DataHub;->musicPrev()V

    .line 580
    return-void
.end method

.method public onMusicToggle()V
    .locals 1

    .line 574
    iget-object v0, p0, Lio/github/ybshayu/ns/HomeActivity$20;->this$0:Lio/github/ybshayu/ns/HomeActivity;

    invoke-static {v0}, Lio/github/ybshayu/ns/HomeActivity;->access$800(Lio/github/ybshayu/ns/HomeActivity;)Lio/github/ybshayu/ns/data/DataHub;

    move-result-object v0

    invoke-virtual {v0}, Lio/github/ybshayu/ns/data/DataHub;->musicPlayPause()V

    .line 575
    iget-object v0, p0, Lio/github/ybshayu/ns/HomeActivity$20;->this$0:Lio/github/ybshayu/ns/HomeActivity;

    invoke-static {v0}, Lio/github/ybshayu/ns/HomeActivity;->access$300(Lio/github/ybshayu/ns/HomeActivity;)V

    .line 576
    return-void
.end method

.method public onOpenApp(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    .line 558
    iget-object v0, p0, Lio/github/ybshayu/ns/HomeActivity$20;->this$0:Lio/github/ybshayu/ns/HomeActivity;

    invoke-static {v0, p1, p2}, Lio/github/ybshayu/ns/HomeActivity;->access$2100(Lio/github/ybshayu/ns/HomeActivity;Ljava/lang/String;Ljava/lang/String;)V

    .line 559
    return-void
.end method

.method public onOpenApps()V
    .locals 2

    .line 546
    iget-object v0, p0, Lio/github/ybshayu/ns/HomeActivity$20;->this$0:Lio/github/ybshayu/ns/HomeActivity;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lio/github/ybshayu/ns/HomeActivity;->access$1000(Lio/github/ybshayu/ns/HomeActivity;I)V

    .line 547
    return-void
.end method

.method public onOpenHome()V
    .locals 2

    .line 533
    iget-object v0, p0, Lio/github/ybshayu/ns/HomeActivity$20;->this$0:Lio/github/ybshayu/ns/HomeActivity;

    const/4 v1, -0x1

    invoke-static {v0, v1}, Lio/github/ybshayu/ns/HomeActivity;->access$1000(Lio/github/ybshayu/ns/HomeActivity;I)V

    .line 534
    return-void
.end method

.method public onOpenNav()V
    .locals 3

    .line 542
    iget-object v0, p0, Lio/github/ybshayu/ns/HomeActivity$20;->this$0:Lio/github/ybshayu/ns/HomeActivity;

    sget-object v1, Lio/github/ybshayu/ns/data/Apps;->ALL:[Lio/github/ybshayu/ns/data/Apps$App;

    const/4 v2, 0x0

    aget-object v1, v1, v2

    invoke-static {v0, v1}, Lio/github/ybshayu/ns/HomeActivity;->access$1700(Lio/github/ybshayu/ns/HomeActivity;Lio/github/ybshayu/ns/data/Apps$App;)V

    .line 543
    return-void
.end method

.method public onOpenSettings()V
    .locals 2

    .line 554
    iget-object v0, p0, Lio/github/ybshayu/ns/HomeActivity$20;->this$0:Lio/github/ybshayu/ns/HomeActivity;

    const/4 v1, 0x3

    invoke-static {v0, v1}, Lio/github/ybshayu/ns/HomeActivity;->access$1000(Lio/github/ybshayu/ns/HomeActivity;I)V

    .line 555
    return-void
.end method

.method public onOpenWallpaper()V
    .locals 2

    .line 550
    iget-object v0, p0, Lio/github/ybshayu/ns/HomeActivity$20;->this$0:Lio/github/ybshayu/ns/HomeActivity;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lio/github/ybshayu/ns/HomeActivity;->access$1000(Lio/github/ybshayu/ns/HomeActivity;I)V

    .line 551
    return-void
.end method

.method public onPageChanged(I)V
    .locals 1

    .line 612
    iget-object v0, p0, Lio/github/ybshayu/ns/HomeActivity$20;->this$0:Lio/github/ybshayu/ns/HomeActivity;

    invoke-static {v0}, Lio/github/ybshayu/ns/HomeActivity;->access$2400(Lio/github/ybshayu/ns/HomeActivity;)Lio/github/ybshayu/ns/data/Prefs;

    move-result-object v0

    invoke-virtual {v0, p1}, Lio/github/ybshayu/ns/data/Prefs;->setHomePage(I)V

    .line 616
    iget-object p1, p0, Lio/github/ybshayu/ns/HomeActivity$20;->this$0:Lio/github/ybshayu/ns/HomeActivity;

    invoke-static {p1}, Lio/github/ybshayu/ns/HomeActivity;->access$2500(Lio/github/ybshayu/ns/HomeActivity;)V

    .line 618
    iget-object p1, p0, Lio/github/ybshayu/ns/HomeActivity$20;->this$0:Lio/github/ybshayu/ns/HomeActivity;

    invoke-static {p1}, Lio/github/ybshayu/ns/HomeActivity;->access$2600(Lio/github/ybshayu/ns/HomeActivity;)V

    .line 620
    iget-object p1, p0, Lio/github/ybshayu/ns/HomeActivity$20;->this$0:Lio/github/ybshayu/ns/HomeActivity;

    invoke-static {p1}, Lio/github/ybshayu/ns/HomeActivity;->access$500(Lio/github/ybshayu/ns/HomeActivity;)V

    .line 621
    iget-object p1, p0, Lio/github/ybshayu/ns/HomeActivity$20;->this$0:Lio/github/ybshayu/ns/HomeActivity;

    invoke-static {p1}, Lio/github/ybshayu/ns/HomeActivity;->access$300(Lio/github/ybshayu/ns/HomeActivity;)V

    .line 622
    return-void
.end method

.method public onSearch()V
    .locals 3

    .line 562
    iget-object v0, p0, Lio/github/ybshayu/ns/HomeActivity$20;->this$0:Lio/github/ybshayu/ns/HomeActivity;

    sget-object v1, Lio/github/ybshayu/ns/data/Apps;->ALL:[Lio/github/ybshayu/ns/data/Apps$App;

    const/4 v2, 0x0

    aget-object v1, v1, v2

    invoke-static {v0, v1}, Lio/github/ybshayu/ns/HomeActivity;->access$1700(Lio/github/ybshayu/ns/HomeActivity;Lio/github/ybshayu/ns/data/Apps$App;)V

    .line 563
    return-void
.end method

.method public onSeek(F)V
    .locals 6

    .line 587
    iget-object v0, p0, Lio/github/ybshayu/ns/HomeActivity$20;->this$0:Lio/github/ybshayu/ns/HomeActivity;

    invoke-static {v0}, Lio/github/ybshayu/ns/HomeActivity;->access$800(Lio/github/ybshayu/ns/HomeActivity;)Lio/github/ybshayu/ns/data/DataHub;

    move-result-object v0

    iget-object v0, v0, Lio/github/ybshayu/ns/data/DataHub;->now:Lio/github/ybshayu/ns/data/DataHub$Music;

    .line 588
    iget-wide v1, v0, Lio/github/ybshayu/ns/data/DataHub$Music;->durationMs:J

    const-wide/16 v3, 0x0

    cmp-long v5, v1, v3

    if-lez v5, :cond_0

    .line 589
    iget-wide v0, v0, Lio/github/ybshayu/ns/data/DataHub$Music;->durationMs:J

    long-to-float v0, v0

    mul-float p1, p1, v0

    float-to-long v0, p1

    .line 590
    iget-object p1, p0, Lio/github/ybshayu/ns/HomeActivity$20;->this$0:Lio/github/ybshayu/ns/HomeActivity;

    invoke-static {p1}, Lio/github/ybshayu/ns/HomeActivity;->access$800(Lio/github/ybshayu/ns/HomeActivity;)Lio/github/ybshayu/ns/data/DataHub;

    move-result-object p1

    invoke-virtual {p1, v0, v1}, Lio/github/ybshayu/ns/data/DataHub;->seekTo(J)V

    .line 591
    iget-object p1, p0, Lio/github/ybshayu/ns/HomeActivity$20;->this$0:Lio/github/ybshayu/ns/HomeActivity;

    invoke-static {p1}, Lio/github/ybshayu/ns/HomeActivity;->access$300(Lio/github/ybshayu/ns/HomeActivity;)V

    .line 593
    :cond_0
    return-void
.end method

.method public onSwitchHomeLayout()V
    .locals 2

    .line 537
    iget-object v0, p0, Lio/github/ybshayu/ns/HomeActivity$20;->this$0:Lio/github/ybshayu/ns/HomeActivity;

    invoke-static {v0}, Lio/github/ybshayu/ns/HomeActivity;->access$1900(Lio/github/ybshayu/ns/HomeActivity;)I

    move-result v0

    if-ltz v0, :cond_0

    iget-object v0, p0, Lio/github/ybshayu/ns/HomeActivity$20;->this$0:Lio/github/ybshayu/ns/HomeActivity;

    const/4 v1, -0x1

    invoke-static {v0, v1}, Lio/github/ybshayu/ns/HomeActivity;->access$1000(Lio/github/ybshayu/ns/HomeActivity;I)V

    .line 538
    :cond_0
    iget-object v0, p0, Lio/github/ybshayu/ns/HomeActivity$20;->this$0:Lio/github/ybshayu/ns/HomeActivity;

    invoke-static {v0}, Lio/github/ybshayu/ns/HomeActivity;->access$2000(Lio/github/ybshayu/ns/HomeActivity;)Lio/github/ybshayu/ns/ui/home/HomeScreen;

    move-result-object v0

    invoke-virtual {v0}, Lio/github/ybshayu/ns/ui/home/HomeScreen;->togglePage()V

    .line 539
    return-void
.end method

.method public onToggle(IZ)V
    .locals 1

    .line 608
    iget-object v0, p0, Lio/github/ybshayu/ns/HomeActivity$20;->this$0:Lio/github/ybshayu/ns/HomeActivity;

    invoke-static {v0, p1, p2}, Lio/github/ybshayu/ns/HomeActivity;->access$2300(Lio/github/ybshayu/ns/HomeActivity;IZ)V

    .line 609
    return-void
.end method

.method public onToggleDayNight()V
    .locals 1

    .line 529
    iget-object v0, p0, Lio/github/ybshayu/ns/HomeActivity$20;->this$0:Lio/github/ybshayu/ns/HomeActivity;

    invoke-static {v0}, Lio/github/ybshayu/ns/HomeActivity;->access$1800(Lio/github/ybshayu/ns/HomeActivity;)V

    .line 530
    return-void
.end method

.method public onWeatherRefresh()V
    .locals 2

    .line 596
    iget-object v0, p0, Lio/github/ybshayu/ns/HomeActivity$20;->this$0:Lio/github/ybshayu/ns/HomeActivity;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lio/github/ybshayu/ns/HomeActivity;->access$2200(Lio/github/ybshayu/ns/HomeActivity;Z)V

    .line 597
    return-void
.end method
