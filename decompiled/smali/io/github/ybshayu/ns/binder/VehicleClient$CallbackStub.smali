.class final Lio/github/ybshayu/ns/binder/VehicleClient$CallbackStub;
.super Landroid/os/Binder;
.source "VehicleClient.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lio/github/ybshayu/ns/binder/VehicleClient;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "CallbackStub"
.end annotation


# instance fields
.field final synthetic this$0:Lio/github/ybshayu/ns/binder/VehicleClient;


# direct methods
.method constructor <init>(Lio/github/ybshayu/ns/binder/VehicleClient;)V
    .locals 1

    .line 300
    iput-object p1, p0, Lio/github/ybshayu/ns/binder/VehicleClient$CallbackStub;->this$0:Lio/github/ybshayu/ns/binder/VehicleClient;

    invoke-direct {p0}, Landroid/os/Binder;-><init>()V

    .line 301
    const/4 p1, 0x0

    const-string v0, "com.hsae.autosdk.vehicle.IVehicleCallback"

    invoke-virtual {p0, p1, v0}, Lio/github/ybshayu/ns/binder/VehicleClient$CallbackStub;->attachInterface(Landroid/os/IInterface;Ljava/lang/String;)V

    .line 302
    return-void
.end method

.method private dispatch(ILandroid/os/Parcel;)V
    .locals 5

    .line 330
    iget-object v0, p0, Lio/github/ybshayu/ns/binder/VehicleClient$CallbackStub;->this$0:Lio/github/ybshayu/ns/binder/VehicleClient;

    iget-object v0, v0, Lio/github/ybshayu/ns/binder/VehicleClient;->seenCodes:Ljava/util/Set;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 331
    const/4 v0, 0x0

    const/4 v1, 0x1

    packed-switch p1, :pswitch_data_0

    :pswitch_0
    goto/16 :goto_5

    .line 385
    :pswitch_1
    iget-object p1, p0, Lio/github/ybshayu/ns/binder/VehicleClient$CallbackStub;->this$0:Lio/github/ybshayu/ns/binder/VehicleClient;

    invoke-static {p1}, Lio/github/ybshayu/ns/binder/VehicleClient;->access$000(Lio/github/ybshayu/ns/binder/VehicleClient;)Lio/github/ybshayu/ns/binder/VehicleClient$VehicleData;

    move-result-object p1

    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p2

    if-eqz p2, :cond_0

    const/4 v0, 0x1

    :cond_0
    iput-boolean v0, p1, Lio/github/ybshayu/ns/binder/VehicleClient$VehicleData;->acc:Z

    .line 386
    goto/16 :goto_5

    .line 404
    :pswitch_2
    iget-object p1, p0, Lio/github/ybshayu/ns/binder/VehicleClient$CallbackStub;->this$0:Lio/github/ybshayu/ns/binder/VehicleClient;

    invoke-static {p1}, Lio/github/ybshayu/ns/binder/VehicleClient;->access$000(Lio/github/ybshayu/ns/binder/VehicleClient;)Lio/github/ybshayu/ns/binder/VehicleClient$VehicleData;

    move-result-object p1

    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p2

    if-eqz p2, :cond_1

    const/4 v0, 0x1

    :cond_1
    iput-boolean v0, p1, Lio/github/ybshayu/ns/binder/VehicleClient$VehicleData;->keyLeaveCar:Z

    .line 405
    goto/16 :goto_5

    .line 357
    :pswitch_3
    iget-object p1, p0, Lio/github/ybshayu/ns/binder/VehicleClient$CallbackStub;->this$0:Lio/github/ybshayu/ns/binder/VehicleClient;

    invoke-static {p1}, Lio/github/ybshayu/ns/binder/VehicleClient;->access$000(Lio/github/ybshayu/ns/binder/VehicleClient;)Lio/github/ybshayu/ns/binder/VehicleClient$VehicleData;

    move-result-object p1

    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p2

    iput p2, p1, Lio/github/ybshayu/ns/binder/VehicleClient$VehicleData;->parkState:I

    .line 358
    goto/16 :goto_5

    .line 395
    :pswitch_4
    const/4 p1, 0x5

    new-array v2, p1, [Z

    .line 396
    const/4 v3, 0x0

    :goto_0
    if-ge v3, p1, :cond_3

    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v4

    if-eqz v4, :cond_2

    const/4 v4, 0x1

    goto :goto_1

    :cond_2
    const/4 v4, 0x0

    :goto_1
    aput-boolean v4, v2, v3

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 397
    :cond_3
    iget-object p1, p0, Lio/github/ybshayu/ns/binder/VehicleClient$CallbackStub;->this$0:Lio/github/ybshayu/ns/binder/VehicleClient;

    invoke-static {p1}, Lio/github/ybshayu/ns/binder/VehicleClient;->access$000(Lio/github/ybshayu/ns/binder/VehicleClient;)Lio/github/ybshayu/ns/binder/VehicleClient$VehicleData;

    move-result-object p1

    iput-object v2, p1, Lio/github/ybshayu/ns/binder/VehicleClient$VehicleData;->doors:[Z

    .line 398
    goto/16 :goto_5

    .line 378
    :pswitch_5
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    .line 379
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    .line 380
    goto/16 :goto_5

    .line 382
    :pswitch_6
    iget-object p1, p0, Lio/github/ybshayu/ns/binder/VehicleClient$CallbackStub;->this$0:Lio/github/ybshayu/ns/binder/VehicleClient;

    invoke-static {p1}, Lio/github/ybshayu/ns/binder/VehicleClient;->access$000(Lio/github/ybshayu/ns/binder/VehicleClient;)Lio/github/ybshayu/ns/binder/VehicleClient$VehicleData;

    move-result-object p1

    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p2

    if-eqz p2, :cond_4

    const/4 v0, 0x1

    :cond_4
    iput-boolean v0, p1, Lio/github/ybshayu/ns/binder/VehicleClient$VehicleData;->ign:Z

    .line 383
    goto/16 :goto_5

    .line 401
    :pswitch_7
    iget-object p1, p0, Lio/github/ybshayu/ns/binder/VehicleClient$CallbackStub;->this$0:Lio/github/ybshayu/ns/binder/VehicleClient;

    invoke-static {p1}, Lio/github/ybshayu/ns/binder/VehicleClient;->access$000(Lio/github/ybshayu/ns/binder/VehicleClient;)Lio/github/ybshayu/ns/binder/VehicleClient$VehicleData;

    move-result-object p1

    const/4 v2, 0x2

    new-array v2, v2, [I

    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v3

    aput v3, v2, v0

    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p2

    aput p2, v2, v1

    iput-object v2, p1, Lio/github/ybshayu/ns/binder/VehicleClient$VehicleData;->saftBelt:[I

    .line 402
    goto/16 :goto_5

    .line 333
    :pswitch_8
    iget-object p1, p0, Lio/github/ybshayu/ns/binder/VehicleClient$CallbackStub;->this$0:Lio/github/ybshayu/ns/binder/VehicleClient;

    invoke-static {p1}, Lio/github/ybshayu/ns/binder/VehicleClient;->access$000(Lio/github/ybshayu/ns/binder/VehicleClient;)Lio/github/ybshayu/ns/binder/VehicleClient$VehicleData;

    move-result-object p1

    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p2

    iput p2, p1, Lio/github/ybshayu/ns/binder/VehicleClient$VehicleData;->speed:I

    .line 334
    goto/16 :goto_5

    .line 351
    :pswitch_9
    iget-object p1, p0, Lio/github/ybshayu/ns/binder/VehicleClient$CallbackStub;->this$0:Lio/github/ybshayu/ns/binder/VehicleClient;

    invoke-static {p1}, Lio/github/ybshayu/ns/binder/VehicleClient;->access$000(Lio/github/ybshayu/ns/binder/VehicleClient;)Lio/github/ybshayu/ns/binder/VehicleClient$VehicleData;

    move-result-object p1

    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p2

    iput p2, p1, Lio/github/ybshayu/ns/binder/VehicleClient$VehicleData;->batteryPercent:I

    .line 352
    goto/16 :goto_5

    .line 363
    :pswitch_a
    iget-object p1, p0, Lio/github/ybshayu/ns/binder/VehicleClient$CallbackStub;->this$0:Lio/github/ybshayu/ns/binder/VehicleClient;

    invoke-static {p1}, Lio/github/ybshayu/ns/binder/VehicleClient;->access$000(Lio/github/ybshayu/ns/binder/VehicleClient;)Lio/github/ybshayu/ns/binder/VehicleClient$VehicleData;

    move-result-object p1

    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p2

    iput p2, p1, Lio/github/ybshayu/ns/binder/VehicleClient$VehicleData;->wiper:I

    .line 364
    goto/16 :goto_5

    .line 388
    :pswitch_b
    iget-object p1, p0, Lio/github/ybshayu/ns/binder/VehicleClient$CallbackStub;->this$0:Lio/github/ybshayu/ns/binder/VehicleClient;

    invoke-static {p1}, Lio/github/ybshayu/ns/binder/VehicleClient;->access$000(Lio/github/ybshayu/ns/binder/VehicleClient;)Lio/github/ybshayu/ns/binder/VehicleClient$VehicleData;

    move-result-object p1

    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v2

    if-eqz v2, :cond_5

    const/4 v2, 0x1

    goto :goto_2

    :cond_5
    const/4 v2, 0x0

    :goto_2
    iput-boolean v2, p1, Lio/github/ybshayu/ns/binder/VehicleClient$VehicleData;->beamLight:Z

    .line 389
    iget-object p1, p0, Lio/github/ybshayu/ns/binder/VehicleClient$CallbackStub;->this$0:Lio/github/ybshayu/ns/binder/VehicleClient;

    invoke-static {p1}, Lio/github/ybshayu/ns/binder/VehicleClient;->access$000(Lio/github/ybshayu/ns/binder/VehicleClient;)Lio/github/ybshayu/ns/binder/VehicleClient$VehicleData;

    move-result-object p1

    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v2

    if-eqz v2, :cond_6

    const/4 v2, 0x1

    goto :goto_3

    :cond_6
    const/4 v2, 0x0

    :goto_3
    iput-boolean v2, p1, Lio/github/ybshayu/ns/binder/VehicleClient$VehicleData;->highBeam:Z

    .line 390
    iget-object p1, p0, Lio/github/ybshayu/ns/binder/VehicleClient$CallbackStub;->this$0:Lio/github/ybshayu/ns/binder/VehicleClient;

    invoke-static {p1}, Lio/github/ybshayu/ns/binder/VehicleClient;->access$000(Lio/github/ybshayu/ns/binder/VehicleClient;)Lio/github/ybshayu/ns/binder/VehicleClient$VehicleData;

    move-result-object p1

    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v2

    if-eqz v2, :cond_7

    const/4 v2, 0x1

    goto :goto_4

    :cond_7
    const/4 v2, 0x0

    :goto_4
    iput-boolean v2, p1, Lio/github/ybshayu/ns/binder/VehicleClient$VehicleData;->rearLight:Z

    .line 391
    iget-object p1, p0, Lio/github/ybshayu/ns/binder/VehicleClient$CallbackStub;->this$0:Lio/github/ybshayu/ns/binder/VehicleClient;

    invoke-static {p1}, Lio/github/ybshayu/ns/binder/VehicleClient;->access$000(Lio/github/ybshayu/ns/binder/VehicleClient;)Lio/github/ybshayu/ns/binder/VehicleClient$VehicleData;

    move-result-object p1

    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p2

    if-eqz p2, :cond_8

    const/4 v0, 0x1

    :cond_8
    iput-boolean v0, p1, Lio/github/ybshayu/ns/binder/VehicleClient$VehicleData;->frontFog:Z

    .line 392
    iget-object p1, p0, Lio/github/ybshayu/ns/binder/VehicleClient$CallbackStub;->this$0:Lio/github/ybshayu/ns/binder/VehicleClient;

    invoke-static {p1}, Lio/github/ybshayu/ns/binder/VehicleClient;->access$000(Lio/github/ybshayu/ns/binder/VehicleClient;)Lio/github/ybshayu/ns/binder/VehicleClient$VehicleData;

    move-result-object p1

    iput-boolean v1, p1, Lio/github/ybshayu/ns/binder/VehicleClient$VehicleData;->illReceived:Z

    .line 393
    goto/16 :goto_5

    .line 360
    :pswitch_c
    iget-object p1, p0, Lio/github/ybshayu/ns/binder/VehicleClient$CallbackStub;->this$0:Lio/github/ybshayu/ns/binder/VehicleClient;

    invoke-static {p1}, Lio/github/ybshayu/ns/binder/VehicleClient;->access$000(Lio/github/ybshayu/ns/binder/VehicleClient;)Lio/github/ybshayu/ns/binder/VehicleClient$VehicleData;

    move-result-object p1

    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p2

    iput p2, p1, Lio/github/ybshayu/ns/binder/VehicleClient$VehicleData;->turnLight:I

    .line 361
    goto/16 :goto_5

    .line 348
    :pswitch_d
    iget-object p1, p0, Lio/github/ybshayu/ns/binder/VehicleClient$CallbackStub;->this$0:Lio/github/ybshayu/ns/binder/VehicleClient;

    invoke-static {p1}, Lio/github/ybshayu/ns/binder/VehicleClient;->access$000(Lio/github/ybshayu/ns/binder/VehicleClient;)Lio/github/ybshayu/ns/binder/VehicleClient$VehicleData;

    move-result-object p1

    invoke-virtual {p2}, Landroid/os/Parcel;->readLong()J

    move-result-wide v0

    iput-wide v0, p1, Lio/github/ybshayu/ns/binder/VehicleClient$VehicleData;->totalMileage:J

    .line 349
    goto/16 :goto_5

    .line 345
    :pswitch_e
    iget-object p1, p0, Lio/github/ybshayu/ns/binder/VehicleClient$CallbackStub;->this$0:Lio/github/ybshayu/ns/binder/VehicleClient;

    invoke-static {p1}, Lio/github/ybshayu/ns/binder/VehicleClient;->access$000(Lio/github/ybshayu/ns/binder/VehicleClient;)Lio/github/ybshayu/ns/binder/VehicleClient$VehicleData;

    move-result-object p1

    invoke-virtual {p2}, Landroid/os/Parcel;->readFloat()F

    move-result p2

    iput p2, p1, Lio/github/ybshayu/ns/binder/VehicleClient$VehicleData;->mileage:F

    .line 346
    goto :goto_5

    .line 369
    :pswitch_f
    iget-object p1, p0, Lio/github/ybshayu/ns/binder/VehicleClient$CallbackStub;->this$0:Lio/github/ybshayu/ns/binder/VehicleClient;

    invoke-static {p1}, Lio/github/ybshayu/ns/binder/VehicleClient;->access$000(Lio/github/ybshayu/ns/binder/VehicleClient;)Lio/github/ybshayu/ns/binder/VehicleClient$VehicleData;

    move-result-object p1

    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p2

    iput p2, p1, Lio/github/ybshayu/ns/binder/VehicleClient$VehicleData;->brakeForce:I

    .line 370
    goto :goto_5

    .line 366
    :pswitch_10
    iget-object p1, p0, Lio/github/ybshayu/ns/binder/VehicleClient$CallbackStub;->this$0:Lio/github/ybshayu/ns/binder/VehicleClient;

    invoke-static {p1}, Lio/github/ybshayu/ns/binder/VehicleClient;->access$000(Lio/github/ybshayu/ns/binder/VehicleClient;)Lio/github/ybshayu/ns/binder/VehicleClient$VehicleData;

    move-result-object p1

    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p2

    iput p2, p1, Lio/github/ybshayu/ns/binder/VehicleClient$VehicleData;->throttle:I

    .line 367
    goto :goto_5

    .line 336
    :pswitch_11
    iget-object p1, p0, Lio/github/ybshayu/ns/binder/VehicleClient$CallbackStub;->this$0:Lio/github/ybshayu/ns/binder/VehicleClient;

    invoke-static {p1}, Lio/github/ybshayu/ns/binder/VehicleClient;->access$000(Lio/github/ybshayu/ns/binder/VehicleClient;)Lio/github/ybshayu/ns/binder/VehicleClient$VehicleData;

    move-result-object p1

    invoke-virtual {p2}, Landroid/os/Parcel;->readFloat()F

    move-result p2

    float-to-int p2, p2

    iput p2, p1, Lio/github/ybshayu/ns/binder/VehicleClient$VehicleData;->rpm:I

    .line 337
    goto :goto_5

    .line 339
    :pswitch_12
    iget-object p1, p0, Lio/github/ybshayu/ns/binder/VehicleClient$CallbackStub;->this$0:Lio/github/ybshayu/ns/binder/VehicleClient;

    invoke-static {p1}, Lio/github/ybshayu/ns/binder/VehicleClient;->access$000(Lio/github/ybshayu/ns/binder/VehicleClient;)Lio/github/ybshayu/ns/binder/VehicleClient$VehicleData;

    move-result-object p1

    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p1, Lio/github/ybshayu/ns/binder/VehicleClient$VehicleData;->fuelPercent:I

    .line 340
    iget-object p1, p0, Lio/github/ybshayu/ns/binder/VehicleClient$CallbackStub;->this$0:Lio/github/ybshayu/ns/binder/VehicleClient;

    invoke-static {p1}, Lio/github/ybshayu/ns/binder/VehicleClient;->access$000(Lio/github/ybshayu/ns/binder/VehicleClient;)Lio/github/ybshayu/ns/binder/VehicleClient$VehicleData;

    move-result-object p1

    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p1, Lio/github/ybshayu/ns/binder/VehicleClient$VehicleData;->avgFuel:I

    .line 341
    iget-object p1, p0, Lio/github/ybshayu/ns/binder/VehicleClient$CallbackStub;->this$0:Lio/github/ybshayu/ns/binder/VehicleClient;

    invoke-static {p1}, Lio/github/ybshayu/ns/binder/VehicleClient;->access$000(Lio/github/ybshayu/ns/binder/VehicleClient;)Lio/github/ybshayu/ns/binder/VehicleClient$VehicleData;

    move-result-object p1

    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p1, Lio/github/ybshayu/ns/binder/VehicleClient$VehicleData;->lowFuelWarning:I

    .line 342
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    .line 343
    goto :goto_5

    .line 372
    :pswitch_13
    iget-object p1, p0, Lio/github/ybshayu/ns/binder/VehicleClient$CallbackStub;->this$0:Lio/github/ybshayu/ns/binder/VehicleClient;

    invoke-static {p1}, Lio/github/ybshayu/ns/binder/VehicleClient;->access$000(Lio/github/ybshayu/ns/binder/VehicleClient;)Lio/github/ybshayu/ns/binder/VehicleClient$VehicleData;

    move-result-object p1

    invoke-virtual {p2}, Landroid/os/Parcel;->readFloat()F

    move-result p2

    iput p2, p1, Lio/github/ybshayu/ns/binder/VehicleClient$VehicleData;->steerAngle:F

    .line 373
    goto :goto_5

    .line 375
    :pswitch_14
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    .line 376
    goto :goto_5

    .line 354
    :pswitch_15
    iget-object p1, p0, Lio/github/ybshayu/ns/binder/VehicleClient$CallbackStub;->this$0:Lio/github/ybshayu/ns/binder/VehicleClient;

    invoke-static {p1}, Lio/github/ybshayu/ns/binder/VehicleClient;->access$000(Lio/github/ybshayu/ns/binder/VehicleClient;)Lio/github/ybshayu/ns/binder/VehicleClient$VehicleData;

    move-result-object p1

    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p2

    iput p2, p1, Lio/github/ybshayu/ns/binder/VehicleClient$VehicleData;->gear:I

    .line 355
    nop

    .line 409
    :goto_5
    iget-object p1, p0, Lio/github/ybshayu/ns/binder/VehicleClient$CallbackStub;->this$0:Lio/github/ybshayu/ns/binder/VehicleClient;

    invoke-static {p1}, Lio/github/ybshayu/ns/binder/VehicleClient;->access$100(Lio/github/ybshayu/ns/binder/VehicleClient;)Lio/github/ybshayu/ns/binder/VehicleClient$Callback;

    move-result-object p1

    if-eqz p1, :cond_9

    iget-object p1, p0, Lio/github/ybshayu/ns/binder/VehicleClient$CallbackStub;->this$0:Lio/github/ybshayu/ns/binder/VehicleClient;

    invoke-static {p1}, Lio/github/ybshayu/ns/binder/VehicleClient;->access$100(Lio/github/ybshayu/ns/binder/VehicleClient;)Lio/github/ybshayu/ns/binder/VehicleClient$Callback;

    move-result-object p1

    iget-object p2, p0, Lio/github/ybshayu/ns/binder/VehicleClient$CallbackStub;->this$0:Lio/github/ybshayu/ns/binder/VehicleClient;

    invoke-static {p2}, Lio/github/ybshayu/ns/binder/VehicleClient;->access$000(Lio/github/ybshayu/ns/binder/VehicleClient;)Lio/github/ybshayu/ns/binder/VehicleClient$VehicleData;

    move-result-object p2

    invoke-interface {p1, p2}, Lio/github/ybshayu/ns/binder/VehicleClient$Callback;->onVehicleData(Lio/github/ybshayu/ns/binder/VehicleClient$VehicleData;)V

    .line 410
    :cond_9
    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x7
        :pswitch_15
        :pswitch_14
        :pswitch_13
        :pswitch_12
        :pswitch_0
        :pswitch_11
        :pswitch_10
        :pswitch_f
        :pswitch_e
        :pswitch_d
        :pswitch_c
        :pswitch_b
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_0
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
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

    .line 307
    const/4 v0, 0x1

    if-lt p1, v0, :cond_1

    const/16 v1, 0x1d

    if-gt p1, v1, :cond_1

    .line 309
    :try_start_0
    const-string p4, "com.hsae.autosdk.vehicle.IVehicleCallback"

    invoke-virtual {p2, p4}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 312
    goto :goto_0

    .line 310
    :catchall_0
    move-exception p4

    .line 314
    :goto_0
    :try_start_1
    invoke-direct {p0, p1, p2}, Lio/github/ybshayu/ns/binder/VehicleClient$CallbackStub;->dispatch(ILandroid/os/Parcel;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 317
    goto :goto_1

    .line 315
    :catchall_1
    move-exception p2

    .line 316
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

    const-string p2, "VehicleClient"

    invoke-static {p2, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 318
    :goto_1
    if-eqz p3, :cond_0

    .line 320
    :try_start_2
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    .line 322
    goto :goto_2

    .line 321
    :catchall_2
    move-exception p1

    .line 324
    :cond_0
    :goto_2
    return v0

    .line 326
    :cond_1
    invoke-super {p0, p1, p2, p3, p4}, Landroid/os/Binder;->onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result p1

    return p1
.end method
