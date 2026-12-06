.class Lio/github/ybshayu/ns/ui/home/NavCard$1;
.super Ljava/lang/Object;
.source "NavCard.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/github/ybshayu/ns/ui/home/NavCard;-><init>(Landroid/content/Context;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lio/github/ybshayu/ns/ui/home/NavCard;


# direct methods
.method constructor <init>(Lio/github/ybshayu/ns/ui/home/NavCard;)V
    .locals 0

    .line 186
    iput-object p1, p0, Lio/github/ybshayu/ns/ui/home/NavCard$1;->this$0:Lio/github/ybshayu/ns/ui/home/NavCard;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 0

    .line 189
    iget-object p1, p0, Lio/github/ybshayu/ns/ui/home/NavCard$1;->this$0:Lio/github/ybshayu/ns/ui/home/NavCard;

    invoke-static {p1}, Lio/github/ybshayu/ns/ui/home/NavCard;->access$000(Lio/github/ybshayu/ns/ui/home/NavCard;)Lio/github/ybshayu/ns/ui/home/NavCard$Listener;

    move-result-object p1

    if-eqz p1, :cond_0

    iget-object p1, p0, Lio/github/ybshayu/ns/ui/home/NavCard$1;->this$0:Lio/github/ybshayu/ns/ui/home/NavCard;

    invoke-static {p1}, Lio/github/ybshayu/ns/ui/home/NavCard;->access$000(Lio/github/ybshayu/ns/ui/home/NavCard;)Lio/github/ybshayu/ns/ui/home/NavCard$Listener;

    move-result-object p1

    invoke-interface {p1}, Lio/github/ybshayu/ns/ui/home/NavCard$Listener;->onOpen()V

    .line 190
    :cond_0
    return-void
.end method
