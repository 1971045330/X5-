.class Lio/github/ybshayu/ns/ui/EdgeFlashView$1;
.super Ljava/lang/Object;
.source "EdgeFlashView.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lio/github/ybshayu/ns/ui/EdgeFlashView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lio/github/ybshayu/ns/ui/EdgeFlashView;


# direct methods
.method constructor <init>(Lio/github/ybshayu/ns/ui/EdgeFlashView;)V
    .locals 0

    .line 58
    iput-object p1, p0, Lio/github/ybshayu/ns/ui/EdgeFlashView$1;->this$0:Lio/github/ybshayu/ns/ui/EdgeFlashView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 60
    iget-object v0, p0, Lio/github/ybshayu/ns/ui/EdgeFlashView$1;->this$0:Lio/github/ybshayu/ns/ui/EdgeFlashView;

    invoke-static {v0}, Lio/github/ybshayu/ns/ui/EdgeFlashView;->access$000(Lio/github/ybshayu/ns/ui/EdgeFlashView;)Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 61
    :cond_0
    iget-object v0, p0, Lio/github/ybshayu/ns/ui/EdgeFlashView$1;->this$0:Lio/github/ybshayu/ns/ui/EdgeFlashView;

    invoke-static {v0}, Lio/github/ybshayu/ns/ui/EdgeFlashView;->access$100(Lio/github/ybshayu/ns/ui/EdgeFlashView;)Z

    move-result v1

    xor-int/lit8 v1, v1, 0x1

    invoke-static {v0, v1}, Lio/github/ybshayu/ns/ui/EdgeFlashView;->access$102(Lio/github/ybshayu/ns/ui/EdgeFlashView;Z)Z

    .line 62
    iget-object v0, p0, Lio/github/ybshayu/ns/ui/EdgeFlashView$1;->this$0:Lio/github/ybshayu/ns/ui/EdgeFlashView;

    invoke-static {v0}, Lio/github/ybshayu/ns/ui/EdgeFlashView;->access$100(Lio/github/ybshayu/ns/ui/EdgeFlashView;)Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lio/github/ybshayu/ns/ui/EdgeFlashView$1;->this$0:Lio/github/ybshayu/ns/ui/EdgeFlashView;

    invoke-static {v0}, Lio/github/ybshayu/ns/ui/EdgeFlashView;->access$208(Lio/github/ybshayu/ns/ui/EdgeFlashView;)I

    .line 63
    :cond_1
    iget-object v0, p0, Lio/github/ybshayu/ns/ui/EdgeFlashView$1;->this$0:Lio/github/ybshayu/ns/ui/EdgeFlashView;

    invoke-static {v0}, Lio/github/ybshayu/ns/ui/EdgeFlashView;->access$100(Lio/github/ybshayu/ns/ui/EdgeFlashView;)Z

    move-result v1

    if-eqz v1, :cond_2

    const/high16 v1, 0x3f800000    # 1.0f

    goto :goto_0

    :cond_2
    const/high16 v1, 0x3e800000    # 0.25f

    :goto_0
    invoke-virtual {v0, v1}, Lio/github/ybshayu/ns/ui/EdgeFlashView;->setAlpha(F)V

    .line 64
    iget-object v0, p0, Lio/github/ybshayu/ns/ui/EdgeFlashView$1;->this$0:Lio/github/ybshayu/ns/ui/EdgeFlashView;

    invoke-virtual {v0}, Lio/github/ybshayu/ns/ui/EdgeFlashView;->invalidate()V

    .line 65
    iget-object v0, p0, Lio/github/ybshayu/ns/ui/EdgeFlashView$1;->this$0:Lio/github/ybshayu/ns/ui/EdgeFlashView;

    invoke-static {v0}, Lio/github/ybshayu/ns/ui/EdgeFlashView;->access$200(Lio/github/ybshayu/ns/ui/EdgeFlashView;)I

    move-result v0

    const/4 v1, 0x5

    if-lt v0, v1, :cond_3

    iget-object v0, p0, Lio/github/ybshayu/ns/ui/EdgeFlashView$1;->this$0:Lio/github/ybshayu/ns/ui/EdgeFlashView;

    invoke-static {v0}, Lio/github/ybshayu/ns/ui/EdgeFlashView;->access$100(Lio/github/ybshayu/ns/ui/EdgeFlashView;)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 66
    iget-object v0, p0, Lio/github/ybshayu/ns/ui/EdgeFlashView$1;->this$0:Lio/github/ybshayu/ns/ui/EdgeFlashView;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lio/github/ybshayu/ns/ui/EdgeFlashView;->access$002(Lio/github/ybshayu/ns/ui/EdgeFlashView;Z)Z

    .line 67
    iget-object v0, p0, Lio/github/ybshayu/ns/ui/EdgeFlashView$1;->this$0:Lio/github/ybshayu/ns/ui/EdgeFlashView;

    invoke-virtual {v0}, Lio/github/ybshayu/ns/ui/EdgeFlashView;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const-wide/16 v1, 0xfa

    invoke-virtual {v0, v1, v2}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    new-instance v1, Lio/github/ybshayu/ns/ui/EdgeFlashView$1$1;

    invoke-direct {v1, p0}, Lio/github/ybshayu/ns/ui/EdgeFlashView$1$1;-><init>(Lio/github/ybshayu/ns/ui/EdgeFlashView$1;)V

    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->withEndAction(Ljava/lang/Runnable;)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    .line 71
    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->start()V

    .line 72
    return-void

    .line 74
    :cond_3
    iget-object v0, p0, Lio/github/ybshayu/ns/ui/EdgeFlashView$1;->this$0:Lio/github/ybshayu/ns/ui/EdgeFlashView;

    invoke-static {v0}, Lio/github/ybshayu/ns/ui/EdgeFlashView;->access$400(Lio/github/ybshayu/ns/ui/EdgeFlashView;)Landroid/os/Handler;

    move-result-object v0

    iget-object v1, p0, Lio/github/ybshayu/ns/ui/EdgeFlashView$1;->this$0:Lio/github/ybshayu/ns/ui/EdgeFlashView;

    invoke-static {v1}, Lio/github/ybshayu/ns/ui/EdgeFlashView;->access$300(Lio/github/ybshayu/ns/ui/EdgeFlashView;)Ljava/lang/Runnable;

    move-result-object v1

    const-wide/16 v2, 0x12c

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 75
    return-void
.end method
