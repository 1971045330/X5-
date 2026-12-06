.class Lio/github/ybshayu/ns/data/DataHub$4;
.super Ljava/lang/Object;
.source "DataHub.java"

# interfaces
.implements Lio/github/ybshayu/ns/binder/RadioClient$Listener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/github/ybshayu/ns/data/DataHub;->connectRadio()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lio/github/ybshayu/ns/data/DataHub;


# direct methods
.method constructor <init>(Lio/github/ybshayu/ns/data/DataHub;)V
    .locals 0

    .line 579
    iput-object p1, p0, Lio/github/ybshayu/ns/data/DataHub$4;->this$0:Lio/github/ybshayu/ns/data/DataHub;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onRadioState(Lio/github/ybshayu/ns/binder/RadioClient$RadioInfo;)V
    .locals 1

    .line 582
    iget-object v0, p0, Lio/github/ybshayu/ns/data/DataHub$4;->this$0:Lio/github/ybshayu/ns/data/DataHub;

    invoke-static {v0, p1}, Lio/github/ybshayu/ns/data/DataHub;->access$600(Lio/github/ybshayu/ns/data/DataHub;Lio/github/ybshayu/ns/binder/RadioClient$RadioInfo;)V

    .line 583
    return-void
.end method
