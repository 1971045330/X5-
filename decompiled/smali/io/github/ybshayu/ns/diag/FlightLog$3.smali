.class Lio/github/ybshayu/ns/diag/FlightLog$3;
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


# direct methods
.method constructor <init>(Lio/github/ybshayu/ns/diag/FlightLog;)V
    .locals 0

    .line 168
    iput-object p1, p0, Lio/github/ybshayu/ns/diag/FlightLog$3;->this$0:Lio/github/ybshayu/ns/diag/FlightLog;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 171
    iget-object v0, p0, Lio/github/ybshayu/ns/diag/FlightLog$3;->this$0:Lio/github/ybshayu/ns/diag/FlightLog;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lio/github/ybshayu/ns/diag/FlightLog;->access$300(Lio/github/ybshayu/ns/diag/FlightLog;Z)V

    .line 172
    return-void
.end method
