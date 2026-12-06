.class Lio/github/ybshayu/ns/data/DataHub$6;
.super Ljava/lang/Object;
.source "DataHub.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/github/ybshayu/ns/data/DataHub;->diagRadioNext(Lio/github/ybshayu/ns/data/DataHub$DiagCallback;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lio/github/ybshayu/ns/data/DataHub;

.field final synthetic val$band0:I

.field final synthetic val$cb:Lio/github/ybshayu/ns/data/DataHub$DiagCallback;

.field final synthetic val$freq0:D


# direct methods
.method constructor <init>(Lio/github/ybshayu/ns/data/DataHub;IDLio/github/ybshayu/ns/data/DataHub$DiagCallback;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 749
    iput-object p1, p0, Lio/github/ybshayu/ns/data/DataHub$6;->this$0:Lio/github/ybshayu/ns/data/DataHub;

    iput p2, p0, Lio/github/ybshayu/ns/data/DataHub$6;->val$band0:I

    iput-wide p3, p0, Lio/github/ybshayu/ns/data/DataHub$6;->val$freq0:D

    iput-object p5, p0, Lio/github/ybshayu/ns/data/DataHub$6;->val$cb:Lio/github/ybshayu/ns/data/DataHub$DiagCallback;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 8

    .line 752
    iget-object v0, p0, Lio/github/ybshayu/ns/data/DataHub$6;->this$0:Lio/github/ybshayu/ns/data/DataHub;

    iget-object v0, v0, Lio/github/ybshayu/ns/data/DataHub;->radioSlot:Lio/github/ybshayu/ns/data/DataHub$Music;

    iget v0, v0, Lio/github/ybshayu/ns/data/DataHub$Music;->band:I

    .line 753
    iget-object v1, p0, Lio/github/ybshayu/ns/data/DataHub$6;->this$0:Lio/github/ybshayu/ns/data/DataHub;

    iget-object v1, v1, Lio/github/ybshayu/ns/data/DataHub;->radioSlot:Lio/github/ybshayu/ns/data/DataHub$Music;

    iget-wide v1, v1, Lio/github/ybshayu/ns/data/DataHub$Music;->freq:D

    .line 754
    iget v3, p0, Lio/github/ybshayu/ns/data/DataHub$6;->val$band0:I

    if-ne v0, v3, :cond_1

    iget-wide v3, p0, Lio/github/ybshayu/ns/data/DataHub$6;->val$freq0:D

    sub-double v3, v1, v3

    invoke-static {v3, v4}, Ljava/lang/Math;->abs(D)D

    move-result-wide v3

    const-wide v5, 0x3f847ae147ae147bL    # 0.01

    cmpl-double v7, v3, v5

    if-lez v7, :cond_0

    goto :goto_0

    :cond_0
    const/4 v3, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 v3, 0x1

    .line 755
    :goto_1
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "\u5207\u540e="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v0, v1, v2}, Lio/github/ybshayu/ns/data/DataHub;->freqText(ID)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " "

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v0}, Lio/github/ybshayu/ns/binder/RadioClient;->bandName(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "  \u2192  "

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 756
    if-eqz v3, :cond_2

    const-string v0, "\u6210\u529f\uff0c\u9891\u7387\u786e\u5b9e\u53d8\u4e86"

    goto :goto_2

    :cond_2
    const-string v0, "\u5931\u8d25\uff0c2.5 \u79d2\u5185\u9891\u7387\u6ca1\u53d8"

    :goto_2
    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 757
    iget-object v1, p0, Lio/github/ybshayu/ns/data/DataHub$6;->this$0:Lio/github/ybshayu/ns/data/DataHub;

    invoke-virtual {v1}, Lio/github/ybshayu/ns/data/DataHub;->fl()Lio/github/ybshayu/ns/diag/FlightLog;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\u97f3\u6e90\u81ea\u68c0 \u7ed3\u679c: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v4, "DIAG"

    invoke-virtual {v1, v4, v2}, Lio/github/ybshayu/ns/diag/FlightLog;->log(Ljava/lang/String;Ljava/lang/String;)V

    .line 758
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "SRCDIAG"

    invoke-static {v2, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 759
    iget-object v1, p0, Lio/github/ybshayu/ns/data/DataHub$6;->val$cb:Lio/github/ybshayu/ns/data/DataHub$DiagCallback;

    if-eqz v1, :cond_3

    invoke-interface {v1, v0}, Lio/github/ybshayu/ns/data/DataHub$DiagCallback;->onResult(Ljava/lang/String;)V

    .line 760
    :cond_3
    return-void
.end method
