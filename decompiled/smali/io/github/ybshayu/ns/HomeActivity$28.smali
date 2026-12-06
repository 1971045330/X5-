.class Lio/github/ybshayu/ns/HomeActivity$28;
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

.field final synthetic val$before:J

.field final synthetic val$token:I


# direct methods
.method constructor <init>(Lio/github/ybshayu/ns/HomeActivity;IJ)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 1048
    iput-object p1, p0, Lio/github/ybshayu/ns/HomeActivity$28;->this$0:Lio/github/ybshayu/ns/HomeActivity;

    iput p2, p0, Lio/github/ybshayu/ns/HomeActivity$28;->val$token:I

    iput-wide p3, p0, Lio/github/ybshayu/ns/HomeActivity$28;->val$before:J

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 6

    .line 1050
    iget v0, p0, Lio/github/ybshayu/ns/HomeActivity$28;->val$token:I

    iget-object v1, p0, Lio/github/ybshayu/ns/HomeActivity$28;->this$0:Lio/github/ybshayu/ns/HomeActivity;

    invoke-static {v1}, Lio/github/ybshayu/ns/HomeActivity;->access$3000(Lio/github/ybshayu/ns/HomeActivity;)I

    move-result v1

    if-eq v0, v1, :cond_0

    return-void

    .line 1051
    :cond_0
    iget-object v0, p0, Lio/github/ybshayu/ns/HomeActivity$28;->this$0:Lio/github/ybshayu/ns/HomeActivity;

    invoke-static {v0}, Lio/github/ybshayu/ns/HomeActivity;->access$800(Lio/github/ybshayu/ns/HomeActivity;)Lio/github/ybshayu/ns/data/DataHub;

    move-result-object v0

    iget-object v0, v0, Lio/github/ybshayu/ns/data/DataHub;->guide:Lio/github/ybshayu/ns/data/DataHub$Guide;

    .line 1054
    iget-wide v1, v0, Lio/github/ybshayu/ns/data/DataHub$Guide;->updatedMs:J

    iget-wide v3, p0, Lio/github/ybshayu/ns/HomeActivity$28;->val$before:J

    cmp-long v5, v1, v3

    if-lez v5, :cond_1

    iget v0, v0, Lio/github/ybshayu/ns/data/DataHub$Guide;->routeRemainDis:I

    if-lez v0, :cond_1

    const/4 v0, 0x1

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    .line 1055
    :goto_0
    if-nez v0, :cond_2

    iget-object v0, p0, Lio/github/ybshayu/ns/HomeActivity$28;->this$0:Lio/github/ybshayu/ns/HomeActivity;

    const-string v1, "\u672a\u53d1\u8d77\u5bfc\u822a\uff1a\u8bf7\u786e\u8ba4\u9ad8\u5fb7\u5df2\u8bbe\u7f6e\u5bb6/\u516c\u53f8\u5730\u5740"

    invoke-virtual {v0, v1}, Lio/github/ybshayu/ns/HomeActivity;->toast(Ljava/lang/String;)V

    .line 1056
    :cond_2
    return-void
.end method
