.class Lio/github/ybshayu/ns/ui/minim/MinimAppCard$3;
.super Ljava/lang/Object;
.source "MinimAppCard.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/github/ybshayu/ns/ui/minim/MinimAppCard;->rebuild()V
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

    .line 402
    iput-object p1, p0, Lio/github/ybshayu/ns/ui/minim/MinimAppCard$3;->this$0:Lio/github/ybshayu/ns/ui/minim/MinimAppCard;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .line 404
    iget-object v0, p0, Lio/github/ybshayu/ns/ui/minim/MinimAppCard$3;->this$0:Lio/github/ybshayu/ns/ui/minim/MinimAppCard;

    invoke-virtual {v0}, Lio/github/ybshayu/ns/ui/minim/MinimAppCard;->isAttachedToWindow()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lio/github/ybshayu/ns/ui/minim/MinimAppCard$3;->this$0:Lio/github/ybshayu/ns/ui/minim/MinimAppCard;

    invoke-static {v0}, Lio/github/ybshayu/ns/ui/minim/MinimAppCard;->access$100(Lio/github/ybshayu/ns/ui/minim/MinimAppCard;)V

    .line 405
    :cond_0
    return-void
.end method
