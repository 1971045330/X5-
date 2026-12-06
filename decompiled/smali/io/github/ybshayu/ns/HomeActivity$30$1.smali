.class Lio/github/ybshayu/ns/HomeActivity$30$1;
.super Ljava/lang/Object;
.source "HomeActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/github/ybshayu/ns/HomeActivity$30;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lio/github/ybshayu/ns/HomeActivity$30;


# direct methods
.method constructor <init>(Lio/github/ybshayu/ns/HomeActivity$30;)V
    .locals 0

    .line 1600
    iput-object p1, p0, Lio/github/ybshayu/ns/HomeActivity$30$1;->this$1:Lio/github/ybshayu/ns/HomeActivity$30;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 1602
    iget-object v0, p0, Lio/github/ybshayu/ns/HomeActivity$30$1;->this$1:Lio/github/ybshayu/ns/HomeActivity$30;

    iget-object v0, v0, Lio/github/ybshayu/ns/HomeActivity$30;->this$0:Lio/github/ybshayu/ns/HomeActivity;

    invoke-static {v0}, Lio/github/ybshayu/ns/HomeActivity;->access$3100(Lio/github/ybshayu/ns/HomeActivity;)Landroid/widget/TextView;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lio/github/ybshayu/ns/HomeActivity$30$1;->this$1:Lio/github/ybshayu/ns/HomeActivity$30;

    iget-object v0, v0, Lio/github/ybshayu/ns/HomeActivity$30;->this$0:Lio/github/ybshayu/ns/HomeActivity;

    invoke-static {v0}, Lio/github/ybshayu/ns/HomeActivity;->access$3100(Lio/github/ybshayu/ns/HomeActivity;)Landroid/widget/TextView;

    move-result-object v0

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 1603
    :cond_0
    return-void
.end method
