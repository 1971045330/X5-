.class Lio/github/ybshayu/ns/ui/page/SettingsPage$7;
.super Ljava/lang/Object;
.source "SettingsPage.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/github/ybshayu/ns/ui/page/SettingsPage;->rowToggle(Landroid/content/Context;ILjava/lang/String;Ljava/lang/String;)Landroid/view/View;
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

    .line 460
    iput-object p1, p0, Lio/github/ybshayu/ns/ui/page/SettingsPage$7;->this$0:Lio/github/ybshayu/ns/ui/page/SettingsPage;

    iput p2, p0, Lio/github/ybshayu/ns/ui/page/SettingsPage$7;->val$which:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 462
    invoke-static {p1}, Lio/github/ybshayu/ns/ui/page/Page;->toggleOn(Landroid/view/View;)Z

    move-result v0

    .line 463
    xor-int/lit8 v0, v0, 0x1

    invoke-static {p1, v0}, Lio/github/ybshayu/ns/ui/page/Page;->setToggleState(Landroid/view/View;Z)V

    .line 464
    iget-object p1, p0, Lio/github/ybshayu/ns/ui/page/SettingsPage$7;->this$0:Lio/github/ybshayu/ns/ui/page/SettingsPage;

    iget v1, p0, Lio/github/ybshayu/ns/ui/page/SettingsPage$7;->val$which:I

    invoke-static {p1, v1, v0}, Lio/github/ybshayu/ns/ui/page/SettingsPage;->access$800(Lio/github/ybshayu/ns/ui/page/SettingsPage;IZ)V

    .line 465
    return-void
.end method
