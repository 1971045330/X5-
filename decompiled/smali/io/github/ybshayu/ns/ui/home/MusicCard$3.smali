.class Lio/github/ybshayu/ns/ui/home/MusicCard$3;
.super Ljava/lang/Object;
.source "MusicCard.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/github/ybshayu/ns/ui/home/MusicCard;-><init>(Landroid/content/Context;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lio/github/ybshayu/ns/ui/home/MusicCard;


# direct methods
.method constructor <init>(Lio/github/ybshayu/ns/ui/home/MusicCard;)V
    .locals 0

    .line 161
    iput-object p1, p0, Lio/github/ybshayu/ns/ui/home/MusicCard$3;->this$0:Lio/github/ybshayu/ns/ui/home/MusicCard;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 0

    .line 163
    iget-object p1, p0, Lio/github/ybshayu/ns/ui/home/MusicCard$3;->this$0:Lio/github/ybshayu/ns/ui/home/MusicCard;

    invoke-static {p1}, Lio/github/ybshayu/ns/ui/home/MusicCard;->access$100(Lio/github/ybshayu/ns/ui/home/MusicCard;)Lio/github/ybshayu/ns/ui/home/MusicCard$Listener;

    move-result-object p1

    if-eqz p1, :cond_0

    iget-object p1, p0, Lio/github/ybshayu/ns/ui/home/MusicCard$3;->this$0:Lio/github/ybshayu/ns/ui/home/MusicCard;

    invoke-static {p1}, Lio/github/ybshayu/ns/ui/home/MusicCard;->access$100(Lio/github/ybshayu/ns/ui/home/MusicCard;)Lio/github/ybshayu/ns/ui/home/MusicCard$Listener;

    move-result-object p1

    invoke-interface {p1}, Lio/github/ybshayu/ns/ui/home/MusicCard$Listener;->onMusicToggle()V

    .line 164
    :cond_0
    return-void
.end method
