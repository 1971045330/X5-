.class Lio/github/ybshayu/ns/ui/minim/MinimNavCard$2;
.super Ljava/lang/Object;
.source "MinimNavCard.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/github/ybshayu/ns/ui/minim/MinimNavCard;-><init>(Landroid/content/Context;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lio/github/ybshayu/ns/ui/minim/MinimNavCard;


# direct methods
.method constructor <init>(Lio/github/ybshayu/ns/ui/minim/MinimNavCard;)V
    .locals 0

    .line 289
    iput-object p1, p0, Lio/github/ybshayu/ns/ui/minim/MinimNavCard$2;->this$0:Lio/github/ybshayu/ns/ui/minim/MinimNavCard;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 0

    .line 291
    iget-object p1, p0, Lio/github/ybshayu/ns/ui/minim/MinimNavCard$2;->this$0:Lio/github/ybshayu/ns/ui/minim/MinimNavCard;

    invoke-static {p1}, Lio/github/ybshayu/ns/ui/minim/MinimNavCard;->access$000(Lio/github/ybshayu/ns/ui/minim/MinimNavCard;)Lio/github/ybshayu/ns/ui/minim/MinimNavCard$Listener;

    move-result-object p1

    if-eqz p1, :cond_0

    iget-object p1, p0, Lio/github/ybshayu/ns/ui/minim/MinimNavCard$2;->this$0:Lio/github/ybshayu/ns/ui/minim/MinimNavCard;

    invoke-static {p1}, Lio/github/ybshayu/ns/ui/minim/MinimNavCard;->access$000(Lio/github/ybshayu/ns/ui/minim/MinimNavCard;)Lio/github/ybshayu/ns/ui/minim/MinimNavCard$Listener;

    move-result-object p1

    invoke-interface {p1}, Lio/github/ybshayu/ns/ui/minim/MinimNavCard$Listener;->onBrandClick()V

    .line 292
    :cond_0
    return-void
.end method
