.class Lio/github/ybshayu/ns/ui/page/ScenarioPage$1;
.super Ljava/lang/Object;
.source "ScenarioPage.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/github/ybshayu/ns/ui/page/ScenarioPage;->card(Landroid/content/Context;I)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lio/github/ybshayu/ns/ui/page/ScenarioPage;

.field final synthetic val$idx:I


# direct methods
.method constructor <init>(Lio/github/ybshayu/ns/ui/page/ScenarioPage;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 75
    iput-object p1, p0, Lio/github/ybshayu/ns/ui/page/ScenarioPage$1;->this$0:Lio/github/ybshayu/ns/ui/page/ScenarioPage;

    iput p2, p0, Lio/github/ybshayu/ns/ui/page/ScenarioPage$1;->val$idx:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 77
    invoke-static {p1}, Lio/github/ybshayu/ns/ui/page/Page;->toggleOn(Landroid/view/View;)Z

    move-result v0

    .line 78
    xor-int/lit8 v0, v0, 0x1

    invoke-static {p1, v0}, Lio/github/ybshayu/ns/ui/page/Page;->setToggleState(Landroid/view/View;Z)V

    .line 79
    iget-object p1, p0, Lio/github/ybshayu/ns/ui/page/ScenarioPage$1;->this$0:Lio/github/ybshayu/ns/ui/page/ScenarioPage;

    invoke-static {p1}, Lio/github/ybshayu/ns/ui/page/ScenarioPage;->access$000(Lio/github/ybshayu/ns/ui/page/ScenarioPage;)Lio/github/ybshayu/ns/data/Prefs;

    move-result-object p1

    if-eqz p1, :cond_0

    iget-object p1, p0, Lio/github/ybshayu/ns/ui/page/ScenarioPage$1;->this$0:Lio/github/ybshayu/ns/ui/page/ScenarioPage;

    invoke-static {p1}, Lio/github/ybshayu/ns/ui/page/ScenarioPage;->access$000(Lio/github/ybshayu/ns/ui/page/ScenarioPage;)Lio/github/ybshayu/ns/data/Prefs;

    move-result-object p1

    iget v1, p0, Lio/github/ybshayu/ns/ui/page/ScenarioPage$1;->val$idx:I

    invoke-virtual {p1, v1, v0}, Lio/github/ybshayu/ns/data/Prefs;->setScenario(IZ)V

    .line 80
    :cond_0
    return-void
.end method
