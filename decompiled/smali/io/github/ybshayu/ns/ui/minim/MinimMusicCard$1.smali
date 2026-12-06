.class Lio/github/ybshayu/ns/ui/minim/MinimMusicCard$1;
.super Ljava/lang/Object;
.source "MinimMusicCard.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/github/ybshayu/ns/ui/minim/MinimMusicCard;-><init>(Landroid/content/Context;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lio/github/ybshayu/ns/ui/minim/MinimMusicCard;


# direct methods
.method constructor <init>(Lio/github/ybshayu/ns/ui/minim/MinimMusicCard;)V
    .locals 0

    .line 155
    iput-object p1, p0, Lio/github/ybshayu/ns/ui/minim/MinimMusicCard$1;->this$0:Lio/github/ybshayu/ns/ui/minim/MinimMusicCard;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 0

    .line 157
    iget-object p1, p0, Lio/github/ybshayu/ns/ui/minim/MinimMusicCard$1;->this$0:Lio/github/ybshayu/ns/ui/minim/MinimMusicCard;

    invoke-static {p1}, Lio/github/ybshayu/ns/ui/minim/MinimMusicCard;->access$000(Lio/github/ybshayu/ns/ui/minim/MinimMusicCard;)Lio/github/ybshayu/ns/ui/minim/MinimMusicCard$Listener;

    move-result-object p1

    if-eqz p1, :cond_0

    iget-object p1, p0, Lio/github/ybshayu/ns/ui/minim/MinimMusicCard$1;->this$0:Lio/github/ybshayu/ns/ui/minim/MinimMusicCard;

    invoke-static {p1}, Lio/github/ybshayu/ns/ui/minim/MinimMusicCard;->access$000(Lio/github/ybshayu/ns/ui/minim/MinimMusicCard;)Lio/github/ybshayu/ns/ui/minim/MinimMusicCard$Listener;

    move-result-object p1

    invoke-interface {p1}, Lio/github/ybshayu/ns/ui/minim/MinimMusicCard$Listener;->onToggle()V

    .line 158
    :cond_0
    return-void
.end method
