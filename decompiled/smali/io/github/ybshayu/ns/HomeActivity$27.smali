.class Lio/github/ybshayu/ns/HomeActivity$27;
.super Ljava/lang/Object;
.source "HomeActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/github/ybshayu/ns/HomeActivity;->startAmapRoute(Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lio/github/ybshayu/ns/HomeActivity;

.field final synthetic val$home:Z

.field final synthetic val$token:I


# direct methods
.method constructor <init>(Lio/github/ybshayu/ns/HomeActivity;IZ)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 1041
    iput-object p1, p0, Lio/github/ybshayu/ns/HomeActivity$27;->this$0:Lio/github/ybshayu/ns/HomeActivity;

    iput p2, p0, Lio/github/ybshayu/ns/HomeActivity$27;->val$token:I

    iput-boolean p3, p0, Lio/github/ybshayu/ns/HomeActivity$27;->val$home:Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 1043
    iget v0, p0, Lio/github/ybshayu/ns/HomeActivity$27;->val$token:I

    iget-object v1, p0, Lio/github/ybshayu/ns/HomeActivity$27;->this$0:Lio/github/ybshayu/ns/HomeActivity;

    invoke-static {v1}, Lio/github/ybshayu/ns/HomeActivity;->access$3000(Lio/github/ybshayu/ns/HomeActivity;)I

    move-result v1

    if-eq v0, v1, :cond_0

    return-void

    .line 1044
    :cond_0
    iget-boolean v0, p0, Lio/github/ybshayu/ns/HomeActivity$27;->val$home:Z

    if-eqz v0, :cond_1

    iget-object v0, p0, Lio/github/ybshayu/ns/HomeActivity$27;->this$0:Lio/github/ybshayu/ns/HomeActivity;

    invoke-static {v0}, Lio/github/ybshayu/ns/data/AmapControl;->startHomeNavigation(Landroid/content/Context;)V

    goto :goto_0

    .line 1045
    :cond_1
    iget-object v0, p0, Lio/github/ybshayu/ns/HomeActivity$27;->this$0:Lio/github/ybshayu/ns/HomeActivity;

    invoke-static {v0}, Lio/github/ybshayu/ns/data/AmapControl;->startCompanyNavigation(Landroid/content/Context;)V

    .line 1046
    :goto_0
    return-void
.end method
