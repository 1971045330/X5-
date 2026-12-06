.class final Lio/github/ybshayu/ns/binder/UsbMusicClient$CbStub;
.super Landroid/os/Binder;
.source "UsbMusicClient.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lio/github/ybshayu/ns/binder/UsbMusicClient;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "CbStub"
.end annotation


# instance fields
.field final synthetic this$0:Lio/github/ybshayu/ns/binder/UsbMusicClient;


# direct methods
.method constructor <init>(Lio/github/ybshayu/ns/binder/UsbMusicClient;)V
    .locals 1

    .line 348
    iput-object p1, p0, Lio/github/ybshayu/ns/binder/UsbMusicClient$CbStub;->this$0:Lio/github/ybshayu/ns/binder/UsbMusicClient;

    invoke-direct {p0}, Landroid/os/Binder;-><init>()V

    .line 349
    const/4 p1, 0x0

    const-string v0, "com.hsae.autosdk.usb.music.IUsbMusicListener"

    invoke-virtual {p0, p1, v0}, Lio/github/ybshayu/ns/binder/UsbMusicClient$CbStub;->attachInterface(Landroid/os/IInterface;Ljava/lang/String;)V

    .line 350
    return-void
.end method


# virtual methods
.method protected onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z
    .locals 11
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 356
    :try_start_0
    const-string p4, "com.hsae.autosdk.usb.music.IUsbMusicListener"

    invoke-virtual {p2, p4}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 358
    goto :goto_0

    .line 357
    :catchall_0
    move-exception p4

    .line 360
    :goto_0
    const/4 p4, 0x2

    const/4 v0, 0x1

    if-eq p1, p4, :cond_9

    const/4 p4, 0x3

    const-wide/16 v1, 0x0

    if-eq p1, p4, :cond_7

    const/4 p4, 0x5

    if-eq p1, p4, :cond_2

    const/4 p4, 0x7

    if-eq p1, p4, :cond_0

    goto/16 :goto_2

    .line 399
    :cond_0
    :try_start_1
    iget-object p4, p0, Lio/github/ybshayu/ns/binder/UsbMusicClient$CbStub;->this$0:Lio/github/ybshayu/ns/binder/UsbMusicClient;

    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p2

    if-eqz p2, :cond_1

    const/4 p2, 0x1

    goto :goto_1

    :cond_1
    const/4 p2, 0x0

    :goto_1
    invoke-static {p4, p2}, Lio/github/ybshayu/ns/binder/UsbMusicClient;->access$802(Lio/github/ybshayu/ns/binder/UsbMusicClient;Z)Z

    .line 400
    goto/16 :goto_2

    .line 382
    :cond_2
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p4

    if-nez p4, :cond_3

    goto/16 :goto_2

    .line 383
    :cond_3
    invoke-virtual {p2}, Landroid/os/Parcel;->readLong()J

    .line 384
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object p4

    .line 385
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v3

    .line 386
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v4

    .line 388
    const-class v5, Landroid/graphics/Bitmap;

    invoke-virtual {v5}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v5

    invoke-virtual {p2, v5}, Landroid/os/Parcel;->readParcelable(Ljava/lang/ClassLoader;)Landroid/os/Parcelable;

    .line 389
    iget-object p2, p0, Lio/github/ybshayu/ns/binder/UsbMusicClient$CbStub;->this$0:Lio/github/ybshayu/ns/binder/UsbMusicClient;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    const-string v5, ""

    if-nez p4, :cond_4

    move-object p4, v5

    :cond_4
    :try_start_2
    invoke-static {p2, p4}, Lio/github/ybshayu/ns/binder/UsbMusicClient;->access$502(Lio/github/ybshayu/ns/binder/UsbMusicClient;Ljava/lang/String;)Ljava/lang/String;

    .line 390
    iget-object p2, p0, Lio/github/ybshayu/ns/binder/UsbMusicClient$CbStub;->this$0:Lio/github/ybshayu/ns/binder/UsbMusicClient;

    if-nez v3, :cond_5

    move-object v3, v5

    :cond_5
    invoke-static {p2, v3}, Lio/github/ybshayu/ns/binder/UsbMusicClient;->access$602(Lio/github/ybshayu/ns/binder/UsbMusicClient;Ljava/lang/String;)Ljava/lang/String;

    .line 391
    iget-object p2, p0, Lio/github/ybshayu/ns/binder/UsbMusicClient$CbStub;->this$0:Lio/github/ybshayu/ns/binder/UsbMusicClient;

    if-nez v4, :cond_6

    move-object v4, v5

    :cond_6
    invoke-static {p2, v4}, Lio/github/ybshayu/ns/binder/UsbMusicClient;->access$702(Lio/github/ybshayu/ns/binder/UsbMusicClient;Ljava/lang/String;)Ljava/lang/String;

    .line 392
    iget-object p2, p0, Lio/github/ybshayu/ns/binder/UsbMusicClient$CbStub;->this$0:Lio/github/ybshayu/ns/binder/UsbMusicClient;

    invoke-static {p2, v1, v2}, Lio/github/ybshayu/ns/binder/UsbMusicClient;->access$302(Lio/github/ybshayu/ns/binder/UsbMusicClient;J)J

    .line 393
    iget-object p2, p0, Lio/github/ybshayu/ns/binder/UsbMusicClient$CbStub;->this$0:Lio/github/ybshayu/ns/binder/UsbMusicClient;

    invoke-static {p2, v1, v2}, Lio/github/ybshayu/ns/binder/UsbMusicClient;->access$002(Lio/github/ybshayu/ns/binder/UsbMusicClient;J)J

    .line 394
    iget-object p2, p0, Lio/github/ybshayu/ns/binder/UsbMusicClient$CbStub;->this$0:Lio/github/ybshayu/ns/binder/UsbMusicClient;

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v1

    invoke-static {p2, v1, v2}, Lio/github/ybshayu/ns/binder/UsbMusicClient;->access$102(Lio/github/ybshayu/ns/binder/UsbMusicClient;J)J

    .line 395
    iget-object p2, p0, Lio/github/ybshayu/ns/binder/UsbMusicClient$CbStub;->this$0:Lio/github/ybshayu/ns/binder/UsbMusicClient;

    invoke-static {p2, v0}, Lio/github/ybshayu/ns/binder/UsbMusicClient;->access$202(Lio/github/ybshayu/ns/binder/UsbMusicClient;Z)Z

    .line 396
    goto :goto_2

    .line 368
    :cond_7
    invoke-virtual {p2}, Landroid/os/Parcel;->readLong()J

    move-result-wide v3

    .line 369
    invoke-virtual {p2}, Landroid/os/Parcel;->readLong()J

    move-result-wide v5

    .line 370
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v7

    .line 371
    iget-object p2, p0, Lio/github/ybshayu/ns/binder/UsbMusicClient$CbStub;->this$0:Lio/github/ybshayu/ns/binder/UsbMusicClient;

    invoke-static {p2}, Lio/github/ybshayu/ns/binder/UsbMusicClient;->access$000(Lio/github/ybshayu/ns/binder/UsbMusicClient;)J

    move-result-wide v9

    cmp-long p2, v3, v9

    if-eqz p2, :cond_8

    .line 372
    iget-object p2, p0, Lio/github/ybshayu/ns/binder/UsbMusicClient$CbStub;->this$0:Lio/github/ybshayu/ns/binder/UsbMusicClient;

    invoke-static {p2, v3, v4}, Lio/github/ybshayu/ns/binder/UsbMusicClient;->access$002(Lio/github/ybshayu/ns/binder/UsbMusicClient;J)J

    .line 373
    iget-object p2, p0, Lio/github/ybshayu/ns/binder/UsbMusicClient$CbStub;->this$0:Lio/github/ybshayu/ns/binder/UsbMusicClient;

    invoke-static {p2, v7, v8}, Lio/github/ybshayu/ns/binder/UsbMusicClient;->access$102(Lio/github/ybshayu/ns/binder/UsbMusicClient;J)J

    .line 374
    iget-object p2, p0, Lio/github/ybshayu/ns/binder/UsbMusicClient$CbStub;->this$0:Lio/github/ybshayu/ns/binder/UsbMusicClient;

    invoke-static {p2, v0}, Lio/github/ybshayu/ns/binder/UsbMusicClient;->access$202(Lio/github/ybshayu/ns/binder/UsbMusicClient;Z)Z

    .line 376
    :cond_8
    iget-object p2, p0, Lio/github/ybshayu/ns/binder/UsbMusicClient$CbStub;->this$0:Lio/github/ybshayu/ns/binder/UsbMusicClient;

    invoke-static {p2, v3, v4}, Lio/github/ybshayu/ns/binder/UsbMusicClient;->access$302(Lio/github/ybshayu/ns/binder/UsbMusicClient;J)J

    .line 377
    cmp-long p2, v5, v1

    if-lez p2, :cond_a

    iget-object p2, p0, Lio/github/ybshayu/ns/binder/UsbMusicClient$CbStub;->this$0:Lio/github/ybshayu/ns/binder/UsbMusicClient;

    invoke-static {p2, v5, v6}, Lio/github/ybshayu/ns/binder/UsbMusicClient;->access$402(Lio/github/ybshayu/ns/binder/UsbMusicClient;J)J

    goto :goto_2

    .line 363
    :cond_9
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 364
    nop

    .line 407
    :cond_a
    :goto_2
    goto :goto_3

    .line 405
    :catchall_1
    move-exception p2

    .line 406
    new-instance p4, Ljava/lang/StringBuilder;

    invoke-direct {p4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "callback parse failed code="

    invoke-virtual {p4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p4, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " : "

    invoke-virtual {p4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p4, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "UsbMusicClient"

    invoke-static {p2, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 408
    :goto_3
    if-eqz p3, :cond_b

    .line 410
    :try_start_3
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    .line 412
    goto :goto_4

    .line 411
    :catchall_2
    move-exception p1

    .line 414
    :cond_b
    :goto_4
    return v0
.end method
