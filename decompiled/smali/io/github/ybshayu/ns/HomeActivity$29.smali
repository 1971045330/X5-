.class Lio/github/ybshayu/ns/HomeActivity$29;
.super Ljava/lang/Object;
.source "HomeActivity.java"

# interfaces
.implements Lio/github/ybshayu/ns/data/WeatherProvider$Done;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/github/ybshayu/ns/HomeActivity;->refreshWeather(Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lio/github/ybshayu/ns/HomeActivity;


# direct methods
.method constructor <init>(Lio/github/ybshayu/ns/HomeActivity;)V
    .locals 0

    .line 1164
    iput-object p1, p0, Lio/github/ybshayu/ns/HomeActivity$29;->this$0:Lio/github/ybshayu/ns/HomeActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onDone(ZLjava/lang/String;)V
    .locals 0

    .line 1166
    iget-object p1, p0, Lio/github/ybshayu/ns/HomeActivity$29;->this$0:Lio/github/ybshayu/ns/HomeActivity;

    invoke-static {p1}, Lio/github/ybshayu/ns/HomeActivity;->access$300(Lio/github/ybshayu/ns/HomeActivity;)V

    .line 1167
    iget-object p1, p0, Lio/github/ybshayu/ns/HomeActivity$29;->this$0:Lio/github/ybshayu/ns/HomeActivity;

    invoke-virtual {p1, p2}, Lio/github/ybshayu/ns/HomeActivity;->toast(Ljava/lang/String;)V

    .line 1168
    return-void
.end method
