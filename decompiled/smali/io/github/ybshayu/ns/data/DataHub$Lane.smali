.class public final Lio/github/ybshayu/ns/data/DataHub$Lane;
.super Ljava/lang/Object;
.source "DataHub.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lio/github/ybshayu/ns/data/DataHub;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Lane"
.end annotation


# instance fields
.field public advised:Z

.field public backIcon:I

.field public number:I

.field public type:I

.field public updatedMs:J


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 161
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 162
    const/4 v0, -0x1

    iput v0, p0, Lio/github/ybshayu/ns/data/DataHub$Lane;->type:I

    .line 163
    iput v0, p0, Lio/github/ybshayu/ns/data/DataHub$Lane;->backIcon:I

    return-void
.end method
