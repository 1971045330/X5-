.class Lio/github/ybshayu/ns/ui/home/StatusBar$1;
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

.field final synthetic val$idx:I

.field final synthetic val$titles:[Ljava/lang/String;


# direct methods
.method constructor <init>(Lio/github/ybshayu/ns/ui/home/StatusBar;[Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 119
    iput-object p1, p0, Lio/github/ybshayu/ns/ui/home/StatusBar$1;->this$0:Lio/github/ybshayu/ns/ui/home/StatusBar;

    iput-object p2, p0, Lio/github/ybshayu/ns/ui/home/StatusBar$1;->val$titles:[Ljava/lang/String;

    iput p3, p0, Lio/github/ybshayu/ns/ui/home/StatusBar$1;->val$idx:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 121
    iget-object p1, p0, Lio/github/ybshayu/ns/ui/home/StatusBar$1;->this$0:Lio/github/ybshayu/ns/ui/home/StatusBar;

    invoke-static {p1}, Lio/github/ybshayu/ns/ui/home/StatusBar;->access$000(Lio/github/ybshayu/ns/ui/home/StatusBar;)Lio/github/ybshayu/ns/ui/home/StatusBar$Listener;

    move-result-object p1

    if-nez p1, :cond_0

    return-void

    .line 124
    :cond_0
    iget-object p1, p0, Lio/github/ybshayu/ns/ui/home/StatusBar$1;->this$0:Lio/github/ybshayu/ns/ui/home/StatusBar;

    iget-object v0, p0, Lio/github/ybshayu/ns/ui/home/StatusBar$1;->val$titles:[Ljava/lang/String;

    iget v1, p0, Lio/github/ybshayu/ns/ui/home/StatusBar$1;->val$idx:I

    aget-object v0, v0, v1

    invoke-static {p1, v0}, Lio/github/ybshayu/ns/ui/home/StatusBar;->access$100(Lio/github/ybshayu/ns/ui/home/StatusBar;Ljava/lang/String;)V

    .line 125
    iget p1, p0, Lio/github/ybshayu/ns/ui/home/StatusBar$1;->val$idx:I

    if-eqz p1, :cond_4

    const/4 v0, 0x1

    if-eq p1, v0, :cond_3

    const/4 v0, 0x2

    if-eq p1, v0, :cond_2

    const/4 v0, 0x3

    if-eq p1, v0, :cond_1

    goto :goto_0

    .line 129
    :cond_1
    iget-object p1, p0, Lio/github/ybshayu/ns/ui/home/StatusBar$1;->this$0:Lio/github/ybshayu/ns/ui/home/StatusBar;

    invoke-static {p1}, Lio/github/ybshayu/ns/ui/home/StatusBar;->access$000(Lio/github/ybshayu/ns/ui/home/StatusBar;)Lio/github/ybshayu/ns/ui/home/StatusBar$Listener;

    move-result-object p1

    invoke-interface {p1}, Lio/github/ybshayu/ns/ui/home/StatusBar$Listener;->onSettings()V

    goto :goto_0

    .line 128
    :cond_2
    iget-object p1, p0, Lio/github/ybshayu/ns/ui/home/StatusBar$1;->this$0:Lio/github/ybshayu/ns/ui/home/StatusBar;

    invoke-static {p1}, Lio/github/ybshayu/ns/ui/home/StatusBar;->access$000(Lio/github/ybshayu/ns/ui/home/StatusBar;)Lio/github/ybshayu/ns/ui/home/StatusBar$Listener;

    move-result-object p1

    invoke-interface {p1}, Lio/github/ybshayu/ns/ui/home/StatusBar$Listener;->onWallpaper()V

    goto :goto_0

    .line 127
    :cond_3
    iget-object p1, p0, Lio/github/ybshayu/ns/ui/home/StatusBar$1;->this$0:Lio/github/ybshayu/ns/ui/home/StatusBar;

    invoke-static {p1}, Lio/github/ybshayu/ns/ui/home/StatusBar;->access$000(Lio/github/ybshayu/ns/ui/home/StatusBar;)Lio/github/ybshayu/ns/ui/home/StatusBar$Listener;

    move-result-object p1

    invoke-interface {p1}, Lio/github/ybshayu/ns/ui/home/StatusBar$Listener;->onApps()V

    goto :goto_0

    .line 126
    :cond_4
    iget-object p1, p0, Lio/github/ybshayu/ns/ui/home/StatusBar$1;->this$0:Lio/github/ybshayu/ns/ui/home/StatusBar;

    invoke-static {p1}, Lio/github/ybshayu/ns/ui/home/StatusBar;->access$000(Lio/github/ybshayu/ns/ui/home/StatusBar;)Lio/github/ybshayu/ns/ui/home/StatusBar$Listener;

    move-result-object p1

    invoke-interface {p1}, Lio/github/ybshayu/ns/ui/home/StatusBar$Listener;->onHome()V

    .line 131
    :goto_0
    return-void
.end method
