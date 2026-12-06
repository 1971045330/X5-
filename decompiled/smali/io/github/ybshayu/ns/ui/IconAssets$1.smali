.class Lio/github/ybshayu/ns/ui/IconAssets$1;
.super Ljava/lang/Object;
.source "IconAssets.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/github/ybshayu/ns/ui/IconAssets;->warmUp(Landroid/content/Context;Ljava/lang/Runnable;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$app:Landroid/content/Context;

.field final synthetic val$onDone:Ljava/lang/Runnable;


# direct methods
.method constructor <init>(Landroid/content/Context;Ljava/lang/Runnable;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 109
    iput-object p1, p0, Lio/github/ybshayu/ns/ui/IconAssets$1;->val$app:Landroid/content/Context;

    iput-object p2, p0, Lio/github/ybshayu/ns/ui/IconAssets$1;->val$onDone:Ljava/lang/Runnable;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 111
    iget-object v0, p0, Lio/github/ybshayu/ns/ui/IconAssets$1;->val$app:Landroid/content/Context;

    invoke-static {v0}, Lio/github/ybshayu/ns/ui/IconAssets;->access$000(Landroid/content/Context;)V

    .line 112
    iget-object v0, p0, Lio/github/ybshayu/ns/ui/IconAssets$1;->val$onDone:Ljava/lang/Runnable;

    if-eqz v0, :cond_0

    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iget-object v1, p0, Lio/github/ybshayu/ns/ui/IconAssets$1;->val$onDone:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 113
    :cond_0
    return-void
.end method
