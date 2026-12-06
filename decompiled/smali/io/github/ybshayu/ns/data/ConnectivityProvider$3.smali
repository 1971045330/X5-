.class Lio/github/ybshayu/ns/data/ConnectivityProvider$3;
.super Ljava/lang/Object;
.source "ConnectivityProvider.java"

# interfaces
.implements Landroid/bluetooth/BluetoothProfile$ServiceListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/github/ybshayu/ns/data/ConnectivityProvider;->start()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lio/github/ybshayu/ns/data/ConnectivityProvider;


# direct methods
.method constructor <init>(Lio/github/ybshayu/ns/data/ConnectivityProvider;)V
    .locals 0

    .line 91
    iput-object p1, p0, Lio/github/ybshayu/ns/data/ConnectivityProvider$3;->this$0:Lio/github/ybshayu/ns/data/ConnectivityProvider;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onServiceConnected(ILandroid/bluetooth/BluetoothProfile;)V
    .locals 0

    .line 94
    iget-object p1, p0, Lio/github/ybshayu/ns/data/ConnectivityProvider$3;->this$0:Lio/github/ybshayu/ns/data/ConnectivityProvider;

    check-cast p2, Landroid/bluetooth/BluetoothA2dp;

    invoke-static {p1, p2}, Lio/github/ybshayu/ns/data/ConnectivityProvider;->access$302(Lio/github/ybshayu/ns/data/ConnectivityProvider;Landroid/bluetooth/BluetoothA2dp;)Landroid/bluetooth/BluetoothA2dp;

    .line 95
    iget-object p1, p0, Lio/github/ybshayu/ns/data/ConnectivityProvider$3;->this$0:Lio/github/ybshayu/ns/data/ConnectivityProvider;

    invoke-static {p1}, Lio/github/ybshayu/ns/data/ConnectivityProvider;->access$200(Lio/github/ybshayu/ns/data/ConnectivityProvider;)V

    .line 96
    return-void
.end method

.method public onServiceDisconnected(I)V
    .locals 1

    .line 100
    iget-object p1, p0, Lio/github/ybshayu/ns/data/ConnectivityProvider$3;->this$0:Lio/github/ybshayu/ns/data/ConnectivityProvider;

    const/4 v0, 0x0

    invoke-static {p1, v0}, Lio/github/ybshayu/ns/data/ConnectivityProvider;->access$302(Lio/github/ybshayu/ns/data/ConnectivityProvider;Landroid/bluetooth/BluetoothA2dp;)Landroid/bluetooth/BluetoothA2dp;

    .line 101
    return-void
.end method
