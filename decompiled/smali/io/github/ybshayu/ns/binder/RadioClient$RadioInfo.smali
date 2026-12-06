.class public final Lio/github/ybshayu/ns/binder/RadioClient$RadioInfo;
.super Ljava/lang/Object;
.source "RadioClient.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lio/github/ybshayu/ns/binder/RadioClient;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "RadioInfo"
.end annotation


# instance fields
.field public band:I

.field public effective:Z

.field public freq:D

.field public index:J

.field public name:Ljava/lang/String;

.field public stereo:Z


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 425
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 426
    const-wide/16 v0, -0x1

    iput-wide v0, p0, Lio/github/ybshayu/ns/binder/RadioClient$RadioInfo;->index:J

    .line 427
    const-string v0, ""

    iput-object v0, p0, Lio/github/ybshayu/ns/binder/RadioClient$RadioInfo;->name:Ljava/lang/String;

    .line 428
    const/4 v0, -0x1

    iput v0, p0, Lio/github/ybshayu/ns/binder/RadioClient$RadioInfo;->band:I

    .line 429
    const-wide/high16 v0, -0x4010000000000000L    # -1.0

    iput-wide v0, p0, Lio/github/ybshayu/ns/binder/RadioClient$RadioInfo;->freq:D

    return-void
.end method


# virtual methods
.method public bandText()Ljava/lang/String;
    .locals 1

    .line 434
    iget v0, p0, Lio/github/ybshayu/ns/binder/RadioClient$RadioInfo;->band:I

    invoke-static {v0}, Lio/github/ybshayu/ns/binder/RadioClient;->bandName(I)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public toString()Ljava/lang/String;
    .locals 3

    .line 439
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "band="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lio/github/ybshayu/ns/binder/RadioClient$RadioInfo;->band:I

    invoke-static {v1}, Lio/github/ybshayu/ns/binder/RadioClient;->bandName(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " freq="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Lio/github/ybshayu/ns/binder/RadioClient$RadioInfo;->freq:D

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    const-string v1, " stereo="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lio/github/ybshayu/ns/binder/RadioClient$RadioInfo;->stereo:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, " index="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Lio/github/ybshayu/ns/binder/RadioClient$RadioInfo;->index:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, " name="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lio/github/ybshayu/ns/binder/RadioClient$RadioInfo;->name:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
