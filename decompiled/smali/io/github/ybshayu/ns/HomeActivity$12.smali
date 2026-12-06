.class Lio/github/ybshayu/ns/HomeActivity$12;
.super Ljava/lang/Object;
.source "HomeActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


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

    .line 364
    iput-object p1, p0, Lio/github/ybshayu/ns/HomeActivity$12;->this$0:Lio/github/ybshayu/ns/HomeActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 366
    iget-object v0, p0, Lio/github/ybshayu/ns/HomeActivity$12;->this$0:Lio/github/ybshayu/ns/HomeActivity;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lio/github/ybshayu/ns/HomeActivity;->access$1200(Lio/github/ybshayu/ns/HomeActivity;Z)V

    .line 367
    return-void
.end method
