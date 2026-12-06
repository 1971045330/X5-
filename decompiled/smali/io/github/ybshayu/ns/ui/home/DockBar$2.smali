.class Lio/github/ybshayu/ns/ui/home/DockBar$2;
.super Ljava/lang/Object;
.source "DockBar.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/github/ybshayu/ns/ui/home/DockBar;-><init>(Landroid/content/Context;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lio/github/ybshayu/ns/ui/home/DockBar;


# direct methods
.method constructor <init>(Lio/github/ybshayu/ns/ui/home/DockBar;)V
    .locals 0

    .line 114
    iput-object p1, p0, Lio/github/ybshayu/ns/ui/home/DockBar$2;->this$0:Lio/github/ybshayu/ns/ui/home/DockBar;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 0

    .line 116
    iget-object p1, p0, Lio/github/ybshayu/ns/ui/home/DockBar$2;->this$0:Lio/github/ybshayu/ns/ui/home/DockBar;

    invoke-static {p1}, Lio/github/ybshayu/ns/ui/home/DockBar;->access$000(Lio/github/ybshayu/ns/ui/home/DockBar;)Lio/github/ybshayu/ns/ui/home/DockBar$Listener;

    move-result-object p1

    if-eqz p1, :cond_0

    iget-object p1, p0, Lio/github/ybshayu/ns/ui/home/DockBar$2;->this$0:Lio/github/ybshayu/ns/ui/home/DockBar;

    invoke-static {p1}, Lio/github/ybshayu/ns/ui/home/DockBar;->access$000(Lio/github/ybshayu/ns/ui/home/DockBar;)Lio/github/ybshayu/ns/ui/home/DockBar$Listener;

    move-result-object p1

    invoke-interface {p1}, Lio/github/ybshayu/ns/ui/home/DockBar$Listener;->onMusicToggle()V

    .line 117
    :cond_0
    return-void
.end method
