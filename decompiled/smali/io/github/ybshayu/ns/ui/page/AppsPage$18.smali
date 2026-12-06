.class Lio/github/ybshayu/ns/ui/page/AppsPage$18;
.super Ljava/lang/Object;
.source "AppsPage.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/github/ybshayu/ns/ui/page/AppsPage;->hiddenRow(Landroid/content/Context;Ljava/lang/String;)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lio/github/ybshayu/ns/ui/page/AppsPage;

.field final synthetic val$pkg:Ljava/lang/String;


# direct methods
.method constructor <init>(Lio/github/ybshayu/ns/ui/page/AppsPage;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 715
    iput-object p1, p0, Lio/github/ybshayu/ns/ui/page/AppsPage$18;->this$0:Lio/github/ybshayu/ns/ui/page/AppsPage;

    iput-object p2, p0, Lio/github/ybshayu/ns/ui/page/AppsPage$18;->val$pkg:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 717
    iget-object p1, p0, Lio/github/ybshayu/ns/ui/page/AppsPage$18;->this$0:Lio/github/ybshayu/ns/ui/page/AppsPage;

    iget-object v0, p0, Lio/github/ybshayu/ns/ui/page/AppsPage$18;->val$pkg:Ljava/lang/String;

    invoke-static {p1, v0}, Lio/github/ybshayu/ns/ui/page/AppsPage;->access$1300(Lio/github/ybshayu/ns/ui/page/AppsPage;Ljava/lang/String;)V

    .line 718
    return-void
.end method
