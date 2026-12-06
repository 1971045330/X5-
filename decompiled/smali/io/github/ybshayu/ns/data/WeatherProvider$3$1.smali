.class Lio/github/ybshayu/ns/data/WeatherProvider$3$1;
.super Ljava/lang/Object;
.source "WeatherProvider.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/github/ybshayu/ns/data/WeatherProvider$3;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lio/github/ybshayu/ns/data/WeatherProvider$3;

.field final synthetic val$fMsg:Ljava/lang/String;

.field final synthetic val$fOk:Z


# direct methods
.method constructor <init>(Lio/github/ybshayu/ns/data/WeatherProvider$3;ZLjava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 287
    iput-object p1, p0, Lio/github/ybshayu/ns/data/WeatherProvider$3$1;->this$1:Lio/github/ybshayu/ns/data/WeatherProvider$3;

    iput-boolean p2, p0, Lio/github/ybshayu/ns/data/WeatherProvider$3$1;->val$fOk:Z

    iput-object p3, p0, Lio/github/ybshayu/ns/data/WeatherProvider$3$1;->val$fMsg:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 289
    iget-object v0, p0, Lio/github/ybshayu/ns/data/WeatherProvider$3$1;->this$1:Lio/github/ybshayu/ns/data/WeatherProvider$3;

    iget-object v0, v0, Lio/github/ybshayu/ns/data/WeatherProvider$3;->this$0:Lio/github/ybshayu/ns/data/WeatherProvider;

    invoke-static {v0}, Lio/github/ybshayu/ns/data/WeatherProvider;->access$600(Lio/github/ybshayu/ns/data/WeatherProvider;)Lio/github/ybshayu/ns/data/DataHub;

    move-result-object v0

    invoke-virtual {v0}, Lio/github/ybshayu/ns/data/DataHub;->notifyWeatherPublic()V

    .line 290
    iget-object v0, p0, Lio/github/ybshayu/ns/data/WeatherProvider$3$1;->this$1:Lio/github/ybshayu/ns/data/WeatherProvider$3;

    iget-object v0, v0, Lio/github/ybshayu/ns/data/WeatherProvider$3;->val$done:Lio/github/ybshayu/ns/data/WeatherProvider$Done;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lio/github/ybshayu/ns/data/WeatherProvider$3$1;->this$1:Lio/github/ybshayu/ns/data/WeatherProvider$3;

    iget-object v0, v0, Lio/github/ybshayu/ns/data/WeatherProvider$3;->val$done:Lio/github/ybshayu/ns/data/WeatherProvider$Done;

    iget-boolean v1, p0, Lio/github/ybshayu/ns/data/WeatherProvider$3$1;->val$fOk:Z

    iget-object v2, p0, Lio/github/ybshayu/ns/data/WeatherProvider$3$1;->val$fMsg:Ljava/lang/String;

    invoke-interface {v0, v1, v2}, Lio/github/ybshayu/ns/data/WeatherProvider$Done;->onDone(ZLjava/lang/String;)V

    .line 291
    :cond_0
    return-void
.end method
