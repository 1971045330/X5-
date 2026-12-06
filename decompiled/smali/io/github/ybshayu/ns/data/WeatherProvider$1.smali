.class Lio/github/ybshayu/ns/data/WeatherProvider$1;
.super Ljava/lang/Object;
.source "WeatherProvider.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lio/github/ybshayu/ns/data/WeatherProvider;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lio/github/ybshayu/ns/data/WeatherProvider;


# direct methods
.method constructor <init>(Lio/github/ybshayu/ns/data/WeatherProvider;)V
    .locals 0

    .line 100
    iput-object p1, p0, Lio/github/ybshayu/ns/data/WeatherProvider$1;->this$0:Lio/github/ybshayu/ns/data/WeatherProvider;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 102
    iget-object v0, p0, Lio/github/ybshayu/ns/data/WeatherProvider$1;->this$0:Lio/github/ybshayu/ns/data/WeatherProvider;

    invoke-static {v0}, Lio/github/ybshayu/ns/data/WeatherProvider;->access$000(Lio/github/ybshayu/ns/data/WeatherProvider;)Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 103
    :cond_0
    iget-object v0, p0, Lio/github/ybshayu/ns/data/WeatherProvider$1;->this$0:Lio/github/ybshayu/ns/data/WeatherProvider;

    invoke-static {v0}, Lio/github/ybshayu/ns/data/WeatherProvider;->access$100(Lio/github/ybshayu/ns/data/WeatherProvider;)Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lio/github/ybshayu/ns/data/WeatherProvider$1;->this$0:Lio/github/ybshayu/ns/data/WeatherProvider;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lio/github/ybshayu/ns/data/WeatherProvider;->access$200(Lio/github/ybshayu/ns/data/WeatherProvider;Lio/github/ybshayu/ns/data/WeatherProvider$Done;)V

    .line 104
    :cond_1
    iget-object v0, p0, Lio/github/ybshayu/ns/data/WeatherProvider$1;->this$0:Lio/github/ybshayu/ns/data/WeatherProvider;

    invoke-static {v0}, Lio/github/ybshayu/ns/data/WeatherProvider;->access$300(Lio/github/ybshayu/ns/data/WeatherProvider;)Landroid/os/Handler;

    move-result-object v0

    const-wide/32 v1, 0xea60

    invoke-virtual {v0, p0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 105
    return-void
.end method
