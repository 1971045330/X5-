.class final Lio/github/ybshayu/ns/binder/RadioClient$StateStub;
.super Landroid/os/Binder;
.source "RadioClient.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lio/github/ybshayu/ns/binder/RadioClient;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "StateStub"
.end annotation


# instance fields
.field final synthetic this$0:Lio/github/ybshayu/ns/binder/RadioClient;


# direct methods
.method constructor <init>(Lio/github/ybshayu/ns/binder/RadioClient;)V
    .locals 1

    .line 363
    iput-object p1, p0, Lio/github/ybshayu/ns/binder/RadioClient$StateStub;->this$0:Lio/github/ybshayu/ns/binder/RadioClient;

    invoke-direct {p0}, Landroid/os/Binder;-><init>()V

    .line 364
    const/4 p1, 0x0

    const-string v0, "com.hsae.autosdk.radio.IRadioStateListener"

    invoke-virtual {p0, p1, v0}, Lio/github/ybshayu/ns/binder/RadioClient$StateStub;->attachInterface(Landroid/os/IInterface;Ljava/lang/String;)V

    .line 365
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

    .line 371
    :try_start_0
    const-string p3, "com.hsae.autosdk.radio.IRadioStateListener"

    invoke-virtual {p2, p3}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 373
    goto :goto_0

    .line 372
    :catchall_0
    move-exception p3

    .line 375
    :goto_0
    const/4 p3, 0x1

    if-ne p1, p3, :cond_0

    .line 376
    :try_start_1
    invoke-static {p2}, Lio/github/ybshayu/ns/binder/RadioClient;->access$000(Landroid/os/Parcel;)Lio/github/ybshayu/ns/binder/RadioClient$RadioInfo;

    move-result-object p2

    .line 377
    if-eqz p2, :cond_1

    iget-object v0, p0, Lio/github/ybshayu/ns/binder/RadioClient$StateStub;->this$0:Lio/github/ybshayu/ns/binder/RadioClient;

    iget v1, p2, Lio/github/ybshayu/ns/binder/RadioClient$RadioInfo;->band:I

    iget-wide v2, p2, Lio/github/ybshayu/ns/binder/RadioClient$RadioInfo;->freq:D

    iget-boolean v4, p2, Lio/github/ybshayu/ns/binder/RadioClient$RadioInfo;->stereo:Z

    iget-wide v5, p2, Lio/github/ybshayu/ns/binder/RadioClient$RadioInfo;->index:J

    iget-object v7, p2, Lio/github/ybshayu/ns/binder/RadioClient$RadioInfo;->name:Ljava/lang/String;

    invoke-static/range {v0 .. v7}, Lio/github/ybshayu/ns/binder/RadioClient;->access$100(Lio/github/ybshayu/ns/binder/RadioClient;IDZJLjava/lang/String;)V

    goto :goto_2

    .line 385
    :catchall_1
    move-exception p2

    goto :goto_1

    .line 378
    :cond_0
    const/4 p4, 0x2

    if-ne p1, p4, :cond_1

    .line 379
    invoke-static {p2}, Lio/github/ybshayu/ns/binder/RadioClient;->access$000(Landroid/os/Parcel;)Lio/github/ybshayu/ns/binder/RadioClient$RadioInfo;

    move-result-object p4

    .line 380
    if-eqz p4, :cond_2

    .line 381
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    .line 382
    iget-object v0, p0, Lio/github/ybshayu/ns/binder/RadioClient$StateStub;->this$0:Lio/github/ybshayu/ns/binder/RadioClient;

    iget v1, p4, Lio/github/ybshayu/ns/binder/RadioClient$RadioInfo;->band:I

    iget-wide v2, p4, Lio/github/ybshayu/ns/binder/RadioClient$RadioInfo;->freq:D

    iget-boolean v4, p4, Lio/github/ybshayu/ns/binder/RadioClient$RadioInfo;->stereo:Z

    iget-wide v5, p4, Lio/github/ybshayu/ns/binder/RadioClient$RadioInfo;->index:J

    iget-object v7, p4, Lio/github/ybshayu/ns/binder/RadioClient$RadioInfo;->name:Ljava/lang/String;

    invoke-static/range {v0 .. v7}, Lio/github/ybshayu/ns/binder/RadioClient;->access$100(Lio/github/ybshayu/ns/binder/RadioClient;IDZJLjava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_3

    .line 386
    :goto_1
    new-instance p4, Ljava/lang/StringBuilder;

    invoke-direct {p4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "state callback parse failed code="

    invoke-virtual {p4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p4, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " : "

    invoke-virtual {p4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p4, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "RadioClient"

    invoke-static {p2, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_4

    .line 378
    :cond_1
    :goto_2
    nop

    .line 387
    :cond_2
    :goto_3
    nop

    .line 388
    :goto_4
    return p3
.end method
