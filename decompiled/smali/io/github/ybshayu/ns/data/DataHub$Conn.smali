.class public final Lio/github/ybshayu/ns/data/DataHub$Conn;
.super Ljava/lang/Object;
.source "DataHub.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lio/github/ybshayu/ns/data/DataHub;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Conn"
.end annotation


# instance fields
.field public bluetooth:Z

.field public hotspot:Z

.field public phoneBattery:I

.field public phoneConnected:Z

.field public phoneName:Ljava/lang/String;

.field public wifi:Z


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 282
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 284
    const-string v0, ""

    iput-object v0, p0, Lio/github/ybshayu/ns/data/DataHub$Conn;->phoneName:Ljava/lang/String;

    .line 286
    const/4 v0, -0x1

    iput v0, p0, Lio/github/ybshayu/ns/data/DataHub$Conn;->phoneBattery:I

    return-void
.end method
