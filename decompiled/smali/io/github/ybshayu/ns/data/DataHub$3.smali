.class Lio/github/ybshayu/ns/data/DataHub$3;
.super Ljava/lang/Object;
.source "DataHub.java"

# interfaces
.implements Lio/github/ybshayu/ns/binder/BtMusicClient$Listener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/github/ybshayu/ns/data/DataHub;->connectBtMusic()V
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

    .line 493
    iput-object p1, p0, Lio/github/ybshayu/ns/data/DataHub$3;->this$0:Lio/github/ybshayu/ns/data/DataHub;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onEvent(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    .line 496
    iget-object v0, p0, Lio/github/ybshayu/ns/data/DataHub$3;->this$0:Lio/github/ybshayu/ns/data/DataHub;

    invoke-static {v0, p1, p2}, Lio/github/ybshayu/ns/data/DataHub;->access$500(Lio/github/ybshayu/ns/data/DataHub;Ljava/lang/String;Ljava/lang/String;)V

    .line 497
    return-void
.end method
