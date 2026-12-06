.class Lio/github/ybshayu/ns/ui/page/SettingsPage$11;
.super Ljava/lang/Object;
.source "SettingsPage.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/github/ybshayu/ns/ui/page/SettingsPage;->showCityPicker()V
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

    .line 591
    iput-object p1, p0, Lio/github/ybshayu/ns/ui/page/SettingsPage$11;->this$0:Lio/github/ybshayu/ns/ui/page/SettingsPage;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 593
    iget-object p1, p0, Lio/github/ybshayu/ns/ui/page/SettingsPage$11;->this$0:Lio/github/ybshayu/ns/ui/page/SettingsPage;

    invoke-static {p1}, Lio/github/ybshayu/ns/ui/page/SettingsPage;->access$1100(Lio/github/ybshayu/ns/ui/page/SettingsPage;)Landroid/widget/FrameLayout;

    move-result-object p1

    const/16 v0, 0x8

    invoke-virtual {p1, v0}, Landroid/widget/FrameLayout;->setVisibility(I)V

    .line 594
    return-void
.end method
