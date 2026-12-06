.class Lio/github/ybshayu/ns/HomeActivity$2;
.super Ljava/lang/Object;
.source "HomeActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lio/github/ybshayu/ns/HomeActivity;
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

    .line 158
    iput-object p1, p0, Lio/github/ybshayu/ns/HomeActivity$2;->this$0:Lio/github/ybshayu/ns/HomeActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 160
    iget-object v0, p0, Lio/github/ybshayu/ns/HomeActivity$2;->this$0:Lio/github/ybshayu/ns/HomeActivity;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lio/github/ybshayu/ns/HomeActivity;->access$202(Lio/github/ybshayu/ns/HomeActivity;Z)Z

    .line 161
    iget-object v0, p0, Lio/github/ybshayu/ns/HomeActivity$2;->this$0:Lio/github/ybshayu/ns/HomeActivity;

    invoke-static {v0}, Lio/github/ybshayu/ns/HomeActivity;->access$300(Lio/github/ybshayu/ns/HomeActivity;)V

    .line 162
    return-void
.end method
