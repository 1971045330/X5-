.class Lio/github/ybshayu/ns/ui/minim/MinimAppCard$4;
.super Ljava/lang/Object;
.source "MinimAppCard.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/github/ybshayu/ns/ui/minim/MinimAppCard;->tile(Landroid/content/Context;Lio/github/ybshayu/ns/data/AppRepo$Entry;I)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lio/github/ybshayu/ns/ui/minim/MinimAppCard;

.field final synthetic val$e:Lio/github/ybshayu/ns/data/AppRepo$Entry;


# direct methods
.method constructor <init>(Lio/github/ybshayu/ns/ui/minim/MinimAppCard;Lio/github/ybshayu/ns/data/AppRepo$Entry;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 416
    iput-object p1, p0, Lio/github/ybshayu/ns/ui/minim/MinimAppCard$4;->this$0:Lio/github/ybshayu/ns/ui/minim/MinimAppCard;

    iput-object p2, p0, Lio/github/ybshayu/ns/ui/minim/MinimAppCard$4;->val$e:Lio/github/ybshayu/ns/data/AppRepo$Entry;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 418
    iget-object p1, p0, Lio/github/ybshayu/ns/ui/minim/MinimAppCard$4;->this$0:Lio/github/ybshayu/ns/ui/minim/MinimAppCard;

    invoke-static {p1}, Lio/github/ybshayu/ns/ui/minim/MinimAppCard;->access$000(Lio/github/ybshayu/ns/ui/minim/MinimAppCard;)Lio/github/ybshayu/ns/ui/minim/MinimAppCard$Listener;

    move-result-object p1

    if-eqz p1, :cond_0

    iget-object p1, p0, Lio/github/ybshayu/ns/ui/minim/MinimAppCard$4;->this$0:Lio/github/ybshayu/ns/ui/minim/MinimAppCard;

    invoke-static {p1}, Lio/github/ybshayu/ns/ui/minim/MinimAppCard;->access$000(Lio/github/ybshayu/ns/ui/minim/MinimAppCard;)Lio/github/ybshayu/ns/ui/minim/MinimAppCard$Listener;

    move-result-object p1

    iget-object v0, p0, Lio/github/ybshayu/ns/ui/minim/MinimAppCard$4;->val$e:Lio/github/ybshayu/ns/data/AppRepo$Entry;

    invoke-interface {p1, v0}, Lio/github/ybshayu/ns/ui/minim/MinimAppCard$Listener;->onApp(Lio/github/ybshayu/ns/data/AppRepo$Entry;)V

    .line 419
    :cond_0
    return-void
.end method
