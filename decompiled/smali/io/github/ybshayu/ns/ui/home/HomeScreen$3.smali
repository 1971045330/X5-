.class Lio/github/ybshayu/ns/ui/home/HomeScreen$3;
.super Ljava/lang/Object;
.source "HomeScreen.java"

# interfaces
.implements Lio/github/ybshayu/ns/ui/home/StatusBar$Listener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/github/ybshayu/ns/ui/home/HomeScreen;->setListener(Lio/github/ybshayu/ns/ui/home/HomeScreen$Listener;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lio/github/ybshayu/ns/ui/home/HomeScreen;

.field final synthetic val$l:Lio/github/ybshayu/ns/ui/home/HomeScreen$Listener;


# direct methods
.method constructor <init>(Lio/github/ybshayu/ns/ui/home/HomeScreen;Lio/github/ybshayu/ns/ui/home/HomeScreen$Listener;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 216
    iput-object p1, p0, Lio/github/ybshayu/ns/ui/home/HomeScreen$3;->this$0:Lio/github/ybshayu/ns/ui/home/HomeScreen;

    iput-object p2, p0, Lio/github/ybshayu/ns/ui/home/HomeScreen$3;->val$l:Lio/github/ybshayu/ns/ui/home/HomeScreen$Listener;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onApps()V
    .locals 1

    .line 218
    iget-object v0, p0, Lio/github/ybshayu/ns/ui/home/HomeScreen$3;->val$l:Lio/github/ybshayu/ns/ui/home/HomeScreen$Listener;

    invoke-interface {v0}, Lio/github/ybshayu/ns/ui/home/HomeScreen$Listener;->onOpenApps()V

    return-void
.end method

.method public onHome()V
    .locals 1

    .line 217
    iget-object v0, p0, Lio/github/ybshayu/ns/ui/home/HomeScreen$3;->val$l:Lio/github/ybshayu/ns/ui/home/HomeScreen$Listener;

    invoke-interface {v0}, Lio/github/ybshayu/ns/ui/home/HomeScreen$Listener;->onOpenHome()V

    return-void
.end method

.method public onSettings()V
    .locals 1

    .line 220
    iget-object v0, p0, Lio/github/ybshayu/ns/ui/home/HomeScreen$3;->val$l:Lio/github/ybshayu/ns/ui/home/HomeScreen$Listener;

    invoke-interface {v0}, Lio/github/ybshayu/ns/ui/home/HomeScreen$Listener;->onOpenSettings()V

    return-void
.end method

.method public onSwitchHomeLayout()V
    .locals 1

    .line 221
    iget-object v0, p0, Lio/github/ybshayu/ns/ui/home/HomeScreen$3;->val$l:Lio/github/ybshayu/ns/ui/home/HomeScreen$Listener;

    invoke-interface {v0}, Lio/github/ybshayu/ns/ui/home/HomeScreen$Listener;->onSwitchHomeLayout()V

    return-void
.end method

.method public onToggle(IZ)V
    .locals 1

    .line 223
    iget-object v0, p0, Lio/github/ybshayu/ns/ui/home/HomeScreen$3;->val$l:Lio/github/ybshayu/ns/ui/home/HomeScreen$Listener;

    invoke-interface {v0, p1, p2}, Lio/github/ybshayu/ns/ui/home/HomeScreen$Listener;->onToggle(IZ)V

    return-void
.end method

.method public onToggleDayNight()V
    .locals 1

    .line 222
    iget-object v0, p0, Lio/github/ybshayu/ns/ui/home/HomeScreen$3;->val$l:Lio/github/ybshayu/ns/ui/home/HomeScreen$Listener;

    invoke-interface {v0}, Lio/github/ybshayu/ns/ui/home/HomeScreen$Listener;->onToggleDayNight()V

    return-void
.end method

.method public onWallpaper()V
    .locals 1

    .line 219
    iget-object v0, p0, Lio/github/ybshayu/ns/ui/home/HomeScreen$3;->val$l:Lio/github/ybshayu/ns/ui/home/HomeScreen$Listener;

    invoke-interface {v0}, Lio/github/ybshayu/ns/ui/home/HomeScreen$Listener;->onOpenWallpaper()V

    return-void
.end method
