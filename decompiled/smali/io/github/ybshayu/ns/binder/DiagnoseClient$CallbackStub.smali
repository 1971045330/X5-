.class final Lio/github/ybshayu/ns/binder/DiagnoseClient$CallbackStub;
.super Landroid/os/Binder;
.source "DiagnoseClient.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lio/github/ybshayu/ns/binder/DiagnoseClient;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "CallbackStub"
.end annotation


# instance fields
.field final synthetic this$0:Lio/github/ybshayu/ns/binder/DiagnoseClient;


# direct methods
.method constructor <init>(Lio/github/ybshayu/ns/binder/DiagnoseClient;)V
    .locals 1

    .line 179
    iput-object p1, p0, Lio/github/ybshayu/ns/binder/DiagnoseClient$CallbackStub;->this$0:Lio/github/ybshayu/ns/binder/DiagnoseClient;

    invoke-direct {p0}, Landroid/os/Binder;-><init>()V

    .line 180
    const/4 p1, 0x0

    const-string v0, "com.hsae.autosdk.diagnose.IDiagnoseCallback"

    invoke-virtual {p0, p1, v0}, Lio/github/ybshayu/ns/binder/DiagnoseClient$CallbackStub;->attachInterface(Landroid/os/IInterface;Ljava/lang/String;)V

    .line 181
    return-void
.end method


# virtual methods
.method protected onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 187
    :try_start_0
    const-string v0, "com.hsae.autosdk.diagnose.IDiagnoseCallback"

    invoke-virtual {p2, v0}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 189
    goto :goto_0

    .line 188
    :catchall_0
    move-exception v0

    .line 191
    :goto_0
    const/16 v0, 0x12

    const/4 v1, 0x1

    if-ne p1, v0, :cond_1

    .line 192
    :try_start_1
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v0

    if-eqz v0, :cond_0

    .line 193
    iget-object v0, p0, Lio/github/ybshayu/ns/binder/DiagnoseClient$CallbackStub;->this$0:Lio/github/ybshayu/ns/binder/DiagnoseClient;

    invoke-static {v0}, Lio/github/ybshayu/ns/binder/DiagnoseClient;->access$100(Lio/github/ybshayu/ns/binder/DiagnoseClient;)Lio/github/ybshayu/ns/binder/DiagnoseClient$Listener;

    move-result-object v0

    invoke-static {p2}, Lio/github/ybshayu/ns/binder/DiagnoseClient;->access$000(Landroid/os/Parcel;)Lio/github/ybshayu/ns/binder/DiagnoseClient$Signals;

    move-result-object v2

    invoke-interface {v0, v2}, Lio/github/ybshayu/ns/binder/DiagnoseClient$Listener;->onSignals(Lio/github/ybshayu/ns/binder/DiagnoseClient$Signals;)V

    .line 195
    :cond_0
    return v1

    .line 197
    :cond_1
    invoke-static {p1}, Lio/github/ybshayu/ns/binder/DiagnoseClient;->access$200(I)I

    move-result v0

    .line 198
    if-ltz v0, :cond_3

    .line 199
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v2

    if-eqz v2, :cond_2

    const/4 v2, 0x1

    goto :goto_1

    :cond_2
    const/4 v2, 0x0

    .line 200
    :goto_1
    iget-object v3, p0, Lio/github/ybshayu/ns/binder/DiagnoseClient$CallbackStub;->this$0:Lio/github/ybshayu/ns/binder/DiagnoseClient;

    invoke-static {v3}, Lio/github/ybshayu/ns/binder/DiagnoseClient;->access$100(Lio/github/ybshayu/ns/binder/DiagnoseClient;)Lio/github/ybshayu/ns/binder/DiagnoseClient$Listener;

    move-result-object v3

    invoke-interface {v3, v0, v2}, Lio/github/ybshayu/ns/binder/DiagnoseClient$Listener;->onDiagKey(IZ)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 201
    return v1

    .line 205
    :cond_3
    goto :goto_2

    .line 203
    :catchall_1
    move-exception v0

    .line 204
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

    const-string v1, "DiagnoseClient"

    invoke-static {v1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 206
    :goto_2
    invoke-super {p0, p1, p2, p3, p4}, Landroid/os/Binder;->onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result p1

    return p1
.end method
