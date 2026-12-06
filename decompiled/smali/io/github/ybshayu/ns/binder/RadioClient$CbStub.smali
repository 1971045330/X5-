.class final Lio/github/ybshayu/ns/binder/RadioClient$CbStub;
.super Landroid/os/Binder;
.source "RadioClient.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lio/github/ybshayu/ns/binder/RadioClient;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "CbStub"
.end annotation


# instance fields
.field final synthetic this$0:Lio/github/ybshayu/ns/binder/RadioClient;


# direct methods
.method constructor <init>(Lio/github/ybshayu/ns/binder/RadioClient;)V
    .locals 1

    .line 397
    iput-object p1, p0, Lio/github/ybshayu/ns/binder/RadioClient$CbStub;->this$0:Lio/github/ybshayu/ns/binder/RadioClient;

    invoke-direct {p0}, Landroid/os/Binder;-><init>()V

    .line 398
    const/4 p1, 0x0

    const-string v0, "com.hsae.autosdk.radio.IRadioCallback"

    invoke-virtual {p0, p1, v0}, Lio/github/ybshayu/ns/binder/RadioClient$CbStub;->attachInterface(Landroid/os/IInterface;Ljava/lang/String;)V

    .line 399
    return-void
.end method


# virtual methods
.method protected onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z
    .locals 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 405
    :try_start_0
    const-string p3, "com.hsae.autosdk.radio.IRadioCallback"

    invoke-virtual {p2, p3}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 407
    goto :goto_0

    .line 406
    :catchall_0
    move-exception p3

    .line 409
    :goto_0
    const/4 p3, 0x1

    if-ne p1, p3, :cond_1

    .line 410
    :try_start_1
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 411
    invoke-virtual {p2}, Landroid/os/Parcel;->readDouble()D

    move-result-wide v2

    .line 412
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p4

    if-eqz p4, :cond_0

    const/4 v4, 0x1

    goto :goto_1

    :cond_0
    const/4 p4, 0x0

    const/4 v4, 0x0

    .line 413
    :goto_1
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    .line 414
    iget-object v0, p0, Lio/github/ybshayu/ns/binder/RadioClient$CbStub;->this$0:Lio/github/ybshayu/ns/binder/RadioClient;

    const-wide/16 v5, -0x1

    const/4 v7, 0x0

    invoke-static/range {v0 .. v7}, Lio/github/ybshayu/ns/binder/RadioClient;->access$100(Lio/github/ybshayu/ns/binder/RadioClient;IDZJLjava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_2

    .line 417
    :catchall_1
    move-exception p2

    .line 418
    new-instance p4, Ljava/lang/StringBuilder;

    invoke-direct {p4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "radio callback parse failed code="

    invoke-virtual {p4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p4, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " : "

    invoke-virtual {p4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p4, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "RadioClient"

    invoke-static {p2, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_3

    .line 419
    :cond_1
    :goto_2
    nop

    .line 420
    :goto_3
    return p3
.end method
