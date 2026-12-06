.class public final Lio/github/ybshayu/ns/data/DataHub$Car;
.super Ljava/lang/Object;
.source "DataHub.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lio/github/ybshayu/ns/data/DataHub;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Car"
.end annotation


# instance fields
.field public acc:Z

.field public avgFuel:I

.field public batteryPercent:I

.field public beamLight:Z

.field public diagDoors:[I

.field public diagOnline:Z

.field public doors:[Z

.field public doorsKnown:Z

.field public frontFog:Z

.field public fuelPercent:I

.field public gear:I

.field public highBeam:Z

.field public ign:Z

.field public illKnown:Z

.field public lights:I

.field public parkState:I

.field public rearLight:Z

.field public rpm:I

.field public serviceOnline:Z

.field public speed:I

.field public totalMileage:J

.field public updatedMs:J


# direct methods
.method public constructor <init>()V
    .locals 3

    .line 213
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 214
    const/4 v0, -0x1

    iput v0, p0, Lio/github/ybshayu/ns/data/DataHub$Car;->speed:I

    iput v0, p0, Lio/github/ybshayu/ns/data/DataHub$Car;->rpm:I

    iput v0, p0, Lio/github/ybshayu/ns/data/DataHub$Car;->fuelPercent:I

    iput v0, p0, Lio/github/ybshayu/ns/data/DataHub$Car;->avgFuel:I

    .line 215
    iput v0, p0, Lio/github/ybshayu/ns/data/DataHub$Car;->batteryPercent:I

    iput v0, p0, Lio/github/ybshayu/ns/data/DataHub$Car;->gear:I

    iput v0, p0, Lio/github/ybshayu/ns/data/DataHub$Car;->parkState:I

    .line 216
    const-wide/16 v1, -0x1

    iput-wide v1, p0, Lio/github/ybshayu/ns/data/DataHub$Car;->totalMileage:J

    .line 217
    const/4 v1, 0x5

    new-array v2, v1, [Z

    iput-object v2, p0, Lio/github/ybshayu/ns/data/DataHub$Car;->doors:[Z

    .line 225
    new-array v1, v1, [I

    fill-array-data v1, :array_0

    iput-object v1, p0, Lio/github/ybshayu/ns/data/DataHub$Car;->diagDoors:[I

    .line 226
    iput v0, p0, Lio/github/ybshayu/ns/data/DataHub$Car;->lights:I

    return-void

    nop

    :array_0
    .array-data 4
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
    .end array-data
.end method
