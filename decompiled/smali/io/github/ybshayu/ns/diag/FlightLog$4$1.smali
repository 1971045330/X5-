.class Lio/github/ybshayu/ns/diag/FlightLog$4$1;
.super Ljava/lang/Object;
.source "FlightLog.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/github/ybshayu/ns/diag/FlightLog$4;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lio/github/ybshayu/ns/diag/FlightLog$4;


# direct methods
.method constructor <init>(Lio/github/ybshayu/ns/diag/FlightLog$4;)V
    .locals 0

    .line 199
    iput-object p1, p0, Lio/github/ybshayu/ns/diag/FlightLog$4$1;->this$1:Lio/github/ybshayu/ns/diag/FlightLog$4;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 202
    iget-object v0, p0, Lio/github/ybshayu/ns/diag/FlightLog$4$1;->this$1:Lio/github/ybshayu/ns/diag/FlightLog$4;

    iget-object v0, v0, Lio/github/ybshayu/ns/diag/FlightLog$4;->this$0:Lio/github/ybshayu/ns/diag/FlightLog;

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v1

    invoke-static {v0, v1, v2}, Lio/github/ybshayu/ns/diag/FlightLog;->access$402(Lio/github/ybshayu/ns/diag/FlightLog;J)J

    .line 203
    return-void
.end method
