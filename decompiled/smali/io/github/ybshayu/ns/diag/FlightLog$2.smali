.class Lio/github/ybshayu/ns/diag/FlightLog$2;
.super Ljava/lang/Object;
.source "FlightLog.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/github/ybshayu/ns/diag/FlightLog;->cleanNow()V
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

    .line 118
    iput-object p1, p0, Lio/github/ybshayu/ns/diag/FlightLog$2;->this$0:Lio/github/ybshayu/ns/diag/FlightLog;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 121
    new-instance v0, Ljava/io/File;

    invoke-static {}, Landroid/os/Environment;->getExternalStorageDirectory()Ljava/io/File;

    move-result-object v1

    const-string v2, "nisalog"

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-static {v0}, Lio/github/ybshayu/ns/diag/FlightLog;->access$100(Ljava/io/File;)V

    .line 122
    new-instance v0, Ljava/io/File;

    iget-object v1, p0, Lio/github/ybshayu/ns/diag/FlightLog$2;->this$0:Lio/github/ybshayu/ns/diag/FlightLog;

    invoke-static {v1}, Lio/github/ybshayu/ns/diag/FlightLog;->access$200(Lio/github/ybshayu/ns/diag/FlightLog;)Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v1

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-static {v0}, Lio/github/ybshayu/ns/diag/FlightLog;->access$100(Ljava/io/File;)V

    .line 123
    return-void
.end method
