.class Lio/github/ybshayu/ns/ui/page/SettingsPage$14;
.super Ljava/lang/Object;
.source "SettingsPage.java"

# interfaces
.implements Lio/github/ybshayu/ns/ui/page/NetDiagOverlay$Listener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/github/ybshayu/ns/ui/page/SettingsPage;->showNetDiag()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lio/github/ybshayu/ns/ui/page/SettingsPage;


# direct methods
.method constructor <init>(Lio/github/ybshayu/ns/ui/page/SettingsPage;)V
    .locals 0

    .line 798
    iput-object p1, p0, Lio/github/ybshayu/ns/ui/page/SettingsPage$14;->this$0:Lio/github/ybshayu/ns/ui/page/SettingsPage;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClose()V
    .locals 2

    .line 800
    iget-object v0, p0, Lio/github/ybshayu/ns/ui/page/SettingsPage$14;->this$0:Lio/github/ybshayu/ns/ui/page/SettingsPage;

    invoke-static {v0}, Lio/github/ybshayu/ns/ui/page/SettingsPage;->access$1300(Lio/github/ybshayu/ns/ui/page/SettingsPage;)Lio/github/ybshayu/ns/ui/page/NetDiagOverlay;

    move-result-object v0

    if-nez v0, :cond_0

    return-void

    .line 801
    :cond_0
    iget-object v0, p0, Lio/github/ybshayu/ns/ui/page/SettingsPage$14;->this$0:Lio/github/ybshayu/ns/ui/page/SettingsPage;

    invoke-static {v0}, Lio/github/ybshayu/ns/ui/page/SettingsPage;->access$1300(Lio/github/ybshayu/ns/ui/page/SettingsPage;)Lio/github/ybshayu/ns/ui/page/NetDiagOverlay;

    move-result-object v0

    invoke-virtual {v0}, Lio/github/ybshayu/ns/ui/page/NetDiagOverlay;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    .line 802
    if-eqz v0, :cond_1

    iget-object v1, p0, Lio/github/ybshayu/ns/ui/page/SettingsPage$14;->this$0:Lio/github/ybshayu/ns/ui/page/SettingsPage;

    invoke-static {v1}, Lio/github/ybshayu/ns/ui/page/SettingsPage;->access$1300(Lio/github/ybshayu/ns/ui/page/SettingsPage;)Lio/github/ybshayu/ns/ui/page/NetDiagOverlay;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    .line 803
    :cond_1
    iget-object v0, p0, Lio/github/ybshayu/ns/ui/page/SettingsPage$14;->this$0:Lio/github/ybshayu/ns/ui/page/SettingsPage;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lio/github/ybshayu/ns/ui/page/SettingsPage;->access$1302(Lio/github/ybshayu/ns/ui/page/SettingsPage;Lio/github/ybshayu/ns/ui/page/NetDiagOverlay;)Lio/github/ybshayu/ns/ui/page/NetDiagOverlay;

    .line 804
    return-void
.end method

.method public onToast(Ljava/lang/String;)V
    .locals 1

    .line 807
    iget-object v0, p0, Lio/github/ybshayu/ns/ui/page/SettingsPage$14;->this$0:Lio/github/ybshayu/ns/ui/page/SettingsPage;

    invoke-static {v0}, Lio/github/ybshayu/ns/ui/page/SettingsPage;->access$200(Lio/github/ybshayu/ns/ui/page/SettingsPage;)Lio/github/ybshayu/ns/ui/page/SettingsPage$Listener;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lio/github/ybshayu/ns/ui/page/SettingsPage$14;->this$0:Lio/github/ybshayu/ns/ui/page/SettingsPage;

    invoke-static {v0}, Lio/github/ybshayu/ns/ui/page/SettingsPage;->access$200(Lio/github/ybshayu/ns/ui/page/SettingsPage;)Lio/github/ybshayu/ns/ui/page/SettingsPage$Listener;

    move-result-object v0

    invoke-interface {v0, p1}, Lio/github/ybshayu/ns/ui/page/SettingsPage$Listener;->toast(Ljava/lang/String;)V

    .line 808
    :cond_0
    return-void
.end method
