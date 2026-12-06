.class Lio/github/ybshayu/ns/data/WeatherProvider$2;
.super Landroid/content/BroadcastReceiver;
.source "WeatherProvider.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/github/ybshayu/ns/data/WeatherProvider;->start()V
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

    .line 139
    iput-object p1, p0, Lio/github/ybshayu/ns/data/WeatherProvider$2;->this$0:Lio/github/ybshayu/ns/data/WeatherProvider;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 0

    .line 142
    iget-object p1, p0, Lio/github/ybshayu/ns/data/WeatherProvider$2;->this$0:Lio/github/ybshayu/ns/data/WeatherProvider;

    invoke-static {p1}, Lio/github/ybshayu/ns/data/WeatherProvider;->access$100(Lio/github/ybshayu/ns/data/WeatherProvider;)Z

    move-result p1

    if-eqz p1, :cond_0

    iget-object p1, p0, Lio/github/ybshayu/ns/data/WeatherProvider$2;->this$0:Lio/github/ybshayu/ns/data/WeatherProvider;

    const/4 p2, 0x0

    invoke-static {p1, p2}, Lio/github/ybshayu/ns/data/WeatherProvider;->access$200(Lio/github/ybshayu/ns/data/WeatherProvider;Lio/github/ybshayu/ns/data/WeatherProvider$Done;)V

    .line 143
    :cond_0
    return-void
.end method
