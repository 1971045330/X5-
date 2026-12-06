.class final Lio/github/ybshayu/ns/binder/AirClient$CallbackStub;
.super Landroid/os/Binder;
.source "AirClient.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lio/github/ybshayu/ns/binder/AirClient;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "CallbackStub"
.end annotation


# instance fields
.field final synthetic this$0:Lio/github/ybshayu/ns/binder/AirClient;


# direct methods
.method constructor <init>(Lio/github/ybshayu/ns/binder/AirClient;)V
    .locals 1

    .line 328
    iput-object p1, p0, Lio/github/ybshayu/ns/binder/AirClient$CallbackStub;->this$0:Lio/github/ybshayu/ns/binder/AirClient;

    invoke-direct {p0}, Landroid/os/Binder;-><init>()V

    .line 329
    const/4 p1, 0x0

    const-string v0, "com.hsae.autosdk.air.IAirCallback"

    invoke-virtual {p0, p1, v0}, Lio/github/ybshayu/ns/binder/AirClient$CallbackStub;->attachInterface(Landroid/os/IInterface;Ljava/lang/String;)V

    .line 330
    return-void
.end method

.method private dispatch(ILandroid/os/Parcel;)V
    .locals 2

    .line 357
    const/4 v0, 0x1

    const/4 v1, 0x0

    packed-switch p1, :pswitch_data_0

    :pswitch_0
    goto/16 :goto_b

    .line 399
    :pswitch_1
    iget-object p1, p0, Lio/github/ybshayu/ns/binder/AirClient$CallbackStub;->this$0:Lio/github/ybshayu/ns/binder/AirClient;

    invoke-static {p1}, Lio/github/ybshayu/ns/binder/AirClient;->access$000(Lio/github/ybshayu/ns/binder/AirClient;)Lio/github/ybshayu/ns/binder/AirClient$AirData;

    move-result-object p1

    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p2

    if-eqz p2, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    iput-boolean v0, p1, Lio/github/ybshayu/ns/binder/AirClient$AirData;->auto:Z

    .line 400
    goto/16 :goto_b

    .line 402
    :pswitch_2
    iget-object p1, p0, Lio/github/ybshayu/ns/binder/AirClient$CallbackStub;->this$0:Lio/github/ybshayu/ns/binder/AirClient;

    invoke-static {p1}, Lio/github/ybshayu/ns/binder/AirClient;->access$000(Lio/github/ybshayu/ns/binder/AirClient;)Lio/github/ybshayu/ns/binder/AirClient$AirData;

    move-result-object p1

    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p2

    if-eqz p2, :cond_1

    goto :goto_1

    :cond_1
    const/4 v0, 0x0

    :goto_1
    iput-boolean v0, p1, Lio/github/ybshayu/ns/binder/AirClient$AirData;->connected:Z

    .line 403
    goto/16 :goto_b

    .line 396
    :pswitch_3
    iget-object p1, p0, Lio/github/ybshayu/ns/binder/AirClient$CallbackStub;->this$0:Lio/github/ybshayu/ns/binder/AirClient;

    invoke-static {p1}, Lio/github/ybshayu/ns/binder/AirClient;->access$000(Lio/github/ybshayu/ns/binder/AirClient;)Lio/github/ybshayu/ns/binder/AirClient$AirData;

    move-result-object p1

    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p2

    iput p2, p1, Lio/github/ybshayu/ns/binder/AirClient$AirData;->rightTemp:I

    .line 397
    goto/16 :goto_b

    .line 393
    :pswitch_4
    iget-object p1, p0, Lio/github/ybshayu/ns/binder/AirClient$CallbackStub;->this$0:Lio/github/ybshayu/ns/binder/AirClient;

    invoke-static {p1}, Lio/github/ybshayu/ns/binder/AirClient;->access$000(Lio/github/ybshayu/ns/binder/AirClient;)Lio/github/ybshayu/ns/binder/AirClient$AirData;

    move-result-object p1

    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p2

    iput p2, p1, Lio/github/ybshayu/ns/binder/AirClient$AirData;->leftTemp:I

    .line 394
    goto/16 :goto_b

    .line 389
    :pswitch_5
    iget-object p1, p0, Lio/github/ybshayu/ns/binder/AirClient$CallbackStub;->this$0:Lio/github/ybshayu/ns/binder/AirClient;

    invoke-static {p1}, Lio/github/ybshayu/ns/binder/AirClient;->access$000(Lio/github/ybshayu/ns/binder/AirClient;)Lio/github/ybshayu/ns/binder/AirClient$AirData;

    move-result-object p1

    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p2

    iput p2, p1, Lio/github/ybshayu/ns/binder/AirClient$AirData;->windSpeed:I

    .line 390
    iget-object p1, p0, Lio/github/ybshayu/ns/binder/AirClient$CallbackStub;->this$0:Lio/github/ybshayu/ns/binder/AirClient;

    invoke-static {p1}, Lio/github/ybshayu/ns/binder/AirClient;->access$000(Lio/github/ybshayu/ns/binder/AirClient;)Lio/github/ybshayu/ns/binder/AirClient$AirData;

    move-result-object p1

    iget-object p2, p0, Lio/github/ybshayu/ns/binder/AirClient$CallbackStub;->this$0:Lio/github/ybshayu/ns/binder/AirClient;

    invoke-static {p2}, Lio/github/ybshayu/ns/binder/AirClient;->access$000(Lio/github/ybshayu/ns/binder/AirClient;)Lio/github/ybshayu/ns/binder/AirClient$AirData;

    move-result-object p2

    iget p2, p2, Lio/github/ybshayu/ns/binder/AirClient$AirData;->windSpeed:I

    if-lez p2, :cond_2

    goto :goto_2

    :cond_2
    const/4 v0, 0x0

    :goto_2
    iput-boolean v0, p1, Lio/github/ybshayu/ns/binder/AirClient$AirData;->onOff:Z

    .line 391
    goto/16 :goto_b

    .line 386
    :pswitch_6
    iget-object p1, p0, Lio/github/ybshayu/ns/binder/AirClient$CallbackStub;->this$0:Lio/github/ybshayu/ns/binder/AirClient;

    invoke-static {p1}, Lio/github/ybshayu/ns/binder/AirClient;->access$000(Lio/github/ybshayu/ns/binder/AirClient;)Lio/github/ybshayu/ns/binder/AirClient$AirData;

    move-result-object p1

    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p2

    if-eqz p2, :cond_3

    goto :goto_3

    :cond_3
    const/4 v0, 0x0

    :goto_3
    iput-boolean v0, p1, Lio/github/ybshayu/ns/binder/AirClient$AirData;->onOff:Z

    .line 387
    goto/16 :goto_b

    .line 383
    :pswitch_7
    iget-object p1, p0, Lio/github/ybshayu/ns/binder/AirClient$CallbackStub;->this$0:Lio/github/ybshayu/ns/binder/AirClient;

    invoke-static {p1}, Lio/github/ybshayu/ns/binder/AirClient;->access$000(Lio/github/ybshayu/ns/binder/AirClient;)Lio/github/ybshayu/ns/binder/AirClient$AirData;

    move-result-object p1

    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p2

    if-eqz p2, :cond_4

    goto :goto_4

    :cond_4
    const/4 v0, 0x0

    :goto_4
    iput-boolean v0, p1, Lio/github/ybshayu/ns/binder/AirClient$AirData;->rearDefrost:Z

    .line 384
    goto/16 :goto_b

    .line 380
    :pswitch_8
    iget-object p1, p0, Lio/github/ybshayu/ns/binder/AirClient$CallbackStub;->this$0:Lio/github/ybshayu/ns/binder/AirClient;

    invoke-static {p1}, Lio/github/ybshayu/ns/binder/AirClient;->access$000(Lio/github/ybshayu/ns/binder/AirClient;)Lio/github/ybshayu/ns/binder/AirClient$AirData;

    move-result-object p1

    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p2

    if-eqz p2, :cond_5

    goto :goto_5

    :cond_5
    const/4 v0, 0x0

    :goto_5
    iput-boolean v0, p1, Lio/github/ybshayu/ns/binder/AirClient$AirData;->frontDefrost:Z

    .line 381
    goto/16 :goto_b

    .line 377
    :pswitch_9
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    .line 378
    goto :goto_b

    .line 374
    :pswitch_a
    iget-object p1, p0, Lio/github/ybshayu/ns/binder/AirClient$CallbackStub;->this$0:Lio/github/ybshayu/ns/binder/AirClient;

    invoke-static {p1}, Lio/github/ybshayu/ns/binder/AirClient;->access$000(Lio/github/ybshayu/ns/binder/AirClient;)Lio/github/ybshayu/ns/binder/AirClient$AirData;

    move-result-object p1

    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p2

    iput p2, p1, Lio/github/ybshayu/ns/binder/AirClient$AirData;->mode:I

    .line 375
    goto :goto_b

    .line 371
    :pswitch_b
    iget-object p1, p0, Lio/github/ybshayu/ns/binder/AirClient$CallbackStub;->this$0:Lio/github/ybshayu/ns/binder/AirClient;

    invoke-static {p1}, Lio/github/ybshayu/ns/binder/AirClient;->access$000(Lio/github/ybshayu/ns/binder/AirClient;)Lio/github/ybshayu/ns/binder/AirClient$AirData;

    move-result-object p1

    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p2

    if-eqz p2, :cond_6

    goto :goto_6

    :cond_6
    const/4 v0, 0x0

    :goto_6
    iput-boolean v0, p1, Lio/github/ybshayu/ns/binder/AirClient$AirData;->dual:Z

    .line 372
    goto :goto_b

    .line 368
    :pswitch_c
    iget-object p1, p0, Lio/github/ybshayu/ns/binder/AirClient$CallbackStub;->this$0:Lio/github/ybshayu/ns/binder/AirClient;

    invoke-static {p1}, Lio/github/ybshayu/ns/binder/AirClient;->access$000(Lio/github/ybshayu/ns/binder/AirClient;)Lio/github/ybshayu/ns/binder/AirClient$AirData;

    move-result-object p1

    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p2

    if-eqz p2, :cond_7

    goto :goto_7

    :cond_7
    const/4 v0, 0x0

    :goto_7
    iput-boolean v0, p1, Lio/github/ybshayu/ns/binder/AirClient$AirData;->outerCirculation:Z

    .line 369
    goto :goto_b

    .line 365
    :pswitch_d
    iget-object p1, p0, Lio/github/ybshayu/ns/binder/AirClient$CallbackStub;->this$0:Lio/github/ybshayu/ns/binder/AirClient;

    invoke-static {p1}, Lio/github/ybshayu/ns/binder/AirClient;->access$000(Lio/github/ybshayu/ns/binder/AirClient;)Lio/github/ybshayu/ns/binder/AirClient$AirData;

    move-result-object p1

    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p2

    if-eqz p2, :cond_8

    goto :goto_8

    :cond_8
    const/4 v0, 0x0

    :goto_8
    iput-boolean v0, p1, Lio/github/ybshayu/ns/binder/AirClient$AirData;->internalRecycle:Z

    .line 366
    goto :goto_b

    .line 359
    :pswitch_e
    iget-object p1, p0, Lio/github/ybshayu/ns/binder/AirClient$CallbackStub;->this$0:Lio/github/ybshayu/ns/binder/AirClient;

    invoke-static {p1}, Lio/github/ybshayu/ns/binder/AirClient;->access$000(Lio/github/ybshayu/ns/binder/AirClient;)Lio/github/ybshayu/ns/binder/AirClient$AirData;

    move-result-object p1

    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p2

    if-eqz p2, :cond_9

    goto :goto_9

    :cond_9
    const/4 v0, 0x0

    :goto_9
    iput-boolean v0, p1, Lio/github/ybshayu/ns/binder/AirClient$AirData;->ac:Z

    .line 360
    goto :goto_b

    .line 362
    :pswitch_f
    iget-object p1, p0, Lio/github/ybshayu/ns/binder/AirClient$CallbackStub;->this$0:Lio/github/ybshayu/ns/binder/AirClient;

    invoke-static {p1}, Lio/github/ybshayu/ns/binder/AirClient;->access$000(Lio/github/ybshayu/ns/binder/AirClient;)Lio/github/ybshayu/ns/binder/AirClient$AirData;

    move-result-object p1

    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p2

    if-eqz p2, :cond_a

    goto :goto_a

    :cond_a
    const/4 v0, 0x0

    :goto_a
    iput-boolean v0, p1, Lio/github/ybshayu/ns/binder/AirClient$AirData;->maxAc:Z

    .line 363
    nop

    .line 407
    :goto_b
    iget-object p1, p0, Lio/github/ybshayu/ns/binder/AirClient$CallbackStub;->this$0:Lio/github/ybshayu/ns/binder/AirClient;

    invoke-static {p1}, Lio/github/ybshayu/ns/binder/AirClient;->access$100(Lio/github/ybshayu/ns/binder/AirClient;)Lio/github/ybshayu/ns/binder/AirClient$Callback;

    move-result-object p1

    if-eqz p1, :cond_b

    iget-object p1, p0, Lio/github/ybshayu/ns/binder/AirClient$CallbackStub;->this$0:Lio/github/ybshayu/ns/binder/AirClient;

    invoke-static {p1}, Lio/github/ybshayu/ns/binder/AirClient;->access$100(Lio/github/ybshayu/ns/binder/AirClient;)Lio/github/ybshayu/ns/binder/AirClient$Callback;

    move-result-object p1

    iget-object p2, p0, Lio/github/ybshayu/ns/binder/AirClient$CallbackStub;->this$0:Lio/github/ybshayu/ns/binder/AirClient;

    invoke-static {p2}, Lio/github/ybshayu/ns/binder/AirClient;->access$000(Lio/github/ybshayu/ns/binder/AirClient;)Lio/github/ybshayu/ns/binder/AirClient$AirData;

    move-result-object p2

    invoke-interface {p1, p2}, Lio/github/ybshayu/ns/binder/AirClient$Callback;->onAirData(Lio/github/ybshayu/ns/binder/AirClient$AirData;)V

    .line 408
    :cond_b
    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_f
        :pswitch_e
        :pswitch_d
        :pswitch_c
        :pswitch_b
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_0
        :pswitch_0
        :pswitch_2
        :pswitch_1
    .end packed-switch
.end method


# virtual methods
.method protected onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 335
    const/4 v0, 0x1

    if-lt p1, v0, :cond_1

    const/16 v1, 0x11

    if-gt p1, v1, :cond_1

    .line 337
    :try_start_0
    const-string p4, "com.hsae.autosdk.air.IAirCallback"

    invoke-virtual {p2, p4}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 339
    goto :goto_0

    .line 338
    :catchall_0
    move-exception p4

    .line 341
    :goto_0
    :try_start_1
    invoke-direct {p0, p1, p2}, Lio/github/ybshayu/ns/binder/AirClient$CallbackStub;->dispatch(ILandroid/os/Parcel;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 344
    goto :goto_1

    .line 342
    :catchall_1
    move-exception p2

    .line 343
    new-instance p4, Ljava/lang/StringBuilder;

    invoke-direct {p4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "dispatch error code="

    invoke-virtual {p4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p4, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " "

    invoke-virtual {p4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p4, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "AirClient"

    invoke-static {p2, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 345
    :goto_1
    if-eqz p3, :cond_0

    .line 347
    :try_start_2
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    .line 349
    goto :goto_2

    .line 348
    :catchall_2
    move-exception p1

    .line 351
    :cond_0
    :goto_2
    return v0

    .line 353
    :cond_1
    invoke-super {p0, p1, p2, p3, p4}, Landroid/os/Binder;->onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result p1

    return p1
.end method
