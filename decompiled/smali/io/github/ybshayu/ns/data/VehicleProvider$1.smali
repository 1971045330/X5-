.class Lio/github/ybshayu/ns/data/VehicleProvider$1;
.super Ljava/lang/Object;
.source "VehicleProvider.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lio/github/ybshayu/ns/data/VehicleProvider;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lio/github/ybshayu/ns/data/VehicleProvider;


# direct methods
.method constructor <init>(Lio/github/ybshayu/ns/data/VehicleProvider;)V
    .locals 0

    .line 24
    iput-object p1, p0, Lio/github/ybshayu/ns/data/VehicleProvider$1;->this$0:Lio/github/ybshayu/ns/data/VehicleProvider;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 27
    iget-object v0, p0, Lio/github/ybshayu/ns/data/VehicleProvider$1;->this$0:Lio/github/ybshayu/ns/data/VehicleProvider;

    invoke-static {v0}, Lio/github/ybshayu/ns/data/VehicleProvider;->access$000(Lio/github/ybshayu/ns/data/VehicleProvider;)V

    .line 28
    iget-object v0, p0, Lio/github/ybshayu/ns/data/VehicleProvider$1;->this$0:Lio/github/ybshayu/ns/data/VehicleProvider;

    invoke-static {v0}, Lio/github/ybshayu/ns/data/VehicleProvider;->access$100(Lio/github/ybshayu/ns/data/VehicleProvider;)Landroid/os/Handler;

    move-result-object v0

    const-wide/16 v1, 0x7d0

    invoke-virtual {v0, p0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 29
    return-void
.end method
