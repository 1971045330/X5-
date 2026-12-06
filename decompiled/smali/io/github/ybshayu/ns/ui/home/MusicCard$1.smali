.class Lio/github/ybshayu/ns/ui/home/MusicCard$1;
.super Ljava/lang/Object;
.source "MusicCard.java"

# interfaces
.implements Landroid/view/View$OnLayoutChangeListener;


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

    .line 146
    iput-object p1, p0, Lio/github/ybshayu/ns/ui/home/MusicCard$1;->this$0:Lio/github/ybshayu/ns/ui/home/MusicCard;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onLayoutChange(Landroid/view/View;IIIIIIII)V
    .locals 0

    .line 149
    sub-int/2addr p4, p2

    sub-int/2addr p8, p6

    if-eq p4, p8, :cond_0

    iget-object p1, p0, Lio/github/ybshayu/ns/ui/home/MusicCard$1;->this$0:Lio/github/ybshayu/ns/ui/home/MusicCard;

    invoke-static {p1}, Lio/github/ybshayu/ns/ui/home/MusicCard;->access$000(Lio/github/ybshayu/ns/ui/home/MusicCard;)V

    .line 150
    :cond_0
    return-void
.end method
