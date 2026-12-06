.class public final Lio/github/ybshayu/ns/data/AirProvider$AirState;
.super Ljava/lang/Object;
.source "AirProvider.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lio/github/ybshayu/ns/data/AirProvider;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "AirState"
.end annotation


# instance fields
.field public ac:Z

.field public auto:Z

.field public connected:Z

.field public dual:Z

.field public frontDefrost:Z

.field public internalRecycle:Z

.field public leftTemp:I

.field public maxAc:Z

.field public mode:I

.field public onOff:Z

.field public outerCirculation:Z

.field public panelType:I

.field public rearDefrost:Z

.field public rightTemp:I

.field public serviceOnline:Z

.field public updatedMs:J

.field public windSpeed:I


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 19
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
