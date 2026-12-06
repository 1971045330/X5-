.class Lio/github/ybshayu/ns/HomeActivity$16;
.super Ljava/lang/Object;
.source "HomeActivity.java"

# interfaces
.implements Lio/github/ybshayu/ns/data/DataHub$ConnListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/github/ybshayu/ns/HomeActivity;->onCreate(Landroid/os/Bundle;)V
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

    .line 395
    iput-object p1, p0, Lio/github/ybshayu/ns/HomeActivity$16;->this$0:Lio/github/ybshayu/ns/HomeActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onConn()V
    .locals 1

    .line 397
    iget-object v0, p0, Lio/github/ybshayu/ns/HomeActivity$16;->this$0:Lio/github/ybshayu/ns/HomeActivity;

    invoke-static {v0}, Lio/github/ybshayu/ns/HomeActivity;->access$600(Lio/github/ybshayu/ns/HomeActivity;)V

    .line 398
    return-void
.end method
