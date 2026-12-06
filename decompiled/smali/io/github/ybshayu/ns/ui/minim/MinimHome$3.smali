.class Lio/github/ybshayu/ns/ui/minim/MinimHome$3;
.super Ljava/lang/Object;
.source "MinimHome.java"

# interfaces
.implements Lio/github/ybshayu/ns/ui/minim/MinimAppCard$Listener;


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

    .line 154
    iput-object p1, p0, Lio/github/ybshayu/ns/ui/minim/MinimHome$3;->this$0:Lio/github/ybshayu/ns/ui/minim/MinimHome;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onApp(Lio/github/ybshayu/ns/data/AppRepo$Entry;)V
    .locals 1

    .line 156
    iget-object v0, p0, Lio/github/ybshayu/ns/ui/minim/MinimHome$3;->this$0:Lio/github/ybshayu/ns/ui/minim/MinimHome;

    invoke-static {v0}, Lio/github/ybshayu/ns/ui/minim/MinimHome;->access$000(Lio/github/ybshayu/ns/ui/minim/MinimHome;)Lio/github/ybshayu/ns/ui/minim/MinimHome$Listener;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lio/github/ybshayu/ns/ui/minim/MinimHome$3;->this$0:Lio/github/ybshayu/ns/ui/minim/MinimHome;

    invoke-static {v0}, Lio/github/ybshayu/ns/ui/minim/MinimHome;->access$000(Lio/github/ybshayu/ns/ui/minim/MinimHome;)Lio/github/ybshayu/ns/ui/minim/MinimHome$Listener;

    move-result-object v0

    invoke-interface {v0, p1}, Lio/github/ybshayu/ns/ui/minim/MinimHome$Listener;->onOpenApp(Lio/github/ybshayu/ns/data/AppRepo$Entry;)V

    .line 157
    :cond_0
    return-void
.end method

.method public onWeatherRefresh()V
    .locals 1

    .line 160
    iget-object v0, p0, Lio/github/ybshayu/ns/ui/minim/MinimHome$3;->this$0:Lio/github/ybshayu/ns/ui/minim/MinimHome;

    invoke-static {v0}, Lio/github/ybshayu/ns/ui/minim/MinimHome;->access$000(Lio/github/ybshayu/ns/ui/minim/MinimHome;)Lio/github/ybshayu/ns/ui/minim/MinimHome$Listener;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lio/github/ybshayu/ns/ui/minim/MinimHome$3;->this$0:Lio/github/ybshayu/ns/ui/minim/MinimHome;

    invoke-static {v0}, Lio/github/ybshayu/ns/ui/minim/MinimHome;->access$000(Lio/github/ybshayu/ns/ui/minim/MinimHome;)Lio/github/ybshayu/ns/ui/minim/MinimHome$Listener;

    move-result-object v0

    invoke-interface {v0}, Lio/github/ybshayu/ns/ui/minim/MinimHome$Listener;->onWeatherRefresh()V

    .line 161
    :cond_0
    return-void
.end method
