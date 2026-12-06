.class Lio/github/ybshayu/ns/ui/page/NetDiagOverlay$4;
.super Ljava/lang/Object;
.source "NetDiagOverlay.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/github/ybshayu/ns/ui/page/NetDiagOverlay;->start()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lio/github/ybshayu/ns/ui/page/NetDiagOverlay;


# direct methods
.method constructor <init>(Lio/github/ybshayu/ns/ui/page/NetDiagOverlay;)V
    .locals 0

    .line 150
    iput-object p1, p0, Lio/github/ybshayu/ns/ui/page/NetDiagOverlay$4;->this$0:Lio/github/ybshayu/ns/ui/page/NetDiagOverlay;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 153
    :try_start_0
    iget-object v0, p0, Lio/github/ybshayu/ns/ui/page/NetDiagOverlay$4;->this$0:Lio/github/ybshayu/ns/ui/page/NetDiagOverlay;

    invoke-static {v0}, Lio/github/ybshayu/ns/ui/page/NetDiagOverlay;->access$600(Lio/github/ybshayu/ns/ui/page/NetDiagOverlay;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 156
    goto :goto_0

    .line 154
    :catchall_0
    move-exception v0

    .line 155
    iget-object v1, p0, Lio/github/ybshayu/ns/ui/page/NetDiagOverlay$4;->this$0:Lio/github/ybshayu/ns/ui/page/NetDiagOverlay;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\u8bca\u65ad\u4e2d\u65ad\uff1a"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v2, 0x1

    invoke-static {v1, v0, v2}, Lio/github/ybshayu/ns/ui/page/NetDiagOverlay;->access$700(Lio/github/ybshayu/ns/ui/page/NetDiagOverlay;Ljava/lang/String;I)V

    .line 157
    :goto_0
    return-void
.end method
