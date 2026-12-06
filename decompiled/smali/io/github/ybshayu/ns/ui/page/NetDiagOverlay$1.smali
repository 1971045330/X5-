.class Lio/github/ybshayu/ns/ui/page/NetDiagOverlay$1;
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


# direct methods
.method constructor <init>(Lio/github/ybshayu/ns/ui/page/NetDiagOverlay;)V
    .locals 0

    .line 96
    iput-object p1, p0, Lio/github/ybshayu/ns/ui/page/NetDiagOverlay$1;->this$0:Lio/github/ybshayu/ns/ui/page/NetDiagOverlay;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 0

    .line 98
    iget-object p1, p0, Lio/github/ybshayu/ns/ui/page/NetDiagOverlay$1;->this$0:Lio/github/ybshayu/ns/ui/page/NetDiagOverlay;

    invoke-static {p1}, Lio/github/ybshayu/ns/ui/page/NetDiagOverlay;->access$000(Lio/github/ybshayu/ns/ui/page/NetDiagOverlay;)Landroid/widget/LinearLayout;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 99
    iget-object p1, p0, Lio/github/ybshayu/ns/ui/page/NetDiagOverlay$1;->this$0:Lio/github/ybshayu/ns/ui/page/NetDiagOverlay;

    invoke-static {p1}, Lio/github/ybshayu/ns/ui/page/NetDiagOverlay;->access$100(Lio/github/ybshayu/ns/ui/page/NetDiagOverlay;)V

    .line 100
    return-void
.end method
