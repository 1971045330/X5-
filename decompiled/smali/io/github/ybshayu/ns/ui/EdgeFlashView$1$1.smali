.class Lio/github/ybshayu/ns/ui/EdgeFlashView$1$1;
.super Ljava/lang/Object;
.source "EdgeFlashView.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/github/ybshayu/ns/ui/EdgeFlashView$1;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lio/github/ybshayu/ns/ui/EdgeFlashView$1;


# direct methods
.method constructor <init>(Lio/github/ybshayu/ns/ui/EdgeFlashView$1;)V
    .locals 0

    .line 67
    iput-object p1, p0, Lio/github/ybshayu/ns/ui/EdgeFlashView$1$1;->this$1:Lio/github/ybshayu/ns/ui/EdgeFlashView$1;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 69
    iget-object v0, p0, Lio/github/ybshayu/ns/ui/EdgeFlashView$1$1;->this$1:Lio/github/ybshayu/ns/ui/EdgeFlashView$1;

    iget-object v0, v0, Lio/github/ybshayu/ns/ui/EdgeFlashView$1;->this$0:Lio/github/ybshayu/ns/ui/EdgeFlashView;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Lio/github/ybshayu/ns/ui/EdgeFlashView;->setVisibility(I)V

    .line 70
    return-void
.end method
