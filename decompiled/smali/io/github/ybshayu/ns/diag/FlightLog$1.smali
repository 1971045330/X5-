.class Lio/github/ybshayu/ns/diag/FlightLog$1;
.super Ljava/lang/Object;
.source "FlightLog.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/github/ybshayu/ns/diag/FlightLog;->cleanupOldLogs()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lio/github/ybshayu/ns/diag/FlightLog;


# direct methods
.method constructor <init>(Lio/github/ybshayu/ns/diag/FlightLog;)V
    .locals 0

    .line 76
    iput-object p1, p0, Lio/github/ybshayu/ns/diag/FlightLog$1;->this$0:Lio/github/ybshayu/ns/diag/FlightLog;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 79
    new-instance v0, Ljava/io/File;

    invoke-static {}, Landroid/os/Environment;->getExternalStorageDirectory()Ljava/io/File;

    move-result-object v1

    const-string v2, "nisalog"

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-static {v0}, Lio/github/ybshayu/ns/diag/FlightLog;->access$000(Ljava/io/File;)V

    .line 80
    return-void
.end method
