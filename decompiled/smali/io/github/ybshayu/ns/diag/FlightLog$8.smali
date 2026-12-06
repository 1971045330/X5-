.class Lio/github/ybshayu/ns/diag/FlightLog$8;
.super Ljava/lang/Object;
.source "FlightLog.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/github/ybshayu/ns/diag/FlightLog;->doBackupToUsb(Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lio/github/ybshayu/ns/diag/FlightLog;

.field final synthetic val$src:Ljava/io/File;

.field final synthetic val$usb:Ljava/io/File;


# direct methods
.method constructor <init>(Lio/github/ybshayu/ns/diag/FlightLog;Ljava/io/File;Ljava/io/File;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 480
    iput-object p1, p0, Lio/github/ybshayu/ns/diag/FlightLog$8;->this$0:Lio/github/ybshayu/ns/diag/FlightLog;

    iput-object p2, p0, Lio/github/ybshayu/ns/diag/FlightLog$8;->val$usb:Ljava/io/File;

    iput-object p3, p0, Lio/github/ybshayu/ns/diag/FlightLog$8;->val$src:Ljava/io/File;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 8

    .line 484
    :try_start_0
    new-instance v0, Ljava/io/File;

    iget-object v1, p0, Lio/github/ybshayu/ns/diag/FlightLog$8;->val$usb:Ljava/io/File;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v3, p0, Lio/github/ybshayu/ns/diag/FlightLog$8;->val$src:Ljava/io/File;

    invoke-virtual {v3}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, ".tmp"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 485
    iget-object v1, p0, Lio/github/ybshayu/ns/diag/FlightLog$8;->val$src:Ljava/io/File;

    invoke-static {v1, v0}, Lio/github/ybshayu/ns/diag/FlightLog;->access$800(Ljava/io/File;Ljava/io/File;)V

    .line 486
    new-instance v1, Ljava/io/File;

    iget-object v2, p0, Lio/github/ybshayu/ns/diag/FlightLog$8;->val$usb:Ljava/io/File;

    iget-object v3, p0, Lio/github/ybshayu/ns/diag/FlightLog$8;->val$src:Ljava/io/File;

    invoke-virtual {v3}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v1, v2, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 487
    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-virtual {v1}, Ljava/io/File;->delete()Z

    .line 488
    :cond_0
    invoke-virtual {v0, v1}, Ljava/io/File;->renameTo(Ljava/io/File;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 495
    goto :goto_0

    .line 489
    :catchall_0
    move-exception v0

    .line 490
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v1

    .line 491
    iget-object v3, p0, Lio/github/ybshayu/ns/diag/FlightLog$8;->this$0:Lio/github/ybshayu/ns/diag/FlightLog;

    invoke-static {v3}, Lio/github/ybshayu/ns/diag/FlightLog;->access$900(Lio/github/ybshayu/ns/diag/FlightLog;)J

    move-result-wide v3

    sub-long v3, v1, v3

    const-wide/32 v5, 0xea60

    cmp-long v7, v3, v5

    if-lez v7, :cond_1

    .line 492
    iget-object v3, p0, Lio/github/ybshayu/ns/diag/FlightLog$8;->this$0:Lio/github/ybshayu/ns/diag/FlightLog;

    invoke-static {v3, v1, v2}, Lio/github/ybshayu/ns/diag/FlightLog;->access$902(Lio/github/ybshayu/ns/diag/FlightLog;J)J

    .line 493
    iget-object v1, p0, Lio/github/ybshayu/ns/diag/FlightLog$8;->this$0:Lio/github/ybshayu/ns/diag/FlightLog;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\u955c\u50cf\u5931\u8d25: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v2, "USB"

    invoke-virtual {v1, v2, v0}, Lio/github/ybshayu/ns/diag/FlightLog;->log(Ljava/lang/String;Ljava/lang/String;)V

    .line 496
    :cond_1
    :goto_0
    return-void
.end method
