.class Lio/github/ybshayu/ns/ui/minim/MinimHome$1;
.super Ljava/lang/Object;
.source "MinimHome.java"

# interfaces
.implements Lio/github/ybshayu/ns/ui/minim/MinimNavCard$Listener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/github/ybshayu/ns/ui/minim/MinimHome;->buildCards(Landroid/content/Context;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lio/github/ybshayu/ns/ui/minim/MinimHome;


# direct methods
.method constructor <init>(Lio/github/ybshayu/ns/ui/minim/MinimHome;)V
    .locals 0

    .line 120
    iput-object p1, p0, Lio/github/ybshayu/ns/ui/minim/MinimHome$1;->this$0:Lio/github/ybshayu/ns/ui/minim/MinimHome;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onBrandClick()V
    .locals 1

    .line 138
    iget-object v0, p0, Lio/github/ybshayu/ns/ui/minim/MinimHome$1;->this$0:Lio/github/ybshayu/ns/ui/minim/MinimHome;

    invoke-static {v0}, Lio/github/ybshayu/ns/ui/minim/MinimHome;->access$000(Lio/github/ybshayu/ns/ui/minim/MinimHome;)Lio/github/ybshayu/ns/ui/minim/MinimHome$Listener;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lio/github/ybshayu/ns/ui/minim/MinimHome$1;->this$0:Lio/github/ybshayu/ns/ui/minim/MinimHome;

    invoke-static {v0}, Lio/github/ybshayu/ns/ui/minim/MinimHome;->access$000(Lio/github/ybshayu/ns/ui/minim/MinimHome;)Lio/github/ybshayu/ns/ui/minim/MinimHome$Listener;

    move-result-object v0

    invoke-interface {v0}, Lio/github/ybshayu/ns/ui/minim/MinimHome$Listener;->onBrandClick()V

    .line 139
    :cond_0
    return-void
.end method

.method public onExitNav()V
    .locals 1

    .line 134
    iget-object v0, p0, Lio/github/ybshayu/ns/ui/minim/MinimHome$1;->this$0:Lio/github/ybshayu/ns/ui/minim/MinimHome;

    invoke-static {v0}, Lio/github/ybshayu/ns/ui/minim/MinimHome;->access$000(Lio/github/ybshayu/ns/ui/minim/MinimHome;)Lio/github/ybshayu/ns/ui/minim/MinimHome$Listener;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lio/github/ybshayu/ns/ui/minim/MinimHome$1;->this$0:Lio/github/ybshayu/ns/ui/minim/MinimHome;

    invoke-static {v0}, Lio/github/ybshayu/ns/ui/minim/MinimHome;->access$000(Lio/github/ybshayu/ns/ui/minim/MinimHome;)Lio/github/ybshayu/ns/ui/minim/MinimHome$Listener;

    move-result-object v0

    invoke-interface {v0}, Lio/github/ybshayu/ns/ui/minim/MinimHome$Listener;->onExitNav()V

    .line 135
    :cond_0
    return-void
.end method

.method public onGoCompany()V
    .locals 1

    .line 130
    iget-object v0, p0, Lio/github/ybshayu/ns/ui/minim/MinimHome$1;->this$0:Lio/github/ybshayu/ns/ui/minim/MinimHome;

    invoke-static {v0}, Lio/github/ybshayu/ns/ui/minim/MinimHome;->access$000(Lio/github/ybshayu/ns/ui/minim/MinimHome;)Lio/github/ybshayu/ns/ui/minim/MinimHome$Listener;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lio/github/ybshayu/ns/ui/minim/MinimHome$1;->this$0:Lio/github/ybshayu/ns/ui/minim/MinimHome;

    invoke-static {v0}, Lio/github/ybshayu/ns/ui/minim/MinimHome;->access$000(Lio/github/ybshayu/ns/ui/minim/MinimHome;)Lio/github/ybshayu/ns/ui/minim/MinimHome$Listener;

    move-result-object v0

    invoke-interface {v0}, Lio/github/ybshayu/ns/ui/minim/MinimHome$Listener;->onGoCompany()V

    .line 131
    :cond_0
    return-void
.end method

.method public onGoHome()V
    .locals 1

    .line 126
    iget-object v0, p0, Lio/github/ybshayu/ns/ui/minim/MinimHome$1;->this$0:Lio/github/ybshayu/ns/ui/minim/MinimHome;

    invoke-static {v0}, Lio/github/ybshayu/ns/ui/minim/MinimHome;->access$000(Lio/github/ybshayu/ns/ui/minim/MinimHome;)Lio/github/ybshayu/ns/ui/minim/MinimHome$Listener;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lio/github/ybshayu/ns/ui/minim/MinimHome$1;->this$0:Lio/github/ybshayu/ns/ui/minim/MinimHome;

    invoke-static {v0}, Lio/github/ybshayu/ns/ui/minim/MinimHome;->access$000(Lio/github/ybshayu/ns/ui/minim/MinimHome;)Lio/github/ybshayu/ns/ui/minim/MinimHome$Listener;

    move-result-object v0

    invoke-interface {v0}, Lio/github/ybshayu/ns/ui/minim/MinimHome$Listener;->onGoHome()V

    .line 127
    :cond_0
    return-void
.end method

.method public onOpenNav()V
    .locals 1

    .line 122
    iget-object v0, p0, Lio/github/ybshayu/ns/ui/minim/MinimHome$1;->this$0:Lio/github/ybshayu/ns/ui/minim/MinimHome;

    invoke-static {v0}, Lio/github/ybshayu/ns/ui/minim/MinimHome;->access$000(Lio/github/ybshayu/ns/ui/minim/MinimHome;)Lio/github/ybshayu/ns/ui/minim/MinimHome$Listener;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lio/github/ybshayu/ns/ui/minim/MinimHome$1;->this$0:Lio/github/ybshayu/ns/ui/minim/MinimHome;

    invoke-static {v0}, Lio/github/ybshayu/ns/ui/minim/MinimHome;->access$000(Lio/github/ybshayu/ns/ui/minim/MinimHome;)Lio/github/ybshayu/ns/ui/minim/MinimHome$Listener;

    move-result-object v0

    invoke-interface {v0}, Lio/github/ybshayu/ns/ui/minim/MinimHome$Listener;->onOpenNav()V

    .line 123
    :cond_0
    return-void
.end method
