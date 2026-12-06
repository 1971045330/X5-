.class Lio/github/ybshayu/ns/ui/page/NetDiagOverlay$3;
.super Ljava/lang/Object;
.source "NetDiagOverlay.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/github/ybshayu/ns/ui/page/NetDiagOverlay;-><init>(Landroid/content/Context;Lio/github/ybshayu/ns/ui/page/NetDiagOverlay$Listener;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lio/github/ybshayu/ns/ui/page/NetDiagOverlay;

.field final synthetic val$l:Lio/github/ybshayu/ns/ui/page/NetDiagOverlay$Listener;


# direct methods
.method constructor <init>(Lio/github/ybshayu/ns/ui/page/NetDiagOverlay;Lio/github/ybshayu/ns/ui/page/NetDiagOverlay$Listener;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 125
    iput-object p1, p0, Lio/github/ybshayu/ns/ui/page/NetDiagOverlay$3;->this$0:Lio/github/ybshayu/ns/ui/page/NetDiagOverlay;

    iput-object p2, p0, Lio/github/ybshayu/ns/ui/page/NetDiagOverlay$3;->val$l:Lio/github/ybshayu/ns/ui/page/NetDiagOverlay$Listener;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 127
    iget-object p1, p0, Lio/github/ybshayu/ns/ui/page/NetDiagOverlay$3;->this$0:Lio/github/ybshayu/ns/ui/page/NetDiagOverlay;

    const/4 v0, 0x1

    invoke-static {p1, v0}, Lio/github/ybshayu/ns/ui/page/NetDiagOverlay;->access$502(Lio/github/ybshayu/ns/ui/page/NetDiagOverlay;Z)Z

    .line 128
    iget-object p1, p0, Lio/github/ybshayu/ns/ui/page/NetDiagOverlay$3;->val$l:Lio/github/ybshayu/ns/ui/page/NetDiagOverlay$Listener;

    if-eqz p1, :cond_0

    invoke-interface {p1}, Lio/github/ybshayu/ns/ui/page/NetDiagOverlay$Listener;->onClose()V

    .line 129
    :cond_0
    return-void
.end method
