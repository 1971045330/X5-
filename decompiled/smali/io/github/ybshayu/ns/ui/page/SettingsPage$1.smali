.class Lio/github/ybshayu/ns/ui/page/SettingsPage$1;
.super Ljava/lang/Object;
.source "SettingsPage.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lio/github/ybshayu/ns/ui/page/SettingsPage;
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

    .line 100
    iput-object p1, p0, Lio/github/ybshayu/ns/ui/page/SettingsPage$1;->this$0:Lio/github/ybshayu/ns/ui/page/SettingsPage;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 102
    iget-object v0, p0, Lio/github/ybshayu/ns/ui/page/SettingsPage$1;->this$0:Lio/github/ybshayu/ns/ui/page/SettingsPage;

    invoke-virtual {v0}, Lio/github/ybshayu/ns/ui/page/SettingsPage;->isShown()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lio/github/ybshayu/ns/ui/page/SettingsPage$1;->this$0:Lio/github/ybshayu/ns/ui/page/SettingsPage;

    invoke-static {v0}, Lio/github/ybshayu/ns/ui/page/SettingsPage;->access$000(Lio/github/ybshayu/ns/ui/page/SettingsPage;)V

    .line 103
    :cond_0
    iget-object v0, p0, Lio/github/ybshayu/ns/ui/page/SettingsPage$1;->this$0:Lio/github/ybshayu/ns/ui/page/SettingsPage;

    const-wide/16 v1, 0x7d0

    invoke-virtual {v0, p0, v1, v2}, Lio/github/ybshayu/ns/ui/page/SettingsPage;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 104
    return-void
.end method
