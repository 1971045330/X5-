.class Lio/github/ybshayu/ns/ui/home/DockBar$6;
.super Ljava/lang/Object;
.source "DockBar.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/github/ybshayu/ns/ui/home/DockBar;-><init>(Landroid/content/Context;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lio/github/ybshayu/ns/ui/home/DockBar;


# direct methods
.method constructor <init>(Lio/github/ybshayu/ns/ui/home/DockBar;)V
    .locals 0

    .line 154
    iput-object p1, p0, Lio/github/ybshayu/ns/ui/home/DockBar$6;->this$0:Lio/github/ybshayu/ns/ui/home/DockBar;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 4

    .line 156
    iget-object v0, p0, Lio/github/ybshayu/ns/ui/home/DockBar$6;->this$0:Lio/github/ybshayu/ns/ui/home/DockBar;

    invoke-static {v0}, Lio/github/ybshayu/ns/ui/home/DockBar;->access$000(Lio/github/ybshayu/ns/ui/home/DockBar;)Lio/github/ybshayu/ns/ui/home/DockBar$Listener;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {p1}, Landroid/view/View;->getWidth()I

    move-result v0

    if-lez v0, :cond_0

    .line 157
    iget-object v0, p0, Lio/github/ybshayu/ns/ui/home/DockBar$6;->this$0:Lio/github/ybshayu/ns/ui/home/DockBar;

    invoke-static {v0}, Lio/github/ybshayu/ns/ui/home/DockBar;->access$000(Lio/github/ybshayu/ns/ui/home/DockBar;)Lio/github/ybshayu/ns/ui/home/DockBar$Listener;

    move-result-object v0

    const/4 v1, 0x0

    const/high16 v2, 0x3f800000    # 1.0f

    iget-object v3, p0, Lio/github/ybshayu/ns/ui/home/DockBar$6;->this$0:Lio/github/ybshayu/ns/ui/home/DockBar;

    invoke-static {v3}, Lio/github/ybshayu/ns/ui/home/DockBar;->access$100(Lio/github/ybshayu/ns/ui/home/DockBar;)F

    move-result v3

    invoke-virtual {p1}, Landroid/view/View;->getWidth()I

    move-result p1

    int-to-float p1, p1

    div-float/2addr v3, p1

    invoke-static {v2, v3}, Ljava/lang/Math;->min(FF)F

    move-result p1

    invoke-static {v1, p1}, Ljava/lang/Math;->max(FF)F

    move-result p1

    invoke-interface {v0, p1}, Lio/github/ybshayu/ns/ui/home/DockBar$Listener;->onSeek(F)V

    .line 159
    :cond_0
    return-void
.end method
