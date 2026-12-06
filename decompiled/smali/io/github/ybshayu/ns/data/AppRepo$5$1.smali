.class Lio/github/ybshayu/ns/data/AppRepo$5$1;
.super Ljava/lang/Object;
.source "AppRepo.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/github/ybshayu/ns/data/AppRepo$5;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lio/github/ybshayu/ns/data/AppRepo$5;


# direct methods
.method constructor <init>(Lio/github/ybshayu/ns/data/AppRepo$5;)V
    .locals 0

    .line 244
    iput-object p1, p0, Lio/github/ybshayu/ns/data/AppRepo$5$1;->this$1:Lio/github/ybshayu/ns/data/AppRepo$5;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .line 246
    iget-object v0, p0, Lio/github/ybshayu/ns/data/AppRepo$5$1;->this$1:Lio/github/ybshayu/ns/data/AppRepo$5;

    iget-object v0, v0, Lio/github/ybshayu/ns/data/AppRepo$5;->this$0:Lio/github/ybshayu/ns/data/AppRepo;

    invoke-static {v0}, Lio/github/ybshayu/ns/data/AppRepo;->access$600(Lio/github/ybshayu/ns/data/AppRepo;)V

    .line 247
    return-void
.end method
