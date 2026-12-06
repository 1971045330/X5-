.class Lio/github/ybshayu/ns/ui/page/SettingsPage$16;
.super Ljava/lang/Object;
.source "SettingsPage.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/github/ybshayu/ns/ui/page/SettingsPage;->link(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;I)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lio/github/ybshayu/ns/ui/page/SettingsPage;

.field final synthetic val$which:I


# direct methods
.method constructor <init>(Lio/github/ybshayu/ns/ui/page/SettingsPage;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 865
    iput-object p1, p0, Lio/github/ybshayu/ns/ui/page/SettingsPage$16;->this$0:Lio/github/ybshayu/ns/ui/page/SettingsPage;

    iput p2, p0, Lio/github/ybshayu/ns/ui/page/SettingsPage$16;->val$which:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 867
    iget-object p1, p0, Lio/github/ybshayu/ns/ui/page/SettingsPage$16;->this$0:Lio/github/ybshayu/ns/ui/page/SettingsPage;

    invoke-static {p1}, Lio/github/ybshayu/ns/ui/page/SettingsPage;->access$200(Lio/github/ybshayu/ns/ui/page/SettingsPage;)Lio/github/ybshayu/ns/ui/page/SettingsPage$Listener;

    move-result-object p1

    if-eqz p1, :cond_0

    iget-object p1, p0, Lio/github/ybshayu/ns/ui/page/SettingsPage$16;->this$0:Lio/github/ybshayu/ns/ui/page/SettingsPage;

    invoke-static {p1}, Lio/github/ybshayu/ns/ui/page/SettingsPage;->access$200(Lio/github/ybshayu/ns/ui/page/SettingsPage;)Lio/github/ybshayu/ns/ui/page/SettingsPage$Listener;

    move-result-object p1

    iget v0, p0, Lio/github/ybshayu/ns/ui/page/SettingsPage$16;->val$which:I

    invoke-interface {p1, v0}, Lio/github/ybshayu/ns/ui/page/SettingsPage$Listener;->onOpenPage(I)V

    .line 868
    :cond_0
    return-void
.end method
