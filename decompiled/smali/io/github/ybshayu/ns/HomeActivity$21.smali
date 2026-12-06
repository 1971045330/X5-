.class Lio/github/ybshayu/ns/HomeActivity$21;
.super Ljava/lang/Object;
.source "HomeActivity.java"

# interfaces
.implements Lio/github/ybshayu/ns/ui/home/DockBar$Listener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/github/ybshayu/ns/HomeActivity;->buildDock()V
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

    .line 664
    iput-object p1, p0, Lio/github/ybshayu/ns/HomeActivity$21;->this$0:Lio/github/ybshayu/ns/HomeActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onGoCompany()V
    .locals 2

    .line 683
    iget-object v0, p0, Lio/github/ybshayu/ns/HomeActivity$21;->this$0:Lio/github/ybshayu/ns/HomeActivity;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lio/github/ybshayu/ns/HomeActivity;->access$1200(Lio/github/ybshayu/ns/HomeActivity;Z)V

    .line 684
    return-void
.end method

.method public onGoHome()V
    .locals 2

    .line 679
    iget-object v0, p0, Lio/github/ybshayu/ns/HomeActivity$21;->this$0:Lio/github/ybshayu/ns/HomeActivity;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lio/github/ybshayu/ns/HomeActivity;->access$1200(Lio/github/ybshayu/ns/HomeActivity;Z)V

    .line 680
    return-void
.end method

.method public onMusicToggle()V
    .locals 1

    .line 666
    iget-object v0, p0, Lio/github/ybshayu/ns/HomeActivity$21;->this$0:Lio/github/ybshayu/ns/HomeActivity;

    invoke-static {v0}, Lio/github/ybshayu/ns/HomeActivity;->access$800(Lio/github/ybshayu/ns/HomeActivity;)Lio/github/ybshayu/ns/data/DataHub;

    move-result-object v0

    invoke-virtual {v0}, Lio/github/ybshayu/ns/data/DataHub;->musicPlayPause()V

    .line 667
    iget-object v0, p0, Lio/github/ybshayu/ns/HomeActivity$21;->this$0:Lio/github/ybshayu/ns/HomeActivity;

    invoke-static {v0}, Lio/github/ybshayu/ns/HomeActivity;->access$300(Lio/github/ybshayu/ns/HomeActivity;)V

    .line 668
    return-void
.end method

.method public onNext()V
    .locals 1

    .line 675
    iget-object v0, p0, Lio/github/ybshayu/ns/HomeActivity$21;->this$0:Lio/github/ybshayu/ns/HomeActivity;

    invoke-static {v0}, Lio/github/ybshayu/ns/HomeActivity;->access$800(Lio/github/ybshayu/ns/HomeActivity;)Lio/github/ybshayu/ns/data/DataHub;

    move-result-object v0

    invoke-virtual {v0}, Lio/github/ybshayu/ns/data/DataHub;->musicNext()V

    .line 676
    return-void
.end method

.method public onPrev()V
    .locals 1

    .line 671
    iget-object v0, p0, Lio/github/ybshayu/ns/HomeActivity$21;->this$0:Lio/github/ybshayu/ns/HomeActivity;

    invoke-static {v0}, Lio/github/ybshayu/ns/HomeActivity;->access$800(Lio/github/ybshayu/ns/HomeActivity;)Lio/github/ybshayu/ns/data/DataHub;

    move-result-object v0

    invoke-virtual {v0}, Lio/github/ybshayu/ns/data/DataHub;->musicPrev()V

    .line 672
    return-void
.end method

.method public onSeek(F)V
    .locals 6

    .line 687
    iget-object v0, p0, Lio/github/ybshayu/ns/HomeActivity$21;->this$0:Lio/github/ybshayu/ns/HomeActivity;

    invoke-static {v0}, Lio/github/ybshayu/ns/HomeActivity;->access$800(Lio/github/ybshayu/ns/HomeActivity;)Lio/github/ybshayu/ns/data/DataHub;

    move-result-object v0

    iget-object v0, v0, Lio/github/ybshayu/ns/data/DataHub;->now:Lio/github/ybshayu/ns/data/DataHub$Music;

    .line 688
    iget-wide v1, v0, Lio/github/ybshayu/ns/data/DataHub$Music;->durationMs:J

    const-wide/16 v3, 0x0

    cmp-long v5, v1, v3

    if-lez v5, :cond_0

    .line 689
    iget-object v1, p0, Lio/github/ybshayu/ns/HomeActivity$21;->this$0:Lio/github/ybshayu/ns/HomeActivity;

    invoke-static {v1}, Lio/github/ybshayu/ns/HomeActivity;->access$800(Lio/github/ybshayu/ns/HomeActivity;)Lio/github/ybshayu/ns/data/DataHub;

    move-result-object v1

    iget-wide v2, v0, Lio/github/ybshayu/ns/data/DataHub$Music;->durationMs:J

    long-to-float v0, v2

    mul-float p1, p1, v0

    float-to-long v2, p1

    invoke-virtual {v1, v2, v3}, Lio/github/ybshayu/ns/data/DataHub;->seekTo(J)V

    .line 690
    iget-object p1, p0, Lio/github/ybshayu/ns/HomeActivity$21;->this$0:Lio/github/ybshayu/ns/HomeActivity;

    invoke-static {p1}, Lio/github/ybshayu/ns/HomeActivity;->access$300(Lio/github/ybshayu/ns/HomeActivity;)V

    .line 692
    :cond_0
    return-void
.end method
