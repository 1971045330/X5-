.class Lio/github/ybshayu/ns/ui/home/StatusBar$3;
.super Ljava/lang/Object;
.source "StatusBar.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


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

    .line 158
    iput-object p1, p0, Lio/github/ybshayu/ns/ui/home/StatusBar$3;->this$0:Lio/github/ybshayu/ns/ui/home/StatusBar;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 160
    iget-object p1, p0, Lio/github/ybshayu/ns/ui/home/StatusBar$3;->this$0:Lio/github/ybshayu/ns/ui/home/StatusBar;

    const-string v0, "\u5207\u6362\u663c\u591c"

    invoke-static {p1, v0}, Lio/github/ybshayu/ns/ui/home/StatusBar;->access$100(Lio/github/ybshayu/ns/ui/home/StatusBar;Ljava/lang/String;)V

    .line 161
    iget-object p1, p0, Lio/github/ybshayu/ns/ui/home/StatusBar$3;->this$0:Lio/github/ybshayu/ns/ui/home/StatusBar;

    invoke-static {p1}, Lio/github/ybshayu/ns/ui/home/StatusBar;->access$000(Lio/github/ybshayu/ns/ui/home/StatusBar;)Lio/github/ybshayu/ns/ui/home/StatusBar$Listener;

    move-result-object p1

    if-eqz p1, :cond_0

    iget-object p1, p0, Lio/github/ybshayu/ns/ui/home/StatusBar$3;->this$0:Lio/github/ybshayu/ns/ui/home/StatusBar;

    invoke-static {p1}, Lio/github/ybshayu/ns/ui/home/StatusBar;->access$000(Lio/github/ybshayu/ns/ui/home/StatusBar;)Lio/github/ybshayu/ns/ui/home/StatusBar$Listener;

    move-result-object p1

    invoke-interface {p1}, Lio/github/ybshayu/ns/ui/home/StatusBar$Listener;->onToggleDayNight()V

    .line 162
    :cond_0
    return-void
.end method
