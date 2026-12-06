.class Lio/github/ybshayu/ns/data/SettingsProvider$1;
.super Ljava/lang/Object;
.source "SettingsProvider.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lio/github/ybshayu/ns/data/SettingsProvider;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lio/github/ybshayu/ns/data/SettingsProvider;


# direct methods
.method constructor <init>(Lio/github/ybshayu/ns/data/SettingsProvider;)V
    .locals 0

    .line 25
    iput-object p1, p0, Lio/github/ybshayu/ns/data/SettingsProvider$1;->this$0:Lio/github/ybshayu/ns/data/SettingsProvider;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 28
    iget-object v0, p0, Lio/github/ybshayu/ns/data/SettingsProvider$1;->this$0:Lio/github/ybshayu/ns/data/SettingsProvider;

    invoke-static {v0}, Lio/github/ybshayu/ns/data/SettingsProvider;->access$000(Lio/github/ybshayu/ns/data/SettingsProvider;)V

    .line 29
    iget-object v0, p0, Lio/github/ybshayu/ns/data/SettingsProvider$1;->this$0:Lio/github/ybshayu/ns/data/SettingsProvider;

    invoke-static {v0}, Lio/github/ybshayu/ns/data/SettingsProvider;->access$100(Lio/github/ybshayu/ns/data/SettingsProvider;)Landroid/os/Handler;

    move-result-object v0

    const-wide/16 v1, 0xbb8

    invoke-virtual {v0, p0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 30
    return-void
.end method
