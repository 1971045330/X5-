.class Lio/github/ybshayu/ns/HomeActivity$10;
.super Ljava/lang/Object;
.source "HomeActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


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

    .line 349
    iput-object p1, p0, Lio/github/ybshayu/ns/HomeActivity$10;->this$0:Lio/github/ybshayu/ns/HomeActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .line 351
    iget-object v0, p0, Lio/github/ybshayu/ns/HomeActivity$10;->this$0:Lio/github/ybshayu/ns/HomeActivity;

    invoke-static {v0}, Lio/github/ybshayu/ns/HomeActivity;->access$1100(Lio/github/ybshayu/ns/HomeActivity;)Lio/github/ybshayu/ns/ui/EdgeFlashView;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lio/github/ybshayu/ns/HomeActivity$10;->this$0:Lio/github/ybshayu/ns/HomeActivity;

    invoke-static {v0}, Lio/github/ybshayu/ns/HomeActivity;->access$1100(Lio/github/ybshayu/ns/HomeActivity;)Lio/github/ybshayu/ns/ui/EdgeFlashView;

    move-result-object v0

    invoke-virtual {v0}, Lio/github/ybshayu/ns/ui/EdgeFlashView;->flash()V

    .line 352
    :cond_0
    return-void
.end method
