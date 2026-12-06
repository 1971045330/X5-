.class Lio/github/ybshayu/ns/ui/page/SettingsPage$5;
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


# direct methods
.method constructor <init>(Lio/github/ybshayu/ns/ui/page/SettingsPage;)V
    .locals 0

    .line 291
    iput-object p1, p0, Lio/github/ybshayu/ns/ui/page/SettingsPage$5;->this$0:Lio/github/ybshayu/ns/ui/page/SettingsPage;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 0

    .line 293
    iget-object p1, p0, Lio/github/ybshayu/ns/ui/page/SettingsPage$5;->this$0:Lio/github/ybshayu/ns/ui/page/SettingsPage;

    invoke-virtual {p1}, Lio/github/ybshayu/ns/ui/page/SettingsPage;->resetAllColors()V

    .line 294
    return-void
.end method
