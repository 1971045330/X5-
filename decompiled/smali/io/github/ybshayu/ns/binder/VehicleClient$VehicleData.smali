.class public final Lio/github/ybshayu/ns/binder/VehicleClient$VehicleData;
.super Ljava/lang/Object;
.source "VehicleClient.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lio/github/ybshayu/ns/binder/VehicleClient;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "VehicleData"
.end annotation


# static fields
.field private static final TANK_LITRES:F = 65.0f


# instance fields
.field public acc:Z

.field public avgFuel:I

.field public batteryPercent:I

.field public beamLight:Z

.field public brakeForce:I

.field public doors:[Z

.field public frontFog:Z

.field public fuelPercent:I

.field public gear:I

.field public highBeam:Z

.field public ign:Z

.field public illReceived:Z

.field public keyLeaveCar:Z

.field public lowFuelWarning:I

.field public mileage:F

.field public parkState:I

.field public rearLight:Z

.field public rpm:I

.field public saftBelt:[I

.field public speed:I

.field public steerAngle:F

.field public throttle:I

.field public totalMileage:J

.field public turnLight:I

.field public wiper:I


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 76
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 95
    const/4 v0, 0x5

    new-array v0, v0, [Z

    iput-object v0, p0, Lio/github/ybshayu/ns/binder/VehicleClient$VehicleData;->doors:[Z

    .line 96
    const/4 v0, 0x0

    new-array v0, v0, [I

    iput-object v0, p0, Lio/github/ybshayu/ns/binder/VehicleClient$VehicleData;->saftBelt:[I

    return-void
.end method


# virtual methods
.method public estimateRangeKm()I
    .locals 5

    .line 102
    iget v0, p0, Lio/github/ybshayu/ns/binder/VehicleClient$VehicleData;->avgFuel:I

    const/4 v1, -0x1

    if-gtz v0, :cond_0

    return v1

    .line 103
    :cond_0
    iget v2, p0, Lio/github/ybshayu/ns/binder/VehicleClient$VehicleData;->fuelPercent:I

    int-to-float v2, v2

    const/high16 v3, 0x42c80000    # 100.0f

    div-float/2addr v2, v3

    const/high16 v4, 0x42820000    # 65.0f

    mul-float v2, v2, v4

    .line 104
    int-to-float v0, v0

    const/high16 v4, 0x41200000    # 10.0f

    div-float/2addr v0, v4

    .line 105
    const/4 v4, 0x0

    cmpg-float v4, v0, v4

    if-gtz v4, :cond_1

    return v1

    .line 106
    :cond_1
    div-float/2addr v2, v0

    mul-float v2, v2, v3

    float-to-int v0, v2

    return v0
.end method

.method public estimateVoltage()F
    .locals 2

    .line 112
    iget v0, p0, Lio/github/ybshayu/ns/binder/VehicleClient$VehicleData;->batteryPercent:I

    int-to-float v0, v0

    const/high16 v1, 0x42c80000    # 100.0f

    div-float/2addr v0, v1

    const v1, 0x40266666    # 2.6f

    mul-float v0, v0, v1

    const v1, 0x413ccccd    # 11.8f

    add-float/2addr v0, v1

    return v0
.end method
