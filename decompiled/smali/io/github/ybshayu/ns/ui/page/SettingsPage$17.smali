.class Lio/github/ybshayu/ns/ui/page/SettingsPage$17;
.super Ljava/lang/Object;
.source "SettingsPage.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/github/ybshayu/ns/ui/page/SettingsPage;->sys(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lio/github/ybshayu/ns/ui/page/SettingsPage;

.field final synthetic val$action:Ljava/lang/String;


# direct methods
.method constructor <init>(Lio/github/ybshayu/ns/ui/page/SettingsPage;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 980
    iput-object p1, p0, Lio/github/ybshayu/ns/ui/page/SettingsPage$17;->this$0:Lio/github/ybshayu/ns/ui/page/SettingsPage;

    iput-object p2, p0, Lio/github/ybshayu/ns/ui/page/SettingsPage$17;->val$action:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 982
    iget-object p1, p0, Lio/github/ybshayu/ns/ui/page/SettingsPage$17;->val$action:Ljava/lang/String;

    if-nez p1, :cond_1

    .line 983
    iget-object p1, p0, Lio/github/ybshayu/ns/ui/page/SettingsPage$17;->this$0:Lio/github/ybshayu/ns/ui/page/SettingsPage;

    invoke-static {p1}, Lio/github/ybshayu/ns/ui/page/SettingsPage;->access$200(Lio/github/ybshayu/ns/ui/page/SettingsPage;)Lio/github/ybshayu/ns/ui/page/SettingsPage$Listener;

    move-result-object p1

    if-eqz p1, :cond_0

    iget-object p1, p0, Lio/github/ybshayu/ns/ui/page/SettingsPage$17;->this$0:Lio/github/ybshayu/ns/ui/page/SettingsPage;

    invoke-static {p1}, Lio/github/ybshayu/ns/ui/page/SettingsPage;->access$200(Lio/github/ybshayu/ns/ui/page/SettingsPage;)Lio/github/ybshayu/ns/ui/page/SettingsPage$Listener;

    move-result-object p1

    const-string v0, "\u884c\u8f66\u89c6\u9891\u9700\u5728\u7cfb\u7edf\u8bbe\u7f6e\u91cc\u786e\u8ba4\u514d\u8d23"

    invoke-interface {p1, v0}, Lio/github/ybshayu/ns/ui/page/SettingsPage$Listener;->toast(Ljava/lang/String;)V

    .line 984
    :cond_0
    return-void

    .line 987
    :cond_1
    :try_start_0
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0, p1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 988
    const/high16 p1, 0x10000000

    invoke-virtual {v0, p1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 989
    iget-object p1, p0, Lio/github/ybshayu/ns/ui/page/SettingsPage$17;->this$0:Lio/github/ybshayu/ns/ui/page/SettingsPage;

    invoke-virtual {p1}, Lio/github/ybshayu/ns/ui/page/SettingsPage;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-virtual {p1, v0}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 992
    goto :goto_0

    .line 990
    :catchall_0
    move-exception p1

    .line 991
    iget-object p1, p0, Lio/github/ybshayu/ns/ui/page/SettingsPage$17;->this$0:Lio/github/ybshayu/ns/ui/page/SettingsPage;

    invoke-static {p1}, Lio/github/ybshayu/ns/ui/page/SettingsPage;->access$200(Lio/github/ybshayu/ns/ui/page/SettingsPage;)Lio/github/ybshayu/ns/ui/page/SettingsPage$Listener;

    move-result-object p1

    if-eqz p1, :cond_2

    iget-object p1, p0, Lio/github/ybshayu/ns/ui/page/SettingsPage$17;->this$0:Lio/github/ybshayu/ns/ui/page/SettingsPage;

    invoke-static {p1}, Lio/github/ybshayu/ns/ui/page/SettingsPage;->access$200(Lio/github/ybshayu/ns/ui/page/SettingsPage;)Lio/github/ybshayu/ns/ui/page/SettingsPage$Listener;

    move-result-object p1

    const-string v0, "\u672c\u673a\u6ca1\u6709\u8fd9\u4e2a\u8bbe\u7f6e\u9875"

    invoke-interface {p1, v0}, Lio/github/ybshayu/ns/ui/page/SettingsPage$Listener;->toast(Ljava/lang/String;)V

    .line 993
    :cond_2
    :goto_0
    return-void
.end method
