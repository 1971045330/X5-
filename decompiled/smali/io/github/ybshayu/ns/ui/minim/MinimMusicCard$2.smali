.class Lio/github/ybshayu/ns/ui/minim/MinimMusicCard$2;
.super Ljava/lang/Object;
.source "MinimMusicCard.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/github/ybshayu/ns/ui/minim/MinimMusicCard;->ctlBtn(Landroid/content/Context;Ljava/lang/String;I)Landroid/widget/FrameLayout;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lio/github/ybshayu/ns/ui/minim/MinimMusicCard;

.field final synthetic val$which:I


# direct methods
.method constructor <init>(Lio/github/ybshayu/ns/ui/minim/MinimMusicCard;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 174
    iput-object p1, p0, Lio/github/ybshayu/ns/ui/minim/MinimMusicCard$2;->this$0:Lio/github/ybshayu/ns/ui/minim/MinimMusicCard;

    iput p2, p0, Lio/github/ybshayu/ns/ui/minim/MinimMusicCard$2;->val$which:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 0

    .line 176
    iget-object p1, p0, Lio/github/ybshayu/ns/ui/minim/MinimMusicCard$2;->this$0:Lio/github/ybshayu/ns/ui/minim/MinimMusicCard;

    invoke-static {p1}, Lio/github/ybshayu/ns/ui/minim/MinimMusicCard;->access$000(Lio/github/ybshayu/ns/ui/minim/MinimMusicCard;)Lio/github/ybshayu/ns/ui/minim/MinimMusicCard$Listener;

    move-result-object p1

    if-nez p1, :cond_0

    return-void

    .line 177
    :cond_0
    iget p1, p0, Lio/github/ybshayu/ns/ui/minim/MinimMusicCard$2;->val$which:I

    if-nez p1, :cond_1

    iget-object p1, p0, Lio/github/ybshayu/ns/ui/minim/MinimMusicCard$2;->this$0:Lio/github/ybshayu/ns/ui/minim/MinimMusicCard;

    invoke-static {p1}, Lio/github/ybshayu/ns/ui/minim/MinimMusicCard;->access$000(Lio/github/ybshayu/ns/ui/minim/MinimMusicCard;)Lio/github/ybshayu/ns/ui/minim/MinimMusicCard$Listener;

    move-result-object p1

    invoke-interface {p1}, Lio/github/ybshayu/ns/ui/minim/MinimMusicCard$Listener;->onPrev()V

    goto :goto_0

    .line 178
    :cond_1
    iget-object p1, p0, Lio/github/ybshayu/ns/ui/minim/MinimMusicCard$2;->this$0:Lio/github/ybshayu/ns/ui/minim/MinimMusicCard;

    invoke-static {p1}, Lio/github/ybshayu/ns/ui/minim/MinimMusicCard;->access$000(Lio/github/ybshayu/ns/ui/minim/MinimMusicCard;)Lio/github/ybshayu/ns/ui/minim/MinimMusicCard$Listener;

    move-result-object p1

    invoke-interface {p1}, Lio/github/ybshayu/ns/ui/minim/MinimMusicCard$Listener;->onNext()V

    .line 179
    :goto_0
    return-void
.end method
