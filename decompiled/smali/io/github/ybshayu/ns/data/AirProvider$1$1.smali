.class Lio/github/ybshayu/ns/data/AirProvider$1$1;
.super Ljava/lang/Object;
.source "AirProvider.java"

# interfaces
.implements Lio/github/ybshayu/ns/binder/AirClient$Callback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/github/ybshayu/ns/data/AirProvider$1;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lio/github/ybshayu/ns/data/AirProvider$1;


# direct methods
.method constructor <init>(Lio/github/ybshayu/ns/data/AirProvider$1;)V
    .locals 0

    .line 48
    iput-object p1, p0, Lio/github/ybshayu/ns/data/AirProvider$1$1;->this$1:Lio/github/ybshayu/ns/data/AirProvider$1;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onAirData(Lio/github/ybshayu/ns/binder/AirClient$AirData;)V
    .locals 1

    .line 51
    iget-object v0, p0, Lio/github/ybshayu/ns/data/AirProvider$1$1;->this$1:Lio/github/ybshayu/ns/data/AirProvider$1;

    iget-object v0, v0, Lio/github/ybshayu/ns/data/AirProvider$1;->this$0:Lio/github/ybshayu/ns/data/AirProvider;

    invoke-static {v0, p1}, Lio/github/ybshayu/ns/data/AirProvider;->access$100(Lio/github/ybshayu/ns/data/AirProvider;Lio/github/ybshayu/ns/binder/AirClient$AirData;)V

    .line 52
    return-void
.end method
