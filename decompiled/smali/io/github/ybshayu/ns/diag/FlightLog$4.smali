.class Lio/github/ybshayu/ns/diag/FlightLog$4;
.super Ljava/lang/Object;
.source "FlightLog.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/github/ybshayu/ns/diag/FlightLog;->startAutoFlush()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lio/github/ybshayu/ns/diag/FlightLog;

.field final synthetic val$main:Landroid/os/Handler;

.field final synthetic val$mainThread:Ljava/lang/Thread;


# direct methods
.method constructor <init>(Lio/github/ybshayu/ns/diag/FlightLog;Ljava/lang/Thread;Landroid/os/Handler;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 184
    iput-object p1, p0, Lio/github/ybshayu/ns/diag/FlightLog$4;->this$0:Lio/github/ybshayu/ns/diag/FlightLog;

    iput-object p2, p0, Lio/github/ybshayu/ns/diag/FlightLog$4;->val$mainThread:Ljava/lang/Thread;

    iput-object p3, p0, Lio/github/ybshayu/ns/diag/FlightLog$4;->val$main:Landroid/os/Handler;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 9

    .line 187
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    .line 188
    iget-object v2, p0, Lio/github/ybshayu/ns/diag/FlightLog$4;->this$0:Lio/github/ybshayu/ns/diag/FlightLog;

    invoke-static {v2}, Lio/github/ybshayu/ns/diag/FlightLog;->access$400(Lio/github/ybshayu/ns/diag/FlightLog;)J

    move-result-wide v2

    sub-long v2, v0, v2

    .line 189
    const-wide/16 v4, 0x1f40

    cmp-long v6, v2, v4

    if-lez v6, :cond_1

    iget-object v4, p0, Lio/github/ybshayu/ns/diag/FlightLog$4;->this$0:Lio/github/ybshayu/ns/diag/FlightLog;

    invoke-static {v4}, Lio/github/ybshayu/ns/diag/FlightLog;->access$500(Lio/github/ybshayu/ns/diag/FlightLog;)J

    move-result-wide v4

    sub-long v4, v0, v4

    const-wide/32 v6, 0xea60

    cmp-long v8, v4, v6

    if-lez v8, :cond_1

    .line 190
    iget-object v4, p0, Lio/github/ybshayu/ns/diag/FlightLog$4;->this$0:Lio/github/ybshayu/ns/diag/FlightLog;

    invoke-static {v4, v0, v1}, Lio/github/ybshayu/ns/diag/FlightLog;->access$502(Lio/github/ybshayu/ns/diag/FlightLog;J)J

    .line 191
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "\u4e3b\u7ebf\u7a0b "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-wide/16 v4, 0x3e8

    div-long/2addr v2, v4

    .line 192
    invoke-virtual {v0, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, "s \u672a\u54cd\u5e94\uff08\u7591\u4f3c\u5361\u987f/ANR\uff09\u6808:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 193
    iget-object v1, p0, Lio/github/ybshayu/ns/diag/FlightLog$4;->val$mainThread:Ljava/lang/Thread;

    invoke-virtual {v1}, Ljava/lang/Thread;->getStackTrace()[Ljava/lang/StackTraceElement;

    move-result-object v1

    .line 194
    const/4 v2, 0x0

    :goto_0
    array-length v3, v1

    if-ge v2, v3, :cond_0

    const/16 v3, 0x14

    if-ge v2, v3, :cond_0

    .line 195
    const-string v3, " | "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget-object v3, v1, v2

    invoke-virtual {v3}, Ljava/lang/StackTraceElement;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 194
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 197
    :cond_0
    iget-object v1, p0, Lio/github/ybshayu/ns/diag/FlightLog$4;->this$0:Lio/github/ybshayu/ns/diag/FlightLog;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v2, "WATCHDOG"

    invoke-virtual {v1, v2, v0}, Lio/github/ybshayu/ns/diag/FlightLog;->log(Ljava/lang/String;Ljava/lang/String;)V

    .line 199
    :cond_1
    iget-object v0, p0, Lio/github/ybshayu/ns/diag/FlightLog$4;->val$main:Landroid/os/Handler;

    new-instance v1, Lio/github/ybshayu/ns/diag/FlightLog$4$1;

    invoke-direct {v1, p0}, Lio/github/ybshayu/ns/diag/FlightLog$4$1;-><init>(Lio/github/ybshayu/ns/diag/FlightLog$4;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 205
    return-void
.end method
