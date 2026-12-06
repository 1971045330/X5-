.class Lio/github/ybshayu/ns/ui/home/HomeScreen$4;
.super Ljava/lang/Object;
.source "HomeScreen.java"

# interfaces
.implements Lio/github/ybshayu/ns/ui/home/TravelCard$Listener;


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

    .line 225
    iput-object p1, p0, Lio/github/ybshayu/ns/ui/home/HomeScreen$4;->this$0:Lio/github/ybshayu/ns/ui/home/HomeScreen;

    iput-object p2, p0, Lio/github/ybshayu/ns/ui/home/HomeScreen$4;->val$l:Lio/github/ybshayu/ns/ui/home/HomeScreen$Listener;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onCompany()V
    .locals 1

    .line 235
    iget-object v0, p0, Lio/github/ybshayu/ns/ui/home/HomeScreen$4;->val$l:Lio/github/ybshayu/ns/ui/home/HomeScreen$Listener;

    invoke-interface {v0}, Lio/github/ybshayu/ns/ui/home/HomeScreen$Listener;->onGoCompany()V

    .line 236
    return-void
.end method

.method public onHome()V
    .locals 1

    .line 231
    iget-object v0, p0, Lio/github/ybshayu/ns/ui/home/HomeScreen$4;->val$l:Lio/github/ybshayu/ns/ui/home/HomeScreen$Listener;

    invoke-interface {v0}, Lio/github/ybshayu/ns/ui/home/HomeScreen$Listener;->onGoHome()V

    .line 232
    return-void
.end method

.method public onSearch()V
    .locals 1

    .line 227
    iget-object v0, p0, Lio/github/ybshayu/ns/ui/home/HomeScreen$4;->val$l:Lio/github/ybshayu/ns/ui/home/HomeScreen$Listener;

    invoke-interface {v0}, Lio/github/ybshayu/ns/ui/home/HomeScreen$Listener;->onSearch()V

    .line 228
    return-void
.end method

.method public onWeatherRefresh()V
    .locals 1

    .line 239
    iget-object v0, p0, Lio/github/ybshayu/ns/ui/home/HomeScreen$4;->val$l:Lio/github/ybshayu/ns/ui/home/HomeScreen$Listener;

    invoke-interface {v0}, Lio/github/ybshayu/ns/ui/home/HomeScreen$Listener;->onWeatherRefresh()V

    .line 240
    return-void
.end method
