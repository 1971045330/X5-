.class Lio/github/ybshayu/ns/HomeActivity$30;
.super Ljava/lang/Object;
.source "HomeActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/github/ybshayu/ns/HomeActivity;->showToast(Ljava/lang/String;Z)V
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

    .line 1597
    iput-object p1, p0, Lio/github/ybshayu/ns/HomeActivity$30;->this$0:Lio/github/ybshayu/ns/HomeActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 1599
    iget-object v0, p0, Lio/github/ybshayu/ns/HomeActivity$30;->this$0:Lio/github/ybshayu/ns/HomeActivity;

    invoke-static {v0}, Lio/github/ybshayu/ns/HomeActivity;->access$3100(Lio/github/ybshayu/ns/HomeActivity;)Landroid/widget/TextView;

    move-result-object v0

    if-nez v0, :cond_0

    return-void

    .line 1600
    :cond_0
    iget-object v0, p0, Lio/github/ybshayu/ns/HomeActivity$30;->this$0:Lio/github/ybshayu/ns/HomeActivity;

    invoke-static {v0}, Lio/github/ybshayu/ns/HomeActivity;->access$3100(Lio/github/ybshayu/ns/HomeActivity;)Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/TextView;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const-wide/16 v1, 0xf0

    invoke-virtual {v0, v1, v2}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    new-instance v1, Lio/github/ybshayu/ns/HomeActivity$30$1;

    invoke-direct {v1, p0}, Lio/github/ybshayu/ns/HomeActivity$30$1;-><init>(Lio/github/ybshayu/ns/HomeActivity$30;)V

    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->withEndAction(Ljava/lang/Runnable;)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    .line 1604
    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->start()V

    .line 1605
    return-void
.end method
