.class Lio/github/ybshayu/ns/ui/home/NavZone$1;
.super Ljava/lang/Object;
.source "NavZone.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/github/ybshayu/ns/ui/home/NavZone;-><init>(Landroid/content/Context;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lio/github/ybshayu/ns/ui/home/NavZone;


# direct methods
.method constructor <init>(Lio/github/ybshayu/ns/ui/home/NavZone;)V
    .locals 0

    .line 125
    iput-object p1, p0, Lio/github/ybshayu/ns/ui/home/NavZone$1;->this$0:Lio/github/ybshayu/ns/ui/home/NavZone;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 0

    .line 127
    iget-object p1, p0, Lio/github/ybshayu/ns/ui/home/NavZone$1;->this$0:Lio/github/ybshayu/ns/ui/home/NavZone;

    invoke-static {p1}, Lio/github/ybshayu/ns/ui/home/NavZone;->access$000(Lio/github/ybshayu/ns/ui/home/NavZone;)Lio/github/ybshayu/ns/ui/home/NavZone$Listener;

    move-result-object p1

    if-eqz p1, :cond_0

    iget-object p1, p0, Lio/github/ybshayu/ns/ui/home/NavZone$1;->this$0:Lio/github/ybshayu/ns/ui/home/NavZone;

    invoke-static {p1}, Lio/github/ybshayu/ns/ui/home/NavZone;->access$000(Lio/github/ybshayu/ns/ui/home/NavZone;)Lio/github/ybshayu/ns/ui/home/NavZone$Listener;

    move-result-object p1

    invoke-interface {p1}, Lio/github/ybshayu/ns/ui/home/NavZone$Listener;->onOpenNav()V

    .line 128
    :cond_0
    return-void
.end method
