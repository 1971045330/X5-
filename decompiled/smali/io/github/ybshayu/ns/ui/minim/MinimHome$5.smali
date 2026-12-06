.class Lio/github/ybshayu/ns/ui/minim/MinimHome$5;
.super Ljava/lang/Object;
.source "MinimHome.java"

# interfaces
.implements Landroid/view/View$OnLongClickListener;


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

    .line 319
    iput-object p1, p0, Lio/github/ybshayu/ns/ui/minim/MinimHome$5;->this$0:Lio/github/ybshayu/ns/ui/minim/MinimHome;

    iput-object p2, p0, Lio/github/ybshayu/ns/ui/minim/MinimHome$5;->val$card:Landroid/view/View;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onLongClick(Landroid/view/View;)Z
    .locals 2

    .line 321
    iget-object p1, p0, Lio/github/ybshayu/ns/ui/minim/MinimHome$5;->this$0:Lio/github/ybshayu/ns/ui/minim/MinimHome;

    iget-object v0, p0, Lio/github/ybshayu/ns/ui/minim/MinimHome$5;->val$card:Landroid/view/View;

    invoke-static {p1, v0}, Lio/github/ybshayu/ns/ui/minim/MinimHome;->access$200(Lio/github/ybshayu/ns/ui/minim/MinimHome;Landroid/view/View;)I

    move-result p1

    .line 322
    const/4 v0, 0x1

    if-gez p1, :cond_0

    return v0

    .line 323
    :cond_0
    iget-object v1, p0, Lio/github/ybshayu/ns/ui/minim/MinimHome$5;->this$0:Lio/github/ybshayu/ns/ui/minim/MinimHome;

    invoke-static {v1, v0}, Lio/github/ybshayu/ns/ui/minim/MinimHome;->access$102(Lio/github/ybshayu/ns/ui/minim/MinimHome;Z)Z

    .line 324
    iget-object v1, p0, Lio/github/ybshayu/ns/ui/minim/MinimHome$5;->this$0:Lio/github/ybshayu/ns/ui/minim/MinimHome;

    invoke-static {v1, p1}, Lio/github/ybshayu/ns/ui/minim/MinimHome;->access$502(Lio/github/ybshayu/ns/ui/minim/MinimHome;I)I

    .line 325
    iget-object p1, p0, Lio/github/ybshayu/ns/ui/minim/MinimHome$5;->val$card:Landroid/view/View;

    const v1, 0x3f4ccccd    # 0.8f

    invoke-virtual {p1, v1}, Landroid/view/View;->setAlpha(F)V

    .line 326
    return v0
.end method
