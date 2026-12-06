.class Lio/github/ybshayu/ns/ui/minim/MinimNavCard$3;
.super Ljava/lang/Object;
.source "MinimNavCard.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/github/ybshayu/ns/ui/minim/MinimNavCard;->quickBtn(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;I)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lio/github/ybshayu/ns/ui/minim/MinimNavCard;

.field final synthetic val$which:I


# direct methods
.method constructor <init>(Lio/github/ybshayu/ns/ui/minim/MinimNavCard;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 311
    iput-object p1, p0, Lio/github/ybshayu/ns/ui/minim/MinimNavCard$3;->this$0:Lio/github/ybshayu/ns/ui/minim/MinimNavCard;

    iput p2, p0, Lio/github/ybshayu/ns/ui/minim/MinimNavCard$3;->val$which:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 313
    iget-object p1, p0, Lio/github/ybshayu/ns/ui/minim/MinimNavCard$3;->this$0:Lio/github/ybshayu/ns/ui/minim/MinimNavCard;

    invoke-static {p1}, Lio/github/ybshayu/ns/ui/minim/MinimNavCard;->access$000(Lio/github/ybshayu/ns/ui/minim/MinimNavCard;)Lio/github/ybshayu/ns/ui/minim/MinimNavCard$Listener;

    move-result-object p1

    if-nez p1, :cond_0

    return-void

    .line 314
    :cond_0
    iget p1, p0, Lio/github/ybshayu/ns/ui/minim/MinimNavCard$3;->val$which:I

    if-nez p1, :cond_1

    iget-object p1, p0, Lio/github/ybshayu/ns/ui/minim/MinimNavCard$3;->this$0:Lio/github/ybshayu/ns/ui/minim/MinimNavCard;

    invoke-static {p1}, Lio/github/ybshayu/ns/ui/minim/MinimNavCard;->access$000(Lio/github/ybshayu/ns/ui/minim/MinimNavCard;)Lio/github/ybshayu/ns/ui/minim/MinimNavCard$Listener;

    move-result-object p1

    invoke-interface {p1}, Lio/github/ybshayu/ns/ui/minim/MinimNavCard$Listener;->onOpenNav()V

    goto :goto_0

    .line 315
    :cond_1
    const/4 v0, 0x1

    if-ne p1, v0, :cond_2

    iget-object p1, p0, Lio/github/ybshayu/ns/ui/minim/MinimNavCard$3;->this$0:Lio/github/ybshayu/ns/ui/minim/MinimNavCard;

    invoke-static {p1}, Lio/github/ybshayu/ns/ui/minim/MinimNavCard;->access$000(Lio/github/ybshayu/ns/ui/minim/MinimNavCard;)Lio/github/ybshayu/ns/ui/minim/MinimNavCard$Listener;

    move-result-object p1

    invoke-interface {p1}, Lio/github/ybshayu/ns/ui/minim/MinimNavCard$Listener;->onGoHome()V

    goto :goto_0

    .line 316
    :cond_2
    iget-object p1, p0, Lio/github/ybshayu/ns/ui/minim/MinimNavCard$3;->this$0:Lio/github/ybshayu/ns/ui/minim/MinimNavCard;

    invoke-static {p1}, Lio/github/ybshayu/ns/ui/minim/MinimNavCard;->access$000(Lio/github/ybshayu/ns/ui/minim/MinimNavCard;)Lio/github/ybshayu/ns/ui/minim/MinimNavCard$Listener;

    move-result-object p1

    invoke-interface {p1}, Lio/github/ybshayu/ns/ui/minim/MinimNavCard$Listener;->onGoCompany()V

    .line 317
    :goto_0
    return-void
.end method
