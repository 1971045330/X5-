.class Lio/github/ybshayu/ns/data/SettingsProvider$2$1;
.super Ljava/lang/Object;
.source "SettingsProvider.java"

# interfaces
.implements Lio/github/ybshayu/ns/binder/SettingsClient$Listener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/github/ybshayu/ns/data/SettingsProvider$2;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lio/github/ybshayu/ns/data/SettingsProvider$2;


# direct methods
.method constructor <init>(Lio/github/ybshayu/ns/data/SettingsProvider$2;)V
    .locals 0

    .line 43
    iput-object p1, p0, Lio/github/ybshayu/ns/data/SettingsProvider$2$1;->this$1:Lio/github/ybshayu/ns/data/SettingsProvider$2;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onDayNight(Z)V
    .locals 2

    .line 46
    iget-object v0, p0, Lio/github/ybshayu/ns/data/SettingsProvider$2$1;->this$1:Lio/github/ybshayu/ns/data/SettingsProvider$2;

    iget-object v0, v0, Lio/github/ybshayu/ns/data/SettingsProvider$2;->this$0:Lio/github/ybshayu/ns/data/SettingsProvider;

    const-string v1, "push"

    invoke-static {v0, p1, v1}, Lio/github/ybshayu/ns/data/SettingsProvider;->access$300(Lio/github/ybshayu/ns/data/SettingsProvider;ILjava/lang/String;)V

    .line 47
    return-void
.end method
