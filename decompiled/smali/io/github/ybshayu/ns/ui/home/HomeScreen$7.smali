.class Lio/github/ybshayu/ns/ui/home/HomeScreen$7;
.super Ljava/lang/Object;
.source "HomeScreen.java"

# interfaces
.implements Lio/github/ybshayu/ns/ui/home/AppCard$Listener;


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

    .line 260
    iput-object p1, p0, Lio/github/ybshayu/ns/ui/home/HomeScreen$7;->this$0:Lio/github/ybshayu/ns/ui/home/HomeScreen;

    iput-object p2, p0, Lio/github/ybshayu/ns/ui/home/HomeScreen$7;->val$l:Lio/github/ybshayu/ns/ui/home/HomeScreen$Listener;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onAll()V
    .locals 1

    .line 262
    iget-object v0, p0, Lio/github/ybshayu/ns/ui/home/HomeScreen$7;->val$l:Lio/github/ybshayu/ns/ui/home/HomeScreen$Listener;

    invoke-interface {v0}, Lio/github/ybshayu/ns/ui/home/HomeScreen$Listener;->onOpenApps()V

    .line 263
    return-void
.end method

.method public onApp(Lio/github/ybshayu/ns/data/AppRepo$Entry;)V
    .locals 2

    .line 266
    iget-object v0, p0, Lio/github/ybshayu/ns/ui/home/HomeScreen$7;->val$l:Lio/github/ybshayu/ns/ui/home/HomeScreen$Listener;

    iget-object v1, p1, Lio/github/ybshayu/ns/data/AppRepo$Entry;->pkg:Ljava/lang/String;

    iget-object p1, p1, Lio/github/ybshayu/ns/data/AppRepo$Entry;->label:Ljava/lang/String;

    invoke-interface {v0, v1, p1}, Lio/github/ybshayu/ns/ui/home/HomeScreen$Listener;->onOpenApp(Ljava/lang/String;Ljava/lang/String;)V

    .line 267
    return-void
.end method
