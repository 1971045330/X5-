.class Lio/github/ybshayu/ns/data/VehicleProvider$2;
.super Ljava/lang/Object;
.source "VehicleProvider.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/github/ybshayu/ns/data/VehicleProvider;->start()V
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

    .line 38
    iput-object p1, p0, Lio/github/ybshayu/ns/data/VehicleProvider$2;->this$0:Lio/github/ybshayu/ns/data/VehicleProvider;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .line 41
    iget-object v0, p0, Lio/github/ybshayu/ns/data/VehicleProvider$2;->this$0:Lio/github/ybshayu/ns/data/VehicleProvider;

    invoke-static {v0}, Lio/github/ybshayu/ns/data/VehicleProvider;->access$200(Lio/github/ybshayu/ns/data/VehicleProvider;)V

    .line 42
    return-void
.end method
