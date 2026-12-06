.class public final Lio/github/ybshayu/ns/binder/DiagnoseClient$Signals;
.super Ljava/lang/Object;
.source "DiagnoseClient.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lio/github/ybshayu/ns/binder/DiagnoseClient;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Signals"
.end annotation


# instance fields
.field public acc:I

.field public backDoor:I

.field public cameraType:Ljava/lang/String;

.field public eqPin:Ljava/lang/String;

.field public flDoor:I

.field public frDoor:I

.field public lights:I

.field public mainSeatbelt:I

.field public pkb:I

.field public productTypeBsp:I

.field public productTypeMcu:I

.field public reverse:I

.field public rlDoor:I

.field public rrDoor:I

.field public speed:I

.field public subSeatbelt:I

.field public turnLight:I


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 56
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 57
    const/4 v0, -0x1

    iput v0, p0, Lio/github/ybshayu/ns/binder/DiagnoseClient$Signals;->speed:I

    iput v0, p0, Lio/github/ybshayu/ns/binder/DiagnoseClient$Signals;->lights:I

    iput v0, p0, Lio/github/ybshayu/ns/binder/DiagnoseClient$Signals;->pkb:I

    .line 58
    const-string v1, ""

    iput-object v1, p0, Lio/github/ybshayu/ns/binder/DiagnoseClient$Signals;->eqPin:Ljava/lang/String;

    iput-object v1, p0, Lio/github/ybshayu/ns/binder/DiagnoseClient$Signals;->cameraType:Ljava/lang/String;

    .line 59
    iput v0, p0, Lio/github/ybshayu/ns/binder/DiagnoseClient$Signals;->flDoor:I

    iput v0, p0, Lio/github/ybshayu/ns/binder/DiagnoseClient$Signals;->frDoor:I

    iput v0, p0, Lio/github/ybshayu/ns/binder/DiagnoseClient$Signals;->rlDoor:I

    iput v0, p0, Lio/github/ybshayu/ns/binder/DiagnoseClient$Signals;->rrDoor:I

    iput v0, p0, Lio/github/ybshayu/ns/binder/DiagnoseClient$Signals;->backDoor:I

    .line 60
    iput v0, p0, Lio/github/ybshayu/ns/binder/DiagnoseClient$Signals;->turnLight:I

    iput v0, p0, Lio/github/ybshayu/ns/binder/DiagnoseClient$Signals;->mainSeatbelt:I

    iput v0, p0, Lio/github/ybshayu/ns/binder/DiagnoseClient$Signals;->subSeatbelt:I

    iput v0, p0, Lio/github/ybshayu/ns/binder/DiagnoseClient$Signals;->acc:I

    .line 61
    const/4 v1, -0x2

    iput v1, p0, Lio/github/ybshayu/ns/binder/DiagnoseClient$Signals;->productTypeMcu:I

    iput v0, p0, Lio/github/ybshayu/ns/binder/DiagnoseClient$Signals;->productTypeBsp:I

    return-void
.end method


# virtual methods
.method public toString()Ljava/lang/String;
    .locals 3

    .line 65
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "speed="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lio/github/ybshayu/ns/binder/DiagnoseClient$Signals;->speed:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " lights="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lio/github/ybshayu/ns/binder/DiagnoseClient$Signals;->lights:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " pkb="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lio/github/ybshayu/ns/binder/DiagnoseClient$Signals;->pkb:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " doors="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lio/github/ybshayu/ns/binder/DiagnoseClient$Signals;->flDoor:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, "/"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Lio/github/ybshayu/ns/binder/DiagnoseClient$Signals;->frDoor:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Lio/github/ybshayu/ns/binder/DiagnoseClient$Signals;->rlDoor:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Lio/github/ybshayu/ns/binder/DiagnoseClient$Signals;->rrDoor:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lio/github/ybshayu/ns/binder/DiagnoseClient$Signals;->backDoor:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " turn="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lio/github/ybshayu/ns/binder/DiagnoseClient$Signals;->turnLight:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " acc="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lio/github/ybshayu/ns/binder/DiagnoseClient$Signals;->acc:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
