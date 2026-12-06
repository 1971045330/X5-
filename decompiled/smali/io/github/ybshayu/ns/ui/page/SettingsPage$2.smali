.class Lio/github/ybshayu/ns/ui/page/SettingsPage$2;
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

.field final synthetic val$logBtn:Landroid/widget/TextView;


# direct methods
.method constructor <init>(Lio/github/ybshayu/ns/ui/page/SettingsPage;Lio/github/ybshayu/ns/diag/FlightLog;Landroid/widget/TextView;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 160
    iput-object p1, p0, Lio/github/ybshayu/ns/ui/page/SettingsPage$2;->this$0:Lio/github/ybshayu/ns/ui/page/SettingsPage;

    iput-object p2, p0, Lio/github/ybshayu/ns/ui/page/SettingsPage$2;->val$fl:Lio/github/ybshayu/ns/diag/FlightLog;

    iput-object p3, p0, Lio/github/ybshayu/ns/ui/page/SettingsPage$2;->val$logBtn:Landroid/widget/TextView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 162
    iget-object p1, p0, Lio/github/ybshayu/ns/ui/page/SettingsPage$2;->val$fl:Lio/github/ybshayu/ns/diag/FlightLog;

    invoke-virtual {p1}, Lio/github/ybshayu/ns/diag/FlightLog;->isLogEnabled()Z

    move-result p1

    .line 163
    xor-int/lit8 p1, p1, 0x1

    iget-object v0, p0, Lio/github/ybshayu/ns/ui/page/SettingsPage$2;->val$fl:Lio/github/ybshayu/ns/diag/FlightLog;

    invoke-virtual {v0, p1}, Lio/github/ybshayu/ns/diag/FlightLog;->setLogEnabled(Z)V

    .line 164
    iget-object v0, p0, Lio/github/ybshayu/ns/ui/page/SettingsPage$2;->val$logBtn:Landroid/widget/TextView;

    iget-object v1, p0, Lio/github/ybshayu/ns/ui/page/SettingsPage$2;->val$fl:Lio/github/ybshayu/ns/diag/FlightLog;

    invoke-static {v1}, Lio/github/ybshayu/ns/ui/page/SettingsPage;->access$100(Lio/github/ybshayu/ns/diag/FlightLog;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 165
    iget-object v0, p0, Lio/github/ybshayu/ns/ui/page/SettingsPage$2;->this$0:Lio/github/ybshayu/ns/ui/page/SettingsPage;

    invoke-static {v0}, Lio/github/ybshayu/ns/ui/page/SettingsPage;->access$200(Lio/github/ybshayu/ns/ui/page/SettingsPage;)Lio/github/ybshayu/ns/ui/page/SettingsPage$Listener;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 166
    iget-object v0, p0, Lio/github/ybshayu/ns/ui/page/SettingsPage$2;->this$0:Lio/github/ybshayu/ns/ui/page/SettingsPage;

    invoke-static {v0}, Lio/github/ybshayu/ns/ui/page/SettingsPage;->access$200(Lio/github/ybshayu/ns/ui/page/SettingsPage;)Lio/github/ybshayu/ns/ui/page/SettingsPage$Listener;

    move-result-object v0

    if-eqz p1, :cond_0

    const-string p1, "\u65e5\u5fd7\u5df2\u5f00\u542f\uff08\u6062\u590d U \u76d8\u955c\u50cf\uff09"

    goto :goto_0

    :cond_0
    const-string p1, "\u65e5\u5fd7\u5df2\u5173\u95ed\uff08\u505c\u5199 + \u505c\u955c\u50cf\uff09"

    :goto_0
    invoke-interface {v0, p1}, Lio/github/ybshayu/ns/ui/page/SettingsPage$Listener;->toast(Ljava/lang/String;)V

    .line 168
    :cond_1
    return-void
.end method
