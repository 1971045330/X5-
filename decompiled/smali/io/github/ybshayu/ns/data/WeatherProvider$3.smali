.class Lio/github/ybshayu/ns/data/WeatherProvider$3;
.super Ljava/lang/Object;
.source "WeatherProvider.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/github/ybshayu/ns/data/WeatherProvider;->fetch(Lio/github/ybshayu/ns/data/WeatherProvider$Done;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lio/github/ybshayu/ns/data/WeatherProvider;

.field final synthetic val$done:Lio/github/ybshayu/ns/data/WeatherProvider$Done;


# direct methods
.method constructor <init>(Lio/github/ybshayu/ns/data/WeatherProvider;Lio/github/ybshayu/ns/data/WeatherProvider$Done;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 267
    iput-object p1, p0, Lio/github/ybshayu/ns/data/WeatherProvider$3;->this$0:Lio/github/ybshayu/ns/data/WeatherProvider;

    iput-object p2, p0, Lio/github/ybshayu/ns/data/WeatherProvider$3;->val$done:Lio/github/ybshayu/ns/data/WeatherProvider$Done;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 8

    .line 269
    const-string v0, "\u5929\u6c14\u83b7\u53d6\u5931\u8d25"

    .line 270
    nop

    .line 272
    const/4 v1, 0x0

    :try_start_0
    iget-object v2, p0, Lio/github/ybshayu/ns/data/WeatherProvider$3;->this$0:Lio/github/ybshayu/ns/data/WeatherProvider;

    invoke-static {v2}, Lio/github/ybshayu/ns/data/WeatherProvider;->access$400(Lio/github/ybshayu/ns/data/WeatherProvider;)Z

    move-result v2

    if-nez v2, :cond_0

    .line 273
    const-string v0, "\u5f53\u524d\u6ca1\u6709\u7f51\u7edc"

    move-object v2, v0

    const/4 v0, 0x0

    goto :goto_0

    .line 275
    :cond_0
    iget-object v2, p0, Lio/github/ybshayu/ns/data/WeatherProvider$3;->this$0:Lio/github/ybshayu/ns/data/WeatherProvider;

    invoke-static {v2}, Lio/github/ybshayu/ns/data/WeatherProvider;->access$500(Lio/github/ybshayu/ns/data/WeatherProvider;)Ljava/lang/String;

    move-result-object v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 276
    :try_start_1
    iget-object v3, p0, Lio/github/ybshayu/ns/data/WeatherProvider$3;->this$0:Lio/github/ybshayu/ns/data/WeatherProvider;

    invoke-static {v3}, Lio/github/ybshayu/ns/data/WeatherProvider;->access$600(Lio/github/ybshayu/ns/data/WeatherProvider;)Lio/github/ybshayu/ns/data/DataHub;

    move-result-object v3

    iget-object v3, v3, Lio/github/ybshayu/ns/data/DataHub;->weather:Lio/github/ybshayu/ns/data/DataHub$Weather;

    invoke-virtual {v3}, Lio/github/ybshayu/ns/data/DataHub$Weather;->ok()Z

    move-result v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 283
    :goto_0
    iget-object v3, p0, Lio/github/ybshayu/ns/data/WeatherProvider$3;->this$0:Lio/github/ybshayu/ns/data/WeatherProvider;

    invoke-static {v3, v1}, Lio/github/ybshayu/ns/data/WeatherProvider;->access$702(Lio/github/ybshayu/ns/data/WeatherProvider;Z)Z

    .line 284
    iget-object v3, p0, Lio/github/ybshayu/ns/data/WeatherProvider$3;->this$0:Lio/github/ybshayu/ns/data/WeatherProvider;

    invoke-static {v3}, Lio/github/ybshayu/ns/data/WeatherProvider;->access$600(Lio/github/ybshayu/ns/data/WeatherProvider;)Lio/github/ybshayu/ns/data/DataHub;

    move-result-object v3

    iget-object v3, v3, Lio/github/ybshayu/ns/data/DataHub;->weather:Lio/github/ybshayu/ns/data/DataHub$Weather;

    iput-boolean v1, v3, Lio/github/ybshayu/ns/data/DataHub$Weather;->loading:Z

    .line 285
    nop

    .line 286
    nop

    .line 287
    iget-object v1, p0, Lio/github/ybshayu/ns/data/WeatherProvider$3;->this$0:Lio/github/ybshayu/ns/data/WeatherProvider;

    invoke-static {v1}, Lio/github/ybshayu/ns/data/WeatherProvider;->access$300(Lio/github/ybshayu/ns/data/WeatherProvider;)Landroid/os/Handler;

    move-result-object v1

    new-instance v3, Lio/github/ybshayu/ns/data/WeatherProvider$3$1;

    invoke-direct {v3, p0, v0, v2}, Lio/github/ybshayu/ns/data/WeatherProvider$3$1;-><init>(Lio/github/ybshayu/ns/data/WeatherProvider$3;ZLjava/lang/String;)V

    invoke-virtual {v1, v3}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 293
    :goto_1
    goto :goto_3

    .line 278
    :catchall_0
    move-exception v3

    move-object v7, v3

    move-object v3, v2

    move-object v2, v7

    goto :goto_2

    :catchall_1
    move-exception v2

    move-object v3, v0

    .line 279
    :goto_2
    :try_start_2
    const-string v4, "Weather"

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "fetch: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v4, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    .line 280
    nop

    .line 281
    nop

    .line 283
    iget-object v2, p0, Lio/github/ybshayu/ns/data/WeatherProvider$3;->this$0:Lio/github/ybshayu/ns/data/WeatherProvider;

    invoke-static {v2, v1}, Lio/github/ybshayu/ns/data/WeatherProvider;->access$702(Lio/github/ybshayu/ns/data/WeatherProvider;Z)Z

    .line 284
    iget-object v2, p0, Lio/github/ybshayu/ns/data/WeatherProvider$3;->this$0:Lio/github/ybshayu/ns/data/WeatherProvider;

    invoke-static {v2}, Lio/github/ybshayu/ns/data/WeatherProvider;->access$600(Lio/github/ybshayu/ns/data/WeatherProvider;)Lio/github/ybshayu/ns/data/DataHub;

    move-result-object v2

    iget-object v2, v2, Lio/github/ybshayu/ns/data/DataHub;->weather:Lio/github/ybshayu/ns/data/DataHub$Weather;

    iput-boolean v1, v2, Lio/github/ybshayu/ns/data/DataHub$Weather;->loading:Z

    .line 285
    nop

    .line 286
    nop

    .line 287
    iget-object v2, p0, Lio/github/ybshayu/ns/data/WeatherProvider$3;->this$0:Lio/github/ybshayu/ns/data/WeatherProvider;

    invoke-static {v2}, Lio/github/ybshayu/ns/data/WeatherProvider;->access$300(Lio/github/ybshayu/ns/data/WeatherProvider;)Landroid/os/Handler;

    move-result-object v2

    new-instance v3, Lio/github/ybshayu/ns/data/WeatherProvider$3$1;

    invoke-direct {v3, p0, v1, v0}, Lio/github/ybshayu/ns/data/WeatherProvider$3$1;-><init>(Lio/github/ybshayu/ns/data/WeatherProvider$3;ZLjava/lang/String;)V

    invoke-virtual {v2, v3}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_1

    .line 294
    :goto_3
    return-void

    .line 283
    :catchall_2
    move-exception v0

    iget-object v2, p0, Lio/github/ybshayu/ns/data/WeatherProvider$3;->this$0:Lio/github/ybshayu/ns/data/WeatherProvider;

    invoke-static {v2, v1}, Lio/github/ybshayu/ns/data/WeatherProvider;->access$702(Lio/github/ybshayu/ns/data/WeatherProvider;Z)Z

    .line 284
    iget-object v2, p0, Lio/github/ybshayu/ns/data/WeatherProvider$3;->this$0:Lio/github/ybshayu/ns/data/WeatherProvider;

    invoke-static {v2}, Lio/github/ybshayu/ns/data/WeatherProvider;->access$600(Lio/github/ybshayu/ns/data/WeatherProvider;)Lio/github/ybshayu/ns/data/DataHub;

    move-result-object v2

    iget-object v2, v2, Lio/github/ybshayu/ns/data/DataHub;->weather:Lio/github/ybshayu/ns/data/DataHub$Weather;

    iput-boolean v1, v2, Lio/github/ybshayu/ns/data/DataHub$Weather;->loading:Z

    .line 285
    nop

    .line 286
    nop

    .line 287
    iget-object v2, p0, Lio/github/ybshayu/ns/data/WeatherProvider$3;->this$0:Lio/github/ybshayu/ns/data/WeatherProvider;

    invoke-static {v2}, Lio/github/ybshayu/ns/data/WeatherProvider;->access$300(Lio/github/ybshayu/ns/data/WeatherProvider;)Landroid/os/Handler;

    move-result-object v2

    new-instance v4, Lio/github/ybshayu/ns/data/WeatherProvider$3$1;

    invoke-direct {v4, p0, v1, v3}, Lio/github/ybshayu/ns/data/WeatherProvider$3$1;-><init>(Lio/github/ybshayu/ns/data/WeatherProvider$3;ZLjava/lang/String;)V

    invoke-virtual {v2, v4}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 293
    goto :goto_5

    :goto_4
    throw v0

    :goto_5
    goto :goto_4
.end method
