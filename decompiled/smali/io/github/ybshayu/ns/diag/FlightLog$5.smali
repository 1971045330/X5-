.class Lio/github/ybshayu/ns/diag/FlightLog$5;
.super Ljava/lang/Object;
.source "FlightLog.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/github/ybshayu/ns/diag/FlightLog;->mark(Ljava/lang/String;)V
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

    .line 258
    iput-object p1, p0, Lio/github/ybshayu/ns/diag/FlightLog$5;->this$0:Lio/github/ybshayu/ns/diag/FlightLog;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 261
    iget-object v0, p0, Lio/github/ybshayu/ns/diag/FlightLog$5;->this$0:Lio/github/ybshayu/ns/diag/FlightLog;

    invoke-static {v0}, Lio/github/ybshayu/ns/diag/FlightLog;->access$600(Lio/github/ybshayu/ns/diag/FlightLog;)V

    .line 262
    iget-object v0, p0, Lio/github/ybshayu/ns/diag/FlightLog$5;->this$0:Lio/github/ybshayu/ns/diag/FlightLog;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lio/github/ybshayu/ns/diag/FlightLog;->access$700(Lio/github/ybshayu/ns/diag/FlightLog;Z)V

    .line 263
    return-void
.end method
