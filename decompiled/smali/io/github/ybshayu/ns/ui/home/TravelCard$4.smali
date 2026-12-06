.class Lio/github/ybshayu/ns/ui/home/TravelCard$4;
.super Ljava/lang/Object;
.source "TravelCard.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/github/ybshayu/ns/ui/home/TravelCard;-><init>(Landroid/content/Context;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lio/github/ybshayu/ns/ui/home/TravelCard;


# direct methods
.method constructor <init>(Lio/github/ybshayu/ns/ui/home/TravelCard;)V
    .locals 0

    .line 100
    iput-object p1, p0, Lio/github/ybshayu/ns/ui/home/TravelCard$4;->this$0:Lio/github/ybshayu/ns/ui/home/TravelCard;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 0

    .line 102
    iget-object p1, p0, Lio/github/ybshayu/ns/ui/home/TravelCard$4;->this$0:Lio/github/ybshayu/ns/ui/home/TravelCard;

    invoke-static {p1}, Lio/github/ybshayu/ns/ui/home/TravelCard;->access$000(Lio/github/ybshayu/ns/ui/home/TravelCard;)Lio/github/ybshayu/ns/ui/home/TravelCard$Listener;

    move-result-object p1

    if-eqz p1, :cond_0

    iget-object p1, p0, Lio/github/ybshayu/ns/ui/home/TravelCard$4;->this$0:Lio/github/ybshayu/ns/ui/home/TravelCard;

    invoke-static {p1}, Lio/github/ybshayu/ns/ui/home/TravelCard;->access$000(Lio/github/ybshayu/ns/ui/home/TravelCard;)Lio/github/ybshayu/ns/ui/home/TravelCard$Listener;

    move-result-object p1

    invoke-interface {p1}, Lio/github/ybshayu/ns/ui/home/TravelCard$Listener;->onCompany()V

    .line 103
    :cond_0
    return-void
.end method
