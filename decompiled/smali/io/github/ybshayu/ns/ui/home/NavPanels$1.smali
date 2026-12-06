.class Lio/github/ybshayu/ns/ui/home/NavPanels$1;
.super Ljava/lang/Object;
.source "NavPanels.java"

# interfaces
.implements Lio/github/ybshayu/ns/ui/home/NavZone$Listener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/github/ybshayu/ns/ui/home/NavPanels;->setListener(Lio/github/ybshayu/ns/ui/home/NavPanels$Listener;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lio/github/ybshayu/ns/ui/home/NavPanels;

.field final synthetic val$l:Lio/github/ybshayu/ns/ui/home/NavPanels$Listener;


# direct methods
.method constructor <init>(Lio/github/ybshayu/ns/ui/home/NavPanels;Lio/github/ybshayu/ns/ui/home/NavPanels$Listener;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 98
    iput-object p1, p0, Lio/github/ybshayu/ns/ui/home/NavPanels$1;->this$0:Lio/github/ybshayu/ns/ui/home/NavPanels;

    iput-object p2, p0, Lio/github/ybshayu/ns/ui/home/NavPanels$1;->val$l:Lio/github/ybshayu/ns/ui/home/NavPanels$Listener;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onOpenNav()V
    .locals 1

    .line 100
    iget-object v0, p0, Lio/github/ybshayu/ns/ui/home/NavPanels$1;->val$l:Lio/github/ybshayu/ns/ui/home/NavPanels$Listener;

    if-eqz v0, :cond_0

    invoke-interface {v0}, Lio/github/ybshayu/ns/ui/home/NavPanels$Listener;->onOpenNav()V

    .line 101
    :cond_0
    return-void
.end method
