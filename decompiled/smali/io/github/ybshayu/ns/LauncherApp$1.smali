.class Lio/github/ybshayu/ns/LauncherApp$1;
.super Ljava/lang/Object;
.source "LauncherApp.java"

# interfaces
.implements Ljava/lang/Thread$UncaughtExceptionHandler;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/github/ybshayu/ns/LauncherApp;->installCrashHandler(Lio/github/ybshayu/ns/diag/FlightLog;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$fl:Lio/github/ybshayu/ns/diag/FlightLog;

.field final synthetic val$prev:Ljava/lang/Thread$UncaughtExceptionHandler;


# direct methods
.method constructor <init>(Lio/github/ybshayu/ns/diag/FlightLog;Ljava/lang/Thread$UncaughtExceptionHandler;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 55
    iput-object p1, p0, Lio/github/ybshayu/ns/LauncherApp$1;->val$fl:Lio/github/ybshayu/ns/diag/FlightLog;

    iput-object p2, p0, Lio/github/ybshayu/ns/LauncherApp$1;->val$prev:Ljava/lang/Thread$UncaughtExceptionHandler;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public uncaughtException(Ljava/lang/Thread;Ljava/lang/Throwable;)V
    .locals 1

    .line 58
    :try_start_0
    iget-object v0, p0, Lio/github/ybshayu/ns/LauncherApp$1;->val$fl:Lio/github/ybshayu/ns/diag/FlightLog;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lio/github/ybshayu/ns/LauncherApp$1;->val$fl:Lio/github/ybshayu/ns/diag/FlightLog;

    invoke-virtual {v0, p1, p2}, Lio/github/ybshayu/ns/diag/FlightLog;->crash(Ljava/lang/Thread;Ljava/lang/Throwable;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 60
    :cond_0
    goto :goto_0

    .line 59
    :catchall_0
    move-exception v0

    .line 61
    :goto_0
    iget-object v0, p0, Lio/github/ybshayu/ns/LauncherApp$1;->val$prev:Ljava/lang/Thread$UncaughtExceptionHandler;

    if-eqz v0, :cond_1

    invoke-interface {v0, p1, p2}, Ljava/lang/Thread$UncaughtExceptionHandler;->uncaughtException(Ljava/lang/Thread;Ljava/lang/Throwable;)V

    .line 62
    :cond_1
    return-void
.end method
