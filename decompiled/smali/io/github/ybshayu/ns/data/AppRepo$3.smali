.class Lio/github/ybshayu/ns/data/AppRepo$3;
.super Landroid/content/BroadcastReceiver;
.source "AppRepo.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/github/ybshayu/ns/data/AppRepo;->start()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lio/github/ybshayu/ns/data/AppRepo;


# direct methods
.method constructor <init>(Lio/github/ybshayu/ns/data/AppRepo;)V
    .locals 0

    .line 101
    iput-object p1, p0, Lio/github/ybshayu/ns/data/AppRepo$3;->this$0:Lio/github/ybshayu/ns/data/AppRepo;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 0

    .line 104
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object p1

    .line 105
    const-string p2, "android.intent.action.PACKAGE_ADDED"

    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_0

    .line 106
    const-string p2, "android.intent.action.PACKAGE_REMOVED"

    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_0

    .line 107
    const-string p2, "android.intent.action.PACKAGE_REPLACED"

    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    .line 108
    :cond_0
    iget-object p1, p0, Lio/github/ybshayu/ns/data/AppRepo$3;->this$0:Lio/github/ybshayu/ns/data/AppRepo;

    invoke-static {p1}, Lio/github/ybshayu/ns/data/AppRepo;->access$200(Lio/github/ybshayu/ns/data/AppRepo;)Landroid/os/Handler;

    move-result-object p1

    new-instance p2, Lio/github/ybshayu/ns/data/AppRepo$3$1;

    invoke-direct {p2, p0}, Lio/github/ybshayu/ns/data/AppRepo$3$1;-><init>(Lio/github/ybshayu/ns/data/AppRepo$3;)V

    invoke-virtual {p1, p2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 115
    :cond_1
    return-void
.end method
