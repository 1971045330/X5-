.class Lio/github/ybshayu/ns/ui/home/HomeScreen$1;
.super Ljava/lang/Object;
.source "HomeScreen.java"

# interfaces
.implements Lio/github/ybshayu/ns/ui/home/NavPanels$Listener;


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

    .line 178
    iput-object p1, p0, Lio/github/ybshayu/ns/ui/home/HomeScreen$1;->this$0:Lio/github/ybshayu/ns/ui/home/HomeScreen;

    iput-object p2, p0, Lio/github/ybshayu/ns/ui/home/HomeScreen$1;->val$l:Lio/github/ybshayu/ns/ui/home/HomeScreen$Listener;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onOpenNav()V
    .locals 1

    .line 180
    iget-object v0, p0, Lio/github/ybshayu/ns/ui/home/HomeScreen$1;->val$l:Lio/github/ybshayu/ns/ui/home/HomeScreen$Listener;

    invoke-interface {v0}, Lio/github/ybshayu/ns/ui/home/HomeScreen$Listener;->onOpenNav()V

    .line 181
    return-void
.end method
