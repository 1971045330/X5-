.class Lio/github/ybshayu/ns/data/AppRepo$3$1;
.super Ljava/lang/Object;
.source "AppRepo.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/github/ybshayu/ns/data/AppRepo$3;->onReceive(Landroid/content/Context;Landroid/content/Intent;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lio/github/ybshayu/ns/data/AppRepo$3;


# direct methods
.method constructor <init>(Lio/github/ybshayu/ns/data/AppRepo$3;)V
    .locals 0

    .line 108
    iput-object p1, p0, Lio/github/ybshayu/ns/data/AppRepo$3$1;->this$1:Lio/github/ybshayu/ns/data/AppRepo$3;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .line 110
    iget-object v0, p0, Lio/github/ybshayu/ns/data/AppRepo$3$1;->this$1:Lio/github/ybshayu/ns/data/AppRepo$3;

    iget-object v0, v0, Lio/github/ybshayu/ns/data/AppRepo$3;->this$0:Lio/github/ybshayu/ns/data/AppRepo;

    invoke-virtual {v0}, Lio/github/ybshayu/ns/data/AppRepo;->reload()V

    .line 111
    iget-object v0, p0, Lio/github/ybshayu/ns/data/AppRepo$3$1;->this$1:Lio/github/ybshayu/ns/data/AppRepo$3;

    iget-object v0, v0, Lio/github/ybshayu/ns/data/AppRepo$3;->this$0:Lio/github/ybshayu/ns/data/AppRepo;

    invoke-static {v0}, Lio/github/ybshayu/ns/data/AppRepo;->access$100(Lio/github/ybshayu/ns/data/AppRepo;)V

    .line 112
    return-void
.end method
