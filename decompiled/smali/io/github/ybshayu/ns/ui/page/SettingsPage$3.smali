.class Lio/github/ybshayu/ns/ui/page/SettingsPage$3;
.super Ljava/lang/Object;
.source "SettingsPage.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/github/ybshayu/ns/ui/page/SettingsPage;-><init>(Landroid/content/Context;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lio/github/ybshayu/ns/ui/page/SettingsPage;

.field final synthetic val$fl:Lio/github/ybshayu/ns/diag/FlightLog;


# direct methods
.method constructor <init>(Lio/github/ybshayu/ns/ui/page/SettingsPage;Lio/github/ybshayu/ns/diag/FlightLog;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 183
    iput-object p1, p0, Lio/github/ybshayu/ns/ui/page/SettingsPage$3;->this$0:Lio/github/ybshayu/ns/ui/page/SettingsPage;

    iput-object p2, p0, Lio/github/ybshayu/ns/ui/page/SettingsPage$3;->val$fl:Lio/github/ybshayu/ns/diag/FlightLog;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 185
    iget-object p1, p0, Lio/github/ybshayu/ns/ui/page/SettingsPage$3;->val$fl:Lio/github/ybshayu/ns/diag/FlightLog;

    invoke-virtual {p1}, Lio/github/ybshayu/ns/diag/FlightLog;->cleanNow()V

    .line 186
    iget-object p1, p0, Lio/github/ybshayu/ns/ui/page/SettingsPage$3;->this$0:Lio/github/ybshayu/ns/ui/page/SettingsPage;

    invoke-static {p1}, Lio/github/ybshayu/ns/ui/page/SettingsPage;->access$200(Lio/github/ybshayu/ns/ui/page/SettingsPage;)Lio/github/ybshayu/ns/ui/page/SettingsPage$Listener;

    move-result-object p1

    if-eqz p1, :cond_0

    iget-object p1, p0, Lio/github/ybshayu/ns/ui/page/SettingsPage$3;->this$0:Lio/github/ybshayu/ns/ui/page/SettingsPage;

    invoke-static {p1}, Lio/github/ybshayu/ns/ui/page/SettingsPage;->access$200(Lio/github/ybshayu/ns/ui/page/SettingsPage;)Lio/github/ybshayu/ns/ui/page/SettingsPage$Listener;

    move-result-object p1

    const-string v0, "\u8f66\u673a\u4e0e U \u76d8\u65e5\u5fd7\u5df2\u6e05\u7406"

    invoke-interface {p1, v0}, Lio/github/ybshayu/ns/ui/page/SettingsPage$Listener;->toast(Ljava/lang/String;)V

    .line 187
    :cond_0
    return-void
.end method
