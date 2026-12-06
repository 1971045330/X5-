.class Lio/github/ybshayu/ns/ui/home/StatusBar$2;
.super Ljava/lang/Object;
.source "StatusBar.java"

# interfaces
.implements Landroid/view/View$OnLongClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/github/ybshayu/ns/ui/home/StatusBar;-><init>(Landroid/content/Context;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lio/github/ybshayu/ns/ui/home/StatusBar;


# direct methods
.method constructor <init>(Lio/github/ybshayu/ns/ui/home/StatusBar;)V
    .locals 0

    .line 135
    iput-object p1, p0, Lio/github/ybshayu/ns/ui/home/StatusBar$2;->this$0:Lio/github/ybshayu/ns/ui/home/StatusBar;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onLongClick(Landroid/view/View;)Z
    .locals 0

    .line 137
    iget-object p1, p0, Lio/github/ybshayu/ns/ui/home/StatusBar$2;->this$0:Lio/github/ybshayu/ns/ui/home/StatusBar;

    invoke-static {p1}, Lio/github/ybshayu/ns/ui/home/StatusBar;->access$000(Lio/github/ybshayu/ns/ui/home/StatusBar;)Lio/github/ybshayu/ns/ui/home/StatusBar$Listener;

    move-result-object p1

    if-eqz p1, :cond_0

    iget-object p1, p0, Lio/github/ybshayu/ns/ui/home/StatusBar$2;->this$0:Lio/github/ybshayu/ns/ui/home/StatusBar;

    invoke-static {p1}, Lio/github/ybshayu/ns/ui/home/StatusBar;->access$000(Lio/github/ybshayu/ns/ui/home/StatusBar;)Lio/github/ybshayu/ns/ui/home/StatusBar$Listener;

    move-result-object p1

    invoke-interface {p1}, Lio/github/ybshayu/ns/ui/home/StatusBar$Listener;->onSwitchHomeLayout()V

    .line 138
    :cond_0
    const/4 p1, 0x1

    return p1
.end method
