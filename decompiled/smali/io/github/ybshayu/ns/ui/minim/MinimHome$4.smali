.class Lio/github/ybshayu/ns/ui/minim/MinimHome$4;
.super Ljava/lang/Object;
.source "MinimHome.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/github/ybshayu/ns/ui/minim/MinimHome;->bindCardTap(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lio/github/ybshayu/ns/ui/minim/MinimHome;

.field final synthetic val$card:Landroid/view/View;


# direct methods
.method constructor <init>(Lio/github/ybshayu/ns/ui/minim/MinimHome;Landroid/view/View;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 312
    iput-object p1, p0, Lio/github/ybshayu/ns/ui/minim/MinimHome$4;->this$0:Lio/github/ybshayu/ns/ui/minim/MinimHome;

    iput-object p2, p0, Lio/github/ybshayu/ns/ui/minim/MinimHome$4;->val$card:Landroid/view/View;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 314
    iget-object p1, p0, Lio/github/ybshayu/ns/ui/minim/MinimHome$4;->this$0:Lio/github/ybshayu/ns/ui/minim/MinimHome;

    invoke-static {p1}, Lio/github/ybshayu/ns/ui/minim/MinimHome;->access$100(Lio/github/ybshayu/ns/ui/minim/MinimHome;)Z

    move-result p1

    if-eqz p1, :cond_0

    return-void

    .line 315
    :cond_0
    iget-object p1, p0, Lio/github/ybshayu/ns/ui/minim/MinimHome$4;->this$0:Lio/github/ybshayu/ns/ui/minim/MinimHome;

    iget-object v0, p0, Lio/github/ybshayu/ns/ui/minim/MinimHome$4;->val$card:Landroid/view/View;

    invoke-static {p1, v0}, Lio/github/ybshayu/ns/ui/minim/MinimHome;->access$200(Lio/github/ybshayu/ns/ui/minim/MinimHome;Landroid/view/View;)I

    move-result p1

    .line 316
    if-ltz p1, :cond_2

    iget-object v0, p0, Lio/github/ybshayu/ns/ui/minim/MinimHome$4;->this$0:Lio/github/ybshayu/ns/ui/minim/MinimHome;

    invoke-static {v0}, Lio/github/ybshayu/ns/ui/minim/MinimHome;->access$300(Lio/github/ybshayu/ns/ui/minim/MinimHome;)I

    move-result v1

    if-ne v1, p1, :cond_1

    const/4 p1, -0x1

    :cond_1
    invoke-static {v0, p1}, Lio/github/ybshayu/ns/ui/minim/MinimHome;->access$400(Lio/github/ybshayu/ns/ui/minim/MinimHome;I)V

    .line 317
    :cond_2
    return-void
.end method
