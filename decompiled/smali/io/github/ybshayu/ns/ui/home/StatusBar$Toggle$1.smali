.class Lio/github/ybshayu/ns/ui/home/StatusBar$Toggle$1;
.super Ljava/lang/Object;
.source "StatusBar.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/github/ybshayu/ns/ui/home/StatusBar$Toggle;-><init>(Lio/github/ybshayu/ns/ui/home/StatusBar;Landroid/content/Context;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lio/github/ybshayu/ns/ui/home/StatusBar$Toggle;

.field final synthetic val$this$0:Lio/github/ybshayu/ns/ui/home/StatusBar;


# direct methods
.method constructor <init>(Lio/github/ybshayu/ns/ui/home/StatusBar$Toggle;Lio/github/ybshayu/ns/ui/home/StatusBar;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 309
    iput-object p1, p0, Lio/github/ybshayu/ns/ui/home/StatusBar$Toggle$1;->this$1:Lio/github/ybshayu/ns/ui/home/StatusBar$Toggle;

    iput-object p2, p0, Lio/github/ybshayu/ns/ui/home/StatusBar$Toggle$1;->val$this$0:Lio/github/ybshayu/ns/ui/home/StatusBar;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 311
    iget-object p1, p0, Lio/github/ybshayu/ns/ui/home/StatusBar$Toggle$1;->this$1:Lio/github/ybshayu/ns/ui/home/StatusBar$Toggle;

    iget-boolean v0, p1, Lio/github/ybshayu/ns/ui/home/StatusBar$Toggle;->on:Z

    xor-int/lit8 v0, v0, 0x1

    invoke-virtual {p1, v0}, Lio/github/ybshayu/ns/ui/home/StatusBar$Toggle;->setOn(Z)V

    .line 312
    iget-object p1, p0, Lio/github/ybshayu/ns/ui/home/StatusBar$Toggle$1;->this$1:Lio/github/ybshayu/ns/ui/home/StatusBar$Toggle;

    iget-object p1, p1, Lio/github/ybshayu/ns/ui/home/StatusBar$Toggle;->this$0:Lio/github/ybshayu/ns/ui/home/StatusBar;

    invoke-static {p1}, Lio/github/ybshayu/ns/ui/home/StatusBar;->access$000(Lio/github/ybshayu/ns/ui/home/StatusBar;)Lio/github/ybshayu/ns/ui/home/StatusBar$Listener;

    move-result-object p1

    if-eqz p1, :cond_0

    iget-object p1, p0, Lio/github/ybshayu/ns/ui/home/StatusBar$Toggle$1;->this$1:Lio/github/ybshayu/ns/ui/home/StatusBar$Toggle;

    iget-object p1, p1, Lio/github/ybshayu/ns/ui/home/StatusBar$Toggle;->this$0:Lio/github/ybshayu/ns/ui/home/StatusBar;

    invoke-static {p1}, Lio/github/ybshayu/ns/ui/home/StatusBar;->access$000(Lio/github/ybshayu/ns/ui/home/StatusBar;)Lio/github/ybshayu/ns/ui/home/StatusBar$Listener;

    move-result-object p1

    iget-object v0, p0, Lio/github/ybshayu/ns/ui/home/StatusBar$Toggle$1;->this$1:Lio/github/ybshayu/ns/ui/home/StatusBar$Toggle;

    iget v0, v0, Lio/github/ybshayu/ns/ui/home/StatusBar$Toggle;->idx:I

    iget-object v1, p0, Lio/github/ybshayu/ns/ui/home/StatusBar$Toggle$1;->this$1:Lio/github/ybshayu/ns/ui/home/StatusBar$Toggle;

    iget-boolean v1, v1, Lio/github/ybshayu/ns/ui/home/StatusBar$Toggle;->on:Z

    invoke-interface {p1, v0, v1}, Lio/github/ybshayu/ns/ui/home/StatusBar$Listener;->onToggle(IZ)V

    .line 313
    :cond_0
    return-void
.end method
