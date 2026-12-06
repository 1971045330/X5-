.class Lio/github/ybshayu/ns/data/DiagnoseProvider$3;
.super Ljava/lang/Object;
.source "DiagnoseProvider.java"

# interfaces
.implements Lio/github/ybshayu/ns/binder/DiagnoseClient$Listener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/github/ybshayu/ns/data/DiagnoseProvider;->connect()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lio/github/ybshayu/ns/data/DiagnoseProvider;


# direct methods
.method constructor <init>(Lio/github/ybshayu/ns/data/DiagnoseProvider;)V
    .locals 0

    .line 53
    iput-object p1, p0, Lio/github/ybshayu/ns/data/DiagnoseProvider$3;->this$0:Lio/github/ybshayu/ns/data/DiagnoseProvider;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onDiagKey(IZ)V
    .locals 3

    .line 63
    iget-object v0, p0, Lio/github/ybshayu/ns/data/DiagnoseProvider$3;->this$0:Lio/github/ybshayu/ns/data/DiagnoseProvider;

    invoke-static {v0}, Lio/github/ybshayu/ns/data/DiagnoseProvider;->access$400(Lio/github/ybshayu/ns/data/DiagnoseProvider;)Lio/github/ybshayu/ns/data/DataHub;

    move-result-object v0

    invoke-virtual {v0}, Lio/github/ybshayu/ns/data/DataHub;->fl()Lio/github/ybshayu/ns/diag/FlightLog;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "[DIAG] code="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " "

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 64
    if-eqz p2, :cond_0

    const-string p1, "down"

    goto :goto_0

    :cond_0
    const-string p1, "up"

    :goto_0
    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " (\u65b9\u63a7\u5df2\u505c\u7528)"

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 63
    const-string p2, "KEYRAW"

    invoke-virtual {v0, p2, p1}, Lio/github/ybshayu/ns/diag/FlightLog;->log(Ljava/lang/String;Ljava/lang/String;)V

    .line 65
    return-void
.end method

.method public onSignals(Lio/github/ybshayu/ns/binder/DiagnoseClient$Signals;)V
    .locals 2

    .line 56
    iget-object v0, p0, Lio/github/ybshayu/ns/data/DiagnoseProvider$3;->this$0:Lio/github/ybshayu/ns/data/DiagnoseProvider;

    const-string v1, "push"

    invoke-static {v0, p1, v1}, Lio/github/ybshayu/ns/data/DiagnoseProvider;->access$300(Lio/github/ybshayu/ns/data/DiagnoseProvider;Lio/github/ybshayu/ns/binder/DiagnoseClient$Signals;Ljava/lang/String;)V

    .line 57
    return-void
.end method
