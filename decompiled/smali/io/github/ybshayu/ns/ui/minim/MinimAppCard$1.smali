.class Lio/github/ybshayu/ns/ui/minim/MinimAppCard$1;
.super Ljava/lang/Object;
.source "MinimAppCard.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/github/ybshayu/ns/ui/minim/MinimAppCard;-><init>(Landroid/content/Context;Lio/github/ybshayu/ns/data/AppRepo;Lio/github/ybshayu/ns/data/Prefs;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lio/github/ybshayu/ns/ui/minim/MinimAppCard;


# direct methods
.method constructor <init>(Lio/github/ybshayu/ns/ui/minim/MinimAppCard;)V
    .locals 0

    .line 156
    iput-object p1, p0, Lio/github/ybshayu/ns/ui/minim/MinimAppCard$1;->this$0:Lio/github/ybshayu/ns/ui/minim/MinimAppCard;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 0

    .line 158
    iget-object p1, p0, Lio/github/ybshayu/ns/ui/minim/MinimAppCard$1;->this$0:Lio/github/ybshayu/ns/ui/minim/MinimAppCard;

    invoke-static {p1}, Lio/github/ybshayu/ns/ui/minim/MinimAppCard;->access$000(Lio/github/ybshayu/ns/ui/minim/MinimAppCard;)Lio/github/ybshayu/ns/ui/minim/MinimAppCard$Listener;

    move-result-object p1

    if-eqz p1, :cond_0

    iget-object p1, p0, Lio/github/ybshayu/ns/ui/minim/MinimAppCard$1;->this$0:Lio/github/ybshayu/ns/ui/minim/MinimAppCard;

    invoke-static {p1}, Lio/github/ybshayu/ns/ui/minim/MinimAppCard;->access$000(Lio/github/ybshayu/ns/ui/minim/MinimAppCard;)Lio/github/ybshayu/ns/ui/minim/MinimAppCard$Listener;

    move-result-object p1

    invoke-interface {p1}, Lio/github/ybshayu/ns/ui/minim/MinimAppCard$Listener;->onWeatherRefresh()V

    .line 159
    :cond_0
    return-void
.end method
