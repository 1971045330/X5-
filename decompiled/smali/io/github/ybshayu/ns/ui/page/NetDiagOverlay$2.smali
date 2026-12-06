.class Lio/github/ybshayu/ns/ui/page/NetDiagOverlay$2;
.super Ljava/lang/Object;
.source "NetDiagOverlay.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/github/ybshayu/ns/ui/page/NetDiagOverlay;-><init>(Landroid/content/Context;Lio/github/ybshayu/ns/ui/page/NetDiagOverlay$Listener;)V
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

    .line 110
    iput-object p1, p0, Lio/github/ybshayu/ns/ui/page/NetDiagOverlay$2;->this$0:Lio/github/ybshayu/ns/ui/page/NetDiagOverlay;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 3

    .line 112
    iget-object p1, p0, Lio/github/ybshayu/ns/ui/page/NetDiagOverlay$2;->this$0:Lio/github/ybshayu/ns/ui/page/NetDiagOverlay;

    invoke-static {p1}, Lio/github/ybshayu/ns/ui/page/NetDiagOverlay;->access$200(Lio/github/ybshayu/ns/ui/page/NetDiagOverlay;)Lio/github/ybshayu/ns/diag/FlightLog;

    move-result-object p1

    const-string v0, "NET"

    const-string v1, "==== \u8bca\u65ad\u7ed3\u679c\u843d\u76d8\uff08\u4e0b\u9762\u662f\u6700\u8fd1\u4e00\u6b21\u8bca\u65ad\u7684\u5168\u90e8\u884c\uff09===="

    invoke-virtual {p1, v0, v1}, Lio/github/ybshayu/ns/diag/FlightLog;->logForce(Ljava/lang/String;Ljava/lang/String;)V

    .line 113
    const/4 p1, 0x0

    :goto_0
    iget-object v1, p0, Lio/github/ybshayu/ns/ui/page/NetDiagOverlay$2;->this$0:Lio/github/ybshayu/ns/ui/page/NetDiagOverlay;

    invoke-static {v1}, Lio/github/ybshayu/ns/ui/page/NetDiagOverlay;->access$300(Lio/github/ybshayu/ns/ui/page/NetDiagOverlay;)Ljava/util/ArrayList;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-ge p1, v1, :cond_0

    .line 114
    iget-object v1, p0, Lio/github/ybshayu/ns/ui/page/NetDiagOverlay$2;->this$0:Lio/github/ybshayu/ns/ui/page/NetDiagOverlay;

    invoke-static {v1}, Lio/github/ybshayu/ns/ui/page/NetDiagOverlay;->access$200(Lio/github/ybshayu/ns/ui/page/NetDiagOverlay;)Lio/github/ybshayu/ns/diag/FlightLog;

    move-result-object v1

    iget-object v2, p0, Lio/github/ybshayu/ns/ui/page/NetDiagOverlay$2;->this$0:Lio/github/ybshayu/ns/ui/page/NetDiagOverlay;

    invoke-static {v2}, Lio/github/ybshayu/ns/ui/page/NetDiagOverlay;->access$300(Lio/github/ybshayu/ns/ui/page/NetDiagOverlay;)Ljava/util/ArrayList;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-virtual {v1, v0, v2}, Lio/github/ybshayu/ns/diag/FlightLog;->logForce(Ljava/lang/String;Ljava/lang/String;)V

    .line 113
    add-int/lit8 p1, p1, 0x1

    goto :goto_0

    .line 116
    :cond_0
    iget-object p1, p0, Lio/github/ybshayu/ns/ui/page/NetDiagOverlay$2;->this$0:Lio/github/ybshayu/ns/ui/page/NetDiagOverlay;

    invoke-static {p1}, Lio/github/ybshayu/ns/ui/page/NetDiagOverlay;->access$200(Lio/github/ybshayu/ns/ui/page/NetDiagOverlay;)Lio/github/ybshayu/ns/diag/FlightLog;

    move-result-object p1

    const-string v0, "\u7f51\u7edc\u8bca\u65ad\u7ed3\u679c\u5df2\u8981\u6c42\u5e26\u51fa\uff08U \u76d8 /sdcard/nisalog/\uff09"

    invoke-virtual {p1, v0}, Lio/github/ybshayu/ns/diag/FlightLog;->mark(Ljava/lang/String;)V

    .line 117
    iget-object p1, p0, Lio/github/ybshayu/ns/ui/page/NetDiagOverlay$2;->this$0:Lio/github/ybshayu/ns/ui/page/NetDiagOverlay;

    invoke-static {p1}, Lio/github/ybshayu/ns/ui/page/NetDiagOverlay;->access$400(Lio/github/ybshayu/ns/ui/page/NetDiagOverlay;)Lio/github/ybshayu/ns/ui/page/NetDiagOverlay$Listener;

    move-result-object p1

    if-eqz p1, :cond_1

    iget-object p1, p0, Lio/github/ybshayu/ns/ui/page/NetDiagOverlay$2;->this$0:Lio/github/ybshayu/ns/ui/page/NetDiagOverlay;

    invoke-static {p1}, Lio/github/ybshayu/ns/ui/page/NetDiagOverlay;->access$400(Lio/github/ybshayu/ns/ui/page/NetDiagOverlay;)Lio/github/ybshayu/ns/ui/page/NetDiagOverlay$Listener;

    move-result-object p1

    const-string v0, "\u5df2\u5199\u5165\u98de\u884c\u65e5\u5fd7\uff0cU \u76d8 /sdcard/nisalog/"

    invoke-interface {p1, v0}, Lio/github/ybshayu/ns/ui/page/NetDiagOverlay$Listener;->onToast(Ljava/lang/String;)V

    :cond_1
    return-void
.end method
