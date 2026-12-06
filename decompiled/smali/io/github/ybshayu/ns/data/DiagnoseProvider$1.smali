.class Lio/github/ybshayu/ns/data/DiagnoseProvider$1;
.super Ljava/lang/Object;
.source "DiagnoseProvider.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lio/github/ybshayu/ns/data/DiagnoseProvider;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lio/github/ybshayu/ns/data/DiagnoseProvider;


# direct methods
.method constructor <init>(Lio/github/ybshayu/ns/data/DiagnoseProvider;)V
    .locals 0

    .line 29
    iput-object p1, p0, Lio/github/ybshayu/ns/data/DiagnoseProvider$1;->this$0:Lio/github/ybshayu/ns/data/DiagnoseProvider;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 32
    iget-object v0, p0, Lio/github/ybshayu/ns/data/DiagnoseProvider$1;->this$0:Lio/github/ybshayu/ns/data/DiagnoseProvider;

    invoke-static {v0}, Lio/github/ybshayu/ns/data/DiagnoseProvider;->access$000(Lio/github/ybshayu/ns/data/DiagnoseProvider;)V

    .line 33
    iget-object v0, p0, Lio/github/ybshayu/ns/data/DiagnoseProvider$1;->this$0:Lio/github/ybshayu/ns/data/DiagnoseProvider;

    invoke-static {v0}, Lio/github/ybshayu/ns/data/DiagnoseProvider;->access$100(Lio/github/ybshayu/ns/data/DiagnoseProvider;)Landroid/os/Handler;

    move-result-object v0

    const-wide/16 v1, 0x7d0

    invoke-virtual {v0, p0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 34
    return-void
.end method
