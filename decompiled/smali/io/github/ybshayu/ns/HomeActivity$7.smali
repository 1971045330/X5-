.class Lio/github/ybshayu/ns/HomeActivity$7;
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

.field final synthetic val$pg:I


# direct methods
.method constructor <init>(Lio/github/ybshayu/ns/HomeActivity;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 275
    iput-object p1, p0, Lio/github/ybshayu/ns/HomeActivity$7;->this$0:Lio/github/ybshayu/ns/HomeActivity;

    iput p2, p0, Lio/github/ybshayu/ns/HomeActivity$7;->val$pg:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 277
    iget-object v0, p0, Lio/github/ybshayu/ns/HomeActivity$7;->this$0:Lio/github/ybshayu/ns/HomeActivity;

    iget v1, p0, Lio/github/ybshayu/ns/HomeActivity$7;->val$pg:I

    invoke-static {v0, v1}, Lio/github/ybshayu/ns/HomeActivity;->access$1000(Lio/github/ybshayu/ns/HomeActivity;I)V

    .line 278
    return-void
.end method
