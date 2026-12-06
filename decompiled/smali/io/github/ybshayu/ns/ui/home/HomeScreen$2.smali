.class Lio/github/ybshayu/ns/ui/home/HomeScreen$2;
.super Ljava/lang/Object;
.source "HomeScreen.java"

# interfaces
.implements Lio/github/ybshayu/ns/ui/minim/MinimHome$Listener;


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

    .line 183
    iput-object p1, p0, Lio/github/ybshayu/ns/ui/home/HomeScreen$2;->this$0:Lio/github/ybshayu/ns/ui/home/HomeScreen;

    iput-object p2, p0, Lio/github/ybshayu/ns/ui/home/HomeScreen$2;->val$l:Lio/github/ybshayu/ns/ui/home/HomeScreen$Listener;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onBrandClick()V
    .locals 1

    .line 213
    iget-object v0, p0, Lio/github/ybshayu/ns/ui/home/HomeScreen$2;->val$l:Lio/github/ybshayu/ns/ui/home/HomeScreen$Listener;

    invoke-interface {v0}, Lio/github/ybshayu/ns/ui/home/HomeScreen$Listener;->onToggleDayNight()V

    .line 214
    return-void
.end method

.method public onExitNav()V
    .locals 1

    .line 209
    iget-object v0, p0, Lio/github/ybshayu/ns/ui/home/HomeScreen$2;->val$l:Lio/github/ybshayu/ns/ui/home/HomeScreen$Listener;

    invoke-interface {v0}, Lio/github/ybshayu/ns/ui/home/HomeScreen$Listener;->onExitNav()V

    .line 210
    return-void
.end method

.method public onGoCompany()V
    .locals 1

    .line 191
    iget-object v0, p0, Lio/github/ybshayu/ns/ui/home/HomeScreen$2;->val$l:Lio/github/ybshayu/ns/ui/home/HomeScreen$Listener;

    invoke-interface {v0}, Lio/github/ybshayu/ns/ui/home/HomeScreen$Listener;->onGoCompany()V

    .line 192
    return-void
.end method

.method public onGoHome()V
    .locals 1

    .line 188
    iget-object v0, p0, Lio/github/ybshayu/ns/ui/home/HomeScreen$2;->val$l:Lio/github/ybshayu/ns/ui/home/HomeScreen$Listener;

    invoke-interface {v0}, Lio/github/ybshayu/ns/ui/home/HomeScreen$Listener;->onGoHome()V

    .line 189
    return-void
.end method

.method public onMusicNext()V
    .locals 1

    .line 203
    iget-object v0, p0, Lio/github/ybshayu/ns/ui/home/HomeScreen$2;->val$l:Lio/github/ybshayu/ns/ui/home/HomeScreen$Listener;

    invoke-interface {v0}, Lio/github/ybshayu/ns/ui/home/HomeScreen$Listener;->onMusicNext()V

    .line 204
    return-void
.end method

.method public onMusicPrev()V
    .locals 1

    .line 200
    iget-object v0, p0, Lio/github/ybshayu/ns/ui/home/HomeScreen$2;->val$l:Lio/github/ybshayu/ns/ui/home/HomeScreen$Listener;

    invoke-interface {v0}, Lio/github/ybshayu/ns/ui/home/HomeScreen$Listener;->onMusicPrev()V

    .line 201
    return-void
.end method

.method public onMusicToggle()V
    .locals 1

    .line 197
    iget-object v0, p0, Lio/github/ybshayu/ns/ui/home/HomeScreen$2;->val$l:Lio/github/ybshayu/ns/ui/home/HomeScreen$Listener;

    invoke-interface {v0}, Lio/github/ybshayu/ns/ui/home/HomeScreen$Listener;->onMusicToggle()V

    .line 198
    return-void
.end method

.method public onOpenApp(Lio/github/ybshayu/ns/data/AppRepo$Entry;)V
    .locals 2

    .line 194
    iget-object v0, p0, Lio/github/ybshayu/ns/ui/home/HomeScreen$2;->val$l:Lio/github/ybshayu/ns/ui/home/HomeScreen$Listener;

    iget-object v1, p1, Lio/github/ybshayu/ns/data/AppRepo$Entry;->pkg:Ljava/lang/String;

    iget-object p1, p1, Lio/github/ybshayu/ns/data/AppRepo$Entry;->label:Ljava/lang/String;

    invoke-interface {v0, v1, p1}, Lio/github/ybshayu/ns/ui/home/HomeScreen$Listener;->onOpenApp(Ljava/lang/String;Ljava/lang/String;)V

    .line 195
    return-void
.end method

.method public onOpenNav()V
    .locals 1

    .line 185
    iget-object v0, p0, Lio/github/ybshayu/ns/ui/home/HomeScreen$2;->val$l:Lio/github/ybshayu/ns/ui/home/HomeScreen$Listener;

    invoke-interface {v0}, Lio/github/ybshayu/ns/ui/home/HomeScreen$Listener;->onOpenNav()V

    .line 186
    return-void
.end method

.method public onWeatherRefresh()V
    .locals 1

    .line 206
    iget-object v0, p0, Lio/github/ybshayu/ns/ui/home/HomeScreen$2;->val$l:Lio/github/ybshayu/ns/ui/home/HomeScreen$Listener;

    invoke-interface {v0}, Lio/github/ybshayu/ns/ui/home/HomeScreen$Listener;->onWeatherRefresh()V

    .line 207
    return-void
.end method
