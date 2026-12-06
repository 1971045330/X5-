.class Lio/github/ybshayu/ns/data/VehicleProvider$3;
.super Ljava/lang/Object;
.source "VehicleProvider.java"

# interfaces
.implements Lio/github/ybshayu/ns/binder/VehicleClient$Callback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/github/ybshayu/ns/data/VehicleProvider;->connect()V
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

    .line 60
    iput-object p1, p0, Lio/github/ybshayu/ns/data/VehicleProvider$3;->this$0:Lio/github/ybshayu/ns/data/VehicleProvider;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onVehicleData(Lio/github/ybshayu/ns/binder/VehicleClient$VehicleData;)V
    .locals 1

    .line 63
    iget-object v0, p0, Lio/github/ybshayu/ns/data/VehicleProvider$3;->this$0:Lio/github/ybshayu/ns/data/VehicleProvider;

    invoke-static {v0, p1}, Lio/github/ybshayu/ns/data/VehicleProvider;->access$300(Lio/github/ybshayu/ns/data/VehicleProvider;Lio/github/ybshayu/ns/binder/VehicleClient$VehicleData;)V

    .line 64
    return-void
.end method
