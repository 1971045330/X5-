.class Lio/github/ybshayu/ns/diag/FlightLog$7;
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

.field final synthetic val$usbDir:Ljava/io/File;


# direct methods
.method constructor <init>(Lio/github/ybshayu/ns/diag/FlightLog;Ljava/io/File;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 468
    iput-object p1, p0, Lio/github/ybshayu/ns/diag/FlightLog$7;->this$0:Lio/github/ybshayu/ns/diag/FlightLog;

    iput-object p2, p0, Lio/github/ybshayu/ns/diag/FlightLog$7;->val$usbDir:Ljava/io/File;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .line 471
    iget-object v0, p0, Lio/github/ybshayu/ns/diag/FlightLog$7;->val$usbDir:Ljava/io/File;

    invoke-static {v0}, Lio/github/ybshayu/ns/diag/FlightLog;->access$000(Ljava/io/File;)V

    .line 472
    return-void
.end method
