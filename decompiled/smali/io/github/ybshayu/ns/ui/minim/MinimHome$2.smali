.class Lio/github/ybshayu/ns/ui/minim/MinimHome$2;
.super Ljava/lang/Object;
.source "MinimHome.java"

# interfaces
.implements Lio/github/ybshayu/ns/ui/minim/MinimMusicCard$Listener;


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

    .line 141
    iput-object p1, p0, Lio/github/ybshayu/ns/ui/minim/MinimHome$2;->this$0:Lio/github/ybshayu/ns/ui/minim/MinimHome;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onNext()V
    .locals 1

    .line 151
    iget-object v0, p0, Lio/github/ybshayu/ns/ui/minim/MinimHome$2;->this$0:Lio/github/ybshayu/ns/ui/minim/MinimHome;

    invoke-static {v0}, Lio/github/ybshayu/ns/ui/minim/MinimHome;->access$000(Lio/github/ybshayu/ns/ui/minim/MinimHome;)Lio/github/ybshayu/ns/ui/minim/MinimHome$Listener;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lio/github/ybshayu/ns/ui/minim/MinimHome$2;->this$0:Lio/github/ybshayu/ns/ui/minim/MinimHome;

    invoke-static {v0}, Lio/github/ybshayu/ns/ui/minim/MinimHome;->access$000(Lio/github/ybshayu/ns/ui/minim/MinimHome;)Lio/github/ybshayu/ns/ui/minim/MinimHome$Listener;

    move-result-object v0

    invoke-interface {v0}, Lio/github/ybshayu/ns/ui/minim/MinimHome$Listener;->onMusicNext()V

    .line 152
    :cond_0
    return-void
.end method

.method public onPrev()V
    .locals 1

    .line 147
    iget-object v0, p0, Lio/github/ybshayu/ns/ui/minim/MinimHome$2;->this$0:Lio/github/ybshayu/ns/ui/minim/MinimHome;

    invoke-static {v0}, Lio/github/ybshayu/ns/ui/minim/MinimHome;->access$000(Lio/github/ybshayu/ns/ui/minim/MinimHome;)Lio/github/ybshayu/ns/ui/minim/MinimHome$Listener;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lio/github/ybshayu/ns/ui/minim/MinimHome$2;->this$0:Lio/github/ybshayu/ns/ui/minim/MinimHome;

    invoke-static {v0}, Lio/github/ybshayu/ns/ui/minim/MinimHome;->access$000(Lio/github/ybshayu/ns/ui/minim/MinimHome;)Lio/github/ybshayu/ns/ui/minim/MinimHome$Listener;

    move-result-object v0

    invoke-interface {v0}, Lio/github/ybshayu/ns/ui/minim/MinimHome$Listener;->onMusicPrev()V

    .line 148
    :cond_0
    return-void
.end method

.method public onToggle()V
    .locals 1

    .line 143
    iget-object v0, p0, Lio/github/ybshayu/ns/ui/minim/MinimHome$2;->this$0:Lio/github/ybshayu/ns/ui/minim/MinimHome;

    invoke-static {v0}, Lio/github/ybshayu/ns/ui/minim/MinimHome;->access$000(Lio/github/ybshayu/ns/ui/minim/MinimHome;)Lio/github/ybshayu/ns/ui/minim/MinimHome$Listener;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lio/github/ybshayu/ns/ui/minim/MinimHome$2;->this$0:Lio/github/ybshayu/ns/ui/minim/MinimHome;

    invoke-static {v0}, Lio/github/ybshayu/ns/ui/minim/MinimHome;->access$000(Lio/github/ybshayu/ns/ui/minim/MinimHome;)Lio/github/ybshayu/ns/ui/minim/MinimHome$Listener;

    move-result-object v0

    invoke-interface {v0}, Lio/github/ybshayu/ns/ui/minim/MinimHome$Listener;->onMusicToggle()V

    .line 144
    :cond_0
    return-void
.end method
