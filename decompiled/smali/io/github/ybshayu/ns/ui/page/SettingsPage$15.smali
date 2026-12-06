.class Lio/github/ybshayu/ns/ui/page/SettingsPage$15;
.super Ljava/lang/Object;
.source "SettingsPage.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/github/ybshayu/ns/ui/page/SettingsPage;->cityChip(Landroid/content/Context;[Ljava/lang/String;)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lio/github/ybshayu/ns/ui/page/SettingsPage;

.field final synthetic val$item:[Ljava/lang/String;


# direct methods
.method constructor <init>(Lio/github/ybshayu/ns/ui/page/SettingsPage;[Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 818
    iput-object p1, p0, Lio/github/ybshayu/ns/ui/page/SettingsPage$15;->this$0:Lio/github/ybshayu/ns/ui/page/SettingsPage;

    iput-object p2, p0, Lio/github/ybshayu/ns/ui/page/SettingsPage$15;->val$item:[Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 3

    .line 820
    nop

    .line 822
    const/4 p1, 0x0

    :try_start_0
    iget-object v0, p0, Lio/github/ybshayu/ns/ui/page/SettingsPage$15;->val$item:[Ljava/lang/String;

    const/4 v1, 0x1

    aget-object v0, v0, v1

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 824
    goto :goto_0

    .line 823
    :catchall_0
    move-exception v0

    const/4 v0, 0x0

    .line 825
    :goto_0
    iget-object v1, p0, Lio/github/ybshayu/ns/ui/page/SettingsPage$15;->this$0:Lio/github/ybshayu/ns/ui/page/SettingsPage;

    invoke-static {v1}, Lio/github/ybshayu/ns/ui/page/SettingsPage;->access$200(Lio/github/ybshayu/ns/ui/page/SettingsPage;)Lio/github/ybshayu/ns/ui/page/SettingsPage$Listener;

    move-result-object v1

    if-eqz v1, :cond_1

    .line 826
    iget-object v1, p0, Lio/github/ybshayu/ns/ui/page/SettingsPage$15;->this$0:Lio/github/ybshayu/ns/ui/page/SettingsPage;

    invoke-static {v1}, Lio/github/ybshayu/ns/ui/page/SettingsPage;->access$200(Lio/github/ybshayu/ns/ui/page/SettingsPage;)Lio/github/ybshayu/ns/ui/page/SettingsPage$Listener;

    move-result-object v1

    if-nez v0, :cond_0

    const-string p1, ""

    goto :goto_1

    :cond_0
    iget-object v2, p0, Lio/github/ybshayu/ns/ui/page/SettingsPage$15;->val$item:[Ljava/lang/String;

    aget-object p1, v2, p1

    :goto_1
    invoke-interface {v1, v0, p1}, Lio/github/ybshayu/ns/ui/page/SettingsPage$Listener;->onWeatherCity(ILjava/lang/String;)V

    .line 828
    :cond_1
    iget-object p1, p0, Lio/github/ybshayu/ns/ui/page/SettingsPage$15;->this$0:Lio/github/ybshayu/ns/ui/page/SettingsPage;

    invoke-static {p1}, Lio/github/ybshayu/ns/ui/page/SettingsPage;->access$1400(Lio/github/ybshayu/ns/ui/page/SettingsPage;)V

    .line 829
    return-void
.end method
