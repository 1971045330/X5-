.class final Lio/github/ybshayu/ns/binder/SettingsClient$CallbackStub;
.super Landroid/os/Binder;
.source "SettingsClient.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lio/github/ybshayu/ns/binder/SettingsClient;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "CallbackStub"
.end annotation


# instance fields
.field final synthetic this$0:Lio/github/ybshayu/ns/binder/SettingsClient;


# direct methods
.method constructor <init>(Lio/github/ybshayu/ns/binder/SettingsClient;)V
    .locals 1

    .line 117
    iput-object p1, p0, Lio/github/ybshayu/ns/binder/SettingsClient$CallbackStub;->this$0:Lio/github/ybshayu/ns/binder/SettingsClient;

    invoke-direct {p0}, Landroid/os/Binder;-><init>()V

    .line 118
    const/4 p1, 0x0

    const-string v0, "com.hsae.autosdk.settings.IAutoSettingsCallback"

    invoke-virtual {p0, p1, v0}, Lio/github/ybshayu/ns/binder/SettingsClient$CallbackStub;->attachInterface(Landroid/os/IInterface;Ljava/lang/String;)V

    .line 119
    return-void
.end method


# virtual methods
.method protected onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 125
    :try_start_0
    const-string v0, "com.hsae.autosdk.settings.IAutoSettingsCallback"

    invoke-virtual {p2, v0}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 127
    goto :goto_0

    .line 126
    :catchall_0
    move-exception v0

    .line 129
    :goto_0
    const/4 v0, 0x4

    if-ne p1, v0, :cond_1

    .line 130
    :try_start_1
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v0

    .line 131
    iget-object v1, p0, Lio/github/ybshayu/ns/binder/SettingsClient$CallbackStub;->this$0:Lio/github/ybshayu/ns/binder/SettingsClient;

    invoke-static {v1}, Lio/github/ybshayu/ns/binder/SettingsClient;->access$000(Lio/github/ybshayu/ns/binder/SettingsClient;)Lio/github/ybshayu/ns/binder/SettingsClient$Listener;

    move-result-object v1

    const/4 v2, 0x1

    if-ne v0, v2, :cond_0

    const/4 v0, 0x1

    goto :goto_1

    :cond_0
    const/4 v0, 0x0

    :goto_1
    invoke-interface {v1, v0}, Lio/github/ybshayu/ns/binder/SettingsClient$Listener;->onDayNight(Z)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 132
    return v2

    .line 134
    :catchall_1
    move-exception v0

    .line 135
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "callback error code="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "SettingsClient"

    invoke-static {v1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_2

    .line 136
    :cond_1
    nop

    .line 137
    :goto_2
    invoke-super {p0, p1, p2, p3, p4}, Landroid/os/Binder;->onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result p1

    return p1
.end method
