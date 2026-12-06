.class Lio/github/ybshayu/ns/HomeActivity$15;
.super Ljava/lang/Object;
.source "HomeActivity.java"

# interfaces
.implements Lio/github/ybshayu/ns/data/DataHub$CarListener;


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

    .line 382
    iput-object p1, p0, Lio/github/ybshayu/ns/HomeActivity$15;->this$0:Lio/github/ybshayu/ns/HomeActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onCar()V
    .locals 2

    .line 386
    iget-object v0, p0, Lio/github/ybshayu/ns/HomeActivity$15;->this$0:Lio/github/ybshayu/ns/HomeActivity;

    invoke-static {v0}, Lio/github/ybshayu/ns/HomeActivity;->access$800(Lio/github/ybshayu/ns/HomeActivity;)Lio/github/ybshayu/ns/data/DataHub;

    move-result-object v0

    iget-object v0, v0, Lio/github/ybshayu/ns/data/DataHub;->car:Lio/github/ybshayu/ns/data/DataHub$Car;

    iget v0, v0, Lio/github/ybshayu/ns/data/DataHub$Car;->lights:I

    iget-object v1, p0, Lio/github/ybshayu/ns/HomeActivity$15;->this$0:Lio/github/ybshayu/ns/HomeActivity;

    invoke-static {v1}, Lio/github/ybshayu/ns/HomeActivity;->access$1300(Lio/github/ybshayu/ns/HomeActivity;)I

    move-result v1

    if-eq v0, v1, :cond_0

    .line 387
    iget-object v0, p0, Lio/github/ybshayu/ns/HomeActivity$15;->this$0:Lio/github/ybshayu/ns/HomeActivity;

    invoke-static {v0}, Lio/github/ybshayu/ns/HomeActivity;->access$800(Lio/github/ybshayu/ns/HomeActivity;)Lio/github/ybshayu/ns/data/DataHub;

    move-result-object v1

    iget-object v1, v1, Lio/github/ybshayu/ns/data/DataHub;->car:Lio/github/ybshayu/ns/data/DataHub$Car;

    iget v1, v1, Lio/github/ybshayu/ns/data/DataHub$Car;->lights:I

    invoke-static {v0, v1}, Lio/github/ybshayu/ns/HomeActivity;->access$1302(Lio/github/ybshayu/ns/HomeActivity;I)I

    .line 388
    iget-object v0, p0, Lio/github/ybshayu/ns/HomeActivity$15;->this$0:Lio/github/ybshayu/ns/HomeActivity;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lio/github/ybshayu/ns/HomeActivity;->access$1402(Lio/github/ybshayu/ns/HomeActivity;Ljava/lang/Boolean;)Ljava/lang/Boolean;

    .line 389
    iget-object v0, p0, Lio/github/ybshayu/ns/HomeActivity$15;->this$0:Lio/github/ybshayu/ns/HomeActivity;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lio/github/ybshayu/ns/HomeActivity;->access$1500(Lio/github/ybshayu/ns/HomeActivity;Z)V

    .line 390
    iget-object v0, p0, Lio/github/ybshayu/ns/HomeActivity$15;->this$0:Lio/github/ybshayu/ns/HomeActivity;

    invoke-static {v0}, Lio/github/ybshayu/ns/HomeActivity;->access$1600(Lio/github/ybshayu/ns/HomeActivity;)V

    .line 392
    :cond_0
    iget-object v0, p0, Lio/github/ybshayu/ns/HomeActivity$15;->this$0:Lio/github/ybshayu/ns/HomeActivity;

    invoke-static {v0}, Lio/github/ybshayu/ns/HomeActivity;->access$600(Lio/github/ybshayu/ns/HomeActivity;)V

    .line 393
    return-void
.end method
