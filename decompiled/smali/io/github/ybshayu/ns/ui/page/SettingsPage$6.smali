.class Lio/github/ybshayu/ns/ui/page/SettingsPage$6;
.super Ljava/lang/Object;
.source "SettingsPage.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/github/ybshayu/ns/ui/page/SettingsPage;->swatch(Landroid/content/Context;III)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lio/github/ybshayu/ns/ui/page/SettingsPage;

.field final synthetic val$idx:I

.field final synthetic val$which:I


# direct methods
.method constructor <init>(Lio/github/ybshayu/ns/ui/page/SettingsPage;II)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 421
    iput-object p1, p0, Lio/github/ybshayu/ns/ui/page/SettingsPage$6;->this$0:Lio/github/ybshayu/ns/ui/page/SettingsPage;

    iput p2, p0, Lio/github/ybshayu/ns/ui/page/SettingsPage$6;->val$which:I

    iput p3, p0, Lio/github/ybshayu/ns/ui/page/SettingsPage$6;->val$idx:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 3

    .line 423
    iget-object p1, p0, Lio/github/ybshayu/ns/ui/page/SettingsPage$6;->this$0:Lio/github/ybshayu/ns/ui/page/SettingsPage;

    invoke-static {p1}, Lio/github/ybshayu/ns/ui/page/SettingsPage;->access$400(Lio/github/ybshayu/ns/ui/page/SettingsPage;)Lio/github/ybshayu/ns/data/Prefs;

    move-result-object p1

    if-nez p1, :cond_0

    return-void

    .line 424
    :cond_0
    iget-object p1, p0, Lio/github/ybshayu/ns/ui/page/SettingsPage$6;->this$0:Lio/github/ybshayu/ns/ui/page/SettingsPage;

    invoke-static {p1}, Lio/github/ybshayu/ns/ui/page/SettingsPage;->access$400(Lio/github/ybshayu/ns/ui/page/SettingsPage;)Lio/github/ybshayu/ns/data/Prefs;

    move-result-object p1

    invoke-virtual {p1}, Lio/github/ybshayu/ns/data/Prefs;->getUserColors()[I

    move-result-object p1

    .line 425
    iget v0, p0, Lio/github/ybshayu/ns/ui/page/SettingsPage$6;->val$which:I

    invoke-static {}, Lio/github/ybshayu/ns/ui/page/SettingsPage;->access$500()[I

    move-result-object v1

    iget v2, p0, Lio/github/ybshayu/ns/ui/page/SettingsPage$6;->val$idx:I

    aget v1, v1, v2

    aput v1, p1, v0

    .line 426
    iget-object v0, p0, Lio/github/ybshayu/ns/ui/page/SettingsPage$6;->this$0:Lio/github/ybshayu/ns/ui/page/SettingsPage;

    invoke-static {v0}, Lio/github/ybshayu/ns/ui/page/SettingsPage;->access$400(Lio/github/ybshayu/ns/ui/page/SettingsPage;)Lio/github/ybshayu/ns/data/Prefs;

    move-result-object v0

    invoke-virtual {v0, p1}, Lio/github/ybshayu/ns/data/Prefs;->setUserColors([I)V

    .line 427
    invoke-static {p1}, Lio/github/ybshayu/ns/ui/Palette;->loadUserColors([I)V

    .line 428
    iget-object p1, p0, Lio/github/ybshayu/ns/ui/page/SettingsPage$6;->this$0:Lio/github/ybshayu/ns/ui/page/SettingsPage;

    invoke-virtual {p1}, Lio/github/ybshayu/ns/ui/page/SettingsPage;->refreshSwatches()V

    .line 429
    iget-object p1, p0, Lio/github/ybshayu/ns/ui/page/SettingsPage$6;->this$0:Lio/github/ybshayu/ns/ui/page/SettingsPage;

    invoke-static {p1}, Lio/github/ybshayu/ns/ui/page/SettingsPage;->access$200(Lio/github/ybshayu/ns/ui/page/SettingsPage;)Lio/github/ybshayu/ns/ui/page/SettingsPage$Listener;

    move-result-object p1

    if-eqz p1, :cond_1

    .line 430
    iget-object p1, p0, Lio/github/ybshayu/ns/ui/page/SettingsPage$6;->this$0:Lio/github/ybshayu/ns/ui/page/SettingsPage;

    invoke-static {p1}, Lio/github/ybshayu/ns/ui/page/SettingsPage;->access$200(Lio/github/ybshayu/ns/ui/page/SettingsPage;)Lio/github/ybshayu/ns/ui/page/SettingsPage$Listener;

    move-result-object p1

    invoke-interface {p1}, Lio/github/ybshayu/ns/ui/page/SettingsPage$Listener;->onColorsChanged()V

    .line 431
    iget-object p1, p0, Lio/github/ybshayu/ns/ui/page/SettingsPage$6;->this$0:Lio/github/ybshayu/ns/ui/page/SettingsPage;

    invoke-static {p1}, Lio/github/ybshayu/ns/ui/page/SettingsPage;->access$200(Lio/github/ybshayu/ns/ui/page/SettingsPage;)Lio/github/ybshayu/ns/ui/page/SettingsPage$Listener;

    move-result-object p1

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget v1, p0, Lio/github/ybshayu/ns/ui/page/SettingsPage$6;->val$which:I

    invoke-static {v1}, Lio/github/ybshayu/ns/ui/page/SettingsPage;->access$600(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " \u2192 "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Lio/github/ybshayu/ns/ui/page/SettingsPage;->access$700()[Ljava/lang/String;

    move-result-object v1

    iget v2, p0, Lio/github/ybshayu/ns/ui/page/SettingsPage$6;->val$idx:I

    aget-object v1, v1, v2

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-interface {p1, v0}, Lio/github/ybshayu/ns/ui/page/SettingsPage$Listener;->toast(Ljava/lang/String;)V

    .line 433
    :cond_1
    return-void
.end method
