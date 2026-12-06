.class Lio/github/ybshayu/ns/data/AppRepo$2;
.super Ljava/lang/Object;
.source "AppRepo.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lio/github/ybshayu/ns/data/AppRepo;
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

    .line 83
    iput-object p1, p0, Lio/github/ybshayu/ns/data/AppRepo$2;->this$0:Lio/github/ybshayu/ns/data/AppRepo;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 85
    iget-object v0, p0, Lio/github/ybshayu/ns/data/AppRepo$2;->this$0:Lio/github/ybshayu/ns/data/AppRepo;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lio/github/ybshayu/ns/data/AppRepo;->access$002(Lio/github/ybshayu/ns/data/AppRepo;Z)Z

    .line 86
    iget-object v0, p0, Lio/github/ybshayu/ns/data/AppRepo$2;->this$0:Lio/github/ybshayu/ns/data/AppRepo;

    invoke-static {v0}, Lio/github/ybshayu/ns/data/AppRepo;->access$100(Lio/github/ybshayu/ns/data/AppRepo;)V

    .line 87
    return-void
.end method
